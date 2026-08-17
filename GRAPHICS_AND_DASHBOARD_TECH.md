# Pray for World — 웹 그래픽 최적화 & 대시보드 기술 스택 및 연계 가이드

> **작성일**: 2026-08-17
> **목적**: 2026년 기준 최신 웹 그래픽/WebGPU 최적화 기술 스택 조사 결과 정리 및 향후 대시보드/인터랙티브 맵 확장 시 적용 가이드 (Claude & AI 에이전트 핸드오버용)

---

## 1. 2026 웹 그래픽 최적화 핵심 기술 요약

고밀도 실시간 데이터 렌더링 및 60~120fps 유지를 위한 필수 아키텍처 패턴:

1. **Web Worker + OffscreenCanvas (메인 스레드 블로킹 방지)**
   - UI 이벤트 루프와 그래픽 렌더링 루프의 물리적 격리.
   - PWA 모바일 환경 및 저사양 기기에서 UI Jank 원천 차단.

2. **메모리 및 버퍼 최적화 (Zero-Copy & Ring Buffer)**
   - **Transferable Objects / SharedArrayBuffer**: 스레드 간 데이터 복사 비용 최소화.
   - **GPU Circular (Ring) Buffers**: 매 프레임 버퍼 재할당 없는 순환 갱신으로 GC(Garbage Collection) 프리징 방지.

3. **인스턴싱 및 LOD (Level of Detail)**
   - **Instanced Rendering**: 1회 드로우 콜로 수만 개 지점/오브젝트 동시 렌더링.
   - **LTTB (Largest-Triangle-Three-Buckets) / Dynamic LOD**: 줌/팬에 따른 지능형 데이터 다운샘플링.

4. **WebGPU Compute Shader 중심 파이프라인 (WebGL2 폴백)**
   - 데이터 집계, 물리 연산, 필터링을 CPU 대신 GPU Compute Shader로 병렬 처리.

---

## 2. 권장 기술 스택 및 GitHub 레포지토리

| 분류 | 라이브러리 / 도구 | GitHub 링크 및 특징 |
| :--- | :--- | :--- |
| **GIS / 지리공간 맵** | **deck.gl** / **luma.gl** | [visgl/deck.gl](https://github.com/visgl/deck.gl)<br>• 대규모 지리공간 데이터, 국가별 레이어, 포인트 클라우드 렌더링 업계 표준 (WebGL/WebGPU 지원) |
| **3D 지구본 / 인터랙티브** | **Three.js** / **Babylon.js** | [mrdoob/three.js](https://github.com/mrdoob/three.js)<br>• 글로벌 3D Globe 인터랙션 및 기도 씬 구성 |
| **고밀도 실시간 차트** | **ChartGPU** / **uPlot** | [ChartGPU/ChartGPU](https://github.com/ChartGPU/ChartGPU), [leeoniya/uPlot](https://github.com/leeoniya/uPlot)<br>• ChartGPU: WebGPU Compute Shader 기반 초고속 대규모 시계열<br>• uPlot: 초경량 Canvas2D 기반 차트 |
| **네트워크 / 관계망** | **GraphGPU** / **Sigma.js** | [drkameleon/GraphGPU](https://github.com/drkameleon/GraphGPU), [jacomyal/sigma.js](https://github.com/jacomyal/sigma.js)<br>• 노드/엣지 기반 선교/기도 네트워크 시각화 |

---

## 3. `Pray for World` 프로젝트 적용 방안 및 로드맵 연계

### ⚠️ MVP 0.1 범위 규칙 준수 사항
- 현재 MVP 0.1은 **개인 기도 추적(Text/UI 중심, 모바일 PWA 최적화)** 에 집중되어 있으며, **실시간 기도 맵 및 글로벌 피드는 Out of Scope**입니다.
- 따라서 현재 단계에서는 불필요한 무거운 그래픽 엔진을 번들에 포함하지 않고, **아키텍처 경계 정의 및 경량 시각화**부터 단계적으로 접근합니다.

### 단계별 적용 계획

#### [Phase 1] MVP 0.1: My Prayer Dashboard (개인 대시보드)
- **적용 기술**: 경량 Canvas2D / Tailwind / Lucide 아이콘 / 필요 시 경량 차팅(`uPlot` 또는 순수 CSS/SVG 기반 게이지).
- **목표**: 모바일 환경에서 번들 크기 최소화 및 빠른 초기 로딩 보장.
- **연계 데이터**: 개인 기도 통계(기도일 수, 완료 국가 수, 총 기도 시간, 세션 로그).

#### [Phase 2] Post-MVP / v0.2+: Interactive Country Map & Global Prayer Visualizer
- **적용 기술**: `deck.gl` 또는 경량 3D Globe (`three.js` + `OffscreenCanvas`).
- **구조**:
  - `src/features/map/`: 지리공간 렌더링 모듈 캡슐화.
  - Web Worker 기반으로 국가별 데이터(`countries`, `country_stats`) 지연 로딩.
  - 국가 클릭 시 라우팅(`/ko/world/[code]`) 연계.

#### [Phase 3] Future: Real-time Global Prayer Grid & Network
- **적용 기술**: WebGPU/WebGL2 인스턴스 렌더링 + WebSocket/Supabase Realtime.
- **구조**: 링 버퍼 기반의 전 세계 실시간 기도 펄스(Pulse) 및 파티클 효과 시각화.

---

## 4. Claude(AI 세션) 연계 참고 사항

1. **현재 작업 우선순위**: MVP 0.1의 Supabase 인증, 국가 리스트/상세(195개국/30개국 시드), 기도 타이머, 개인 대시보드 완성에 집중.
2. **그래픽 컴포넌트 추가 시 원칙**:
   - `features/` 내부에서 캡슐화하여 구현.
   - `"use client"` 격리 및 번들 사이즈 제어 (`next/dynamic` lazy loading 활용).
   - 데이터는 항상 `lib/data-access/` repository 패턴을 준수하여 전달받을 것.
