/*
 * Copyright (c) 2024 HPMicro
 *
 * SPDX-License-Identifier: BSD-3-Clause
 *
 */

#include <stdio.h>
#include "board.h"
#include "hpm_l1c_drv.h"
#include "hpm_common.h"
#include "l1c_fence_demo.h"

/* 测试用的共享内存区域 */
#define TEST_BUFFER_SIZE 1024
#define TEST_BUFFER_COUNT 4

/* 定义测试缓冲区，确保按缓存行对齐 */
ATTR_PLACE_AT_NONCACHEABLE static uint8_t test_buffers[TEST_BUFFER_COUNT][TEST_BUFFER_SIZE] __attribute__((aligned(HPM_L1C_CACHELINE_SIZE)));

/* 测试标志位 */
static volatile uint32_t test_flags[TEST_BUFFER_COUNT] __attribute__((aligned(HPM_L1C_CACHELINE_SIZE)));

/**
 * @brief 打印缓存配置信息
 */
static void print_cache_info(void)
{
    uint32_t ic_cfg = l1c_ic_get_config();
    uint32_t dc_cfg = l1c_dc_get_config();
    uint32_t ctl = l1c_get_control();
    
    printf("=== L1C 配置信息 ===\n");
    printf("I-Cache 配置: 0x%08X\n", ic_cfg);
    printf("D-Cache 配置: 0x%08X\n", dc_cfg);
    printf("缓存控制寄存器: 0x%08X\n", ctl);
    printf("I-Cache 状态: %s\n", l1c_ic_is_enabled() ? "启用" : "禁用");
    printf("D-Cache 状态: %s\n", l1c_dc_is_enabled() ? "启用" : "禁用");
    printf("缓存行大小: %d 字节\n", HPM_L1C_CACHELINE_SIZE);
    printf("==================\n\n");
}

/**
 * @brief 测试缓存行对齐的地址计算
 */
static void test_cacheline_alignment(void)
{
    printf("=== 缓存行对齐测试 ===\n");
    
    uint32_t test_addr = 0x12345678;
    uint32_t aligned_down = HPM_L1C_CACHELINE_ALIGN_DOWN(test_addr);
    uint32_t aligned_up = HPM_L1C_CACHELINE_ALIGN_UP(test_addr);
    
    printf("测试地址: 0x%08X\n", test_addr);
    printf("向下对齐: 0x%08X\n", aligned_down);
    printf("向上对齐: 0x%08X\n", aligned_up);
    printf("缓存行大小: %d 字节\n", HPM_L1C_CACHELINE_SIZE);
    printf("====================\n\n");
}

/**
 * @brief 测试数据缓存操作
 */
static void test_dcache_operations(void)
{
    printf("=== D-Cache 操作测试 ===\n");
    
    uint32_t buffer_addr = (uint32_t)test_buffers[0];
    uint32_t aligned_start = HPM_L1C_CACHELINE_ALIGN_DOWN(buffer_addr);
    uint32_t aligned_size = HPM_L1C_CACHELINE_SIZE;
    
    printf("测试缓冲区地址: 0x%08X\n", buffer_addr);
    printf("对齐后地址: 0x%08X\n", aligned_start);
    printf("操作大小: %d 字节\n", aligned_size);
    
    /* 初始化测试数据 */
    for (int i = 0; i < TEST_BUFFER_SIZE; i++) {
        test_buffers[0][i] = (uint8_t)(i & 0xFF);
    }
    printf("已初始化测试数据\n");
    
    /* 测试数据缓存失效 */
    printf("执行 D-Cache 失效操作...\n");
    l1c_dc_invalidate(aligned_start, aligned_size);
    printf("D-Cache 失效完成\n");
    
    /* 测试数据缓存写回 */
    printf("执行 D-Cache 写回操作...\n");
    l1c_dc_writeback(aligned_start, aligned_size);
    printf("D-Cache 写回完成\n");
    
    /* 测试数据缓存刷新（写回并失效） */
    printf("执行 D-Cache 刷新操作...\n");
    l1c_dc_flush(aligned_start, aligned_size);
    printf("D-Cache 刷新完成\n");
    
    printf("========================\n\n");
}

