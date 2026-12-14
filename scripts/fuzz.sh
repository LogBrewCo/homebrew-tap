#!/usr/bin/env bash
# Installs hash-pinned Atheris into a temporary virtual environment and fuzzes
# the repository's public-guard, tool-matrix, and formula syntax parsers.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
work="$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/logbrew-fuzz.XXXXXX")"
trap 'rm -rf "$work"' EXIT

warm_file="$work/warm.txt"
printf 'warm\n' >"$warm_file"
PUBLIC_GUARD_TERMS=$'test\t=LB_FUZZ_CANARY_9821' \
  bash "$root/scripts/public-guard.sh" text "payload=$warm_file" >/dev/null

python3 -m venv "$work/venv"
"$work/venv/bin/python" -m pip install --require-hashes --no-deps -r "$root/tests/fuzz-requirements.txt"

corpus="$work/corpus"
mkdir -p "$corpus"
cp "$root/quality/tool-matrix.toml" "$corpus/tool-matrix.toml"
cp "$root/scripts/public-guard.toml" "$corpus/public-guard.toml"
cp "$root/Formula/logbrew.rb" "$corpus/logbrew.rb"
for workflow in "$root"/.github/workflows/*.yml; do
  cp "$workflow" "$corpus/$(basename "$workflow")"
done

"$work/venv/bin/python" "$root/tests/fuzz_parsers.py" "$corpus" \
  "-max_total_time=${FUZZ_SECONDS:-60}" \
  -rss_limit_mb=2048
