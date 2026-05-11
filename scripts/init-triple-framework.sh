#!/bin/bash
# Trellis + GitNexus + skill-based 三框架初始化脚本

set -e

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  Trellis + GitNexus + skill-based 三框架初始化              ║"
echo "╚════════════════════════════════════════════════════════════╝"

# 检查是否在项目目录
if [ ! -f "package.json" ] && [ ! -f "pom.xml" ] && [ ! -f "go.mod" ] && [ ! -d ".git" ]; then
    echo "⚠️  请在项目根目录运行此脚本"
    exit 1
fi

# 模板目录
TEMPLATE_DIR="${TEMPLATE_DIR:-~/templates/trellis-templ}"
if [ ! -d "$TEMPLATE_DIR" ]; then
    echo "⚠️  模板目录不存在: $TEMPLATE_DIR"
    echo "请先克隆模板: git clone https://github.com/AIxiaoHanBao/trellis-templ.git $TEMPLATE_DIR"
    exit 1
fi

# 1. 运行 trellis init
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Step 1: Trellis 初始化"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if command -v trellis &> /dev/null; then
    trellis init --claude --cursor --opencode --yes 2>/dev/null || echo "trellis init 已存在，跳过"
else
    echo "trellis 未安装，跳过此步骤"
fi

# 2. 复制 skills 目录
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Step 2: 复制 skill-based 架构"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

mkdir -p skills
cp -r "$TEMPLATE_DIR/skills/project-workflow" ./skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/skills/code-intelligence" ./skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/skills/knowledge-mgmt" ./skills/ 2>/dev/null || true
echo "✓ skills 目录创建完成"

# 3. 复制 GitNexus skills
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Step 3: 复制 GitNexus skills"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

mkdir -p .claude/skills .cursor/skills .opencode/skills .agents/skills

# 复制 gitnexus skills
for skill in gitnexus-integration gitnexus-impact-analysis gitnexus-debugging gitnexus-exploring gitnexus-refactoring gitnexus-cli gitnexus-guide; do
    cp -r "$TEMPLATE_DIR/.claude/skills/$skill" .claude/skills/ 2>/dev/null || true
    cp -r "$TEMPLATE_DIR/.cursor/skills/$skill" .cursor/skills/ 2>/dev/null || true
    cp -r "$TEMPLATE_DIR/.opencode/skills/$skill" .opencode/skills/ 2>/dev/null || true
    cp -r "$TEMPLATE_DIR/.agents/skills/$skill" .agents/skills/ 2>/dev/null || true
done

# 复制路由入口 skill
cp -r "$TEMPLATE_DIR/.claude/skills/trellis-gitnexus-skill" .claude/skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/.cursor/skills/trellis-gitnexus-skill" .cursor/skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/.opencode/skills/trellis-gitnexus-skill" .opencode/skills/ 2>/dev/null || true
cp -r "$TEMPLATE_DIR/.agents/skills/trellis-gitnexus-skill" .agents/skills/ 2>/dev/null || true

echo "✓ GitNexus skills 复制完成"

# 4. 复制 AGENTS.md
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Step 4: 复制 AGENTS.md 薄壳入口"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ -f "AGENTS.md" ]; then
    echo "⚠️  AGENTS.md 已存在，备份为 AGENTS.md.bak"
    mv AGENTS.md AGENTS.md.bak
fi
cp "$TEMPLATE_DIR/AGENTS.md" . 2>/dev/null || true
echo "✓ AGENTS.md 复制完成"

# 5. GitNexus 分析
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Step 5: GitNexus 代码分析"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if command -v gitnexus &> /dev/null; then
    gitnexus analyze 2>/dev/null || echo "gitnexus analyze 需要 npm install -g gitnexus"
else
    echo "gitnexus 未安装，请运行: npm install -g gitnexus"
fi

# 完成
echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✓ 初始化完成！                                            ║"
echo "╠════════════════════════════════════════════════════════════╣"
echo "║  下一步:                                                    ║"
echo "║  1. 在 AI 编程工具中打开项目                                ║"
echo "║  2. 使用 /trellis:start 开始会话                            ║"
echo "║  3. 三框架 skills 自动加载                                  ║"
echo "╚════════════════════════════════════════════════════════════╝"