# AGENTS.md

<!-- TRELLIS:START -->
# Trellis Instructions

These instructions are for AI assistants working in this project.

This project is managed by Trellis. The working knowledge you need lives under `.trellis/`:

- `.trellis/workflow.md` — development phases, when to create tasks, skill routing
- `.trellis/spec/` — package- and layer-scoped coding guidelines (read before writing code in a given layer)
- `.trellis/workspace/` — per-developer journals and session traces
- `.trellis/tasks/` — active and archived tasks (PRDs, research, jsonl context)

If a Trellis command is available on your platform (e.g. `/trellis:finish-work`, `/trellis:continue`), prefer it over manual steps. Not every platform exposes every command.

If you're using Codex or another agent-capable tool, additional project-scoped helpers may live in:
- `.agents/skills/` — reusable Trellis skills
- `.codex/agents/` — optional custom subagents

Managed by Trellis. Edits outside this block are preserved; edits inside may be overwritten by a future `trellis update`.

<!-- TRELLIS:END -->

<!-- SKILL-BASED:START -->
# Skill-Based Architecture

此项目使用 **skill-based 架构** 进行知识管理和自更新。

<!-- SELF_ROUTING_BLOCK_START -->
## Quick Routing (survives context truncation)

对于每个新任务:
1. 读取此 Quick Routing Block
2. 根据任务类型匹配路由
3. 读取对应 skill 的 `SKILL.md`
4. 执行 skill 中的 workflow

### Task Routing Table

| 任务类型 | 触发词 | 路由到 Skill |
|---------|-------|-------------|
| 项目管理 | "初始化"、"创建任务"、"trellis"、"工作流" | `skills/project-workflow/SKILL.md` |
| 代码修改 | "修改代码"、"重构"、"影响分析"、"codegraph" | `skills/code-intelligence/SKILL.md` |
| 知识管理 | "记录经验"、"更新规则"、"踩坑回填"、"AAR" | `skills/knowledge-mgmt/SKILL.md` |

If no route matches, use the `other` route: read `skills/knowledge-mgmt/SKILL.md` for general guidance.
<!-- SELF_ROUTING_BLOCK_END -->

## Auto-Triggers

- **新任务开始** → 重新读取此文件，重新匹配路由
- **任务完成前** → 运行 Task Closure Protocol (见 `skills/knowledge-mgmt/workflows/task-closure.md`)
- **发现新 gotcha** → 执行 `skills/knowledge-mgmt/workflows/record-gotcha.md`

## Self-Evolving

踩坑经验会被回填到:
- `skills/<name>/references/gotchas.md` — 陷阱日志
- `skills/<name>/workflows/` — 工作流检查清单

**原则**: Activation over Storage — 知识必须在任务路径上激活，否则只是存储而非捕获。

<!-- SKILL-BASED:END -->

<!-- CODEGRAPH:START -->
# CodeGraph — Code Intelligence (MCP 原生)

本项目使用 **CodeGraph MCP 工具** 进行代码智能分析。CodeGraph 需要单独安装。

## 安装 CodeGraph（二选一）

```bash
# 方式一：一键安装（推荐，无需 Node.js）
curl -fsSL https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.sh | sh

# 方式二：使用 npm（需要 Node.js）
npm i -g @colbymchenry/codegraph

# 验证安装
codegraph --version
```

## 初始化项目索引

```bash
# 进入项目目录
cd your-project

# 初始化 .codegraph/ 索引目录并构建初始图谱（一键完成）
codegraph init -i

# 或分步执行：
# codegraph init    # 只创建 .codegraph/ 目录
# codegraph index   # 构建索引
```

> 如需查看索引状态，在对话中使用: `mcp_codegraph_codegraph_status`
> CodeGraph 会捆绑自己的运行时 — 无需编译，无需原生构建，在任何地方都能工作。

## Always Do

- **MUST 在修改符号前运行影响分析。** 修改函数/类/方法前，使用 `codegraph_impact` 或 `codegraph_context` 检查影响范围，并向用户报告 blast radius（直接影响者、受影响流程、风险等级）。
- **MUST 在修改前用 `codegraph_context` 获取任务上下文。** 输入任务描述，一次获取所有相关符号、调用者和被调用者。
- **MUST 警告用户** 如果影响分析返回 HIGH 或 CRITICAL 风险。

