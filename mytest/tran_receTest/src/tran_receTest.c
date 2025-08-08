/*
 * Copyright (c) 2021 HPMicro
 *
 * SPDX-License-Identifier: BSD-3-Clause
 *
 */

#include <stdio.h>
#include <string.h>
#include <stdbool.h>
#include "board.h"
#include "hpm_debug_console.h"
#include "../inc/tran_receTest.h"
#include "hpm_can_drv.h"
#include "share_buffer.h"
#include "can_test.h"
#include "hpm_soc_feature.h"
#define LED_FLASH_PERIOD_IN_MS 300

// 定义调试开关
// #define DEBUG_CAN_BUFFER

// 定义共享变量（放在共享内存段中）

#if (BOARD_RUNNING_CORE == HPM_CORE0)
#include "tran_receTest.h"
#include "can_test.h"
#include "multicore_common.h"

// CAN相关全局变量定义
volatile bool has_new_rcv_msg = false;
volatile bool has_sent_out = false; 
volatile bool has_error = false;
volatile uint32_t error_flags = 0;
volatile can_receive_buf_t s_can_rx_buf;

#endif

#if (BOARD_RUNNING_CORE == HPM_CORE0)


// 内存规划优化：共享内存16KB限制
#define RAM_BUFFER_BLOCK_SIZE (5)
#define MAX_CAN_BUFFER_SIZE (30)    // 从1024降到50，适应16KB共享内存
// 计算：4 × 50 × 80 = 16,000字节 ≈ 15.6KB


// 将CAN缓冲区放置在共享内存中，用于核间通信
#define SHARED_CACHELINE_ALIGN  __attribute__((section(".sh_mem"), aligned(HPM_L1C_CACHELINE_SIZE)))
#define SHARED_STRUCT_ALIGN     __attribute__((section(".sh_mem"), aligned(32)))
SHARED_STRUCT_ALIGN share_buffer_t ram_buffer_block;
SHARED_STRUCT_ALIGN share_buffer_item_t ram_buffer_block_items[RAM_BUFFER_BLOCK_SIZE];
SHARED_CACHELINE_ALIGN can_receive_buf_t ram_buffer[RAM_BUFFER_BLOCK_SIZE][MAX_CAN_BUFFER_SIZE];

void ram_buffer_block_init(void)
{
    for(int i = 0; i < RAM_BUFFER_BLOCK_SIZE; i++)
    {
        share_buffer_item_init(&ram_buffer_block_items[i], &ram_buffer[i][0], MAX_CAN_BUFFER_SIZE);
    }
    share_buffer_init(&ram_buffer_block, ram_buffer_block_items, RAM_BUFFER_BLOCK_SIZE);
    
    printf("Shared memory CAN buffer initialization completed:\n");
    printf("- Buffer blocks: %d\n", RAM_BUFFER_BLOCK_SIZE);
    printf("- Max frames per block: %d\n", MAX_CAN_BUFFER_SIZE);
    printf("- Total memory usage: %d bytes\n", 
           RAM_BUFFER_BLOCK_SIZE * MAX_CAN_BUFFER_SIZE * sizeof(can_receive_buf_t));
}

/**
 * @brief 获取可用的缓冲区项
 * @return 可用的缓冲区项指针，如果没有可用的返回NULL
 */
share_buffer_item_t* get_available_buffer_item(void)
{
    if (ram_buffer_block.wait >= ram_buffer_block.max_wait) {
        // 缓冲区满，返回NULL
        return NULL;
    }
    
    // 获取当前tail位置的缓冲区项
    share_buffer_item_t* item = &ram_buffer_block.items[ram_buffer_block.tail];
    
    // 更新tail指针
    ram_buffer_block.tail = (ram_buffer_block.tail + 1) % ram_buffer_block.size;
    ram_buffer_block.wait++;
    
    return item;
}

/**
 * @brief 将CAN数据写入共享内存缓冲区
 * @param can_data 接收到的CAN数据
 * @return 操作状态
 */
hpm_stat_t write_can_data_to_shared_buffer(can_receive_buf_t* can_data)
{
    // 获取可用的缓冲区项
    share_buffer_item_t* buffer_item = get_available_buffer_item();
    if (buffer_item == NULL) {
        // 缓冲区满，丢弃数据或处理溢出
        printf("Warning: Shared memory buffer full, dropping CAN data ID=0x%08x\n", can_data->id);
        return status_fail;
    }
    
    // 获取当前缓冲区项中下一个可用位置
    if (buffer_item->len >= buffer_item->size) {
        // 当前缓冲区项已满，需要获取新的
        printf("Warning: Current buffer item is full\n");
        return status_fail;
    }
    
    // 将CAN数据复制到共享内存缓冲区
    can_receive_buf_t* dest = &buffer_item->data[buffer_item->len];
    memcpy(dest, can_data, sizeof(can_receive_buf_t));
    
    // 更新缓冲区项长度
    buffer_item->len++;
    
    // 可选：添加调试信息
    #ifdef DEBUG_CAN_BUFFER
    printf("CAN data written to shared memory: ID=0x%08x, buffer_index=%d, position=%d\n", 
           can_data->id, 
           (int)(buffer_item - ram_buffer_block.items), 
           buffer_item->len - 1);
    #endif
    
    return status_success;
}

