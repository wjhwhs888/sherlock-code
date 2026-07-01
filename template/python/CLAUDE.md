# CLAUDE.md — AI 协作规则 (Python)

> 🚧 **待开发** — 本模板尚未完成。欢迎贡献！

> 计划内容：通用规则 + Python 专属规范（类型注解 / mypy / pytest / black / ruff / 依赖管理）。
> 如果你有需求或建议，请在 GitHub Issues 中提交。

---

## 项目概述
[项目名称] — [一句话描述]
Python [版本]，[框架]

## 构建命令
```bash
# 安装依赖
pip install -r requirements.txt

# 运行
python main.py

# 测试
pytest

# 类型检查
mypy src/

# 代码格式化
black src/
ruff check src/
```

## 协作规则
- 会话开始前，必须读取 `.claude/progress.md` 了解当前进度
- 会话结束前或上下文不足时，将工作进度写入 `.claude/progress.md`
- 进度文件包含三部分：**已完成** / **进行中** / **待做**

## 命名规范
- 文件/模块：小写 + 下划线（`snake_case.py`）
- 类名：大驼峰（`PascalCase`）
- 函数/变量：小写 + 下划线（`snake_case`）
- 常量：全大写 + 下划线（`UPPER_CASE`）
- 私有成员：单下划线前缀（`_private_method`）

## 编程规范（待完善）
- 所有公开函数必须有类型注解
- 使用 `pytest` 编写测试
- 使用 `black` 和 `ruff` 进行代码格式化
- [更多规范待社区贡献]

## 关键文件索引
| 文件 | 用途 |
|------|------|
| [核心文件路径] | [用途说明] |
