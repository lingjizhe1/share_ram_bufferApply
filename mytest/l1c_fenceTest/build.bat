@echo off
REM L1C Fence 测试 Demo Windows 构建脚本

echo ==========================================
echo HPM L1C Fence 测试 Demo 构建脚本
echo ==========================================

REM 设置构建目录
set BUILD_DIR=build
set BOARD_NAME=hpm6750evk2

REM 创建构建目录
if not exist "%BUILD_DIR%" (
    mkdir "%BUILD_DIR%"
    echo 创建构建目录: %BUILD_DIR%
)

REM 进入构建目录
cd "%BUILD_DIR%"

REM 配置CMake
echo 配置CMake...
cmake -DBOARD=%BOARD_NAME% -DCMAKE_BUILD_TYPE=Debug ..

REM 编译
echo 开始编译...
cmake --build . --config Debug

REM 检查编译结果
if %ERRORLEVEL% EQU 0 (
    echo ==========================================
    echo 编译成功！
    echo 可执行文件位置: %BUILD_DIR%\l1c_fence_demo.elf
    echo ==========================================
) else (
    echo ==========================================
    echo 编译失败！
    echo ==========================================
    exit /b 1
)

echo 构建完成！
pause 