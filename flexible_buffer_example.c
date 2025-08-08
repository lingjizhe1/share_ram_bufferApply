/**
 * 灵活共享内存缓冲区使用示例
 * 支持可变长度数据包，可传输CANFD、以太网等多种类型数据
 */

#include "flexible_shared_buffer.h"
#include <stdio.h>

#if (BOARD_RUNNING_CORE == HPM_CORE0)
// ================================
// Core0: 数据发送端 (CANFD、以太网等)
// ================================

#include "board.h"
#include "hpm_mcan_drv.h"

// 模拟以太网数据
uint8_t ethernet_frame[] = {
    0x08, 0x00, 0x45, 0x00, 0x00, 0x2E, 0x00, 0x00, 0x40, 0x00, 0x40, 0x11, 
    0x39, 0xA6, 0xC0, 0xA8, 0x01, 0x64, 0xC0, 0xA8, 0x01, 0x65, 0x04, 0xD2, 
    0x04, 0xD2, 0x00, 0x1A, 0x2D, 0x37, 0x48, 0x65, 0x6C, 0x6C, 0x6F, 0x20, 
    0x57, 0x6F, 0x72, 0x6C, 0x64, 0x21
};

// 模拟自定义数据
uint8_t custom_data[] = "这是一个自定义数据包测试";

int main(void)
{
    board_init();
    
    // 初始化灵活共享内存缓冲区
    flexible_buffer_init();
    g_flexible_shared_buffer.core0_status = 1; // 标记Core0就绪
    
    // 启动Core1
    multicore_release_cpu(HPM_CORE1, SEC_CORE_IMG_START);
    
    printf("Core0: 灵活数据包发送器已启动\n");
    printf("支持数据类型: CANFD, 以太网, 自定义数据\n");
    
    uint32_t counter = 0;
    
    while (1) {
        // 模拟不同类型的数据发送
        switch (counter % 4) {
            case 0: {
                // 发送8字节CANFD数据
                uint8_t can_data_8[] = {0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08};
                
                // 模拟CAN接收结构
                typedef union {
                    uint32_t buffer[20];
                    struct {
                        struct {
                            uint32_t id: 29;
                            uint32_t : 1;
                            uint32_t error_state_indicator: 1;
                        };
                        struct {
                            uint32_t dlc: 4;
                            uint32_t bitrate_switch: 1;
                            uint32_t canfd_frame: 1;
                            uint32_t remote_frame: 1;
                            uint32_t extend_id: 1;
                            uint32_t : 4;
                            uint32_t loopback_message: 1;
                            uint32_t error_type: 3;
                            uint32_t cycle_time: 16;
                        };
                        uint8_t data[];
                    };
                } sim_can_buf_t;
                
                sim_can_buf_t can_buf = {0};
                can_buf.id = 0x123;
                can_buf.dlc = 8;
                can_buf.canfd_frame = 0;
                can_buf.extend_id = 0;
                memcpy(can_buf.data, can_data_8, 8);
                
                buffer_result_t result = flexible_buffer_write_canfd(&can_buf);
                if (result == BUFFER_SUCCESS) {
                    printf("Core0: 发送8字节CANFD数据 (ID=0x123)\n");
                } else {
                    printf("Core0: CANFD发送失败: %d\n", result);
                }
                break;
            }
            
            case 1: {
                // 发送64字节CANFD数据
                uint8_t can_data_64[64];
                for (int i = 0; i < 64; i++) {
                    can_data_64[i] = i;
                }
                
                typedef union {
                    uint32_t buffer[20];
                    struct {
                        struct {
                            uint32_t id: 29;
                            uint32_t : 1;
                            uint32_t error_state_indicator: 1;
                        };
                        struct {
                            uint32_t dlc: 4;
                            uint32_t bitrate_switch: 1;
                            uint32_t canfd_frame: 1;
                            uint32_t remote_frame: 1;
                            uint32_t extend_id: 1;
                            uint32_t : 4;
                            uint32_t loopback_message: 1;
                            uint32_t error_type: 3;
                            uint32_t cycle_time: 16;
                        };
                        uint8_t data[];
                    };
                } sim_can_buf_t;
                
                sim_can_buf_t can_buf = {0};
                can_buf.id = 0x456;
                can_buf.dlc = 15; // CANFD DLC=15 表示64字节
                can_buf.canfd_frame = 1;
                can_buf.extend_id = 0;
                memcpy(can_buf.data, can_data_64, 64);
                
                buffer_result_t result = flexible_buffer_write_canfd(&can_buf);
                if (result == BUFFER_SUCCESS) {
                    printf("Core0: 发送64字节CANFD数据 (ID=0x456)\n");
                } else {
                    printf("Core0: CANFD发送失败: %d\n", result);
                }
                break;
            }
            
            case 2: {
                // 发送以太网数据包
                uint8_t dst_mac[] = {0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF};
                uint8_t src_mac[] = {0x00, 0x11, 0x22, 0x33, 0x44, 0x55};
                
                buffer_result_t result = flexible_buffer_write_ethernet(dst_mac, src_mac, 0x0800, 
                                                                       ethernet_frame, sizeof(ethernet_frame));
                if (result == BUFFER_SUCCESS) {
                    printf("Core0: 发送以太网数据包 (%d字节)\n", sizeof(ethernet_frame));
                } else {
                    printf("Core0: 以太网发送失败: %d\n", result);
                }
                break;
            }
            
            case 3: {
                // 发送自定义数据包
                buffer_result_t result = flexible_buffer_write_custom(custom_data, sizeof(custom_data));
                if (result == BUFFER_SUCCESS) {
                    printf("Core0: 发送自定义数据包 (%d字节)\n", sizeof(custom_data));
                } else {
                    printf("Core0: 自定义数据发送失败: %d\n", result);
                }
                break;
            }
        }
        
        // 打印缓冲区状态
        if (counter % 10 == 0) {
            printf("Core0: 缓冲区状态 - 已用: %d字节, 可用: %d字节, 总包数: %d, 丢失: %d\n",
                   flexible_buffer_get_used_space(),
                   flexible_buffer_get_free_space(),
                   flexible_buffer_get_packet_count(),
                   g_flexible_shared_buffer.lost_packets);
        }
        
        counter++;
        
        // 延时1秒
        // delay_ms(1000);
        for (volatile int i = 0; i < 1000000; i++); // 简单延时
    }
    
    return 0;
}

