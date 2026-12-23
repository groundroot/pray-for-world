"""render-maps — 국가별 야간 위성 지도와 세계 지도를 렌더링한다.

먼저 `node scripts/build-maps.mjs`를 실행해야 한다 (투영 정보를 임시 폴더로 넘겨받는다).
출처·라이선스는 render-horizon.py와 같다 (NASA Black Marble 2016, 퍼블릭 도메인).

사용: python3 scripts/render-maps.py <BlackMarble_2016_3km.jpg> [국가코드,국가코드…]
출력: public/maps/{code}.webp, public/maps/world.webp
"""
import json
import multiprocessing as mp
import subprocess
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw
from scipy.ndimage import gaussian_filter, map_coordinates

Image.MAX_IMAGE_PIXELS = None
tmp = subprocess.check_output(["node", "-p", "require('os').tmpdir()"], text=True).strip()
SPEC = json.load(open(Path(tmp) / "pfw-maps.json"))
OUT = Path(__file__).resolve().parent.parent / "public" / "maps"
W, H = SPEC["W"], SPEC["H"]
PAGE = np.array([0x06, 0x12, 0x1E], np.float32) / 255
LAND = np.array([0.055, 0.115, 0.170], np.float32)
WARM = np.array([1.0, 0.74, 0.40], np.float32)
HOT = np.array([1.0, 0.92, 0.76], np.float32)
ICE = np.array([0.46, 0.72, 0.98], np.float32)
RINGS = [np.radians(np.array(r, np.float32)) for f in SPEC["borders"] for r in f if len(r) > 3]

_img = Image.open(sys.argv[1]).convert("RGB")
_rgb = np.asarray(_img)
# 불빛만 필요하다 — 파란 바탕은 버리고 밝기 한 장으로 줄여 메모리를 아낀다
LUM = (_rgb[..., 0] * 0.55 + _rgb[..., 1] * 0.45).astype(np.uint8)
del _img, _rgb


