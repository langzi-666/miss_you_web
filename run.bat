@echo off
echo ========================================
echo 正在启动应用...
echo ========================================
echo.

if not exist "target\demo-1.0.0.jar" (
    echo 错误：找不到 JAR 文件！
    echo 请先运行 package.bat 打包项目
    echo.
    pause
    exit /b 1
)

echo 应用将在 http://localhost:8080 启动
echo 便签页面：http://localhost:8080/sticky-notes
echo.
echo 按 Ctrl+C 停止应用
echo.

java -jar target\demo-1.0.0.jar

pause

