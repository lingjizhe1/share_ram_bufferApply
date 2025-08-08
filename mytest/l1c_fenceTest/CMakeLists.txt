# L1C Fence 测试 Demo CMakeLists.txt

# 设置项目名称
project(l1c_fence_demo)

# 包含HPM SDK的CMake配置
include(${CMAKE_CURRENT_SOURCE_DIR}/../../../cmake/application.cmake)

# 设置应用程序名称
set(APP_NAME l1c_fence_demo)

# 设置源文件
set(SOURCES
    src/l1c_fence_demo.c
)

# 创建应用程序
hpm_create_app(${APP_NAME} ${SOURCES})

# 链接必要的库
target_link_libraries(${APP_NAME} 
    hpm_sdk
    hpm_common
    hpm_l1c_drv
)

# 包含头文件目录
target_include_directories(${APP_NAME} PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}/src
    ${CMAKE_CURRENT_SOURCE_DIR}/../../../drivers/inc
    ${CMAKE_CURRENT_SOURCE_DIR}/../../../arch/riscv/l1c
) 