/**
 * @brief 从共享内存缓冲区读取CAN数据
 * @param buffer_index 缓冲区块索引 (0 到 RAM_BUFFER_BLOCK_SIZE-1)
 * @param frame_index 帧索引 (在指定缓冲区块中的位置)
 * @param can_data 输出的CAN数据指针
 * @return 操作状态
 */
hpm_stat_t read_can_data_from_shared_buffer(uint16_t buffer_index, uint16_t frame_index, can_receive_buf_t* can_data)
{
    // 参数验证
    if (buffer_index >= RAM_BUFFER_BLOCK_SIZE) {
        printf("Error: Buffer index out of range: %d\n", buffer_index);
        return status_invalid_argument;
    }
    
    share_buffer_item_t* buffer_item = &ram_buffer_block_items[buffer_index];
    
    if (frame_index >= buffer_item->len) {
        printf("Error: Frame index out of range: %d (max: %d)\n", frame_index, buffer_item->len);
        return status_invalid_argument;
    }
    
    if (can_data == NULL) {
        return status_invalid_argument;
    }
    
    // 从共享内存复制数据
    can_receive_buf_t* src = &buffer_item->data[frame_index];
    memcpy(can_data, src, sizeof(can_receive_buf_t));
    
    #ifdef DEBUG_CAN_BUFFER
    printf("Read CAN data from shared memory: ID=0x%08x, buffer=%d, frame=%d\n", 
           can_data->id, buffer_index, frame_index);
    #endif
    
    return status_success;
}

/**
 * @brief 获取共享内存缓冲区状态
 * @param buffer_index 缓冲区块索引
 * @param frame_count 输出当前缓冲区中的帧数
 * @param max_frames 输出缓冲区最大帧数
 * @return 操作状态
 */
hpm_stat_t get_shared_buffer_status(uint16_t buffer_index, uint16_t* frame_count, uint16_t* max_frames)
{
    if (buffer_index >= RAM_BUFFER_BLOCK_SIZE) {
        return status_invalid_argument;
    }
    
    if (frame_count != NULL) {
        *frame_count = ram_buffer_block_items[buffer_index].len;
    }
    
    if (max_frames != NULL) {
        *max_frames = ram_buffer_block_items[buffer_index].size;
    }
    
    return status_success;
}

/**
 * @brief 清空指定的共享内存缓冲区
 * @param buffer_index 缓冲区块索引
 * @return 操作状态
 */
hpm_stat_t clear_shared_buffer(uint16_t buffer_index)
{
    if (buffer_index >= RAM_BUFFER_BLOCK_SIZE) {
        return status_invalid_argument;
    }
    
    ram_buffer_block_items[buffer_index].len = 0;
    
    printf("Cleared shared memory buffer %d\n", buffer_index);
    return status_success;
}

/* 优化的CAN中断处理函数 - 直接写入共享内存 */
SDK_DECLARE_EXT_ISR_M(BOARD_APP_CAN_IRQn, board_can_isr)
void board_can_isr(void)
{
    uint8_t flags = can_get_tx_rx_flags(BOARD_APP_CAN_BASE);
    
    if ((flags & CAN_EVENT_RECEIVE) != 0) {
        // 使用本地临时缓冲区接收数据
        can_receive_buf_t temp_rx_buf;
        
        // 从CAN硬件读取数据到临时缓冲区
        hpm_stat_t read_status = can_read_received_message(BOARD_APP_CAN_BASE, &temp_rx_buf);
        
        if (read_status == status_success) {
            // 直接将数据写入共享内存缓冲区
            hpm_stat_t write_status = write_can_data_to_shared_buffer(&temp_rx_buf);
            
            if (write_status == status_success) {
                has_new_rcv_msg = true;
                
                // 可选：复制到s_can_rx_buf用于兼容性（如果其他代码需要使用）
                memcpy((void*)&s_can_rx_buf, &temp_rx_buf, sizeof(can_receive_buf_t));
            } else {
                // 写入共享内存失败，数据丢失
                printf("Error: Unable to write CAN data to shared memory\n");
            }
        } else {
            printf("Error: CAN data read failed, status: %d\n", read_status);
        }
    }
    
    if ((flags & (CAN_EVENT_TX_PRIMARY_BUF | CAN_EVENT_TX_SECONDARY_BUF))) {
        has_sent_out = true;
    }
    
    if ((flags & CAN_EVENT_ERROR) != 0) {
        has_error = true;
    }
    
    // 清除CAN标志位
    can_clear_tx_rx_flags(BOARD_APP_CAN_BASE, flags);

    // 处理错误中断
    error_flags = can_get_error_interrupt_flags(BOARD_APP_CAN_BASE);
    if (error_flags != 0) {
        has_error = true;
        printf("CAN error interrupt: error_flags=0x%08x\n", error_flags);
    }
    can_clear_error_interrupt_flags(BOARD_APP_CAN_BASE, error_flags);
}





int main(void)
{
   
    
   
    
    board_init();
    board_init_led_pins();
    multicore_release_cpu(HPM_CORE1, SEC_CORE_IMG_START);
    board_timer_create(LED_FLASH_PERIOD_IN_MS, board_led_toggle);
   
    

    ram_buffer_block_init();

    board_can_loopback_test_in_interrupt_mode();
    
    printf("hello world\n");

        
    return 0;
}
#else

int main(void)
{
    long long int i = 0;
    board_init_core1();
    
    while(1){
       
    }
    
}
#endif