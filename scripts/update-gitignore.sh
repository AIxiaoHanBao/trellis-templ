#!/bin/bash
# 自动更新目标项目的 .gitignore，屏蔽 Trellis + GitNexus + skill-based 模板与索引文件
# 用法: ./scripts/update-gitignore.sh [项目目录]

set -e

PROJECT_DIR="${1:-.}"
cd "$PROJECT_DIR" || exit 1

GITIGNORE_FILE=".gitignore"
MARKER_START="# >>> trellis-templ (AI workspace & template files) >>>"

touch "$GITIGNORE_FILE"

if grep -qF "$MARKER_START" "$GITIGNORE_FILE"; then
    echo "✓ .gitignore 已包含 trellis-templ 屏蔽规则，跳过"
    exit 0
fi

if [ -s "$GITIGNORE_FILE" ] && [ -n "$(tail -c 1 "$GITIGNORE_FILE")" ]; then
    printf '\n' >> "$GITIGNORE_FILE"
fi

cat >> "$GITIGNORE_FILE" << 'EOF'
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
