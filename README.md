# Trellis + GitNexus + skill-based 三框架集成模板

这是一个融合了三个框架的项目模板，实现项目管理、代码智能和知识自演进的协同工作。

## 三框架协同

```
┌─────────────────────────────────────────────────────────────┐
│                      AGENTS.md (薄壳)                        │
│                 Quick Routing Block (路由入口)               │
└─────────────────────────────────────────────────────────────┘
                              │
         ┌────────────────────┼────────────────────┐
         ▼                    ▼                    ▼
┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
│ project-workflow│  │code-intelligence│  │ knowledge-mgmt  │
│    (Trellis)    │  │   (GitNexus)    │  │  (skill-based)  │
├─────────────────┤  ├─────────────────┤  ├─────────────────┤
│ 项目管理        │  │ 代码智能        │  │ 知识自更新      │
│ - 任务追踪      │  │ - 影响分析      │  │ - 踩坑回填      │
│ - 工作流规范    │  │ - 重构安全      │  │ - Task Closure  │
│ - 编码指南      │  │ - 调试追踪      │  │ - AAR 扫描      │
└─────────────────┘  └─────────────────┘  └─────────────────┘
```

## 包含内容

### 核心技能 (skills/)

| Skill | 框架 | 用途 |
|-------|-----|------|
| `project-workflow` | Trellis | 项目管理、任务追踪、编码规范 |
| `code-intelligence` | GitNexus | 影响分析、重构、调试追踪 |
| `knowledge-mgmt` | skill-based | 知识沉淀、踩坑回填、自更新 |

### 支持平台

- Claude Code (`.claude/`)
- Cursor (`.cursor/`)
- OpenCode (`.opencode/`)
- 通用 Agents (`.agents/`)

### GitNexus Skills (marketplace/)

- `gitnexus-integration` — 核心集成规则
- `gitnexus-impact-analysis` — 影响分析
- `gitnexus-exploring` — 架构探索
- `gitnexus-debugging` — 调试追踪
- `gitnexus-refactoring` — 重构指南
- `gitnexus-cli` — CLI 命令参考
- `gitnexus-guide` — 工具参考

## 使用方法

### 方式一：使用 trellis init

```bash
# 创建新项目
mkdir my-project && cd my-project
git init

# 使用此模板初始化
trellis init --registry gh:AIxiaoHanBao/trellis-templ

# 分析代码库
gitnexus analyze

# 查看知识图谱
gitnexus wiki
```

### 方式二：克隆模板

```bash
# 克隆模板到新项目目录
git clone https://github.com/AIxiaoHanBao/trellis-templ.git my-new-project
cd my-new-project

# 删除模板的 git 历史
rm -rf .git

# 初始化新项目
git init
trellis init --claude --cursor --opencode --yes
gitnexus analyze
```

### 方式三：复制到现有项目

```bash
# 复制 skills 目录
cp -r ~/templates/trellis-templ/skills ./

# 复制 AGENTS.md
cp ~/templates/trellis-templ/AGENTS.md ./

# 初始化 Trellis
trellis init --yes
gitnexus analyze
```

## Iron Laws (核心规则)

### 代码修改前 (GitNexus)

1. **MUST** 运行 `gitnexus_impact` 检查影响范围
2. **MUST** 报告 blast radius 给用户
3. **MUST** 警告 HIGH/CRITICAL 风险

### 任务完成后 (skill-based)

1. **MUST** 执行 Task Closure Protocol
2. **MUST** 检查是否有值得记录的经验
3. **MUST** 确保新知识在激活路径上

### 项目管理 (Trellis)

1. **MUST** 遵循 `.trellis/workflow.md`
2. **MUST** 在 `.trellis/tasks/` 记录任务

## 目录结构

```
项目根目录/
├── .trellis/              # Trellis 项目管理
│   ├── workflow.md        # 开发阶段、任务创建规则
│   ├── spec/              # 编码规范
│   ├── tasks/             # 任务记录
│   └── workspace/         # 开发者日志
│
├── skills/                # skill-based 架构
│   ├── project-workflow/  # Trellis 工作流
│   │   ├── SKILL.md
│   │   ├── rules/
│   │   ├── workflows/
│   │   └── references/
│   ├── code-intelligence/ # GitNexus 代码智能
│   │   ├── SKILL.md
│   │   ├── workflows/impact-analysis.md
│   │   └── references/gotchas.md
│   └── knowledge-mgmt/    # 知识管理
│       ├── SKILL.md
│       ├── workflows/
│       │   ├── task-closure.md
│       │   ├── record-gotcha.md
│       │   └── update-rules.md
│       └── references/
│           └── gotchas.md
│
├── .claude/skills/        # Claude 技能壳
├── .cursor/skills/        # Cursor 技能壳
├── .opencode/skills/      # OpenCode 技能壳
├── .agents/skills/        # 通用技能壳
│
├── marketplace/           # 模板市场
│   ├── skills/            # 可复用技能
│   └── specs/             # 规范模板
│
├── AGENTS.md              # 薄壳路由入口
├── index.json             # 模板索引
└── README.md
```

## 自更新机制

skill-based 架构的核心特性：**踩坑回填**

```
发现陷阱 → 记录到 gotchas.md → 链接到 workflow checklist → 下次自动激活
```

### Task Closure Protocol

每次任务完成后:

1. **约束检查** — 原始约束是否满足？
2. **AAR 扫描** — 有什么值得记录的经验？
3. **泛化检查** — 是否可复用于其他项目？
4. **激活检查** — 新知识是否在任务路径上？

### Progressive Rigor

根据压力增长，不要过早优化:

| 层级 | 结构 | 触发条件 |
|-----|------|---------|
| Single-file | 仅 `SKILL.md` | < 3 主题 |
| Folder-light | `+ rules/` | 3-5 主题或 1 个工作流 |
| Full | `+ workflows/` + `references/` | ≥ 3 路由任务，有踩坑日志 |

## 更新模板

```bash
cd ~/templates/trellis-templ
git pull
```

---

**作者**: Hermes Agent  
**版本**: 2.0.0  
**许可证**: MIT
