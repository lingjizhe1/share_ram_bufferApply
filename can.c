#include "can.h"
#include <stdio.h>
#include <assert.h>
#include "board.h"
#include "hpm_sysctl_drv.h"
#include "hpm_mcan_drv.h"
#include "hpm_mcan_drv.h"
#include <string.h>
#include <assert.h>
#include "buffer_block.h"


#define CAN_PACKET_BUFFER_SIZE (128)
uint8_t can0_packet_buffer[CAN_PACKET_BUFFER_SIZE];
int can0_packet_buffer_len = 0;
mcan_rx_message_t can0_rx_msg;
mcan_tx_event_fifo_elem_t can0_tx_msg;

static uint32_t mcan_get_rxfifo0_base(MCAN_Type *ptr)
{
    uint32_t rxfifo0_buf_offset = MCAN_RXF0C_F0SA_GET(ptr->RXF0C) << 2;
    uint32_t fifo_addr_base = mcan_get_ram_base(ptr) + rxfifo0_buf_offset;
    return fifo_addr_base;
}

static uint32_t mcan_get_rxfifo1_base(MCAN_Type *ptr)
{
    uint32_t rxfifo1_buf_offset = MCAN_RXF1C_F1SA_GET(ptr->RXF1C) << 2;
    uint32_t fifo_addr_base = mcan_get_ram_base(ptr) + rxfifo1_buf_offset;
    return fifo_addr_base;
}


hpm_stat_t mcan_read_rxfifo_ex(MCAN_Type *ptr, uint32_t fifo_index, uint8_t *data, uint32_t *data_len)
{
    hpm_stat_t status = status_invalid_argument;

    do {
        uint32_t base_addr;
        uint32_t elem_index;
        uint32_t elem_size;
        uint32_t elem_size_option;
        if (fifo_index == 0) {
            uint32_t rxf0s = ptr->RXF0S;
            if (MCAN_RXF0S_F0FL_GET(rxf0s) == 0) {
                status = status_mcan_rxfifo_empty;
                break;
            }
            base_addr = mcan_get_rxfifo0_base(ptr);
            elem_size_option = MCAN_RXESC_F0DS_GET(ptr->RXESC);
            elem_index = MCAN_RXF0S_F0GI_GET(rxf0s);
        } else {
            uint32_t rxf1s = ptr->RXF1S;
            if (MCAN_RXF1S_F1FL_GET(rxf1s) == 0) {
                status = status_mcan_rxfifo_empty;
                break;
            }
            base_addr = mcan_get_rxfifo1_base(ptr);
            elem_size_option = MCAN_RXESC_F1DS_GET(ptr->RXESC);
            elem_index = MCAN_RXF1S_F1GI_GET(rxf1s);
        }


        if (elem_size_option < 5U) {
            elem_size = 8U + 4U * elem_size_option;
        } else {
            elem_size = 32U + (elem_size_option - 5U) * 16U;
        }
        elem_size += MCAN_MESSAGE_HEADER_SIZE_IN_BYTES;

        uint32_t elem_addr = base_addr + elem_size * elem_index;
        uint8_t dlc = (*((uint8_t *)elem_addr + 6)) & 0x0F;
        dlc = mcan_get_message_size_from_dlc(dlc) + 8;//add 8 bytes for header
        if(dlc > *data_len) {
            status = status_invalid_argument;
        } else {
            *data_len = dlc;
            memcpy(data, (uint8_t *)elem_addr, dlc);
            status = status_success;
        }
        if (fifo_index == 0) {
            ptr->RXF0A = elem_index;
        } else {
            ptr->RXF1A = elem_index;
        }
    } while (false);
    return status;
}


