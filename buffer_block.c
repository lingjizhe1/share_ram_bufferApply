#include "buffer_block.h"


void buffer_block_item_init(buffer_block_item_t* item, uint8_t* data, uint16_t size)
{
    item->data = data;
    item->len = 0;
    item->size = size;
}
void buffer_block_item_deinit(buffer_block_item_t* item)
{
    item->data = 0;
    item->len = 0;
    item->size = 0;
}
void buffer_block_reset_sf_item(buffer_block_item_t* item)
{
    uint8_t* buffer = item->data;
    uint16_t sf_len = 2;
    buffer[0] = 0x00 | (sf_len & 0x0f);
    buffer[1] = sf_len >> 4;
    //message count
    buffer[2] = 0x00;
    buffer[3] = 0x00;
    item->len = 4;
}
void buffer_block_item_sf_prepare_buffer(buffer_block_item_t* item, uint8_t** pbuffer, uint16_t* plen)
{
    if((item->len + (*plen)) <= item->size)
    {
        *pbuffer = item->data + item->len;
    }
    else
    {
        *pbuffer = 0;
        *plen = 0;
    }
}
void buffer_block_item_sf_take_buffer(buffer_block_item_t* item, uint16_t len)
{
    uint8_t* buffer = item->data;
    uint16_t sf_len = item->len - 2 + len;
    item->len = item->len + len;
    buffer[0] = 0x00 | (sf_len & 0x0f);
    buffer[1] = sf_len >> 4;
    //message count
    uint16_t count = buffer[2] | (buffer[3] << 8);
    count++;
    buffer[2] = count & 0xFF;
    buffer[3] = count >> 8;
}

void buffer_block_init(buffer_block_t* block, buffer_block_item_t* items, uint16_t size)
{
    block->items = items;
    block->size = size;
    block->wait = 0;
    block->max_wait = block->size - 1;//留一个缓存item给USB驱动，用于处理USB驱动发送的帧，这个时候不能更改该item的buffer，否则会导致数据错乱
    block->head = 0;
    block->tail = 0;
    block->index = 0;
}
void buffer_block_deinit(buffer_block_t* block)
{
    block->items = 0;
    block->size = 0;
    block->wait = 0;
    block->max_wait = 0;
    block->head = 0;
    block->tail = 0;
    block->index = 0;
}
void buffer_block_pop_item_buffer(buffer_block_t* block, uint8_t** pdata, uint16_t* plen)
{
    if(block->wait == 0)
    {
        *pdata = 0;
        *plen = 0;
        return;
    }
    buffer_block_item_t* item = &block->items[block->head];
    block->head++;
    if(block->head == block->size)  
    {
        block->head = 0;
    }
    block->wait --;
    if(item->len == 0)
    {
        *pdata = 0;
        *plen = 0;
        return;
    }
    *pdata = item->data;
    *plen = item->len;
    item->len = 0;
}
// void buffer_block_next_item(buffer_block_t* block)
// {
//     if(block->wait < block->size)
//     {

//     }
//     block->index = block->tail;
//     block->tail++;
//     if(block->tail == block->size)
//     {
//         block->tail = 0;
//     }
// }

#define BUFFER_BLOCK_NEXT_ITEM(block) \
    block->index = block->tail; \
    buffer_block_reset_sf_item(&block->items[block->index]); \
    block->tail++; \
    if(block->tail == block->size) \
    { \
        block->tail = 0; \
    } \
    block->wait++; 

void buffer_block_prepare_buffer(buffer_block_t* block, uint8_t** pbuffer, uint16_t* plen)
{
    if(block->wait == 0)
    {
        BUFFER_BLOCK_NEXT_ITEM(block);
    }
    buffer_block_item_t* item = &block->items[block->index];
    buffer_block_item_sf_prepare_buffer(item, pbuffer, plen);
    if(*pbuffer == 0)
    {
        //current item can not assign enough space, try next item
        if(block->wait < block->max_wait)
        {
            BUFFER_BLOCK_NEXT_ITEM(block);
            item = &block->items[block->index];
            buffer_block_item_sf_prepare_buffer(item, pbuffer, plen);
            if(*pbuffer == 0)
            {
                //the new item can not assign enough space, please use big data function
                //TODO:error handle
                return;
            }
        }
        else
        {
            //beyond the max wait, error handle
            //TODO:error handle
            return;
        }
    }
}

void buffer_block_take_buffer(buffer_block_t* block, uint16_t len)
{
    buffer_block_item_t* item = &block->items[block->index];
    buffer_block_item_sf_take_buffer(item, len);
}


