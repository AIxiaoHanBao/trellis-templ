# Project Initialization & `.gitignore` Check Workflow

> **重要背景**：`trellis init` / `trellis init --registry` 本身**不会**执行仓库中的 `.sh` 脚本，也**不会**更新项目根目录的 `.gitignore`。如果未通过 `init-triple-framework.sh` 初始化，或使用 `trellis init` 手动初始化，工作区会出现大量未跟踪的模板与索引文件。

## 何时触发

- 新项目首次初始化 Trellis + CodeGraph + skill-based 模板时
- 发现 `git status` 中出现 `.trellis/`、`skills/`、`AGENTS.md`、`.codegraph/` 等未跟踪文件时
- 用户要求"初始化项目"、"trellis init"或首次执行 `git add` / `git commit` 前

## 必须执行的检查步骤 (Checklist)

1. **检查根目录 `.gitignore` 是否已屏蔽模板与索引文件**
   - 检查项目根目录 `.gitignore` 是否包含 `# >>> trellis-templ` 标记块或以下规则：
     ```gitignore
     # >>> trellis-templ (AI workspace & template files) >>>
     .trellis/
     skills/
     .claude/
     .cursor/
     .opencode/
     .agents/
     AGENTS.md
     AGENTS.md.bak
     .codegraph/
     # <<< trellis-templ <<<
     ```
   - 若缺失，**MUST** 立即执行以下任一方式补全：
     - 本地已有脚本：`bash scripts/update-gitignore.sh`
     - 远程一键补全：`curl -fsSL https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/dev-codegraph/scripts/update-gitignore.sh | bash`
     - 或由 AI 直接将上述标记块幂等追加到根目录 `.gitignore`（不覆盖已有内容）。

2. **检查三框架核心文件是否完整**
   - `.trellis/workflow.md`（Trellis 工作流）
   - `AGENTS.md`（薄壳路由入口）
   - `skills/project-workflow/SKILL.md`、`skills/code-intelligence/SKILL.md`、`skills/knowledge-mgmt/SKILL.md`

3. **检查 CodeGraph 知识图谱索引**
   - 确认 `.codegraph/` 目录已生成；若未生成，运行 `codegraph init -i`，并通过 `codegraph status` 或 `codegraph_status` 验证。

4. **验证工作区干净**
   - 运行 `git status --short`，确认模板与索引文件不再作为未跟踪文件污染工作区。

## 禁止事项

- 禁止在未检查 `.gitignore` 的情况下直接执行 `git add .` 或提交模板/索引文件（除非团队明确要求将模板纳入版本控制，此时可设置 `SKIP_GITIGNORE=1`）。