hpm_stat_t mcan_read_tx_evt_fifo_ex(MCAN_Type *ptr, uint8_t *data, uint32_t *data_len)
{
    hpm_stat_t status = status_invalid_argument;

    do {
        uint32_t txefs = ptr->TXEFS;

        if (MCAN_TXEFS_EFFL_GET(txefs) == 0U) {
            status = status_mcan_tx_evt_fifo_empty;
            break;
        }

        uint32_t base_addr = mcan_get_ram_base(ptr) + (MCAN_TXEFC_EFSA_GET(ptr->TXEFC) << MCAN_TXEFC_EFSA_SHIFT);
        uint32_t elem_size = sizeof(mcan_tx_event_fifo_elem_t);
        uint32_t elem_index = MCAN_TXEFS_EFGI_GET(txefs);

        uint32_t elem_addr = base_addr + elem_size * elem_index;
        if(*data_len < sizeof(mcan_tx_event_fifo_elem_t)) {
            status = status_invalid_argument;
        } else {
            memcpy(data, (uint8_t *)elem_addr, sizeof(mcan_tx_event_fifo_elem_t));
            *data_len = sizeof(mcan_tx_event_fifo_elem_t);
            status = status_success;
        }

        ptr->TXEFA = MCAN_TXEFA_EFAI_SET(elem_index);

        status = status_success;

    } while (false);

    return status;
}

extern buffer_block_t ram_buffer_block;

SDK_DECLARE_EXT_ISR_M(IRQn_MCAN0, board_can0_isr)
void board_can0_isr(void)
{
   uint32_t flags = mcan_get_interrupt_flags(HPM_MCAN0);
   /* New message is available in RXFIFO0 */
   if ((flags & MCAN_INT_RXFIFO0_NEW_MSG) != 0) {
        uint16_t buffer_len = 0;
        uint8_t* buffer = 0;
        buffer_len = 2 + 1 + 8 + sizeof(mcan_rx_message_t);
        buffer_block_item_sf_prepare_buffer(&ram_buffer_block, &buffer, &buffer_len);
        if(buffer != NULL) {
            uint8_t* mcan_rx_buffer = &buffer[11];
            uint16_t mcan_rx_buffer_len = sizeof(mcan_rx_message_t);
            if(mcan_read_rxfifo_ex(HPM_MCAN0, 0, mcan_rx_buffer, &mcan_rx_buffer_len) == status_success) {
                //TODO:handle buffer
                uint64_t timestamp = 0;
                uint16_t msg_len = 1 + 8 + sizeof(mcan_rx_message_t);
                buffer[0] = msg_len & 0xFF;
                buffer[1] = msg_len >> 8;
                buffer[2] = 0x00;
                memcpy(&buffer[3], &timestamp, 8);
                memcpy(&buffer[11], mcan_rx_buffer, mcan_rx_buffer_len);
                uint16_t buffer_used_len = 2 + 1 + 8 + mcan_rx_buffer_len;
                buffer_block_item_sf_take_buffer(&ram_buffer_block, buffer_used_len);
            }
        } else {
            //TODO: process buffer empty error
        }
   }
   /* New TX Event occurred */
   if ((flags & MCAN_INT_TX_EVT_FIFO_NEW_ENTRY) != 0) {
        uint16_t buffer_len = 0;
        uint8_t* buffer = 0;
        buffer_len = 2 + 1 + 8 + sizeof(mcan_tx_event_fifo_elem_t);
        buffer_block_item_sf_prepare_buffer(&ram_buffer_block, &buffer, &buffer_len);    
        if(buffer != NULL) {
            uint8_t* mcan_tx_buffer = &buffer[11];
            uint16_t mcan_tx_buffer_len = sizeof(mcan_tx_event_fifo_elem_t);
            if(mcan_read_tx_evt_fifo_ex(HPM_MCAN0, mcan_tx_buffer, &mcan_tx_buffer_len) == status_success) {
                //TODO:handle buffer
                uint64_t timestamp = 0;
                uint16_t msg_len = 1 + 8 + sizeof(mcan_tx_event_fifo_elem_t);
                buffer[0] = msg_len & 0xFF;
                buffer[1] = msg_len >> 8;
                buffer[2] = 0x00;
                memcpy(&buffer[3], &timestamp, 8);
                memcpy(&buffer[11], mcan_tx_buffer, mcan_tx_buffer_len);
                uint16_t buffer_used_len = 2 + 1 + 8 + mcan_tx_buffer_len;
                buffer_block_item_sf_take_buffer(&ram_buffer_block, buffer_used_len);
            }
        }
   }
   /* Error happened */
   if ((flags & MCAN_EVENT_ERROR) != 0) {
        //TODO: handle CAN error
   }
   if(flags & MCAN_INT_RXFIFO0_MSG_LOST) {
        //TODO: handle rx fifo0 msg lost
   }
   if(flags & MCAN_INT_TX_EVT_FIFO_EVT_LOST) {
        //TODO: handle tx event fifo event lost
   }
   mcan_clear_interrupt_flags(HPM_MCAN0, flags);
}