/**
 * @brief 测试指令缓存操作
 */
static void test_icache_operations(void)
{
    printf("=== I-Cache 操作测试 ===\n");
    
    uint32_t buffer_addr = (uint32_t)test_buffers[1];
    uint32_t aligned_start = HPM_L1C_CACHELINE_ALIGN_DOWN(buffer_addr);
    uint32_t aligned_size = HPM_L1C_CACHELINE_SIZE;
    
    printf("测试缓冲区地址: 0x%08X\n", buffer_addr);
    printf("对齐后地址: 0x%08X\n", aligned_start);
    printf("操作大小: %d 字节\n", aligned_size);
    
    /* 测试指令缓存失效 */
    printf("执行 I-Cache 失效操作...\n");
    l1c_ic_invalidate(aligned_start, aligned_size);
    printf("I-Cache 失效完成\n");
    
    printf("========================\n\n");
}

/**
 * @brief 测试内存屏障指令
 */
static void test_memory_barriers(void)
{
    printf("=== 内存屏障测试 ===\n");
    
    /* 测试 fence.i 指令（指令屏障） */
    printf("执行 fence.i 指令...\n");
    l1c_fence_i();
    printf("fence.i 执行完成\n");
    
    /* 测试 fence rw, rw 指令（读写屏障） */
    printf("执行 fence rw, rw 指令...\n");
    __asm volatile("fence rw, rw");
    printf("fence rw, rw 执行完成\n");
    
    /* 测试 fence.i 指令（完整版本） */
    printf("执行 fence.i 指令（完整版本）...\n");
    __asm volatile("fence.i");
    printf("fence.i（完整版本）执行完成\n");
    
    printf("==================\n\n");
}

/**
 * @brief 测试全局缓存操作
 */
static void test_global_cache_operations(void)
{
    printf("=== 全局缓存操作测试 ===\n");
    
    /* 测试全局数据缓存失效 */
    printf("执行全局 D-Cache 失效...\n");
    l1c_dc_invalidate_all();
    printf("全局 D-Cache 失效完成\n");
    
    /* 测试全局数据缓存写回 */
    printf("执行全局 D-Cache 写回...\n");
    l1c_dc_writeback_all();
    printf("全局 D-Cache 写回完成\n");
    
    /* 测试全局数据缓存刷新 */
    printf("执行全局 D-Cache 刷新...\n");
    l1c_dc_flush_all();
    printf("全局 D-Cache 刷新完成\n");
    
    printf("==========================\n\n");
}

/**
 * @brief 测试缓存锁定功能
 */
static void test_cache_locking(void)
{
    printf("=== 缓存锁定测试 ===\n");
    
    uint32_t buffer_addr = (uint32_t)test_buffers[2];
    uint32_t aligned_start = HPM_L1C_CACHELINE_ALIGN_DOWN(buffer_addr);
    uint32_t aligned_size = HPM_L1C_CACHELINE_SIZE;
    
    printf("测试缓冲区地址: 0x%08X\n", buffer_addr);
    printf("对齐后地址: 0x%08X\n", aligned_start);
    printf("操作大小: %d 字节\n", aligned_size);
    
    /* 测试数据缓存填充并锁定 */
    printf("执行 D-Cache 填充并锁定...\n");
    l1c_dc_fill_lock(aligned_start, aligned_size);
    printf("D-Cache 填充并锁定完成\n");
    
    /* 测试数据缓存解锁 */
    printf("执行 D-Cache 解锁...\n");
    l1c_dc_unlock(aligned_start, aligned_size);
    printf("D-Cache 解锁完成\n");
    
    /* 测试指令缓存填充并锁定 */
    printf("执行 I-Cache 填充并锁定...\n");
    l1c_ic_fill_lock(aligned_start, aligned_size);
    printf("I-Cache 填充并锁定完成\n");
    
    /* 测试指令缓存解锁 */
    printf("执行 I-Cache 解锁...\n");
    l1c_ic_unlock(aligned_start, aligned_size);
    printf("I-Cache 解锁完成\n");
    
    printf("====================\n\n");
}