#else
// ================================
// Core1: 数据接收端
// ================================

#include "board.h"

int main(void)
{
    board_init_core1();
    
    // 等待Core0初始化完成
    while (g_flexible_shared_buffer.core0_status == 0) {
        // 等待Core0就绪
    }
    
    g_flexible_shared_buffer.core1_status = 1; // 标记Core1就绪
    
    printf("Core1: 灵活数据包接收器已启动\n");
    
    packet_header_t header;
    uint8_t data_buffer[1500]; // 足够大的缓冲区
    uint16_t actual_length;
    
    while (1) {
        // 通用数据包读取
        canfd_specific_header_t canfd_header;
        ethernet_specific_header_t eth_header;
        
        buffer_result_t result = flexible_buffer_read_packet(&header, NULL, 0, 
                                                           data_buffer, sizeof(data_buffer), 
                                                           &actual_length);
        
        if (result == BUFFER_SUCCESS) {
            printf("Core1: 收到数据包 - 类型: %d, 序列: %d, 长度: %d字节\n", 
                   header.packet_type, header.sequence, actual_length);
            
            switch (header.packet_type) {
                case PACKET_TYPE_CANFD: {
                    // 重新读取CANFD数据包（包含特定头部）
                    result = flexible_buffer_read_canfd(&canfd_header, data_buffer, 
                                                       sizeof(data_buffer), &actual_length);
                    if (result == BUFFER_SUCCESS) {
                        printf("  CANFD - ID: 0x%08X, DLC: %d, CANFD帧: %s, 数据: ",
                               canfd_header.can_id, canfd_header.dlc,
                               canfd_header.canfd_frame ? "是" : "否");
                        
                        for (int i = 0; i < actual_length && i < 16; i++) {
                            printf("%02X ", data_buffer[i]);
                        }
                        if (actual_length > 16) printf("...");
                        printf("\n");
                    }
                    break;
                }
                
                case PACKET_TYPE_ETHERNET: {
                    // 重新读取以太网数据包
                    result = flexible_buffer_read_ethernet(&eth_header, data_buffer,
                                                          sizeof(data_buffer), &actual_length);
                    if (result == BUFFER_SUCCESS) {
                        printf("  以太网 - 目标MAC: %02X:%02X:%02X:%02X:%02X:%02X, "
                               "源MAC: %02X:%02X:%02X:%02X:%02X:%02X, 类型: 0x%04X\n",
                               eth_header.dst_mac[0], eth_header.dst_mac[1], eth_header.dst_mac[2],
                               eth_header.dst_mac[3], eth_header.dst_mac[4], eth_header.dst_mac[5],
                               eth_header.src_mac[0], eth_header.src_mac[1], eth_header.src_mac[2],
                               eth_header.src_mac[3], eth_header.src_mac[4], eth_header.src_mac[5],
                               eth_header.eth_type);
                        
                        printf("  数据: ");
                        for (int i = 0; i < actual_length && i < 16; i++) {
                            printf("%02X ", data_buffer[i]);
                        }
                        if (actual_length > 16) printf("...");
                        printf("\n");
                    }
                    break;
                }
                
                case PACKET_TYPE_CUSTOM: {
                    // 重新读取自定义数据包
                    result = flexible_buffer_read_custom(data_buffer, sizeof(data_buffer), &actual_length);
                    if (result == BUFFER_SUCCESS) {
                        printf("  自定义数据: %.*s\n", actual_length, data_buffer);
                    }
                    break;
                }
                
                default:
                    printf("  未知数据包类型: %d\n", header.packet_type);
                    break;
            }
        } else if (result == BUFFER_ERROR_EMPTY) {
            // 缓冲区为空，可以处理其他任务
            // delay_ms(1);
            for (volatile int i = 0; i < 10000; i++); // 简单延时
        } else {
            printf("Core1: 读取数据包失败: %d\n", result);
        }
        
        // 定期报告状态
        static uint32_t status_counter = 0;
        if (++status_counter % 1000 == 0) {
            printf("Core1: 缓冲区状态 - 已用: %d字节, 可用: %d字节\n",
                   flexible_buffer_get_used_space(),
                   flexible_buffer_get_free_space());
        }
    }
    
    return 0;
}

#endif