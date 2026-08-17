# Country Data Pipeline

국가 기본 정보(지도·국기·정치·문화·사회·경제)를 위키백과/위키데이터에서 수집하는 파이프라인.

## 흐름

```
npm run collect:all
  → Wikidata SPARQL (면적·통화·시간대·수도·국가번호·주행방향·TLD)
  → Wikipedia REST API (국가 상세 요약)
  → Natural Earth GeoJSON (국가 경계, data/ 필요)
  → output/*.jsonl 저장
  → output/seed.sql 생성 (draft 상태)
  → supabase CLI로 적용
```

## 사용법

```bash
cd scripts/country-data
npm install

# 1. Natural Earth 국가 경계 파일 준비 (1회)
mkdir -p data
curl -L -o data/ne_110m_admin_0_countries.geojson \
  https://raw.githubusercontent.com/nvkelso/natural-earth-vector/master/geojson/ne_110m_admin_0_countries.geojson

# 2. 수집 실행
npm run collect

# 3. SQL 시드 생성
npm run generate:sql
```

## 적용 (분기별 갱신)

```bash
# 출처 등록 (없으면)
psql "$DATABASE_URL" -f output/seed.sql   # 또는 supabase CLI

# 게시는 관리자 페이지에서 draft → published 전환
# (SECURITY.md §6: 초안 → 검토 → 게시)
```

## 산출물

| 파일 | 내용 |
|---|---|
| `output/countries.jsonl` | 기본 팩트 (면적·통화·시간대 등) |
| `output/details.jsonl` | 국가 상세 (정치·경제·사회 요약) |
| `output/geo.jsonl` | 국가 경계 GeoJSON |
| `output/seed.sql` | 생성된 SQL 시드 (draft 상태) |

## 원칙

- **모든 행은 draft 상태로 저장** → 관리자 페이지에서 검토 후 게시
- 출처·기준 연도 포함 (`sources` 테이블)
- 멱등성: `on conflict ... do update` — 재실행 안전
- 위키데이터/Wikipedia 데이터는 CC BY-SA/CC0 — 출처 표시 필수 (SECURITY.md §6)

## 대상 국가

30개 핵심 국가 (로드맵 §5.2): AF, BD, CN, IN, ID, IR, IQ, KP, LA, MM, NP, NG, PK, SO, SY, TR, VN, YE, SD + ET, ER, UZ, KZ, TJ, KG, TM, AZ, GE, AM, LB

## 후속 단계

- Playwright 기반 본문 크롤링 (2차 확장)
- GitHub Actions cron 자동화 (분기 자동 갱신)
- 전체 196개국 확장
