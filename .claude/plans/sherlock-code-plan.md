# Sherlock Code — AI 协作开发工作流模板项目

> **定位**：开源模板项目（独立仓库），将 Claude Code + cc-switch + DeepSeek 的协作流程封装为可复用的工程模板。
> **仓库**：https://github.com/wjhwhs888/sherlock-code.git
> **协议**：MIT

---

## 一、项目定义

| 项 | 内容 |
|------|------|
| 项目名 | Sherlock Code |
| 仓库 | `https://github.com/wjhwhs888/sherlock-code.git` |
| 定位 | 基于 Claude Code + cc-switch + DeepSeek 的 AI 编程助手工作流模板 |
| 协议 | MIT |
| 目标用户 | 使用 Claude Code 的开发者，希望降低 API 成本、规范化 AI 协作流程 |
| 核心价值 | ① 真实项目长期验证（50+ 天、60%+ 进度、102 元） ② 缓存命中时成本降至 Claude 的 1/178 ③ 一键初始化 ④ 按语言分类的规则模板 |

---

## 二、目录结构

```
sherlock-code/
├── README.md
├── LICENSE
├── plans/                            # 项目规划文档
│   └── README.md
├── template/                         # 核心模板（按语言分类）
│   ├── universal/                    # 通用模板（任何语言）
│   │   ├── CLAUDE.md                # 通用 AI 协作规则
│   │   ├── AGENTS.md                # 多工具统一入口
│   │   └── progress.md              # 进度追踪模板
│   ├── cpp/                          # C/C++ 专用模板
│   │   └── CLAUDE.md                # 含内存管理/SOLID/CCP 等 C++ 规则
│   └── python/                       # Python 专用模板（待开发）
│       └── CLAUDE.md                # 含类型注解/pytest/black 等 Python 规则
├── config/
│   └── cc-switch.deepseek.json      # cc-switch DeepSeek 供应商配置
├── scripts/
│   ├── init.sh                       # Linux/macOS 初始化脚本
│   └── init.bat                      # Windows 初始化脚本
├── docs/
│   ├── quickstart.md
│   ├── cost-optimization.md
│   ├── rules-guide.md
│   └── faq.md
└── examples/
    └── README.md                     # 使用本工作流的真实案例（匿名化）
```

---

## 三、技术环境（已确认）

| 项 | 状态 | 说明 |
|------|:--:|------|
| cc-switch 公开发布 | ✅ | 开源，npm 安装 `@aravhawk/cc-switch` |
| DeepSeek Anthropic 端点 | ✅ | cc-switch 管理连接，内置测速 |
| DeepSeek API Key 配置 | ✅ | 通过环境变量 `DEEPSEEK_API_KEY` |
| Claude Code 兼容版本 | ✅ | 当前验证版本需在 README 中注明 |
| Windows 兼容 | ⚠️ | 未实测（后续计划） |
| macOS 兼容 | ⚠️ | 未实测（后续计划） |
| Linux 兼容 | ✅ | 已长期使用验证 |

---

## 四、核心文件规格

### 4.1 README.md — 必须章节

| 章节 | 核心内容 |
|------|------|
| 一句话简介 | 开源 AI 编程助手工作流模板——规范化规则 + 极低成本推理 |
| 效果对比 | 匿名化真实数据：52 天 / 102 元 / 60%+ 进度 / 缓存命中时 1/178 成本 |
| 快速开始 | ① `git clone` ② `./scripts/init.sh cpp` ③ 配 API Key ④ `claude` |
| 目录结构 | 每个文件/目录一句话说明 |
| 配置说明 | cc-switch 安装 → 供应商配置 → 模型选择建议 |
| 模板选择指南 | 通用模板 vs C++ 模板 vs Python 模板——选哪个？ |
| 常见问题 | 预判 5-8 个问题 |
| 贡献指南 | PR 规范、问题报告 |

### 4.2 template/ 按语言分类

**设计决策**：不同语言有不同的"最佳实践"。通用模板包含适用于所有项目的协作规则（进度追踪、命名约定等），语言专属模板在此基础上追加语言特定的设计原则和编码规范。

