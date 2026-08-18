// moon — 실시간 달. 위치는 지하점(sublunar point), 위상은 태양 방향에서 자동으로 나온다.
//
// 거리 압축: 실제 달은 지구 반지름의 약 60배 거리에 있다. globe.gl의 지구 반지름이 100이므로
// 실제 비율이면 6,000 단위인데 카메라 최대 거리가 600이라 화면에 아예 들어오지 않는다.
// 그래서 거리와 크기를 함께 압축한다 — 천문 정확도가 아니라 화면 구성이 목적인 값이다.
import {
  Mesh,
  ShaderMaterial,
  SphereGeometry,
  TextureLoader,
  SRGBColorSpace,
  Vector3,
} from "three";

const vertexShader = /* glsl */ `
  varying vec2 vUv;
  varying vec3 vNormal;
  void main() {
    vUv = uv;
    vNormal = normalize(mat3(modelMatrix) * normal);  // 월드 공간 — 태양 벡터와 같은 공간
    gl_Position = projectionMatrix * modelViewMatrix * vec4(position, 1.0);
  }
`;

const fragmentShader = /* glsl */ `
  uniform sampler2D uMap;
  uniform vec3  uSunDir;
  uniform float uStrength;
  varying vec2 vUv;
  varying vec3 vNormal;

  void main() {
    // 태양이 비추는 면만 밝다 → 위상(초승달·보름달)이 저절로 생긴다
    float lit = max(dot(normalize(vNormal), uSunDir), 0.0);
    vec3 col = texture2D(uMap, vUv).rgb * (0.02 + 0.98 * lit) * uStrength;
    gl_FragColor = vec4(col, 1.0);
  }
`;

export interface MoonOptions {
  textureUrl: string;
  /** 지구 중심에서의 거리 (globe.gl 단위, 지구 반지름 = 100) */
  distance: number;
  radius: number;
  strength: number;
}

export interface MoonObject {
  mesh: Mesh;
  setSunDirection(dir: [number, number, number]): void;
  setPosition(dir: [number, number, number]): void;
  dispose(): void;
}

export function createMoon(opts: MoonOptions): MoonObject {
  const texture = new TextureLoader().load(opts.textureUrl);
  texture.colorSpace = SRGBColorSpace;

  const geometry = new SphereGeometry(opts.radius, 48, 24);
  const material = new ShaderMaterial({
    uniforms: {
      uMap: { value: texture },
      uSunDir: { value: new Vector3(1, 0, 0) },
      uStrength: { value: opts.strength },
    },
    vertexShader,
    fragmentShader,
  });

  const mesh = new Mesh(geometry, material);

  return {
    mesh,
    setSunDirection: ([x, y, z]) => {
      (material.uniforms.uSunDir.value as Vector3).set(x, y, z).normalize();
    },
    setPosition: ([x, y, z]) => {
      mesh.position.set(x, y, z).normalize().multiplyScalar(opts.distance);
      // 지구를 향하도록 — 달은 조석 고정이라 늘 같은 면을 보인다
      mesh.lookAt(0, 0, 0);
    },
    dispose: () => {
      geometry.dispose();
      material.dispose();
      texture.dispose();
    },
  };
}
