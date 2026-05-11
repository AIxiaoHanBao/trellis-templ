---
name: trellis-gitnexus-skill
description: >
  Trellis + GitNexus + skill-based 三框架集成。项目级路由入口。
---

# Trellis + GitNexus + Skill-Based Integration

## Quick Routing

| 任务类型 | 触发词 | 路由 Skill |
|---------|-------|-----------|
| 项目管理 | "初始化"、"创建任务"、"trellis" | `skills/project-workflow` |
| 代码修改 | "修改代码"、"重构"、"影响分析" | `skills/code-intelligence` |
| 知识管理 | "记录经验"、"更新规则"、"踩坑" | `skills/knowledge-mgmt` |

详见 `skills/` 目录下各 skill 的 SKILL.md。
