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

## **[storage]** 存储但未激活

**Symptom:** 踩过的坑被记录在 `references/gotchas.md`，但下次同样问题再次发生。
**Cause:** 只记录在 references，没有添加到工作流检查清单或 SKILL.md 路由。
**Fix:** 将 gotcha 链接到相关 workflow 的检查清单，或在 SKILL.md Common Pitfalls 中添加。
**Prevent:** 记录知识时，同时检查激活路径。

## **[generalization]** 项目特定记录

**Symptom:** 其他项目遇到同样问题，但 skill 中的记录无法复用。
**Cause:** 记录包含项目特定名称或上下文，如"在 bigscreen 项目中..."
**Fix:** 重写为模式描述，移除项目特定信息。
**Prevent:** 记录前应用泛化规则。

## **[closure]** 跳过 Task Closure Protocol

**Symptom:** 任务完成后，经验教训没有被捕获；下次遇到同样问题需要重新调试。
**Cause:** 认为"测试通过了就是完成"，跳过了 AAR 扫描。
**Fix:** 强制执行 Task Closure Protocol，将 AAR 作为完成门禁。
**Prevent:** 在 workflow 最后一步添加 Task Closure 检查。

## **[size]** SKILL.md 超过 100 行

**Symptom:** SKILL.md 内容过多，导航困难；用户/Agent 不愿阅读完整内容。
**Cause:** 把所有规则/工作流内联在 SKILL.md 中，没有拆分到子目录。
**Fix:** 审计 SKILL.md，将详细内容移动到 `rules/`、`workflows/`、`references/`。
**Prevent:** 定期检查 `wc -l SKILL.md`，超过 100 行就开始拆分。

## **[session]** 长会话中丢失上下文

**Symptom:** 长对话后 Agent 忘记规则，开始违反 SKILL.md 中的约束。
**Cause:** `/clear` 或 `/compact` 压缩了上下文，SKILL.md 被丢弃。
**Fix:** 安装 SessionStart hook，每次新会话重新加载 SKILL.md。
**Prevent:** 在 AGENTS.md 中添加 Quick Routing Block，确保上下文截断后仍能路由。

## **[route]** 多任务会话中跳过路由

**Symptom:** 第一个任务正常，后续任务违反规则。
**Cause:** Agent 认为"我已经读过 SKILL.md 了"，在后续任务中跳过重新匹配路由。
**Fix:** 强制每个新任务都重新读取 SKILL.md 并匹配路由。
**Prevent:** 在 SKILL.md 中添加 Session Discipline 部分提醒。
