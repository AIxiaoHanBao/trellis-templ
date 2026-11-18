---
name: project-workflow
description: >
  Trellis 项目工作流管理。当用户要求"开始任务"、"创建任务"、"追踪进度"、"查看工作流"、
  "项目初始化"、"trellis init"时触发。管理项目生命周期、任务流转、编码规范。
---

# Project Workflow — Trellis Integration

此 skill 管理 Trellis 项目工作流，与 CodeGraph 和 skill-based 架构协同。

## Iron Laws

1. **MUST 遵循 Trellis 工作流** - 查看 `.trellis/workflow.md`
2. **MUST 使用 Trellis 命令** - `/trellis:start`, `/trellis:continue`, `/trellis:finish-work`
3. **MUST 在 `.trellis/tasks/` 记录任务** - PRD、研究、jsonl 上下文
4. **MUST 在初始化/首次提交前检查根目录 `.gitignore`** - 确保模板与索引文件已屏蔽，详见 `workflows/init-project.md`

## When to Use

- 项目初始化 (`trellis init`)
- 创建/追踪任务
- 查看编码规范 (`.trellis/spec/`)
- 开发阶段流转

## Task Routing

| 触发词 | 路由到 |
|-------|--------|
| "初始化项目"、"trellis init" | `workflows/init-project.md` |
| "创建任务"、"新任务" | `workflows/create-task.md` |
| "查看规范"、"编码规范" | `.trellis/spec/` |
| "完成工作"、"finish" | `workflows/finish-work.md` |

## Resources

- `.trellis/workflow.md` — 开发阶段、任务创建规则
- `.trellis/spec/` — 包级/层级编码指南
- `.trellis/workspace/` — 开发者日志、会话追踪

## Integration

```
Trellis (项目管理) ──┬── CodeGraph (代码智能)
                    │
                    └── skill-based (知识沉淀)
```

---

**相关 Skills**: `code-intelligence`, `knowledge-mgmt`
