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
**Cause:** 没有运行 `gitnexus_impact` 检查调用链，直接修改了被多处引用的函数。
**Fix:** 回滚修改，先运行 `gitnexus_impact({target: "symbolName", direction: "upstream"})`，确认影响范围后再修改。
**Prevent:** 将影响分析设为修改前必做步骤，见 `workflows/impact-analysis.md`。

## **[refactor]** 用 find-and-replace 重命名符号

**Symptom:** 重命名后，部分引用没有被更新；或误改了同名字符串。
**Cause:** 使用全局文本替换，而非符号级重命名。
**Fix:** 使用 `gitnexus_rename` 工具，它理解调用图。
**Prevent:** 禁止使用 find-and-replace 重命名，见 SKILL.md Iron Laws。

## **[risk]** 忽略 HIGH/CRITICAL 风险警告

**Symptom:** 影响分析返回 HIGH 或 CRITICAL 风险，但继续修改后导致系统级故障。
**Cause:** 低估了修改的影响范围，或认为"只是小改动"。
**Fix:** 停止修改，向用户报告风险，等待决策。
**Prevent:** HIGH/CRITICAL 风险必须向用户警告并等待确认。

## **[commit]** 提交前未检测变更范围

**Symptom:** commit 后发现改了不该改的文件，或影响范围超出预期。
**Cause:** 没有运行 `gitnexus_detect_changes()` 验证变更。
**Fix:** 修改 commit，或创建新 commit 修正。
**Prevent:** 提交前必做 `gitnexus_detect_changes()`，见 SKILL.md。
