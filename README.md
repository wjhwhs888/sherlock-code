# Sherlock Code

> 开源 AI 编程助手工作流模板——规范化规则 + 极低成本推理

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Sherlock Code 是一套基于 **Claude Code + cc-switch + DeepSeek** 的 AI 协作工作流模板。它将经过真实项目长期验证的规则体系、成本优化策略和工程实践，封装为可一键初始化的模板，帮助开发者规范化 AI 协作流程，同时将推理成本降至 Claude 官方 API 的 **1/178**（缓存命中时）。

---

## 效果对比

以下数据来自一个 C++ 项目的真实使用记录（已匿名化）：

| 指标 | Claude 官方 API | Sherlock Code (DeepSeek) |
|------|:--:|:--:|
| 使用时长 | — | 50+ 天 |
| 总花费（估算） | ~18,000 元 | **~100 元** |
| 功能完成进度 | — | 60%+ |
| 缓存命中单次成本 | ~$0.16 | **~$0.0009** |
| 成本比（缓存命中） | 178× | **1×** |

> 注：费用仅含 API 调用成本，不含 Claude Code 订阅费。实际花费因使用频率和任务复杂度而异。

---

## 快速开始

```bash
# 1. 克隆模板仓库
git clone https://github.com/wjhwhs888/sherlock-code.git
cd sherlock-code

# 2. 初始化你的项目（选择模板类型）
./scripts/init.sh cpp          # C/C++ 项目
# ./scripts/init.sh universal  # 通用项目（默认）

# 3. 安装 cc-switch
npm install -g @aravhawk/cc-switch

# 4. 配置 DeepSeek 供应商
cc-switch --template config/cc-switch.deepseek.json

# 5. 设置 API Key
export DEEPSEEK_API_KEY=sk-xxxxxxxxxxxxxxxx

# 6. 开始使用
claude
```

> **Windows 用户**：将 `./scripts/init.sh` 替换为 `scripts\init.bat`，API Key 使用 `set DEEPSEEK_API_KEY=sk-xxx`。

---

## 目录结构

```
sherlock-code/
├── README.md                           # 项目介绍
├── LICENSE                             # MIT 协议
├── plans/                              # 项目规划文档
│   └── README.md
├── template/                           # 核心模板（按语言分类）
│   ├── universal/                      # 通用模板（任何语言）
│   │   ├── CLAUDE.md                  # 通用 AI 协作规则
│   │   ├── AGENTS.md                  # 多工具统一入口
│   │   └── progress.md                # 进度追踪模板
│   ├── cpp/                            # C/C++ 专用模板
│   │   └── CLAUDE.md                  # 含内存管理/SOLID/CCP 等 C++ 规则
│   └── python/                         # Python 专用模板（待开发）
│       └── CLAUDE.md                  # 含类型注解/pytest/black 等 Python 规则
├── config/
│   └── cc-switch.deepseek.json        # cc-switch DeepSeek 供应商配置
├── scripts/
│   ├── init.sh                         # Linux/macOS 初始化脚本
│   └── init.bat                        # Windows 初始化脚本
├── docs/
│   ├── quickstart.md                   # 快速开始详解
│   └── faq.md                          # 常见问题
└── examples/
    └── README.md                       # 使用案例（匿名化）
```

---

## 配置说明

### cc-switch 是什么？

[cc-switch](https://www.npmjs.com/package/@aravhawk/cc-switch) 是一个开源工具，允许 Claude Code 使用任意 Anthropic 兼容的 API 端点。它通过设置环境变量来透明地替换 API Base URL 和模型映射。

### 安装与配置

```bash
# 安装
npm install -g @aravhawk/cc-switch

# 使用本项目提供的 DeepSeek 模板
cc-switch --template config/cc-switch.deepseek.json

# 验证配置
cc-switch status
```

### 模型选择建议

| 场景 | 推荐模型 | 说明 |
|------|------|------|
| 复杂推理 / 架构设计 | `deepseek-v4-pro` | 最强推理能力 |
| 日常编码 / 快速迭代 | `deepseek-v4-flash` | 速度快，成本低 |
| 简单问答 | `deepseek-v4-flash` | 足够应对 |

> 实际模型映射关系见 `config/cc-switch.deepseek.json`。DeepSeek 模型更新频繁，建议定期查看官方文档。

---

## 模板选择指南

| 模板 | 适用场景 | 包含内容 |
|------|------|------|
| **universal** | 任何编程语言的项目 | 通用协作规则 + 进度追踪 + Agent 入口 |
| **cpp** | C/C++ 项目 | 通用规则 + SOLID/CCP/CRP/ADP/SDP/SAP 设计原则 + 内存管理规范 + 智能指针最佳实践 |
| **python**（待开发） | Python 项目 | 通用规则 + 类型注解/mypy/pytest/black/ruff 规范 |

**如果你不确定选哪个**：先用 `universal`，后续可以手动合并语言专属规则。

---

## 常见问题

### Q: 为什么选择 DeepSeek？
DeepSeek 提供 Anthropic API 兼容端点，成本远低于 Claude 官方 API。缓存命中时单次调用成本约为 Claude 的 1/178。

### Q: 是否支持其他 API 供应商？
v1 只提供 DeepSeek 配置。cc-switch 支持任意 Anthropic 兼容端点，你可以自行编写供应商配置。多供应商模板是后续社区贡献方向。

### Q: 初始化后如何自定义规则？
直接编辑项目根目录的 `CLAUDE.md`。模板只是起点，你应该根据项目实际情况调整规则。

### Q: 模板更新后如何同步？
v1 不提供自动更新。Watch GitHub Releases 获取更新通知，手动对照 CHANGELOG 迁移。

### Q: Windows 兼容性如何？
已提供 `init.bat` 脚本，但完整流程尚未在 Windows 上实测。欢迎反馈。

### Q: 支持哪些 AI 编程工具？
CLAUDE.md 被 Claude Code 原生识别，AGENTS.md 被 Cursor、Codex、Gemini CLI 等工具识别。所有规则文件均为纯 Markdown，兼容任何支持 Markdown 的工具。

---

## 贡献指南

欢迎贡献！请遵循以下规范：

- **Bug 报告**：提交 Issue，描述问题 + 复现步骤 + 环境信息
- **功能建议**：提交 Issue，说明使用场景和预期行为
- **PR 提交**：
  - 遵循现有代码风格
  - 新功能需附带文档更新
  - 模板变更需在 CHANGELOG 中记录

---

## 协议

MIT © Sherlock Code
