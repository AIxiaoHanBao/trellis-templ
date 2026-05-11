# Record Gotcha Workflow

记录踩坑经验的工作流程。

## Trigger

- 调试花费 > 30 分钟
- 同样问题出现 ≥ 2 次
- 发现非直觉的行为

## Steps

### 1. 确认 Recording Threshold

记录条件 (至少满足 2 条):

- [ ] 可重复 (不是一次性环境问题)
- [ ] 代价高 (调试 > 30 分钟 或 导致故障)
- [ ] 非直觉 (看代码不会发现)

### 2. 选择目标 Skill

将 gotcha 放在最相关的 skill 的 `references/gotchas.md`:

| Gotcha 类型 | 目标 Skill |
|------------|-----------|
| 项目流程问题 | `project-workflow` |
| 代码修改问题 | `code-intelligence` |
| 知识管理问题 | `knowledge-mgmt` |

### 3. 编写 Entry

使用标准格式:

```markdown
## **[topic]** <short title>

**Symptom:** what you see when you hit this
**Cause:** why it happens (one paragraph max)
**Fix:** the minimal correct response
**Prevent:** how future tasks avoid this
```

### 4. 激活链接

确保 gotcha 被激活:

- 在相关 workflow 的 checklist 中添加检查项
- 或在 SKILL.md Common Pitfalls 中添加简短描述

### 5. 去重检查

搜索现有 gotchas:
- 相同 topic 标签?
- 相似 symptom?

如果已存在，考虑合并而非新增。

## Example

```markdown
## **[build]** Vite 打包内存溢出

**Symptom:** 打包时报 "JavaScript heap out of memory"
**Cause:** 大屏项目文件多，默认 Node 内存不足
**Fix:** 设置 `NODE_OPTIONS=--max-old-space-size=18192`
**Prevent:** 在 workflow 打包步骤添加内存配置提醒
```
