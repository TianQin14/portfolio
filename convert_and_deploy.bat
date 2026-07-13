@echo off
chcp 65001 >nul
cd /d "C:\Users\22204\Documents\Codex\2026-07-11\n-s\outputs"

echo ========================================
echo   步骤1: 转码视频为浏览器兼容格式
echo ========================================
echo.

set INPUT="C:\Users\22204\Desktop\共工补山.mp4"
set OUTPUT="portfolio\video\共工补山.mp4"

echo 正在转码，请稍候...
ffmpeg -i %INPUT% -vcodec libx264 -crf 23 -preset medium -acodec aac -b:a 128k -movflags +faststart %OUTPUT%

if %errorlevel% equ 0 (
    echo.
    echo ✅ 转码成功！
    echo.
    echo ========================================
    echo   步骤2: 推送到 GitHub
    echo ========================================
    echo.
    git add -A
    git commit -m "update: web-compatible video"
    git push origin main
    
    if %errorlevel% equ 0 (
        echo ✅ 推送成功！
        echo 等2分钟刷新: https://TianQin14.github.io/portfolio
    ) else (
        echo 推送报错，截图发给 Codex
    )
) else (
    echo ❌ 转码失败！
    echo 请先安装 ffmpeg:
    echo 下载: https://ffmpeg.org/download.html
    echo 或使用在线转换: https://convertio.co/zh/video-converter/
    echo 选 H.264 MP4 格式输出
    echo.
    echo 或者用剪映导出时选 H.264 编码即可
)

pause
