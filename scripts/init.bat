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
