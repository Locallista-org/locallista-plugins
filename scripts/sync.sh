#!/usr/bin/env bash
# Copies the shared skill into both plugin folders (and README/LICENSE into anthropic/),
# then builds the OpenAI upload ZIP. Edit files in shared/ only.
#
#   scripts/sync.sh          sync and build dist/locallista-openai-<version>.zip
#   scripts/sync.sh --check  exit 1 if a plugin folder has drifted from shared/ (for CI)
set -euo pipefail
cd "$(dirname "$0")/.."

targets=(anthropic openai)
ver() { python3 -c 'import json,sys;print(json.load(open(sys.argv[1]))["version"])' "$1"; }

if [[ "${1:-}" == "--check" ]]; then
  status=0
  for t in "${targets[@]}"; do
    diff -r shared/skills "$t/skills" >/dev/null || { echo "$t/skills differs from shared/skills"; status=1; }
  done
  for f in README.md LICENSE; do
    cmp -s "shared/$f" "anthropic/$f" || { echo "anthropic/$f differs from shared/$f"; status=1; }
  done
  a=$(ver anthropic/.claude-plugin/plugin.json); o=$(ver openai/plugin.json)
  [[ "$a" == "$o" ]] || { echo "versions differ: anthropic $a, openai $o"; status=1; }
  [[ $status -eq 0 ]] && echo "In sync (version $a)."
  exit $status
fi

for t in "${targets[@]}"; do
  rm -rf "$t/skills"
  cp -R shared/skills "$t/skills"
done
cp shared/README.md shared/LICENSE anthropic/
cp shared/icon.png anthropic/.claude-plugin/icon.png
cp shared/icon.png openai/assets/locallista-icon.png

out="dist/locallista-openai-$(ver openai/plugin.json).zip"
mkdir -p dist && rm -f "$out"
(cd openai && zip -qrX "../$out" . -x '.DS_Store' '*/.DS_Store')
echo "Synced. OpenAI package: $out"
