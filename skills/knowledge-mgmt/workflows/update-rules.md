# Update Rules Workflow

更新 skill 规则的工作流程。

## When to Apply

- 发现新的 gotcha/pitfall
- 规则需要调整
- 工作流需要优化

## Steps

### 1. 定位更新位置

根据内容类型选择目标:

| 内容类型 | 目标位置 |
|---------|---------|
| 约束规则 | `rules/` |
| 工作流程 | `workflows/` |
| 背景/陷阱 | `references/` |
| 已知坑 | `references/gotchas.md` |

### 2. 泛化处理

将具体发现转化为可复用模式:

```
原始: "bigscreen 项目打包时 vite.config.js 配置错误..."
泛化: "Vue 3 大屏项目打包配置注意事项..."
```

### 3. 激活设计

确保新知识在任务路径上:

- [ ] 添加到 SKILL.md 路由？
- [ ] 添加到 workflow checklist？
- [ ] 添加到 Common Pitfalls？

### 4. 记录更新

使用 git commit message 记录:

```
skill: 添加 [topic] gotcha

- Symptom: ...
- Cause: ...
- Fix: ...
- Link: workflows/xxx.md checklist
```

## Anti-Patterns

- 不要预填 gotchas 模板 (空文件等发现)
- 不要在 templates 中放项目特定内容
- 不要只存储不激活
