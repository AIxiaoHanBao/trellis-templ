# Trellis + CodeGraph + skill-based 三框架集成模板

首先感谢大佬的开源项目带来的启发和灵感，其中 自演进知识库来自大佬的项目集合在一起：

[如何写一个好的skill 让你的效率加倍](https://linux.do/t/topic/1923706)

让 AI 编程助手具备：**项目管理能力** + **代码智能（CodeGraph MCP）** + **自演进知识库**。

---

## 原理

### 三个架构

| 框架 | 职责 | 核心能力 |
|-----|------|---------|
| **Trellis** | 项目管理 | 任务追踪、工作流规范、编码指南 |
| **CodeGraph** | 代码智能（MCP 原生） | 调用图、影响分析、trace 追踪、符号搜索 |
| **skill-based** | 知识自更新 | 踩坑回填、AAR 扫描、经验沉淀 |

### 核心规则 (Iron Laws)

**代码修改前一定要执行的** (CodeGraph MCP 知识图谱分析):
1. `codegraph_context` → 一键获取任务上下文（替代 gitnexus impact）
2. `codegraph_impact` → 检查修改前后影响范围
3. 报告 blast radius → 告知风险情况给操作员
4. HIGH/CRITICAL 风险 → 必须警告并且提醒注意事项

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
| Node.js | `brew install node` | CodeGraph 运行环境（可选） |
| Trellis | `npm install -g @mindfoldhq/trellis` | 项目管理 |
| CodeGraph | 见下方安装说明 | 代码智能（MCP） |

> 重要：Trellis 包名是 `@mindfoldhq/trellis`，不是 `@aspect-build/trellis`
> 
> **CodeGraph 安装（二选一）**：
> ```bash
> # 方式一：一键安装（推荐，无需 Node.js）
> curl -fsSL https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.sh | sh
> 
> # 方式二：使用 npm（需要 Node.js）
> npm i -g @colbymchenry/codegraph
> 
> # 验证安装
> codegraph --version
> ```

### CodeGraph 初始化项目

```bash
# 进入你的项目目录
cd your-project

# 初始化 .codegraph/ 索引目录并构建初始图谱
codegraph init -i

# 或分步执行：
# codegraph init    # 只创建 .codegraph/ 目录
# codegraph index   # 构建索引
```

<sub>CodeGraph 会捆绑自己的运行时 — 无需编译，无需原生构建，在任何地方都能工作。交互式安装器会自动配置你的智能体（Claude Code、Cursor、OpenCode、Hermes Agent 等）。</sub>

---

## 快速开始（推荐流程）

### 步骤 1: 确保依赖安装成功

```bash
# 检查 Trellis 安装
trellis --version

# 检查 CodeGraph 安装
codegraph --version
```

### 步骤 2: 在项目中初始化 Trellis（拉取模板）

通过 trellis registry 格式可以直接指定拉取哪个分支：

```bash
# 方式 A：拉取 dev-codegraph 分支（包含 CodeGraph 集成的最新版本） ⭐ 推荐
trellis init --registry "gh:AIxiaoHanBao/trellis-templ#dev-codegraph"

# 方式 B：拉取默认 main 分支
trellis init --registry "gh:AIxiaoHanBao/trellis-templ"
```

> `gh:user/repo#branch` 格式的 registry 可以直接从指定分支拉取模板文件。
> 如果 trellis 交互式询问模板，选择 **custom** 并输入仓库 URL：
> `https://github.com/AIxiaoHanBao/trellis-templ`（默认分支）
> 或 `https://github.com/AIxiaoHanBao/trellis-templ/tree/dev-codegraph`（dev-codegraph 分支）

### 步骤 3: 更新 `.gitignore` 并初始化 CodeGraph 索引

> **重要**：`trellis init` 本身不会修改 `.gitignore`，直接执行会导致工作区出现大量未跟踪的模板和索引文件。请运行以下命令自动屏蔽：

```bash
# 自动将模板目录及 .codegraph/ 添加到 .gitignore（幂等，可重复执行）
curl -fsSL https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/dev-codegraph/scripts/update-gitignore.sh | bash

# 初始化 .codegraph/ 目录并构建知识图谱
codegraph init -i

# 验证索引状态
codegraph status
```

### 步骤 4: 启动智能体

```bash
# OpenCode
opencode

# 或 Claude Code
claude

# 或 Cursor
cursor .
```

> CodeGraph MCP 工具在 AI 对话中自动可用，无需额外配置。

---

## 效果预览

初始化完成后，CodeGraph 会自动分析代码并提供知识图谱能力：

- `codegraph_context` → 一键任务分析（首选）
- `codegraph_files` → 项目结构树
- `codegraph_impact` → 影响分析
- `codegraph_trace` → 调用链路追踪
- `codegraph_explore` → 批量查看相关源码

**CodeGraph 优势**：
- ✅ 比传统文件扫描节省约 25% 成本
- ✅ 减少约 62% 的工具调用次数
- ✅ 100% 本地运行，无需联网

---

## 其他方式

### 方式一：新项目初始化（手动拉取模板）

```bash
# 1. 创建项目目录
mkdir my-project && cd my-project
git init

# 2. 初始化 CodeGraph 索引
codegraph init -i

# 3. 克隆指定分支（dev-codegraph 包含 CodeGraph 集成）
git clone -b dev-codegraph https://github.com/AIxiaoHanBao/trellis-templ.git /tmp/trellis-templ

# 如果只想用 master 分支：
# git clone https://github.com/AIxiaoHanBao/trellis-templ.git /tmp/trellis-templ

# 4. 复制必要文件
cp -r /tmp/trellis-templ/skills ./
cp -r /tmp/trellis-templ/.claude ./
cp -r /tmp/trellis-templ/.cursor ./
cp -r /tmp/trellis-templ/.opencode ./
cp -r /tmp/trellis-templ/.agents ./
cp /tmp/trellis-templ/AGENTS.md ./

# 5. 初始化 Trellis (可选)
trellis init --yes

# 清理临时目录
rm -rf /tmp/trellis-templ
```

### 方式二：现有项目集成

```bash
# 1. 在项目根目录执行
cd your-project

# 2. 初始化 CodeGraph（如果还没做）
codegraph init -i

# 3. 下载并运行初始化脚本（自动拉取 dev-codegraph 分支并更新 .gitignore）
curl -fsSL https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/dev-codegraph/scripts/init-triple-framework.sh | bash

# 或不依赖 git，直接通过 raw 下载安装：
# curl -fsSL https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/dev-codegraph/scripts/install-gitnexus-trellis.sh | bash
```

### 方式三：命令行直接指定分支（推荐）

```bash
# 直接指定模板仓库和分支（最简洁）
trellis init --registry "gh:AIxiaoHanBao/trellis-templ#dev-codegraph"

# 拉取默认 main 分支
trellis init --registry "gh:AIxiaoHanBao/trellis-templ"

# 补充更新 .gitignore 屏蔽模板与索引文件
curl -fsSL https://raw.githubusercontent.com/AIxiaoHanBao/trellis-templ/dev-codegraph/scripts/update-gitignore.sh | bash
```

**注意**: `#branch` 格式需要 trellis 版本支持。如果提示 registry 无法访问，请使用方式一或方式二手动下载。

---

## 启动步骤

### 1. 初始化项目（首次必做）

```bash
# 进入你的项目目录
cd your-project

# 初始化 CodeGraph 索引（一键完成）
codegraph init -i

# 验证索引状态
codegraph status
```

> 索引会生成 `.codegraph/` 目录，包含代码知识图谱数据

### 2. 在 AI 编程工具中使用

**OpenCode**:
```bash
opencode
# .opencode/skills/ 下的 skills 自动加载
# CodeGraph MCP 工具自动可用
```

**Claude Code**:
```bash
claude
# .claude/ 下的配置自动加载
```

**Cursor**:
```bash
cursor .
# .cursor/ 下的配置自动加载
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
5. 使用 CodeGraph 分析（如需要）
   - codegraph_context → 任务上下文
   - codegraph_impact → 影响分析
   ↓
6. Task Closure Protocol → AAR 扫描
   ↓
7. 经验沉淀 → gotchas.md (如有)
```

### 触发词示例

| 任务类型 | 触发词 | 路由 Skill |
|---------|-------|-----------|
| 项目管理 | "初始化"、"创建任务"、"trellis" | `project-workflow` |
| 代码修改 | "修改代码"、"重构"、"影响分析"、"codegraph" | `code-intelligence` |
| 知识管理 | "记录经验"、"更新规则"、"踩坑" | `knowledge-mgmt` |

### 代码修改示例

```
用户: 请修改 getUserInfo 函数，增加返回字段

Agent 内部流程:
1. [AGENTS.md] 匹配路由 → code-intelligence
2. [code-intelligence/SKILL.md] 加载规则
3. [workflow/impact-analysis.md] 执行影响分析
   - 运行 codegraph_context(task="修改 getUserInfo 增加返回字段")
   - 或使用 codegraph_impact(symbol="getUserInfo", depth=2)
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
│   ├── code-intelligence/ # CodeGraph 代码智能 Skill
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
└── AGENTS.md              # 薄壳路由入口 (必须)
```

---

## CodeGraph MCP 工具速查表

| 工具 | 用途 | 示例 |
|------|------|------|
| `codegraph_files` | 项目文件结构 | 获取目录树 + 文件元数据 |
| `codegraph_search` | 按名称搜索符号 | 找所有 Controller/Service |
| `codegraph_context` | **首选** 任务上下文 | 一键分析登录流程 |
| `codegraph_node` | 符号详情 + 调用关系 | 查看函数定义和调用者 |
| `codegraph_explore` | 批量查看相关源码 | 一次获取多个相关文件 |
| `codegraph_impact` | 影响分析 | 评估修改 UserModel 的影响 |
| `codegraph_trace` | 调用链路追踪 | 追踪 API 到数据库的完整链路 |
| `codegraph_callees` | 查找被调用函数 | 查看函数内部调用了什么 |
| `codegraph_callers` | 查找调用者 | 谁调用了这个函数 |
| `codegraph_status` | 查看索引状态 | 检查 .codegraph/ 索引是否正常 |

**核心优势 vs GitNexus：**
- ✅ 无需安装 — MCP 原生集成
- ✅ 真正的调用图分析（不只是静态关系）
- ✅ 影响分析 + trace 追踪
- ✅ 多项目支持（可指定 projectPath）
- ✅ 一次 `codegraph_context` 抵 5 次工具调用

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
- CodeGraph → 代码级智能分析（MCP 原生，无需安装）
- skill-based → 知识级自演进

### Q: 可以只用其中一部分吗？

可以：
- 只用 CodeGraph → 直接在对话中使用 MCP 工具（如 `codegraph_context`）
- 只用 skill-based → `cp -r skills ./`

### Q: gotchas.md 为什么是空的？

按设计如此。Gotchas 通过 AAR 在实际踩坑后填写，不预填模板内容。

### Q: 如何验证安装成功？

```bash
# 检查文件
ls skills/*/SKILL.md
ls AGENTS.md

# 在 AI 工具中验证 CodeGraph
# 问: "运行 codegraph_status 检查索引"
# 应该能看到项目文件结构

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

**版本**: 2.0.0 (CodeGraph 集成版)
**许可证**: MIT
**仓库**: https://github.com/AIxiaoHanBao/trellis-templ
