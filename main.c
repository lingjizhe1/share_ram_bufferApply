/*
 * Copyright (c) 2024 HPMicro
 *
 * SPDX-License-Identifier: BSD-3-Clause
 *
 */

#include <stdio.h>
#include "board.h"
#include "hpm_debug_console.h"
#include "main.h"
#include "led.h"
#include "mchtmr.h"
#include "uds.h"
#include "can.h"
#include "winusb.h"
#include "usb_protocol.h"

#define LED_FLASH_PERIOD_IN_MS 1000


int __attribute((section(".ramfunc"))) MyFunc(void) {
    return 3;
}

/* sdram section */
#define BOARD_SDRAM_ADDRESS          (0x40000000UL)
#define BOARD_SDRAM_SIZE             (32 * SIZE_1MB)
#define BOARD_SDRAM_CS               FEMC_SDRAM_CS0
#define BOARD_SDRAM_PORT_SIZE        FEMC_SDRAM_PORT_SIZE_16_BITS
#define BOARD_SDRAM_COLUMN_ADDR_BITS FEMC_SDRAM_COLUMN_ADDR_9_BITS
#define BOARD_SDRAM_REFRESH_COUNT    (8192UL)
#define BOARD_SDRAM_REFRESH_IN_MS    (64UL)

#include "hpm_l1c_drv.h"

hpm_stat_t rw_comparison(uint32_t start, uint32_t size_in_byte)
{
    hpm_stat_t status = status_success;
    uint32_t i, delay = 0;

    printf("comparison test: from 0x%x to 0x%x\n", start, start+size_in_byte);
    for (i = 0; i < size_in_byte; i+=4)
    {
       *((uint32_t *)(start + i)) = (i << 24) | ((i + 1) << 16)
                                | ((i + 2) << 8) | ((i + 3));
    }
    
    if (l1c_dc_is_enabled()) {
        l1c_dc_writeback(start, size_in_byte);
        printf("d-cached enabled and flushed\n");
    } else {
        printf("d-cached disabled\n");
    }
    for (i = 0; i < size_in_byte; i+=4) {
       if(*((uint32_t *)(start + i)) != ((i << 24) | ((i + 1) << 16)
                                | ((i + 2) << 8) | ((i + 3))))
       {
            printf("[%x] data mismatch @ 0x%lx: %lx\n", delay, start + i, *(uint32_t *)(start + i));
            status = status_fail;
            break;
       }
    }

    printf("%s comparison %s\n", status == status_fail ? "!! " : "** ", status == status_fail ? "failed" : "succeeded");

    return status;
}


#include "usb_config.h"
extern void winusb_init(uint8_t busid, uint32_t reg_base);
#include "hpm_platform.h"
#include "hpm_ota.h"
#include "uds.h"
#include "hpm_gpio_drv.h"
#include "hpm_mchtmr_drv.h"


uint32_t mchtmr_freq = 0;
uint64_t mchtmr_count = 0;
uint64_t mchtmr_count_last = 0;
uint64_t mchtmr_count_diff = 0;
uint64_t mchtmr_ms_tick = 0;
uint32_t mchtmr_ms_count = 0;

#include "hpm_mchtmr_drv.h"
#include "hpm_mchtmr_regs.h"
#include "buffer_block.h"

#define RAM_BUFFER_BLOCK_SIZE (10)
buffer_block_t ram_buffer_block;
buffer_block_item_t ram_buffer_block_items[RAM_BUFFER_BLOCK_SIZE];
USB_MEM_ALIGNX uint8_t ram_buffer[RAM_BUFFER_BLOCK_SIZE][MAX_USB_BLOCK_ITEM_SIZE];

void ram_buffer_block_init(void)
{
    for(int i = 0; i < RAM_BUFFER_BLOCK_SIZE; i++)
    {
        buffer_block_item_init(&ram_buffer_block_items[i], &ram_buffer[i][0], MAX_USB_BLOCK_ITEM_SIZE);
    }
    buffer_block_init(&ram_buffer_block, ram_buffer_block_items, RAM_BUFFER_BLOCK_SIZE);
}

