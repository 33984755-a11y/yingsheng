#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

status=0
scan_paths=(Package.swift Sources Tests Resources script README.md README.en.md Assets)
pattern='Bugu|布谷|LearnPrompt|com\.learnprompt|learnprompt\.pro|\.bugu|bugu-bridge|bugu-pack|bugu:'

if matches=$(rg -n -i "$pattern" "${scan_paths[@]}" \
  -g '!AppIcon.iconset/**' \
  -g '!*.md' \
  -g '!check_brand_residue.sh' \
  -g '!check_chinese_ui.sh' 2>/dev/null); then
  echo "旧品牌仍存在于运行代码或构建资源："
  echo "$matches"
  status=1
fi

if names=$(find Sources Tests Resources Assets -depth \
  \( -iname '*bugu*' -o -iname '*布谷*' \) -print 2>/dev/null); [[ -n "$names" ]]; then
  echo "旧品牌仍存在于文件或目录名称："
  echo "$names"
  status=1
fi

if readme_matches=$(rg -n -i 'LearnPrompt|learnprompt\.pro|github\.com/LearnPrompt|Bugu|布谷' README.md README.en.md 2>/dev/null); then
  echo "README 仍含旧品牌或上游营销链接："
  echo "$readme_matches"
  status=1
fi

if [[ "$status" -ne 0 ]]; then
  exit "$status"
fi

echo "品牌残留检查通过：运行代码、资源名称和 README 均已切换为应声。"
