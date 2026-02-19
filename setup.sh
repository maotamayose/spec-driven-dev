#!/bin/bash
# spec-driven-dev セットアップスクリプト
# クローン後に一度だけ実行する

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== spec-driven-dev セットアップ ==="

# 1. グローバル CLAUDE.md
echo ""
echo "[1/2] グローバル設定 (~/.claude/CLAUDE.md)"
mkdir -p ~/.claude
if [ -f ~/.claude/CLAUDE.md ]; then
  echo "  既存ファイルを検出。バックアップを作成します: ~/.claude/CLAUDE.md.bak"
  cp ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.bak
fi
cp "$SCRIPT_DIR/templates/global/CLAUDE.md" ~/.claude/CLAUDE.md
echo "  コピー完了"

# 2. グローバルスキル
echo ""
echo "[2/2] スラッシュコマンド (~/.claude/commands/)"
mkdir -p ~/.claude/commands
for f in "$SCRIPT_DIR/.claude/commands/"*.md; do
  name=$(basename "$f")
  if [ -f ~/.claude/commands/"$name" ]; then
    echo "  スキップ（既存）: $name"
  else
    cp "$f" ~/.claude/commands/"$name"
    echo "  コピー完了: /$（echo $name | sed 's/.md//'）"
  fi
done

echo ""
echo "=== 完了 ==="
echo ""
echo "次のステップ:"
echo "  1. ~/.claude/CLAUDE.md を自分好みに編集する"
echo "  2. プロジェクト用テンプレートをコピーする:"
echo "     cp templates/project/proto/CLAUDE.md ~/dev/proto/your-project/CLAUDE.md"
echo "  3. claude を起動して /commit /reflect を試す"
