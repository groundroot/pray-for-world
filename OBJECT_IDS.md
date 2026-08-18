# 화면 객체 ID — 수정 요청 기준

대시보드의 모든 시각 요소에 고정 ID를 붙인다. 디자인을 고치자고 할 때
"그 파란 선" 대신 `WR-01`이라고 부르면 서로 다른 것을 가리킬 일이 없다.

## 규칙

- 형식은 `계층-번호` (`GL-07`, `WR-02`). 대문자 두 글자 + 두 자리.
- **번호는 재사용하지 않는다.** 요소를 지워도 그 번호는 비워 둔다 —
  예전 대화의 `WR-02`가 지금도 같은 것을 가리켜야 한다.
- 새 요소는 해당 계층의 다음 번호를 받는다.
- 아직 만들지 않은 것도 자리를 미리 잡아 둘 수 있다 (`WR-04` 참고).
  그래야 "없는 것"을 지목해서 요청할 수 있다.

| 계층 | 범위 |
|---|---|
| `GL` | 지구본 — 구체·표면·대기·라벨·카메라 |
| `WR` | 기도 흐름 — 발신국에서 수신국까지 |
| `MK` | 이벤트 마커 — 외부 데이터로 찍히는 것 |
| `PN` | 패널 — 좌우 카드·상세·모달 |
| `OV` | 오버레이 — 지구본 위에 뜨는 UI |
| `NV` | 내비게이션 — 헤더·사이드 레일 |

## 요청 방법

번호를 눌러 복사한 줄을 붙여넣고 원하는 변경을 이어 쓴다.

```
[GL-07] 국가 테두리 선 · src/components/globe/globe-config.ts › polygons.strokeColor · 현재: rgba(130,175,215,0.42)
→ 더 얇고 흐리게, 확대했을 때만 또렷해지도록
```

시각적으로 고르는 도구(스크린샷 위 핫스팟)는 아티팩트로 발행돼 있다.
스크린샷이 낡으면 다시 캡처해 재발행한다:

```bash
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless=new --use-angle=swiftshader --enable-unsafe-swiftshader \
  --window-size=1440,900 --virtual-time-budget=45000 \
  --screenshot=dash.png "http://localhost:3000/ko"
```

핫스팟 좌표는 1440×900 기준 백분율이므로 캡처 크기를 바꾸면 좌표도 다시 잡아야 한다.

---

## GL — 지구본

| ID | 이름 | 위치 | 현재 값 |
|---|---|---|---|
| GL-01 | 지표면 낮/밤 텍스처 | `globe-config.ts › dayNight` | dayStrength 0.9 · nightStrength 1.5 · twilight 0.17 · 4096px. 셰이더는 `day-night-material.ts` |
| GL-02 | 대기 글로우 (림) | `globe-config.ts › sphere` | `#4FA8FF` · altitude 0.12 |
| GL-03 | 화면 글로우 (후처리) | `globe-config.ts › glow` | strength 0.85 · radius 26 · threshold 0.55 · taps 24. 구현은 `glow-pass.ts` |
| GL-04 | 달 | `globe-config.ts › moon` | distance 175 · radius 9 · strength 1.1. 구현은 `moon.ts` |
| GL-05 | 별 · 부유 입자 | `globe-config.ts › particles` | count 1400 · size 0.3 · altitude 1.1~3.2 |
| GL-06 | 국가 면 | `globe-config.ts › polygons.color / sideColor / altitude` | 면은 투명 — 클릭 판정 전용 |
| GL-07 | 국가 테두리 선 | `globe-config.ts › polygons.strokeColor` | rgba(130,175,215,0.42) |
| GL-08 | 국가 이름 라벨 | `globe-config.ts › labels` | scalePx 24 · minPx 9 · maxPx 22 · fadeStart 0.78 · fadeEnd 1.0 · blur false. 위치는 `globe-island.tsx getGeometryCenter` |
| GL-09 | 도시 불빛 점 | `globe-config.ts › cities.tiers` | 602개 · 인구 3구간 · altitude 0.006 |
| GL-10 | 카메라 · 회전 | `globe-config.ts › rotation` | autoRotateSpeed 0.3(모바일) · minDistance 101 · maxDistance 600 · damping 항상 켬 |
| GL-11 | 첫 진입 시점 | `globe-config.ts › rotation.initialAltitude` | 접속 국가를 중앙에 놓는다. 국가 판정은 `use-visitor-country.ts` (헤더 → 브라우저 언어 순) |

