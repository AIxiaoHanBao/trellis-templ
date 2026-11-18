#!/bin/bash
# GitNexus + Trellis 手动安装脚本（无需预先克隆模板仓库）
# 用法: ./install-gitnexus-trellis.sh [项目目录]

set -e

PROJECT_DIR="${1:-.}"
cd "$PROJECT_DIR" || exit 1

BASE_URL="https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/main"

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

download_file() {
    local rel_path="$1"
    local dest_path="${2:-$rel_path}"
    mkdir -p "$(dirname "$dest_path")"
    curl -fsSL --max-time 30 "$BASE_URL/$rel_path" -o "$dest_path"
}

echo "🚀 GitNexus + Trellis 手动安装..."
echo ""

# 1. 运行 trellis init（如果还没有）
if [ ! -d ".trellis" ]; then
    if command -v trellis &> /dev/null; then
        echo "📦 运行 trellis init..."
        trellis init --claude --cursor --opencode --yes
    else
        echo "⚠️  trellis 未安装，跳过 trellis init（可运行 npm install -g @mindfoldhq/trellis 安装）"
    fi
fi

# 2. 下载 skill-based 架构文件
echo "📥 下载 skill-based 架构..."
SKILL_FILES=(
    "skills/project-workflow/SKILL.md"
    "skills/project-workflow/workflows/init-project.md"
    "skills/project-workflow/references/gotchas.md"
    "skills/code-intelligence/SKILL.md"
    "skills/code-intelligence/workflows/impact-analysis.md"
    "skills/code-intelligence/references/gotchas.md"
    "skills/knowledge-mgmt/SKILL.md"
    "skills/knowledge-mgmt/workflows/record-gotcha.md"
    "skills/knowledge-mgmt/workflows/task-closure.md"
    "skills/knowledge-mgmt/workflows/update-rules.md"
    "skills/knowledge-mgmt/references/gotchas.md"
)

for file in "${SKILL_FILES[@]}"; do
    echo "  - $file"
    download_file "$file"
done

# 3. 下载 GitNexus skills 到各平台目录
echo "📥 下载 GitNexus skills..."
GITNEXUS_SKILLS=(
    "gitnexus-integration"
    "gitnexus-impact-analysis"
    "gitnexus-debugging"
    "gitnexus-exploring"
    "gitnexus-refactoring"
    "gitnexus-cli"
    "gitnexus-guide"
)

for skill in "${GITNEXUS_SKILLS[@]}"; do
    echo "  - $skill"
    for platform in .claude .cursor .opencode .agents; do
        download_file "marketplace/skills/$skill/SKILL.md" "$platform/skills/$skill/SKILL.md"
    done
done

for platform in .claude .cursor .opencode .agents; do
    download_file "$platform/skills/trellis-gitnexus-skill/SKILL.md"
done

# 4. 下载 AGENTS.md
echo "📄 下载 AGENTS.md..."
if [ -f "AGENTS.md" ]; then
    echo "⚠️  AGENTS.md 已存在，备份为 AGENTS.md.bak"
    mv AGENTS.md AGENTS.md.bak
fi
download_file "AGENTS.md"

# 5. 更新 .gitignore
echo "🛡️  更新 .gitignore..."
update_gitignore

echo ""
echo "✅ 安装完成!"
echo ""
echo "下一步:"
echo "  1. gitnexus analyze   # 生成知识图谱"
echo "  2. gitnexus wiki      # 查看知识图谱"
echo "  3. 在 Claude Code/Cursor/OpenCode 中使用 /trellis:start"
echo ""
