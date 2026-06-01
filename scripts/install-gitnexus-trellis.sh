#!/bin/bash
# Trellis + CodeGraph 手动安装脚本
# 用法: ./install-codegraph-trellis.sh [项目目录]

set -e

PROJECT_DIR=${1:-.}
cd "$PROJECT_DIR"

echo "🚀 Trellis + CodeGraph 手动安装..."
echo ""

# 1. 运行 trellis init（如果还没有）
if [ ! -d ".trellis" ]; then
    echo "📦 运行 trellis init..."
    trellis init --claude --cursor --opencode --yes
fi

# 2. 从 GitHub 下载 skills
echo "📥 下载 CodeGraph + skill-based skills..."

BASE_URL="https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/main/skills"

# 创建目录
mkdir -p skills

# Skills 列表（CodeGraph 替换 GitNexus）
SKILLS=(
    "project-workflow"
    "code-intelligence"
    "knowledge-mgmt"
)

for skill in "${SKILLS[@]}"; do
    echo "  - $skill"
    mkdir -p "skills/$skill"
    curl -sS --max-time 30 "$BASE_URL/$skill/SKILL.md" -o "skills/$skill/SKILL.md" 2>/dev/null || true
done

# 3. 下载 AGENTS.md（CodeGraph 版）
echo "📄 下载 AGENTS.md（CodeGraph 版）..."
curl -sS --max-time 30 "https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/main/AGENTS.md" -o "AGENTS.md" 2>/dev/null || true

echo ""
echo "✅ 安装完成!"
echo ""
echo "下一步:"
echo "  1. 在 AI 工具中使用 codegraph_context 分析任务"
echo "  2. 使用 codegraph_impact 检查影响范围"
echo "  3. 使用 codegraph_trace 追踪调用链路"
echo ""
