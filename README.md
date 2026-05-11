# Trellis + GitNexus 项目模板

这是一个集成了 GitNexus 代码智能框架的 Trellis 项目模板。

## 包含内容

### Trellis Skills

- `gitnexus-integration` — 核心集成规则
- `gitnexus-impact-analysis` — 影响分析
- `gitnexus-exploring` — 架构探索
- `gitnexus-debugging` — 调试追踪
- `gitnexus-refactoring` — 重构指南
- `gitnexus-cli` — CLI 命令参考
- `gitnexus-guide` — 工具参考

### 支持平台

- Claude Code (`.claude/`)
- Cursor (`.cursor/`)
- OpenCode (`.opencode/`)
- 通用 Agents (`.agents/`)

## 使用方法

### 方式一：克隆模板

```bash
# 克隆模板到新项目目录
git clone <template-repo-url> my-new-project
cd my-new-project

# 删除模板的 git 历史
rm -rf .git

# 初始化新项目
git init
trellis init --claude --cursor --opencode --yes
gitnexus analyze
```

### 方式二：复制 skills 到现有项目

```bash
# 复制 GitNexus skills 到你的项目
cp -r ~/templates/trellis-gitnexus-template/.claude/skills/gitnexus* .claude/skills/
cp -r ~/templates/trellis-gitnexus-template/.cursor/skills/gitnexus* .cursor/skills/
cp -r ~/templates/trellis-gitnexus-template/.opencode/skills/gitnexus* .opencode/skills/

# 复制 AGENTS.md
cp ~/templates/trellis-gitnexus-template/AGENTS.md .
```

### 方式三：使用脚本自动初始化

```bash
# 创建 init 脚本
cat > /usr/local/bin/trellis-init-gitnexus << 'EOF'
#!/bin/bash
# Trellis + GitNexus 初始化脚本

TEMPLATE_DIR=~/templates/trellis-gitnexus-template

# 运行 trellis init
trellis init --claude --cursor --opencode --yes

# 复制 GitNexus skills
cp -r $TEMPLATE_DIR/.claude/skills/gitnexus* .claude/skills/ 2>/dev/null
cp -r $TEMPLATE_DIR/.cursor/skills/gitnexus* .cursor/skills/ 2>/dev/null
cp -r $TEMPLATE_DIR/.opencode/skills/gitnexus* .opencode/skills/ 2>/dev/null
cp -r $TEMPLATE_DIR/.agents/skills/gitnexus* .agents/skills/ 2>/dev/null

# 复制 AGENTS.md
cp $TEMPLATE_DIR/AGENTS.md . 2>/dev/null

echo "✓ Trellis + GitNexus 初始化完成"
echo "运行 'gitnexus analyze' 生成知识图谱"
EOF

chmod +x /usr/local/bin/trellis-init-gitnexus

# 使用
cd my-project
trellis-init-gitnexus
```

## 初始化后步骤

1. **分析代码库**
   ```bash
   gitnexus analyze
   ```

2. **查看知识图谱**
   ```bash
   gitnexus wiki
   ```

3. **在 AI 编程平台中使用**
   - 打开 Claude Code / Cursor / OpenCode
   - 使用 `/trellis:start` 开始会话
   - GitNexus skills 会自动加载

## 核心规则

### 代码修改前必做

1. **MUST 运行 `gitnexus_impact`** 检查影响范围
2. **MUST 报告 blast radius** 给用户
3. **MUST 警告** HIGH/CRITICAL 风险

### 禁止事项

- 禁止未经影响分析直接修改代码
- 禁止忽略 HIGH/CRITICAL 风险警告
- 禁止用 find-and-replace 重命名符号

## 更新模板

```bash
cd ~/templates/trellis-gitnexus-template
git pull
```

---

**作者**: Hermes Agent  
**版本**: 1.0.0  
**许可证**: MIT