uint8_t* ram_buffer_temp = 0;
uint16_t ram_buffer_len_temp = 0;



#include "hpm_uart_drv.h"
#include "hpm_uart_lin.h"

#define TEST_MASTER_RECEIVE_ID               (0x30)
#define TEST_MASTER_RECEIVE_DATA_LENGTH      (8U)
#define TEST_MASTER_RECEIVE_ENHANCE_CHECKSUM (1)
#define TEST_MASTER_SEND_ID                  (0x31)
#define TEST_MASTER_SEND_DATA_LENGTH         (8U)
#define TEST_MASTER_SEND_ENHANCE_CHECKSUM    (1)

uart_lin_master_config_t uart_lin_config11 = {
    .ptr = HPM_UART11,
    .pin_ctrl = {
        .ptr = HPM_GPIO0,
        .baudrate = 19200U,
        .config_uart_pin = init_uart_pins,
        .config_uart_pin_as_gpio = init_uart_pin_as_gpio,
        .delay_us = board_delay_us,
        .tx_port = GPIO_DO_GPIOB,
        .tx_pin = 15,
    },
};

uart_lin_master_config_t uart_lin_config12 = {
    .ptr = HPM_UART12,
    .pin_ctrl = {
        .ptr = HPM_GPIO0,
        .baudrate = 19200U,
        .config_uart_pin = init_uart_pins,
        .config_uart_pin_as_gpio = init_uart_pin_as_gpio,
        .delay_us = board_delay_us,
        .tx_port = GPIO_DO_GPIOB,
        .tx_pin = 16,
    },
};

SDK_DECLARE_EXT_ISR_M(IRQn_UART11, uart11_isr)
void uart11_isr(void)
{
    volatile uint8_t irq_id = uart_get_irq_id(HPM_UART11);
    if (irq_id == uart_intr_id_tx_slot_avail) {
        //uart_lin_send_complete = true;
        uart_disable_irq(HPM_UART11, uart_intr_tx_slot_avail);
    }

    if (irq_id == uart_intr_id_rx_timeout) {
        //uart_lin_receive_complete = true;
        uart_disable_irq(HPM_UART11, uart_intr_rx_data_avail_or_timeout);
    }
}

SDK_DECLARE_EXT_ISR_M(IRQn_UART12, uart_isr12)
void uart_isr12(void)
{
    volatile uint8_t irq_id = uart_get_irq_id(HPM_UART12);
    if (irq_id == uart_intr_id_tx_slot_avail) {
        //uart_lin_send_complete = true;
        uart_disable_irq(HPM_UART12, uart_intr_tx_slot_avail);
    }

    if (irq_id == uart_intr_id_rx_timeout) {
        //uart_lin_receive_complete = true;
        uart_disable_irq(HPM_UART12, uart_intr_rx_data_avail_or_timeout);
    }
}


