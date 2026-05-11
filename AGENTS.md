# AGENTS.md

此项目使用 Trellis + GitNexus 双框架。

## Trellis — Workflow & Knowledge Management

- **配置目录**: `.trellis/`
- **Skills**: `.claude/skills/`, `.cursor/skills/`, `.opencode/skills/`
- **Hooks**: `.claude/hooks/`, `.cursor/hooks/`
- **文档**: `.trellis/workflow.md`

## GitNexus — Code Intelligence

项目将被 GitNexus 索引（symbols, relationships, execution flows）。

## 集成架构

```
┌─────────────────────────────────────────────────────────┐
│                    Trellis Framework                     │
├─────────────────────────────────────────────────────────┤
│  SessionStart Hook ──→ 加载项目上下文                    │
│  UserPromptSubmit ──→ 注入工作流状态                     │
│  PreToolUse (Task/Agent) ──→ 注入 sub-agent 上下文       │
│  PreToolUse (Edit/Write) ──→ GitNexus 规则检查 ✓         │
└─────────────────────────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────┐
│                GitNexus Integration                      │
├─────────────────────────────────────────────────────────┤
│  gitnexus-integration/SKILL.md ──→ 核心规则             │
│  gitnexus-impact-analysis/SKILL.md ──→ 影响分析         │
│  gitnexus-exploring/SKILL.md ──→ 架构探索               │
│  gitnexus-debugging/SKILL.md ──→ 调试追踪               │
│  gitnexus-refactoring/SKILL.md ──→ 重构指南             │
│  gitnexus-cli/SKILL.md ──→ CLI 命令                      │
│  gitnexus-guide/SKILL.md ──→ 工具参考                   │
└─────────────────────────────────────────────────────────┘
```

## 核心规则 (Iron Laws)

### 代码修改前必做

1. **MUST 运行 `gitnexus_impact`** 检查影响范围
2. **MUST 报告 blast radius** 给用户
3. **MUST 警告** HIGH/CRITICAL 风险

### 提交前必做

1. **MUST 运行 `gitnexus_detect_changes()`**
2. **MUST 验证** 变更只影响预期范围

### 禁止事项

- 禁止未经影响分析直接修改代码
- 禁止忽略 HIGH/CRITICAL 风险警告
- 禁止用 find-and-replace 重命名符号

## 任务路由

| 任务类型 | Skill 文件 |
|---------|-----------|
| 影响分析 / "改了会怎样？" | `gitnexus-impact-analysis/SKILL.md` |
| 架构理解 / "X 怎么工作的？" | `gitnexus-exploring/SKILL.md` |
| 调试追踪 / "为什么 X 失败？" | `gitnexus-debugging/SKILL.md` |
| 重构 / 重命名 / 拆分 | `gitnexus-refactoring/SKILL.md` |

---

**使用方法**: `trellis init` 后，GitNexus skills 自动可用。