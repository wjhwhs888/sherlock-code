# 常见问题

## 成本相关

### Q: 使用 DeepSeek 真的能省这么多吗？
缓存命中时确实能达到 Claude 官方 API 成本的 1/178。缓存未命中时差距缩小，但整体成本仍大幅低于 Claude 官方 API。实际节省取决于你的使用模式（重复上下文的频率越高，省得越多）。

### Q: DeepSeek 的模型质量比 Claude 差吗？
对于日常编程任务（代码生成、重构、调试），DeepSeek 模型表现优秀。对于需要极高推理深度的复杂架构设计，建议使用 DeepSeek V4 Pro 或按需切回 Claude 官方 API。

### Q: 如何知道当前调用走了哪个 API？
运行 `cc-switch status` 查看当前路由状态。cc-switch 也提供请求日志功能。

### Q: DeepSeek API 欠费或不可用时怎么办？
运行 `cc-switch --off` 即可切回 Claude 官方 API，不影响正常使用。

---

## 配置相关

### Q: 是否必须使用 cc-switch？
不是。cc-switch 只是简化了环境变量管理。你也可以手动设置以下环境变量：

```bash
export ANTHROPIC_BASE_URL="https://api.deepseek.com/anthropic"
export ANTHROPIC_DEFAULT_OPUS_MODEL="deepseek-v4-pro"
export ANTHROPIC_DEFAULT_SONNET_MODEL="deepseek-v4-flash"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="deepseek-v4-flash"
```

### Q: 如何验证配置是否正确？
```bash
# 检查环境变量
env | grep ANTHROPIC

# 使用 cc-switch 诊断
cc-switch status
```

### Q: 可以同时配置多个供应商吗？
cc-switch 支持多供应商配置，但同一时间只能激活一个。你可以通过 `cc-switch profiles` 管理多个配置，按需切换。

---

## 模板相关

### Q: 初始化后 CLAUDE.md 有很多 [占位符] 怎么办？
这是正常的。模板提供的是框架，你需要根据实际项目填入信息。至少需要修改：项目名称、构建命令、命名前缀、关键文件索引。

### Q: 我能混合使用不同语言模板的规则吗？
完全可以。模板文件是纯 Markdown，你可以手动复制其他语言模板中的规则片段到你的 CLAUDE.md 中。

### Q: 模板更新后，我已初始化的项目如何同步？
v1 不提供自动更新。建议 Watch GitHub Releases，收到更新通知后手动对照 CHANGELOG 迁移变更部分。

### Q: 初始化会覆盖我已有的文件吗？
不会。init 脚本使用 `cp -n`（不覆盖）和 `if not exist`（Windows），已有文件会被跳过并提示 `⏭`。

---

## 兼容性相关

### Q: 支持哪些操作系统？
- Linux：已长期使用验证 ✅
- macOS：未实测，理论上兼容 ⚠️
- Windows：提供 init.bat，完整流程未实测 ⚠️

### Q: 支持哪些 AI 编程工具？
- Claude Code：原生识别 `CLAUDE.md` ✅
- Cursor、Codex、Gemini CLI：通过 `AGENTS.md` 识别 ✅
- 其他工具：规则文件为纯 Markdown，任何工具都可读取

### Q: cc-switch 与 Claude Code 版本兼容性？
cc-switch 通过环境变量工作，不修改 Claude Code 本身。兼容性取决于 Anthropic API 格式，而非 Claude Code 版本。

---

## 使用相关

### Q: 进度文件放哪里，怎么用？
进度文件位于 `.claude/progress.md`。每次 AI 会话开始时自动读取，结束前自动更新。你也可以手动编辑。

### Q: 我能跳过某些规则吗？
可以。CLAUDE.md 是指导性规则，不是强制约束。你可以删除不适用的章节或调整严格程度。

### Q: Python 模板什么时候发布？
暂无确定日期。可以在 GitHub Issues 中关注 Python 模板的开发进度，或提交你的需求建议加速开发。

---

## 故障排查

### 症状：`claude` 命令无法启动
1. 检查 Claude Code 是否正确安装
2. 检查订阅是否有效
3. 查看 `~/.claude/logs/` 下的日志文件

### 症状：API 调用返回 401/403 错误
1. `DEEPSEEK_API_KEY` 是否正确设置且未过期
2. 登录 [DeepSeek 控制台](https://platform.deepseek.com) 检查 API Key 状态
3. 确认账户余额充足

### 症状：响应质量明显下降
1. 检查当前使用的模型：`cc-switch status`
2. 复杂任务建议使用 `deepseek-v4-pro` 而非 flash 版本
3. 切换回 Claude 官方 API 对比测试

### 症状：init 脚本报错
```bash
# Linux/macOS — 确保脚本有执行权限
chmod +x scripts/init.sh

# Windows — 确保在 cmd 中运行，不要双击
```