SDK_DECLARE_EXT_ISR_M(IRQn_MCAN1, board_can1_isr)
void board_can1_isr(void)
{
   uint32_t flags = mcan_get_interrupt_flags(HPM_MCAN1);
   /* New message is available in RXFIFO0 */
   if ((flags & MCAN_INT_RXFIFO0_NEW_MSG) != 0) {
       // mcan_read_rxfifo(HPM_MCAN1, 0, (mcan_rx_message_t *) &s_can_rx_buf);
   }
   /* New TX Event occurred */
   if ((flags & MCAN_INT_TX_EVT_FIFO_NEW_ENTRY) != 0) {
       // mcan_read_tx_evt_fifo(HPM_MCAN1, (mcan_tx_event_fifo_elem_t *) &s_can_tx_evt);
   }
   /* Error happened */
   if ((flags & MCAN_EVENT_ERROR) != 0) {

   }
   mcan_clear_interrupt_flags(HPM_MCAN1, flags);
}

SDK_DECLARE_EXT_ISR_M(IRQn_MCAN2, board_can2_isr)
void board_can2_isr(void)
{
   uint32_t flags = mcan_get_interrupt_flags(HPM_MCAN2);
   /* New message is available in RXFIFO0 */
   if ((flags & MCAN_INT_RXFIFO0_NEW_MSG) != 0) {
       // mcan_read_rxfifo(HPM_MCAN2, 0, (mcan_rx_message_t *) &s_can_rx_buf);
   }
   /* New TX Event occurred */
   if ((flags & MCAN_INT_TX_EVT_FIFO_NEW_ENTRY) != 0) {
       // mcan_read_tx_evt_fifo(HPM_MCAN2, (mcan_tx_event_fifo_elem_t *) &s_can_tx_evt);
   }
   /* Error happened */
   if ((flags & MCAN_EVENT_ERROR) != 0) {

   }
   mcan_clear_interrupt_flags(HPM_MCAN2, flags);
}

SDK_DECLARE_EXT_ISR_M(IRQn_MCAN3, board_can3_isr)
void board_can3_isr(void)
{
   uint32_t flags = mcan_get_interrupt_flags(HPM_MCAN3);
   /* New message is available in RXFIFO0 */
   if ((flags & MCAN_INT_RXFIFO0_NEW_MSG) != 0) {
       // mcan_read_rxfifo(HPM_MCAN3, 0, (mcan_rx_message_t *) &s_can_rx_buf);
   }
   /* New TX Event occurred */
   if ((flags & MCAN_INT_TX_EVT_FIFO_NEW_ENTRY) != 0) {
       // mcan_read_tx_evt_fifo(HPM_MCAN3, (mcan_tx_event_fifo_elem_t *) &s_can_tx_evt);
   }
   /* Error happened */
   if ((flags & MCAN_EVENT_ERROR) != 0) {

   }
   mcan_clear_interrupt_flags(HPM_MCAN3, flags);
}


