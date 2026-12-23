"""render-horizon — 궤도에서 본 지구 지평선 두 장(밤/새벽)을 렌더링한다.

출처: NASA Earth Observatory, Black Marble 2016 (3km) — 퍼블릭 도메인
  https://assets.science.nasa.gov/content/dam/science/esd/eo/images/imagerecords/144000/144898/BlackMarble_2016_3km.jpg

두 장은 카메라가 완전히 같아서 불투명도만 바꿔 교차시키면 해가 뜨는 것처럼 보인다.
사용: python3 scripts/render-horizon.py <BlackMarble_2016_3km.jpg> [가로px]
출력: public/images/horizon-night.webp, horizon-dawn.webp
  페이지 배경색(#06121E) 위에 구워 낸 불투명 이미지다. 알파로 내보내면 하늘에 색 띠가 생긴다.
"""
import sys
from pathlib import Path

import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter, map_coordinates

Image.MAX_IMAGE_PIXELS = None
SRC = sys.argv[1]
W = int(sys.argv[2]) if len(sys.argv) > 2 else 2560
H = int(W * 0.42)
OUT = Path(__file__).resolve().parent.parent / "public" / "images"

CAM_LAT, CAM_LNG, CAM_DIST = 15.0, 125.0, 1.27  # 필리핀해 상공에서 북쪽(한반도)을 본다
FOV_X = 74.0
HORIZON_Y = 0.30  # 화면 위에서 지평선 꼭대기까지의 비율


def unit(v):
    return v / np.linalg.norm(v, axis=-1, keepdims=True)


lat, lng = np.radians([CAM_LAT, CAM_LNG])
up = np.array([np.cos(lat) * np.cos(lng), np.cos(lat) * np.sin(lng), np.sin(lat)])
north = np.array([-np.sin(lat) * np.cos(lng), -np.sin(lat) * np.sin(lng), np.cos(lat)])
east = np.array([-np.sin(lng), np.cos(lng), 0.0])
cam = up * CAM_DIST

f = 1 / np.tan(np.radians(FOV_X / 2))
dip = np.arccos(1 / CAM_DIST)  # 수평에서 지평선까지 내려다보는 각
aspect = W / H
y_h = (1 - 2 * HORIZON_Y) / aspect
pitch = -dip - np.arctan(y_h / f)
fwd = north * np.cos(pitch) + up * np.sin(pitch)
cup = -north * np.sin(pitch) + up * np.cos(pitch)

px, py = np.meshgrid(np.linspace(-1, 1, W), np.linspace(1, -1, H) / aspect)
d = unit(px[..., None] * east + py[..., None] * cup + f * fwd)

b = d @ cam
closest = np.sqrt(np.maximum(CAM_DIST**2 - b**2, 0))  # 광선이 지구 중심에 가장 가까운 거리
disc = 1 - closest**2
hit = (disc > 0) & (b < 0)
t = -b - np.sqrt(np.maximum(disc, 0))
p = cam + t[..., None] * d
plat = np.degrees(np.arcsin(np.clip(p[..., 2], -1, 1)))
plng = np.degrees(np.arctan2(p[..., 1], p[..., 0]))

img = Image.open(SRC).convert("RGB")
sw, sh = img.size
tex = np.asarray(img, dtype=np.float32) / 255
u = ((plng + 180) / 360 * sw) % sw
v = np.clip((90 - plat) / 180 * sh, 0, sh - 1)
rgb = np.stack([map_coordinates(tex[..., c], [v, u], order=1, mode="wrap") for c in range(3)], -1)
del tex

# 노이즈가 섞인 바탕과 도시 불빛을 분리해 팔레트로 다시 칠한다
lum = rgb @ np.array([0.45, 0.4, 0.15], dtype=np.float32)
light = np.clip((lum - 0.17) / 0.80, 0, 1) ** 1.35
ground = np.clip(gaussian_filter(rgb[..., 2], 1.2), 0, 0.35)

mu = np.clip(np.einsum("ijk,ijk->ij", p, -d), 0, 1)  # 1 = 정면, 0 = 지평선
haze = np.exp(-mu * 5.2)
bloom = gaussian_filter(light, W / 900) * 0.7 + gaussian_filter(light, W / 220) * 0.5