#### 4.2.1 universal/CLAUDE.md — 通用规则（所有项目）

```markdown
# CLAUDE.md — AI 协作规则

## 项目概述
[项目名称] — [一句话描述]
技术栈：[语言/框架/版本]

## 构建命令
[构建 / 运行 / 测试 命令]

## 协作规则
- 会话开始前，必须读取 .claude/progress.md 了解当前进度
- 会话结束前或上下文不足时，将工作进度写入 .claude/progress.md
- 进度文件包含三部分：已完成 / 进行中 / 待做
- 工作过程的临时文件在功能完成后清理

## 命名规范
[项目特定命名规范]

## 注释格式
[项目特定注释规范]

## 关键文件索引
[核心文件路径 + 用途]
```

#### 4.2.2 cpp/CLAUDE.md — C/C++ 专用（继承通用 + 追加）

```markdown
# CLAUDE.md — AI 协作规则 (C/C++)

> 本文件在通用规则基础上追加 C/C++ 项目专用规范。

## 项目概述
[项目名称] — [一句话描述]
C++[版本], CMake [版本], [编译器]

## 构建命令
[构建 / 运行 / 测试 命令]

## 设计原则
- 遵循 SOLID 原则
- 共同闭包原则 (CCP)
- 共同复用原则 (CRP)
- 无环依赖原则 (ADP)
- 稳定依赖原则 (SDP)
- 稳定抽象原则 (SAP)

## 编程规范
- 尽可能避免裸指针，避免内存泄漏
- 写新代码时先查可复用功能，通过抽象旧方法实现新旧共用
- [项目特定内存管理策略]

## 协作规则
- 会话开始前，必须读取 .claude/progress.md
- 会话结束前或上下文不足时，将工作进度写入 .claude/progress.md
- 进度文件包含三部分：已完成 / 进行中 / 待做
- 工作过程的临时文件在功能完成后清理

## 命名规范
- 文件/类：大驼峰，前缀 [项目前缀]
- 类成员：[m_] 前缀，小驼峰
- 函数/局部变量：小驼峰
- 宏命令：全大写，下划线连接

## 注释格式
//功能说明（只写WHY，不写WHAT）
// example:
//具体调用示例

## 关键文件索引
[核心文件路径 + 用途]

## 跨平台注意事项（可选）
[ARM64 / x86_64 差异 / 编译器版本约束]
```

#### 4.2.3 python/CLAUDE.md — Python 专用（待开发）

**预留结构**：通用规则 + Python 专属（类型注解 / pytest / black-ruff / 依赖管理）

### 4.3 template/AGENTS.md

```markdown
# AGENTS.md — AI Agent 协作入口

> 本文件被 Claude Code、Cursor、Codex、Gemini CLI 等主流 AI 编程工具自动识别。
> 与 CLAUDE.md 保持单一事实来源。

请参考 [CLAUDE.md](./CLAUDE.md) 获取完整的项目规则、构建命令、设计原则和协作规范。

## 快速索引
- 项目规则 → [CLAUDE.md](./CLAUDE.md)
- 当前进度 → [progress.md](.claude/progress.md)
- 架构设计 → [plans/](./plans/)
```

> **决定**：AGENTS.md 采用手动维护（不用符号链接），原因：Windows 符号链接需管理员权限，且 git 跨平台行为不一致。AGENTS.md 内容极少，手动同步成本可忽略。

### 4.4 template/progress.md

```markdown
# 项目进度追踪

## ✅ 已完成
- [ ] 任务描述

## 🔄 进行中
- [ ] 任务描述

## 📋 待做
- [ ] 任务描述

## 🧠 架构决策日志（可选 — 大项目建议保留）
### YYYY-MM-DD
- 决策：
- 影响模块：
- 权衡：

## 🗑 已放弃方案（可选）
### YYYY-MM-DD
- 方案：
- 放弃原因：
```

