// globe-config — 지구본 + wire 애니메이션 중앙 설정
// 레퍼런스 영상 분해 결과를 반영: 깊은 구체 · 강한 림 글로우 · 표면에 밀착한 호 · Bloom
// 추가 의존성 없음 — Bloom은 three 0.185가 이미 포함한 UnrealBloomPass를 쓴다.
// 이 파일만 수정하면 지구본 디자인을 일관되게 조정할 수 있다.

export const GLOBE_CONFIG = {
  // === 지구본 구체 ===
  // 레퍼런스는 구체가 거의 검고, 밝기는 전부 림(대기)과 발광 요소에서 나온다.
  sphere: {
    color: "#050C16",       // 거의 검은 네이비 — 발광 요소를 돋보이게
    transparent: true,
    opacity: 0.92,
    atmosphereColor: "#4FA8FF", // 림 글로우
    // 대기층은 얇게. 글로우는 Bloom이 만든다 — 둘 다 두꺼우면 거대한 파란 얼룩이 된다.
    atmosphereAltitude: 0.12,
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
  // 레퍼런스는 육지를 통짜로 칠하지 않는다. 어두운 면 + 얇은 윤곽선으로 형태를 읽히게 하고,
  // 기도 콘텐츠가 있는 국가만 은은한 금빛 면과 밝은 윤곽으로 구분한다.
  polygons: {
    activeAltitude: 0.012,    // 돌출 최소화 — 레퍼런스는 표면이 평평하다
    baseAltitude: 0.004,
    activeColor: "rgba(227,169,77,0.20)",  // 금빛 면은 아주 옅게
    activeStroke: "rgba(240,190,110,0.85)", // 윤곽선이 국가를 읽히게 한다
    baseColor: "#0A1626",     // 구체와 거의 같은 톤
    // 레퍼런스는 모든 대륙의 윤곽이 읽힌다. 0.22는 너무 흐려 육지가 통째로 사라졌다.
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

  // === Wire (기도 연결선) ===
  // 선(line)은 항상 켜져 있고, 그 위를 dot이 출발국 → 대상국으로 흐른다.
  wire: {
    // 레퍼런스의 호는 표면에 거의 밀착해 흐른다. 0.34는 너무 높이 떠서 위성 궤도처럼 보였다.
    altitudeScale: 0.16,

    // 지속 표시되는 연결선 (애니메이션 없음)
    line: {
      color: "rgba(96,196,255,0.42)", // Bloom이 밝히므로 원색은 낮춘다
      stroke: 0.13,
    },

    // 선을 따라 이동하는 기도 dot
    dot: {
      color: "#EAD7A6",       // 거의 흰 금색 — Bloom을 거치면 흰 점처럼 빛난다
      stroke: 0.5,
      length: 0.012,
      travelTime: 26000,      // 출발국 → 대상국 1회 이동 시간 (ms)
      maxPerWire: 8,          // wire당 dot 최대 수 (이벤트 많아도 상한)
    },
  },

  // === 도착 국가 펄스 링 ===
  rings: {
    color: "#D8A748",
    maxRadius: 3.4,           // Bloom이 크기를 키우므로 원본은 작게
    propagationSpeed: 1.4,
    repeatPeriod: 1800,
  },

  // === 국가 이름 라벨 ===
  // 화면상 지구본 크기는 대략 1/altitude에 비례한다.
  // 따라서 글자 크기도 scalePx / altitude로 잡아야 축소 시 같이 작아진다.
  labels: {
    scalePx: 24,  // altitude 1.0일 때의 기준 크기(px)
    minPx: 9,     // 최대 축소 시 하한
    maxPx: 22,    // 최대 확대 시 상한
  },

  // === 회전 ===
  rotation: {
    autoRotateSpeed: 0.3,     // 초당 0.3도
    zoomSpeed: 1.4,
    minDistance: 101,
    maxDistance: 600,
  },
} as const;

// 타입 추출 (다른 파일에서 사용 시)
export type GlobeConfig = typeof GLOBE_CONFIG;
