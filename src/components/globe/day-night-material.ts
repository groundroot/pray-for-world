// day-night-material — 실시간 태양 방향으로 낮/밤이 갈리는 지구 표면
//
// 낮면은 위성 사진(Blue Marble), 밤면은 야간 불빛(Black Marble).
// 둘을 태양 방향과 법선의 내적으로 섞고, 경계는 박명(twilight) 폭만큼 부드럽게 넘긴다.
//
// 좌표계: three-globe의 polar2Cartesian과 같은 오브젝트 공간을 쓴다
//   x = cos(lat)·sin(lng), y = sin(lat), z = cos(lat)·cos(lng)
// celestial.ts의 toDirection이 같은 규약으로 벡터를 만든다.
import {
  ShaderMaterial,
  TextureLoader,
  SRGBColorSpace,
  Vector3,
  type Texture,
} from "three";

const vertexShader = /* glsl */ `
  varying vec2 vUv;
  varying vec3 vNormal;
  void main() {
    vUv = uv;
    // three-globe는 지구 메시를 rotation.y = -PI/2로 돌려놓는다 (본초자오선을 +Z로).
    // 따라서 오브젝트 공간 법선을 그대로 쓰면 태양 벡터와 90도 어긋난다.
    // modelMatrix로 월드 공간에 옮겨 polar2Cartesian과 같은 공간에서 비교한다.
    vNormal = normalize(mat3(modelMatrix) * normal);
    gl_Position = projectionMatrix * modelViewMatrix * vec4(position, 1.0);
  }
`;

const fragmentShader = /* glsl */ `
  uniform sampler2D uDay;
  uniform sampler2D uNight;
  uniform sampler2D uSpecular;
  uniform vec3  uSunDir;
  uniform float uNightStrength;
  uniform float uDayStrength;
  uniform float uTwilight;   // 박명 폭 (내적 단위)

  varying vec2 vUv;
  varying vec3 vNormal;

  void main() {
    vec3 n = normalize(vNormal);
    float cosSun = dot(n, uSunDir);

    // 낮/밤 혼합. 실제 지구의 박명대는 위도에 따라 다르지만 여기서는 폭 하나로 근사한다.
    float day = smoothstep(-uTwilight, uTwilight, cosSun);

    vec3 dayTex   = texture2D(uDay, vUv).rgb;
    vec3 nightTex = texture2D(uNight, vUv).rgb;

    // 낮면 — 램버트를 그대로 쓰면 태양직하점만 밝고 나머지 낮면이 어둡게 죽는다.
    // 지수를 낮춰 감쇠를 완만하게 만들어 낮 지역 전체가 낮으로 읽히게 한다.
    float lambert = pow(max(cosSun, 0.0), 0.55);
    vec3 lit = dayTex * (0.28 + 0.72 * lambert) * uDayStrength;

    // 바다 반사 — 태양직하점 아주 좁은 범위에서만. 지수가 낮으면 넓게 번져
    // 낮면 전체가 뿌연 회색으로 덮인다.
    float ocean = texture2D(uSpecular, vUv).r;
    lit += ocean * pow(max(cosSun, 0.0), 28.0) * 0.16;

    // 밤면 — 도시 불빛만 자체 발광. 태양 쪽으로 갈수록 사라진다.
    vec3 lights = nightTex * uNightStrength;

    gl_FragColor = vec4(mix(lights, lit, day), 1.0);
  }
`;

export interface DayNightOptions {
  dayUrl: string;
  nightUrl: string;
  specularUrl: string;
  nightStrength: number;
  dayStrength: number;
  twilight: number;
}

export interface DayNightMaterial extends ShaderMaterial {
  /** 태양 방향 갱신 (오브젝트 공간 단위 벡터) */
  setSunDirection(dir: [number, number, number]): void;
}

export function createDayNightMaterial(opts: DayNightOptions): DayNightMaterial {
  const loader = new TextureLoader();
  const load = (url: string): Texture => {
    const t = loader.load(url);
    // 사진 텍스처는 sRGB. WebGL2에서 하드웨어가 디코드해 셰이더엔 선형 값이 들어온다.
    t.colorSpace = SRGBColorSpace;
    return t;
  };

  const material = new ShaderMaterial({
    uniforms: {
      uDay: { value: load(opts.dayUrl) },
      uNight: { value: load(opts.nightUrl) },
      uSpecular: { value: load(opts.specularUrl) },
      uSunDir: { value: new Vector3(1, 0, 0) },
      uNightStrength: { value: opts.nightStrength },
      uDayStrength: { value: opts.dayStrength },
      uTwilight: { value: opts.twilight },
    },
    vertexShader,
    fragmentShader,
  }) as DayNightMaterial;

  material.setSunDirection = ([x, y, z]) => {
    (material.uniforms.uSunDir.value as Vector3).set(x, y, z).normalize();
  };

  return material;
}
