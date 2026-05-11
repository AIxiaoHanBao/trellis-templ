#!/bin/bash
# GitNexus + Trellis 手动安装脚本
# 用法: ./install-gitnexus-trellis.sh [项目目录]

set -e

PROJECT_DIR=${1:-.}
cd "$PROJECT_DIR"

echo "🚀 GitNexus + Trellis 手动安装..."
echo ""

# 1. 运行 trellis init（如果还没有）
if [ ! -d ".trellis" ]; then
    echo "📦 运行 trellis init..."
    trellis init --claude --cursor --opencode --yes
fi

# 2. 从 GitHub 下载 GitNexus skills
echo "📥 下载 GitNexus skills..."

BASE_URL="https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/main/marketplace/skills"

# 创建目录
mkdir -p .claude/skills
mkdir -p .cursor/skills
mkdir -p .opencode/skills

# Skills 列表
SKILLS=(
    "gitnexus-integration"
    "gitnexus-impact-analysis"
    "gitnexus-debugging"
    "gitnexus-exploring"
    "gitnexus-refactoring"
    "gitnexus-cli"
    "gitnexus-guide"
)

for skill in "${SKILLS[@]}"; do
    echo "  - $skill"
    
    # 下载到三个平台
    curl -sS --max-time 30 "$BASE_URL/$skill/SKILL.md" -o ".claude/skills/$skill/SKILL.md" 2>/dev/null || true
    curl -sS --max-time 30 "$BASE_URL/$skill/SKILL.md" -o ".cursor/skills/$skill/SKILL.md" 2>/dev/null || true
    curl -sS --max-time 30 "$BASE_URL/$skill/SKILL.md" -o ".opencode/skills/$skill/SKILL.md" 2>/dev/null || true
    
    # 创建目录结构
    mkdir -p ".claude/skills/$skill"
    mkdir -p ".cursor/skills/$skill"
    mkdir -p ".opencode/skills/$skill"
done

# 3. 下载 AGENTS.md
echo "📄 下载 AGENTS.md..."
curl -sS --max-time 30 "https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/main/marketplace/specs/gitnexus-base/AGENTS.md" -o "AGENTS.md" 2>/dev/null || true

echo ""
echo "✅ 安装完成!"
echo ""
echo "下一步:"
echo "  1. gitnexus analyze   # 生成知识图谱"
echo "  2. gitnexus wiki       # 查看知识图谱"
echo "  3. 在 Claude Code/Cursor/OpenCode 中使用 /trellis:start"
echo ""