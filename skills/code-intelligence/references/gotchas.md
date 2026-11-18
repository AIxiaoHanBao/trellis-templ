# Gotchas

<!--
Format per entry:

## **[topic]** <short title>

**Symptom:** what you see when you hit this
**Cause:** why it happens (one paragraph max)
**Fix:** the minimal correct response
**Prevent:** how future tasks avoid this

Only record entries that pass the Recording Threshold (repeatable + costly + not obvious from code — at least 2 of 3).
-->

## **[impact]** 跳过影响分析直接修改

**Symptom:** 修改代码后，其他模块意外报错；测试失败；运行时崩溃。
**Cause:** 没有运行 `codegraph_context` / `codegraph_impact` 检查调用链，直接修改了被多处引用的函数。
**Fix:** 回滚修改，先运行 `codegraph_context(task="...")` 和 `codegraph_impact(symbol="symbolName", depth=2)`，确认影响范围后再修改。
**Prevent:** 将影响分析设为修改前必做步骤，见 `workflows/impact-analysis.md`。

## **[refactor]** 用 find-and-replace 重命名符号

**Symptom:** 重命名后，部分引用没有被更新；或误改了同名字符串。
**Cause:** 使用全局文本替换，而非基于调用图的符号级分析。
**Fix:** 先用 `codegraph_node` 与 `codegraph_callers` 查明所有精确调用关系后再逐一重构。
**Prevent:** 禁止使用盲目 find-and-replace 重命名，见 SKILL.md Iron Laws。

## **[risk]** 忽略 HIGH/CRITICAL 风险警告

**Symptom:** 影响分析返回 HIGH 或 CRITICAL 风险，但继续修改后导致系统级故障。
**Cause:** 低估了修改的影响范围，或认为"只是小改动"。
**Fix:** 停止修改，向用户报告风险，等待决策。
**Prevent:** HIGH/CRITICAL 风险必须向用户警告并等待确认。

## **[index]** 索引未初始化或过期导致查询结果不准确

**Symptom:** `codegraph_context` / `codegraph_impact` 返回空结果或遗漏最新文件。
**Cause:** 项目尚未运行 `codegraph init -i`，或代码大改后未更新 `.codegraph/` 索引。
**Fix:** 在项目根目录运行 `codegraph init -i`（或 `codegraph index`），并用 `codegraph_status` 验证索引状态。
**Prevent:** 初始化项目或大幅重构后检查 `codegraph_status`。
