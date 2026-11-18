#!/bin/bash
# Trellis + GitNexus + skill-based 三框架初始化脚本
# 用法: ./init-triple-framework.sh [项目目录]
# 环境变量:
#   TEMPLATE_DIR     本地模板目录（默认 $HOME/templates/trellis-templ；不存在时自动临时克隆）
#   SKIP_GITIGNORE=1 跳过自动更新 .gitignore

set -e

PROJECT_DIR="${1:-.}"
cd "$PROJECT_DIR" || exit 1

REPO_URL="https://github.com/AIxiaoHanBao/trellis-templ.git"
BRANCH="main"
CLEANUP_TMP=""

cleanup() {
    if [ -n "$CLEANUP_TMP" ] && [ -d "$CLEANUP_TMP" ]; then
        rm -rf "$CLEANUP_TMP"
    fi
}
trap cleanup EXIT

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

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  Trellis + GitNexus + skill-based 三框架初始化              ║"
echo "╚════════════════════════════════════════════════════════════╝"

# 检查是否在项目目录
if [ ! -f "package.json" ] && [ ! -f "pom.xml" ] && [ ! -f "go.mod" ] && [ ! -d ".git" ]; then
    echo "⚠️  请在项目根目录运行此脚本（需包含 .git / package.json / pom.xml / go.mod 之一）"
    exit 1
fi

# 解析模板目录：优先使用环境变量 TEMPLATE_DIR，其次本地脚本所在仓库，最后临时克隆
if [ -n "${TEMPLATE_DIR:-}" ] && [ -d "$TEMPLATE_DIR" ]; then
    echo "✓ 使用本地模板目录: $TEMPLATE_DIR"
elif [ -d "$HOME/templates/trellis-templ" ]; then
    TEMPLATE_DIR="$HOME/templates/trellis-templ"
    echo "✓ 使用本地模板目录: $TEMPLATE_DIR"
else
    SCRIPT_DIR=""
    if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
        SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
    fi

    if [ -n "$SCRIPT_DIR" ] && [ -d "$SCRIPT_DIR/skills" ] && [ -f "$SCRIPT_DIR/AGENTS.md" ]; then
        TEMPLATE_DIR="$SCRIPT_DIR"
        echo "✓ 使用当前仓库作为模板目录: $TEMPLATE_DIR"
    else
        if ! command -v git &> /dev/null; then
            echo "⚠️  未找到模板目录且未安装 git，无法自动拉取模板"
            exit 1
        fi
        CLEANUP_TMP="$(mktemp -d)"
        echo "📥 未检测到本地模板目录，正在临时克隆 ($BRANCH 分支)..."
        git clone --depth 1 -b "$BRANCH" "$REPO_URL" "$CLEANUP_TMP/trellis-templ"
        TEMPLATE_DIR="$CLEANUP_TMP/trellis-templ"
    fi
fi

# 1. 运行 trellis init
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Step 1: Trellis 初始化"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ -d ".trellis" ]; then
    echo "✓ .trellis 已存在，跳过 trellis init"
elif command -v trellis &> /dev/null; then
    trellis init --claude --cursor --opencode --yes
else
    echo "⚠️  trellis 未安装，跳过此步骤（可运行 npm install -g @mindfoldhq/trellis 安装）"
fi

# 2. 复制 skills 目录
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Step 2: 复制 skill-based 架构"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

mkdir -p skills
cp -r "$TEMPLATE_DIR/skills/project-workflow" ./skills/
cp -r "$TEMPLATE_DIR/skills/code-intelligence" ./skills/
cp -r "$TEMPLATE_DIR/skills/knowledge-mgmt" ./skills/
echo "✓ skills 目录创建完成"

# 3. 复制 GitNexus skills
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Step 3: 复制 GitNexus skills"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

mkdir -p .claude/skills .cursor/skills .opencode/skills .agents/skills

for skill in gitnexus-integration gitnexus-impact-analysis gitnexus-debugging gitnexus-exploring gitnexus-refactoring gitnexus-cli gitnexus-guide; do
    [ -d "$TEMPLATE_DIR/.claude/skills/$skill" ] && cp -r "$TEMPLATE_DIR/.claude/skills/$skill" .claude/skills/
    [ -d "$TEMPLATE_DIR/.cursor/skills/$skill" ] && cp -r "$TEMPLATE_DIR/.cursor/skills/$skill" .cursor/skills/
    [ -d "$TEMPLATE_DIR/.opencode/skills/$skill" ] && cp -r "$TEMPLATE_DIR/.opencode/skills/$skill" .opencode/skills/
    [ -d "$TEMPLATE_DIR/.agents/skills/$skill" ] && cp -r "$TEMPLATE_DIR/.agents/skills/$skill" .agents/skills/
done

for platform_dir in .claude .cursor .opencode .agents; do
    if [ -d "$TEMPLATE_DIR/$platform_dir/skills/trellis-gitnexus-skill" ]; then
        cp -r "$TEMPLATE_DIR/$platform_dir/skills/trellis-gitnexus-skill" "$platform_dir/skills/"
    fi
done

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
cp "$TEMPLATE_DIR/AGENTS.md" .
echo "✓ AGENTS.md 复制完成"

# 5. 更新 .gitignore
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Step 5: 更新 .gitignore 屏蔽模板文件"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

update_gitignore

# 6. GitNexus 分析
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Step 6: GitNexus 代码分析"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if command -v gitnexus &> /dev/null; then
    gitnexus analyze || echo "⚠️  gitnexus analyze 执行失败，请稍后手动运行"
else
    echo "⚠️  gitnexus 未安装，请运行: npm install -g gitnexus"
fi

# 完成
echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✓ 初始化完成！                                            ║"
echo "╠════════════════════════════════════════════════════════════╣"
echo "║  下一步:                                                    ║"
echo "║  1. 在 AI 编程工具中打开项目                                ║"
echo "║  2. 使用 /trellis:start 开始会话                            ║"
echo "║  3. 三框架 skills 自动加载，模板文件已加入 .gitignore        ║"
echo "╚════════════════════════════════════════════════════════════╝"