> **决定**：架构决策日志 + 已放弃方案均标注"可选"，小项目可直接删除这两个章节。

### 4.5 config/cc-switch.deepseek.json

```json
{
  "provider": "deepseek",
  "env": {
    "ANTHROPIC_BASE_URL": "https://api.deepseek.com/anthropic",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "deepseek-v4-pro",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "deepseek-v4-flash",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "deepseek-v4-flash"
  }
}
```

> **决定**：v1 只提供 DeepSeek 配置。多供应商模板（OpenAI 兼容 / 国产模型）作为后续社区贡献方向。

### 4.6 scripts/init.sh — Linux/macOS

```bash
#!/bin/bash
# Sherlock Code — 初始化脚本
# 用法: ./init.sh [universal|cpp|python]

set -e

TEMPLATE="${1:-universal}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(pwd)"

case "$TEMPLATE" in
  universal|cpp) ;;
  python) echo "⚠️  Python 模板尚未完成，使用通用模板"; TEMPLATE="universal" ;;
  *) echo "用法: ./init.sh [universal|cpp|python]"; exit 1 ;;
esac

echo "Sherlock Code — 初始化 ($TEMPLATE 模板)"
echo "========================================"
echo ""

# 复制通用模板
TMPL="$SCRIPT_DIR/../template"
cp -n "$TMPL/universal/AGENTS.md"   "$PROJECT_DIR/AGENTS.md"         2>/dev/null || echo "⏭  AGENTS.md 已存在"
mkdir -p "$PROJECT_DIR/.claude" "$PROJECT_DIR/plans"
cp -n "$TMPL/universal/progress.md" "$PROJECT_DIR/.claude/progress.md" 2>/dev/null || echo "⏭  .claude/progress.md 已存在"
cp -n "$SCRIPT_DIR/../plans/README.md" "$PROJECT_DIR/plans/README.md"  2>/dev/null || echo "⏭  plans/README.md 已存在"

# 复制语言专属 CLAUDE.md
cp -n "$TMPL/$TEMPLATE/CLAUDE.md"  "$PROJECT_DIR/CLAUDE.md"   2>/dev/null || echo "⏭  CLAUDE.md 已存在"

echo ""
echo "✅ 模板已就绪。接下来："
echo "   1. 编辑 CLAUDE.md — 填入项目信息"
echo "   2. 安装 cc-switch: npm install -g @aravhawk/cc-switch"
echo "   3. 配置供应商: cc-switch --template config/cc-switch.deepseek.json"
echo "   4. 设置 Key: export DEEPSEEK_API_KEY=sk-xxx"
echo "   5. 开始: claude"
```

### 4.7 scripts/init.bat — Windows

```batch
@echo off
REM Sherlock Code — 初始化脚本 (Windows)
REM 用法: init.bat [universal|cpp|python]

set TEMPLATE=%1
if "%TEMPLATE%"=="" set TEMPLATE=universal

echo Sherlock Code — 初始化 (%TEMPLATE% 模板)
echo ========================================

set TMPL=%~dp0..\template
set PLANS=%~dp0..\plans

if not exist "AGENTS.md"            copy "%TMPL%\universal\AGENTS.md"   "AGENTS.md"           >nul || echo ⏭  AGENTS.md 已存在
if not exist ".claude"              mkdir .claude
if not exist ".claude\progress.md"  copy "%TMPL%\universal\progress.md" ".claude\progress.md"  >nul || echo ⏭  .claude\progress.md 已存在
if not exist "plans"                mkdir plans
if not exist "plans\README.md"      copy "%PLANS%\README.md"            "plans\README.md"     >nul || echo ⏭  plans\README.md 已存在
if not exist "CLAUDE.md"            copy "%TMPL%\%TEMPLATE%\CLAUDE.md"  "CLAUDE.md"           >nul || echo ⏭  CLAUDE.md 已存在

echo.
echo ✅ 模板已就绪。接下来：
echo    1. 编辑 CLAUDE.md — 填入项目信息
echo    2. 安装 cc-switch: npm install -g @aravhawk/cc-switch
echo    3. 配置供应商: cc-switch --template config/cc-switch.deepseek.json
echo    4. 设置 Key: set DEEPSEEK_API_KEY=sk-xxx
echo    5. 开始: claude
```