SDK_DECLARE_EXT_ISR_M(IRQn_MCAN4, board_can4_isr)
void board_can4_isr(void)
{
   uint32_t flags = mcan_get_interrupt_flags(HPM_MCAN4);
   /* New message is available in RXFIFO0 */
   if ((flags & MCAN_INT_RXFIFO0_NEW_MSG) != 0) {
       // mcan_read_rxfifo(HPM_MCAN4, 0, (mcan_rx_message_t *) &s_can_rx_buf);
   }
   /* New TX Event occurred */
   if ((flags & MCAN_INT_TX_EVT_FIFO_NEW_ENTRY) != 0) {
       // mcan_read_tx_evt_fifo(HPM_MCAN4, (mcan_tx_event_fifo_elem_t *) &s_can_tx_evt);
   }
   /* Error happened */
   if ((flags & MCAN_EVENT_ERROR) != 0) {

   }
   mcan_clear_interrupt_flags(HPM_MCAN4, flags);
}


SDK_DECLARE_EXT_ISR_M(IRQn_MCAN5, board_can5_isr)
void board_can5_isr(void)
{
   uint32_t flags = mcan_get_interrupt_flags(HPM_MCAN5);
   /* New message is available in RXFIFO0 */
   if ((flags & MCAN_INT_RXFIFO0_NEW_MSG) != 0) {
       // mcan_read_rxfifo(HPM_MCAN5, 0, (mcan_rx_message_t *) &s_can_rx_buf);
   }
   /* New TX Event occurred */
   if ((flags & MCAN_INT_TX_EVT_FIFO_NEW_ENTRY) != 0) {
       // mcan_read_tx_evt_fifo(HPM_MCAN5, (mcan_tx_event_fifo_elem_t *) &s_can_tx_evt);
   }
   /* Error happened */
   if ((flags & MCAN_EVENT_ERROR) != 0) {

   }
   mcan_clear_interrupt_flags(HPM_MCAN5, flags);
}


SDK_DECLARE_EXT_ISR_M(IRQn_MCAN6, board_can6_isr)
void board_can6_isr(void)
{
   uint32_t flags = mcan_get_interrupt_flags(HPM_MCAN6);
   /* New message is available in RXFIFO0 */
   if ((flags & MCAN_INT_RXFIFO0_NEW_MSG) != 0) {
       // mcan_read_rxfifo(HPM_MCAN6, 0, (mcan_rx_message_t *) &s_can_rx_buf);
   }
   /* New TX Event occurred */
   if ((flags & MCAN_INT_TX_EVT_FIFO_NEW_ENTRY) != 0) {
       // mcan_read_tx_evt_fifo(HPM_MCAN6, (mcan_tx_event_fifo_elem_t *) &s_can_tx_evt);
   }
   /* Error happened */
   if ((flags & MCAN_EVENT_ERROR) != 0) {

   }
   mcan_clear_interrupt_flags(HPM_MCAN6, flags);
}

SDK_DECLARE_EXT_ISR_M(IRQn_MCAN7, board_can7_isr)
void board_can7_isr(void)
{
   uint32_t flags = mcan_get_interrupt_flags(HPM_MCAN7);
   /* New message is available in RXFIFO0 */
   if ((flags & MCAN_INT_RXFIFO0_NEW_MSG) != 0) {
       // mcan_read_rxfifo(HPM_MCAN7, 0, (mcan_rx_message_t *) &s_can_rx_buf);
   }
   /* New TX Event occurred */
   if ((flags & MCAN_INT_TX_EVT_FIFO_NEW_ENTRY) != 0) {
       // mcan_read_tx_evt_fifo(HPM_MCAN7, (mcan_tx_event_fifo_elem_t *) &s_can_tx_evt);
   }
   /* Error happened */
   if ((flags & MCAN_EVENT_ERROR) != 0) {

   }
   mcan_clear_interrupt_flags(HPM_MCAN7, flags);
}




