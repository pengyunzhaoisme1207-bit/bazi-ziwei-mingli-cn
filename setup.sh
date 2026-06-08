#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="bazi-ziwei-mingli-cn"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

TARGETS=()
LABELS=()

add_target() {
  local path="$1"
  local label="$2"
  TARGETS+=("$path")
  LABELS+=("$label")
}

if [ -d "$HOME/.claude" ] || command -v claude >/dev/null 2>&1; then
  add_target "$HOME/.claude/skills" "Claude Code"
fi

if [ -d "$HOME/.agents" ] || command -v codex >/dev/null 2>&1; then
  add_target "$HOME/.agents/skills" "Codex / OpenAI Agents"
fi

if [ -d "$HOME/.config/opencode" ] || command -v opencode >/dev/null 2>&1; then
  add_target "$HOME/.config/opencode/skills" "opencode"
fi

if [ -d "$HOME/.hermes" ]; then
  add_target "$HOME/.hermes/skills/08-external-skills" "Hermes"
fi

if [ -d "$HOME/.openclaw" ] || command -v openclaw >/dev/null 2>&1; then
  add_target "$HOME/.openclaw/skills" "OpenClaw"
fi

if [ "${#TARGETS[@]}" -eq 0 ]; then
  add_target "$HOME/.claude/skills" "Claude Code default"
fi

echo "中文八字命理 Skill 安装器"
echo
echo "将安装到："
for i in "${!TARGETS[@]}"; do
  echo "  - ${LABELS[$i]}: ${TARGETS[$i]}/$SKILL_NAME"
done
echo

for target_dir in "${TARGETS[@]}"; do
  mkdir -p "$target_dir"
  target_path="$target_dir/$SKILL_NAME"

  if [ -e "$target_path" ] || [ -L "$target_path" ]; then
    backup_path="${target_path}.bak.$(date +%Y%m%d%H%M%S)"
    echo "已存在：$target_path"
    echo "备份到：$backup_path"
    mv "$target_path" "$backup_path"
  fi

  mkdir -p "$target_path"
  tar --exclude='.git' --exclude='books' --exclude='lightrag' -C "$SCRIPT_DIR" -cf - . | tar -C "$target_path" -xf -

  if [ ! -f "$target_path/SKILL.md" ]; then
    echo "安装失败：$target_path/SKILL.md 不存在"
    exit 1
  fi

  echo "已安装：$target_path"
done

echo
echo "完成。请重启对应 Agent，然后输入："
echo "  /bazi-ziwei-mingli-cn 帮我排八字：公历 1990 年 5 月 15 日上午 10 点，男，北京。"
echo "  或：\$bazi-ziwei-mingli-cn 帮我排八字：公历 1990 年 5 月 15 日上午 10 点，男，北京。"
