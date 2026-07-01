# 快速开始

本指南带你从零开始，完成 Sherlock Code 工作流的初始化与第一次使用。

---

## 前置条件

| 工具 | 版本要求 | 检查命令 |
|------|------|------|
| Node.js | ≥ 18 | `node --version` |
| npm | ≥ 9 | `npm --version` |
| Git | ≥ 2.30 | `git --version` |
| Claude Code | 最新版 | `claude --version` |
| DeepSeek API Key | — | [DeepSeek 控制台](https://platform.deepseek.com) |

> **注意**：Claude Code 需要付费订阅。Sherlock Code 只降低 API 推理成本，不包含 Claude Code 订阅费。

---

## 步骤一：克隆模板仓库

```bash
git clone https://github.com/wjhwhs888/sherlock-code.git
cd sherlock-code
```

---

## 步骤二：初始化你的项目

在**你的项目根目录**（不是 sherlock-code 目录内）执行初始化脚本：

```bash
# Linux / macOS
/path/to/sherlock-code/scripts/init.sh cpp

# Windows
path\to\sherlock-code\scripts\init.bat cpp
```

模板类型选项：
- `universal` — 通用模板（默认，适用于任何语言）
- `cpp` — C/C++ 专用模板
- `python` — 尚未完成，暂不可用

**初始化做了什么？**

| 文件 | 位置 | 说明 |
|------|------|------|
| `CLAUDE.md` | 项目根目录 | AI 协作规则（按你选择的语言） |
| `AGENTS.md` | 项目根目录 | 多工具统一入口 |
| `.claude/progress.md` | `.claude/` | 进度追踪文件 |
| `plans/README.md` | `plans/` | 规划目录说明 |

初始化**不会覆盖**已有文件。如果需要重新生成，请先删除对应文件。

---

## 步骤三：安装 cc-switch

```bash
npm install -g @aravhawk/cc-switch
```

验证安装：

```bash
cc-switch --version
```

---

## 步骤四：配置 DeepSeek 供应商

```bash
# 使用 Sherlock Code 提供的配置模板
cc-switch --template /path/to/sherlock-code/config/cc-switch.deepseek.json
```

配置内容：将 Claude Code 的 API 请求路由到 DeepSeek 的 Anthropic 兼容端点，并设置模型映射。

确认配置生效：

```bash
cc-switch status
```

---

## 步骤五：设置 API Key

```bash
# Linux / macOS
export DEEPSEEK_API_KEY=sk-xxxxxxxxxxxxxxxx

# Windows (cmd)
set DEEPSEEK_API_KEY=sk-xxxxxxxxxxxxxxxx

# Windows (PowerShell)
$env:DEEPSEEK_API_KEY="sk-xxxxxxxxxxxxxxxx"
```

> 建议将环境变量写入 shell 配置文件（`.bashrc` / `.zshrc`），避免每次手动设置。

---

## 步骤六：编辑项目规则

打开 `CLAUDE.md`，将占位符替换为你的项目实际信息：
- `[项目名称]` → 你的项目名
- `[项目前缀]` → 你的代码命名前缀
- `[构建命令]` → 你的实际构建命令
- `[核心文件路径]` → 你的项目核心文件索引

---

## 步骤七：开始使用

```bash
# 在你的项目目录下
claude
```

Claude Code 启动后会自动读取 `CLAUDE.md`，按照你定义的规则协作。

---

## 验证一切正常

1. 启动 Claude Code
2. 输入一个简单任务（如"帮我创建一个 Hello World"）
3. 观察响应速度和质量
4. 检查 API 调用是否经过了 DeepSeek（cc-switch 日志中可查看）

---

## 常见问题

**Q: 启动 claude 后报 API 连接错误？**
→ 检查 `DEEPSEEK_API_KEY` 是否已设置，`cc-switch status` 是否显示配置正确。

**Q: cc-switch 找不到命令？**
→ 确认 npm 全局安装路径在 PATH 中。运行 `npm list -g @aravhawk/cc-switch` 查看安装状态。

**Q: 如何切换回 Claude 官方 API？**
→ `cc-switch --off` 关闭供应商路由。
