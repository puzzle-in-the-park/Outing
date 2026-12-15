#!/usr/bin/env bash
# 저장소 라벨과 마일스톤을 한 번에 만드는 스크립트 (여러 번 실행해도 안전)
# 사용법 (Dev Container 터미널): gh auth login  →  bash .github/setup-labels-and-milestones.sh
set -euo pipefail

label() { gh label create "$1" --color "$2" --description "$3" --force; }

# 영역
label backend      1d76db "Spring Boot 백엔드"
label frontend     0e8a16 "React 프론트엔드"
label infra        5319e7 "Docker, 배포, 개발 환경"
# 종류
label feature      a2eeef "새 기능·개선"
label bug          d73a4a "의도와 다르게 동작"
label chore        cfd3d7 "설정·리팩터링·버전 업그레이드"
label docs         0075ca "문서"
label security     b60205 "보안"
# 자동화
label dependencies 0366d6 "Dependabot 의존성 업데이트"
label ci           000000 "GitHub Actions"

milestone() {
  gh api "repos/{owner}/{repo}/milestones" -f title="$1" -f description="$2" >/dev/null \
    && echo "milestone created: $1" \
    || echo "milestone exists (skip): $1"
}

milestone "v0.1" "API 핵심 기능: 여행 기록 CRUD REST API + API 문서"
milestone "v0.3" "React 화면: 목록·상세·작성 화면이 API와 연결"
milestone "v0.5" "서비스 형태: 로그인·사진·검색까지 로컬에서 전체 동작"
milestone "v1.0" "정식 오픈: 실제 도메인에서 서비스 시작"
