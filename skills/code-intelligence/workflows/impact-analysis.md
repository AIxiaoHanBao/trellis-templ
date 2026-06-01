# Impact Analysis Workflow

代码修改前的影响分析流程。使用 CodeGraph MCP 工具替代 GitNexus。

## Steps

1. **识别目标符号**
   - 用户要求修改哪个函数/类/模块？
   - 确认精确的符号名称

2. **获取任务上下文（首选）**
   ```bash
   # 使用 CodeGraph MCP 工具 — 一键获取完整上下文
   codegraph_context(task: "修改 symbolName 增加某个功能")
   ```

3. **运行影响分析**
   ```bash
   # 或使用专门的影响分析
   codegraph_impact(symbol: "symbolName", depth: 2)
   ```

4. **解读结果**
   - `direct_callers`: 直接调用者
   - `indirect_callers`: 间接调用者
   - `affected_processes`: 影响的执行流程
   - `risk_level`: 风险等级

5. **报告 Blast Radius**
   ```
   修改 [symbolName] 将影响:
   - 直接调用: X 处
   - 间接调用: Y 处
   - 影响流程: Z 个
   - 风险等级: HIGH/CRITICAL
   ```

6. **决策检查点**
   - 如果风险 HIGH/CRITICAL，必须向用户警告并等待确认
   - 用户可以选择: 取消 / 限制范围 / 接受风险

## Checklist

- [ ] 确认符号名称精确
- [ ] 运行 `codegraph_context` 获取全貌
- [ ] 运行 `codegraph_impact` 检查影响范围
- [ ] 报告 blast radius 给用户
- [ ] 等待用户决策 (HIGH/CRITICAL)

## Pitfalls

- 不要跳过这一步，即使修改看起来很小
- 不要忽略 HIGH/CRITICAL 警告
- 优先使用 `codegraph_context` 而非分别调用多个工具