/**
 * @brief 测试缓存写回模式
 */
static void test_writearound_mode(void)
{
    printf("=== 写回模式测试 ===\n");
    
    /* 启用写回模式 */
    printf("启用 D-Cache 写回模式...\n");
    l1c_dc_enable_writearound();
    printf("D-Cache 写回模式已启用\n");
    
    /* 禁用写回模式 */
    printf("禁用 D-Cache 写回模式...\n");
    l1c_dc_disable_writearound();
    printf("D-Cache 写回模式已禁用\n");
    
    printf("==================\n\n");
}

/**
 * @brief 模拟多核环境下的缓存一致性操作
 */
static void test_multicore_cache_coherency(void)
{
    printf("=== 多核缓存一致性模拟测试 ===\n");
    
    uint32_t buffer_addr = (uint32_t)test_buffers[3];
    uint32_t aligned_start = HPM_L1C_CACHELINE_ALIGN_DOWN(buffer_addr);
    uint32_t aligned_size = HPM_L1C_CACHELINE_SIZE;
    
    printf("模拟多核环境下的缓存操作:\n");
    printf("共享内存地址: 0x%08X\n", buffer_addr);
    printf("对齐后地址: 0x%08X\n", aligned_start);
    
    /* 模拟Core0写入数据 */
    printf("模拟 Core0 写入数据...\n");
    for (int i = 0; i < TEST_BUFFER_SIZE; i++) {
        test_buffers[3][i] = (uint8_t)(0xAA + i);
    }
    
    /* 确保数据写入到内存（缓存写回） */
    printf("执行缓存写回确保数据写入内存...\n");
    l1c_dc_writeback(aligned_start, aligned_size);
    
    /* 插入内存屏障确保操作顺序 */
    printf("插入内存屏障...\n");
    __asm volatile("fence rw, rw");
    
    /* 模拟Core1读取数据前先失效缓存 */
    printf("模拟 Core1 读取前失效缓存...\n");
    l1c_dc_invalidate(aligned_start, aligned_size);
    
    /* 验证数据 */
    printf("验证数据一致性...\n");
    bool data_consistent = true;
    for (int i = 0; i < TEST_BUFFER_SIZE; i++) {
        if (test_buffers[3][i] != (uint8_t)(0xAA + i)) {
            data_consistent = false;
            break;
        }
    }
    
    if (data_consistent) {
        printf("数据一致性验证通过！\n");
    } else {
        printf("数据一致性验证失败！\n");
    }
    
    printf("================================\n\n");
}

/**
 * @brief 主函数
 */
int main(void)
{
    /* 初始化板级硬件 */
    board_init();
    
    printf("\n");
    printf("========================================\n");
    printf("HPM L1C Fence 测试 Demo\n");
    printf("========================================\n\n");
    
    /* 打印缓存配置信息 */
    print_cache_info();
    
    /* 测试缓存行对齐 */
    test_cacheline_alignment();
    
    /* 测试数据缓存操作 */
    test_dcache_operations();
    
    /* 测试指令缓存操作 */
    test_icache_operations();
    
    /* 测试内存屏障 */
    test_memory_barriers();
    
    /* 测试全局缓存操作 */
    test_global_cache_operations();
    
    /* 测试缓存锁定功能 */
    test_cache_locking();
    
    /* 测试写回模式 */
    test_writearound_mode();
    
    /* 模拟多核缓存一致性测试 */
    test_multicore_cache_coherency();
    
    printf("========================================\n");
    printf("所有测试完成！\n");
    printf("========================================\n");
    
    /* 主循环 */
    while (1) {
        /* 可以在这里添加更多的测试或监控代码 */
    }
    
    return 0;
} 