uint8_t receive_data[8];
void test_uart_lin_master_polling_transfer_ex(void)
{
    /* prepare send data  */
    uint8_t send_data[TEST_MASTER_SEND_DATA_LENGTH] = {0x55, 0x55, 0x55, 0x55, 0x55, 0x55, 0x55, 0x55};
    /* prepare receive data */
    uint8_t receive_data[TEST_MASTER_RECEIVE_DATA_LENGTH] = {0};

    printf("Test uart lin master polling transfer\n");

    ///* send */
    //uart_lin_config11.id = TEST_MASTER_SEND_ID;
    //uart_lin_config11.data.buff = send_data;
    //uart_lin_config11.data.length = TEST_MASTER_SEND_DATA_LENGTH;
    //uart_lin_config11.data.enhance_checksum = TEST_MASTER_SEND_ENHANCE_CHECKSUM;
    //if (uart_lin_success != hpm_uart_lin_master_send_frame(&uart_lin_config11)) {
    //    printf("uart lin master send frame failed\n");
    //}

    //uart_lin_config12.id = TEST_MASTER_SEND_ID;
    //uart_lin_config12.data.buff = send_data;
    //uart_lin_config12.data.length = TEST_MASTER_SEND_DATA_LENGTH;
    //uart_lin_config12.data.enhance_checksum = TEST_MASTER_SEND_ENHANCE_CHECKSUM;
    //if (uart_lin_success != hpm_uart_lin_master_send_frame(&uart_lin_config12)) {
    //    printf("uart lin master send frame failed\n");
    //}

    //uart_lin_config11.id = 0x06;
    //uart_lin_config11.data.buff = receive_data;
    //uart_lin_config11.data.length = 8;
    //uart_lin_config11.data.enhance_checksum = TEST_MASTER_SEND_ENHANCE_CHECKSUM;
    //if (uart_lin_success != hpm_uart_lin_master_receive_frame(&uart_lin_config11)) {
    //    printf("uart lin master rx 0x06 frame failed\n");
    //} else {
    //    printf("rx data: ");
    //    for(int i=0; i<uart_lin_config11.data.length;i++) {
    //        printf("%02X ", receive_data[i]);
    //    }
    //    printf("\n\r");
    //}


    uart_lin_config12.id = 0x08;
    uart_lin_config12.data.buff = receive_data;
    uart_lin_config12.data.length = 8;
    uart_lin_config12.data.enhance_checksum = TEST_MASTER_SEND_ENHANCE_CHECKSUM;
    if (uart_lin_success != hpm_uart_lin_master_receive_frame(&uart_lin_config12)) {
        printf("uart lin master rx 0x06 frame failed\n");
    } else {
        printf("rx data: ");
        for(int i=0; i<uart_lin_config12.data.length;i++) {
            printf("%02X ", receive_data[i]);
        }
        printf("\n\r");
    }

}

void lin_master_ctrl_pin_init(void)
{
    uint32_t pad_ctl = IOC_PAD_PAD_CTL_PE_SET(1) | IOC_PAD_PAD_CTL_PS_SET(0);
    //LIN1 MASTER EN PIN
    HPM_IOC->PAD[IOC_PAD_PB04].FUNC_CTL = IOC_PB04_FUNC_CTL_GPIO_B_04;
    HPM_IOC->PAD[IOC_PAD_PB04].PAD_CTL = pad_ctl;
    gpio_set_pin_output_with_initial(HPM_GPIO0, GPIO_DO_GPIOB, 4, 0);
    //LIN2 MASTER EN PIN
    HPM_IOC->PAD[IOC_PAD_PB06].FUNC_CTL = IOC_PB06_FUNC_CTL_GPIO_B_06;
    HPM_IOC->PAD[IOC_PAD_PB06].PAD_CTL = pad_ctl;
    gpio_set_pin_output_with_initial(HPM_GPIO0, GPIO_DO_GPIOB, 6, 0);
}

void lin1_master_pin_enable(uint8_t enable)
{
    gpio_write_pin(HPM_GPIO0, GPIO_DO_GPIOB, 4, enable);
}

void lin2_master_pin_enable(uint8_t enable)
{
    gpio_write_pin(HPM_GPIO0, GPIO_DO_GPIOB, 6, enable);
}

