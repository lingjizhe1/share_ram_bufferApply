#!/bin/bash

# L1C Fence 测试 Demo 构建脚本

echo "=========================================="
echo "HPM L1C Fence 测试 Demo 构建脚本"
echo "=========================================="

# 设置构建目录
BUILD_DIR="build"
BOARD_NAME="hpm6750evk2"

# 创建构建目录
if [ ! -d "$BUILD_DIR" ]; then
    mkdir -p $BUILD_DIR
    echo "创建构建目录: $BUILD_DIR"
fi

# 进入构建目录
cd $BUILD_DIR

# 配置CMake
echo "配置CMake..."
cmake -DBOARD=$BOARD_NAME -DCMAKE_BUILD_TYPE=Debug ..

# 编译
echo "开始编译..."
make -j$(nproc)

# 检查编译结果
if [ $? -eq 0 ]; then
    echo "=========================================="
    echo "编译成功！"
    echo "可执行文件位置: $BUILD_DIR/l1c_fence_demo.elf"
    echo "=========================================="
else
    echo "=========================================="
    echo "编译失败！"
    echo "=========================================="
    exit 1
fi

echo "构建完成！" 