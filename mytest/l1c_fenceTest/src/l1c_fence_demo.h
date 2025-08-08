/*
 * Copyright (c) 2024 HPMicro
 *
 * SPDX-License-Identifier: BSD-3-Clause
 *
 */

#ifndef L1C_FENCE_DEMO_H
#define L1C_FENCE_DEMO_H

#include "hpm_common.h"

#ifdef __cplusplus
extern "C" {
#endif

/* 测试缓冲区大小定义 */
#define TEST_BUFFER_SIZE 1024
#define TEST_BUFFER_COUNT 4

/* 缓存行对齐宏定义 */
#define CACHELINE_ALIGN_DOWN(addr) ((addr) & ~(HPM_L1C_CACHELINE_SIZE - 1U))
#define CACHELINE_ALIGN_UP(addr) (((addr) + HPM_L1C_CACHELINE_SIZE - 1U) & ~(HPM_L1C_CACHELINE_SIZE - 1U))

/* 测试数据模式 */
#define TEST_PATTERN_1 0xAA
#define TEST_PATTERN_2 0x55
#define TEST_PATTERN_3 0x12
#define TEST_PATTERN_4 0x34

/* 函数声明 */
void print_cache_info(void);
void test_cacheline_alignment(void);
void test_dcache_operations(void);
void test_icache_operations(void);
void test_memory_barriers(void);
void test_global_cache_operations(void);
void test_cache_locking(void);
void test_writearound_mode(void);
void test_multicore_cache_coherency(void);

#ifdef __cplusplus
}
#endif

#endif /* L1C_FENCE_DEMO_H */ 