uint32_t board_init_adc_clock(void *ptr, bool clk_src_bus)  /* motor system should be use clk_adc_src_ahb0 */
{
    uint32_t freq = 0;

    if (ptr == (void *)HPM_ADC0) {
        clock_add_to_group(clock_adc0, 0);
        if (clk_src_bus) {
            /* Configure the ADC clock from AHB (@200MHz by default)*/
            clock_set_adc_source(clock_adc0, clk_adc_src_ahb0);
        } else {
            /* Configure the ADC clock from ANA (@200MHz by default)*/
            clock_set_adc_source(clock_adc0, clk_adc_src_ana0);
            clock_set_source_divider(clock_ana0, clk_src_pll1_clk0, 4U);
        }
        freq = clock_get_frequency(clock_adc0);
    } else if (ptr == (void *)HPM_ADC1) {
        clock_add_to_group(clock_adc1, 0);
        if (clk_src_bus) {
            /* Configure the ADC clock from AHB (@200MHz by default)*/
            clock_set_adc_source(clock_adc1, clk_adc_src_ahb0);
        } else {
            /* Configure the ADC clock from ANA (@200MHz by default)*/
            clock_set_adc_source(clock_adc1, clk_adc_src_ana1);
            clock_set_source_divider(clock_ana0, clk_src_pll1_clk0, 4U);
        }
        freq = clock_get_frequency(clock_adc1);
    } else if (ptr == (void *)HPM_ADC2) {
        clock_add_to_group(clock_adc2, 0);
        if (clk_src_bus) {
            /* Configure the ADC clock from AHB (@200MHz by default)*/
            clock_set_adc_source(clock_adc2, clk_adc_src_ahb0);
        } else {
            /* Configure the ADC clock from ANA (@200MHz by default)*/
            clock_set_adc_source(clock_adc2, clk_adc_src_ana2);
            clock_set_source_divider(clock_ana0, clk_src_pll1_clk0, 4U);
        }
        freq = clock_get_frequency(clock_adc2);
    } else if (ptr == (void *)HPM_ADC3) {
        clock_add_to_group(clock_adc3, 0);
        if (clk_src_bus) {
            /* Configure the ADC clock from AHB (@200MHz by default)*/
            clock_set_adc_source(clock_adc3, clk_adc_src_ahb0);
        } else {
            /* Configure the ADC clock from ANA (@200MHz by default)*/
            clock_set_adc_source(clock_adc3, clk_adc_src_ana3);
            clock_set_source_divider(clock_ana0, clk_src_pll1_clk0, 4U);
        }
        freq = clock_get_frequency(clock_adc3);
    } else {
        ;
    }

    return freq;
}
#include "hpm_adc16_drv.h"

SDK_DECLARE_EXT_ISR_M(IRQn_ADC0, isr_adc16)
void isr_adc16(void)
{
    uint32_t status;

    status = adc16_get_status_flags(HPM_ADC0);

    /* Clear status */
    adc16_clear_status_flags(HPM_ADC0, status);

    if (ADC16_INT_STS_SEQ_CVC_GET(status)) {
        /* Set flag to read memory data */
        //seq_complete_flag = 1;
    }

    if (ADC16_INT_STS_TRIG_CMPT_GET(status)) {
        /* Set flag to read memory data */
        //trig_complete_flag = 1;
    }

}


SDK_DECLARE_EXT_ISR_M(IRQn_ADC1, isr_adc16_adc1)
void isr_adc16_adc1(void)
{
    uint32_t status;

    status = adc16_get_status_flags(HPM_ADC1);

    /* Clear status */
    adc16_clear_status_flags(HPM_ADC1, status);

    if (ADC16_INT_STS_SEQ_CVC_GET(status)) {
        /* Set flag to read memory data */
        //seq_complete_flag = 1;
    }

    if (ADC16_INT_STS_TRIG_CMPT_GET(status)) {
        /* Set flag to read memory data */
        //trig_complete_flag = 1;
    }

}

hpm_stat_t init_common_config(adc16_conversion_mode_t conv_mode)
{
    adc16_config_t cfg;

    /* initialize an ADC instance */
    adc16_get_default_config(&cfg);

    cfg.res            = adc16_res_16_bits;
    cfg.conv_mode      = conv_mode;
    cfg.adc_clk_div    = adc16_clock_divider_4;
    cfg.sel_sync_ahb   = (clk_adc_src_ahb0 == clock_get_source(clock_adc0)) ? true : false;

    if (cfg.conv_mode == adc16_conv_mode_sequence ||
        cfg.conv_mode == adc16_conv_mode_preemption) {
        cfg.adc_ahb_en = true;
    }

    /* adc16 initialization */
    if (adc16_init(HPM_ADC0, &cfg) == status_success) {
        /* enable irq */
        intc_m_enable_irq_with_priority(IRQn_ADC0, 1);
        return status_success;
    } else {
        printf("%s initialization failed!\n", "ADC0");
        return status_fail;
    }
}


