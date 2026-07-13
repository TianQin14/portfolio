@echo off
chcp 65001 >nul
cd /d "C:\Users\22204\Documents\Codex\2026-07-11\n-s\outputs"

echo ========================================
echo   正在推送到 GitHub ...
echo ========================================
echo.

git push origin main

echo.
if %errorlevel% equ 0 (
    echo ========================================
    echo   推送成功!
    echo.
    echo   等 2-3 分钟后打开：
    echo   https://TianQin14.github.io/portfolio
    echo ========================================
) else (
    echo 推送失败，请截图发给 Codex
)
pause
