#!/bin/bash
# Trellis + CodeGraph 初始化脚本
# 用法: trellis-init-codegraph [项目目录]

TEMPLATE_DIR=~/templates/trellis-codegraph-template
PROJECT_DIR=${1:-.}

cd "$PROJECT_DIR" || exit 1

echo "🚀 Trellis + CodeGraph 初始化..."

# 检查是否已经初始化
if [ -d ".trellis" ]; then
    echo "⚠️  Trellis 已初始化，跳过..."
else
    # 运行 trellis init
    trellis init --claude --cursor --opencode --yes
fi

# 复制 CodeGraph 相关 skills
echo "📦 复制 skills..."
mkdir -p skills
cp -r "$TEMPLATE_DIR/skills/project-workflow" ./skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/skills/code-intelligence" ./skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/skills/knowledge-mgmt" ./skills/ 2>/dev/null || true

# 复制 AGENTS.md（CodeGraph 版）
echo "📄 复制 AGENTS.md..."
cp "$TEMPLATE_DIR/AGENTS.md" . 2>/dev/null || true

echo ""
echo "✅ Trellis + CodeGraph 初始化完成!"
echo ""
echo "下一步:"
echo "  1. 在 AI 对话中使用 codegraph_context 分析任务"
echo "  2. 使用 codegraph_impact 检查影响范围"
echo "  3. 在 Claude Code/Cursor/OpenCode 中使用 /trellis:start"
echo ""
