# Trellis + GitNexus + skill-based 三框架集成模板
首先感谢大佬的开源项目带来的启发和灵感，其中 自演进知识库来自大佬的项目集合在一起：
[如何写一个好的skill 让你的效率加倍](https://linux.do/t/topic/1923706)
让 AI 编程助手具备：**项目管理能力** + **代码智能** + **自演进知识库**。

---

## 原理

### 三个架构

| 框架 | 职责 | 核心能力 |
|-----|------|---------|
| **Trellis** | 项目管理 | 任务追踪、工作流规范、编码指南 |
| **GitNexus** | 代码智能 | 影响分析、调用图、执行流程追踪 |
| **skill-based** | 知识自更新 | 踩坑回填、AAR 扫描、经验沉淀 |

### 核心规则 (Iron Laws)

**代码修改前一定要执行的** (GitNexus知识图谱搜索):
1. `gitnexus_impact` → 检查修改前后影响范围
2. 报告 blast radius → 告知风险情况给操作员
3. HIGH/CRITICAL 风险 → 必须警告并且提醒注意事项

**任务完成后的操作** (skill-based记录经验):
1. Task Closure Protocol → AAR 扫描
2. 检查是否有值得记录的经验 → 泛化后写入 gotchas.md
3. 确保新知识在任务路径上 → 激活而非仅存储

**项目管理** (Trellis):
1. 遵循 `.trellis/workflow.md` → 标准化流程
2. 任务记录在 `.trellis/tasks/` → 可追溯历史操作记录能够查找对应的操作历史

---

## 安装

### 前置依赖

| 依赖 | 安装命令 | 用途 |
|-----|---------|------|
| Node.js | `brew install node` | GitNexus 运行环境 |
| GitNexus | `npm install -g gitnexus` | 代码智能 |
| Trellis | `npm install -g @mindfoldhq/trellis` | 项目管理 |

> 重要：Trellis 包名是 `@mindfoldhq/trellis`，不是 `@aspect-build/trellis`

---

## 快速开始（推荐流程）

### 步骤 1: 确保依赖安装成功

```bash
# 检查 Trellis 安装
trellis --version

# 检查 GitNexus 安装
gitnexus --version
```

### 步骤 2: 在项目中初始化

```bash
# 进入你的项目目录
cd your-project

# 运行 trellis init
trellis init
```

### 步骤 3: 选择智能体文件

在交互式界面中，选择你需要的智能体支持：
- `.claude/` — Claude Code
- `.cursor/` — Cursor
- `.opencode/` — OpenCode
- `.agents/` — 通用 Agents

### 步骤 4: 选择模板

当提示选择模板时：
1. 选择 **custom** 选项
2. 输入模板仓库链接：`https://github.com/AIxiaoHanBao/trellis-templ`

### 步骤 5: 更新 `.gitignore` 并生成知识图谱

> **重要**：`trellis init` 本身不会修改 `.gitignore`，直接执行会导致工作区出现大量未跟踪的模板和索引文件。请运行以下命令自动屏蔽：

```bash
# 自动将模板目录及索引目录添加到 .gitignore（幂等，可重复执行）
curl -fsSL https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/main/scripts/update-gitignore.sh | bash

# 分析代码库，生成知识图谱
gitnexus analyze
```

### 步骤 6: 启动智能体

```bash
# 例如使用 OpenCode
opencode

# 或 Claude Code
claude
```

---

## 效果预览

初始化完成后，GitNexus 会自动分析代码并生成知识图谱：

![知识图谱和注意事项|690x439](upload://3nFttRiYETOqPSm2fPxVjaLS8A4.jpeg)

---

## 其他方式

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

# 2. 下载并运行初始化脚本（自动复制模板并更新 .gitignore）
curl -fsSL https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/main/scripts/init-triple-framework.sh | bash

# 或不依赖 git，直接通过 raw 下载安装：
# curl -fsSL https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/main/scripts/install-gitnexus-trellis.sh | bash
```

### 方式三：命令行指定模板

```bash
# 直接指定模板仓库
trellis init --registry gh:AIxiaoHanBao/trellis-templ

# 初始化知识图谱
gitnexus analyze
gitnexus wiki
```



---

## 启动步骤

### 1. 分析代码库
拉取到模版之后放到自己的项目中后进行trellis初始化之后
![image|690x390](upload://d6xlVQyplp9kN2P1xPLpXDRTCAI.jpeg)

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


**OpenCode**:
```bash
opencode
# .opencode/skills/ 下的 skills 自动加载
```
![image|690x154](upload://9HajrxzrFarkZnxt82tYIzeuvJ7.jpeg)
![image|690x218](upload://pmJVHfu7BDxSb1anBeCfbPPkxRN.jpeg)
![PixPin\_2026-05-11\_18-32-51|690x397](upload://i2Yw3sU3JW5YjcfQNml1a3Wi1s3.jpeg)

---

## 使用方法（ai润色部分）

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

### 代码修改示例（ai润色部分）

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

## 目录结构（ai润色部分）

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

### Task Closure Protocol（ai润色部分）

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