---

## 五、文档清单

| 文档 | 核心内容 | 状态 |
|------|------|:--:|
| `README.md` | 项目介绍 + 效果对比（匿名化数据） + 快速开始 + 模板选择指南 | 📝 |
| `docs/quickstart.md` | 分步详解：安装 cc-switch → 配 Key → init.sh → 第一个任务 | 📝 |
| `docs/cost-optimization.md` | 成本对比表（匿名化）/ 缓存机制 / 模型选择策略 / 实测数据 | 📝 v1.1 |
| `docs/rules-guide.md` | 通用 / C++ / Python 规则模块说明 / 各模块适用场景 / 自定义方法 | 📝 v1.1 |
| `docs/faq.md` | 常见问题 + 排查指南 | 📝 |
| `examples/README.md` | 使用本工作流的真实案例（匿名化链接） | 📝 |

---

## 六、待讨论 / 未决事项

### A. 平台兼容性（后续计划）

- [ ] **Windows 实测**：cc-switch + Claude Code 在 Windows 上的完整流程验证
- [ ] **macOS 实测**：同上
- [ ] **跨平台测试清单**：init.sh / init.bat / cc-switch 安装 / Claude Code 启动 / API 连通
- [ ] Claude Code 版本兼容矩阵（当前验证版本：[待填写]）

### B. Python 模板

- [ ] Python CLAUDE.md 的具体内容——哪些规则是 Python 项目必须的？（类型注解？pytest？black？mypy？）
- [ ] 是否需要 requirements.txt / pyproject.toml 模板？

### C. 长期维护

> **决定（v1）**：模板不提供自动更新机制。用户通过 Watch GitHub Releases 获取更新通知，手动对照 CHANGELOG 迁移。v2 考虑提供 diff 合并升级脚本。

- [x] 模板更新策略：v1 手动对照 CHANGELOG 更新，v2 考虑升级脚本（已决议）
- [ ] cc-switch / DeepSeek API 变更时的更新策略
- [ ] 社区贡献的接受标准（PR 规范 / 模板贡献指南）
- [ ] 版本号策略：模板自身的语义化版本？

### D. 效果数据的匿名化标准

- [ ] "52 天 / 102 元 / 60%+ 进度"——是否需要更模糊？（如 "50+ 天 / 约 100 元"）
- [ ] 成本对比表中的具体数字是否需要四舍五入？

---

## 七、实施步骤

| 优先级 | 任务 | 预估 |
|:--:|------|:--:|
| 1 | 创建 GitHub 仓库 `wjhwhs888/sherlock-code` | 5min |
| 2 | 编写 `template/universal/CLAUDE.md` | 15min |
| 3 | 编写 `template/cpp/CLAUDE.md` | 30min |
| 4 | 编写 `template/AGENTS.md` | 5min |
| 5 | 编写 `template/progress.md` | 10min |
| 6 | 编写 `scripts/init.sh` + `init.bat` | 20min |
| 7 | 编写 `config/cc-switch.deepseek.json` | 5min |
| 8 | 编写 `README.md` | 1h |
| 9 | 编写 `docs/quickstart.md` + `docs/faq.md` | 1h |
| 10 | 编写 `docs/cost-optimization.md` + `docs/rules-guide.md` | v1.1 |
| 11 | 首次 commit + push | 5min |
| 12 | 模板验证（smoke test：init 脚本 + 文件完整性检查） | 15min |
| 13 | Windows 兼容性实测 | 后续 |
| 14 | macOS 兼容性实测 | 后续 |
| 15 | 编写 `template/python/CLAUDE.md` | 后续 |

---

> **备注**：本文件是 Sherlock Code 项目的规划文档。项目独立后，将脱离当前仓库管理，作为 Sherlock Code 仓库 `plans/` 目录的起点文件。
