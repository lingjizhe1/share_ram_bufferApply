/*
 * Copyright (c) 2021 HPMicro
 *
 * SPDX-License-Identifier: BSD-3-Clause
 *
 */

#include <stdio.h>
#include "board.h"
#include "hpm_debug_console.h"
#include "share_ramTest.h"


#define LED_FLASH_PERIOD_IN_MS 300

// 定义共享变量（放在共享内存段中）

#if (BOARD_RUNNING_CORE == HPM_CORE0)
#include "share_ramTest.h"
#include "multicore_common.h"
#endif

#if (BOARD_RUNNING_CORE == HPM_CORE0)
int main(void)
{
    g_shared_memory.core0_flag = 2;
    
    int u;
    
    board_init();
    board_init_led_pins();
    multicore_release_cpu(HPM_CORE1, SEC_CORE_IMG_START);
    board_timer_create(LED_FLASH_PERIOD_IN_MS, board_led_toggle);
    printf("0core0_flag = %d\n",g_shared_memory.core0_flag);
    
    printf("hello world\n");
    while(1)
    {
        if(g_shared_memory.core1_flag == 0)
        {
            g_shared_memory.data_buffer[0] += 1;
            if(g_shared_memory.data_buffer[0] == 10)
            {
                g_shared_memory.core0_flag = 0;
                
            }
        }
    }
        
    return 0;
}
#else

int main(void)
{
    long long int i = 0;
    board_init_core1();
    
    while(1){
        if(g_shared_memory.core0_flag == 0)
        {
            
            g_shared_memory.core1_flag = 1;
            g_shared_memory.data_buffer[0] = 0;
            i++;
            g_shared_memory.core1_flag = 0;
        }
    }
    
}
#endif