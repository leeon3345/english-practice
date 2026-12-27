#!/usr/bin/env bash
# 이메일, 키, 내 컴퓨터 경로, 비공개 링크, 학습 기록 백업이 들어 있으면 배포를 멈춥니다.
set -euo pipefail
cd "$(dirname "$0")/.."

pattern='[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+\.(com|net|org|kr|io|dev)|/Users/[A-Za-z0-9]|/home/[a-z]+/|claude\.ai/(artifact|code)/|AIza[0-9A-Za-z_-]{30}|gh[pousr]_[A-Za-z0-9]{30}|github_pat_|sk-[A-Za-z0-9-]{20}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY'

# 규칙이 적힌 이 파일은 빼고 git이 관리하는 모든 파일을 봅니다.
if git grep -InE "$pattern" -- . ':!scripts/check-private.sh' | cut -c1-200; then
  echo "::error::개인정보로 보이는 내용이 있어 배포를 멈췄습니다."
  exit 1
fi

if git ls-files | grep -E '(youngki-writing-backup.*\.json|\.env|\.pem|\.key|백업\.html)$'; then
  echo "::error::올리면 안 되는 파일이 있어 배포를 멈췄습니다."
  exit 1
fi
echo "개인정보로 보이는 내용이 없습니다."
