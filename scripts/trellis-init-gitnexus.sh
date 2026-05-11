#!/bin/bash
# Trellis + GitNexus 初始化脚本
# 用法: trellis-init-gitnexus [项目目录]

TEMPLATE_DIR=~/templates/trellis-gitnexus-template
PROJECT_DIR=${1:-.}

cd "$PROJECT_DIR" || exit 1

echo "🚀 Trellis + GitNexus 初始化..."

# 检查是否已经初始化
if [ -d ".trellis" ]; then
    echo "⚠️  Trellis 已初始化，跳过..."
else
    # 运行 trellis init
    trellis init --claude --cursor --opencode --yes
fi

# 复制 GitNexus skills
echo "📦 复制 GitNexus skills..."
cp -r "$TEMPLATE_DIR/.claude/skills/gitnexus" .claude/skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/.claude/skills/gitnexus-integration" .claude/skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/.cursor/skills/gitnexus" .cursor/skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/.cursor/skills/gitnexus-integration" .cursor/skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/.opencode/skills/gitnexus" .opencode/skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/.opencode/skills/gitnexus-integration" .opencode/skills/ 2>/dev/null || true

# 创建 .agents 目录（如果不存在）
mkdir -p .agents/skills
cp -r "$TEMPLATE_DIR/.agents/skills/gitnexus" .agents/skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/.agents/skills/gitnexus-integration" .agents/skills/ 2>/dev/null || true

# 复制 AGENTS.md
echo "📄 复制 AGENTS.md..."
cp "$TEMPLATE_DIR/AGENTS.md" . 2>/dev/null || true

echo ""
echo "✅ Trellis + GitNexus 初始化完成!"
echo ""
echo "下一步:"
echo "  1. gitnexus analyze   # 生成知识图谱"
echo "  2. gitnexus wiki      # 查看知识图谱"
echo "  3. 在 Claude Code/Cursor/OpenCode 中使用 /trellis:start"
echo ""