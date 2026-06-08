@echo off
chcp 65001 > nul
setlocal enabledelayedexpansion

set "SKILL_NAME=bazi-ziwei-mingli-cn"
set "SCRIPT_DIR=%~dp0"
set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"
set "COUNT=0"

if exist "%USERPROFILE%\.claude" (
  set /a COUNT+=1
  set "TARGET_!COUNT!=%USERPROFILE%\.claude\skills"
  set "LABEL_!COUNT!=Claude Code"
)

if exist "%USERPROFILE%\.agents" (
  set /a COUNT+=1
  set "TARGET_!COUNT!=%USERPROFILE%\.agents\skills"
  set "LABEL_!COUNT!=Codex / OpenAI Agents"
)

if exist "%USERPROFILE%\.config\opencode" (
  set /a COUNT+=1
  set "TARGET_!COUNT!=%USERPROFILE%\.config\opencode\skills"
  set "LABEL_!COUNT!=opencode"
)

if exist "%USERPROFILE%\.hermes" (
  set /a COUNT+=1
  set "TARGET_!COUNT!=%USERPROFILE%\.hermes\skills\08-external-skills"
  set "LABEL_!COUNT!=Hermes"
)

if exist "%USERPROFILE%\.openclaw" (
  set /a COUNT+=1
  set "TARGET_!COUNT!=%USERPROFILE%\.openclaw\skills"
  set "LABEL_!COUNT!=OpenClaw"
)

if "%COUNT%"=="0" (
  set "COUNT=1"
  set "TARGET_1=%USERPROFILE%\.claude\skills"
  set "LABEL_1=Claude Code default"
)

echo 中文八字命理 Skill 安装器
echo.
echo 将安装到：
for /L %%i in (1,1,!COUNT!) do (
  echo   - !LABEL_%%i!: !TARGET_%%i!\%SKILL_NAME%
)
echo.

for /L %%i in (1,1,!COUNT!) do (
  set "TARGET_DIR=!TARGET_%%i!"
  set "TARGET_PATH=!TARGET_DIR!\%SKILL_NAME%"

  if not exist "!TARGET_DIR!" mkdir "!TARGET_DIR!"

  if exist "!TARGET_PATH!" (
    set "BACKUP_PATH=!TARGET_PATH!.bak"
    if exist "!BACKUP_PATH!" rmdir /s /q "!BACKUP_PATH!"
    move /y "!TARGET_PATH!" "!BACKUP_PATH!" > nul
    echo 已备份：!BACKUP_PATH!
  )

  mkdir "!TARGET_PATH!"
  xcopy "%SCRIPT_DIR%" "!TARGET_PATH!\" /E /I /Q /Y /EXCLUDE:%SCRIPT_DIR%\.gitignore > nul

  if not exist "!TARGET_PATH!\SKILL.md" (
    echo 安装失败：!TARGET_PATH!\SKILL.md 不存在
    exit /b 1
  )

  echo 已安装：!TARGET_PATH!
)

echo.
echo 完成。请重启对应 Agent，然后输入：
echo   /bazi-ziwei-mingli-cn 帮我排八字：公历 1990 年 5 月 15 日上午 10 点，男，北京。
echo   或：$bazi-ziwei-mingli-cn 帮我排八字：公历 1990 年 5 月 15 日上午 10 点，男，北京。
echo.
pause
