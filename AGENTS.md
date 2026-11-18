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
| 代码修改 | "修改代码"、"重构"、"影响分析"、"改了会怎样" | `skills/code-intelligence/SKILL.md` |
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

<!-- GITNEXUS:START -->
# GitNexus — Code Intelligence

This project is indexed by GitNexus. Use the GitNexus MCP tools to understand code, assess impact, and navigate safely.

> If any GitNexus tool warns the index is stale, run `npx gitnexus analyze` in terminal first.

## Always Do

- **MUST run impact analysis before editing any symbol.** Before modifying a function, class, or method, run `gitnexus_impact({target: "symbolName", direction: "upstream"})` and report the blast radius (direct callers, affected processes, risk level) to the user.
- **MUST run `gitnexus_detect_changes()` before committing** to verify your changes only affect expected symbols and execution flows.
- **MUST warn the user** if impact analysis returns HIGH or CRITICAL risk before proceeding with edits.

## Never Do

- NEVER edit a function, class, or method without first running `gitnexus_impact` on it.
- NEVER ignore HIGH or CRITICAL risk warnings from impact analysis.
- NEVER rename symbols with find-and-replace — use `gitnexus_rename` which understands the call graph.
- NEVER commit changes without running `gitnexus_detect_changes()` to check affected scope.

## Resources

| Resource | Use for |
|----------|---------|
| `gitnexus://repo/{name}/context` | Codebase overview, check index freshness |
| `gitnexus://repo/{name}/processes` | All execution flows |
| `gitnexus://repo/{name}/process/{name}` | Step-by-step execution trace |

## CLI

| Task | Command |
|------|---------|
| Analyze codebase | `gitnexus analyze` |
| View knowledge graph | `gitnexus wiki` |
| Start MCP server | `gitnexus mcp` |

<!-- GITNEXUS:END -->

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
│    (Trellis)    │  │   (GitNexus)    │  │  (skill-based)  │
├─────────────────┤  ├─────────────────┤  ├─────────────────┤
│ .trellis/       │  │ gitnexus MCP    │  │ 自更新机制      │
│ - workflow.md   │  │ - impact        │  │ - gotchas.md    │
│ - spec/         │  │ - detect_change │  │ - task-closure  │
│ - tasks/        │  │ - search        │  │ - update-rules  │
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

### 代码修改前 (GitNexus)

1. **MUST 运行 `gitnexus_impact`** 检查影响范围
2. **MUST 报告 blast radius** 给用户
3. **MUST 警告** HIGH/CRITICAL 风险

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
