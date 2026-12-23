#!/bin/bash
#
# OneDrive 동기화 대기 스크립트
#
# 원본 스크립트는 아래 문제로 실행되지 않았습니다.
#   - echo 문자열의 따옴표가 닫히지 않음
#   - while 루프의 `do` / `done`, if 문의 `fi` 누락
#   - 동기화가 끝나지 않으면 무한 대기 (타임아웃 없음)
#   - `pgrep -x "OneDrive"`만으로는 앱 번들 헬퍼 프로세스를 놓칠 수 있음
#
# 사용법:
#   ./scripts/onedrive-sync-wait.sh [동기화_경로]
#
# 환경 변수:
#   ONEDRIVE_PATH    감시할 경로 (기본: ~/Library/CloudStorage)
#   POLL_INTERVAL    재확인 주기(초, 기본: 5)
#   SYNC_TIMEOUT     최대 대기 시간(초, 기본: 300, 0이면 무제한)
#   SKIP_PROCESS_CHECK=1  OneDrive 프로세스 확인을 건너뛰고 파일만 감시 (테스트용)
#
# 종료 코드:
#   0 = 동기화 완료(또는 OneDrive 미실행으로 대기 불필요)
#   1 = 타임아웃

set -uo pipefail

ONEDRIVE_PATH="${1:-${ONEDRIVE_PATH:-$HOME/Library/CloudStorage}}"
POLL_INTERVAL="${POLL_INTERVAL:-5}"
SYNC_TIMEOUT="${SYNC_TIMEOUT:-300}"

echo "=== [1/7] OneDrive 동기화 상태 확인 및 대기 ==="

# 미완료 동기화 임시 파일 개수
count_pending() {
    find "$ONEDRIVE_PATH" -type f \
        \( -name '*.sb-*' -o -name '*.tmp' -o -name '*.download' -o -name '*.partial' \) \
        2>/dev/null | wc -l | tr -d '[:space:]'
}

# OneDrive 프로세스 확인
# `pgrep -f OneDrive`는 이 스크립트를 실행한 셸의 명령줄까지 잡아 항상 참이 되므로,
# 정확한 프로세스명(-x)을 먼저 보고 앱 번들 경로로만 보조 검사한다.
onedrive_running() {
    pgrep -x 'OneDrive' >/dev/null 2>&1 && return 0
    pgrep -f '/OneDrive\.app/Contents/' >/dev/null 2>&1
}

if [ "${SKIP_PROCESS_CHECK:-0}" != "1" ] && ! onedrive_running; then
    echo "OneDrive가 실행 중이지 않습니다. 대기를 건너뜁니다."
    exit 0
fi

if [ ! -d "$ONEDRIVE_PATH" ]; then
    echo "동기화 경로를 찾을 수 없습니다: $ONEDRIVE_PATH — 대기를 건너뜁니다."
    exit 0
fi

echo "OneDrive가 실행 중입니다. 미동기화 파일 업로드를 대기합니다..."
echo "감시 경로: $ONEDRIVE_PATH (${POLL_INTERVAL}초 간격, 타임아웃 ${SYNC_TIMEOUT}초)"

elapsed=0
while true; do
    pending="$(count_pending)"
    [ "${pending:-0}" -eq 0 ] && break

    if [ "$SYNC_TIMEOUT" -gt 0 ] && [ "$elapsed" -ge "$SYNC_TIMEOUT" ]; then
        echo "타임아웃(${SYNC_TIMEOUT}초): 아직 ${pending}개 파일이 업로드 중입니다."
        exit 1
    fi

    echo "업로드 진행 중인 파일 ${pending}개가 감지되었습니다. ${POLL_INTERVAL}초 후 재확인합니다... (경과 ${elapsed}초)"
    sleep "$POLL_INTERVAL"
    elapsed=$((elapsed + POLL_INTERVAL))
done

echo "OneDrive 동기화가 완료되었습니다. (경과 ${elapsed}초)"
exit 0
