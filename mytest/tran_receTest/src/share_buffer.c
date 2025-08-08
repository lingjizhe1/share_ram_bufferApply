#include "share_buffer.h"


/* 需要把can缓冲区数据直接写道共享内存中*/








void share_buffer_item_init(share_buffer_item_t* item, can_receive_buf_t* data, uint16_t size)
{
    item->data = data;
    item->len = 0;
    item->size = size;
}

void share_buffer_init(share_buffer_t* block, share_buffer_item_t* items, uint16_t size)
{
    block->items = items;
    block->size = size;
    block->wait = 0;
    block->max_wait = block->size - 1;
    block->head = 0;
    block->tail = 0;
    block->index = 0;
}


