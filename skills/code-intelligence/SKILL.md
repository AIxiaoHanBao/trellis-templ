---
name: code-intelligence
description: >
  GitNexus 代码智能框架。当用户要求"修改代码"、"重构"、"影响分析"、"改了会怎样"、
  "谁在用这个函数"、"代码流程"时触发。修改代码前 MUST 进行影响分析。
---

# Code Intelligence — GitNexus Integration

此 skill 管理 GitNexus 代码智能，与 Trellis 和 skill-based 架构协同。

## Iron Laws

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

## When to Use

- 修改任何代码文件
- 重构、重命名、拆分函数
- 理解代码执行流程
- 调试问题追踪

## Task Routing

| 触发词 | 路由到 |
|-------|--------|
| "改了会怎样"、"安全吗" | `workflows/impact-analysis.md` |
| "怎么工作的"、"流程是什么" | `workflows/explore-code.md` |
| "为什么失败"、"错误在哪" | `workflows/debug-trace.md` |
| "重命名"、"拆分"、"合并" | `workflows/refactor.md` |

## CLI Commands

```bash
gitnexus analyze   # 分析代码库
gitnexus wiki      # 查看知识图谱
gitnexus mcp       # 启动 MCP 服务器
```

## MCP Tools

| 工具 | 用途 |
|------|------|
| `gitnexus_impact` | 影响范围分析 |
| `gitnexus_detect_changes` | Git diff 分析 |
| `gitnexus_search` | 符号搜索 |

## Resources

- `gitnexus://repo/{name}/context` — 代码库概览
- `gitnexus://repo/{name}/processes` — 执行流程
- `gitnexus://repo/{name}/process/{name}` — 执行追踪

---

**相关 Skills**: `project-workflow`, `knowledge-mgmt`
