---
name: gitnexus-integration
description: "GitNexus 代码智能框架集成规则。在代码修改前 MUST 进行影响分析。当用户要求修改代码、重构、或询问「改了会怎样」时触发。"
---

# GitNexus Integration — Core Rules

此 skill 定义 GitNexus 与 Trellis 集成的核心规则。

## Iron Laws (不可违反)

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

| 任务类型 | 触发词 | 路由 Skill |
|---------|--------|-----------|
| 影响分析 | "改了会怎样"、"安全吗"、"谁在用" | `gitnexus-impact-analysis` |
| 架构理解 | "怎么工作的"、"流程是什么" | `gitnexus-exploring` |
| 调试追踪 | "为什么失败"、"错误在哪" | `gitnexus-debugging` |
| 重构 | "重命名"、"拆分"、"合并" | `gitnexus-refactoring` |

## CLI 命令速查

```bash
# 分析代码库
gitnexus analyze

# 查看知识图谱
gitnexus wiki

# 启动 MCP 服务器
gitnexus mcp
```

## MCP 工具

| 工具 | 用途 |
|------|------|
| `gitnexus_impact` | 影响范围分析 |
| `gitnexus_detect_changes` | Git diff 影响分析 |
| `gitnexus_search` | 符号搜索 |
| `READ gitnexus://repo/{name}/context` | 代码库概览 |
| `READ gitnexus://repo/{name}/processes` | 执行流程 |

## 错误消息使用中文

所有面向用户的错误消息使用中文。

---

**参考**: `AGENTS.md` 中的完整规则。