hpm_stat_t init_common_config1(adc16_conversion_mode_t conv_mode)
{
    adc16_config_t cfg;

    /* initialize an ADC instance */
    adc16_get_default_config(&cfg);

    cfg.res            = adc16_res_16_bits;
    cfg.conv_mode      = conv_mode;
    cfg.adc_clk_div    = adc16_clock_divider_4;
    cfg.sel_sync_ahb   = (clk_adc_src_ahb0 == clock_get_source(clock_adc1)) ? true : false;

    if (cfg.conv_mode == adc16_conv_mode_sequence ||
        cfg.conv_mode == adc16_conv_mode_preemption) {
        cfg.adc_ahb_en = true;
    }

    /* adc16 initialization */
    if (adc16_init(HPM_ADC1, &cfg) == status_success) {
        /* enable irq */
        intc_m_enable_irq_with_priority(IRQn_ADC1, 1);
        return status_success;
    } else {
        printf("%s initialization failed!\n", "ADC0");
        return status_fail;
    }
}



void init_period_config(void)
{
    adc16_channel_config_t ch_cfg;
    adc16_prd_config_t prd_cfg;

    /* get a default channel config */
    adc16_get_channel_default_config(&ch_cfg);

    /* initialize an ADC channel */
    ch_cfg.ch           = 0;
    ch_cfg.sample_cycle = 20;

    adc16_init_channel(HPM_ADC0, &ch_cfg);

    prd_cfg.ch           = 0;
    prd_cfg.prescale     = 22;    /* Set divider: 2^22 clocks */
    prd_cfg.period_count = 5;     /* 104.86ms when AHB clock at 200MHz is ADC clock source */

    adc16_set_prd_config(HPM_ADC0, &prd_cfg);
}

void init_period_config1(void)
{
    adc16_channel_config_t ch_cfg;
    adc16_prd_config_t prd_cfg;

    /* get a default channel config */
    adc16_get_channel_default_config(&ch_cfg);

    /* initialize an ADC channel */
    ch_cfg.ch           = 1;
    ch_cfg.sample_cycle = 20;

    adc16_init_channel(HPM_ADC0, &ch_cfg);

    prd_cfg.ch           = 1;
    prd_cfg.prescale     = 22;    /* Set divider: 2^22 clocks */
    prd_cfg.period_count = 5;     /* 104.86ms when AHB clock at 200MHz is ADC clock source */

    adc16_set_prd_config(HPM_ADC1, &prd_cfg);
}


void period_handler(void)
{
    uint16_t result;
    uint16_t vol;

    adc16_get_prd_result(HPM_ADC0, 0, &result);
    //printf("Period Mode - %s [channel %02d] - Result: %d\n", "ADC0", 0, result);
    vol = (uint32_t)result * 330 * 21 / 65535;
    printf("AI0 = %d\n", vol);

    adc16_get_prd_result(HPM_ADC1, 1, &result);
    //printf("Period Mode - %s [channel %02d] - Result: %d\n", "ADC1", 0, result);
    vol = (uint32_t)result * 330 * 21 / 65535;
    printf("AI1 = %d\n", vol);
}


