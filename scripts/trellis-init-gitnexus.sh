#!/bin/bash
# Trellis + GitNexus 初始化脚本
# 用法: ./trellis-init-gitnexus.sh [项目目录]

set -e

TEMPLATE_DIR="${TEMPLATE_DIR:-$HOME/templates/trellis-templ}"
PROJECT_DIR="${1:-.}"

cd "$PROJECT_DIR" || exit 1

if [ ! -d "$TEMPLATE_DIR" ]; then
    echo "⚠️  模板目录不存在: $TEMPLATE_DIR"
    echo "请先克隆模板: git clone https://github.com/AIxiaoHanBao/trellis-templ.git $TEMPLATE_DIR"
    exit 1
fi

update_gitignore() {
    if [ "${SKIP_GITIGNORE:-0}" = "1" ]; then
        echo "⏭️  已跳过 .gitignore 更新 (SKIP_GITIGNORE=1)"
        return
    fi

    local gitignore_file=".gitignore"
    local marker_start="# >>> trellis-templ (AI workspace & template files) >>>"

    touch "$gitignore_file"
    if grep -qF "$marker_start" "$gitignore_file"; then
        echo "✓ .gitignore 已包含 trellis-templ 屏蔽规则，跳过"
        return
    fi

    if [ -s "$gitignore_file" ] && [ -n "$(tail -c 1 "$gitignore_file")" ]; then
        printf '\n' >> "$gitignore_file"
    fi

    cat >> "$gitignore_file" << 'EOF'
# >>> trellis-templ (AI workspace & template files) >>>
.trellis/
skills/
.claude/
.cursor/
.opencode/
.agents/
AGENTS.md
AGENTS.md.bak
CLAUDE.md
.gitnexus/
# <<< trellis-templ <<<
EOF
    echo "✓ 已更新 .gitignore，屏蔽模板与索引文件"
}

echo "🚀 Trellis + GitNexus 初始化..."

# 检查是否已经初始化
if [ -d ".trellis" ]; then
    echo "⚠️  Trellis 已初始化，跳过..."
elif command -v trellis &> /dev/null; then
    trellis init --claude --cursor --opencode --yes
else
    echo "⚠️  trellis 未安装，跳过 trellis init"
fi

# 复制 skill-based skills
echo "📦 复制 skills..."
mkdir -p skills
cp -r "$TEMPLATE_DIR/skills/project-workflow" ./skills/
cp -r "$TEMPLATE_DIR/skills/code-intelligence" ./skills/
cp -r "$TEMPLATE_DIR/skills/knowledge-mgmt" ./skills/

# 复制 GitNexus skills
echo "📦 复制 GitNexus skills..."
mkdir -p .claude/skills .cursor/skills .opencode/skills .agents/skills
for platform in .claude .cursor .opencode .agents; do
    [ -d "$TEMPLATE_DIR/$platform/skills/gitnexus" ] && cp -r "$TEMPLATE_DIR/$platform/skills/gitnexus" "$platform/skills/"
    [ -d "$TEMPLATE_DIR/$platform/skills/gitnexus-integration" ] && cp -r "$TEMPLATE_DIR/$platform/skills/gitnexus-integration" "$platform/skills/"
    [ -d "$TEMPLATE_DIR/$platform/skills/trellis-gitnexus-skill" ] && cp -r "$TEMPLATE_DIR/$platform/skills/trellis-gitnexus-skill" "$platform/skills/"
done

# 复制 AGENTS.md
echo "📄 复制 AGENTS.md..."
if [ -f "AGENTS.md" ]; then
    echo "⚠️  AGENTS.md 已存在，备份为 AGENTS.md.bak"
    mv AGENTS.md AGENTS.md.bak
fi
cp "$TEMPLATE_DIR/AGENTS.md" .

# 更新 .gitignore
echo "🛡️  更新 .gitignore..."
update_gitignore

echo ""
echo "✅ Trellis + GitNexus 初始化完成!"
echo ""
echo "下一步:"
echo "  1. gitnexus analyze   # 生成知识图谱"
echo "  2. gitnexus wiki      # 查看知识图谱"
echo "  3. 在 Claude Code/Cursor/OpenCode 中使用 /trellis:start"
echo ""