## Never Do

- NEVER 不经过 `codegraph_impact` 或 `codegraph_context` 就修改符号
- NEVER 忽略 HIGH/CRITICAL 风险警告
- NEVER 用简单的 find-and-replace 重命名符号 — 使用 `codegraph_node` 先理解调用关系

## 工具速查

| 工具 | 用途 |
|------|------|
| `codegraph_files` | 获取项目文件结构树 |
| `codegraph_search` | 按名称搜索符号 |
| `codegraph_context` | **首选** — 任务上下文分析 |
| `codegraph_node` | 查看符号详情 + 调用关系 |
| `codegraph_explore` | 批量查看相关源码 |
| `codegraph_impact` | 影响分析 |
| `codegraph_trace` | 调用链路追踪 |

<!-- CODEGRAPH:END -->

---
# Integration Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                      AGENTS.md (薄壳)                        │
│                 Quick Routing Block (路由入口)               │
└─────────────────────────────────────────────────────────────┘
                              │
         ┌────────────────────┼────────────────────┐
         ▼                    ▼                    ▼
┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
│ project-workflow│  │code-intelligence│  │ knowledge-mgmt  │
│    (Trellis)    │  │   (CodeGraph)   │  │  (skill-based)  │
├─────────────────┤  ├─────────────────┤  ├─────────────────┤
│ .trellis/       │  │ CodeGraph MCP   │  │ 自更新机制      │
│ - workflow.md   │  │ - context       │  │ - gotchas.md    │
│ - spec/         │  │ - impact        │  │ - task-closure  │
│ - tasks/        │  │ - trace         │  │ - update-rules  │
├─────────────────┤  ├─────────────────┤  ├─────────────────┤
│ rules/          │  │ rules/          │  │ rules/          │
│ workflows/      │  │ workflows/      │  │ workflows/      │
│ references/     │  │ references/     │  │ references/     │
└─────────────────┘  └─────────────────┘  └─────────────────┘
         │                    │                    │
         └────────────────────┴────────────────────┘
                              │
                    ┌─────────▼─────────┐
                    │  Task Closure     │
                    │  Protocol (AAR)   │
                    │  经验回填 & 自更新 │
                    └───────────────────┘
```

## Core Rules (Iron Laws)

### 代码修改前 (CodeGraph)

1. **MUST 运行 `codegraph_context(task="...")`** 获取任务上下文
2. **MUST 运行 `codegraph_impact`** 检查影响范围
3. **MUST 报告 blast radius** 给用户
4. **MUST 警告** HIGH/CRITICAL 风险

### 任务完成后 (skill-based)

1. **MUST 执行 Task Closure Protocol**
2. **MUST 检查是否有值得记录的经验**
3. **MUST 确保新知识在激活路径上**

### 项目管理 (Trellis)

1. **MUST 遵循 `.trellis/workflow.md`**
2. **MUST 在 `.trellis/tasks/` 记录任务**
3. **MUST 在初始化/首次提交前检查根目录 `.gitignore`** 是否已屏蔽模板与索引文件（见 `skills/project-workflow/workflows/init-project.md`）

---

**使用方法**: `trellis init` 后，三框架自动协同工作。
**CodeGraph**: 需先安装 `@colbymchenry/codegraph` 并运行 `codegraph init -i` 构建索引，之后通过 MCP 协议在对话中使用 `codegraph_context` / `codegraph_impact` / `codegraph_trace` 等工具。

## 拉取指定分支

**默认分支（main）**:
```bash
trellis init --registry gh:AIxiaoHanBao/trellis-templ
```

**指定分支（如 dev-codegraph）**:
```bash
# 方法一：使用 #branch 格式（需要 trellis 支持）
trellis init --registry "gh:AIxiaoHanBao/trellis-templ#dev-codegraph"

# 方法二：手动下载（兼容性最好）
curl -L -o /tmp/templ.zip "https://github.com/AIxiaoHanBao/trellis-templ/archive/refs/heads/dev-codegraph.zip"
unzip /tmp/templ.zip -d /tmp/templ-dev
cp -r /tmp/templ-dev/*/skills ./
cp -r /tmp/templ-dev/*/.claude ./
# ... 复制其他文件
```

**注意**: `#branch` 格式需要 trellis 版本支持。如遇超时或报错，请使用方式二手动下载。