void adio_init(void)
{
    uint32_t pad_ctl = IOC_PAD_PAD_CTL_PE_SET(1) | IOC_PAD_PAD_CTL_PS_SET(0);

    //DI0
    HPM_IOC->PAD[IOC_PAD_PD20].FUNC_CTL = IOC_PD20_FUNC_CTL_GPIO_D_20;
    HPM_IOC->PAD[IOC_PAD_PD20].PAD_CTL = pad_ctl;
    gpio_set_pin_input(HPM_GPIO0, GPIO_DI_GPIOD, 20);
    //DI1
    HPM_IOC->PAD[IOC_PAD_PD19].FUNC_CTL = IOC_PD19_FUNC_CTL_GPIO_D_19;
    HPM_IOC->PAD[IOC_PAD_PD19].PAD_CTL = pad_ctl;
    gpio_set_pin_input(HPM_GPIO0, GPIO_DI_GPIOD, 19);
    //DO0
    HPM_IOC->PAD[IOC_PAD_PD22].FUNC_CTL = IOC_PD22_FUNC_CTL_GPIO_D_22;
    HPM_IOC->PAD[IOC_PAD_PD22].PAD_CTL = pad_ctl;
    gpio_set_pin_output_with_initial(HPM_GPIO0, GPIO_DO_GPIOD, 22, 0);
    //DO1
    HPM_IOC->PAD[IOC_PAD_PD21].FUNC_CTL = IOC_PD21_FUNC_CTL_GPIO_D_21;
    HPM_IOC->PAD[IOC_PAD_PD21].PAD_CTL = pad_ctl;
    gpio_set_pin_output_with_initial(HPM_GPIO0, GPIO_DO_GPIOD, 21, 0);
    //AI0
    HPM_IOC->PAD[IOC_PAD_PF11].FUNC_CTL = IOC_PAD_FUNC_CTL_ANALOG_MASK;
    //AI1
    HPM_IOC->PAD[IOC_PAD_PF10].FUNC_CTL = IOC_PAD_FUNC_CTL_ANALOG_MASK;

    board_init_adc_clock(HPM_ADC0, true);
    board_init_adc_clock(HPM_ADC1, true);
    init_common_config(adc16_conv_mode_period);
    init_period_config();

    init_common_config1(adc16_conv_mode_period);
    init_period_config1();

}

uint8_t adio_get_di0_input(void)
{
    return gpio_read_pin(HPM_GPIO0, GPIO_DI_GPIOD, 20);
}

uint8_t adio_get_di1_input(void)
{
    return gpio_read_pin(HPM_GPIO0, GPIO_DI_GPIOD, 19);
}

void adio_set_do0_output(uint8_t set)
{
    gpio_write_pin(HPM_GPIO0, GPIO_DO_GPIOD, 22, set);
}

void adio_set_do1_output(uint8_t set)
{
    gpio_write_pin(HPM_GPIO0, GPIO_DO_GPIOD, 21, set);
}

uint8_t di0_input = 0;
uint8_t di1_input = 0;
void adio_test(void)
{
    //adio_set_do0_output(1);
    //adio_set_do1_output(1);
    //board_delay_ms(1000);
    //adio_set_do0_output(0);
    //adio_set_do1_output(0);
    //board_delay_ms(1000);
    while(true)
    {
        period_handler();
        di0_input = adio_get_di0_input();
        di1_input = adio_get_di1_input();
        printf("DI0 = %d, DI1 = %d\n", di0_input, di1_input);
        board_delay_ms(1000);
    }
    

}

