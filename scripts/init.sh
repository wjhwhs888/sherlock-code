#!/bin/bash
# Sherlock Code — 初始化脚本
# 用法: ./init.sh [universal|cpp|python]
set -e

TEMPLATE="${1:-universal}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(pwd)"

case "$TEMPLATE" in
  universal|cpp) ;;
  python) echo "⚠️  Python 模板尚未完成，使用通用模板"; TEMPLATE="universal" ;;
  *) echo "用法: ./init.sh [universal|cpp|python]"; exit 1 ;;
esac

echo "Sherlock Code — 初始化 ($TEMPLATE 模板)"
echo "========================================"
echo ""

# 复制通用模板
TMPL="$SCRIPT_DIR/../template"
cp -n "$TMPL/universal/AGENTS.md"   "$PROJECT_DIR/AGENTS.md"         2>/dev/null || echo "⏭  AGENTS.md 已存在"
mkdir -p "$PROJECT_DIR/.claude" "$PROJECT_DIR/plans"
cp -n "$TMPL/universal/progress.md" "$PROJECT_DIR/.claude/progress.md" 2>/dev/null || echo "⏭  .claude/progress.md 已存在"
cp -n "$SCRIPT_DIR/../plans/README.md" "$PROJECT_DIR/plans/README.md"  2>/dev/null || echo "⏭  plans/README.md 已存在"

# 复制语言专属 CLAUDE.md
cp -n "$TMPL/$TEMPLATE/CLAUDE.md"  "$PROJECT_DIR/CLAUDE.md"   2>/dev/null || echo "⏭  CLAUDE.md 已存在"

echo ""
echo "✅ 模板已就绪。接下来："
echo "   1. 编辑 CLAUDE.md — 填入项目信息"
echo "   2. 安装 cc-switch: npm install -g @aravhawk/cc-switch"
echo "   3. 配置供应商: cc-switch --template config/cc-switch.deepseek.json"
echo "   4. 设置 Key: export DEEPSEEK_API_KEY=sk-xxx"
echo "   5. 开始: claude"
