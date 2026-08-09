# Pray for World — AI Architecture

> **Every Nation. Every Language. Every Day. Pray for World.**

본 문서는 Pray for World의 AI 활용 아키텍처를 정의한다.
**MVP 0.1에서는 AI를 구현하지 않는다.** 다만 추후 DeepSeek, Qwen, GLM, MiniMax 등 저비용 제공자로의 전환이 코드 변경 없이 되도록 **Provider Abstraction**을 지금 설계해 둔다.

---

## 1. AI 원칙

1. **AI는 서버에서만 실행** — API 키 노출 금지, 클라이언트 직접 호출 금지.
2. **Provider Abstraction** — 특정 제공자에 묶이지 않는다. 저비용·고품질 제공자를 전략적으로 혼합 사용.
3. **Source → AI → Human Review → Publish** — AI가 검증 없이 공개 데이터를 만들지 않는다.
4. **AI 판단은 신학적 판단이 아님** — 기도문 초안 등은 초교파 Prayer Guideline에 기반하며, 최종 판단은 사람(에디터)이 한다.
5. **투명성** — AI가 만든 콘텐츠는 `AI TRANSLATED` 등으로 명시. 사람 검증 시 `Human Verified`로 전환.
6. **개인정보 보호** — AI 파이프라인 전달 전 비식별화. 민감 데이터는 AI에 보내지 않는다.

---

## 2. AI 사용 영역 (로드맵 기준)

| 영역 | 설명 | MVP | V1.5 | V2+ |
|---|---|---|---|---|
| Translation | 콘텐츠 다국어 번역 | — | ● | ● |
| STT (Speech-to-Text) | 음성 기도 텍스트화 | — | ● | ● |
| Content Classification | 위기 정보 분류 | — | — | ● |
| Moderation | 욕설·혐오·개인정보 탐지 | — | ● | ● |
| PII Detection | 개인정보 탐지 | — | ● | ● |
| Duplicate Detection | 중복 기도제목 탐지 | — | — | ● |
| Prayer Draft | 기도문 초안 생성 | — | — | ● |
| Summarization | 기도제목·위기 요약 | — | — | ● |

---

## 3. 핵심: AI Provider Abstraction

### 3.1 개념

```text
[ Application (Next.js server) ]
        │
        ▼
[ AI Service Layer ]  ── 공통 인터페이스
   translate() / transcribe() / classify() / moderate() / summarize() / draft()
        │
        ├── Provider: DeepSeek   (저비용 번역/분류)
        ├── Provider: Qwen       (번역/분류)
        ├── Provider: GLM        (번역/분류)
        ├── Provider: MiniMax    (STT 등 음성 계열)
        └── Provider: Anthropic/OpenAI (고품질 보조, 선택)
```

### 3.2 구현 구조

```text
src/lib/ai/
├── types.ts          # 공통 인터페이스 + 결과 타입
├── config.ts         # provider 등록, 활성 provider 선택, 라우팅 규칙
├── service.ts        # AI Service Layer (라우팅·폴백·재시도·측정)
└── providers/
    ├── types.ts      # Provider 인터페이스 (공통 계약)
    ├── deepseek.ts
    ├── qwen.ts
    ├── glm.ts
    ├── minimax.ts
    └── index.ts      # 제공자 목록 등록
```

### 3.3 공통 인터페이스 (types.ts)

```ts
// 제공자가 반드시 구현해야 하는 계약
interface AIProvider {
  id: string;                       // 'deepseek', 'qwen', ...
  capabilities: AICapability[];     // ['translate', 'stt', 'classify', ...]
  translate(input: TranslateInput): Promise<TranslateOutput>;
  transcribe?(input: TranscribeInput): Promise<TranscribeOutput>;  // STT
  classify?(input: ClassifyInput): Promise<ClassifyOutput>;
  moderate?(input: ModerateInput): Promise<ModerateOutput>;
  summarize?(input: SummarizeInput): Promise<SummarizeOutput>;
  draft?(input: DraftInput): Promise<DraftOutput>;
}

type AICapability =
  | 'translate' | 'stt' | 'classify'
  | 'moderate' | 'summarize' | 'draft';

interface AIConfig {
  provider: string;          // 활성 provider id (env로 변경)
  model?: string;
  apiKeyEnv: string;         // 환경 변수 이름
  options?: Record<string, unknown>;
}
```

### 3.4 라우팅 (config.ts)

- 작업(capability)별로 우선 제공자를 설정한다.
- 예: 번역=DeepSeek(저비용), STT=MiniMax, 고품질 번역 보정=Anthropic(선택).
- **장애 폴백**: 1차 제공자 실패 시 2차 제공자로 자동 폴백.
- **비용 측정**: 호출당 토큰·비용을 로그로 기록(운영 지표).
- **비활성화**: `.env`에 키가 없으면 해당 capability 비활성화. AI 없이도 서비스가 정상 동작해야 한다(MVP 목표).

