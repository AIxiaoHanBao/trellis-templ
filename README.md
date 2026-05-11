# Trellis + GitNexus + skill-based 三框架集成模板

让 AI 编程助手具备：**项目管理能力** + **代码智能** + **自演进知识库**。

---

## 原理

### 三个框架各司其职

| 框架 | 职责 | 核心能力 |
|-----|------|---------|
| **Trellis** | 项目管理 | 任务追踪、工作流规范、编码指南 |
| **GitNexus** | 代码智能 | 影响分析、调用图、执行流程追踪 |
| **skill-based** | 知识自更新 | 踩坑回填、AAR 扫描、经验沉淀 |

### 协同工作流

```
┌─────────────────────────────────────────────────────────────┐
│                      AGENTS.md (薄壳)                        │
│                 Quick Routing Block (路由入口)               │
│                  - 任务类型 → 路由到对应 Skill               │
│                  - 上下文截断后仍可恢复路由                   │
└─────────────────────────────────────────────────────────────┘
                              │
         ┌────────────────────┼────────────────────┐
         ▼                    ▼                    ▼
┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
│ project-workflow│  │code-intelligence│  │ knowledge-mgmt  │
│    (Trellis)    │  │   (GitNexus)    │  │  (skill-based)  │
├─────────────────┤  ├─────────────────┤  ├─────────────────┤
│                 │  │                 │  │                 │
│  任务开始 ──────┼──┼─→ 代码修改前 ───┼──┼─→ 任务完成后    │
│                 │  │                 │  │                 │
│  · 创建任务     │  │  · 影响分析     │  │  · AAR 扫描     │
│  · 追踪进度     │  │  · 重构安全     │  │  · 踩坑回填     │
│  · 编码规范     │  │  · 调试追踪     │  │  · 规则更新     │
│                 │  │                 │  │                 │
└─────────────────┘  └─────────────────┘  └─────────────────┘
         │                    │                    │
         └────────────────────┴────────────────────┘
                              │
                    ┌─────────▼─────────┐
                    │  Task Closure     │
                    │  Protocol (AAR)   │
                    │  经验回填 & 自更新 │
                    └───────────────────┘
```

### 核心规则 (Iron Laws)

**代码修改前** (GitNexus):
1. `gitnexus_impact` → 检查影响范围
2. 报告 blast radius → 让用户知情
3. HIGH/CRITICAL 风险 → 必须警告

**任务完成后** (skill-based):
1. Task Closure Protocol → AAR 扫描
2. 检查是否有值得记录的经验 → 泛化后写入 gotchas.md
3. 确保新知识在任务路径上 → 激活而非仅存储

**项目管理** (Trellis):
1. 遵循 `.trellis/workflow.md` → 标准化流程
2. 任务记录在 `.trellis/tasks/` → 可追溯

---

## 安装

### 前置依赖

| 依赖 | 安装命令 | 用途 |
|-----|---------|------|
| Node.js | `brew install node` | GitNexus 运行环境 |
| GitNexus | `npm install -g gitnexus` | 代码智能 |
| Trellis | `npm install -g @aspect-build/trellis` | 项目管理 (可选) |

### 方式一：新项目初始化

```bash
# 1. 创建项目目录
mkdir my-project && cd my-project
git init

# 2. 克隆模板到临时目录
git clone https://github.com/AIxiaoHanBao/trellis-templ.git /tmp/trellis-templ

# 3. 复制必要文件
cp -r /tmp/trellis-templ/skills ./
cp -r /tmp/trellis-templ/.claude ./
cp -r /tmp/trellis-templ/.cursor ./
cp -r /tmp/trellis-templ/.opencode ./
cp -r /tmp/trellis-templ/.agents ./
cp /tmp/trellis-templ/AGENTS.md ./

# 4. 初始化 Trellis (可选)
trellis init --yes

# 5. 分析代码库 (生成知识图谱)
gitnexus analyze

# 清理临时目录
rm -rf /tmp/trellis-templ
```

### 方式二：现有项目集成

```bash
# 1. 在项目根目录执行
cd your-project

# 2. 下载并运行初始化脚本
curl -fsSL https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/main/scripts/init-triple-framework.sh | bash

# 或手动复制
git clone https://github.com/AIxiaoHanBao/trellis-templ.git /tmp/trellis-templ
cp -r /tmp/trellis-templ/skills ./
cp /tmp/trellis-templ/AGENTS.md ./
gitnexus analyze
```

---

## 启动步骤

### 1. 分析代码库

```bash
# 在项目根目录运行
gitnexus analyze

# 等待分析完成，会生成:
# - symbols: 函数、类、变量
# - relationships: 调用关系
# - processes: 执行流程
```

### 2. 启动 MCP 服务器 (可选)

```bash
# 启动 GitNexus MCP 服务器
gitnexus mcp

# 或使用 npx
npx gitnexus mcp
```

### 3. 在 AI 编程工具中使用

**Claude Code**:
```bash
# 打开项目
cd my-project
claude

# Skills 自动加载，开始对话
> 请帮我修改 getUserInfo 函数...
```

**Cursor**:
```
# 直接打开项目目录
# .cursor/skills/ 下的 skills 自动可用
```

**OpenCode**:
```bash
opencode
# .opencode/skills/ 下的 skills 自动加载
```

---

## 使用方法

### 日常使用流程