void buffer_block_put_big_data(buffer_block_t* block, uint8_t* data, uint16_t len)
{
    uint16_t ff_size = MAX_USB_BLOCK_ITEM_SIZE - FF_HEADER_SIZE;
    uint16_t sf_size = MAX_USB_BLOCK_ITEM_SIZE - SF_HEADER_SIZE;
    uint8_t* buffer_data = 0;
    uint16_t buffer_len = 0;
    buffer_block_item_t* item = 0;

    if(len <= sf_size)
    {
        //single frame process
        if(block->wait == 0)
        {
            BUFFER_BLOCK_NEXT_ITEM(block);
        }
        else
        {
            if(block->wait < block->max_wait)
            {
                BUFFER_BLOCK_NEXT_ITEM(block);
            }
            else
            {
                //no space to put big data, error handle
                //TODO:error handle
                return;
            }
        }
        buffer_block_item_t* item = &block->items[block->index];
        buffer_data = item->data;
        uint16_t sf_len = len + 2;
        buffer_data[0] = 0x00 | (sf_len & 0x0f);
        buffer_data[1] = sf_len >> 4;
        buffer_data[2] = 0x01;
        buffer_data[3] = 0x00;
        memcpy(buffer_data + 4, data, len);
        item->len = len + 4;
        return;
    }
    else if(len <= ff_size)
    {
        //just first frame, no need to split
        if(block->wait == 0)
        {
            BUFFER_BLOCK_NEXT_ITEM(block);
        }
        else
        {
            if(block->wait < block->max_wait)
            {
                BUFFER_BLOCK_NEXT_ITEM(block);
            }
            else
            {
                //no space to put big data, error handle
                //TODO:error handle
                return;
            }
        }
        buffer_block_item_t* item = &block->items[block->index];
        buffer_data = item->data;
        uint16_t ff_len = len + 2;
        buffer_data[0] = 0x10 | (ff_len & 0x0f);
        buffer_data[1] = ff_len >> 4;
        buffer_data[2] = ff_len >> 12;
        buffer_data[3] = 0x01;
        buffer_data[4] = 0x00;
        memcpy(buffer_data + 5, data, len);
        item->len = len + 5;
        return;
    }
    else 
    {
        //need to split
        uint8_t need_items = 1 + (len - ff_size + MAX_USB_BLOCK_ITEM_SIZE - 2) / (MAX_USB_BLOCK_ITEM_SIZE - 1);
        if(block->wait == 0)
        {
            if(need_items > block->max_wait)
            {
                //no space to put big data, error handle
                //TODO:error handle
                return;
            }
        }
        else
        {
            if((1 + block->wait + need_items) > block->max_wait)
            {
                //no space to put big data, error handle
                //TODO:error handle
                return;
            }
        }
        BUFFER_BLOCK_NEXT_ITEM(block);
        item = &block->items[block->index];
        buffer_data = item->data;
        uint16_t ff_len = len + 2;
        //first frame
        buffer_data[0] = 0x10 | (ff_len & 0x0f);
        buffer_data[1] = ff_len >> 4;
        buffer_data[2] = ff_len >> 12;
        buffer_data[3] = 0x01;
        buffer_data[4] = 0x00;
        memcpy(buffer_data + 5, data, ff_size);
        data += ff_size;
        len -= ff_size;
        uint8_t cf_sn = 1;
        while(len > 0)
        {
            BUFFER_BLOCK_NEXT_ITEM(block);
            item = &block->items[block->index];
            buffer_data = item->data;
            uint16_t cf_len = len > MAX_USB_BLOCK_ITEM_SIZE - 1 ? MAX_USB_BLOCK_ITEM_SIZE - 1 : len;
            buffer_data[0] = 0x20 | (cf_sn & 0x0f);
            memcpy(buffer_data + 1, data, cf_len);
            item->len = cf_len + 1;
            data += cf_len; 
            len -= cf_len;
            cf_sn++;
        }
        return;
    }
}



typedef union _can_rx_buf {
    uint32_t buffer[20];                        /**< CAN buffer size */
    struct {
        struct {
            uint32_t id: 29;                    /**< CAN ID */
            uint32_t : 1;
            uint32_t error_state_indicator: 1;  /**< Error state indicator */
        };
        struct {
            uint32_t dlc: 4;                   /**< Data length option */
            uint32_t bitrate_switch: 1;        /**< bitrate switch flag */
            uint32_t canfd_frame: 1;           /**< CANFD frame flag */
            uint32_t remote_frame: 1;          /**< Remote frame flag */
            uint32_t extend_id: 1;             /**< Extended ID flag */
            uint32_t : 4;
            uint32_t loopback_message: 1;      /**< Loopback message flag */
            uint32_t error_type: 3;            /**< Error type */
            uint32_t cycle_time: 16;           /**< Cycle time */
        };
        uint8_t data[];                        /**< Data pointer */
    };
} can_receive_buf_t;