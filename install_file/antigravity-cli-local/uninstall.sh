#!/usr/bin/env bash
set -euo pipefail

# Uninstall Google Antigravity CLI (official user-level installer).
# Removes only CLI-owned files; keeps ~/.local/bin directory and never touches
# Antigravity App data (~/.gemini/antigravity) or shared ~/.gemini/config.

BIN="$HOME/.local/bin/agy"
CACHE="$HOME/.cache/antigravity"
CLI_DATA="$HOME/.gemini/antigravity-cli"

echo "将删除以下 Antigravity CLI 文件："
echo "  $BIN"
echo "  $CACHE"
echo "  $CLI_DATA"
echo
read -r -p "确认卸载 Antigravity CLI？[y/N] " answer || true
case "$answer" in
  y|Y|yes|YES) ;;
  *) echo "已取消。"; exit 0 ;;
esac

rm -f -- "$BIN"
rm -rf -- "$CACHE" "$CLI_DATA"

echo "Antigravity CLI 已卸载。"
echo "保留 ~/.local/bin 目录，未触碰 ~/.gemini/antigravity 与 ~/.gemini/config。"
