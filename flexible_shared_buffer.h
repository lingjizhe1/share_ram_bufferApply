#ifndef __FLEXIBLE_SHARED_BUFFER_H__
#define __FLEXIBLE_SHARED_BUFFER_H__

#include <stdint.h>
#include <string.h>

// 共享内存总大小配置 (可根据实际情况调整)
#define SHARED_BUFFER_SIZE          (32 * 1024)    // 32KB共享内存
#define SHARED_BUFFER_ALIGNMENT     4               // 4字节对齐

// 数据包类型定义
typedef enum {
    PACKET_TYPE_CANFD       = 0x01,     // CANFD数据包
    PACKET_TYPE_ETHERNET    = 0x02,     // 以太网数据包
    PACKET_TYPE_UART        = 0x03,     // UART数据包
    PACKET_TYPE_SPI         = 0x04,     // SPI数据包
    PACKET_TYPE_I2C         = 0x05,     // I2C数据包
    PACKET_TYPE_CUSTOM      = 0xFF,     // 自定义数据包
} packet_type_t;

// 通用数据包头部结构 (固定16字节)
typedef struct {
    uint32_t magic;             // 魔数，用于验证数据包完整性 (0x12345678)
    uint16_t packet_type;       // 数据包类型
    uint16_t data_length;       // 实际数据长度
    uint32_t timestamp;         // 时间戳
    uint16_t sequence;          // 序列号
    uint8_t  flags;             // 标志位
    uint8_t  reserved;          // 保留字节
} packet_header_t;

// CANFD特定头部信息 (跟在通用头部后面)
typedef struct {
    uint32_t can_id;            // CAN ID
    uint8_t  dlc;               // 数据长度代码
    uint8_t  canfd_frame : 1;   // CANFD帧标志
    uint8_t  bitrate_switch : 1; // 位速率切换
    uint8_t  remote_frame : 1;   // 远程帧
    uint8_t  extend_id : 1;      // 扩展ID
    uint8_t  error_state : 1;    // 错误状态
    uint8_t  reserved_bits : 3;  // 保留位
    uint8_t  reserved[2];        // 保留字节，确保对齐
} canfd_specific_header_t;

// 以太网特定头部信息
typedef struct {
    uint8_t  dst_mac[6];        // 目标MAC地址
    uint8_t  src_mac[6];        // 源MAC地址
    uint16_t eth_type;          // 以太网类型
    uint16_t reserved;          // 保留字节，确保对齐
} ethernet_specific_header_t;

// 共享内存环形缓冲区控制结构
typedef struct {
    volatile uint32_t write_offset;     // 写偏移量
    volatile uint32_t read_offset;      // 读偏移量
    volatile uint32_t buffer_size;      // 缓冲区总大小
    volatile uint32_t lost_packets;     // 丢失包计数
    volatile uint32_t total_packets;    // 总包计数
    volatile uint32_t core0_status;     // Core0状态
    volatile uint32_t core1_status;     // Core1状态
    volatile uint32_t reserved;         // 保留，保持64字节对齐
    // 缓冲区数据从这里开始
    uint8_t buffer[SHARED_BUFFER_SIZE]; // 实际数据缓冲区
} flexible_shared_buffer_t;

// 声明共享内存变量
extern volatile flexible_shared_buffer_t g_flexible_shared_buffer __attribute__((section(".sh_mem")));

// 数据包读写结果
typedef enum {
    BUFFER_SUCCESS = 0,
    BUFFER_ERROR_FULL = -1,
    BUFFER_ERROR_EMPTY = -2,
    BUFFER_ERROR_INVALID_PARAM = -3,
    BUFFER_ERROR_INVALID_PACKET = -4,
    BUFFER_ERROR_INSUFFICIENT_SPACE = -5,
} buffer_result_t;

// 函数声明
void flexible_buffer_init(void);
buffer_result_t flexible_buffer_write_packet(packet_type_t type, const void* specific_header, 
                                            uint16_t specific_header_size, const uint8_t* data, 
                                            uint16_t data_length);
buffer_result_t flexible_buffer_read_packet(packet_header_t* header, void* specific_header,
                                           uint16_t max_specific_header_size, uint8_t* data, 
                                           uint16_t max_data_length, uint16_t* actual_length);
uint32_t flexible_buffer_get_used_space(void);
uint32_t flexible_buffer_get_free_space(void);
uint32_t flexible_buffer_get_packet_count(void);

// 便利函数 - CANFD数据包
buffer_result_t flexible_buffer_write_canfd(const void* can_rx_buf);
buffer_result_t flexible_buffer_read_canfd(canfd_specific_header_t* canfd_header, 
                                         uint8_t* data, uint16_t max_length, 
                                         uint16_t* actual_length);

// 便利函数 - 以太网数据包
buffer_result_t flexible_buffer_write_ethernet(const uint8_t* dst_mac, const uint8_t* src_mac,
                                              uint16_t eth_type, const uint8_t* data, 
                                              uint16_t data_length);
buffer_result_t flexible_buffer_read_ethernet(ethernet_specific_header_t* eth_header,
                                             uint8_t* data, uint16_t max_length,
                                             uint16_t* actual_length);

// 便利函数 - 自定义数据包
buffer_result_t flexible_buffer_write_custom(const uint8_t* data, uint16_t data_length);
buffer_result_t flexible_buffer_read_custom(uint8_t* data, uint16_t max_length, 
                                           uint16_t* actual_length);

// 内联辅助函数
static inline uint32_t align_size(uint32_t size) {
    return (size + SHARED_BUFFER_ALIGNMENT - 1) & ~(SHARED_BUFFER_ALIGNMENT - 1);
}

static inline uint32_t get_total_packet_size(uint16_t specific_header_size, uint16_t data_length) {
    return align_size(sizeof(packet_header_t) + specific_header_size + data_length);
}

#endif // __FLEXIBLE_SHARED_BUFFER_H__