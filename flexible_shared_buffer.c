#include "flexible_shared_buffer.h"

// 定义共享内存变量
volatile flexible_shared_buffer_t g_flexible_shared_buffer __attribute__((section(".sh_mem")));

// 魔数定义
#define PACKET_MAGIC 0x12345678

// 静态序列号
static uint16_t s_sequence_counter = 0;

/**
 * 初始化灵活共享内存缓冲区
 */
void flexible_buffer_init(void)
{
    g_flexible_shared_buffer.write_offset = 0;
    g_flexible_shared_buffer.read_offset = 0;
    g_flexible_shared_buffer.buffer_size = SHARED_BUFFER_SIZE;
    g_flexible_shared_buffer.lost_packets = 0;
    g_flexible_shared_buffer.total_packets = 0;
    g_flexible_shared_buffer.core0_status = 0;
    g_flexible_shared_buffer.core1_status = 0;
    g_flexible_shared_buffer.reserved = 0;
    
    // 清空缓冲区
    memset((void*)g_flexible_shared_buffer.buffer, 0, SHARED_BUFFER_SIZE);
}

/**
 * 获取已使用的缓冲区空间
 */
uint32_t flexible_buffer_get_used_space(void)
{
    uint32_t write_offset = g_flexible_shared_buffer.write_offset;
    uint32_t read_offset = g_flexible_shared_buffer.read_offset;
    
    if (write_offset >= read_offset) {
        return write_offset - read_offset;
    } else {
        return SHARED_BUFFER_SIZE - (read_offset - write_offset);
    }
}

/**
 * 获取可用的缓冲区空间
 */
uint32_t flexible_buffer_get_free_space(void)
{
    return SHARED_BUFFER_SIZE - flexible_buffer_get_used_space() - 1; // 保留1字节防止满环
}

/**
 * 获取缓冲区中的数据包数量（近似值）
 */
uint32_t flexible_buffer_get_packet_count(void)
{
    return g_flexible_shared_buffer.total_packets;
}

/**
 * 写入通用数据包到共享内存
 * @param type: 数据包类型
 * @param specific_header: 特定类型的头部信息
 * @param specific_header_size: 特定头部的大小
 * @param data: 数据指针
 * @param data_length: 数据长度
 * @return: 操作结果
 */
buffer_result_t flexible_buffer_write_packet(packet_type_t type, const void* specific_header, 
                                            uint16_t specific_header_size, const uint8_t* data, 
                                            uint16_t data_length)
{
    if (data == NULL && data_length > 0) {
        return BUFFER_ERROR_INVALID_PARAM;
    }
    
    if (specific_header == NULL && specific_header_size > 0) {
        return BUFFER_ERROR_INVALID_PARAM;
    }
    
    // 计算总的数据包大小
    uint32_t total_size = get_total_packet_size(specific_header_size, data_length);
    
    // 检查是否有足够空间
    if (total_size > flexible_buffer_get_free_space()) {
        g_flexible_shared_buffer.lost_packets++;
        return BUFFER_ERROR_INSUFFICIENT_SPACE;
    }
    
    uint32_t write_offset = g_flexible_shared_buffer.write_offset;
    
    // 准备通用头部
    packet_header_t header;
    header.magic = PACKET_MAGIC;
    header.packet_type = type;
    header.data_length = data_length;
    header.timestamp = 0; // 可以后续添加时间戳获取函数
    header.sequence = s_sequence_counter++;
    header.flags = 0;
    header.reserved = 0;
    
    // 写入通用头部
    uint32_t pos = write_offset;
    for (uint32_t i = 0; i < sizeof(packet_header_t); i++) {
        g_flexible_shared_buffer.buffer[pos] = ((uint8_t*)&header)[i];
        pos = (pos + 1) % SHARED_BUFFER_SIZE;
    }
    
    // 写入特定头部
    if (specific_header_size > 0) {
        for (uint32_t i = 0; i < specific_header_size; i++) {
            g_flexible_shared_buffer.buffer[pos] = ((uint8_t*)specific_header)[i];
            pos = (pos + 1) % SHARED_BUFFER_SIZE;
        }
    }
    
    // 写入数据
    if (data_length > 0) {
        for (uint32_t i = 0; i < data_length; i++) {
            g_flexible_shared_buffer.buffer[pos] = data[i];
            pos = (pos + 1) % SHARED_BUFFER_SIZE;
        }
    }
    
    // 填充对齐字节
    uint32_t aligned_size = align_size(sizeof(packet_header_t) + specific_header_size + data_length);
    uint32_t padding_size = aligned_size - (sizeof(packet_header_t) + specific_header_size + data_length);
    for (uint32_t i = 0; i < padding_size; i++) {
        g_flexible_shared_buffer.buffer[pos] = 0;
        pos = (pos + 1) % SHARED_BUFFER_SIZE;
    }
    
    // 内存屏障确保数据写入完成
    __asm__ volatile("fence" ::: "memory");
    
    // 更新写偏移量
    g_flexible_shared_buffer.write_offset = pos;
    g_flexible_shared_buffer.total_packets++;
    
    return BUFFER_SUCCESS;
}

