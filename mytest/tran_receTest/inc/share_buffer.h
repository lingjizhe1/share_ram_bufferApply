#ifndef __SHARE_BUFFER_H__
#define __SHARE_BUFFER_H__

#include <stdint.h>
#include <string.h>
#include <hpm_can_drv.h>



typedef struct 
{
    can_receive_buf_t* data;
    uint16_t len;
    uint16_t size;
}share_buffer_item_t;

typedef struct {
    share_buffer_item_t* items;
    uint16_t size;
    uint16_t wait;
    uint16_t max_wait;
    uint16_t head;
    uint16_t tail;
    uint16_t index;
}share_buffer_t;




void share_buffer_item_init(share_buffer_item_t* item, can_receive_buf_t* data, uint16_t size);
void share_buffer_init(share_buffer_t* block, share_buffer_item_t* items, uint16_t size);

#endif