def reduced(step):
    """축소해서 볼 때 불빛이 픽셀 사이로 빠지지 않게 평균과 최댓값을 섞어 줄인다."""
    h, w = LUM.shape[0] // step * step, LUM.shape[1] // step * step
    b = LUM[:h, :w].reshape(h // step, step, w // step, step)
    return (b.mean((1, 3)) * 0.45 + b.max((1, 3)) * 0.55).astype(np.uint8)


LEVELS = {1: LUM, **{s: reduced(s) for s in (2, 3, 5, 8)}}


def sample(lat, lng, px_per_deg):
    want = LUM.shape[1] / 360 / px_per_deg
    tex = LEVELS[max(s for s in LEVELS if s <= max(want, 1))]
    sh, sw = tex.shape
    u = ((np.degrees(lng) + 180) / 360 * sw) % sw
    v = np.clip((90 - np.degrees(lat)) / 180 * sh, 0, sh - 1)
    lum = map_coordinates(tex, [v, u], output=np.float32, order=1, mode="nearest") / 255
    return np.clip((lum - 0.17) / 0.80, 0, 1) ** 1.3


def shade(light, land, gain, focus=None):
    w = light.shape[1]
    bloom = gaussian_filter(light, w / 900) * 0.6 + gaussian_filter(light, w / 170) * 0.7
    out = PAGE + land[..., None] * (LAND - PAGE)
    if focus is not None:
        out = out + focus[..., None] * ICE * 0.075
        # 국경을 따라 안쪽으로 스미는 빛
        rim = np.clip(focus - gaussian_filter(focus, w / 70), 0, 1)
        out = out + rim[..., None] * ICE * 0.22
    lit = light[..., None] * (WARM + (HOT - WARM) * light[..., None]) * 1.25 + bloom[..., None] * WARM * 0.5
    out = out + lit * gain[..., None]
    return np.where(out > 0.8, 0.8 + (1 - np.exp(-(out - 0.8) * 5)) * 0.2, out)


def save(out, path, quality):
    noise = (np.random.default_rng(7).random(out.shape[:2] + (1,)) - 0.5) / 255 * 2
    im = Image.fromarray((np.clip(out + noise, 0, 1) * 255 + 0.5).astype(np.uint8), "RGB")
    im.save(path, quality=quality, method=5)


def parse_path(d):
    return [
        [tuple(map(float, p.split(","))) for p in part.rstrip("Z").split("L")]
        for part in d.split("M")
        if part
    ]


def country(code):
    f = SPEC["frames"][code]
    lat0, lng0, k = np.radians(f["lat"]), np.radians(f["lng"]), f["k"]
    # 람베르트 정적방위 — d3.geoAzimuthalEqualArea와 같은 식
    y, x = np.mgrid[0:H, 0:W].astype(np.float32)
    x, y = (x + 0.5 - f["tx"]) / k, -(y + 0.5 - f["ty"]) / k
    rho = np.maximum(np.hypot(x, y), 1e-9)
    c = 2 * np.arcsin(np.clip(rho / 2, 0, 1))
    sc, cc = np.sin(c), np.cos(c)
    lat = np.arcsin(np.clip(cc * np.sin(lat0) + y * sc * np.cos(lat0) / rho, -1, 1))
    lng = lng0 + np.arctan2(x * sc, rho * np.cos(lat0) * cc - y * np.sin(lat0) * sc)
    light = sample(lat, lng, np.radians(k))

    S = 2
    land = Image.new("L", (W * S, H * S))
    line = Image.new("L", (W * S, H * S))
    dl, dn = ImageDraw.Draw(land), ImageDraw.Draw(line)
    for r in RINGS:
        rl, rp = r[:, 0] - lng0, r[:, 1]
        cosc = np.sin(lat0) * np.sin(rp) + np.cos(lat0) * np.cos(rp) * np.cos(rl)
        if cosc.min() < -0.64:  # 지구 반대편까지 걸친 고리는 화면에 없다
            continue
        kk = np.sqrt(2 / (1 + cosc)) * k
        px = (f["tx"] + kk * np.cos(rp) * np.sin(rl)) * S
        py = (f["ty"] - kk * (np.cos(lat0) * np.sin(rp) - np.sin(lat0) * np.cos(rp) * np.cos(rl))) * S
        if px.max() < 0 or py.max() < 0 or px.min() > W * S or py.min() > H * S:
            continue
        pts = list(zip(px.tolist(), py.tolist()))
        dl.polygon(pts, fill=255)
        dn.line(pts + pts[:1], fill=255, width=S)
    small = lambda im: np.asarray(im.resize((W, H), Image.LANCZOS), np.float32) / 255
    land, line = small(land), small(line)

    m = Image.new("L", (W * S, H * S))
    dm = ImageDraw.Draw(m)
    for ring in parse_path(f["mask"]):
        if len(ring) > 2:
            dm.polygon([(a * S, b * S) for a, b in ring], fill=255)
    focus = small(m)
    soft = gaussian_filter(focus, 3)

    out = shade(light, land, 0.30 + 0.70 * soft, focus)
    out = out + line[..., None] * ICE * 0.13
    save(out, OUT / f"{code.lower()}.webp", 72)
    return code


def world():
    w = SPEC["world"]
    S = 2
    WW, WH = w["W"] * S, w["H"] * S
    # Equal Earth 역투영 (뉴턴법)
    A1, A2, A3, A4, M = 1.340264, -0.081106, 0.000893, 0.003796, np.sqrt(3) / 2
    y, x = np.mgrid[0:WH, 0:WW].astype(np.float64)
    x = ((x + 0.5) / S - w["W"] / 2) / w["k"]
    y = -((y + 0.5) / S + w["top"]) / w["k"]
    l = y.copy()
    for _ in range(12):
        l2 = l * l
        l6 = l2**3
        fy = l * (A1 + A2 * l2 + l6 * (A3 + A4 * l2)) - y
        l -= fy / (A1 + 3 * A2 * l2 + l6 * (7 * A3 + 9 * A4 * l2))
    l2 = l * l
    l6 = l2**3
    lng = M * x * (A1 + 3 * A2 * l2 + l6 * (7 * A3 + 9 * A4 * l2)) / np.cos(l)
    lat = np.arcsin(np.clip(np.sin(l) / M, -1, 1))
    inside = np.abs(lng) <= np.pi
    light = sample(lat, np.clip(lng, -np.pi, np.pi), np.radians(w["k"] * S)) * inside
    m = Image.new("L", (WW * 2, WH * 2))
    dm = ImageDraw.Draw(m)
    for d in w["land"]:
        for ring in parse_path(d):
            if len(ring) > 2:
                dm.polygon([(a * S * 2, b * S * 2) for a, b in ring], fill=255)
    land = np.asarray(m.resize((WW, WH), Image.LANCZOS), np.float32) / 255
    save(shade(light.astype(np.float32), land * 1.45, np.ones_like(land)), OUT / "world.webp", 80)


if __name__ == "__main__":
    codes = sys.argv[2].split(",") if len(sys.argv) > 2 else list(SPEC["frames"])
    world()
    with mp.get_context("fork").Pool(5) as pool:
        for i, _ in enumerate(pool.imap_unordered(country, codes), 1):
            pass
    files = list(OUT.glob("*.webp"))
    print(i, "maps,", sum(p.stat().st_size for p in files) // 1024, "KB")
