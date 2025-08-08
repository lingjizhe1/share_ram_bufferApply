/**
 * CANFD双核应用示例代码
 * 展示如何在Core0和Core1之间使用共享内存传递CANFD数据
 */

#include "canfd_shared_buffer.h"
#include <stdio.h>

#if (BOARD_RUNNING_CORE == HPM_CORE0)
// ================================
// Core0: CANFD数据接收和打包
// ================================

#include "board.h"
#include "hpm_mcan_drv.h"

// 参考您现有的CAN驱动代码
extern mcan_rx_message_t can0_rx_msg;

// Core0主函数示例
int main(void)
{
    board_init();
    
    // 初始化共享内存缓冲区
    canfd_shared_buffer_init();
    g_canfd_shared_buffer.core0_status = 1; // 标记Core0就绪
    
    // 启动Core1
    multicore_release_cpu(HPM_CORE1, SEC_CORE_IMG_START);
    
    // 初始化CAN控制器 (使用您现有的初始化代码)
    // can_init(); // 您需要添加您的CAN初始化函数
    
    printf("Core0: CANFD接收处理器已启动\n");
    
    while (1) {
        // 检查是否有CAN数据接收
        // 这里使用您现有的CAN接收逻辑
        if (/* 检查CAN FIFO是否有数据 */) {
            // 从CAN FIFO读取数据到您的can_receive_buf_t结构
            // 然后调用我们的处理函数
            canfd_core0_process_received_data(&can0_rx_msg);
        }
        
        // 可以添加其他Core0的处理逻辑
        
        // 简单的延时或使用RTOS任务调度
        // delay_ms(1);
    }
    
    return 0;
}

// CAN中断处理函数示例
void can_rx_interrupt_handler(void)
{
    // 读取CAN数据
    if (mcan_read_rxfifo_ex(BOARD_CAN_BASE, 0, (uint8_t*)&can0_rx_msg, &data_len) == status_success) {
        // 处理接收到的CAN数据
        canfd_core0_process_received_data(&can0_rx_msg);
    }
}

#else
// ================================
// Core1: CANFD数据消费处理
// ================================

#include "board.h"

// Core1主函数示例
int main(void)
{
    board_init_core1();
    
    canfd_packet_t received_packet;
    uint16_t packet_len;
    
    // 等待Core0初始化完成
    while (g_canfd_shared_buffer.core0_status == 0) {
        // 等待Core0就绪
    }
    
    g_canfd_shared_buffer.core1_status = 1; // 标记Core1就绪
    
    printf("Core1: CANFD数据处理器已启动\n");
    
    while (1) {
        // 从共享内存读取CANFD数据
        int result = canfd_core1_get_data(&received_packet, &packet_len);
        
        if (result == 0) {
            // 成功读取到数据，进行处理
            printf("Core1: 收到CANFD数据 - ID: 0x%08X, DLC: %d, 数据长度: %d\n", 
                   received_packet.header.can_id, 
                   received_packet.header.dlc, 
                   packet_len);
                   
            // 打印接收到的数据
            printf("数据内容: ");
            for (int i = 0; i < received_packet.header.dlc && i < 16; i++) {
                printf("%02X ", received_packet.data[i]);
            }
            printf("\n");
            
            // 在这里添加您的数据处理逻辑
            process_canfd_data(&received_packet);
            
        } else if (result == -1) {
            // 缓冲区为空，可以处理其他任务或休眠
            // delay_ms(1);
        } else {
            // 其他错误
            printf("Core1: 读取数据错误 %d\n", result);
        }
        
        // 检查缓冲区状态
        static uint32_t last_check = 0;
        if (++last_check % 1000 == 0) {
            uint32_t used = canfd_shared_buffer_get_used_count();
            uint32_t available = canfd_shared_buffer_get_available_space();
            printf("Core1: 缓冲区状态 - 使用: %d, 可用: %d, 丢失: %d\n", 
                   used, available, g_canfd_shared_buffer.lost_packets);
        }
    }
    
    return 0;
}

// Core1的数据处理函数示例
void process_canfd_data(const canfd_packet_t* packet)
{
    // 根据CAN ID进行不同的处理
    switch (packet->header.can_id) {
        case 0x123:
            // 处理ID为0x123的消息
            handle_sensor_data(packet);
            break;
            
        case 0x456:
            // 处理ID为0x456的消息
            handle_control_command(packet);
            break;
            
        default:
            // 处理其他消息
            handle_other_message(packet);
            break;
    }
}

void handle_sensor_data(const canfd_packet_t* packet)
{
    // 传感器数据处理示例
    if (packet->header.dlc >= 4) {
        uint32_t sensor_value = *(uint32_t*)packet->data;
        printf("传感器数据: %u\n", sensor_value);
    }
}

void handle_control_command(const canfd_packet_t* packet)
{
    // 控制命令处理示例
    if (packet->header.dlc >= 1) {
        uint8_t command = packet->data[0];
        printf("控制命令: 0x%02X\n", command);
    }
}

void handle_other_message(const canfd_packet_t* packet)
{
    // 其他消息处理
    printf("未知消息类型: ID=0x%08X\n", packet->header.can_id);
}

#endif