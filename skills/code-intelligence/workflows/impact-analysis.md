# Impact Analysis Workflow

代码修改前的影响分析流程。

## Steps

1. **识别目标符号**
   - 用户要求修改哪个函数/类/模块？
   - 确认精确的符号名称

2. **运行影响分析**
   ```bash
   # 使用 GitNexus MCP 工具
   gitnexus_impact({target: "symbolName", direction: "upstream"})
   ```

3. **解读结果**
   - `direct_callers`: 直接调用者
   - `indirect_callers`: 间接调用者
   - `affected_processes`: 影响的执行流程
   - `risk_level`: 风险等级

4. **报告 Blast Radius**
   ```
   修改 [symbolName] 将影响:
   - 直接调用: X 处
   - 间接调用: Y 处
   - 影响流程: Z 个
   - 风险等级: HIGH/CRITICAL
   ```

5. **决策检查点**
   - 如果风险 HIGH/CRITICAL，必须向用户警告并等待确认
   - 用户可以选择: 取消 / 限制范围 / 接受风险

## Checklist

- [ ] 确认符号名称精确
- [ ] 运行 `gitnexus_impact`
- [ ] 报告 blast radius 给用户
- [ ] 等待用户决策 (HIGH/CRITICAL)

## Pitfalls

- 不要跳过这一步，即使修改看起来很小
- 不要忽略 HIGH/CRITICAL 警告