> `rotation.zoomSpeed`는 두지 않는다 — globe.gl이 카메라가 움직일 때마다
> 고도 기준으로 `rotateSpeed`/`zoomSpeed`를 덮어쓰므로 설정이 적용되지 않는다.

> **파티클(GL-05·GL-09)에는 `particleLabel`을 반드시 함수로 준다.** globe.gl 기본값은
> 문자열 `'name'`인데, 파티클 레이어는 `__data`를 달지 않아 툴팁 계산이 `undefined['name']`로
> 터진다. 그 예외가 렌더 틱 안에서 나므로 애니메이션 루프가 통째로 죽는다 — 별 위에
> 커서가 스칠 때마다 지구본이 멈추던 원인이다.

## WR — 기도 흐름 (발신국 → 수신국)

기도 한 건 = packet 한 개. **출발 → 이동 → 도착이 하나의 수명에서 파생**되므로 셋이 어긋날 수 없다.
구현은 `src/components/globe/prayer-flow.ts`, 설정은 `globe-config.ts › wire`.
**선·dot·링을 globe.gl이 아니라 이 모듈이 직접 그린다.** 이유가 셋이다 —
호 dash 애니메이션은 "도착했다"는 신호를 못 주고, 출발점에서 방향별로 묶으려면 경로를 직접 만들어야 하고,
선 150개를 튜브로 두면 드로우콜이 150개다(지금은 1개).

> **링은 `wire.ring.altitude`(0.02)로 띄워야 한다.** 지표면에 붙이면 국가 폴리곤(0.004)·
> 도시(0.006)·재난 마커(0.012) 아래로 파묻혀 "지도 뒤에 있는 것처럼" 보인다.
> 링은 선이 아니라 **고리 면**이다 — WebGL은 선 굵기를 지원하지 않아 1px로 무시된다.

```
[0, charge)          WR-04  출발국에서 링이 밖→안으로 수렴하며 밝아진다
 charge              WR-02  링이 닫히는 순간 dot이 출발한다
[charge, +travel)    WR-02  dot이 호(WR-01)를 따라 이동
 charge+travel       WR-05  도착 — 그 순간 펄스가 퍼지기 시작한다
```

| ID | 이름 | 위치 | 현재 값 |
|---|---|---|---|
| WR-01 | 기도 연결선 (방향별 묶음) | `globe-config.ts › wire.line / wire.bundle` | color `#2F86C4` · fadeFrom 0.18 · sectors 10 · trunk 0.34 · branch 0.55. **150개 전부 한 지오메트리 = 드로우콜 1개** |
| WR-02 | 기도 dot | `globe-config.ts › wire.dot` | `#DCEEFF` · diameterDeg 0.34 · speedDegPerSec 0.9 |
| WR-03 | 호 높이 (거리 비례) | `globe-config.ts › wire.altitude` | min 0.04 · max 0.55 · curve 1.7. 중심각에 지수를 태워 먼 곳만 솟게 한다 |
| WR-04 | 발신지 수렴 링 | `globe-config.ts › wire.sourceRing` + `wire.ring` | `#B6E4FF` · maxRadiusDeg 3.6 · durationMs 1400 |
| WR-05 | 도착 펄스 링 | `globe-config.ts › wire.targetRing` + `wire.ring` | `#8FD8FF` · maxRadiusDeg 4.4 · durationMs 1600. **dot이 닿는 사건**에 발생 |
| WR-06 | 기도 라인 선정 규칙 | `src/lib/data-access/prayer-events/korea-wires.ts › KOREA_LINE_COUNT` | **국내 광역시 9곳 → 전 세계 150개.** 도시를 번갈아 배정(라운드로빈)해 서울에만 몰리지 않게 한다. 선 수를 줄이려면 이 상수만 바꾼다. 이벤트 기반 방식은 `wire.ts`에 그대로 남아 있다 |
| WR-07 | 하이퍼 라인 | `globe-config.ts › wire.line.hyperGain` | 2.2배 밝기. 기도량이 임계치를 넘은 선만 더 밝게 그린다 |