/**
 * 从共享内存读取数据包
 * @param header: 输出通用头部
 * @param specific_header: 输出特定头部
 * @param max_specific_header_size: 特定头部缓冲区最大大小
 * @param data: 输出数据缓冲区
 * @param max_data_length: 数据缓冲区最大大小
 * @param actual_length: 实际读取的数据长度
 * @return: 操作结果
 */
buffer_result_t flexible_buffer_read_packet(packet_header_t* header, void* specific_header,
                                           uint16_t max_specific_header_size, uint8_t* data, 
                                           uint16_t max_data_length, uint16_t* actual_length)
{
    if (header == NULL || actual_length == NULL) {
        return BUFFER_ERROR_INVALID_PARAM;
    }
    
    uint32_t read_offset = g_flexible_shared_buffer.read_offset;
    uint32_t write_offset = g_flexible_shared_buffer.write_offset;
    
    // 检查是否有数据
    if (read_offset == write_offset) {
        return BUFFER_ERROR_EMPTY;
    }
    
    // 读取通用头部
    uint32_t pos = read_offset;
    for (uint32_t i = 0; i < sizeof(packet_header_t); i++) {
        ((uint8_t*)header)[i] = g_flexible_shared_buffer.buffer[pos];
        pos = (pos + 1) % SHARED_BUFFER_SIZE;
    }
    
    // 验证魔数
    if (header->magic != PACKET_MAGIC) {
        return BUFFER_ERROR_INVALID_PACKET;
    }
    
    // 计算特定头部大小
    uint16_t specific_header_size = 0;
    switch (header->packet_type) {
        case PACKET_TYPE_CANFD:
            specific_header_size = sizeof(canfd_specific_header_t);
            break;
        case PACKET_TYPE_ETHERNET:
            specific_header_size = sizeof(ethernet_specific_header_t);
            break;
        case PACKET_TYPE_CUSTOM:
        default:
            specific_header_size = 0;
            break;
    }
    
    // 读取特定头部
    if (specific_header_size > 0) {
        if (specific_header == NULL || max_specific_header_size < specific_header_size) {
            return BUFFER_ERROR_INVALID_PARAM;
        }
        
        for (uint32_t i = 0; i < specific_header_size; i++) {
            ((uint8_t*)specific_header)[i] = g_flexible_shared_buffer.buffer[pos];
            pos = (pos + 1) % SHARED_BUFFER_SIZE;
        }
    }
    
    // 读取数据
    *actual_length = header->data_length;
    if (header->data_length > 0) {
        if (data == NULL || max_data_length < header->data_length) {
            return BUFFER_ERROR_INVALID_PARAM;
        }
        
        for (uint32_t i = 0; i < header->data_length; i++) {
            data[i] = g_flexible_shared_buffer.buffer[pos];
            pos = (pos + 1) % SHARED_BUFFER_SIZE;
        }
    }
    
    // 跳过填充字节
    uint32_t aligned_size = align_size(sizeof(packet_header_t) + specific_header_size + header->data_length);
    uint32_t padding_size = aligned_size - (sizeof(packet_header_t) + specific_header_size + header->data_length);
    pos = (pos + padding_size) % SHARED_BUFFER_SIZE;
    
    // 内存屏障确保读取完成
    __asm__ volatile("fence" ::: "memory");
    
    // 更新读偏移量
    g_flexible_shared_buffer.read_offset = pos;
    
    return BUFFER_SUCCESS;
}

/**
 * 写入CANFD数据包 (便利函数)
 */
