# GitNexus 项目规范

此 spec template 为项目提供 GitNexus 代码智能框架的基础配置。

## 安装后操作

Spec 安装后，运行以下命令初始化 GitNexus：

```bash
gitnexus analyze
gitnexus wiki
```

## 文件说明

| 文件 | 用途 |
|------|------|
| `AGENTS.md` | 项目入口文档，包含 GitNexus 规则摘要 |

## 核心规则

### 代码修改前必做

1. **MUST 运行 `gitnexus_impact`** 检查影响范围
2. **MUST 报告 blast radius** 给用户
3. **MUST 警告** HIGH/CRITICAL 风险

### 禁止事项

- 禁止未经影响分析直接修改代码
- 禁止忽略 HIGH/CRITICAL 风险警告
- 禁止用 find-and-replace 重命名符号

## 下一步

安装此 spec 后，建议：

1. 运行 `npx skills add gh:AIxiaoHanBao/trellis-templ -s gitnexus` 安装 GitNexus skills
2. 在 Claude Code/Cursor/OpenCode 中使用 `/trellis:start` 开始会话
3. GitNexus skills 会自动加载并提供代码智能支持

---

**相关 Skills**: `gitnexus`, `gitnexus-integration`