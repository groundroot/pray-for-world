// globe-config — 지구본 + wire 애니메이션 중앙 설정
// 레퍼런스 영상 분해 결과를 반영: 깊은 구체 · 강한 림 글로우 · 표면에 밀착한 호 · Bloom
// 추가 의존성 없음 — Bloom은 three 0.185가 이미 포함한 UnrealBloomPass를 쓴다.
// 이 파일만 수정하면 지구본 디자인을 일관되게 조정할 수 있다.

export const GLOBE_CONFIG = {
  // === 지구본 구체 ===
  sphere: {
    atmosphereColor: "#4FA8FF", // 림 글로우
    // 대기층은 얇게. 글로우는 후처리가 만든다 — 둘 다 두꺼우면 거대한 파란 얼룩이 된다.
    atmosphereAltitude: 0.12,
  },

  // === 실시간 낮/밤 ===
  // 태양직하점(celestial.ts)에서 나온 방향으로 지표면을 낮면/밤면으로 가른다.
  // 낮면 = Blue Marble 위성 사진, 밤면 = Black Marble 야간 불빛.
  // 텍스처 출처: NASA (퍼블릭 도메인), three.js 저장소 미러.
  dayNight: {
    enabled: true,
    // 4096×2048 — 2K 대비 픽셀 4배. VRAM은 장당 약 33MB로, 이 이상(8K=134MB)은
    // 저사양 기기에서 감당이 안 된다.
    // 낮면은 해저 지형이 포함된 Blue Marble(topo+bathy)이라 바다 질감이 살아난다.
    dayUrl: "/textures/earth_day_4096.jpg",
    nightUrl: "/textures/earth_night_4096.jpg",
    specularUrl: "/textures/earth_specular_2048.jpg", // 물 마스크라 2K로 충분
    dayStrength: 0.9,
    nightStrength: 1.5,   // 도시 불빛은 원본이 어두워 증폭이 필요하다
    twilight: 0.17,       // 박명대 폭 — 클수록 낮밤 경계가 부드럽다
    updateIntervalMs: 60_000, // 태양은 1분에 0.25도 움직인다. 그보다 자주 갱신할 이유가 없다
  },

  // === 달 ===
  // 위치는 실시간 지하점, 위상은 태양 방향에서 자동으로 나온다.
  // 거리·크기는 화면 구성용 압축값 (실제 비율이면 카메라 밖으로 나간다 — moon.ts 참고).
  moon: {
    enabled: true,
    textureUrl: "/textures/moon_1024.jpg",
    // 카메라가 지구본에 바짝 붙어 있어(기본 거리 약 350) 430 단위에 두면 시야 밖으로 나간다.
    // 방향은 실제 지하점 그대로 두고 거리만 더 압축한다.
    distance: 175,
    radius: 9,
    strength: 1.1,
  },

  // === Glow (후처리) ===
  // UnrealBloomPass 대신 단일 패스 글로우(./glow-pass)를 쓴다. 이유는 그 파일 상단 참고 —
  // 병목이 fill이 아니라 패스 수였다.
  // threshold가 낮으면 구체와 대기까지 번져 화면 전체가 뿌예진다. 높게 잡아
  // 정말 밝은 것(dot·링·림 하이라이트)만 번지게 한다.
  glow: {
    enabled: true,      // 티어별로 끌 수 있게 (저사양에서는 false)
    strength: 0.85,
    radius: 26,         // 픽셀 단위 글로우 반경
    threshold: 0.55,
    taps: 24,           // 나선 샘플 수 — 늘리면 부드러워지고 fill 비용만 는다
  },

  // === 렌더 해상도 ===
  // Bloom은 fill 비용을 몇 배로 늘린다. three-render-objects가 DPR을 2로 하드코딩하므로
  // renderer/composer에 직접 상한을 건다. 픽셀 수가 가장 큰 레버다 (DPR 2 → 1.5 = 픽셀 44% 감소).
  dprCap: 1.5,

  // === 국가 폴리곤 ===
  // 금색 하이라이트는 전부 제거했다. 육지는 어두운 면 + 얇은 윤곽선으로만 읽히고,
  // 기도 콘텐츠가 있는 국가는 색으로 구분하지 않는다 — 그 역할은 도시 레이어가 맡는다.
  polygons: {
    altitude: 0.004,          // 표면은 평평하게
    // 면은 투명해야 한다 — 불투명하면 195개 폴리곤이 지표면 텍스처를 통째로 덮는다.
    // 폴리곤은 클릭 판정과 윤곽선 용도로만 남긴다.
    color: "rgba(0,0,0,0)",
    strokeColor: "rgba(130,175,215,0.42)",
    sideColor: "rgba(79,168,255,0.06)",
  },

  // === 별·부유 입자 ===
  // 지구본 주위 구각(shell)에 흩뿌린다. sizeAttenuation이 켜져 있어 멀수록 작아지므로
  // 고도 범위만 넓게 잡으면 크기 변화는 저절로 생긴다.
  particles: {
    enabled: true,
    count: 1400,
    color: "rgba(160,200,235,0.75)",
    size: 0.3,
    minAltitude: 1.1,   // 지구 반지름 배수 (표면 기준)
    maxAltitude: 3.2,
  },

  // === 도시 ===
  // public/data/cities.json (scripts/build-cities.mjs 로 생성, 602개).
  // 별과 같은 파티클 레이어를 쓰되 고도를 지표면에 붙이고 색온도를 다르게 해 구분한다.
  // 크기는 인구 구간으로만 나눈다 — 파티클 크기가 세트 단위 속성이기 때문.
  // 크기는 **화면 픽셀**이다 (월드 단위가 아니다).
  // 월드 단위 + sizeAttenuation이면 확대할수록 화면에서 폭증해, 지구에 붙으면
  // 도시 하나가 흰 덩어리로 화면을 덮었다. 지도 위 표시점은 줌과 무관하게
  // 같은 크기여야 읽힌다 — 구현은 ./city-points.ts.
  cities: {
    enabled: true,
    altitude: 0.006,
    tiers: [
      { minPop: 5_000_000, sizePx: 5.0, color: "rgba(255,247,236,0.95)" },
      { minPop: 2_000_000, sizePx: 3.6, color: "rgba(250,242,234,0.8)" },
      { minPop: 0, sizePx: 2.6, color: "rgba(238,236,232,0.6)" },
    ],
  },

  // === 재난 이벤트 ===
  // GDACS 진행 중 이벤트를 종류별 색으로 표시한다. 경보등급이 높으면 크게.
  // 색은 종류를 구분하는 용도이므로 기도 wire(차가운 계열)와 겹치지 않게 잡았다.
  disasters: {
    // 실측: p50 +0.35ms(무시 가능), p95 +8ms. 저사양 티어에서는 끄는 것을 권한다.
    enabled: true,
    altitude: 0.012,
    baseRadius: 0.42,
    // 경보등급 → 크기 배수. 적색이 눈에 먼저 들어와야 한다.
    alertScale: { Red: 1.8, Orange: 1.25, Green: 0.9 },
    colors: {
      EQ: "#FF6B6B", // 지진
      FL: "#4DA3FF", // 홍수
      TC: "#B98CFF", // 태풍
      WF: "#FF9A3C", // 산불
      DR: "#E8C24A", // 가뭄
      VO: "#FF7AC8", // 화산
      TS: "#3FD8E8", // 쓰나미
    },
  },

  // === Wire (기도 흐름) ===
  // 기도 한 건 = packet 한 개. 출발국에서 링이 수렴하며 모였다가, 닫히는 순간 dot이
  // 떠나고, 도착하는 순간 대상국에서 펄스가 퍼진다. 셋은 같은 packet에서 파생되므로
  // 어긋날 수 없다 — 구현은 ./prayer-flow.ts.
  wire: {
    // 호 높이 — 거리에 따라 다르게. three-globe 기본은 중심각에 "선형"이라
    // 60도 호 8% / 지구 반대편 25%로 차이가 압축돼 전부 밋밋해 보였다.
    // 지수를 태워 가까운 곳은 낮게 깔리고 먼 곳만 솟게 한다.
    //   t = 중심각/180도,  높이 = min + (max-min)·t^curve
    altitude: {
      min: 0.04,   // 바로 옆 나라 — 거의 지표에 붙는다
      max: 0.55,   // 지구 반대편 — 확실히 솟는다
      curve: 1.7,  // 클수록 먼 곳만 도드라진다
    },

    // 방향별 묶음 — 서울에서 150갈래가 제각각 뻗으면 출발점이 흰 별처럼 터져
    // 지도를 덮는다. 방위를 나눠 비슷한 방향끼리 한 줄기로 모았다가
    // 목적지 근처에서 갈라지게 한다 (항공 노선도에서 쓰는 기법).
    bundle: {
      sectors: 10,    // 방위 갈래 수 — 줄일수록 굵게 묶이고 늘릴수록 원래 모습에 가깝다
      trunk: 0.34,    // 줄기 지점 (출발→평균방향의 34% 위치). 이 제어점을 갈래끼리 공유한다
      branch: 0.55,   // 가지가 갈라지기 시작하는 위치
      segments: 30,   // 곡선 하나를 몇 조각으로 그릴지
    },

    // 지속 표시되는 연결선. 전부 한 지오메트리에 담아 드로우콜 1개로 그린다.
    line: {
      // 원색을 낮게 잡는다. 가산 합성이라 줄기처럼 선이 겹치는 곳은 저절로 밝아지고,
      // 높게 잡으면 그 지점이 흰색으로 타서 지도를 가린다.
      color: "#2F86C4",
      // 출발부를 어둡게 한다. 가산 합성이라 어두우면 사실상 투명하고,
      // 줄기처럼 선이 겹치는 곳은 합쳐져 저절로 밝아진다.
      fadeFrom: 0.18,
      // 기도량이 임계치를 넘은 선만 더 밝게 (하이퍼 라인)
      hyperGain: 2.2,
    },

    // 선을 따라 이동하는 기도 dot
    dot: {
      color: "#DCEEFF",       // 차가운 흰빛 — 글로우를 거치면 흰 점처럼 빛난다
      // 화면상 지름 ≈ 100·sin(deg)·2 월드 단위. 0.17이면 기본 줌에서 2px라 사실상 안 보였다.
      diameterDeg: 0.34,
      // 이동 시간을 고정하면 긴 호의 dot이 짧은 호보다 훨씬 빨리 움직인다.
      // 속도를 고정하고 이동 시간을 호 길이에서 계산한다.
      speedDegPerSec: 0.9,
    },

    // 기도량 → 시각화
    // 기도 1건이 dot 1개다. 1건이면 정말 1개만 흐른다.
    volume: {
      maxDots: 100,        // 한 선에 동시에 흐를 수 있는 dot 상한
      hyperThreshold: 100, // 이 수를 넘으면 하이퍼 라인이 켜지고 dot 밀도가 최대가 된다
    },

    // 링 공통.
    // altitude가 0이면 지표면에 정확히 붙어 국가 폴리곤(0.004)·도시(0.006)·
    // 재난 마커(0.012) 아래로 파묻힌다 — "지도 뒤에 있는 것 같다"의 원인이었다.
    // 그 전부보다 위로 띄운다. thickness는 반경 대비 띠 두께(선이 아니라 면이다 —
    // WebGL은 선 굵기를 지원하지 않아 얇은 고리 면으로 그린다).
    ring: {
      altitude: 0.02,
      thickness: 0.16,
    },

    // 출발 (WR-04) — 밖에서 안으로 수렴하며 밝아진다. 도착 펄스의 정확한 반대 운동.
    sourceRing: {
      color: "#B6E4FF",
      maxRadiusDeg: 3.6,
      durationMs: 1400,   // 링이 닫히는 데 걸리는 시간 = dot이 떠나기까지의 준비 시간
    },

    // 도착 (WR-05) — dot이 닿는 순간 한 번 퍼진다. 주기가 아니라 사건이다.
    targetRing: {
      color: "#8FD8FF",
      maxRadiusDeg: 4.4,
      durationMs: 1600,
    },

    // 오브젝트 상한 — 넘으면 새 packet을 만들지 않는다 (draw call은 어차피 dot 1 + 링 풀)
    ringPool: 64,
    maxDots: 2000,
  },

  // === 행정구역 경계 (시도/주) ===
  // 확대하면 국가 안쪽이 비어 보여서 넣는다. 데이터는 public/data/admin1.json
  // (scripts/build-admin1.mjs가 Natural Earth 10m에서 생성 · 정점 17만).
  // 파일이 1MB라 처음부터 받지 않는다 — loadAtAltitude 아래로 내려올 때 한 번만 받는다.
  admin1: {
    enabled: true,
    altitude: 0.005,          // 국가 선(0.004)보다 살짝 위 — 겹쳐서 z-fighting 나면 안 된다
    color: "#7FB6E0",
    opacity: 0.5,
    loadAtAltitude: 1.5,      // 이 고도 아래로 내려오면 파일을 받는다
    fadeStart: 1.2,           // 여기서부터 서서히 나타나고
    fadeEnd: 0.45,            // 여기서 최대. 지구 전체가 보일 때는 완전히 숨긴다
  },

  // === 국가 이름 라벨 ===
  // 화면상 지구본 크기는 대략 1/altitude에 비례한다.
  // 따라서 글자 크기도 scalePx / altitude로 잡아야 축소 시 같이 작아진다.
  labels: {
    scalePx: 24,  // altitude 1.0일 때의 기준 크기(px)
    minPx: 9,     // 최대 축소 시 하한
    maxPx: 22,    // 최대 확대 시 상한

    // 가장자리 페이드 — 지구본 림 근처의 라벨은 원근으로 눌려 읽기 어렵고 지저분하다.
    // 화면 중앙 원 안쪽은 그대로 두고, 바깥으로 갈수록 사라지게 한다.
    // 반경 1.0 = 지구본의 화면상 반경(림). 컨테이너 기준이 아니다 —
    // 컨테이너로 재면 지구본보다 항상 커서 "중앙 78%"가 성립하지 않는다.
    fadeStart: 0.78,  // 이 반경부터 흐려지기 시작
    fadeEnd: 1.0,     // 완전히 사라지는 반경
    blur: false,      // 실측: p95를 38% 악화시켜 끔 (계단화로도 절반만 회수). true면 블러 병용
    maxBlurPx: 3.5,
  },

  // === 회전 ===
  rotation: {
    autoRotateSpeed: 0.3,     // 초당 0.3도
    // zoomSpeed는 두지 않는다 — globe.gl이 카메라가 움직일 때마다 고도 기준으로
    // rotateSpeed/zoomSpeed를 덮어쓰기 때문에 여기서 정해도 적용되지 않는다.
    minDistance: 101,
    maxDistance: 600,

    // 첫 진입 — 방문자 국가를 중앙에 놓는다 (use-visitor-country).
    // 고도는 기본값과 같게 둬서 "내 나라가 가운데 있는 지구본"으로만 보이게 한다.
    initialAltitude: 2.5,
    // globe.gl의 초기화와 경합하므로 잠깐 동안 다시 못 박는다.
    // 사용자가 지구본을 잡으면 즉시 중단된다.
    initialSettleTries: 6,
    initialSettleMs: 180,
  },
} as const;

// 타입 추출 (다른 파일에서 사용 시)
export type GlobeConfig = typeof GLOBE_CONFIG;