NAVY = np.array([0.012, 0.036, 0.062])
LAND = np.array([0.16, 0.30, 0.46])
WARM = np.array([1.0, 0.74, 0.40])
HOT = np.array([1.0, 0.91, 0.74])
PAGE = np.array([0x06, 0x12, 0x1E]) / 255
ICE = np.array([0.46, 0.72, 0.98])

alt = np.where(hit, 0, closest - 1)  # 대기 고도
cx = px  # 화면 중심에서의 가로 거리


def compose(dawn):
    base = NAVY + ground[..., None] * LAND
    lights = light[..., None] * (WARM + (HOT - WARM) * light[..., None]) * 1.25 + bloom[..., None] * WARM * 0.55
    if not dawn:
        edge = 0.55 + 0.45 * np.exp(-(cx / 0.62) ** 2)
        surf = base + lights * (1 - haze[..., None] * 0.55) + (haze * edge)[..., None] * ICE * 0.42
        air = (np.exp(-alt / 0.0085) * 0.62 + np.exp(-alt / 0.034) * 0.20) * edge
        sky = air[..., None] * ICE
    else:
        near = np.exp(-(cx / 0.34) ** 2)
        wide = np.exp(-(cx / 0.85) ** 2)
        amber = np.array([1.0, 0.52, 0.16])
        peach = np.array([1.0, 0.74, 0.44])
        surf = (
            base * 1.5
            + lights * 0.55 * (1 - haze[..., None])
            + (haze * (0.25 + wide * 0.75))[..., None] * (amber * near[..., None] + ICE * 0.55 * (1 - near[..., None])) * 1.05
            + (np.exp(-mu * 11) * near)[..., None] * peach * 0.8
        )
        # 고도가 오를수록 살구 → 호박 → 푸른빛
        low = np.exp(-alt / 0.010)[..., None] * (peach * near[..., None] * 1.15 + ICE * 0.62 * (1 - near[..., None]))
        mid = np.exp(-alt / 0.036)[..., None] * (amber * near[..., None] * 0.62 + ICE * 0.24 * wide[..., None])
        high = np.exp(-alt / 0.11)[..., None] * (amber * 0.20 * wide[..., None])
        sky = low + mid + high
        # 지평선에 막 걸린 해
        sy = (1 - 2 * HORIZON_Y) / aspect + 0.004
        r = np.hypot(cx, py - sy)
        sun = np.exp(-(r / 0.013) ** 2) * 1.6 + np.exp(-r / 0.045) * 0.75 + np.exp(-r / 0.16) * 0.26
        sky = sky + sun[..., None] * np.array([1.0, 0.80, 0.50])
        surf = surf + (sun * 0.35)[..., None] * peach
    # 대기는 빛을 더하는 층이라 배경색 위에 가산한다. 위쪽 가장자리는 배경색으로 끝낸다
    fade = np.clip(np.linspace(0, 1, H) / 0.16, 0, 1)[:, None, None]
    fade = fade * fade * (3 - 2 * fade)
    sky = 1 - np.exp(-sky * 1.35 * fade)
    sky = PAGE + (1 - PAGE) * sky
    surf = 1 - np.exp(-surf * 1.35)
    # 윤곽선 계단 제거 — 지평선 1px 안팎을 섞는다
    cover = gaussian_filter(hit.astype(np.float32), 0.6)[..., None]
    out = np.where(hit[..., None], surf, sky)
    soft = gaussian_filter(out, (0.6, 0.6, 0))
    out = np.where((cover > 0.02) & (cover < 0.98), soft, out)
    # 8비트 밴딩 방지 디더 (채널 공통이라 색 노이즈로 보이지 않는다)
    noise = (np.random.default_rng(7).random((H, W, 1)) - 0.5) / 255 * 3
    return Image.fromarray((np.clip(out + noise, 0, 1) * 255 + 0.5).astype(np.uint8), "RGB")


OUT.mkdir(parents=True, exist_ok=True)
for name, dawn in (("night", False), ("dawn", True)):
    path = OUT / f"horizon-{name}.webp"
    compose(dawn).save(path, quality=88, method=4)
    print(path.name, path.stat().st_size // 1024, "KB")
