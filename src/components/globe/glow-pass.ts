// glow-pass — 단일 패스 글로우 (UnrealBloomPass 대체)
//
// 왜 직접 만들었나:
// UnrealBloomPass는 밉 5단계를 내려갔다 올라오며 풀스크린 패스를 10회 이상 돌린다.
// 실측 결과 그 비용이 해상도와 무관했다 — DPR을 2→1.5로(픽셀 44%↓), 블룸 내부 해상도를
// 1/2로 줄여도 p50이 25ms에서 꿈쩍하지 않았다. 즉 fill이 아니라 패스 수(드라이버 오버헤드)가
// 병목이다.
//
// 그래서 거래를 뒤집는다: 패스는 1회, 대신 그 안에서 여러 번 샘플링한다.
// 탭은 fill 비용이고, 우리는 fill에 여유가 있다.
import { ShaderPass } from "three/examples/jsm/postprocessing/ShaderPass.js";
import { NoBlending, Vector2 } from "three";

export interface GlowOptions {
  strength: number;
  radius: number;    // 글로우 반경 (픽셀)
  threshold: number; // 이 밝기 이상만 번진다
  taps: number;      // 나선 샘플 수
}

const vertexShader = /* glsl */ `
  varying vec2 vUv;
  void main() {
    vUv = uv;
    gl_Position = projectionMatrix * modelViewMatrix * vec4(position, 1.0);
  }
`;

const fragmentShader = /* glsl */ `
  uniform sampler2D tDiffuse;
  uniform vec2  uTexel;      // 1 / 해상도
  uniform float uStrength;
  uniform float uRadius;
  uniform float uThreshold;
  varying vec2 vUv;

  const float GOLDEN = 2.39996323;  // 황금각 — 적은 샘플로 고른 원반 분포
  const float KNEE   = 0.28;        // threshold 부근을 부드럽게

  float luma(vec3 c) { return dot(c, vec3(0.2126, 0.7152, 0.0722)); }

  // 패스가 2개 이상이면 씬은 선형 렌더타깃에 그려지고, 렌더러의 자동 sRGB 변환은
  // 이 raw ShaderMaterial에 적용되지 않는다. OutputPass를 두면 패스가 하나 더 느니
  // 여기서 직접 변환한다. three의 colorspace 청크는 렌더러가 주입하는 define에
  // 의존해 ShaderPass에서 깨지므로 쓰지 않는다.
  vec3 linearToSRGB(vec3 c) {
    c = max(c, vec3(0.0));
    return mix(c * 12.92,
               1.055 * pow(c, vec3(1.0 / 2.4)) - 0.055,
               step(vec3(0.0031308), c));
  }

  // 밝은 부분만 남긴다 (soft knee — 딱 잘라내면 경계가 계단처럼 보인다)
  vec3 brightPass(vec3 c) {
    return c * smoothstep(uThreshold, uThreshold + KNEE, luma(c));
  }

  void main() {
    vec4 base = texture2D(tDiffuse, vUv);

    // 프래그먼트마다 나선을 조금씩 돌려 샘플 수가 적을 때 생기는 밴딩을 흩뜨린다
    float jitter = fract(sin(dot(gl_FragCoord.xy, vec2(12.9898, 78.233))) * 43758.5453) * GOLDEN;

    vec3  acc  = vec3(0.0);
    float wsum = 0.0;

    for (int i = 0; i < TAPS; i++) {
      float t = (float(i) + 0.5) / float(TAPS);
      float a = float(i) * GOLDEN + jitter;
      // sqrt(t) → 원반 위 균등 분포. 그냥 t를 쓰면 중심에 몰린다.
      vec2 off = vec2(cos(a), sin(a)) * sqrt(t) * uRadius * uTexel;

      float w = 1.0 - t;                       // 중심에 가까울수록 무겁게
      acc  += brightPass(texture2D(tDiffuse, vUv + off).rgb) * w;
      wsum += w;
    }

    vec3 glow = acc / max(wsum, 0.0001) * uStrength;

    // 캔버스는 투명 배경이다. 글로우는 지구본 실루엣 바깥으로도 번져야 하므로
    // 알파도 함께 올린다. 안 그러면 합성 단계에서 바깥쪽 글로우가 지워진다.
    float alpha = clamp(base.a + luma(glow), 0.0, 1.0);

    gl_FragColor = vec4(linearToSRGB(base.rgb + glow), alpha);
  }
`;

/** 단일 패스 글로우. 해상도가 바뀌면 새로 만든다 (uTexel이 상수로 들어간다). */
export function createGlowPass(
  width: number,
  height: number,
  { strength, radius, threshold, taps }: GlowOptions
): ShaderPass {
  const pass = new ShaderPass({
    // TAPS는 GLSL 루프 상한이라 상수여야 한다 → defines로 주입
    defines: { TAPS: Math.max(1, Math.round(taps)) },
    uniforms: {
      tDiffuse: { value: null },
      uTexel: { value: new Vector2(1 / width, 1 / height) },
      uStrength: { value: strength },
      uRadius: { value: radius },
      uThreshold: { value: threshold },
    },
    vertexShader,
    fragmentShader,
  });
  // transparent를 켜면 안 된다. 풀스크린 쿼드가 블렌딩 대상이 되어 대기 림처럼
  // 알파가 낮은 픽셀이 합성 과정에서 지워진다. 블렌딩 없이 RGBA를 그대로 써야 한다.
  pass.material.transparent = false;
  pass.material.blending = NoBlending;
  return pass;
}
