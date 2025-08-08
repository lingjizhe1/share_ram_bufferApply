#ifndef __CANFD_SHARED_BUFFER_H__
#define __CANFD_SHARED_BUFFER_H__

#include <stdint.h>
#include <string.h>

// CANFD数据包最大尺寸 (CANFD最大64字节数据 + 头部信息)
#define MAX_CANFD_DATA_SIZE         64
#define CANFD_PACKET_HEADER_SIZE    16
#define MAX_CANFD_PACKET_SIZE       (MAX_CANFD_DATA_SIZE + CANFD_PACKET_HEADER_SIZE)

// 共享内存环形缓冲区配置
#define SHARED_BUFFER_ITEM_COUNT    32
#define SHARED_BUFFER_ITEM_SIZE     (MAX_CANFD_PACKET_SIZE + 8)  // 额外8字节用于包管理

// CANFD数据包头部结构
typedef struct {
    uint32_t timestamp;           // 时间戳
    uint32_t can_id;             // CAN ID (29位)
    uint8_t  dlc;                // 数据长度
    uint8_t  canfd_frame : 1;    // CANFD帧标志
    uint8_t  bitrate_switch : 1; // 位速率切换标志
    uint8_t  remote_frame : 1;   // 远程帧标志
    uint8_t  extend_id : 1;      // 扩展ID标志
    uint8_t  error_state : 1;    // 错误状态指示
    uint8_t  reserved : 3;       // 保留位
    uint8_t  sequence_num;       // 序列号
    uint8_t  reserved2;          // 保留字节
} canfd_packet_header_t;

// CANFD数据包结构
typedef struct {
    canfd_packet_header_t header;
    uint8_t data[MAX_CANFD_DATA_SIZE];
} canfd_packet_t;

// 共享内存缓冲区项
typedef struct {
    volatile uint16_t packet_len;     // 数据包长度
    volatile uint8_t  valid;          // 数据有效标志
    volatile uint8_t  reserved;       // 保留字节对齐
    canfd_packet_t packet;            // CANFD数据包
    uint32_t padding;                 // 填充字节确保对齐
} shared_buffer_item_t;

// 共享内存环形缓冲区
typedef struct {
    volatile uint32_t write_index;    // 写指针
    volatile uint32_t read_index;     // 读指针
    volatile uint32_t item_count;     // 缓冲区项数量
    volatile uint32_t lost_packets;   // 丢失包计数
    volatile uint32_t core0_status;   // Core0状态
    volatile uint32_t core1_status;   // Core1状态
    volatile uint32_t padding[2];     // 填充到32字节边界
    shared_buffer_item_t items[SHARED_BUFFER_ITEM_COUNT];
} canfd_shared_buffer_t;

// 声明共享内存变量
extern volatile canfd_shared_buffer_t g_canfd_shared_buffer __attribute__((section(".sh_mem")));

// 函数声明
void canfd_shared_buffer_init(void);
int canfd_shared_buffer_write(const canfd_packet_t* packet, uint16_t len);
int canfd_shared_buffer_read(canfd_packet_t* packet, uint16_t* len);
uint32_t canfd_shared_buffer_get_available_space(void);
uint32_t canfd_shared_buffer_get_used_count(void);

// 从CAN接收缓冲区转换为CANFD包
void convert_can_rx_to_canfd_packet(const void* can_rx_buf, canfd_packet_t* packet);

#endif // __CANFD_SHARED_BUFFER_H__