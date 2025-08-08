#ifndef __BUFFER_BLOCK_H__
#define __BUFFER_BLOCK_H__

#include <stdint.h>
#include <string.h>

#define MAX_USB_BLOCK_ITEM_SIZE (4096 + 32)

#define SF_HEADER_SIZE (4)
#define FF_HEADER_SIZE (5)

typedef struct 
{
    uint8_t* data;
    uint16_t len;
    uint16_t size;
}buffer_block_item_t;

void buffer_block_item_init(buffer_block_item_t* item, uint8_t* data, uint16_t size);
void buffer_block_item_deinit(buffer_block_item_t* item);
void buffer_block_item_sf_prepare_buffer(buffer_block_item_t* item, uint8_t** pbuffer, uint16_t* len);
void buffer_block_item_sf_take_buffer(buffer_block_item_t* item, uint16_t len);

typedef struct {
    buffer_block_item_t* items;
    uint16_t size;
    uint16_t wait;
    uint16_t max_wait;
    uint16_t head;
    uint16_t tail;
    uint16_t index;
}buffer_block_t;

void buffer_block_init(buffer_block_t* block, buffer_block_item_t* items, uint16_t size);
void buffer_block_deinit(buffer_block_t* block);

void buffer_block_pop_item_buffer(buffer_block_t* block, uint8_t** pdata, uint16_t* plen);
//single frame buffer management
void buffer_block_prepare_buffer(buffer_block_t* block, uint8_t** pbuffer, uint16_t* plen)
void buffer_block_take_buffer(buffer_block_t* block, uint16_t len);
//multi frame buffer management
void buffer_block_put_big_data(buffer_block_t* block, uint8_t* data, uint16_t len);
#endif
