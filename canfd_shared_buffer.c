#include "canfd_shared_buffer.h"

// 定义共享内存变量
volatile canfd_shared_buffer_t g_canfd_shared_buffer __attribute__((section(".sh_mem")));

/**
 * 初始化CANFD共享内存缓冲区
 */
void canfd_shared_buffer_init(void)
{
    g_canfd_shared_buffer.write_index = 0;
    g_canfd_shared_buffer.read_index = 0;
    g_canfd_shared_buffer.item_count = SHARED_BUFFER_ITEM_COUNT;
    g_canfd_shared_buffer.lost_packets = 0;
    g_canfd_shared_buffer.core0_status = 0;
    g_canfd_shared_buffer.core1_status = 0;
    
    // 清空所有缓冲区项
    for (int i = 0; i < SHARED_BUFFER_ITEM_COUNT; i++) {
        g_canfd_shared_buffer.items[i].packet_len = 0;
        g_canfd_shared_buffer.items[i].valid = 0;
        g_canfd_shared_buffer.items[i].reserved = 0;
    }
}

/**
 * 获取环形缓冲区可用空间数量
 */
uint32_t canfd_shared_buffer_get_available_space(void)
{
    uint32_t write_idx = g_canfd_shared_buffer.write_index;
    uint32_t read_idx = g_canfd_shared_buffer.read_index;
    
    if (write_idx >= read_idx) {
        return SHARED_BUFFER_ITEM_COUNT - (write_idx - read_idx) - 1;
    } else {
        return read_idx - write_idx - 1;
    }
}

/**
 * 获取环形缓冲区已使用数量
 */
uint32_t canfd_shared_buffer_get_used_count(void)
{
    uint32_t write_idx = g_canfd_shared_buffer.write_index;
    uint32_t read_idx = g_canfd_shared_buffer.read_index;
    
    if (write_idx >= read_idx) {
        return write_idx - read_idx;
    } else {
        return SHARED_BUFFER_ITEM_COUNT - (read_idx - write_idx);
    }
}

/**
 * 写入CANFD数据包到共享内存缓冲区 (Core0调用)
 * @param packet: CANFD数据包指针
 * @param len: 数据包长度
 * @return: 0-成功, -1-缓冲区满, -2-参数错误
 */
int canfd_shared_buffer_write(const canfd_packet_t* packet, uint16_t len)
{
    if (packet == NULL || len == 0 || len > sizeof(canfd_packet_t)) {
        return -2; // 参数错误
    }
    
    // 检查缓冲区是否有空间
    if (canfd_shared_buffer_get_available_space() == 0) {
        g_canfd_shared_buffer.lost_packets++;
        return -1; // 缓冲区满
    }
    
    uint32_t write_idx = g_canfd_shared_buffer.write_index;
    shared_buffer_item_t* item = (shared_buffer_item_t*)&g_canfd_shared_buffer.items[write_idx];
    
    // 写入数据
    item->valid = 0;  // 先标记为无效
    item->packet_len = len;
    memcpy((void*)&item->packet, packet, len);
    
    // 内存屏障确保数据写入完成
    __asm__ volatile("fence" ::: "memory");
    
    // 标记为有效
    item->valid = 1;
    
    // 更新写指针
    g_canfd_shared_buffer.write_index = (write_idx + 1) % SHARED_BUFFER_ITEM_COUNT;
    
    return 0; // 成功
}

/**
 * 从共享内存缓冲区读取CANFD数据包 (Core1调用)
 * @param packet: 输出缓冲区指针
 * @param len: 输出数据包长度指针
 * @return: 0-成功, -1-缓冲区空, -2-参数错误
 */
int canfd_shared_buffer_read(canfd_packet_t* packet, uint16_t* len)
{
    if (packet == NULL || len == NULL) {
        return -2; // 参数错误
    }
    
    uint32_t read_idx = g_canfd_shared_buffer.read_index;
    uint32_t write_idx = g_canfd_shared_buffer.write_index;
    
    // 检查缓冲区是否为空
    if (read_idx == write_idx) {
        return -1; // 缓冲区空
    }
    
    volatile shared_buffer_item_t* item = &g_canfd_shared_buffer.items[read_idx];
    
    // 检查数据是否有效
    if (item->valid == 0) {
        return -1; // 数据无效
    }
    
    // 读取数据
    *len = item->packet_len;
    memcpy(packet, (void*)&item->packet, *len);
    
    // 内存屏障确保数据读取完成
    __asm__ volatile("fence" ::: "memory");
    
    // 标记为已读取
    item->valid = 0;
    
    // 更新读指针
    g_canfd_shared_buffer.read_index = (read_idx + 1) % SHARED_BUFFER_ITEM_COUNT;
    
    return 0; // 成功
}

/**
 * 从CAN接收缓冲区转换为CANFD包
 * @param can_rx_buf: CAN接收缓冲区指针 (使用您现有的can_receive_buf_t结构)
 * @param packet: 输出CANFD包指针
 */
void convert_can_rx_to_canfd_packet(const void* can_rx_buf, canfd_packet_t* packet)
{
    // 根据您buffer_block.c中定义的can_receive_buf_t结构进行转换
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
    
    // 填充包头
    packet->header.timestamp = can_buf->cycle_time;  // 使用cycle_time作为时间戳
    packet->header.can_id = can_buf->id;
    packet->header.dlc = can_buf->dlc;
    packet->header.canfd_frame = can_buf->canfd_frame;
    packet->header.bitrate_switch = can_buf->bitrate_switch;
    packet->header.remote_frame = can_buf->remote_frame;
    packet->header.extend_id = can_buf->extend_id;
    packet->header.error_state = can_buf->error_state_indicator;
    packet->header.sequence_num = 0; // 可以后续添加序列号管理
    
    // 计算实际数据长度
    uint8_t data_len = 0;
    if (packet->header.dlc <= 8) {
        data_len = packet->header.dlc;
    } else {
        // CANFD数据长度编码
        static const uint8_t dlc_to_len[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 12, 16, 20, 24, 32, 48, 64};
        if (packet->header.dlc < 16) {
            data_len = dlc_to_len[packet->header.dlc];
        }
    }
    
    // 复制数据
    if (data_len > 0 && data_len <= MAX_CANFD_DATA_SIZE) {
        memcpy(packet->data, can_buf->data, data_len);
    }
    
    // 清零剩余数据
    if (data_len < MAX_CANFD_DATA_SIZE) {
        memset(&packet->data[data_len], 0, MAX_CANFD_DATA_SIZE - data_len);
    }
}

/**
 * Core0 CANFD数据处理函数
 * 这个函数可以在您的CAN中断或主循环中调用
 */
void canfd_core0_process_received_data(const void* can_rx_buf)
{
    canfd_packet_t packet;
    
    // 转换CAN数据到CANFD包格式
    convert_can_rx_to_canfd_packet(can_rx_buf, &packet);
    
    // 写入共享内存
    int result = canfd_shared_buffer_write(&packet, sizeof(canfd_packet_t));
    
    if (result != 0) {
        // 处理写入失败的情况
        g_canfd_shared_buffer.core0_status = result;
    }
}

/**
 * Core1 CANFD数据处理函数
 * 这个函数可以在Core1的主循环中调用
 */
int canfd_core1_get_data(canfd_packet_t* packet, uint16_t* len)
{
    return canfd_shared_buffer_read(packet, len);
}