```
1. 用户提出任务
   ↓
2. Agent 读取 AGENTS.md → 匹配路由
   ↓
3. 路由到对应 Skill → 读取 SKILL.md
   ↓
4. 执行 Skill Workflow
   ↓
5. Task Closure Protocol → AAR 扫描
   ↓
6. 经验沉淀 → gotchas.md (如有)
```

### 触发词示例

| 任务类型 | 触发词 | 路由 Skill |
|---------|-------|-----------|
| 项目管理 | "初始化"、"创建任务"、"trellis" | `project-workflow` |
| 代码修改 | "修改代码"、"重构"、"影响分析" | `code-intelligence` |
| 知识管理 | "记录经验"、"更新规则"、"踩坑" | `knowledge-mgmt` |

### 代码修改示例

```
用户: 请修改 getUserInfo 函数，增加返回字段

Agent 内部流程:
1. [AGENTS.md] 匹配路由 → code-intelligence
2. [code-intelligence/SKILL.md] 加载规则
3. [workflow/impact-analysis.md] 执行影响分析
   - 运行 gitnexus_impact({target: "getUserInfo"})
   - 报告 blast radius: "3 处调用，影响 2 个执行流程"
   - 风险等级: MEDIUM
4. 执行修改
5. [knowledge-mgmt/workflow/task-closure.md] AAR 扫描
   - 是否有值得记录的经验？
   - 如有 → 写入 gotchas.md
```

---

## 目录结构

```
项目根目录/
├── .trellis/              # Trellis 项目管理 (trellis init 生成)
│   ├── workflow.md        # 开发阶段、任务创建规则
│   ├── spec/              # 编码规范
│   ├── tasks/             # 任务记录
│   └── workspace/         # 开发者日志
│
├── skills/                # skill-based 架构 (核心知识库)
│   ├── project-workflow/  # Trellis 工作流 Skill
│   │   ├── SKILL.md       # 入口 (≤100行)
│   │   ├── rules/         # 约束规则
│   │   ├── workflows/     # 工作流程
│   │   └── references/    # 背景知识
│   │       └── gotchas.md # 陷阱日志
│   │
│   ├── code-intelligence/ # GitNexus 代码智能 Skill
│   │   ├── SKILL.md
│   │   ├── workflows/
│   │   │   └── impact-analysis.md
│   │   └── references/
│   │       └── gotchas.md
│   │
│   └── knowledge-mgmt/    # 知识管理 Skill
│       ├── SKILL.md
│       ├── workflows/
│       │   ├── task-closure.md    # Task Closure Protocol
│       │   ├── record-gotcha.md   # 踩坑记录流程
│       │   └── update-rules.md    # 规则更新流程
│       └── references/
│           └── gotchas.md
│
├── .claude/skills/        # Claude Code 技能壳
├── .cursor/skills/        # Cursor 技能壳
├── .opencode/skills/      # OpenCode 技能壳
├── .agents/skills/        # 通用技能壳
│
├── marketplace/           # 模板市场
│   └── skills/           # GitNexus skills
│
└── AGENTS.md              # 薄壳路由入口 (必须)
```

---

## 自更新机制

### 核心原则

**Activation over Storage** — 记录的知识必须在任务路径上激活，否则只是"存储"而非"捕获"。

### Task Closure Protocol

每次非平凡任务完成后执行:

```
Phase 1: 约束检查
  - 原始需求是否满足？
  - 所有约束条件是否达成？

Phase 2: AAR (After-Action Review)
  - 有什么意外发现？
  - 有什么可复用的模式？
  - 有什么值得记录的 pitfall？

Phase 3: 泛化检查
  - 脱离当前项目上下文
  - 写成模式描述

Phase 4: 激活检查
  - 新知识是否在 SKILL.md 路由？
  - 是否在 workflow checklist？
```

### Progressive Rigor (分层演进)

不要过早优化，根据压力增长:

| 层级 | 结构 | 触发条件 |
|-----|------|---------|
| Single-file | 仅 `SKILL.md` | < 3 主题 |
| Folder-light | `+ rules/` | 3-5 主题或 1 个工作流 |
| Full | `+ workflows/` + `references/` | ≥ 3 路由任务，有踩坑日志 |

---

## 常见问题

### Q: 为什么需要三个框架？

各有专长，互补：
- Trellis → 项目级流程管理
- GitNexus → 代码级智能分析
- skill-based → 知识级自演进

### Q: 可以只用其中一部分吗？

可以：
- 只用 GitNexus → `cp -r marketplace/skills/gitnexus* .claude/skills/`
- 只用 skill-based → `cp -r skills ./`

### Q: gotchas.md 为什么是空的？

按设计如此。Gotchas 通过 AAR 在实际踩坑后填写，不预填模板内容。

### Q: 如何验证安装成功？

```bash
# 检查文件
ls skills/*/SKILL.md
ls AGENTS.md

# 检查 GitNexus
gitnexus analyze

# 在 AI 工具中
# 问: "现在的 skill 路由有哪些？"
# 应该能看到三个 skill 的路由表
```

---

## 更新模板

```bash
# 更新本地模板
cd /path/to/trellis-templ
git pull

# 更新项目中的 skills
cp -r /path/to/trellis-templ/skills ./your-project/
```

---

**版本**: 2.0.0  
**许可证**: MIT  
**仓库**: https://github.com/AIxiaoHanBao/trellis-templ