int main(void)
{
    board_init();
    rw_comparison(BOARD_SDRAM_ADDRESS, BOARD_SDRAM_SIZE);
    hpm_platform_flash_init();
    printf("app mode!\r\n");
    hpm_ota_init();
    uds_init();

    board_init_usb((USB_Type *)CONFIG_HPM_USBD_BASE);
    intc_set_irq_priority(CONFIG_HPM_USBD_IRQn, 1);
    winusb_init(0, CONFIG_HPM_USBD_BASE);

    if(hpm_ota_get_nowrunning_appindex() == HPM_APP1)
    {
        printf("app1 running\r\n");
    }
    else
    {
        printf("app2 running\r\n");
    }

    ram_buffer_block_init();

    adio_init();
    adio_test();

    lin_master_ctrl_pin_init();
    lin1_master_pin_enable(1);
    lin2_master_pin_enable(1);
    //lin1_master_pin_enable(0);
    //lin2_master_pin_enable(0);

    board_init_uart(HPM_UART11);
    board_init_uart(HPM_UART12);
    uart_config_t config = {0};
    uart_default_config(HPM_UART11, &config);
    config.src_freq_in_hz = clock_get_frequency(clock_uart11);
    config.baudrate = 19200U;
    /* config rx fifo level to avoid to generate interrupt before receive all lin frame data */
    config.rx_fifo_level = uart_rx_fifo_trg_gt_three_quarters;
    if (status_success != uart_init(HPM_UART11, &config)) {
        printf("failed to initialize uart\n");
    }

    uart_default_config(HPM_UART12, &config);
    config.src_freq_in_hz = clock_get_frequency(clock_uart12);
    config.baudrate = 19200U;
    /* config rx fifo level to avoid to generate interrupt before receive all lin frame data */
    config.rx_fifo_level = uart_rx_fifo_trg_gt_three_quarters;
    if (status_success != uart_init(HPM_UART12, &config)) {
        printf("failed to initialize uart\n");
    }
    while(1)
    {
        test_uart_lin_master_polling_transfer_ex();
        board_delay_ms(10);
    }



    mchtmr_freq = clock_get_frequency(clock_mchtmr0);
    printf("mchtmr_freq = %d\n", mchtmr_freq);
    mchtmr_count_last = mchtmr_get_count(HPM_MCHTMR);
    mchtmr_ms_tick =  mchtmr_freq / 1000;
    while(1)
    {
        mchtmr_count = mchtmr_get_count(HPM_MCHTMR);
        mchtmr_count_diff = mchtmr_count - mchtmr_count_last;
        if(mchtmr_count_diff >= mchtmr_ms_tick)
        {
            mchtmr_count_last = mchtmr_count;
            mchtmr_ms_count++;
            if(mchtmr_ms_count == 1000)
            {
                STATUS_LED_ON;
                LED1_R_ON;
                LED1_G_ON;
                LED2_R_ON;
                LED2_G_ON;
                LED3_R_ON;
                LED3_G_ON;
                LED4_R_ON;
                LED4_G_ON;
                LED5_R_ON;
                LED5_G_ON;
                LED6_R_ON;
                LED6_G_ON;
                LED7_R_ON;
                LED7_G_ON;
                LED8_R_ON;
                LED8_G_ON;
                LED9_R_ON;
                LED9_G_ON;
                LED10_R_ON;
                LED10_G_ON;
                LED11_R_ON;
                LED11_G_ON;
            }
            else if(mchtmr_ms_count == 2000)
            {
                STATUS_LED_OFF;
                LED1_R_OFF;
                LED1_G_OFF;
                LED2_R_OFF;
                LED2_G_OFF;
                LED3_R_OFF;
                LED3_G_OFF;
                LED4_R_OFF;
                LED4_G_OFF;
                LED5_R_OFF;
                LED5_G_OFF;
                LED6_R_OFF;
                LED6_G_OFF;
                LED7_R_OFF;
                LED7_G_OFF;
                LED8_R_OFF;
                LED8_G_OFF;
                LED9_R_OFF;
                LED9_G_OFF;
                LED10_R_OFF;
                LED10_G_OFF;
                LED11_R_OFF;
                LED11_G_OFF;
                mchtmr_ms_count = 0;
            }
            disable_irq_from_intc();
            //TODO:test ram buffer block
            buffer_block_pop_item_buffer(&ram_buffer_block, &ram_buffer_temp, &ram_buffer_len_temp);
            enable_irq_from_intc();
            if(ram_buffer_temp != NULL)
            {
                printf("ram_buffer_len = %d\n", ram_buffer_len_temp);
                usbd_ep_start_write(0, WINUSB_IN_EP, ram_buffer_temp, ram_buffer_len_temp); 
            }
        }
    }

    while(1) {
        //myRet = MyFunc();
        //board_delay_ms(1000);
        //printf("myRet = %d\n", myRet);
    }
    return 0;
}