```ts
// config 예시
export const aiConfig: AIConfig = {
  providers: {
    translate:  { provider: 'deepseek', model: 'deepseek-chat', apiKeyEnv: 'DEEPSEEK_API_KEY' },
    transcribe: { provider: 'minimax',  model: '...',           apiKeyEnv: 'MINIMAX_API_KEY' },
    classify:   { provider: 'qwen',     model: '...',           apiKeyEnv: 'QWEN_API_KEY' },
  },
  fallback: { translate: ['qwen', 'glm'] },
};
```

---

## 4. 핵심 AI 파이프라인 (향후)

### 4.1 번역 (Translation)

```text
원문 (ko/en)
  → detect language
  → translate (provider)
  → 저장: translations 테이블 + is_ai_translated = true
  → (사람 검증 시) Human Verified로 전환
```

- 번역 결과는 `*_translations` 테이블에 저장. 재번역은 diff·버전 관리(향후).
- 표시 배지: `AI TRANSLATED` → `✓ Human Verified`.
- **비동기 처리**: AI 호출은 즉시 응답이 필요 없는 경우 Supabase Edge Function / 큐(향후)에서 처리. 사용자 요청 블로킹 금지.

### 4.2 음성 기도 (Voice Prayer → STT)

```text
Audio (Supabase Storage)
  → transcribe (provider)
  → language detection
  → 번역 (선택)
  → moderation
  → publish
```

- 원본 오디오·STT 텍스트·번역문·공개 범위를 **별도로 저장** (DATABASE_SCHEMA.md §7.1).
- 사용자 삭제 시 오디오·텍스트·번역 전부 삭제.

### 4.3 데이터 분류 (Content Classification)

계획서 §32 데이터 파이프라인:

```text
External Source → Crawler/API → Raw Data → AI Classification
→ Editor Review → Prayer Content → Translation → Publish
```

- AI는 분류 초안만 생성. **에디터 검토 후 공개**.

### 4.4 기도문 초안 (Prayer Draft, V2+)

- 국가 데이터 + 검증된 기도제목 기반으로 초안 생성.
- 초교파 Prayer Guideline을 먼저 구축(신학적 편향 방지).
- 초안은 에디터 검토 후 제공.

---

## 5. AI 보안 (AI_ARCHITECTURE 전용)

1. **키 관리**: provider API 키는 서버 환경 변수에만. `.env` gitignore.
2. **비식별화**: AI로 보내는 텍스트에서 이름·연락처·정확한 위치 제거.
3. **민감 국가 정책**: 고위험 국가 데이터는 AI 처리 시에도 최소 데이터만 전달(또는 로컬 규칙으로 우회).
4. **출력 검증**: AI 출력 스키마 검증(Zod). 예상 밖 구조는 폐기.
5. **PII Detection**: AI 파이프라인 이전에 PII 탐지 → 제거 또는 차단.
6. **감사**: 어떤 provider·모델·언제·무슨 입력을 처리했는지 로그(개인정보는 제외).
7. **데이터 보존**: AI 제공자에 입력이 로깅/학습에 사용될 수 있음을 가정하고, 민감 데이터를 보내지 않는다. 제공자 정책에 따라 비학습 옵션 설정.

---

## 6. Vendor Lock-in 방지

- 모든 AI 호출은 `AIProvider` 인터페이스를 통해. 도메인 코드는 provider id를 알지 못한다.
- provider별 차이(모델명, 파라미터)는 각 provider 구현 내부에 격리.
- `config.ts`의 env 기반 설정으로 **배포 시점에 provider 전환** 가능.
- 한 provider의 API 종료/가격 변동 시 구현 파일 교체만으로 대응.
- 표준 포맷(OpenAI-compatible API 등) 지원 제공자는 공용 HTTP 클라이언트 재사용 가능.

---

## 7. MVP 0.1 구현 범위

MVP 0.1에는 **AI 기능 없음**. 그러나 다음을 미리 배치한다:

- `src/lib/ai/` 디렉토리 + 인터페이스 정의 (구현 없음)
- `AIProvider` 타입 계약 (문서상)
- `.env.example`에 미래 키 자리(주석) 표기
- `is_ai_translated` 컬럼 준비 (스키마상)

이로써 V1.5에서 provider 구현 추가만으로 기능이 켜지도록 한다.

---

## 8. 운영·비용 관리 (향후)

- **비용 대시보드**: capability × provider × 월별 비용 추적.
- **캐시**: 번역 결과는 DB에 저장 → 재호출 최소화. 동일 콘텐츠 재번역 방지.
- **배치**: 대량 번역은 큐(Edge Function + DB)로 처리.
- **Rate Limit**: provider별 요청 제한 모니터링.

---

## 9. 권장 제공자 후보 (향후 평가)

| 제공자 | 강점 | 후보 용도 |
|---|---|---|
| DeepSeek | 저비용, 우수한 번역·추론 | 번역, 분류, 기도문 초안 |
| Qwen | 다국어(특히 아시아) 성능 | 번역, 분류 |
| GLM (Zhipu) | 비용 효율 | 분류, 요약 |
| MiniMax | 음성(ASR/TTS) 계열 | STT |
| (선택) Anthropic/OpenAI | 고품질 | 고품질 번역 보정, 에디터 도구 |

- 실제 선택은 벤치마크(번역 품질·비용·지연)로 결정. 이 문서는 경로만 고정한다.
