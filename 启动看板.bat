@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=%Q_DAYBOARD_PORT%
if "%PORT%"=="" set PORT=8790

where python >nul 2>nul
if %errorlevel%==0 (
  set PY_CMD=python
) else (
  where py >nul 2>nul
  if %errorlevel%==0 (
    set PY_CMD=py -3
  ) else (
    echo [错误] 未检测到 Python 3，请先安装 Python 3 并加入 PATH。
    pause
    exit /b 1
  )
)

echo 正在启动 Q 一日作战板 (http://127.0.0.1:%PORT%/) ...
start "" http://127.0.0.1:%PORT%/
%PY_CMD% server.py