**기도량 → 시각화** (`globe-config.ts › wire.volume`)

| 기도 건수 | 보이는 것 |
|---|---|
| 1 | dot 1개가 흐른다 |
| n (≤ maxDots 100) | dot n개가 동시에 흐른다 (간격 = 이동시간 / n) |
| > hyperThreshold 100 | WR-07 하이퍼 라인이 켜지고 dot 밀도가 최대가 된다 |

> 현재 데모 데이터는 국가당 최대 8건이라 **하이퍼 라인은 아직 한 번도 켜지지 않는다.**
> 데모에서 보고 싶으면 `wire.volume.hyperThreshold`를 낮춘다.

## MK — 이벤트 마커

| ID | 이름 | 위치 | 현재 값 |
|---|---|---|---|
| MK-01 | 재난 마커 (GDACS) | `globe-config.ts › disasters` | baseRadius 0.42 · altitude 0.012 · Red 1.8 / Orange 1.25 / Green 0.9배. `pointsMerge`라 개별 툴팁이 없어 OV-02 범례로 대신한다. **OV-02의 스위치로 켜고 끌 수 있다** |

## PN — 패널

| ID | 이름 | 위치 |
|---|---|---|
| PN-01 | 총 기도 카드 | `globe-dashboard.tsx` → `components/dashboard/stat-card.tsx` |
| PN-02 | 기도 시간 카드 | 〃 |
| PN-03 | 기도한 국가 카드 | 〃 |
| PN-04 | 기도 트렌드 (꺾은선) | `src/components/dashboard/` |
| PN-05 | 국가별 기도 (막대) | 〃 |
| PN-06 | 묵상 / 기도문 도넛 | 〃 |
| PN-07 | 국가 상세 패널 (클릭 시) | `globe-dashboard.tsx › CountryCard`, 데이터는 `country-panel-actions.ts` |
| PN-08 | 기도제목 모달 | `globe-dashboard.tsx › PrayerModal` |

## OV — 오버레이

| ID | 이름 | 위치 |
|---|---|---|
| OV-01 | 상단 힌트 문구 | `globe-island.tsx` `hint` prop, 문구는 `messages/{ko,en}.json` |
| OV-02 | 재난 범례 + on/off 스위치 | `globe-dashboard.tsx › DisasterLegend`. 왼쪽 알약을 누르면 MK-01 마커가 통째로 꺼진다 |
| OV-03 | 실시간 기도 티커 | `src/features/world/prayer-wire.tsx` (Supabase Realtime) |
| OV-04 | 플립 시계 (현지 시각) | `src/components/dashboard/flip-clock.tsx`, 스타일은 `globals.css › .fc-*`. 크기는 `.fc-clock`의 `--fc-h` 하나로 조절. 24시간·초 표시, 시간대는 브라우저 시스템 설정 |

## NV — 내비게이션

| ID | 이름 | 위치 |
|---|---|---|
| NV-01 | 좌측 아이콘 레일 | `src/app/[locale]/(main)/` 레이아웃 |
| NV-02 | 로고 | 〃 |
| NV-03 | 국가 검색 | `src/features/world/` |
| NV-04 | 로그인 버튼 | `src/lib/auth.ts` 세션 상태에 따라 |
| NV-05 | 프로필 아바타 | `src/app/[locale]/(main)/` 레이아웃 |
