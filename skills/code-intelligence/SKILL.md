---
name: code-intelligence
description: >
  CodeGraph MCP 代码智能框架。当用户要求"修改代码"、"重构"、"影响分析"、"改了会怎样"、
  "谁在用这个函数"、"代码流程"时触发。修改代码前 MUST 进行影响分析。
---

# Code Intelligence — CodeGraph MCP Integration

此 skill 管理 CodeGraph MCP 代码智能，与 Trellis 和 skill-based 架构协同。

## Iron Laws

### 代码修改前必做

1. **MUST 运行 `codegraph_context(task="...")`** — 一键获取任务上下文
2. **MUST 运行 `codegraph_impact`** 检查影响范围
3. **MUST 报告 blast radius** 给用户
4. **MUST 警告** HIGH/CRITICAL 风险

### 禁止事项

- 禁止未经影响分析直接修改代码
- 禁止忽略 HIGH/CRITICAL 风险警告
- 禁止用 find-and-replace 重命名符号 — 先通过 `codegraph_node` 理解调用关系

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

## CodeGraph MCP Tools

| 工具 | 用途 |
|------|------|
| `codegraph_context` | **首选** — 输入任务描述，一次获取所有相关符号+调用者+被调用者 |
| `codegraph_files` | 获取项目文件结构树 |
| `codegraph_search` | 按名称搜索符号 |
| `codegraph_node` | 查看符号详情 + 调用关系 |
| `codegraph_explore` | 批量查看多个相关符号的源码 |
| `codegraph_impact` | 影响分析（修改某符号会影响哪些代码） |
| `codegraph_trace` | 调用链路追踪（从 A 到 B 的调用路径） |
| `codegraph_callees` | 查找某符号调用的所有函数 |
| `codegraph_callers` | 查找所有调用某符号的函数 |

## 核心优势

- ✅ **无需安装** — MCP 原生集成，开箱即用
- ✅ **`codegraph_context` 抵 5 个工具调用** — 一次获取完整上下文
- ✅ **真正的调用图分析** — 不只是静态文本搜索
- ✅ **多项目支持** — 可通过 projectPath 查询其他代码库

---

**相关 Skills**: `project-workflow`, `knowledge-mgmt`