buffer_result_t flexible_buffer_write_canfd(const void* can_rx_buf)
{
    // 使用您现有的can_receive_buf_t结构
    typedef union _can_rx_buf {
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
    } can_receive_buf_t;
    
    const can_receive_buf_t* can_buf = (const can_receive_buf_t*)can_rx_buf;
    
    // 准备CANFD特定头部
    canfd_specific_header_t canfd_header;
    canfd_header.can_id = can_buf->id;
    canfd_header.dlc = can_buf->dlc;
    canfd_header.canfd_frame = can_buf->canfd_frame;
    canfd_header.bitrate_switch = can_buf->bitrate_switch;
    canfd_header.remote_frame = can_buf->remote_frame;
    canfd_header.extend_id = can_buf->extend_id;
    canfd_header.error_state = can_buf->error_state_indicator;
    canfd_header.reserved_bits = 0;
    canfd_header.reserved[0] = 0;
    canfd_header.reserved[1] = 0;
    
    // 计算实际数据长度
    uint16_t data_len = 0;
    if (canfd_header.dlc <= 8) {
        data_len = canfd_header.dlc;
    } else {
        // CANFD数据长度编码
        static const uint8_t dlc_to_len[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 12, 16, 20, 24, 32, 48, 64};
        if (canfd_header.dlc < 16) {
            data_len = dlc_to_len[canfd_header.dlc];
        }
    }
    
    return flexible_buffer_write_packet(PACKET_TYPE_CANFD, &canfd_header, 
                                       sizeof(canfd_specific_header_t), 
                                       can_buf->data, data_len);
}

/**
 * 读取CANFD数据包 (便利函数)
 */
buffer_result_t flexible_buffer_read_canfd(canfd_specific_header_t* canfd_header, 
                                         uint8_t* data, uint16_t max_length, 
                                         uint16_t* actual_length)
{
    packet_header_t header;
    
    buffer_result_t result = flexible_buffer_read_packet(&header, canfd_header, 
                                                        sizeof(canfd_specific_header_t),
                                                        data, max_length, actual_length);
    
    if (result == BUFFER_SUCCESS && header.packet_type != PACKET_TYPE_CANFD) {
        return BUFFER_ERROR_INVALID_PACKET;
    }
    
    return result;
}

/**
 * 写入以太网数据包 (便利函数)
 */
buffer_result_t flexible_buffer_write_ethernet(const uint8_t* dst_mac, const uint8_t* src_mac,
                                              uint16_t eth_type, const uint8_t* data, 
                                              uint16_t data_length)
{
    ethernet_specific_header_t eth_header;
    memcpy(eth_header.dst_mac, dst_mac, 6);
    memcpy(eth_header.src_mac, src_mac, 6);
    eth_header.eth_type = eth_type;
    eth_header.reserved = 0;
    
    return flexible_buffer_write_packet(PACKET_TYPE_ETHERNET, &eth_header, 
                                       sizeof(ethernet_specific_header_t), 
                                       data, data_length);
}

/**
 * 读取以太网数据包 (便利函数)
 */
buffer_result_t flexible_buffer_read_ethernet(ethernet_specific_header_t* eth_header,
                                             uint8_t* data, uint16_t max_length,
                                             uint16_t* actual_length)
{
    packet_header_t header;
    
    buffer_result_t result = flexible_buffer_read_packet(&header, eth_header, 
                                                        sizeof(ethernet_specific_header_t),
                                                        data, max_length, actual_length);
    
    if (result == BUFFER_SUCCESS && header.packet_type != PACKET_TYPE_ETHERNET) {
        return BUFFER_ERROR_INVALID_PACKET;
    }
    
    return result;
}

/**
 * 写入自定义数据包 (便利函数)
 */
buffer_result_t flexible_buffer_write_custom(const uint8_t* data, uint16_t data_length)
{
    return flexible_buffer_write_packet(PACKET_TYPE_CUSTOM, NULL, 0, data, data_length);
}

/**
 * 读取自定义数据包 (便利函数)
 */
buffer_result_t flexible_buffer_read_custom(uint8_t* data, uint16_t max_length, 
                                           uint16_t* actual_length)
{
    packet_header_t header;
    
    buffer_result_t result = flexible_buffer_read_packet(&header, NULL, 0,
                                                        data, max_length, actual_length);
    
    if (result == BUFFER_SUCCESS && header.packet_type != PACKET_TYPE_CUSTOM) {
        return BUFFER_ERROR_INVALID_PACKET;
    }
    
    return result;
}