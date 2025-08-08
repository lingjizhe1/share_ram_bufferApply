
Output/Debug/Exe/demo.elf:     file format elf32-littleriscv


Disassembly of section .init._start:

80003000 <_start>:
#define L(label) .L_start_##label

START_FUNC _start
        .option push
        .option norelax
        lui     gp,     %hi(__global_pointer$)
80003000:	8000e1b7          	lui	gp,0x8000e
        addi    gp, gp, %lo(__global_pointer$)
80003004:	e8018193          	add	gp,gp,-384 # 8000de80 <__global_pointer$>
        lui     tp,     %hi(__thread_pointer$)
80003008:	01081237          	lui	tp,0x1081
        addi    tp, tp, %lo(__thread_pointer$)
8000300c:	80020213          	add	tp,tp,-2048 # 1080800 <__thread_pointer$>
        .option pop

        csrw    mstatus, zero
80003010:	30001073          	csrw	mstatus,zero
        csrw    mcause, zero
80003014:	34201073          	csrw	mcause,zero
    /* Initialize FCSR */
    fscsr zero
#endif

    /* Enable LMM1 clock */
    la t0, 0xF4000800
80003018:	f40012b7          	lui	t0,0xf4001
8000301c:	80028293          	add	t0,t0,-2048 # f4000800 <__AHB_SRAM_segment_end__+0x3cf8800>
    lw t1, 0(t0)
80003020:	0002a303          	lw	t1,0(t0)
    ori t1, t1, 0x80
80003024:	08036313          	or	t1,t1,128
    sw t1, 0(t0)
80003028:	0062a023          	sw	t1,0(t0)

8000302c <.Lpcrel_hi0>:

#ifdef INIT_EXT_RAM_FOR_DATA
    la t0, _stack_safe
8000302c:	000c02b7          	lui	t0,0xc0
80003030:	00028293          	mv	t0,t0
    mv sp, t0
80003034:	8116                	mv	sp,t0
    call _init_ext_ram
80003036:	7cf0f0ef          	jal	80013004 <_init_ext_ram>
#endif

        lui     t0,     %hi(__stack_end__)
8000303a:	000c02b7          	lui	t0,0xc0
        addi    sp, t0, %lo(__stack_end__)
8000303e:	00028113          	mv	sp,t0

#ifdef CONFIG_NOT_ENABLE_ICACHE
        call    l1c_ic_disable
#else
        call    l1c_ic_enable
80003042:	51c0c0ef          	jal	8000f55e <l1c_ic_enable>
#endif
#ifdef CONFIG_NOT_ENABLE_DCACHE
        call    l1c_dc_invalidate_all
        call    l1c_dc_disable
#else
        call    l1c_dc_enable
80003046:	4e40c0ef          	jal	8000f52a <l1c_dc_enable>
        call    l1c_dc_invalidate_all
8000304a:	78c0f0ef          	jal	800127d6 <l1c_dc_invalidate_all>

#ifndef __NO_SYSTEM_INIT
        //
        // Call _init
        //
        call    _init
8000304e:	3880f0ef          	jal	800123d6 <_init>

80003052 <.Lpcrel_hi1>:
        // Call linker init functions which in turn performs the following:
        // * Perform segment init
        // * Perform heap init (if used)
        // * Call constructors of global Objects (if any exist)
        //
        la      s0, __SEGGER_init_table__       // Set table pointer to start of initialization table
80003052:	80016437          	lui	s0,0x80016
80003056:	1c440413          	add	s0,s0,452 # 800161c4 <.L155+0x2>

8000305a <.L_start_RunInit>:
L(RunInit):
        lw      a0, (s0)                        // Get next initialization function from table
8000305a:	4008                	lw	a0,0(s0)
        add     s0, s0, 4                       // Increment table pointer to point to function arguments
8000305c:	0411                	add	s0,s0,4
        jalr    a0                              // Call initialization function
8000305e:	9502                	jalr	a0
        j       L(RunInit)
80003060:	bfed                	j	8000305a <.L_start_RunInit>

80003062 <__SEGGER_init_done>:
        // Time to call main(), the application entry point.
        //

#ifndef NO_CLEANUP_AT_START
    /* clean up */
    call _clean_up
80003062:	2b00f0ef          	jal	80012312 <_clean_up>

80003066 <.Lpcrel_hi2>:
    #define HANDLER_S_TRAP irq_handler_s_trap
#endif

#if !defined(USE_NONVECTOR_MODE) || (USE_NONVECTOR_MODE == 0)
    /* Initial machine trap-vector Base */
    la t0, __vector_table
80003066:	000002b7          	lui	t0,0x0
8000306a:	00028293          	mv	t0,t0
    csrw mtvec, t0
8000306e:	30529073          	csrw	mtvec,t0

    /* Enable vectored external PLIC interrupt */
    csrsi CSR_MMISC_CTL, 2
80003072:	7d016073          	csrs	0x7d0,2

80003076 <start>:
        //
        // In a real embedded application ("Free-standing environment"),
        // main() does not get any arguments,
        // which means it is not necessary to init a0 and a1.
        //
        call    APP_ENTRY_POINT
80003076:	3480f0ef          	jal	800123be <reset_handler>
        tail    exit
8000307a:	a009                	j	8000307c <exit>

8000307c <exit>:
MARK_FUNC exit
        //
        // In a free-standing environment, if returned from application:
        // Loop forever.
        //
        j       .
8000307c:	a001                	j	8000307c <exit>
        la      a1, args
        call    debug_getargs
        li      a0, ARGSSPACE
        la      a1, args
#else
        li      a0, 0
8000307e:	4501                	li	a0,0
        li      a1, 0
80003080:	4581                	li	a1,0
#endif

        call    APP_ENTRY_POINT
80003082:	33c0f0ef          	jal	800123be <reset_handler>
        tail    exit
80003086:	bfdd                	j	8000307c <exit>

Disassembly of section .text.can_clear_tx_rx_flags:

8000dfe6 <can_clear_tx_rx_flags>:
 * @brief Clear CAN TX/RX flags
 * @param [in] base CAN base address
 * @param [in] flags CAN TX/RX interrupt flags
 */
static inline void can_clear_tx_rx_flags(CAN_Type *base, uint8_t flags)
{
8000dfe6:	1141                	add	sp,sp,-16
8000dfe8:	c62a                	sw	a0,12(sp)
8000dfea:	87ae                	mv	a5,a1
8000dfec:	00f105a3          	sb	a5,11(sp)
    base->RTIF = flags;
8000dff0:	47b2                	lw	a5,12(sp)
8000dff2:	00b14703          	lbu	a4,11(sp)
8000dff6:	0ae782a3          	sb	a4,165(a5)
}
8000dffa:	0001                	nop
8000dffc:	0141                	add	sp,sp,16
8000dffe:	8082                	ret

Disassembly of section .text.can_clear_error_interrupt_flags:

8000e4ea <can_clear_error_interrupt_flags>:
 * @brief Get CAN clear interrupt flags
 * @param [in] base CAN base address
 * @param [in] flags CAN error interrupt flags
 */
static inline void can_clear_error_interrupt_flags(CAN_Type *base, uint8_t flags)
{
8000e4ea:	1141                	add	sp,sp,-16
8000e4ec:	c62a                	sw	a0,12(sp)
8000e4ee:	87ae                	mv	a5,a1
8000e4f0:	00f105a3          	sb	a5,11(sp)
    flags &= (uint8_t)~(CAN_ERRINT_EPIE_MASK | CAN_ERRINT_ALIE_MASK | CAN_ERRINT_BEIE_MASK);
8000e4f4:	00b14783          	lbu	a5,11(sp)
8000e4f8:	fd57f793          	and	a5,a5,-43
8000e4fc:	00f105a3          	sb	a5,11(sp)
    base->ERRINT |= flags;
8000e500:	47b2                	lw	a5,12(sp)
8000e502:	0a67c783          	lbu	a5,166(a5)
8000e506:	0ff7f793          	zext.b	a5,a5
8000e50a:	00b14703          	lbu	a4,11(sp)
8000e50e:	8fd9                	or	a5,a5,a4
8000e510:	0ff7f713          	zext.b	a4,a5
8000e514:	47b2                	lw	a5,12(sp)
8000e516:	0ae78323          	sb	a4,166(a5)
}
8000e51a:	0001                	nop
8000e51c:	0141                	add	sp,sp,16
8000e51e:	8082                	ret

Disassembly of section .text.main:

8000e53e <main>:




int main(void)
{
8000e53e:	1141                	add	sp,sp,-16
8000e540:	c606                	sw	ra,12(sp)
   
    
   
    
    board_init();
8000e542:	09d040ef          	jal	80012dde <board_init>
    board_init_led_pins();
8000e546:	0ff040ef          	jal	80012e44 <board_init_led_pins>
    multicore_release_cpu(HPM_CORE1, SEC_CORE_IMG_START);
8000e54a:	4581                	li	a1,0
8000e54c:	4505                	li	a0,1
8000e54e:	2635                	jal	8000e87a <multicore_release_cpu>
    board_timer_create(LED_FLASH_PERIOD_IN_MS, board_led_toggle);
8000e550:	800137b7          	lui	a5,0x80013
8000e554:	e8a78593          	add	a1,a5,-374 # 80012e8a <board_led_toggle>
8000e558:	12c00513          	li	a0,300
8000e55c:	2e4010ef          	jal	8000f840 <board_timer_create>
   
    

    ram_buffer_block_init();
8000e560:	1a9030ef          	jal	80011f08 <ram_buffer_block_init>

    board_can_loopback_test_in_interrupt_mode();
8000e564:	353030ef          	jal	800120b6 <board_can_loopback_test_in_interrupt_mode>
    
    printf("hello world\n");
8000e568:	8000f7b7          	lui	a5,0x8000f
8000e56c:	86c78513          	add	a0,a5,-1940 # 8000e86c <.LC12>
8000e570:	0d9030ef          	jal	80011e48 <printf>

        
    return 0;
8000e574:	4781                	li	a5,0
}
8000e576:	853e                	mv	a0,a5
8000e578:	40b2                	lw	ra,12(sp)
8000e57a:	0141                	add	sp,sp,16
8000e57c:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_SIGNAL_SIG_DFL:

8000e57e <__SEGGER_RTL_SIGNAL_SIG_DFL>:
8000e57e:	8082                	ret

Disassembly of section .text.share_buffer_init:

8000e58a <share_buffer_init>:
    item->len = 0;
    item->size = size;
}

void share_buffer_init(share_buffer_t* block, share_buffer_item_t* items, uint16_t size)
{
8000e58a:	1141                	add	sp,sp,-16
8000e58c:	c62a                	sw	a0,12(sp)
8000e58e:	c42e                	sw	a1,8(sp)
8000e590:	87b2                	mv	a5,a2
8000e592:	00f11323          	sh	a5,6(sp)
    block->items = items;
8000e596:	47b2                	lw	a5,12(sp)
8000e598:	4722                	lw	a4,8(sp)
8000e59a:	c398                	sw	a4,0(a5)
    block->size = size;
8000e59c:	47b2                	lw	a5,12(sp)
8000e59e:	00615703          	lhu	a4,6(sp)
8000e5a2:	00e79223          	sh	a4,4(a5)
    block->wait = 0;
8000e5a6:	47b2                	lw	a5,12(sp)
8000e5a8:	00079323          	sh	zero,6(a5)
    block->max_wait = block->size - 1;
8000e5ac:	47b2                	lw	a5,12(sp)
8000e5ae:	0047d783          	lhu	a5,4(a5)
8000e5b2:	17fd                	add	a5,a5,-1
8000e5b4:	01079713          	sll	a4,a5,0x10
8000e5b8:	8341                	srl	a4,a4,0x10
8000e5ba:	47b2                	lw	a5,12(sp)
8000e5bc:	00e79423          	sh	a4,8(a5)
    block->head = 0;
8000e5c0:	47b2                	lw	a5,12(sp)
8000e5c2:	00079523          	sh	zero,10(a5)
    block->tail = 0;
8000e5c6:	47b2                	lw	a5,12(sp)
8000e5c8:	00079623          	sh	zero,12(a5)
    block->index = 0;
8000e5cc:	47b2                	lw	a5,12(sp)
8000e5ce:	00079723          	sh	zero,14(a5)
}
8000e5d2:	0001                	nop
8000e5d4:	0141                	add	sp,sp,16
8000e5d6:	8082                	ret

Disassembly of section .text.sysctl_release_cpu:

8000e5da <sysctl_release_cpu>:
 *
 * @param[in] ptr SYSCTL_Type base address
 * @param[in] cpu_index CPU index
 */
static inline void sysctl_release_cpu(SYSCTL_Type *ptr, uint8_t cpu_index)
{
8000e5da:	1141                	add	sp,sp,-16
8000e5dc:	c62a                	sw	a0,12(sp)
8000e5de:	87ae                	mv	a5,a1
8000e5e0:	00f105a3          	sb	a5,11(sp)
    ptr->CPU[cpu_index].LP &= ~SYSCTL_CPU_LP_HALT_MASK;
8000e5e4:	00b14783          	lbu	a5,11(sp)
8000e5e8:	4732                	lw	a4,12(sp)
8000e5ea:	07a9                	add	a5,a5,10
8000e5ec:	07aa                	sll	a5,a5,0xa
8000e5ee:	97ba                	add	a5,a5,a4
8000e5f0:	4394                	lw	a3,0(a5)
8000e5f2:	00b14783          	lbu	a5,11(sp)
8000e5f6:	7741                	lui	a4,0xffff0
8000e5f8:	177d                	add	a4,a4,-1 # fffeffff <__APB_SRAM_segment_end__+0xbefdfff>
8000e5fa:	8f75                	and	a4,a4,a3
8000e5fc:	46b2                	lw	a3,12(sp)
8000e5fe:	07a9                	add	a5,a5,10
8000e600:	07aa                	sll	a5,a5,0xa
8000e602:	97b6                	add	a5,a5,a3
8000e604:	c398                	sw	a4,0(a5)
}
8000e606:	0001                	nop
8000e608:	0141                	add	sp,sp,16
8000e60a:	8082                	ret

Disassembly of section .text.sysctl_is_cpu_released:

8000e646 <sysctl_is_cpu_released>:
 * @param[in] cpu_index CPU index
 * @retval true CPU is released
 * @retval false CPU is on-hold
 */
static inline bool sysctl_is_cpu_released(SYSCTL_Type *ptr, uint8_t cpu_index)
{
8000e646:	1141                	add	sp,sp,-16
8000e648:	c62a                	sw	a0,12(sp)
8000e64a:	87ae                	mv	a5,a1
8000e64c:	00f105a3          	sb	a5,11(sp)
    return ((ptr->CPU[cpu_index].LP & SYSCTL_CPU_LP_HALT_MASK) == 0U);
8000e650:	00b14783          	lbu	a5,11(sp)
8000e654:	4732                	lw	a4,12(sp)
8000e656:	07a9                	add	a5,a5,10
8000e658:	07aa                	sll	a5,a5,0xa
8000e65a:	97ba                	add	a5,a5,a4
8000e65c:	4398                	lw	a4,0(a5)
8000e65e:	67c1                	lui	a5,0x10
8000e660:	8ff9                	and	a5,a5,a4
8000e662:	0017b793          	seqz	a5,a5
8000e666:	0ff7f793          	zext.b	a5,a5
}
8000e66a:	853e                	mv	a0,a5
8000e66c:	0141                	add	sp,sp,16
8000e66e:	8082                	ret

Disassembly of section .text.multicore_release_cpu:

8000e87a <multicore_release_cpu>:
#include "multicore_common.h"

ATTR_PLACE_AT_NONCACHEABLE static sdp_dma_ctx_t s_dma_ctx;

void multicore_release_cpu(uint8_t cpu_id, uint32_t start_addr)
{
8000e87a:	7139                	add	sp,sp,-64
8000e87c:	de06                	sw	ra,60(sp)
8000e87e:	87aa                	mv	a5,a0
8000e880:	c42e                	sw	a1,8(sp)
8000e882:	00f107a3          	sb	a5,15(sp)
    sdp_dma_ctx_t *p_sdp_ctx = (sdp_dma_ctx_t *) core_local_mem_to_sys_address(HPM_CORE0, (uint32_t) &s_dma_ctx);
8000e886:	40c007b7          	lui	a5,0x40c00
8000e88a:	00078793          	mv	a5,a5
8000e88e:	85be                	mv	a1,a5
8000e890:	4501                	li	a0,0
8000e892:	1f5030ef          	jal	80012286 <core_local_mem_to_sys_address>
8000e896:	87aa                	mv	a5,a0
8000e898:	d63e                	sw	a5,44(sp)
    uint32_t sec_core_app_sys_addr = core_local_mem_to_sys_address(cpu_id, (uint32_t)start_addr);
8000e89a:	00f14783          	lbu	a5,15(sp)
8000e89e:	45a2                	lw	a1,8(sp)
8000e8a0:	853e                	mv	a0,a5
8000e8a2:	1e5030ef          	jal	80012286 <core_local_mem_to_sys_address>
8000e8a6:	d42a                	sw	a0,40(sp)
    uint32_t sec_core_img_sys_addr = core_local_mem_to_sys_address(0, (uint32_t)sec_core_img);
8000e8a8:	800037b7          	lui	a5,0x80003
8000e8ac:	14478793          	add	a5,a5,324 # 80003144 <sec_core_img>
8000e8b0:	85be                	mv	a1,a5
8000e8b2:	4501                	li	a0,0
8000e8b4:	1d3030ef          	jal	80012286 <core_local_mem_to_sys_address>
8000e8b8:	d22a                	sw	a0,36(sp)
    uint32_t aligned_start;
    uint32_t aligned_end;
    uint32_t aligned_size;

    if (!sysctl_is_cpu_released(HPM_SYSCTL, cpu_id)) {
8000e8ba:	00f14783          	lbu	a5,15(sp)
8000e8be:	85be                	mv	a1,a5
8000e8c0:	f4000537          	lui	a0,0xf4000
8000e8c4:	3349                	jal	8000e646 <sysctl_is_cpu_released>
8000e8c6:	87aa                	mv	a5,a0
8000e8c8:	0017c793          	xor	a5,a5,1
8000e8cc:	0ff7f793          	zext.b	a5,a5
8000e8d0:	c3dd                	beqz	a5,8000e976 <.L20>
        printf("\nCopying secondary core image to destination memory: %#x\n", sec_core_img_sys_addr);
8000e8d2:	5592                	lw	a1,36(sp)
8000e8d4:	12c18513          	add	a0,gp,300 # 8000dfac <.LC0>
8000e8d8:	570030ef          	jal	80011e48 <printf>
        clock_add_to_group(clock_sdp, 0);
8000e8dc:	4581                	li	a1,0
8000e8de:	010e07b7          	lui	a5,0x10e0
8000e8e2:	60078513          	add	a0,a5,1536 # 10e0600 <__thread_pointer$+0x5fe00>
8000e8e6:	385000ef          	jal	8000f46a <clock_add_to_group>
        rom_sdp_memcpy(p_sdp_ctx, (void *)sec_core_app_sys_addr, (void *)sec_core_img_sys_addr, sec_core_img_size);
8000e8ea:	5722                	lw	a4,40(sp)
8000e8ec:	5612                	lw	a2,36(sp)
8000e8ee:	800037b7          	lui	a5,0x80003
8000e8f2:	1407a783          	lw	a5,320(a5) # 80003140 <sec_core_img_size>
8000e8f6:	86be                	mv	a3,a5
8000e8f8:	85ba                	mv	a1,a4
8000e8fa:	5532                	lw	a0,44(sp)
8000e8fc:	1eb030ef          	jal	800122e6 <rom_sdp_memcpy>

8000e900 <.LBB18>:
#endif

/* get cache control register value */
ATTR_ALWAYS_INLINE static inline uint32_t l1c_get_control(void)
{
    return read_csr(CSR_MCACHE_CTL);
8000e900:	7ca027f3          	csrr	a5,0x7ca
8000e904:	ca3e                	sw	a5,20(sp)
8000e906:	47d2                	lw	a5,20(sp)

8000e908 <.LBE22>:
8000e908:	0001                	nop

8000e90a <.LBE20>:
    return l1c_get_control() & HPM_MCACHE_CTL_DC_EN_MASK;
}

ATTR_ALWAYS_INLINE static inline bool l1c_ic_is_enabled(void)
{
    return l1c_get_control() & HPM_MCACHE_CTL_IC_EN_MASK;
8000e90a:	8b85                	and	a5,a5,1
8000e90c:	00f037b3          	snez	a5,a5
8000e910:	0ff7f793          	zext.b	a5,a5

8000e914 <.LBE18>:
        if (l1c_ic_is_enabled() || l1c_dc_is_enabled()) {
8000e914:	ef81                	bnez	a5,8000e92c <.L16>

8000e916 <.LBB23>:
    return read_csr(CSR_MCACHE_CTL);
8000e916:	7ca027f3          	csrr	a5,0x7ca
8000e91a:	c83e                	sw	a5,16(sp)
8000e91c:	47c2                	lw	a5,16(sp)

8000e91e <.LBE27>:
8000e91e:	0001                	nop

8000e920 <.LBE25>:
    return l1c_get_control() & HPM_MCACHE_CTL_DC_EN_MASK;
8000e920:	8b89                	and	a5,a5,2
8000e922:	00f037b3          	snez	a5,a5
8000e926:	0ff7f793          	zext.b	a5,a5

8000e92a <.LBE23>:
8000e92a:	cb8d                	beqz	a5,8000e95c <.L19>

8000e92c <.L16>:
            aligned_start = HPM_L1C_CACHELINE_ALIGN_DOWN(sec_core_img_sys_addr);
8000e92c:	5792                	lw	a5,36(sp)
8000e92e:	fc07f793          	and	a5,a5,-64
8000e932:	d03e                	sw	a5,32(sp)
            aligned_end = HPM_L1C_CACHELINE_ALIGN_UP(sec_core_img_sys_addr + sec_core_img_size);
8000e934:	800037b7          	lui	a5,0x80003
8000e938:	1407a703          	lw	a4,320(a5) # 80003140 <sec_core_img_size>
8000e93c:	5792                	lw	a5,36(sp)
8000e93e:	97ba                	add	a5,a5,a4
8000e940:	03f78793          	add	a5,a5,63
8000e944:	fc07f793          	and	a5,a5,-64
8000e948:	ce3e                	sw	a5,28(sp)
            aligned_size = aligned_end - aligned_start;
8000e94a:	4772                	lw	a4,28(sp)
8000e94c:	5782                	lw	a5,32(sp)
8000e94e:	40f707b3          	sub	a5,a4,a5
8000e952:	cc3e                	sw	a5,24(sp)
            l1c_dc_flush(aligned_start, aligned_size);
8000e954:	45e2                	lw	a1,24(sp)
8000e956:	5502                	lw	a0,32(sp)
8000e958:	435000ef          	jal	8000f58c <l1c_dc_flush>

8000e95c <.L19>:
        }

        sysctl_set_cpu_entry(HPM_SYSCTL, cpu_id, (uint32_t)start_addr);
8000e95c:	00f14783          	lbu	a5,15(sp)
8000e960:	4622                	lw	a2,8(sp)
8000e962:	85be                	mv	a1,a5
8000e964:	f4000537          	lui	a0,0xf4000
8000e968:	2299                	jal	8000eaae <sysctl_set_cpu_entry>
        sysctl_release_cpu(HPM_SYSCTL, cpu_id);
8000e96a:	00f14783          	lbu	a5,15(sp)
8000e96e:	85be                	mv	a1,a5
8000e970:	f4000537          	lui	a0,0xf4000
8000e974:	319d                	jal	8000e5da <sysctl_release_cpu>

8000e976 <.L20>:
    }
}
8000e976:	0001                	nop
8000e978:	50f2                	lw	ra,60(sp)
8000e97a:	6121                	add	sp,sp,64
8000e97c:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_SIGNAL_SIG_IGN:

8000e97e <__SEGGER_RTL_SIGNAL_SIG_IGN>:
8000e97e:	8082                	ret

Disassembly of section .text.syscall_handler:

8000e982 <syscall_handler>:
__attribute__((weak)) void swi_isr(void)
{
}

__attribute__((weak)) void syscall_handler(long n, long a0, long a1, long a2, long a3)
{
8000e982:	1101                	add	sp,sp,-32
8000e984:	ce2a                	sw	a0,28(sp)
8000e986:	cc2e                	sw	a1,24(sp)
8000e988:	ca32                	sw	a2,20(sp)
8000e98a:	c836                	sw	a3,16(sp)
8000e98c:	c63a                	sw	a4,12(sp)
    (void) n;
    (void) a0;
    (void) a1;
    (void) a2;
    (void) a3;
}
8000e98e:	0001                	nop
8000e990:	6105                	add	sp,sp,32
8000e992:	8082                	ret

Disassembly of section .text.system_init:

8000e9c6 <system_init>:
#endif
    __plic_set_feature(HPM_PLIC_BASE, plic_feature);
}

__attribute__((weak)) void system_init(void)
{
8000e9c6:	7179                	add	sp,sp,-48
8000e9c8:	d606                	sw	ra,44(sp)
8000e9ca:	47a1                	li	a5,8
8000e9cc:	c83e                	sw	a5,16(sp)

8000e9ce <.LBB16>:
 * @param[in] mask interrupt mask to be disabled
 * @retval current mstatus value before irq mask is disabled
 */
ATTR_ALWAYS_INLINE static inline uint32_t disable_global_irq(uint32_t mask)
{
    return read_clear_csr(CSR_MSTATUS, mask);
8000e9ce:	c602                	sw	zero,12(sp)
8000e9d0:	47c2                	lw	a5,16(sp)
8000e9d2:	3007b7f3          	csrrc	a5,mstatus,a5
8000e9d6:	c63e                	sw	a5,12(sp)
8000e9d8:	47b2                	lw	a5,12(sp)

8000e9da <.LBE18>:
8000e9da:	0001                	nop

8000e9dc <.LBB19>:
 * @brief   Disable IRQ from interrupt controller
 *
 */
ATTR_ALWAYS_INLINE static inline void disable_irq_from_intc(void)
{
    clear_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
8000e9dc:	6785                	lui	a5,0x1
8000e9de:	80078793          	add	a5,a5,-2048 # 800 <__ILM_segment_used_end__+0x222>
8000e9e2:	3047b073          	csrc	mie,a5
}
8000e9e6:	0001                	nop

8000e9e8 <.LBE19>:
    disable_global_irq(CSR_MSTATUS_MIE_MASK);
    disable_irq_from_intc();
    enable_plic_feature();
8000e9e8:	227030ef          	jal	8001240e <enable_plic_feature>

8000e9ec <.LBB21>:
    set_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
8000e9ec:	6785                	lui	a5,0x1
8000e9ee:	80078793          	add	a5,a5,-2048 # 800 <__ILM_segment_used_end__+0x222>
8000e9f2:	3047a073          	csrs	mie,a5
}
8000e9f6:	0001                	nop
8000e9f8:	47a1                	li	a5,8
8000e9fa:	ca3e                	sw	a5,20(sp)

8000e9fc <.LBB23>:
    set_csr(CSR_MSTATUS, mask);
8000e9fc:	47d2                	lw	a5,20(sp)
8000e9fe:	3007a073          	csrs	mstatus,a5
}
8000ea02:	0001                	nop

8000ea04 <.LBB25>:
#if !CONFIG_DISABLE_GLOBAL_IRQ_ON_STARTUP
    enable_global_irq(CSR_MSTATUS_MIE_MASK);
#endif

#ifndef CONFIG_NOT_ENALBE_ACCESS_TO_CYCLE_CSR
    uint32_t mcounteren = read_csr(CSR_MCOUNTEREN);
8000ea04:	306027f3          	csrr	a5,mcounteren
8000ea08:	ce3e                	sw	a5,28(sp)
8000ea0a:	47f2                	lw	a5,28(sp)

8000ea0c <.LBE25>:
8000ea0c:	cc3e                	sw	a5,24(sp)
    write_csr(CSR_MCOUNTEREN, mcounteren | 1); /* Enable MCYCLE */
8000ea0e:	47e2                	lw	a5,24(sp)
8000ea10:	0017e793          	or	a5,a5,1
8000ea14:	30679073          	csrw	mcounteren,a5
#endif

#if defined(CONFIG_ENABLE_BPOR_RETENTION) && CONFIG_ENABLE_BPOR_RETENTION
    bpor_enable_reg_value_retention(HPM_BPOR);
#endif
}
8000ea18:	0001                	nop
8000ea1a:	50b2                	lw	ra,44(sp)
8000ea1c:	6145                	add	sp,sp,48
8000ea1e:	8082                	ret

Disassembly of section .text.sysctl_resource_target_is_busy:

8000ea3e <sysctl_resource_target_is_busy>:
 * @param[in] ptr SYSCTL_Type base address
 * @param[in] resource target resource index
 * @return true if target resource is busy
 */
static inline bool sysctl_resource_target_is_busy(SYSCTL_Type *ptr, sysctl_resource_t resource)
{
8000ea3e:	1141                	add	sp,sp,-16
8000ea40:	c62a                	sw	a0,12(sp)
8000ea42:	87ae                	mv	a5,a1
8000ea44:	00f11523          	sh	a5,10(sp)
    return ptr->RESOURCE[resource] & SYSCTL_RESOURCE_LOC_BUSY_MASK;
8000ea48:	00a15783          	lhu	a5,10(sp)
8000ea4c:	4732                	lw	a4,12(sp)
8000ea4e:	078a                	sll	a5,a5,0x2
8000ea50:	97ba                	add	a5,a5,a4
8000ea52:	4398                	lw	a4,0(a5)
8000ea54:	400007b7          	lui	a5,0x40000
8000ea58:	8ff9                	and	a5,a5,a4
8000ea5a:	00f037b3          	snez	a5,a5
8000ea5e:	0ff7f793          	zext.b	a5,a5
}
8000ea62:	853e                	mv	a0,a5
8000ea64:	0141                	add	sp,sp,16
8000ea66:	8082                	ret

Disassembly of section .text.sysctl_clock_target_is_busy:

8000ea76 <sysctl_clock_target_is_busy>:
 * @param[in] clock target clock
 * @return true if target clock is busy
 */
static inline bool sysctl_clock_target_is_busy(SYSCTL_Type *ptr,
                                               clock_node_t clock)
{
8000ea76:	1141                	add	sp,sp,-16
8000ea78:	c62a                	sw	a0,12(sp)
8000ea7a:	87ae                	mv	a5,a1
8000ea7c:	00f105a3          	sb	a5,11(sp)
    return ptr->CLOCK[clock] & SYSCTL_CLOCK_LOC_BUSY_MASK;
8000ea80:	00b14783          	lbu	a5,11(sp)
8000ea84:	4732                	lw	a4,12(sp)
8000ea86:	60078793          	add	a5,a5,1536 # 40000600 <__SDRAM_segment_start__+0x600>
8000ea8a:	078a                	sll	a5,a5,0x2
8000ea8c:	97ba                	add	a5,a5,a4
8000ea8e:	4398                	lw	a4,0(a5)
8000ea90:	400007b7          	lui	a5,0x40000
8000ea94:	8ff9                	and	a5,a5,a4
8000ea96:	00f037b3          	snez	a5,a5
8000ea9a:	0ff7f793          	zext.b	a5,a5
}
8000ea9e:	853e                	mv	a0,a5
8000eaa0:	0141                	add	sp,sp,16
8000eaa2:	8082                	ret

Disassembly of section .text.sysctl_set_cpu_entry:

8000eaae <sysctl_set_cpu_entry>:
    }
    return frequency;
}

hpm_stat_t sysctl_set_cpu_entry(SYSCTL_Type *ptr, uint8_t cpu, uint32_t entry)
{
8000eaae:	1101                	add	sp,sp,-32
8000eab0:	ce06                	sw	ra,28(sp)
8000eab2:	c62a                	sw	a0,12(sp)
8000eab4:	87ae                	mv	a5,a1
8000eab6:	c232                	sw	a2,4(sp)
8000eab8:	00f105a3          	sb	a5,11(sp)
    if (!sysctl_valid_cpu_index(cpu)) {
8000eabc:	00b14783          	lbu	a5,11(sp)
8000eac0:	853e                	mv	a0,a5
8000eac2:	179030ef          	jal	8001243a <sysctl_valid_cpu_index>
8000eac6:	87aa                	mv	a5,a0
8000eac8:	0017c793          	xor	a5,a5,1
8000eacc:	0ff7f793          	zext.b	a5,a5
8000ead0:	c399                	beqz	a5,8000ead6 <.L53>
        return status_invalid_argument;
8000ead2:	4789                	li	a5,2
8000ead4:	a081                	j	8000eb14 <.L54>

8000ead6 <.L53>:
    }
    ptr->CPU[cpu].GPR[0] = entry;
8000ead6:	00b14783          	lbu	a5,11(sp)
8000eada:	4732                	lw	a4,12(sp)
8000eadc:	07a9                	add	a5,a5,10 # 4000000a <__SDRAM_segment_start__+0xa>
8000eade:	07aa                	sll	a5,a5,0xa
8000eae0:	97ba                	add	a5,a5,a4
8000eae2:	4712                	lw	a4,4(sp)
8000eae4:	c798                	sw	a4,8(a5)
    ptr->CPU[cpu].GPR[1] = SYSCTL_CPU_RELEASE_KEY(cpu);
8000eae6:	00b14783          	lbu	a5,11(sp)
8000eaea:	01879713          	sll	a4,a5,0x18
8000eaee:	010007b7          	lui	a5,0x1000
8000eaf2:	00f776b3          	and	a3,a4,a5
8000eaf6:	00b14783          	lbu	a5,11(sp)
8000eafa:	c0bef737          	lui	a4,0xc0bef
8000eafe:	1a970713          	add	a4,a4,425 # c0bef1a9 <__FLASH_segment_end__+0x403ef1a9>
8000eb02:	8f55                	or	a4,a4,a3
8000eb04:	46b2                	lw	a3,12(sp)
8000eb06:	07aa                	sll	a5,a5,0xa
8000eb08:	97b6                	add	a5,a5,a3
8000eb0a:	668d                	lui	a3,0x3
8000eb0c:	97b6                	add	a5,a5,a3
8000eb0e:	80e7a623          	sw	a4,-2036(a5) # fff80c <__SDRAM_segment_size__+0x3ff80c>
    return status_success;
8000eb12:	4781                	li	a5,0

8000eb14 <.L54>:
}
8000eb14:	853e                	mv	a0,a5
8000eb16:	40f2                	lw	ra,28(sp)
8000eb18:	6105                	add	sp,sp,32
8000eb1a:	8082                	ret

Disassembly of section .text.sysctl_config_clock:

8000eb26 <sysctl_config_clock>:
    return status_success;
}

hpm_stat_t sysctl_config_clock(SYSCTL_Type *ptr, clock_node_t node,
                                clock_source_t source, uint32_t divide_by)
{
8000eb26:	1101                	add	sp,sp,-32
8000eb28:	ce06                	sw	ra,28(sp)
8000eb2a:	c62a                	sw	a0,12(sp)
8000eb2c:	87ae                	mv	a5,a1
8000eb2e:	8732                	mv	a4,a2
8000eb30:	c236                	sw	a3,4(sp)
8000eb32:	00f105a3          	sb	a5,11(sp)
8000eb36:	87ba                	mv	a5,a4
8000eb38:	00f10523          	sb	a5,10(sp)
    if (node >= clock_node_adc_i2s_start) {
8000eb3c:	00b14703          	lbu	a4,11(sp)
8000eb40:	04200793          	li	a5,66
8000eb44:	00e7f463          	bgeu	a5,a4,8000eb4c <.L114>
        return status_invalid_argument;
8000eb48:	4789                	li	a5,2
8000eb4a:	a8a5                	j	8000ebc2 <.L115>

8000eb4c <.L114>:
    }

    if (source >= clock_source_general_source_end) {
8000eb4c:	00a14703          	lbu	a4,10(sp)
8000eb50:	479d                	li	a5,7
8000eb52:	00e7f463          	bgeu	a5,a4,8000eb5a <.L116>
        return status_invalid_argument;
8000eb56:	4789                	li	a5,2
8000eb58:	a0ad                	j	8000ebc2 <.L115>

8000eb5a <.L116>:
    }
    ptr->CLOCK[node] = (ptr->CLOCK[node] &
8000eb5a:	00b14783          	lbu	a5,11(sp)
8000eb5e:	4732                	lw	a4,12(sp)
8000eb60:	60078793          	add	a5,a5,1536
8000eb64:	078a                	sll	a5,a5,0x2
8000eb66:	97ba                	add	a5,a5,a4
8000eb68:	4398                	lw	a4,0(a5)
8000eb6a:	77fd                	lui	a5,0xfffff
8000eb6c:	00f776b3          	and	a3,a4,a5
            ~(SYSCTL_CLOCK_MUX_MASK | SYSCTL_CLOCK_DIV_MASK))
            | (SYSCTL_CLOCK_MUX_SET(source) | SYSCTL_CLOCK_DIV_SET(divide_by - 1));
8000eb70:	00a14783          	lbu	a5,10(sp)
8000eb74:	00879713          	sll	a4,a5,0x8
8000eb78:	6785                	lui	a5,0x1
8000eb7a:	f0078793          	add	a5,a5,-256 # f00 <__NOR_CFG_OPTION_segment_size__+0x300>
8000eb7e:	8f7d                	and	a4,a4,a5
8000eb80:	4792                	lw	a5,4(sp)
8000eb82:	17fd                	add	a5,a5,-1
8000eb84:	0ff7f793          	zext.b	a5,a5
8000eb88:	8f5d                	or	a4,a4,a5
    ptr->CLOCK[node] = (ptr->CLOCK[node] &
8000eb8a:	00b14783          	lbu	a5,11(sp)
            | (SYSCTL_CLOCK_MUX_SET(source) | SYSCTL_CLOCK_DIV_SET(divide_by - 1));
8000eb8e:	8f55                	or	a4,a4,a3
    ptr->CLOCK[node] = (ptr->CLOCK[node] &
8000eb90:	46b2                	lw	a3,12(sp)
8000eb92:	60078793          	add	a5,a5,1536
8000eb96:	078a                	sll	a5,a5,0x2
8000eb98:	97b6                	add	a5,a5,a3
8000eb9a:	c398                	sw	a4,0(a5)
    while (sysctl_clock_target_is_busy(ptr, node)) {
8000eb9c:	0001                	nop

8000eb9e <.L117>:
8000eb9e:	00b14783          	lbu	a5,11(sp)
8000eba2:	85be                	mv	a1,a5
8000eba4:	4532                	lw	a0,12(sp)
8000eba6:	3dc1                	jal	8000ea76 <sysctl_clock_target_is_busy>
8000eba8:	87aa                	mv	a5,a0
8000ebaa:	fbf5                	bnez	a5,8000eb9e <.L117>
    }

    if ((node == clock_node_cpu0) || (node == clock_node_cpu1)) {
8000ebac:	00b14783          	lbu	a5,11(sp)
8000ebb0:	c791                	beqz	a5,8000ebbc <.L118>
8000ebb2:	00b14703          	lbu	a4,11(sp)
8000ebb6:	4789                	li	a5,2
8000ebb8:	00f71463          	bne	a4,a5,8000ebc0 <.L119>

8000ebbc <.L118>:
        clock_update_core_clock();
8000ebbc:	0e9000ef          	jal	8000f4a4 <clock_update_core_clock>

8000ebc0 <.L119>:
    }
    return status_success;
8000ebc0:	4781                	li	a5,0

8000ebc2 <.L115>:
}
8000ebc2:	853e                	mv	a0,a5
8000ebc4:	40f2                	lw	ra,28(sp)
8000ebc6:	6105                	add	sp,sp,32
8000ebc8:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_SIGNAL_SIG_ERR:

8000ebca <__SEGGER_RTL_SIGNAL_SIG_ERR>:
8000ebca:	8082                	ret

Disassembly of section .text.pllctl_get_div:

8000f1f4 <pllctl_get_div>:
 * @param [in] pll Index of the PLL to query
 * @param [in] div_index Divider index (0: DIV0, 1: DIV1)
 * @return Current divider value (1-based) or error status
 */
static inline hpm_stat_t pllctl_get_div(PLLCTL_Type *ptr, uint8_t pll, uint8_t div_index)
{
8000f1f4:	1141                	add	sp,sp,-16
8000f1f6:	c62a                	sw	a0,12(sp)
8000f1f8:	87ae                	mv	a5,a1
8000f1fa:	8732                	mv	a4,a2
8000f1fc:	00f105a3          	sb	a5,11(sp)
8000f200:	87ba                	mv	a5,a4
8000f202:	00f10523          	sb	a5,10(sp)
    if ((pll > (PLLCTL_SOC_PLL_MAX_COUNT - 1))
8000f206:	00b14703          	lbu	a4,11(sp)
8000f20a:	4791                	li	a5,4
8000f20c:	00e7ec63          	bltu	a5,a4,8000f224 <.L6>
            || !(PLLCTL_SOC_PLL_HAS_DIV0(pll))) {
8000f210:	00b14703          	lbu	a4,11(sp)
8000f214:	4785                	li	a5,1
8000f216:	00f70963          	beq	a4,a5,8000f228 <.L7>
8000f21a:	00b14703          	lbu	a4,11(sp)
8000f21e:	4789                	li	a5,2
8000f220:	00f70463          	beq	a4,a5,8000f228 <.L7>

8000f224 <.L6>:
        return status_invalid_argument;
8000f224:	4789                	li	a5,2
8000f226:	a80d                	j	8000f258 <.L8>

8000f228 <.L7>:
    }
    if (div_index) {
8000f228:	00a14783          	lbu	a5,10(sp)
8000f22c:	cf81                	beqz	a5,8000f244 <.L9>
        return PLLCTL_PLL_DIV0_DIV_GET(ptr->PLL[pll].DIV1) + 1;
8000f22e:	00b14783          	lbu	a5,11(sp)
8000f232:	4732                	lw	a4,12(sp)
8000f234:	079e                	sll	a5,a5,0x7
8000f236:	97ba                	add	a5,a5,a4
8000f238:	0c47a783          	lw	a5,196(a5)
8000f23c:	0ff7f793          	zext.b	a5,a5
8000f240:	0785                	add	a5,a5,1
8000f242:	a819                	j	8000f258 <.L8>

8000f244 <.L9>:
    } else {
        return PLLCTL_PLL_DIV0_DIV_GET(ptr->PLL[pll].DIV0) + 1;
8000f244:	00b14783          	lbu	a5,11(sp)
8000f248:	4732                	lw	a4,12(sp)
8000f24a:	079e                	sll	a5,a5,0x7
8000f24c:	97ba                	add	a5,a5,a4
8000f24e:	0c07a783          	lw	a5,192(a5)
8000f252:	0ff7f793          	zext.b	a5,a5
8000f256:	0785                	add	a5,a5,1

8000f258 <.L8>:
    }
}
8000f258:	853e                	mv	a0,a5
8000f25a:	0141                	add	sp,sp,16
8000f25c:	8082                	ret

Disassembly of section .text.clock_get_frequency:

8000f25e <clock_get_frequency>:

/***********************************************************************************************************************
 * Codes
 **********************************************************************************************************************/
uint32_t clock_get_frequency(clock_name_t clock_name)
{
8000f25e:	7179                	add	sp,sp,-48
8000f260:	d606                	sw	ra,44(sp)
8000f262:	c62a                	sw	a0,12(sp)
    uint32_t clk_freq = 0UL;
8000f264:	ce02                	sw	zero,28(sp)
    uint32_t clk_src_type = GET_CLK_SRC_GROUP_FROM_NAME(clock_name);
8000f266:	47b2                	lw	a5,12(sp)
8000f268:	83a1                	srl	a5,a5,0x8
8000f26a:	0ff7f793          	zext.b	a5,a5
8000f26e:	cc3e                	sw	a5,24(sp)
    uint32_t node_or_instance = GET_CLK_NODE_FROM_NAME(clock_name);
8000f270:	47b2                	lw	a5,12(sp)
8000f272:	0ff7f793          	zext.b	a5,a5
8000f276:	ca3e                	sw	a5,20(sp)
    switch (clk_src_type) {
8000f278:	4762                	lw	a4,24(sp)
8000f27a:	47b1                	li	a5,12
8000f27c:	08e7ec63          	bltu	a5,a4,8000f314 <.L27>
8000f280:	47e2                	lw	a5,24(sp)
8000f282:	00279713          	sll	a4,a5,0x2
8000f286:	82c18793          	add	a5,gp,-2004 # 8000d6ac <.L29>
8000f28a:	97ba                	add	a5,a5,a4
8000f28c:	439c                	lw	a5,0(a5)
8000f28e:	8782                	jr	a5

8000f290 <.L41>:
    case CLK_SRC_GROUP_COMMON:
        clk_freq = get_frequency_for_ip_in_common_group((clock_node_t) node_or_instance);
8000f290:	47d2                	lw	a5,20(sp)
8000f292:	0ff7f793          	zext.b	a5,a5
8000f296:	853e                	mv	a0,a5
8000f298:	2069                	jal	8000f322 <.LFE131>
8000f29a:	ce2a                	sw	a0,28(sp)
        break;
8000f29c:	a8b5                	j	8000f318 <.L42>

8000f29e <.L40>:
    case CLK_SRC_GROUP_ADC:
        clk_freq = get_frequency_for_i2s_or_adc(CLK_SRC_GROUP_ADC, node_or_instance);
8000f29e:	45d2                	lw	a1,20(sp)
8000f2a0:	4505                	li	a0,1
8000f2a2:	3e0030ef          	jal	80012682 <get_frequency_for_i2s_or_adc>
8000f2a6:	ce2a                	sw	a0,28(sp)
        break;
8000f2a8:	a885                	j	8000f318 <.L42>

8000f2aa <.L39>:
    case CLK_SRC_GROUP_I2S:
        clk_freq = get_frequency_for_i2s_or_adc(CLK_SRC_GROUP_I2S, node_or_instance);
8000f2aa:	45d2                	lw	a1,20(sp)
8000f2ac:	4509                	li	a0,2
8000f2ae:	3d4030ef          	jal	80012682 <get_frequency_for_i2s_or_adc>
8000f2b2:	ce2a                	sw	a0,28(sp)
        break;
8000f2b4:	a095                	j	8000f318 <.L42>

8000f2b6 <.L38>:
    case CLK_SRC_GROUP_WDG:
        clk_freq = get_frequency_for_wdg(node_or_instance);
8000f2b6:	4552                	lw	a0,20(sp)
8000f2b8:	49e030ef          	jal	80012756 <get_frequency_for_wdg>
8000f2bc:	ce2a                	sw	a0,28(sp)
        break;
8000f2be:	a8a9                	j	8000f318 <.L42>

8000f2c0 <.L28>:
    case CLK_SRC_GROUP_PWDG:
        clk_freq = get_frequency_for_pwdg();
8000f2c0:	4c6030ef          	jal	80012786 <get_frequency_for_pwdg>
8000f2c4:	ce2a                	sw	a0,28(sp)
        break;
8000f2c6:	a889                	j	8000f318 <.L42>

8000f2c8 <.L37>:
    case CLK_SRC_GROUP_PMIC:
        clk_freq = FREQ_PRESET1_OSC0_CLK0;
8000f2c8:	016e37b7          	lui	a5,0x16e3
8000f2cc:	60078793          	add	a5,a5,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
8000f2d0:	ce3e                	sw	a5,28(sp)
        break;
8000f2d2:	a099                	j	8000f318 <.L42>

8000f2d4 <.L36>:
    case CLK_SRC_GROUP_AHB:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_ahb0);
8000f2d4:	451d                	li	a0,7
8000f2d6:	20b1                	jal	8000f322 <.LFE131>
8000f2d8:	ce2a                	sw	a0,28(sp)
        break;
8000f2da:	a83d                	j	8000f318 <.L42>

8000f2dc <.L35>:
    case CLK_SRC_GROUP_AXI0:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi0);
8000f2dc:	4511                	li	a0,4
8000f2de:	2091                	jal	8000f322 <.LFE131>
8000f2e0:	ce2a                	sw	a0,28(sp)
        break;
8000f2e2:	a81d                	j	8000f318 <.L42>

8000f2e4 <.L34>:
    case CLK_SRC_GROUP_AXI1:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi1);
8000f2e4:	4515                	li	a0,5
8000f2e6:	2835                	jal	8000f322 <.LFE131>
8000f2e8:	ce2a                	sw	a0,28(sp)
        break;
8000f2ea:	a03d                	j	8000f318 <.L42>

8000f2ec <.L33>:
    case CLK_SRC_GROUP_AXI2:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi2);
8000f2ec:	4519                	li	a0,6
8000f2ee:	2815                	jal	8000f322 <.LFE131>
8000f2f0:	ce2a                	sw	a0,28(sp)
        break;
8000f2f2:	a01d                	j	8000f318 <.L42>

8000f2f4 <.L32>:
    case CLK_SRC_GROUP_CPU0:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_cpu0);
8000f2f4:	4501                	li	a0,0
8000f2f6:	2035                	jal	8000f322 <.LFE131>
8000f2f8:	ce2a                	sw	a0,28(sp)
        break;
8000f2fa:	a839                	j	8000f318 <.L42>

8000f2fc <.L31>:
    case CLK_SRC_GROUP_CPU1:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_cpu1);
8000f2fc:	4509                	li	a0,2
8000f2fe:	2015                	jal	8000f322 <.LFE131>
8000f300:	ce2a                	sw	a0,28(sp)
        break;
8000f302:	a819                	j	8000f318 <.L42>

8000f304 <.L30>:
    case CLK_SRC_GROUP_SRC:
        clk_freq = get_frequency_for_source((clock_source_t) node_or_instance);
8000f304:	47d2                	lw	a5,20(sp)
8000f306:	0ff7f793          	zext.b	a5,a5
8000f30a:	853e                	mv	a0,a5
8000f30c:	27a030ef          	jal	80012586 <get_frequency_for_source>
8000f310:	ce2a                	sw	a0,28(sp)
        break;
8000f312:	a019                	j	8000f318 <.L42>

8000f314 <.L27>:
    default:
        clk_freq = 0UL;
8000f314:	ce02                	sw	zero,28(sp)
        break;
8000f316:	0001                	nop

8000f318 <.L42>:
    }
    return clk_freq;
8000f318:	47f2                	lw	a5,28(sp)
}
8000f31a:	853e                	mv	a0,a5
8000f31c:	50b2                	lw	ra,44(sp)
8000f31e:	6145                	add	sp,sp,48
8000f320:	8082                	ret

Disassembly of section .text.get_frequency_for_ip_in_common_group:

8000f322 <get_frequency_for_ip_in_common_group>:

    return clk_freq;
}

static uint32_t get_frequency_for_ip_in_common_group(clock_node_t node)
{
8000f322:	7139                	add	sp,sp,-64
8000f324:	de06                	sw	ra,60(sp)
8000f326:	87aa                	mv	a5,a0
8000f328:	00f107a3          	sb	a5,15(sp)
    uint32_t clk_freq = 0UL;
8000f32c:	d602                	sw	zero,44(sp)
    uint32_t node_or_instance = GET_CLK_NODE_FROM_NAME(node);
8000f32e:	00f14783          	lbu	a5,15(sp)
8000f332:	d43e                	sw	a5,40(sp)

    if (node_or_instance < clock_node_end) {
8000f334:	5722                	lw	a4,40(sp)
8000f336:	04a00793          	li	a5,74
8000f33a:	04e7e663          	bltu	a5,a4,8000f386 <.L58>

8000f33e <.LBB6>:
        uint32_t clk_node = (uint32_t) node_or_instance;
8000f33e:	57a2                	lw	a5,40(sp)
8000f340:	d23e                	sw	a5,36(sp)

        uint32_t clk_div = 1UL + SYSCTL_CLOCK_DIV_GET(HPM_SYSCTL->CLOCK[clk_node]);
8000f342:	f4000737          	lui	a4,0xf4000
8000f346:	5792                	lw	a5,36(sp)
8000f348:	60078793          	add	a5,a5,1536
8000f34c:	078a                	sll	a5,a5,0x2
8000f34e:	97ba                	add	a5,a5,a4
8000f350:	439c                	lw	a5,0(a5)
8000f352:	0ff7f793          	zext.b	a5,a5
8000f356:	0785                	add	a5,a5,1
8000f358:	d03e                	sw	a5,32(sp)
        clock_source_t clk_mux = (clock_source_t) SYSCTL_CLOCK_MUX_GET(HPM_SYSCTL->CLOCK[clk_node]);
8000f35a:	f4000737          	lui	a4,0xf4000
8000f35e:	5792                	lw	a5,36(sp)
8000f360:	60078793          	add	a5,a5,1536
8000f364:	078a                	sll	a5,a5,0x2
8000f366:	97ba                	add	a5,a5,a4
8000f368:	439c                	lw	a5,0(a5)
8000f36a:	83a1                	srl	a5,a5,0x8
8000f36c:	8bbd                	and	a5,a5,15
8000f36e:	00f10fa3          	sb	a5,31(sp)
        clk_freq = get_frequency_for_source(clk_mux) / clk_div;
8000f372:	01f14783          	lbu	a5,31(sp)
8000f376:	853e                	mv	a0,a5
8000f378:	20e030ef          	jal	80012586 <get_frequency_for_source>
8000f37c:	872a                	mv	a4,a0
8000f37e:	5782                	lw	a5,32(sp)
8000f380:	02f757b3          	divu	a5,a4,a5
8000f384:	d63e                	sw	a5,44(sp)

8000f386 <.L58>:
    }
    return clk_freq;
8000f386:	57b2                	lw	a5,44(sp)
}
8000f388:	853e                	mv	a0,a5
8000f38a:	50f2                	lw	ra,60(sp)
8000f38c:	6121                	add	sp,sp,64
8000f38e:	8082                	ret

Disassembly of section .text.clock_set_source_divider:

8000f390 <clock_set_source_divider>:
    }
    return status_success;
}

hpm_stat_t clock_set_source_divider(clock_name_t clock_name, clk_src_t src, uint32_t div)
{
8000f390:	7179                	add	sp,sp,-48
8000f392:	d606                	sw	ra,44(sp)
8000f394:	c62a                	sw	a0,12(sp)
8000f396:	87ae                	mv	a5,a1
8000f398:	c232                	sw	a2,4(sp)
8000f39a:	00f105a3          	sb	a5,11(sp)
    hpm_stat_t status = status_success;
8000f39e:	ce02                	sw	zero,28(sp)
    uint32_t clk_src_type = GET_CLK_SRC_GROUP_FROM_NAME(clock_name);
8000f3a0:	47b2                	lw	a5,12(sp)
8000f3a2:	83a1                	srl	a5,a5,0x8
8000f3a4:	0ff7f793          	zext.b	a5,a5
8000f3a8:	cc3e                	sw	a5,24(sp)
    uint32_t node_or_instance = GET_CLK_NODE_FROM_NAME(clock_name);
8000f3aa:	47b2                	lw	a5,12(sp)
8000f3ac:	0ff7f793          	zext.b	a5,a5
8000f3b0:	ca3e                	sw	a5,20(sp)
    switch (clk_src_type) {
8000f3b2:	4762                	lw	a4,24(sp)
8000f3b4:	47b1                	li	a5,12
8000f3b6:	0ae7e063          	bltu	a5,a4,8000f456 <.L150>
8000f3ba:	47e2                	lw	a5,24(sp)
8000f3bc:	00279713          	sll	a4,a5,0x2
8000f3c0:	88018793          	add	a5,gp,-1920 # 8000d700 <.L152>
8000f3c4:	97ba                	add	a5,a5,a4
8000f3c6:	439c                	lw	a5,0(a5)
8000f3c8:	8782                	jr	a5

8000f3ca <.L160>:
    case CLK_SRC_GROUP_COMMON:
        if ((div < 1U) || (div > 256U)) {
8000f3ca:	4792                	lw	a5,4(sp)
8000f3cc:	c791                	beqz	a5,8000f3d8 <.L161>
8000f3ce:	4712                	lw	a4,4(sp)
8000f3d0:	10000793          	li	a5,256
8000f3d4:	00e7f763          	bgeu	a5,a4,8000f3e2 <.L162>

8000f3d8 <.L161>:
            status = status_clk_div_invalid;
8000f3d8:	6795                	lui	a5,0x5
8000f3da:	5f078793          	add	a5,a5,1520 # 55f0 <__DLM_segment_used_size__+0x15f0>
8000f3de:	ce3e                	sw	a5,28(sp)
        } else {
            clock_source_t clk_src = GET_CLOCK_SOURCE_FROM_CLK_SRC(src);
            sysctl_config_clock(HPM_SYSCTL, (clock_node_t) node_or_instance, clk_src, div);
        }
        break;
8000f3e0:	a041                	j	8000f460 <.L164>

8000f3e2 <.L162>:
            clock_source_t clk_src = GET_CLOCK_SOURCE_FROM_CLK_SRC(src);
8000f3e2:	00b14783          	lbu	a5,11(sp)
8000f3e6:	8bbd                	and	a5,a5,15
8000f3e8:	00f109a3          	sb	a5,19(sp)
            sysctl_config_clock(HPM_SYSCTL, (clock_node_t) node_or_instance, clk_src, div);
8000f3ec:	47d2                	lw	a5,20(sp)
8000f3ee:	0ff7f793          	zext.b	a5,a5
8000f3f2:	01314703          	lbu	a4,19(sp)
8000f3f6:	4692                	lw	a3,4(sp)
8000f3f8:	863a                	mv	a2,a4
8000f3fa:	85be                	mv	a1,a5
8000f3fc:	f4000537          	lui	a0,0xf4000
8000f400:	f26ff0ef          	jal	8000eb26 <sysctl_config_clock>

8000f404 <.LBE15>:
        break;
8000f404:	a8b1                	j	8000f460 <.L164>

8000f406 <.L151>:
    case CLK_SRC_GROUP_ADC:
    case CLK_SRC_GROUP_I2S:
    case CLK_SRC_GROUP_WDG:
    case CLK_SRC_GROUP_PWDG:
    case CLK_SRC_GROUP_SRC:
        status = status_clk_operation_unsupported;
8000f406:	6795                	lui	a5,0x5
8000f408:	5f378793          	add	a5,a5,1523 # 55f3 <__DLM_segment_used_size__+0x15f3>
8000f40c:	ce3e                	sw	a5,28(sp)
        break;
8000f40e:	a889                	j	8000f460 <.L164>

8000f410 <.L159>:
    case CLK_SRC_GROUP_PMIC:
        status = status_clk_fixed;
8000f410:	6795                	lui	a5,0x5
8000f412:	5fa78793          	add	a5,a5,1530 # 55fa <__DLM_segment_used_size__+0x15fa>
8000f416:	ce3e                	sw	a5,28(sp)
        break;
8000f418:	a0a1                	j	8000f460 <.L164>

8000f41a <.L158>:
    case CLK_SRC_GROUP_AHB:
        status = status_clk_shared_ahb;
8000f41a:	6795                	lui	a5,0x5
8000f41c:	5f478793          	add	a5,a5,1524 # 55f4 <__DLM_segment_used_size__+0x15f4>
8000f420:	ce3e                	sw	a5,28(sp)
        break;
8000f422:	a83d                	j	8000f460 <.L164>

8000f424 <.L157>:
    case CLK_SRC_GROUP_AXI0:
        status = status_clk_shared_axi0;
8000f424:	6795                	lui	a5,0x5
8000f426:	5f578793          	add	a5,a5,1525 # 55f5 <__DLM_segment_used_size__+0x15f5>
8000f42a:	ce3e                	sw	a5,28(sp)
        break;
8000f42c:	a815                	j	8000f460 <.L164>

8000f42e <.L156>:
    case CLK_SRC_GROUP_AXI1:
        status = status_clk_shared_axi1;
8000f42e:	6795                	lui	a5,0x5
8000f430:	5f678793          	add	a5,a5,1526 # 55f6 <__DLM_segment_used_size__+0x15f6>
8000f434:	ce3e                	sw	a5,28(sp)
        break;
8000f436:	a02d                	j	8000f460 <.L164>

8000f438 <.L155>:
    case CLK_SRC_GROUP_AXI2:
        status = status_clk_shared_axi2;
8000f438:	6795                	lui	a5,0x5
8000f43a:	5f778793          	add	a5,a5,1527 # 55f7 <__DLM_segment_used_size__+0x15f7>
8000f43e:	ce3e                	sw	a5,28(sp)
        break;
8000f440:	a005                	j	8000f460 <.L164>

8000f442 <.L154>:
    case CLK_SRC_GROUP_CPU0:
        status = status_clk_shared_cpu0;
8000f442:	6795                	lui	a5,0x5
8000f444:	5f878793          	add	a5,a5,1528 # 55f8 <__DLM_segment_used_size__+0x15f8>
8000f448:	ce3e                	sw	a5,28(sp)
        break;
8000f44a:	a819                	j	8000f460 <.L164>

8000f44c <.L153>:
    case CLK_SRC_GROUP_CPU1:
        status = status_clk_shared_cpu1;
8000f44c:	6795                	lui	a5,0x5
8000f44e:	5f978793          	add	a5,a5,1529 # 55f9 <__DLM_segment_used_size__+0x15f9>
8000f452:	ce3e                	sw	a5,28(sp)
        break;
8000f454:	a031                	j	8000f460 <.L164>

8000f456 <.L150>:
    default:
        status = status_clk_src_invalid;
8000f456:	6795                	lui	a5,0x5
8000f458:	5f178793          	add	a5,a5,1521 # 55f1 <__DLM_segment_used_size__+0x15f1>
8000f45c:	ce3e                	sw	a5,28(sp)
        break;
8000f45e:	0001                	nop

8000f460 <.L164>:
    }

    return status;
8000f460:	47f2                	lw	a5,28(sp)
}
8000f462:	853e                	mv	a0,a5
8000f464:	50b2                	lw	ra,44(sp)
8000f466:	6145                	add	sp,sp,48
8000f468:	8082                	ret

Disassembly of section .text.clock_add_to_group:

8000f46a <clock_add_to_group>:
{
    switch_ip_clock(clock_name, CLOCK_OFF);
}

void clock_add_to_group(clock_name_t clock_name, uint32_t group)
{
8000f46a:	7179                	add	sp,sp,-48
8000f46c:	d606                	sw	ra,44(sp)
8000f46e:	c62a                	sw	a0,12(sp)
8000f470:	c42e                	sw	a1,8(sp)
    uint32_t resource = GET_CLK_RESOURCE_FROM_NAME(clock_name);
8000f472:	47b2                	lw	a5,12(sp)
8000f474:	83c1                	srl	a5,a5,0x10
8000f476:	ce3e                	sw	a5,28(sp)

    if (resource < sysctl_resource_end) {
8000f478:	4772                	lw	a4,28(sp)
8000f47a:	15d00793          	li	a5,349
8000f47e:	00e7ef63          	bltu	a5,a4,8000f49c <.L175>
        sysctl_enable_group_resource(HPM_SYSCTL, group, resource, true);
8000f482:	47a2                	lw	a5,8(sp)
8000f484:	0ff7f793          	zext.b	a5,a5
8000f488:	4772                	lw	a4,28(sp)
8000f48a:	0742                	sll	a4,a4,0x10
8000f48c:	8341                	srl	a4,a4,0x10
8000f48e:	4685                	li	a3,1
8000f490:	863a                	mv	a2,a4
8000f492:	85be                	mv	a1,a5
8000f494:	f4000537          	lui	a0,0xf4000
8000f498:	7c7020ef          	jal	8001245e <sysctl_enable_group_resource>

8000f49c <.L175>:
    }
}
8000f49c:	0001                	nop
8000f49e:	50b2                	lw	ra,44(sp)
8000f4a0:	6145                	add	sp,sp,48
8000f4a2:	8082                	ret

Disassembly of section .text.clock_update_core_clock:

8000f4a4 <clock_update_core_clock>:
    while (hpm_csr_get_core_cycle() < expected_ticks) {
    }
}

void clock_update_core_clock(void)
{
8000f4a4:	1101                	add	sp,sp,-32
8000f4a6:	ce06                	sw	ra,28(sp)

8000f4a8 <.LBB17>:
    uint32_t hart_id = read_csr(CSR_MHARTID);
8000f4a8:	f14027f3          	csrr	a5,mhartid
8000f4ac:	c63e                	sw	a5,12(sp)
8000f4ae:	47b2                	lw	a5,12(sp)

8000f4b0 <.LBE17>:
8000f4b0:	c43e                	sw	a5,8(sp)
    clock_name_t cpu_clk_name = (hart_id == 1U) ? clock_cpu1 : clock_cpu0;
8000f4b2:	4722                	lw	a4,8(sp)
8000f4b4:	4785                	li	a5,1
8000f4b6:	00f71663          	bne	a4,a5,8000f4c2 <.L202>
8000f4ba:	000807b7          	lui	a5,0x80
8000f4be:	0789                	add	a5,a5,2 # 80002 <__DLM_segment_start__+0x2>
8000f4c0:	a011                	j	8000f4c4 <.L203>

8000f4c2 <.L202>:
8000f4c2:	4781                	li	a5,0

8000f4c4 <.L203>:
8000f4c4:	c23e                	sw	a5,4(sp)
    hpm_core_clock = clock_get_frequency(cpu_clk_name);
8000f4c6:	4512                	lw	a0,4(sp)
8000f4c8:	3b59                	jal	8000f25e <clock_get_frequency>
8000f4ca:	872a                	mv	a4,a0
8000f4cc:	88e22023          	sw	a4,-1920(tp) # fffff880 <__APB_SRAM_segment_end__+0xbf0d880>
8000f4d0:	0001                	nop
8000f4d2:	40f2                	lw	ra,28(sp)
8000f4d4:	6105                	add	sp,sp,32
8000f4d6:	8082                	ret

Disassembly of section .text.l1c_op:

8000f4d8 <l1c_op>:
                                             assert(address % HPM_L1C_CACHELINE_SIZE == 0); \
                                             assert(size % HPM_L1C_CACHELINE_SIZE == 0); \
                                        } while (0)

static void l1c_op(uint8_t opcode, uint32_t address, uint32_t size)
{
8000f4d8:	7179                	add	sp,sp,-48
8000f4da:	d622                	sw	s0,44(sp)
8000f4dc:	87aa                	mv	a5,a0
8000f4de:	c42e                	sw	a1,8(sp)
8000f4e0:	c232                	sw	a2,4(sp)
8000f4e2:	00f107a3          	sb	a5,15(sp)
        l1c_cctl_address_cmd(opcode, address + i * HPM_L1C_CACHELINE_SIZE);
        tmp += HPM_L1C_CACHELINE_SIZE;
    }
#else
    register uint32_t next_address;
    next_address = address;
8000f4e6:	4422                	lw	s0,8(sp)
8000f4e8:	ce22                	sw	s0,28(sp)

8000f4ea <.LBB41>:
    (uint32_t)(((x) << HPM_MCCTLBEGINADDR_WAY_SHIFT) & HPM_MCCTLBEGINADDR_WAY_MASK)

/* send IX command */
ATTR_ALWAYS_INLINE static inline void l1c_cctl_address(uint32_t address)
{
    write_csr(CSR_MCCTLBEGINADDR, address);
8000f4ea:	47f2                	lw	a5,28(sp)
8000f4ec:	7cb79073          	csrw	0x7cb,a5
}
8000f4f0:	0001                	nop

8000f4f2 <.LBE41>:
    l1c_cctl_address(next_address);
    while ((next_address < (address + size)) && (next_address >= address)) {
8000f4f2:	a005                	j	8000f512 <.L2>

8000f4f4 <.L5>:
8000f4f4:	00f14783          	lbu	a5,15(sp)
8000f4f8:	00f10ba3          	sb	a5,23(sp)

8000f4fc <.LBB43>:

/* send command */
ATTR_ALWAYS_INLINE static inline void l1c_cctl_cmd(uint8_t cmd)
{
    write_csr(CSR_MCCTLCOMMAND, cmd);
8000f4fc:	01714783          	lbu	a5,23(sp)
8000f500:	7cc79073          	csrw	0x7cc,a5
}
8000f504:	0001                	nop

8000f506 <.LBB45>:

ATTR_ALWAYS_INLINE static inline uint32_t l1c_cctl_get_address(void)
{
    return read_csr(CSR_MCCTLBEGINADDR);
8000f506:	7cb027f3          	csrr	a5,0x7cb
8000f50a:	cc3e                	sw	a5,24(sp)
8000f50c:	47e2                	lw	a5,24(sp)

8000f50e <.LBE47>:
8000f50e:	0001                	nop

8000f510 <.LBE45>:
        l1c_cctl_cmd(opcode);
        next_address = l1c_cctl_get_address();
8000f510:	843e                	mv	s0,a5

8000f512 <.L2>:
    while ((next_address < (address + size)) && (next_address >= address)) {
8000f512:	4722                	lw	a4,8(sp)
8000f514:	4792                	lw	a5,4(sp)
8000f516:	97ba                	add	a5,a5,a4
8000f518:	00f47563          	bgeu	s0,a5,8000f522 <.L6>
8000f51c:	47a2                	lw	a5,8(sp)
8000f51e:	fcf47be3          	bgeu	s0,a5,8000f4f4 <.L5>

8000f522 <.L6>:
    }
#endif
}
8000f522:	0001                	nop
8000f524:	5432                	lw	s0,44(sp)
8000f526:	6145                	add	sp,sp,48
8000f528:	8082                	ret

Disassembly of section .text.l1c_dc_enable:

8000f52a <l1c_dc_enable>:

void l1c_dc_enable(void)
{
8000f52a:	1101                	add	sp,sp,-32
8000f52c:	ce06                	sw	ra,28(sp)

8000f52e <.LBB48>:
    return read_csr(CSR_MCACHE_CTL);
8000f52e:	7ca027f3          	csrr	a5,0x7ca
8000f532:	c63e                	sw	a5,12(sp)
8000f534:	47b2                	lw	a5,12(sp)

8000f536 <.LBE52>:
8000f536:	0001                	nop

8000f538 <.LBE50>:
    return l1c_get_control() & HPM_MCACHE_CTL_DC_EN_MASK;
8000f538:	8b89                	and	a5,a5,2
8000f53a:	00f037b3          	snez	a5,a5
8000f53e:	0ff7f793          	zext.b	a5,a5

8000f542 <.LBE48>:
    if (!l1c_dc_is_enabled()) {
8000f542:	0017c793          	xor	a5,a5,1
8000f546:	0ff7f793          	zext.b	a5,a5
8000f54a:	c791                	beqz	a5,8000f556 <.L11>
#ifdef L1C_DC_DISABLE_WRITEAROUND_ON_ENABLE
        l1c_dc_disable_writearound();
#else
        l1c_dc_enable_writearound();
8000f54c:	2861                	jal	8000f5e4 <l1c_dc_enable_writearound>
#endif
        set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DPREF_EN_MASK | HPM_MCACHE_CTL_DC_EN_MASK);
8000f54e:	40200793          	li	a5,1026
8000f552:	7ca7a073          	csrs	0x7ca,a5

8000f556 <.L11>:
    }
}
8000f556:	0001                	nop
8000f558:	40f2                	lw	ra,28(sp)
8000f55a:	6105                	add	sp,sp,32
8000f55c:	8082                	ret

Disassembly of section .text.l1c_ic_enable:

8000f55e <l1c_ic_enable>:
        clear_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DC_EN_MASK);
    }
}

void l1c_ic_enable(void)
{
8000f55e:	1141                	add	sp,sp,-16

8000f560 <.LBB58>:
    return read_csr(CSR_MCACHE_CTL);
8000f560:	7ca027f3          	csrr	a5,0x7ca
8000f564:	c63e                	sw	a5,12(sp)
8000f566:	47b2                	lw	a5,12(sp)

8000f568 <.LBE62>:
8000f568:	0001                	nop

8000f56a <.LBE60>:
    return l1c_get_control() & HPM_MCACHE_CTL_IC_EN_MASK;
8000f56a:	8b85                	and	a5,a5,1
8000f56c:	00f037b3          	snez	a5,a5
8000f570:	0ff7f793          	zext.b	a5,a5

8000f574 <.LBE58>:
    if (!l1c_ic_is_enabled()) {
8000f574:	0017c793          	xor	a5,a5,1
8000f578:	0ff7f793          	zext.b	a5,a5
8000f57c:	c789                	beqz	a5,8000f586 <.L21>
        set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_IPREF_EN_MASK
8000f57e:	30100793          	li	a5,769
8000f582:	7ca7a073          	csrs	0x7ca,a5

8000f586 <.L21>:
                              | HPM_MCACHE_CTL_CCTL_SUEN_MASK
                              | HPM_MCACHE_CTL_IC_EN_MASK);
    }
}
8000f586:	0001                	nop
8000f588:	0141                	add	sp,sp,16
8000f58a:	8082                	ret

Disassembly of section .text.l1c_dc_flush:

8000f58c <l1c_dc_flush>:
    ASSERT_ADDR_SIZE(address, size);
    l1c_op(HPM_L1C_CCTL_CMD_L1D_VA_WB, address, size);
}

void l1c_dc_flush(uint32_t address, uint32_t size)
{
8000f58c:	1101                	add	sp,sp,-32
8000f58e:	ce06                	sw	ra,28(sp)
8000f590:	c62a                	sw	a0,12(sp)
8000f592:	c42e                	sw	a1,8(sp)
    ASSERT_ADDR_SIZE(address, size);
8000f594:	47b2                	lw	a5,12(sp)
8000f596:	03f7f793          	and	a5,a5,63
8000f59a:	cf89                	beqz	a5,8000f5b4 <.L44>
8000f59c:	07500613          	li	a2,117
8000f5a0:	8000f7b7          	lui	a5,0x8000f
8000f5a4:	0dc78593          	add	a1,a5,220 # 8000f0dc <.LC0>
8000f5a8:	8000f7b7          	lui	a5,0x8000f
8000f5ac:	11c78513          	add	a0,a5,284 # 8000f11c <.LC1>
8000f5b0:	28e050ef          	jal	8001483e <__SEGGER_RTL_X_assert>

8000f5b4 <.L44>:
8000f5b4:	47a2                	lw	a5,8(sp)
8000f5b6:	03f7f793          	and	a5,a5,63
8000f5ba:	cf89                	beqz	a5,8000f5d4 <.L45>
8000f5bc:	07500613          	li	a2,117
8000f5c0:	8000f7b7          	lui	a5,0x8000f
8000f5c4:	0dc78593          	add	a1,a5,220 # 8000f0dc <.LC0>
8000f5c8:	8000f7b7          	lui	a5,0x8000f
8000f5cc:	14478513          	add	a0,a5,324 # 8000f144 <.LC2>
8000f5d0:	26e050ef          	jal	8001483e <__SEGGER_RTL_X_assert>

8000f5d4 <.L45>:
    l1c_op(HPM_L1C_CCTL_CMD_L1D_VA_WBINVAL, address, size);
8000f5d4:	4622                	lw	a2,8(sp)
8000f5d6:	45b2                	lw	a1,12(sp)
8000f5d8:	4509                	li	a0,2
8000f5da:	3dfd                	jal	8000f4d8 <l1c_op>
}
8000f5dc:	0001                	nop
8000f5de:	40f2                	lw	ra,28(sp)
8000f5e0:	6105                	add	sp,sp,32
8000f5e2:	8082                	ret

Disassembly of section .text.l1c_dc_enable_writearound:

8000f5e4 <l1c_dc_enable_writearound>:
    l1c_op(HPM_L1C_CCTL_CMD_L1I_VA_UNLOCK, address, size);
}

void l1c_dc_enable_writearound(void)
{
    set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DC_WAROUND_MASK);
8000f5e4:	6799                	lui	a5,0x6
8000f5e6:	7ca7a073          	csrs	0x7ca,a5
}
8000f5ea:	0001                	nop
8000f5ec:	8082                	ret

Disassembly of section .text.pllctl_xtal_set_rampup_time:

8000f5ee <pllctl_xtal_set_rampup_time>:
 * @param [in] ptr Base address of the PLLCTL peripheral
 * @param [in] cycles Number of IRC24M clock cycles for ramp-up
 * @note The ramp-up time affects crystal oscillator startup
 */
static inline void pllctl_xtal_set_rampup_time(PLLCTL_Type *ptr, uint32_t cycles)
{
8000f5ee:	1141                	add	sp,sp,-16
8000f5f0:	c62a                	sw	a0,12(sp)
8000f5f2:	c42e                	sw	a1,8(sp)
    ptr->XTAL = (ptr->XTAL & ~PLLCTL_XTAL_RAMP_TIME_MASK) | PLLCTL_XTAL_RAMP_TIME_SET(cycles);
8000f5f4:	47b2                	lw	a5,12(sp)
8000f5f6:	4398                	lw	a4,0(a5)
8000f5f8:	fff007b7          	lui	a5,0xfff00
8000f5fc:	8f7d                	and	a4,a4,a5
8000f5fe:	46a2                	lw	a3,8(sp)
8000f600:	001007b7          	lui	a5,0x100
8000f604:	17fd                	add	a5,a5,-1 # fffff <__AXI_SRAM_segment_size__+0x3ffff>
8000f606:	8ff5                	and	a5,a5,a3
8000f608:	8f5d                	or	a4,a4,a5
8000f60a:	47b2                	lw	a5,12(sp)
8000f60c:	c398                	sw	a4,0(a5)
}
8000f60e:	0001                	nop
8000f610:	0141                	add	sp,sp,16
8000f612:	8082                	ret

Disassembly of section .text.pcfg_dcdc_switch_to_dcm_mode:

8000f614 <pcfg_dcdc_switch_to_dcm_mode>:
 * @brief dcdc switch to dcm mode
 *
 * @param[in] ptr base address
 */
static inline void pcfg_dcdc_switch_to_dcm_mode(PCFG_Type *ptr)
{
8000f614:	7139                	add	sp,sp,-64
8000f616:	c62a                	sw	a0,12(sp)
    const uint8_t pcfc_dcdc_min_duty_cycle[] = {
8000f618:	18018793          	add	a5,gp,384 # 8000e000 <.LC0>
8000f61c:	0007a883          	lw	a7,0(a5)
8000f620:	0047a803          	lw	a6,4(a5)
8000f624:	4788                	lw	a0,8(a5)
8000f626:	47cc                	lw	a1,12(a5)
8000f628:	4b90                	lw	a2,16(a5)
8000f62a:	4bd4                	lw	a3,20(a5)
8000f62c:	4f98                	lw	a4,24(a5)
8000f62e:	4fdc                	lw	a5,28(a5)
8000f630:	ce46                	sw	a7,28(sp)
8000f632:	d042                	sw	a6,32(sp)
8000f634:	d22a                	sw	a0,36(sp)
8000f636:	d42e                	sw	a1,40(sp)
8000f638:	d632                	sw	a2,44(sp)
8000f63a:	d836                	sw	a3,48(sp)
8000f63c:	da3a                	sw	a4,52(sp)
8000f63e:	dc3e                	sw	a5,56(sp)
        0x76, 0x78, 0x78, 0x78, 0x78, 0x7A, 0x7A, 0x7A,
        0x7A, 0x7C, 0x7C, 0x7C, 0x7E, 0x7E, 0x7E, 0x7E
    };
    uint16_t voltage;

    ptr->DCDC_MODE |= 0x77000u;
8000f640:	47b2                	lw	a5,12(sp)
8000f642:	4b98                	lw	a4,16(a5)
8000f644:	000777b7          	lui	a5,0x77
8000f648:	8f5d                	or	a4,a4,a5
8000f64a:	47b2                	lw	a5,12(sp)
8000f64c:	cb98                	sw	a4,16(a5)
    ptr->DCDC_ADVMODE = (ptr->DCDC_ADVMODE & ~0x73F0067u) | 0x4120067u;
8000f64e:	47b2                	lw	a5,12(sp)
8000f650:	5398                	lw	a4,32(a5)
8000f652:	f8c107b7          	lui	a5,0xf8c10
8000f656:	f9878793          	add	a5,a5,-104 # f8c0ff98 <__APB_SRAM_segment_end__+0x4b1df98>
8000f65a:	8f7d                	and	a4,a4,a5
8000f65c:	041207b7          	lui	a5,0x4120
8000f660:	06778793          	add	a5,a5,103 # 4120067 <__SHARE_RAM_segment_end__+0x2fa0067>
8000f664:	8f5d                	or	a4,a4,a5
8000f666:	47b2                	lw	a5,12(sp)
8000f668:	d398                	sw	a4,32(a5)
    ptr->DCDC_PROT &= ~PCFG_DCDC_PROT_SHORT_CURRENT_MASK;
8000f66a:	47b2                	lw	a5,12(sp)
8000f66c:	4f9c                	lw	a5,24(a5)
8000f66e:	fef7f713          	and	a4,a5,-17
8000f672:	47b2                	lw	a5,12(sp)
8000f674:	cf98                	sw	a4,24(a5)
    ptr->DCDC_PROT |= PCFG_DCDC_PROT_DISABLE_SHORT_MASK;
8000f676:	47b2                	lw	a5,12(sp)
8000f678:	4f9c                	lw	a5,24(a5)
8000f67a:	0807e713          	or	a4,a5,128
8000f67e:	47b2                	lw	a5,12(sp)
8000f680:	cf98                	sw	a4,24(a5)
    ptr->DCDC_MISC = 0x100000u;
8000f682:	47b2                	lw	a5,12(sp)
8000f684:	00100737          	lui	a4,0x100
8000f688:	d798                	sw	a4,40(a5)
    voltage = PCFG_DCDC_MODE_VOLT_GET(ptr->DCDC_MODE);
8000f68a:	47b2                	lw	a5,12(sp)
8000f68c:	4b9c                	lw	a5,16(a5)
8000f68e:	01079713          	sll	a4,a5,0x10
8000f692:	8341                	srl	a4,a4,0x10
8000f694:	6785                	lui	a5,0x1
8000f696:	17fd                	add	a5,a5,-1 # fff <__NOR_CFG_OPTION_segment_size__+0x3ff>
8000f698:	8ff9                	and	a5,a5,a4
8000f69a:	02f11f23          	sh	a5,62(sp)
    voltage = (voltage - 600) / 25;
8000f69e:	03e15783          	lhu	a5,62(sp)
8000f6a2:	da878713          	add	a4,a5,-600
8000f6a6:	47e5                	li	a5,25
8000f6a8:	02f747b3          	div	a5,a4,a5
8000f6ac:	02f11f23          	sh	a5,62(sp)
    ptr->DCDC_ADVPARAM = (ptr->DCDC_ADVPARAM & ~PCFG_DCDC_ADVPARAM_MIN_DUT_MASK) | PCFG_DCDC_ADVPARAM_MIN_DUT_SET(pcfc_dcdc_min_duty_cycle[voltage]);
8000f6b0:	47b2                	lw	a5,12(sp)
8000f6b2:	53d8                	lw	a4,36(a5)
8000f6b4:	77e1                	lui	a5,0xffff8
8000f6b6:	0ff78793          	add	a5,a5,255 # ffff80ff <__APB_SRAM_segment_end__+0xbf060ff>
8000f6ba:	8f7d                	and	a4,a4,a5
8000f6bc:	03e15783          	lhu	a5,62(sp)
8000f6c0:	04078793          	add	a5,a5,64
8000f6c4:	978a                	add	a5,a5,sp
8000f6c6:	fdc7c783          	lbu	a5,-36(a5)
8000f6ca:	00879693          	sll	a3,a5,0x8
8000f6ce:	67a1                	lui	a5,0x8
8000f6d0:	f0078793          	add	a5,a5,-256 # 7f00 <__DLM_segment_used_size__+0x3f00>
8000f6d4:	8ff5                	and	a5,a5,a3
8000f6d6:	8f5d                	or	a4,a4,a5
8000f6d8:	47b2                	lw	a5,12(sp)
8000f6da:	d3d8                	sw	a4,36(a5)
}
8000f6dc:	0001                	nop
8000f6de:	6121                	add	sp,sp,64
8000f6e0:	8082                	ret

Disassembly of section .text.board_print_clock_freq:

8000f6e2 <board_print_clock_freq>:
#endif
#endif
}

void board_print_clock_freq(void)
{
8000f6e2:	1141                	add	sp,sp,-16
8000f6e4:	c606                	sw	ra,12(sp)
    printf("==============================\n");
8000f6e6:	1a018513          	add	a0,gp,416 # 8000e020 <.LC1>
8000f6ea:	75e020ef          	jal	80011e48 <printf>
    printf(" %s clock summary\n", BOARD_NAME);
8000f6ee:	1c018593          	add	a1,gp,448 # 8000e040 <.LC2>
8000f6f2:	1d018513          	add	a0,gp,464 # 8000e050 <.LC3>
8000f6f6:	752020ef          	jal	80011e48 <printf>
    printf("==============================\n");
8000f6fa:	1a018513          	add	a0,gp,416 # 8000e020 <.LC1>
8000f6fe:	74a020ef          	jal	80011e48 <printf>
    printf("cpu0:\t\t %luHz\n", clock_get_frequency(clock_cpu0));
8000f702:	4501                	li	a0,0
8000f704:	3ea9                	jal	8000f25e <clock_get_frequency>
8000f706:	87aa                	mv	a5,a0
8000f708:	85be                	mv	a1,a5
8000f70a:	1e418513          	add	a0,gp,484 # 8000e064 <.LC4>
8000f70e:	73a020ef          	jal	80011e48 <printf>
    printf("cpu1:\t\t %luHz\n", clock_get_frequency(clock_cpu1));
8000f712:	000807b7          	lui	a5,0x80
8000f716:	00278513          	add	a0,a5,2 # 80002 <__DLM_segment_start__+0x2>
8000f71a:	3691                	jal	8000f25e <clock_get_frequency>
8000f71c:	87aa                	mv	a5,a0
8000f71e:	85be                	mv	a1,a5
8000f720:	1f418513          	add	a0,gp,500 # 8000e074 <.LC5>
8000f724:	724020ef          	jal	80011e48 <printf>
    printf("axi0:\t\t %luHz\n", clock_get_frequency(clock_axi0));
8000f728:	010107b7          	lui	a5,0x1010
8000f72c:	00478513          	add	a0,a5,4 # 1010004 <_extram_size+0x10004>
8000f730:	363d                	jal	8000f25e <clock_get_frequency>
8000f732:	87aa                	mv	a5,a0
8000f734:	85be                	mv	a1,a5
8000f736:	20418513          	add	a0,gp,516 # 8000e084 <.LC6>
8000f73a:	70e020ef          	jal	80011e48 <printf>
    printf("axi1:\t\t %luHz\n", clock_get_frequency(clock_axi1));
8000f73e:	010207b7          	lui	a5,0x1020
8000f742:	00578513          	add	a0,a5,5 # 1020005 <_extram_size+0x20005>
8000f746:	3e21                	jal	8000f25e <clock_get_frequency>
8000f748:	87aa                	mv	a5,a0
8000f74a:	85be                	mv	a1,a5
8000f74c:	21418513          	add	a0,gp,532 # 8000e094 <.LC7>
8000f750:	6f8020ef          	jal	80011e48 <printf>
    printf("axi2:\t\t %luHz\n", clock_get_frequency(clock_axi2));
8000f754:	010307b7          	lui	a5,0x1030
8000f758:	00678513          	add	a0,a5,6 # 1030006 <_extram_size+0x30006>
8000f75c:	3609                	jal	8000f25e <clock_get_frequency>
8000f75e:	87aa                	mv	a5,a0
8000f760:	85be                	mv	a1,a5
8000f762:	22418513          	add	a0,gp,548 # 8000e0a4 <.LC8>
8000f766:	6e2020ef          	jal	80011e48 <printf>
    printf("ahb:\t\t %luHz\n", clock_get_frequency(clock_ahb));
8000f76a:	010007b7          	lui	a5,0x1000
8000f76e:	00778513          	add	a0,a5,7 # 1000007 <_extram_size+0x7>
8000f772:	34f5                	jal	8000f25e <clock_get_frequency>
8000f774:	87aa                	mv	a5,a0
8000f776:	85be                	mv	a1,a5
8000f778:	23418513          	add	a0,gp,564 # 8000e0b4 <.LC9>
8000f77c:	6cc020ef          	jal	80011e48 <printf>
    printf("mchtmr0:\t %luHz\n", clock_get_frequency(clock_mchtmr0));
8000f780:	010807b7          	lui	a5,0x1080
8000f784:	00178513          	add	a0,a5,1 # 1080001 <__RAL_global_locale+0x1>
8000f788:	3cd9                	jal	8000f25e <clock_get_frequency>
8000f78a:	87aa                	mv	a5,a0
8000f78c:	85be                	mv	a1,a5
8000f78e:	24418513          	add	a0,gp,580 # 8000e0c4 <.LC10>
8000f792:	6b6020ef          	jal	80011e48 <printf>
    printf("mchtmr1:\t %luHz\n", clock_get_frequency(clock_mchtmr1));
8000f796:	010907b7          	lui	a5,0x1090
8000f79a:	00378513          	add	a0,a5,3 # 1090003 <__thread_pointer$+0xf803>
8000f79e:	34c1                	jal	8000f25e <clock_get_frequency>
8000f7a0:	87aa                	mv	a5,a0
8000f7a2:	85be                	mv	a1,a5
8000f7a4:	25818513          	add	a0,gp,600 # 8000e0d8 <.LC11>
8000f7a8:	6a0020ef          	jal	80011e48 <printf>
    printf("xpi0:\t\t %luHz\n", clock_get_frequency(clock_xpi0));
8000f7ac:	010c07b7          	lui	a5,0x10c0
8000f7b0:	00978513          	add	a0,a5,9 # 10c0009 <__thread_pointer$+0x3f809>
8000f7b4:	346d                	jal	8000f25e <clock_get_frequency>
8000f7b6:	87aa                	mv	a5,a0
8000f7b8:	85be                	mv	a1,a5
8000f7ba:	26c18513          	add	a0,gp,620 # 8000e0ec <.LC12>
8000f7be:	68a020ef          	jal	80011e48 <printf>
    printf("xpi1:\t\t %luHz\n", clock_get_frequency(clock_xpi1));
8000f7c2:	010d07b7          	lui	a5,0x10d0
8000f7c6:	00a78513          	add	a0,a5,10 # 10d000a <__thread_pointer$+0x4f80a>
8000f7ca:	3c51                	jal	8000f25e <clock_get_frequency>
8000f7cc:	87aa                	mv	a5,a0
8000f7ce:	85be                	mv	a1,a5
8000f7d0:	27c18513          	add	a0,gp,636 # 8000e0fc <.LC13>
8000f7d4:	674020ef          	jal	80011e48 <printf>
    printf("femc:\t\t %luHz\n", clock_get_frequency(clock_femc));
8000f7d8:	010407b7          	lui	a5,0x1040
8000f7dc:	00878513          	add	a0,a5,8 # 1040008 <_extram_size+0x40008>
8000f7e0:	3cbd                	jal	8000f25e <clock_get_frequency>
8000f7e2:	87aa                	mv	a5,a0
8000f7e4:	85be                	mv	a1,a5
8000f7e6:	28c18513          	add	a0,gp,652 # 8000e10c <.LC14>
8000f7ea:	65e020ef          	jal	80011e48 <printf>
    printf("==============================\n");
8000f7ee:	1a018513          	add	a0,gp,416 # 8000e020 <.LC1>
8000f7f2:	656020ef          	jal	80011e48 <printf>
}
8000f7f6:	0001                	nop
8000f7f8:	40b2                	lw	ra,12(sp)
8000f7fa:	0141                	add	sp,sp,16
8000f7fc:	8082                	ret

Disassembly of section .text.board_print_banner:

8000f7fe <board_print_banner>:
    init_uart_pins(ptr);
    board_init_uart_clock(ptr);
}

void board_print_banner(void)
{
8000f7fe:	d8010113          	add	sp,sp,-640
8000f802:	26112e23          	sw	ra,636(sp)
    const uint8_t banner[] = {"\n\
8000f806:	2b818713          	add	a4,gp,696 # 8000e138 <.LC15>
8000f80a:	878a                	mv	a5,sp
8000f80c:	86ba                	mv	a3,a4
8000f80e:	26f00713          	li	a4,623
8000f812:	863a                	mv	a2,a4
8000f814:	85b6                	mv	a1,a3
8000f816:	853e                	mv	a0,a5
8000f818:	4d4020ef          	jal	80011cec <memcpy>
$$ |  $$ |$$ |      $$ |\\$  /$$ |$$ |$$ |      $$ |      $$ |  $$ |\n\
$$ |  $$ |$$ |      $$ | \\_/ $$ |$$ |\\$$$$$$$\\ $$ |      \\$$$$$$  |\n\
\\__|  \\__|\\__|      \\__|     \\__|\\__| \\_______|\\__|       \\______/\n\
----------------------------------------------------------------------\n"};
#ifdef SDK_VERSION_STRING
    printf("hpm_sdk: %s\n", SDK_VERSION_STRING);
8000f81c:	29c18593          	add	a1,gp,668 # 8000e11c <.LC16>
8000f820:	2a418513          	add	a0,gp,676 # 8000e124 <.LC17>
8000f824:	624020ef          	jal	80011e48 <printf>
#endif
    printf("%s", banner);
8000f828:	878a                	mv	a5,sp
8000f82a:	85be                	mv	a1,a5
8000f82c:	2b418513          	add	a0,gp,692 # 8000e134 <.LC18>
8000f830:	618020ef          	jal	80011e48 <printf>
}
8000f834:	0001                	nop
8000f836:	27c12083          	lw	ra,636(sp)
8000f83a:	28010113          	add	sp,sp,640
8000f83e:	8082                	ret

Disassembly of section .text.board_timer_create:

8000f840 <board_timer_create>:
        timer_cb();
    }
}

void board_timer_create(uint32_t ms, board_timer_cb cb)
{
8000f840:	7159                	add	sp,sp,-112
8000f842:	d686                	sw	ra,108(sp)
8000f844:	c62a                	sw	a0,12(sp)
8000f846:	c42e                	sw	a1,8(sp)
    uint32_t gptmr_freq;
    gptmr_channel_config_t config;

    timer_cb = cb;
8000f848:	4722                	lw	a4,8(sp)
8000f84a:	86e22e23          	sw	a4,-1924(tp) # fffff87c <__APB_SRAM_segment_end__+0xbf0d87c>
    gptmr_channel_get_default_config(BOARD_CALLBACK_TIMER, &config);
8000f84e:	081c                	add	a5,sp,16
8000f850:	85be                	mv	a1,a5
8000f852:	f301c537          	lui	a0,0xf301c
8000f856:	3fd000ef          	jal	80010452 <gptmr_channel_get_default_config>

    clock_add_to_group(BOARD_CALLBACK_TIMER_CLK_NAME, 0);
8000f85a:	4581                	li	a1,0
8000f85c:	012107b7          	lui	a5,0x1210
8000f860:	01278513          	add	a0,a5,18 # 1210012 <__SHARE_RAM_segment_end__+0x90012>
8000f864:	3119                	jal	8000f46a <clock_add_to_group>
    gptmr_freq = clock_get_frequency(BOARD_CALLBACK_TIMER_CLK_NAME);
8000f866:	012107b7          	lui	a5,0x1210
8000f86a:	01278513          	add	a0,a5,18 # 1210012 <__SHARE_RAM_segment_end__+0x90012>
8000f86e:	3ac5                	jal	8000f25e <clock_get_frequency>
8000f870:	ceaa                	sw	a0,92(sp)

    config.reload = gptmr_freq / 1000 * ms;
8000f872:	4776                	lw	a4,92(sp)
8000f874:	3e800793          	li	a5,1000
8000f878:	02f75733          	divu	a4,a4,a5
8000f87c:	47b2                	lw	a5,12(sp)
8000f87e:	02f707b3          	mul	a5,a4,a5
8000f882:	ce3e                	sw	a5,28(sp)
    gptmr_channel_config(BOARD_CALLBACK_TIMER, BOARD_CALLBACK_TIMER_CH, &config, false);
8000f884:	081c                	add	a5,sp,16
8000f886:	4681                	li	a3,0
8000f888:	863e                	mv	a2,a5
8000f88a:	4585                	li	a1,1
8000f88c:	f301c537          	lui	a0,0xf301c
8000f890:	435000ef          	jal	800104c4 <gptmr_channel_config>
    gptmr_enable_irq(BOARD_CALLBACK_TIMER, GPTMR_CH_RLD_IRQ_MASK(BOARD_CALLBACK_TIMER_CH));
8000f894:	45c1                	li	a1,16
8000f896:	f301c537          	lui	a0,0xf301c
8000f89a:	354030ef          	jal	80012bee <gptmr_enable_irq>
8000f89e:	04300793          	li	a5,67
8000f8a2:	de3e                	sw	a5,60(sp)
8000f8a4:	4785                	li	a5,1
8000f8a6:	dc3e                	sw	a5,56(sp)
8000f8a8:	e40007b7          	lui	a5,0xe4000
8000f8ac:	da3e                	sw	a5,52(sp)
8000f8ae:	57f2                	lw	a5,60(sp)
8000f8b0:	d83e                	sw	a5,48(sp)
8000f8b2:	57e2                	lw	a5,56(sp)
8000f8b4:	d63e                	sw	a5,44(sp)

8000f8b6 <.LBB22>:
ATTR_ALWAYS_INLINE static inline void __plic_set_irq_priority(uint32_t base,
                                               uint32_t irq,
                                               uint32_t priority)
{
    volatile uint32_t *priority_ptr = (volatile uint32_t *)(base +
            HPM_PLIC_PRIORITY_OFFSET + ((irq-1) << HPM_PLIC_PRIORITY_SHIFT_PER_SOURCE));
8000f8b6:	57c2                	lw	a5,48(sp)
8000f8b8:	17fd                	add	a5,a5,-1 # e3ffffff <__FLASH_segment_end__+0x637fffff>
8000f8ba:	00279713          	sll	a4,a5,0x2
8000f8be:	57d2                	lw	a5,52(sp)
8000f8c0:	97ba                	add	a5,a5,a4
8000f8c2:	0791                	add	a5,a5,4
    volatile uint32_t *priority_ptr = (volatile uint32_t *)(base +
8000f8c4:	d43e                	sw	a5,40(sp)
    *priority_ptr = priority;
8000f8c6:	57a2                	lw	a5,40(sp)
8000f8c8:	5732                	lw	a4,44(sp)
8000f8ca:	c398                	sw	a4,0(a5)
}
8000f8cc:	0001                	nop

8000f8ce <.LBE24>:
 * @param[in] priority Priority of interrupt
 */
ATTR_ALWAYS_INLINE static inline void intc_set_irq_priority(uint32_t irq, uint32_t priority)
{
    __plic_set_irq_priority(HPM_PLIC_BASE, irq, priority);
}
8000f8ce:	0001                	nop
8000f8d0:	cc82                	sw	zero,88(sp)
8000f8d2:	04300793          	li	a5,67
8000f8d6:	cabe                	sw	a5,84(sp)
8000f8d8:	e40007b7          	lui	a5,0xe4000
8000f8dc:	c8be                	sw	a5,80(sp)
8000f8de:	47e6                	lw	a5,88(sp)
8000f8e0:	c6be                	sw	a5,76(sp)
8000f8e2:	47d6                	lw	a5,84(sp)
8000f8e4:	c4be                	sw	a5,72(sp)

8000f8e6 <.LBB26>:
                                                        uint32_t target,
                                                        uint32_t irq)
{
    volatile uint32_t *current_ptr = (volatile uint32_t *)(base +
            HPM_PLIC_ENABLE_OFFSET +
            (target << HPM_PLIC_ENABLE_SHIFT_PER_TARGET) +
8000f8e6:	47b6                	lw	a5,76(sp)
8000f8e8:	00779713          	sll	a4,a5,0x7
            HPM_PLIC_ENABLE_OFFSET +
8000f8ec:	47c6                	lw	a5,80(sp)
8000f8ee:	973e                	add	a4,a4,a5
            ((irq >> 5) << 2));
8000f8f0:	47a6                	lw	a5,72(sp)
8000f8f2:	8395                	srl	a5,a5,0x5
8000f8f4:	078a                	sll	a5,a5,0x2
            (target << HPM_PLIC_ENABLE_SHIFT_PER_TARGET) +
8000f8f6:	973e                	add	a4,a4,a5
8000f8f8:	6789                	lui	a5,0x2
8000f8fa:	97ba                	add	a5,a5,a4
    volatile uint32_t *current_ptr = (volatile uint32_t *)(base +
8000f8fc:	c2be                	sw	a5,68(sp)
    uint32_t current = *current_ptr;
8000f8fe:	4796                	lw	a5,68(sp)
8000f900:	439c                	lw	a5,0(a5)
8000f902:	c0be                	sw	a5,64(sp)
    current = current | (1 << (irq & 0x1F));
8000f904:	47a6                	lw	a5,72(sp)
8000f906:	8bfd                	and	a5,a5,31
8000f908:	4705                	li	a4,1
8000f90a:	00f717b3          	sll	a5,a4,a5
8000f90e:	873e                	mv	a4,a5
8000f910:	4786                	lw	a5,64(sp)
8000f912:	8fd9                	or	a5,a5,a4
8000f914:	c0be                	sw	a5,64(sp)
    *current_ptr = current;
8000f916:	4796                	lw	a5,68(sp)
8000f918:	4706                	lw	a4,64(sp)
8000f91a:	c398                	sw	a4,0(a5)
}
8000f91c:	0001                	nop

8000f91e <.LBE28>:
}
8000f91e:	0001                	nop

8000f920 <.LBE26>:
    intc_m_enable_irq_with_priority(BOARD_CALLBACK_TIMER_IRQ, 1);

    gptmr_start_counter(BOARD_CALLBACK_TIMER, BOARD_CALLBACK_TIMER_CH);
8000f920:	4585                	li	a1,1
8000f922:	f301c537          	lui	a0,0xf301c
8000f926:	31c030ef          	jal	80012c42 <gptmr_start_counter>
}
8000f92a:	0001                	nop
8000f92c:	50b6                	lw	ra,108(sp)
8000f92e:	6165                	add	sp,sp,112
8000f930:	8082                	ret

Disassembly of section .text.board_init_pmp:

8000f932 <board_init_pmp>:
        clock_add_to_group(clock_usb0, 0);
    }
}

void board_init_pmp(void)
{
8000f932:	712d                	add	sp,sp,-288
8000f934:	10112e23          	sw	ra,284(sp)
    uint32_t start_addr;
    uint32_t end_addr;
    uint32_t length;
    pmp_entry_t pmp_entry[16];
    uint8_t index = 0;
8000f938:	100107a3          	sb	zero,271(sp)

    /* Init noncachable memory */
    extern uint32_t __noncacheable_start__[];
    extern uint32_t __noncacheable_end__[];
    start_addr = (uint32_t) __noncacheable_start__;
8000f93c:	40c007b7          	lui	a5,0x40c00
8000f940:	00078793          	mv	a5,a5
8000f944:	10f12423          	sw	a5,264(sp)
    end_addr = (uint32_t) __noncacheable_end__;
8000f948:	410007b7          	lui	a5,0x41000
8000f94c:	00078793          	mv	a5,a5
8000f950:	10f12223          	sw	a5,260(sp)
    length = end_addr - start_addr;
8000f954:	10412703          	lw	a4,260(sp)
8000f958:	10812783          	lw	a5,264(sp)
8000f95c:	40f707b3          	sub	a5,a4,a5
8000f960:	10f12023          	sw	a5,256(sp)
    if (length > 0) {
8000f964:	10012783          	lw	a5,256(sp)
8000f968:	cbe1                	beqz	a5,8000fa38 <.L145>
        /* Ensure the address and the length are power of 2 aligned */
        assert((length & (length - 1U)) == 0U);
8000f96a:	10012783          	lw	a5,256(sp)
8000f96e:	fff78713          	add	a4,a5,-1 # 40ffffff <__NONCACHEABLE_RAM_segment_used_end__+0x3fffdf>
8000f972:	10012783          	lw	a5,256(sp)
8000f976:	8ff9                	and	a5,a5,a4
8000f978:	cb89                	beqz	a5,8000f98a <.L146>
8000f97a:	26400613          	li	a2,612
8000f97e:	5c418593          	add	a1,gp,1476 # 8000e444 <.LC24>
8000f982:	60418513          	add	a0,gp,1540 # 8000e484 <.LC25>
8000f986:	6b9040ef          	jal	8001483e <__SEGGER_RTL_X_assert>

8000f98a <.L146>:
        assert((start_addr & (length - 1U)) == 0U);
8000f98a:	10012783          	lw	a5,256(sp)
8000f98e:	fff78713          	add	a4,a5,-1
8000f992:	10812783          	lw	a5,264(sp)
8000f996:	8ff9                	and	a5,a5,a4
8000f998:	cb89                	beqz	a5,8000f9aa <.L147>
8000f99a:	26500613          	li	a2,613
8000f99e:	5c418593          	add	a1,gp,1476 # 8000e444 <.LC24>
8000f9a2:	62418513          	add	a0,gp,1572 # 8000e4a4 <.LC26>
8000f9a6:	699040ef          	jal	8001483e <__SEGGER_RTL_X_assert>

8000f9aa <.L147>:
        pmp_entry[index].pmp_addr = PMP_NAPOT_ADDR(start_addr, length);
8000f9aa:	10812783          	lw	a5,264(sp)
8000f9ae:	0027d713          	srl	a4,a5,0x2
8000f9b2:	10012783          	lw	a5,256(sp)
8000f9b6:	17fd                	add	a5,a5,-1
8000f9b8:	838d                	srl	a5,a5,0x3
8000f9ba:	00f766b3          	or	a3,a4,a5
8000f9be:	10012783          	lw	a5,256(sp)
8000f9c2:	838d                	srl	a5,a5,0x3
8000f9c4:	fff7c713          	not	a4,a5
8000f9c8:	10f14783          	lbu	a5,271(sp)
8000f9cc:	8f75                	and	a4,a4,a3
8000f9ce:	0792                	sll	a5,a5,0x4
8000f9d0:	11078793          	add	a5,a5,272
8000f9d4:	978a                	add	a5,a5,sp
8000f9d6:	eee7aa23          	sw	a4,-268(a5)
        pmp_entry[index].pmp_cfg.val = PMP_CFG(READ_EN, WRITE_EN, EXECUTE_EN, ADDR_MATCH_NAPOT, REG_UNLOCK);
8000f9da:	10f14783          	lbu	a5,271(sp)
8000f9de:	0792                	sll	a5,a5,0x4
8000f9e0:	11078793          	add	a5,a5,272
8000f9e4:	978a                	add	a5,a5,sp
8000f9e6:	477d                	li	a4,31
8000f9e8:	eee78823          	sb	a4,-272(a5)
        pmp_entry[index].pma_addr = PMA_NAPOT_ADDR(start_addr, length);
8000f9ec:	10812783          	lw	a5,264(sp)
8000f9f0:	0027d713          	srl	a4,a5,0x2
8000f9f4:	10012783          	lw	a5,256(sp)
8000f9f8:	17fd                	add	a5,a5,-1
8000f9fa:	838d                	srl	a5,a5,0x3
8000f9fc:	00f766b3          	or	a3,a4,a5
8000fa00:	10012783          	lw	a5,256(sp)
8000fa04:	838d                	srl	a5,a5,0x3
8000fa06:	fff7c713          	not	a4,a5
8000fa0a:	10f14783          	lbu	a5,271(sp)
8000fa0e:	8f75                	and	a4,a4,a3
8000fa10:	0792                	sll	a5,a5,0x4
8000fa12:	11078793          	add	a5,a5,272
8000fa16:	978a                	add	a5,a5,sp
8000fa18:	eee7ae23          	sw	a4,-260(a5)
        pmp_entry[index].pma_cfg.val = PMA_CFG(ADDR_MATCH_NAPOT, MEM_TYPE_MEM_NON_CACHE_BUF, AMO_EN);
8000fa1c:	10f14783          	lbu	a5,271(sp)
8000fa20:	0792                	sll	a5,a5,0x4
8000fa22:	11078793          	add	a5,a5,272
8000fa26:	978a                	add	a5,a5,sp
8000fa28:	473d                	li	a4,15
8000fa2a:	eee78c23          	sb	a4,-264(a5)
        index++;
8000fa2e:	10f14783          	lbu	a5,271(sp)
8000fa32:	0785                	add	a5,a5,1
8000fa34:	10f107a3          	sb	a5,271(sp)

8000fa38 <.L145>:
    }

    /* Init share memory */
    extern uint32_t __share_mem_start__[];
    extern uint32_t __share_mem_end__[];
    start_addr = (uint32_t)__share_mem_start__;
8000fa38:	0117c7b7          	lui	a5,0x117c
8000fa3c:	00078793          	mv	a5,a5
8000fa40:	10f12423          	sw	a5,264(sp)
    end_addr = (uint32_t)__share_mem_end__;
8000fa44:	011807b7          	lui	a5,0x1180
8000fa48:	00078793          	mv	a5,a5
8000fa4c:	10f12223          	sw	a5,260(sp)
    length = end_addr - start_addr;
8000fa50:	10412703          	lw	a4,260(sp)
8000fa54:	10812783          	lw	a5,264(sp)
8000fa58:	40f707b3          	sub	a5,a4,a5
8000fa5c:	10f12023          	sw	a5,256(sp)
    if (length > 0) {
8000fa60:	10012783          	lw	a5,256(sp)
8000fa64:	cbe1                	beqz	a5,8000fb34 <.L148>
        /* Ensure the address and the length are power of 2 aligned */
        assert((length & (length - 1U)) == 0U);
8000fa66:	10012783          	lw	a5,256(sp)
8000fa6a:	fff78713          	add	a4,a5,-1 # 117ffff <__SHARE_RAM_segment_used_end__+0x109f>
8000fa6e:	10012783          	lw	a5,256(sp)
8000fa72:	8ff9                	and	a5,a5,a4
8000fa74:	cb89                	beqz	a5,8000fa86 <.L149>
8000fa76:	27500613          	li	a2,629
8000fa7a:	5c418593          	add	a1,gp,1476 # 8000e444 <.LC24>
8000fa7e:	60418513          	add	a0,gp,1540 # 8000e484 <.LC25>
8000fa82:	5bd040ef          	jal	8001483e <__SEGGER_RTL_X_assert>

8000fa86 <.L149>:
        assert((start_addr & (length - 1U)) == 0U);
8000fa86:	10012783          	lw	a5,256(sp)
8000fa8a:	fff78713          	add	a4,a5,-1
8000fa8e:	10812783          	lw	a5,264(sp)
8000fa92:	8ff9                	and	a5,a5,a4
8000fa94:	cb89                	beqz	a5,8000faa6 <.L150>
8000fa96:	27600613          	li	a2,630
8000fa9a:	5c418593          	add	a1,gp,1476 # 8000e444 <.LC24>
8000fa9e:	62418513          	add	a0,gp,1572 # 8000e4a4 <.LC26>
8000faa2:	59d040ef          	jal	8001483e <__SEGGER_RTL_X_assert>

8000faa6 <.L150>:
        pmp_entry[index].pmp_addr = PMP_NAPOT_ADDR(start_addr, length);
8000faa6:	10812783          	lw	a5,264(sp)
8000faaa:	0027d713          	srl	a4,a5,0x2
8000faae:	10012783          	lw	a5,256(sp)
8000fab2:	17fd                	add	a5,a5,-1
8000fab4:	838d                	srl	a5,a5,0x3
8000fab6:	00f766b3          	or	a3,a4,a5
8000faba:	10012783          	lw	a5,256(sp)
8000fabe:	838d                	srl	a5,a5,0x3
8000fac0:	fff7c713          	not	a4,a5
8000fac4:	10f14783          	lbu	a5,271(sp)
8000fac8:	8f75                	and	a4,a4,a3
8000faca:	0792                	sll	a5,a5,0x4
8000facc:	11078793          	add	a5,a5,272
8000fad0:	978a                	add	a5,a5,sp
8000fad2:	eee7aa23          	sw	a4,-268(a5)
        pmp_entry[index].pmp_cfg.val = PMP_CFG(READ_EN, WRITE_EN, EXECUTE_EN, ADDR_MATCH_NAPOT, REG_UNLOCK);
8000fad6:	10f14783          	lbu	a5,271(sp)
8000fada:	0792                	sll	a5,a5,0x4
8000fadc:	11078793          	add	a5,a5,272
8000fae0:	978a                	add	a5,a5,sp
8000fae2:	477d                	li	a4,31
8000fae4:	eee78823          	sb	a4,-272(a5)
        pmp_entry[index].pma_addr = PMA_NAPOT_ADDR(start_addr, length);
8000fae8:	10812783          	lw	a5,264(sp)
8000faec:	0027d713          	srl	a4,a5,0x2
8000faf0:	10012783          	lw	a5,256(sp)
8000faf4:	17fd                	add	a5,a5,-1
8000faf6:	838d                	srl	a5,a5,0x3
8000faf8:	00f766b3          	or	a3,a4,a5
8000fafc:	10012783          	lw	a5,256(sp)
8000fb00:	838d                	srl	a5,a5,0x3
8000fb02:	fff7c713          	not	a4,a5
8000fb06:	10f14783          	lbu	a5,271(sp)
8000fb0a:	8f75                	and	a4,a4,a3
8000fb0c:	0792                	sll	a5,a5,0x4
8000fb0e:	11078793          	add	a5,a5,272
8000fb12:	978a                	add	a5,a5,sp
8000fb14:	eee7ae23          	sw	a4,-260(a5)
        pmp_entry[index].pma_cfg.val = PMA_CFG(ADDR_MATCH_NAPOT, MEM_TYPE_MEM_NON_CACHE_BUF, AMO_EN);
8000fb18:	10f14783          	lbu	a5,271(sp)
8000fb1c:	0792                	sll	a5,a5,0x4
8000fb1e:	11078793          	add	a5,a5,272
8000fb22:	978a                	add	a5,a5,sp
8000fb24:	473d                	li	a4,15
8000fb26:	eee78c23          	sb	a4,-264(a5)
        index++;
8000fb2a:	10f14783          	lbu	a5,271(sp)
8000fb2e:	0785                	add	a5,a5,1
8000fb30:	10f107a3          	sb	a5,271(sp)

8000fb34 <.L148>:
    }

    pmp_config(&pmp_entry[0], index);
8000fb34:	10f14703          	lbu	a4,271(sp)
8000fb38:	878a                	mv	a5,sp
8000fb3a:	85ba                	mv	a1,a4
8000fb3c:	853e                	mv	a0,a5
8000fb3e:	2fd1                	jal	80010312 <pmp_config>
}
8000fb40:	0001                	nop
8000fb42:	11c12083          	lw	ra,284(sp)
8000fb46:	6115                	add	sp,sp,288
8000fb48:	8082                	ret

Disassembly of section .text.board_init_clock:

8000fb4a <board_init_clock>:

void board_init_clock(void)
{
8000fb4a:	1101                	add	sp,sp,-32
8000fb4c:	ce06                	sw	ra,28(sp)
    uint32_t cpu0_freq = clock_get_frequency(clock_cpu0);
8000fb4e:	4501                	li	a0,0
8000fb50:	f0eff0ef          	jal	8000f25e <clock_get_frequency>
8000fb54:	c62a                	sw	a0,12(sp)
    if (cpu0_freq == PLLCTL_SOC_PLL_REFCLK_FREQ) {
8000fb56:	4732                	lw	a4,12(sp)
8000fb58:	016e37b7          	lui	a5,0x16e3
8000fb5c:	60078793          	add	a5,a5,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
8000fb60:	00f71e63          	bne	a4,a5,8000fb7c <.L152>
        /* Configure the External OSC ramp-up time: ~9ms */
        pllctl_xtal_set_rampup_time(HPM_PLLCTL, 32UL * 1000UL * 9U);
8000fb64:	000467b7          	lui	a5,0x46
8000fb68:	50078593          	add	a1,a5,1280 # 46500 <__DLM_segment_size__+0x6500>
8000fb6c:	f4100537          	lui	a0,0xf4100
8000fb70:	3cbd                	jal	8000f5ee <pllctl_xtal_set_rampup_time>

        /* Select clock setting preset1 */
        sysctl_clock_set_preset(HPM_SYSCTL, sysctl_preset_1);
8000fb72:	4589                	li	a1,2
8000fb74:	f4000537          	lui	a0,0xf4000
8000fb78:	04a030ef          	jal	80012bc2 <sysctl_clock_set_preset>

8000fb7c <.L152>:
    }

    /* Add clocks to group 0 */
    clock_add_to_group(clock_cpu0, 0);
8000fb7c:	4581                	li	a1,0
8000fb7e:	4501                	li	a0,0
8000fb80:	30ed                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_mchtmr0, 0);
8000fb82:	4581                	li	a1,0
8000fb84:	010807b7          	lui	a5,0x1080
8000fb88:	00178513          	add	a0,a5,1 # 1080001 <__RAL_global_locale+0x1>
8000fb8c:	38f9                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_axi0, 0);
8000fb8e:	4581                	li	a1,0
8000fb90:	010107b7          	lui	a5,0x1010
8000fb94:	00478513          	add	a0,a5,4 # 1010004 <_extram_size+0x10004>
8000fb98:	38c9                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_axi1, 0);
8000fb9a:	4581                	li	a1,0
8000fb9c:	010207b7          	lui	a5,0x1020
8000fba0:	00578513          	add	a0,a5,5 # 1020005 <_extram_size+0x20005>
8000fba4:	30d9                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_axi2, 0);
8000fba6:	4581                	li	a1,0
8000fba8:	010307b7          	lui	a5,0x1030
8000fbac:	00678513          	add	a0,a5,6 # 1030006 <_extram_size+0x30006>
8000fbb0:	386d                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_ahb, 0);
8000fbb2:	4581                	li	a1,0
8000fbb4:	010007b7          	lui	a5,0x1000
8000fbb8:	00778513          	add	a0,a5,7 # 1000007 <_extram_size+0x7>
8000fbbc:	307d                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_xdma, 0);
8000fbbe:	4581                	li	a1,0
8000fbc0:	011207b7          	lui	a5,0x1120
8000fbc4:	60178513          	add	a0,a5,1537 # 1120601 <__thread_pointer$+0x9fe01>
8000fbc8:	304d                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_hdma, 0);
8000fbca:	4581                	li	a1,0
8000fbcc:	011107b7          	lui	a5,0x1110
8000fbd0:	50478513          	add	a0,a5,1284 # 1110504 <__thread_pointer$+0x8fd04>
8000fbd4:	3859                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_xpi0, 0);
8000fbd6:	4581                	li	a1,0
8000fbd8:	010c07b7          	lui	a5,0x10c0
8000fbdc:	00978513          	add	a0,a5,9 # 10c0009 <__thread_pointer$+0x3f809>
8000fbe0:	3069                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_xpi1, 0);
8000fbe2:	4581                	li	a1,0
8000fbe4:	010d07b7          	lui	a5,0x10d0
8000fbe8:	00a78513          	add	a0,a5,10 # 10d000a <__thread_pointer$+0x4f80a>
8000fbec:	38bd                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_ram0, 0);
8000fbee:	4581                	li	a1,0
8000fbf0:	010a07b7          	lui	a5,0x10a0
8000fbf4:	60378513          	add	a0,a5,1539 # 10a0603 <__thread_pointer$+0x1fe03>
8000fbf8:	388d                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_ram1, 0);
8000fbfa:	4581                	li	a1,0
8000fbfc:	010b07b7          	lui	a5,0x10b0
8000fc00:	60478513          	add	a0,a5,1540 # 10b0604 <__thread_pointer$+0x2fe04>
8000fc04:	309d                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_lmm0, 0);
8000fc06:	4581                	li	a1,0
8000fc08:	010617b7          	lui	a5,0x1061
8000fc0c:	90078513          	add	a0,a5,-1792 # 1060900 <_extram_size+0x60900>
8000fc10:	38a9                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_lmm1, 0);
8000fc12:	4581                	li	a1,0
8000fc14:	010717b7          	lui	a5,0x1071
8000fc18:	a0078513          	add	a0,a5,-1536 # 1070a00 <_extram_size+0x70a00>
8000fc1c:	30b9                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_gpio, 0);
8000fc1e:	4581                	li	a1,0
8000fc20:	011307b7          	lui	a5,0x1130
8000fc24:	50178513          	add	a0,a5,1281 # 1130501 <__thread_pointer$+0xafd01>
8000fc28:	3089                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_mot0, 0);
8000fc2a:	4581                	li	a1,0
8000fc2c:	014b07b7          	lui	a5,0x14b0
8000fc30:	50678513          	add	a0,a5,1286 # 14b0506 <__SHARE_RAM_segment_end__+0x330506>
8000fc34:	381d                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_mot1, 0);
8000fc36:	4581                	li	a1,0
8000fc38:	014c07b7          	lui	a5,0x14c0
8000fc3c:	50778513          	add	a0,a5,1287 # 14c0507 <__SHARE_RAM_segment_end__+0x340507>
8000fc40:	302d                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_mot2, 0);
8000fc42:	4581                	li	a1,0
8000fc44:	014d07b7          	lui	a5,0x14d0
8000fc48:	50878513          	add	a0,a5,1288 # 14d0508 <__SHARE_RAM_segment_end__+0x350508>
8000fc4c:	3839                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_mot3, 0);
8000fc4e:	4581                	li	a1,0
8000fc50:	014e07b7          	lui	a5,0x14e0
8000fc54:	50978513          	add	a0,a5,1289 # 14e0509 <__SHARE_RAM_segment_end__+0x360509>
8000fc58:	3809                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_synt, 0);
8000fc5a:	4581                	li	a1,0
8000fc5c:	014a07b7          	lui	a5,0x14a0
8000fc60:	50c78513          	add	a0,a5,1292 # 14a050c <__SHARE_RAM_segment_end__+0x32050c>
8000fc64:	3019                	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_ptpc, 0);
8000fc66:	4581                	li	a1,0
8000fc68:	013e07b7          	lui	a5,0x13e0
8000fc6c:	02f78513          	add	a0,a5,47 # 13e002f <__SHARE_RAM_segment_end__+0x26002f>
8000fc70:	ffaff0ef          	jal	8000f46a <clock_add_to_group>
    /* Connect Group0 to CPU0 */
    clock_connect_group_to_cpu(0, 0);
8000fc74:	4581                	li	a1,0
8000fc76:	4501                	li	a0,0
8000fc78:	333020ef          	jal	800127aa <clock_connect_group_to_cpu>

    /* Add clocks to Group1 */
    clock_add_to_group(clock_cpu1, 1);
8000fc7c:	4585                	li	a1,1
8000fc7e:	000807b7          	lui	a5,0x80
8000fc82:	00278513          	add	a0,a5,2 # 80002 <__DLM_segment_start__+0x2>
8000fc86:	fe4ff0ef          	jal	8000f46a <clock_add_to_group>
    clock_add_to_group(clock_mchtmr1, 1);
8000fc8a:	4585                	li	a1,1
8000fc8c:	010907b7          	lui	a5,0x1090
8000fc90:	00378513          	add	a0,a5,3 # 1090003 <__thread_pointer$+0xf803>
8000fc94:	fd6ff0ef          	jal	8000f46a <clock_add_to_group>
    /* Connect Group1 to CPU1 */
    clock_connect_group_to_cpu(1, 1);
8000fc98:	4585                	li	a1,1
8000fc9a:	4505                	li	a0,1
8000fc9c:	30f020ef          	jal	800127aa <clock_connect_group_to_cpu>

    /* Bump up DCDC voltage to 1275mv */
    pcfg_dcdc_set_voltage(HPM_PCFG, 1275);
8000fca0:	4fb00593          	li	a1,1275
8000fca4:	f40c4537          	lui	a0,0xf40c4
8000fca8:	1b7040ef          	jal	8001465e <pcfg_dcdc_set_voltage>
    pcfg_dcdc_switch_to_dcm_mode(HPM_PCFG);
8000fcac:	f40c4537          	lui	a0,0xf40c4
8000fcb0:	3295                	jal	8000f614 <pcfg_dcdc_switch_to_dcm_mode>

    if (status_success != pllctl_init_int_pll_with_freq(HPM_PLLCTL, 0, BOARD_CPU_FREQ)) {
8000fcb2:	30a337b7          	lui	a5,0x30a33
8000fcb6:	c0078613          	add	a2,a5,-1024 # 30a32c00 <__SHARE_RAM_segment_end__+0x2f8b2c00>
8000fcba:	4581                	li	a1,0
8000fcbc:	f4100537          	lui	a0,0xf4100
8000fcc0:	779030ef          	jal	80013c38 <pllctl_init_int_pll_with_freq>
8000fcc4:	87aa                	mv	a5,a0
8000fcc6:	cb91                	beqz	a5,8000fcda <.L153>
        printf("Failed to set pll0_clk0 to %ldHz\n", BOARD_CPU_FREQ);
8000fcc8:	30a337b7          	lui	a5,0x30a33
8000fccc:	c0078593          	add	a1,a5,-1024 # 30a32c00 <__SHARE_RAM_segment_end__+0x2f8b2c00>
8000fcd0:	64818513          	add	a0,gp,1608 # 8000e4c8 <.LC27>
8000fcd4:	174020ef          	jal	80011e48 <printf>

8000fcd8 <.L154>:
        while (1) {
8000fcd8:	a001                	j	8000fcd8 <.L154>

8000fcda <.L153>:
        }
    }

    clock_set_source_divider(clock_cpu0, clk_src_pll0_clk0, 1);
8000fcda:	4605                	li	a2,1
8000fcdc:	4585                	li	a1,1
8000fcde:	4501                	li	a0,0
8000fce0:	eb0ff0ef          	jal	8000f390 <clock_set_source_divider>
    clock_set_source_divider(clock_cpu1, clk_src_pll0_clk0, 1);
8000fce4:	4605                	li	a2,1
8000fce6:	4585                	li	a1,1
8000fce8:	000807b7          	lui	a5,0x80
8000fcec:	00278513          	add	a0,a5,2 # 80002 <__DLM_segment_start__+0x2>
8000fcf0:	ea0ff0ef          	jal	8000f390 <clock_set_source_divider>
    clock_update_core_clock();
8000fcf4:	fb0ff0ef          	jal	8000f4a4 <clock_update_core_clock>

    clock_set_source_divider(clock_ahb, clk_src_pll1_clk1, 2); /*200m hz*/
8000fcf8:	4609                	li	a2,2
8000fcfa:	458d                	li	a1,3
8000fcfc:	010007b7          	lui	a5,0x1000
8000fd00:	00778513          	add	a0,a5,7 # 1000007 <_extram_size+0x7>
8000fd04:	e8cff0ef          	jal	8000f390 <clock_set_source_divider>
    clock_set_source_divider(clock_mchtmr0, clk_src_osc24m, 1);
8000fd08:	4605                	li	a2,1
8000fd0a:	4581                	li	a1,0
8000fd0c:	010807b7          	lui	a5,0x1080
8000fd10:	00178513          	add	a0,a5,1 # 1080001 <__RAL_global_locale+0x1>
8000fd14:	e7cff0ef          	jal	8000f390 <clock_set_source_divider>
    clock_set_source_divider(clock_mchtmr1, clk_src_osc24m, 1);
8000fd18:	4605                	li	a2,1
8000fd1a:	4581                	li	a1,0
8000fd1c:	010907b7          	lui	a5,0x1090
8000fd20:	00378513          	add	a0,a5,3 # 1090003 <__thread_pointer$+0xf803>
8000fd24:	e6cff0ef          	jal	8000f390 <clock_set_source_divider>
}
8000fd28:	0001                	nop
8000fd2a:	40f2                	lw	ra,28(sp)
8000fd2c:	6105                	add	sp,sp,32
8000fd2e:	8082                	ret

Disassembly of section .text.uart_default_config:

8000fd30 <uart_default_config>:
#endif

#define HPM_UART_BAUDRATE_SCALE (1000U)

void uart_default_config(UART_Type *ptr, uart_config_t *config)
{
8000fd30:	1141                	add	sp,sp,-16
8000fd32:	c62a                	sw	a0,12(sp)
8000fd34:	c42e                	sw	a1,8(sp)
    (void) ptr;
    config->baudrate = 115200;
8000fd36:	47a2                	lw	a5,8(sp)
8000fd38:	6771                	lui	a4,0x1c
8000fd3a:	20070713          	add	a4,a4,512 # 1c200 <__FLASH_segment_used_size__+0x89a8>
8000fd3e:	c3d8                	sw	a4,4(a5)
    config->word_length = word_length_8_bits;
8000fd40:	47a2                	lw	a5,8(sp)
8000fd42:	470d                	li	a4,3
8000fd44:	00e784a3          	sb	a4,9(a5)
    config->parity = parity_none;
8000fd48:	47a2                	lw	a5,8(sp)
8000fd4a:	00078523          	sb	zero,10(a5)
    config->num_of_stop_bits = stop_bits_1;
8000fd4e:	47a2                	lw	a5,8(sp)
8000fd50:	00078423          	sb	zero,8(a5)
    config->fifo_enable = true;
8000fd54:	47a2                	lw	a5,8(sp)
8000fd56:	4705                	li	a4,1
8000fd58:	00e78723          	sb	a4,14(a5)
    config->rx_fifo_level = uart_rx_fifo_trg_not_empty;
8000fd5c:	47a2                	lw	a5,8(sp)
8000fd5e:	00078623          	sb	zero,12(a5)
    config->tx_fifo_level = uart_tx_fifo_trg_not_full;
8000fd62:	47a2                	lw	a5,8(sp)
8000fd64:	000785a3          	sb	zero,11(a5)
    config->dma_enable = false;
8000fd68:	47a2                	lw	a5,8(sp)
8000fd6a:	000786a3          	sb	zero,13(a5)
    config->modem_config.auto_flow_ctrl_en = false;
8000fd6e:	47a2                	lw	a5,8(sp)
8000fd70:	000787a3          	sb	zero,15(a5)
    config->modem_config.loop_back_en = false;
8000fd74:	47a2                	lw	a5,8(sp)
8000fd76:	00078823          	sb	zero,16(a5)
    config->modem_config.set_rts_high = false;
8000fd7a:	47a2                	lw	a5,8(sp)
8000fd7c:	000788a3          	sb	zero,17(a5)
    config->txidle_config.threshold = 10; /* 10-bit for typical UART configuration (8-N-1) */
#endif
#if defined(HPM_IP_FEATURE_UART_RX_EN) && (HPM_IP_FEATURE_UART_RX_EN == 1)
    config->rx_enable = true;
#endif
}
8000fd80:	0001                	nop
8000fd82:	0141                	add	sp,sp,16
8000fd84:	8082                	ret

Disassembly of section .text.uart_send_byte:

8000fd86 <uart_send_byte>:

    return status_success;
}

hpm_stat_t uart_send_byte(UART_Type *ptr, uint8_t c)
{
8000fd86:	1101                	add	sp,sp,-32
8000fd88:	c62a                	sw	a0,12(sp)
8000fd8a:	87ae                	mv	a5,a1
8000fd8c:	00f105a3          	sb	a5,11(sp)
    uint32_t retry = 0;
8000fd90:	ce02                	sw	zero,28(sp)

    while (!(ptr->LSR & UART_LSR_THRE_MASK)) {
8000fd92:	a811                	j	8000fda6 <.L48>

8000fd94 <.L51>:
        if (retry > HPM_UART_DRV_RETRY_COUNT) {
8000fd94:	4772                	lw	a4,28(sp)
8000fd96:	6785                	lui	a5,0x1
8000fd98:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
8000fd9c:	00e7eb63          	bltu	a5,a4,8000fdb2 <.L54>
            break;
        }
        retry++;
8000fda0:	47f2                	lw	a5,28(sp)
8000fda2:	0785                	add	a5,a5,1
8000fda4:	ce3e                	sw	a5,28(sp)

8000fda6 <.L48>:
    while (!(ptr->LSR & UART_LSR_THRE_MASK)) {
8000fda6:	47b2                	lw	a5,12(sp)
8000fda8:	5bdc                	lw	a5,52(a5)
8000fdaa:	0207f793          	and	a5,a5,32
8000fdae:	d3fd                	beqz	a5,8000fd94 <.L51>
8000fdb0:	a011                	j	8000fdb4 <.L50>

8000fdb2 <.L54>:
            break;
8000fdb2:	0001                	nop

8000fdb4 <.L50>:
    }

    if (retry > HPM_UART_DRV_RETRY_COUNT) {
8000fdb4:	4772                	lw	a4,28(sp)
8000fdb6:	6785                	lui	a5,0x1
8000fdb8:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
8000fdbc:	00e7f463          	bgeu	a5,a4,8000fdc4 <.L52>
        return status_timeout;
8000fdc0:	478d                	li	a5,3
8000fdc2:	a031                	j	8000fdce <.L53>

8000fdc4 <.L52>:
    }

    ptr->THR = UART_THR_THR_SET(c);
8000fdc4:	00b14703          	lbu	a4,11(sp)
8000fdc8:	47b2                	lw	a5,12(sp)
8000fdca:	d398                	sw	a4,32(a5)
    return status_success;
8000fdcc:	4781                	li	a5,0

8000fdce <.L53>:
}
8000fdce:	853e                	mv	a0,a5
8000fdd0:	6105                	add	sp,sp,32
8000fdd2:	8082                	ret

Disassembly of section .text.femc_enable:

8000fdd4 <femc_enable>:
 * Enable FEMC
 *
 * @param[in] ptr FEMC base address
 */
static inline void femc_enable(FEMC_Type *ptr)
{
8000fdd4:	1141                	add	sp,sp,-16
8000fdd6:	c62a                	sw	a0,12(sp)
    ptr->CTRL &= ~FEMC_CTRL_DIS_MASK;
8000fdd8:	47b2                	lw	a5,12(sp)
8000fdda:	439c                	lw	a5,0(a5)
8000fddc:	ffd7f713          	and	a4,a5,-3
8000fde0:	47b2                	lw	a5,12(sp)
8000fde2:	c398                	sw	a4,0(a5)
}
8000fde4:	0001                	nop
8000fde6:	0141                	add	sp,sp,16
8000fde8:	8082                	ret

Disassembly of section .text.femc_disable:

8000fdea <femc_disable>:
 * Disable FEMC
 *
 * @param[in] ptr FEMC base address
 */
static inline void femc_disable(FEMC_Type *ptr)
{
8000fdea:	1141                	add	sp,sp,-16
8000fdec:	c62a                	sw	a0,12(sp)
    while ((ptr->STAT0 & (uint32_t) FEMC_STAT0_IDLE_MASK) == 0) {
8000fdee:	0001                	nop

8000fdf0 <.L3>:
8000fdf0:	47b2                	lw	a5,12(sp)
8000fdf2:	0c07a783          	lw	a5,192(a5)
8000fdf6:	8b85                	and	a5,a5,1
8000fdf8:	dfe5                	beqz	a5,8000fdf0 <.L3>
    }
    ptr->CTRL |= FEMC_CTRL_DIS_MASK;
8000fdfa:	47b2                	lw	a5,12(sp)
8000fdfc:	439c                	lw	a5,0(a5)
8000fdfe:	0027e713          	or	a4,a5,2
8000fe02:	47b2                	lw	a5,12(sp)
8000fe04:	c398                	sw	a4,0(a5)
}
8000fe06:	0001                	nop
8000fe08:	0141                	add	sp,sp,16
8000fe0a:	8082                	ret

Disassembly of section .text.femc_make_cmd:

8000fe0c <femc_make_cmd>:
    }
    return status_success;
}

static uint32_t femc_make_cmd(uint32_t opcode)
{
8000fe0c:	1141                	add	sp,sp,-16
8000fe0e:	c62a                	sw	a0,12(sp)
    return (opcode & ~FEMC_CMD_WRITE_FLAG) | FEMC_CMD_KEY;
8000fe10:	4732                	lw	a4,12(sp)
8000fe12:	a55a07b7          	lui	a5,0xa55a0
8000fe16:	8fd9                	or	a5,a5,a4
}
8000fe18:	853e                	mv	a0,a5
8000fe1a:	0141                	add	sp,sp,16
8000fe1c:	8082                	ret

Disassembly of section .text.femc_is_write_cmd:

8000fe1e <femc_is_write_cmd>:

static bool femc_is_write_cmd(uint32_t opcode)
{
8000fe1e:	1141                	add	sp,sp,-16
8000fe20:	c62a                	sw	a0,12(sp)
    return ((opcode & FEMC_CMD_WRITE_FLAG) == FEMC_CMD_WRITE_FLAG);
8000fe22:	47b2                	lw	a5,12(sp)
8000fe24:	83fd                	srl	a5,a5,0x1f
8000fe26:	0ff7f793          	zext.b	a5,a5
}
8000fe2a:	853e                	mv	a0,a5
8000fe2c:	0141                	add	sp,sp,16
8000fe2e:	8082                	ret

Disassembly of section .text.femc_issue_ip_cmd:

8000fe30 <femc_issue_ip_cmd>:

uint32_t femc_issue_ip_cmd(FEMC_Type *ptr, uint32_t base_address, femc_cmd_t *cmd)
{
8000fe30:	7179                	add	sp,sp,-48
8000fe32:	d606                	sw	ra,44(sp)
8000fe34:	c62a                	sw	a0,12(sp)
8000fe36:	c42e                	sw	a1,8(sp)
8000fe38:	c232                	sw	a2,4(sp)
    bool read_data = !femc_is_write_cmd(cmd->opcode);
8000fe3a:	4792                	lw	a5,4(sp)
8000fe3c:	439c                	lw	a5,0(a5)
8000fe3e:	853e                	mv	a0,a5
8000fe40:	3ff9                	jal	8000fe1e <femc_is_write_cmd>
8000fe42:	87aa                	mv	a5,a0
8000fe44:	00f037b3          	snez	a5,a5
8000fe48:	0ff7f793          	zext.b	a5,a5
8000fe4c:	0017c793          	xor	a5,a5,1
8000fe50:	0ff7f793          	zext.b	a5,a5
8000fe54:	00f10fa3          	sb	a5,31(sp)
8000fe58:	01f14783          	lbu	a5,31(sp)
8000fe5c:	8b85                	and	a5,a5,1
8000fe5e:	00f10fa3          	sb	a5,31(sp)
    ptr->SADDR = base_address;
8000fe62:	47b2                	lw	a5,12(sp)
8000fe64:	4722                	lw	a4,8(sp)
8000fe66:	08e7a823          	sw	a4,144(a5) # a55a0090 <__FLASH_segment_end__+0x24da0090>
    if (!read_data) {
8000fe6a:	01f14783          	lbu	a5,31(sp)
8000fe6e:	0017c793          	xor	a5,a5,1
8000fe72:	0ff7f793          	zext.b	a5,a5
8000fe76:	c791                	beqz	a5,8000fe82 <.L20>
        ptr->IPTX = cmd->data;
8000fe78:	4792                	lw	a5,4(sp)
8000fe7a:	43d8                	lw	a4,4(a5)
8000fe7c:	47b2                	lw	a5,12(sp)
8000fe7e:	0ae7a023          	sw	a4,160(a5)

8000fe82 <.L20>:
    }
    ptr->IPCMD = femc_make_cmd(cmd->opcode);
8000fe82:	4792                	lw	a5,4(sp)
8000fe84:	439c                	lw	a5,0(a5)
8000fe86:	853e                	mv	a0,a5
8000fe88:	3751                	jal	8000fe0c <femc_make_cmd>
8000fe8a:	872a                	mv	a4,a0
8000fe8c:	47b2                	lw	a5,12(sp)
8000fe8e:	08e7ae23          	sw	a4,156(a5)

    if (femc_ip_cmd_done(ptr) != status_success) {
8000fe92:	4532                	lw	a0,12(sp)
8000fe94:	758030ef          	jal	800135ec <femc_ip_cmd_done>
8000fe98:	87aa                	mv	a5,a0
8000fe9a:	c789                	beqz	a5,8000fea4 <.L21>
        return status_femc_cmd_err;
8000fe9c:	6789                	lui	a5,0x2
8000fe9e:	32978793          	add	a5,a5,809 # 2329 <__APB_SRAM_segment_size__+0x329>
8000fea2:	a811                	j	8000feb6 <.L22>

8000fea4 <.L21>:
    }

    if (read_data) {
8000fea4:	01f14783          	lbu	a5,31(sp)
8000fea8:	c791                	beqz	a5,8000feb4 <.L23>
        cmd->data = ptr->IPRX;
8000feaa:	47b2                	lw	a5,12(sp)
8000feac:	0b07a703          	lw	a4,176(a5)
8000feb0:	4792                	lw	a5,4(sp)
8000feb2:	c3d8                	sw	a4,4(a5)

8000feb4 <.L23>:
    }
    return status_success;
8000feb4:	4781                	li	a5,0

8000feb6 <.L22>:
}
8000feb6:	853e                	mv	a0,a5
8000feb8:	50b2                	lw	ra,44(sp)
8000feba:	6145                	add	sp,sp,48
8000febc:	8082                	ret

Disassembly of section .text.femc_default_config:

8000febe <femc_default_config>:

void femc_default_config(FEMC_Type *ptr, femc_config_t *config)
{
8000febe:	1101                	add	sp,sp,-32
8000fec0:	c62a                	sw	a0,12(sp)
8000fec2:	c42e                	sw	a1,8(sp)
    (void) ptr;
    femc_axi_q_weight_t *q;
    config->dqs = FEMC_DQS_FROM_PAD;
8000fec4:	47a2                	lw	a5,8(sp)
8000fec6:	4705                	li	a4,1
8000fec8:	00e78023          	sb	a4,0(a5)
    config->cmd_timeout = 0;
8000fecc:	47a2                	lw	a5,8(sp)
8000fece:	000780a3          	sb	zero,1(a5)
    config->bus_timeout = 0x10;
8000fed2:	47a2                	lw	a5,8(sp)
8000fed4:	4741                	li	a4,16
8000fed6:	00e78123          	sb	a4,2(a5)
    q = &config->axi_q_weight[FEMC_AXI_Q_A];
8000feda:	47a2                	lw	a5,8(sp)
8000fedc:	078d                	add	a5,a5,3
8000fede:	ce3e                	sw	a5,28(sp)
    q->enable = true;
8000fee0:	47f2                	lw	a5,28(sp)
8000fee2:	4705                	li	a4,1
8000fee4:	00e78023          	sb	a4,0(a5)
    q->qos = 4;
8000fee8:	47f2                	lw	a5,28(sp)
8000feea:	4711                	li	a4,4
8000feec:	00e780a3          	sb	a4,1(a5)
    q->age = 2;
8000fef0:	47f2                	lw	a5,28(sp)
8000fef2:	4709                	li	a4,2
8000fef4:	00e78123          	sb	a4,2(a5)
    q->slave_hit = 0x5;
8000fef8:	47f2                	lw	a5,28(sp)
8000fefa:	4715                	li	a4,5
8000fefc:	00e78223          	sb	a4,4(a5)
    q->slave_hit_wo_rw = 0x3;
8000ff00:	47f2                	lw	a5,28(sp)
8000ff02:	470d                	li	a4,3
8000ff04:	00e781a3          	sb	a4,3(a5)

    q = &config->axi_q_weight[FEMC_AXI_Q_B];
8000ff08:	47a2                	lw	a5,8(sp)
8000ff0a:	07a9                	add	a5,a5,10
8000ff0c:	ce3e                	sw	a5,28(sp)
    q->enable = true;
8000ff0e:	47f2                	lw	a5,28(sp)
8000ff10:	4705                	li	a4,1
8000ff12:	00e78023          	sb	a4,0(a5)
    q->qos = 4;
8000ff16:	47f2                	lw	a5,28(sp)
8000ff18:	4711                	li	a4,4
8000ff1a:	00e780a3          	sb	a4,1(a5)
    q->age = 2;
8000ff1e:	47f2                	lw	a5,28(sp)
8000ff20:	4709                	li	a4,2
8000ff22:	00e78123          	sb	a4,2(a5)
    q->page_hit = 0x5;
8000ff26:	47f2                	lw	a5,28(sp)
8000ff28:	4715                	li	a4,5
8000ff2a:	00e782a3          	sb	a4,5(a5)
    q->slave_hit_wo_rw = 0x3;
8000ff2e:	47f2                	lw	a5,28(sp)
8000ff30:	470d                	li	a4,3
8000ff32:	00e781a3          	sb	a4,3(a5)
    q->bank_rotation = 0x6;
8000ff36:	47f2                	lw	a5,28(sp)
8000ff38:	4719                	li	a4,6
8000ff3a:	00e78323          	sb	a4,6(a5)
}
8000ff3e:	0001                	nop
8000ff40:	6105                	add	sp,sp,32
8000ff42:	8082                	ret

Disassembly of section .text.femc_init:

8000ff44 <femc_init>:
    config->cmd_data_width = 4;
    config->auto_refresh_cmd_count = 8;
}

void femc_init(FEMC_Type *ptr, femc_config_t *config)
{
8000ff44:	7179                	add	sp,sp,-48
8000ff46:	d606                	sw	ra,44(sp)
8000ff48:	c62a                	sw	a0,12(sp)
8000ff4a:	c42e                	sw	a1,8(sp)
    femc_axi_q_weight_t *q;

    ptr->BR[FEMC_BR_BASE0] = 0;
8000ff4c:	47b2                	lw	a5,12(sp)
8000ff4e:	0007a823          	sw	zero,16(a5)
    ptr->BR[FEMC_BR_BASE1] = 0;
8000ff52:	47b2                	lw	a5,12(sp)
8000ff54:	0007aa23          	sw	zero,20(a5)
    ptr->BR[FEMC_BR_BASE6] = 0;
8000ff58:	47b2                	lw	a5,12(sp)
8000ff5a:	0207a423          	sw	zero,40(a5)
#if defined (HPM_IP_FEATURE_FEMC_SRAM_CS1_CS2) && HPM_IP_FEATURE_FEMC_SRAM_CS1_CS2
    ptr->BR2[FEMC_BR2_BASE0] = 0;
    ptr->BR2[FEMC_BR2_BASE1] = 0;
#endif
    femc_sw_reset(ptr);
8000ff5e:	4532                	lw	a0,12(sp)
8000ff60:	610030ef          	jal	80013570 <femc_sw_reset>
    femc_disable(ptr);
8000ff64:	4532                	lw	a0,12(sp)
8000ff66:	3551                	jal	8000fdea <femc_disable>
    ptr->CTRL |= FEMC_CTRL_BTO_SET(config->bus_timeout)
8000ff68:	47b2                	lw	a5,12(sp)
8000ff6a:	4398                	lw	a4,0(a5)
8000ff6c:	47a2                	lw	a5,8(sp)
8000ff6e:	0027c783          	lbu	a5,2(a5)
8000ff72:	01879693          	sll	a3,a5,0x18
8000ff76:	1f0007b7          	lui	a5,0x1f000
8000ff7a:	8efd                	and	a3,a3,a5
        | FEMC_CTRL_CTO_SET(config->cmd_timeout)
8000ff7c:	47a2                	lw	a5,8(sp)
8000ff7e:	0017c783          	lbu	a5,1(a5) # 1f000001 <__SHARE_RAM_segment_end__+0x1de80001>
8000ff82:	01079613          	sll	a2,a5,0x10
8000ff86:	00ff07b7          	lui	a5,0xff0
8000ff8a:	8ff1                	and	a5,a5,a2
8000ff8c:	8edd                	or	a3,a3,a5
        | FEMC_CTRL_DQS_SET(config->dqs);
8000ff8e:	47a2                	lw	a5,8(sp)
8000ff90:	0007c783          	lbu	a5,0(a5) # ff0000 <__SDRAM_segment_size__+0x3f0000>
8000ff94:	078a                	sll	a5,a5,0x2
8000ff96:	8b91                	and	a5,a5,4
8000ff98:	8fd5                	or	a5,a5,a3
    ptr->CTRL |= FEMC_CTRL_BTO_SET(config->bus_timeout)
8000ff9a:	8f5d                	or	a4,a4,a5
8000ff9c:	47b2                	lw	a5,12(sp)
8000ff9e:	c398                	sw	a4,0(a5)

    q = &config->axi_q_weight[FEMC_AXI_Q_A];
8000ffa0:	47a2                	lw	a5,8(sp)
8000ffa2:	078d                	add	a5,a5,3
8000ffa4:	ce3e                	sw	a5,28(sp)
    if (q->enable) {
8000ffa6:	47f2                	lw	a5,28(sp)
8000ffa8:	0007c783          	lbu	a5,0(a5)
8000ffac:	c3b1                	beqz	a5,8000fff0 <.L27>
        ptr->BMW0 = FEMC_BMW0_QOS_SET(q->qos)
8000ffae:	47f2                	lw	a5,28(sp)
8000ffb0:	0017c783          	lbu	a5,1(a5)
8000ffb4:	00f7f713          	and	a4,a5,15
            | FEMC_BMW0_AGE_SET(q->age)
8000ffb8:	47f2                	lw	a5,28(sp)
8000ffba:	0027c783          	lbu	a5,2(a5)
8000ffbe:	0792                	sll	a5,a5,0x4
8000ffc0:	0ff7f793          	zext.b	a5,a5
8000ffc4:	8f5d                	or	a4,a4,a5
            | FEMC_BMW0_SH_SET(q->slave_hit)
8000ffc6:	47f2                	lw	a5,28(sp)
8000ffc8:	0047c783          	lbu	a5,4(a5)
8000ffcc:	00879693          	sll	a3,a5,0x8
8000ffd0:	67c1                	lui	a5,0x10
8000ffd2:	17fd                	add	a5,a5,-1 # ffff <__AHB_SRAM_segment_size__+0x7fff>
8000ffd4:	8ff5                	and	a5,a5,a3
8000ffd6:	8f5d                	or	a4,a4,a5
            | FEMC_BMW0_RWS_SET(q->slave_hit_wo_rw);
8000ffd8:	47f2                	lw	a5,28(sp)
8000ffda:	0037c783          	lbu	a5,3(a5)
8000ffde:	01079693          	sll	a3,a5,0x10
8000ffe2:	00ff07b7          	lui	a5,0xff0
8000ffe6:	8ff5                	and	a5,a5,a3
8000ffe8:	8f5d                	or	a4,a4,a5
        ptr->BMW0 = FEMC_BMW0_QOS_SET(q->qos)
8000ffea:	47b2                	lw	a5,12(sp)
8000ffec:	c798                	sw	a4,8(a5)
8000ffee:	a021                	j	8000fff6 <.L28>

8000fff0 <.L27>:
    } else {
        ptr->BMW0 = 0;
8000fff0:	47b2                	lw	a5,12(sp)
8000fff2:	0007a423          	sw	zero,8(a5) # ff0008 <__SDRAM_segment_size__+0x3f0008>

8000fff6 <.L28>:
    }

    q = &config->axi_q_weight[FEMC_AXI_Q_B];
8000fff6:	47a2                	lw	a5,8(sp)
8000fff8:	07a9                	add	a5,a5,10
8000fffa:	ce3e                	sw	a5,28(sp)
    if (q->enable) {
8000fffc:	47f2                	lw	a5,28(sp)
8000fffe:	0007c783          	lbu	a5,0(a5)
80010002:	c7b9                	beqz	a5,80010050 <.L29>
        ptr->BMW1 = FEMC_BMW1_QOS_SET(q->qos)
80010004:	47f2                	lw	a5,28(sp)
80010006:	0017c783          	lbu	a5,1(a5)
8001000a:	00f7f713          	and	a4,a5,15
            | FEMC_BMW1_AGE_SET(q->age)
8001000e:	47f2                	lw	a5,28(sp)
80010010:	0027c783          	lbu	a5,2(a5)
80010014:	0792                	sll	a5,a5,0x4
80010016:	0ff7f793          	zext.b	a5,a5
8001001a:	8f5d                	or	a4,a4,a5
            | FEMC_BMW1_PH_SET(q->page_hit)
8001001c:	47f2                	lw	a5,28(sp)
8001001e:	0057c783          	lbu	a5,5(a5)
80010022:	00879693          	sll	a3,a5,0x8
80010026:	67c1                	lui	a5,0x10
80010028:	17fd                	add	a5,a5,-1 # ffff <__AHB_SRAM_segment_size__+0x7fff>
8001002a:	8ff5                	and	a5,a5,a3
8001002c:	8f5d                	or	a4,a4,a5
            | FEMC_BMW1_BR_SET(q->bank_rotation)
8001002e:	47f2                	lw	a5,28(sp)
80010030:	0067c783          	lbu	a5,6(a5)
80010034:	07e2                	sll	a5,a5,0x18
80010036:	8f5d                	or	a4,a4,a5
            | FEMC_BMW1_RWS_SET(q->slave_hit_wo_rw);
80010038:	47f2                	lw	a5,28(sp)
8001003a:	0037c783          	lbu	a5,3(a5)
8001003e:	01079693          	sll	a3,a5,0x10
80010042:	00ff07b7          	lui	a5,0xff0
80010046:	8ff5                	and	a5,a5,a3
80010048:	8f5d                	or	a4,a4,a5
        ptr->BMW1 = FEMC_BMW1_QOS_SET(q->qos)
8001004a:	47b2                	lw	a5,12(sp)
8001004c:	c7d8                	sw	a4,12(a5)
8001004e:	a021                	j	80010056 <.L30>

80010050 <.L29>:
    } else {
        ptr->BMW1 = 0;
80010050:	47b2                	lw	a5,12(sp)
80010052:	0007a623          	sw	zero,12(a5) # ff000c <__SDRAM_segment_size__+0x3f000c>

80010056 <.L30>:
    }

    femc_enable(ptr);
80010056:	4532                	lw	a0,12(sp)
80010058:	3bb5                	jal	8000fdd4 <femc_enable>
}
8001005a:	0001                	nop
8001005c:	50b2                	lw	ra,44(sp)
8001005e:	6145                	add	sp,sp,48
80010060:	8082                	ret

Disassembly of section .text.femc_convert_actual_size_to_memory_size:

80010062 <femc_convert_actual_size_to_memory_size>:

static uint8_t femc_convert_actual_size_to_memory_size(uint32_t size_in_kb)
{
80010062:	1101                	add	sp,sp,-32
80010064:	c62a                	sw	a0,12(sp)
    uint8_t size = 0;
80010066:	00010fa3          	sb	zero,31(sp)
    if (size_in_kb == 4) {
8001006a:	4732                	lw	a4,12(sp)
8001006c:	4791                	li	a5,4
8001006e:	00f71463          	bne	a4,a5,80010076 <.L32>
        return 0;
80010072:	4781                	li	a5,0
80010074:	a82d                	j	800100ae <.L33>

80010076 <.L32>:
    }

    if (size_in_kb > 2 * 1 << 20) {
80010076:	4732                	lw	a4,12(sp)
80010078:	002007b7          	lui	a5,0x200
8001007c:	00e7f463          	bgeu	a5,a4,80010084 <.L34>
        return 0x1F;
80010080:	47fd                	li	a5,31
80010082:	a035                	j	800100ae <.L33>

80010084 <.L34>:
    }

    size = 1;
80010084:	4785                	li	a5,1
80010086:	00f10fa3          	sb	a5,31(sp)
    size_in_kb >>= 3;
8001008a:	47b2                	lw	a5,12(sp)
8001008c:	838d                	srl	a5,a5,0x3
8001008e:	c63e                	sw	a5,12(sp)
    while (size_in_kb > 1) {
80010090:	a809                	j	800100a2 <.L35>

80010092 <.L36>:
        size_in_kb >>= 1;
80010092:	47b2                	lw	a5,12(sp)
80010094:	8385                	srl	a5,a5,0x1
80010096:	c63e                	sw	a5,12(sp)
        size++;
80010098:	01f14783          	lbu	a5,31(sp)
8001009c:	0785                	add	a5,a5,1 # 200001 <__AXI_SRAM_segment_size__+0x140001>
8001009e:	00f10fa3          	sb	a5,31(sp)

800100a2 <.L35>:
    while (size_in_kb > 1) {
800100a2:	4732                	lw	a4,12(sp)
800100a4:	4785                	li	a5,1
800100a6:	fee7e6e3          	bltu	a5,a4,80010092 <.L36>
    }
    return size;
800100aa:	01f14783          	lbu	a5,31(sp)

800100ae <.L33>:
}
800100ae:	853e                	mv	a0,a5
800100b0:	6105                	add	sp,sp,32
800100b2:	8082                	ret

Disassembly of section .text.ns2cycle:

800100b4 <ns2cycle>:
        return FEMC_SDRAM_MAX_BURST_LENGTH_IN_BYTE + 1;
    }
}

static uint32_t ns2cycle(uint32_t freq_in_hz, uint32_t ns, uint32_t max_cycle)
{
800100b4:	1101                	add	sp,sp,-32
800100b6:	c62a                	sw	a0,12(sp)
800100b8:	c42e                	sw	a1,8(sp)
800100ba:	c232                	sw	a2,4(sp)
    uint32_t ns_per_cycle;
    uint32_t cycle;

    ns_per_cycle = 1000000000 / freq_in_hz;
800100bc:	3b9ad7b7          	lui	a5,0x3b9ad
800100c0:	a0078713          	add	a4,a5,-1536 # 3b9aca00 <__SHARE_RAM_segment_end__+0x3a82ca00>
800100c4:	47b2                	lw	a5,12(sp)
800100c6:	02f757b3          	divu	a5,a4,a5
800100ca:	cc3e                	sw	a5,24(sp)
    cycle = ns / ns_per_cycle;
800100cc:	4722                	lw	a4,8(sp)
800100ce:	47e2                	lw	a5,24(sp)
800100d0:	02f757b3          	divu	a5,a4,a5
800100d4:	ce3e                	sw	a5,28(sp)
    if (cycle > max_cycle) {
800100d6:	4772                	lw	a4,28(sp)
800100d8:	4792                	lw	a5,4(sp)
800100da:	00e7f463          	bgeu	a5,a4,800100e2 <.L46>
        cycle = max_cycle;
800100de:	4792                	lw	a5,4(sp)
800100e0:	ce3e                	sw	a5,28(sp)

800100e2 <.L46>:
    }
    return cycle;
800100e2:	47f2                	lw	a5,28(sp)
}
800100e4:	853e                	mv	a0,a5
800100e6:	6105                	add	sp,sp,32
800100e8:	8082                	ret

Disassembly of section .text.read_pmp_cfg:

800100ea <read_pmp_cfg>:

#define PMP_ENTRY_MAX 16
#define PMA_ENTRY_MAX 16

uint32_t read_pmp_cfg(uint32_t idx)
{
800100ea:	7179                	add	sp,sp,-48
800100ec:	c62a                	sw	a0,12(sp)
    uint32_t pmp_cfg = 0;
800100ee:	d602                	sw	zero,44(sp)
    switch (idx) {
800100f0:	4732                	lw	a4,12(sp)
800100f2:	478d                	li	a5,3
800100f4:	04f70763          	beq	a4,a5,80010142 <.L2>
800100f8:	4732                	lw	a4,12(sp)
800100fa:	478d                	li	a5,3
800100fc:	04e7e963          	bltu	a5,a4,8001014e <.L9>
80010100:	4732                	lw	a4,12(sp)
80010102:	4789                	li	a5,2
80010104:	02f70963          	beq	a4,a5,80010136 <.L4>
80010108:	4732                	lw	a4,12(sp)
8001010a:	4789                	li	a5,2
8001010c:	04e7e163          	bltu	a5,a4,8001014e <.L9>
80010110:	47b2                	lw	a5,12(sp)
80010112:	c791                	beqz	a5,8001011e <.L5>
80010114:	4732                	lw	a4,12(sp)
80010116:	4785                	li	a5,1
80010118:	00f70963          	beq	a4,a5,8001012a <.L6>
    case 3:
        pmp_cfg = read_csr(CSR_PMPCFG3);
        break;
    default:
        /* Do nothing */
        break;
8001011c:	a80d                	j	8001014e <.L9>

8001011e <.L5>:
        pmp_cfg = read_csr(CSR_PMPCFG0);
8001011e:	3a0027f3          	csrr	a5,pmpcfg0
80010122:	ce3e                	sw	a5,28(sp)
80010124:	47f2                	lw	a5,28(sp)

80010126 <.LBE2>:
80010126:	d63e                	sw	a5,44(sp)
        break;
80010128:	a025                	j	80010150 <.L7>

8001012a <.L6>:
        pmp_cfg = read_csr(CSR_PMPCFG1);
8001012a:	3a1027f3          	csrr	a5,pmpcfg1
8001012e:	d03e                	sw	a5,32(sp)
80010130:	5782                	lw	a5,32(sp)

80010132 <.LBE3>:
80010132:	d63e                	sw	a5,44(sp)
        break;
80010134:	a831                	j	80010150 <.L7>

80010136 <.L4>:
        pmp_cfg = read_csr(CSR_PMPCFG2);
80010136:	3a2027f3          	csrr	a5,pmpcfg2
8001013a:	d23e                	sw	a5,36(sp)
8001013c:	5792                	lw	a5,36(sp)

8001013e <.LBE4>:
8001013e:	d63e                	sw	a5,44(sp)
        break;
80010140:	a801                	j	80010150 <.L7>

80010142 <.L2>:
        pmp_cfg = read_csr(CSR_PMPCFG3);
80010142:	3a3027f3          	csrr	a5,pmpcfg3
80010146:	d43e                	sw	a5,40(sp)
80010148:	57a2                	lw	a5,40(sp)

8001014a <.LBE5>:
8001014a:	d63e                	sw	a5,44(sp)
        break;
8001014c:	a011                	j	80010150 <.L7>

8001014e <.L9>:
        break;
8001014e:	0001                	nop

80010150 <.L7>:
    }
    return pmp_cfg;
80010150:	57b2                	lw	a5,44(sp)
}
80010152:	853e                	mv	a0,a5
80010154:	6145                	add	sp,sp,48
80010156:	8082                	ret

Disassembly of section .text.write_pmp_addr:

80010158 <write_pmp_addr>:
        break;
    }
}

void write_pmp_addr(uint32_t value, uint32_t idx)
{
80010158:	1141                	add	sp,sp,-16
8001015a:	c62a                	sw	a0,12(sp)
8001015c:	c42e                	sw	a1,8(sp)
    switch (idx) {
8001015e:	4722                	lw	a4,8(sp)
80010160:	47bd                	li	a5,15
80010162:	08e7ea63          	bltu	a5,a4,800101f6 <.L38>
80010166:	47a2                	lw	a5,8(sp)
80010168:	00279713          	sll	a4,a5,0x2
8001016c:	8c818793          	add	a5,gp,-1848 # 8000d748 <.L21>
80010170:	97ba                	add	a5,a5,a4
80010172:	439c                	lw	a5,0(a5)
80010174:	8782                	jr	a5

80010176 <.L36>:
    case 0:
        write_csr(CSR_PMPADDR0, value);
80010176:	47b2                	lw	a5,12(sp)
80010178:	3b079073          	csrw	pmpaddr0,a5
        break;
8001017c:	a8b5                	j	800101f8 <.L37>

8001017e <.L35>:
    case 1:
        write_csr(CSR_PMPADDR1, value);
8001017e:	47b2                	lw	a5,12(sp)
80010180:	3b179073          	csrw	pmpaddr1,a5
        break;
80010184:	a895                	j	800101f8 <.L37>

80010186 <.L34>:
    case 2:
        write_csr(CSR_PMPADDR2, value);
80010186:	47b2                	lw	a5,12(sp)
80010188:	3b279073          	csrw	pmpaddr2,a5
        break;
8001018c:	a0b5                	j	800101f8 <.L37>

8001018e <.L33>:
    case 3:
        write_csr(CSR_PMPADDR3, value);
8001018e:	47b2                	lw	a5,12(sp)
80010190:	3b379073          	csrw	pmpaddr3,a5
        break;
80010194:	a095                	j	800101f8 <.L37>

80010196 <.L32>:
    case 4:
        write_csr(CSR_PMPADDR4, value);
80010196:	47b2                	lw	a5,12(sp)
80010198:	3b479073          	csrw	pmpaddr4,a5
        break;
8001019c:	a8b1                	j	800101f8 <.L37>

8001019e <.L31>:
    case 5:
        write_csr(CSR_PMPADDR5, value);
8001019e:	47b2                	lw	a5,12(sp)
800101a0:	3b579073          	csrw	pmpaddr5,a5
        break;
800101a4:	a891                	j	800101f8 <.L37>

800101a6 <.L30>:
    case 6:
        write_csr(CSR_PMPADDR6, value);
800101a6:	47b2                	lw	a5,12(sp)
800101a8:	3b679073          	csrw	pmpaddr6,a5
        break;
800101ac:	a0b1                	j	800101f8 <.L37>

800101ae <.L29>:
    case 7:
        write_csr(CSR_PMPADDR7, value);
800101ae:	47b2                	lw	a5,12(sp)
800101b0:	3b779073          	csrw	pmpaddr7,a5
        break;
800101b4:	a091                	j	800101f8 <.L37>

800101b6 <.L28>:
    case 8:
        write_csr(CSR_PMPADDR8, value);
800101b6:	47b2                	lw	a5,12(sp)
800101b8:	3b879073          	csrw	pmpaddr8,a5
        break;
800101bc:	a835                	j	800101f8 <.L37>

800101be <.L27>:
    case 9:
        write_csr(CSR_PMPADDR9, value);
800101be:	47b2                	lw	a5,12(sp)
800101c0:	3b979073          	csrw	pmpaddr9,a5
        break;
800101c4:	a815                	j	800101f8 <.L37>

800101c6 <.L26>:
    case 10:
        write_csr(CSR_PMPADDR10, value);
800101c6:	47b2                	lw	a5,12(sp)
800101c8:	3ba79073          	csrw	pmpaddr10,a5
        break;
800101cc:	a035                	j	800101f8 <.L37>

800101ce <.L25>:
    case 11:
        write_csr(CSR_PMPADDR11, value);
800101ce:	47b2                	lw	a5,12(sp)
800101d0:	3bb79073          	csrw	pmpaddr11,a5
        break;
800101d4:	a015                	j	800101f8 <.L37>

800101d6 <.L24>:
    case 12:
        write_csr(CSR_PMPADDR12, value);
800101d6:	47b2                	lw	a5,12(sp)
800101d8:	3bc79073          	csrw	pmpaddr12,a5
        break;
800101dc:	a831                	j	800101f8 <.L37>

800101de <.L23>:
    case 13:
        write_csr(CSR_PMPADDR13, value);
800101de:	47b2                	lw	a5,12(sp)
800101e0:	3bd79073          	csrw	pmpaddr13,a5
        break;
800101e4:	a811                	j	800101f8 <.L37>

800101e6 <.L22>:
    case 14:
        write_csr(CSR_PMPADDR14, value);
800101e6:	47b2                	lw	a5,12(sp)
800101e8:	3be79073          	csrw	pmpaddr14,a5
        break;
800101ec:	a031                	j	800101f8 <.L37>

800101ee <.L20>:
    case 15:
        write_csr(CSR_PMPADDR15, value);
800101ee:	47b2                	lw	a5,12(sp)
800101f0:	3bf79073          	csrw	pmpaddr15,a5
        break;
800101f4:	a011                	j	800101f8 <.L37>

800101f6 <.L38>:
    default:
        /* Do nothing */
        break;
800101f6:	0001                	nop

800101f8 <.L37>:
    }
}
800101f8:	0001                	nop
800101fa:	0141                	add	sp,sp,16
800101fc:	8082                	ret

Disassembly of section .text.read_pma_cfg:

800101fe <read_pma_cfg>:
    return status_success;
}

#if (!defined(PMP_SUPPORT_PMA)) || (defined(PMP_SUPPORT_PMA) && (PMP_SUPPORT_PMA == 1))
uint32_t read_pma_cfg(uint32_t idx)
{
800101fe:	7179                	add	sp,sp,-48
80010200:	c62a                	sw	a0,12(sp)
    uint32_t pma_cfg = 0;
80010202:	d602                	sw	zero,44(sp)
    switch (idx) {
80010204:	4732                	lw	a4,12(sp)
80010206:	478d                	li	a5,3
80010208:	04f70763          	beq	a4,a5,80010256 <.L72>
8001020c:	4732                	lw	a4,12(sp)
8001020e:	478d                	li	a5,3
80010210:	04e7e963          	bltu	a5,a4,80010262 <.L79>
80010214:	4732                	lw	a4,12(sp)
80010216:	4789                	li	a5,2
80010218:	02f70963          	beq	a4,a5,8001024a <.L74>
8001021c:	4732                	lw	a4,12(sp)
8001021e:	4789                	li	a5,2
80010220:	04e7e163          	bltu	a5,a4,80010262 <.L79>
80010224:	47b2                	lw	a5,12(sp)
80010226:	c791                	beqz	a5,80010232 <.L75>
80010228:	4732                	lw	a4,12(sp)
8001022a:	4785                	li	a5,1
8001022c:	00f70963          	beq	a4,a5,8001023e <.L76>
    case 3:
        pma_cfg = read_csr(CSR_PMACFG3);
        break;
    default:
        /* Do nothing */
        break;
80010230:	a80d                	j	80010262 <.L79>

80010232 <.L75>:
        pma_cfg = read_csr(CSR_PMACFG0);
80010232:	bc0027f3          	csrr	a5,0xbc0
80010236:	ce3e                	sw	a5,28(sp)
80010238:	47f2                	lw	a5,28(sp)

8001023a <.LBE24>:
8001023a:	d63e                	sw	a5,44(sp)
        break;
8001023c:	a025                	j	80010264 <.L77>

8001023e <.L76>:
        pma_cfg = read_csr(CSR_PMACFG1);
8001023e:	bc1027f3          	csrr	a5,0xbc1
80010242:	d03e                	sw	a5,32(sp)
80010244:	5782                	lw	a5,32(sp)

80010246 <.LBE25>:
80010246:	d63e                	sw	a5,44(sp)
        break;
80010248:	a831                	j	80010264 <.L77>

8001024a <.L74>:
        pma_cfg = read_csr(CSR_PMACFG2);
8001024a:	bc2027f3          	csrr	a5,0xbc2
8001024e:	d23e                	sw	a5,36(sp)
80010250:	5792                	lw	a5,36(sp)

80010252 <.LBE26>:
80010252:	d63e                	sw	a5,44(sp)
        break;
80010254:	a801                	j	80010264 <.L77>

80010256 <.L72>:
        pma_cfg = read_csr(CSR_PMACFG3);
80010256:	bc3027f3          	csrr	a5,0xbc3
8001025a:	d43e                	sw	a5,40(sp)
8001025c:	57a2                	lw	a5,40(sp)

8001025e <.LBE27>:
8001025e:	d63e                	sw	a5,44(sp)
        break;
80010260:	a011                	j	80010264 <.L77>

80010262 <.L79>:
        break;
80010262:	0001                	nop

80010264 <.L77>:
    }
    return pma_cfg;
80010264:	57b2                	lw	a5,44(sp)
}
80010266:	853e                	mv	a0,a5
80010268:	6145                	add	sp,sp,48
8001026a:	8082                	ret

Disassembly of section .text.write_pma_addr:

8001026c <write_pma_addr>:
        /* Do nothing */
        break;
    }
}
void write_pma_addr(uint32_t value, uint32_t idx)
{
8001026c:	1141                	add	sp,sp,-16
8001026e:	c62a                	sw	a0,12(sp)
80010270:	c42e                	sw	a1,8(sp)
    switch (idx) {
80010272:	4722                	lw	a4,8(sp)
80010274:	47bd                	li	a5,15
80010276:	08e7ea63          	bltu	a5,a4,8001030a <.L108>
8001027a:	47a2                	lw	a5,8(sp)
8001027c:	00279713          	sll	a4,a5,0x2
80010280:	90818793          	add	a5,gp,-1784 # 8000d788 <.L91>
80010284:	97ba                	add	a5,a5,a4
80010286:	439c                	lw	a5,0(a5)
80010288:	8782                	jr	a5

8001028a <.L106>:
    case 0:
        write_csr(CSR_PMAADDR0, value);
8001028a:	47b2                	lw	a5,12(sp)
8001028c:	bd079073          	csrw	0xbd0,a5
        break;
80010290:	a8b5                	j	8001030c <.L107>

80010292 <.L105>:
    case 1:
        write_csr(CSR_PMAADDR1, value);
80010292:	47b2                	lw	a5,12(sp)
80010294:	bd179073          	csrw	0xbd1,a5
        break;
80010298:	a895                	j	8001030c <.L107>

8001029a <.L104>:
    case 2:
        write_csr(CSR_PMAADDR2, value);
8001029a:	47b2                	lw	a5,12(sp)
8001029c:	bd279073          	csrw	0xbd2,a5
        break;
800102a0:	a0b5                	j	8001030c <.L107>

800102a2 <.L103>:
    case 3:
        write_csr(CSR_PMAADDR3, value);
800102a2:	47b2                	lw	a5,12(sp)
800102a4:	bd379073          	csrw	0xbd3,a5
        break;
800102a8:	a095                	j	8001030c <.L107>

800102aa <.L102>:
    case 4:
        write_csr(CSR_PMAADDR4, value);
800102aa:	47b2                	lw	a5,12(sp)
800102ac:	bd479073          	csrw	0xbd4,a5
        break;
800102b0:	a8b1                	j	8001030c <.L107>

800102b2 <.L101>:
    case 5:
        write_csr(CSR_PMAADDR5, value);
800102b2:	47b2                	lw	a5,12(sp)
800102b4:	bd579073          	csrw	0xbd5,a5
        break;
800102b8:	a891                	j	8001030c <.L107>

800102ba <.L100>:
    case 6:
        write_csr(CSR_PMAADDR6, value);
800102ba:	47b2                	lw	a5,12(sp)
800102bc:	bd679073          	csrw	0xbd6,a5
        break;
800102c0:	a0b1                	j	8001030c <.L107>

800102c2 <.L99>:
    case 7:
        write_csr(CSR_PMAADDR7, value);
800102c2:	47b2                	lw	a5,12(sp)
800102c4:	bd779073          	csrw	0xbd7,a5
        break;
800102c8:	a091                	j	8001030c <.L107>

800102ca <.L98>:
    case 8:
        write_csr(CSR_PMAADDR8, value);
800102ca:	47b2                	lw	a5,12(sp)
800102cc:	bd879073          	csrw	0xbd8,a5
        break;
800102d0:	a835                	j	8001030c <.L107>

800102d2 <.L97>:
    case 9:
        write_csr(CSR_PMAADDR9, value);
800102d2:	47b2                	lw	a5,12(sp)
800102d4:	bd979073          	csrw	0xbd9,a5
        break;
800102d8:	a815                	j	8001030c <.L107>

800102da <.L96>:
    case 10:
        write_csr(CSR_PMAADDR10, value);
800102da:	47b2                	lw	a5,12(sp)
800102dc:	bda79073          	csrw	0xbda,a5
        break;
800102e0:	a035                	j	8001030c <.L107>

800102e2 <.L95>:
    case 11:
        write_csr(CSR_PMAADDR11, value);
800102e2:	47b2                	lw	a5,12(sp)
800102e4:	bdb79073          	csrw	0xbdb,a5
        break;
800102e8:	a015                	j	8001030c <.L107>

800102ea <.L94>:
    case 12:
        write_csr(CSR_PMAADDR12, value);
800102ea:	47b2                	lw	a5,12(sp)
800102ec:	bdc79073          	csrw	0xbdc,a5
        break;
800102f0:	a831                	j	8001030c <.L107>

800102f2 <.L93>:
    case 13:
        write_csr(CSR_PMAADDR13, value);
800102f2:	47b2                	lw	a5,12(sp)
800102f4:	bdd79073          	csrw	0xbdd,a5
        break;
800102f8:	a811                	j	8001030c <.L107>

800102fa <.L92>:
    case 14:
        write_csr(CSR_PMAADDR14, value);
800102fa:	47b2                	lw	a5,12(sp)
800102fc:	bde79073          	csrw	0xbde,a5
        break;
80010300:	a031                	j	8001030c <.L107>

80010302 <.L90>:
    case 15:
        write_csr(CSR_PMAADDR15, value);
80010302:	47b2                	lw	a5,12(sp)
80010304:	bdf79073          	csrw	0xbdf,a5
        break;
80010308:	a011                	j	8001030c <.L107>

8001030a <.L108>:
    default:
        /* Do nothing */
        break;
8001030a:	0001                	nop

8001030c <.L107>:
    }
}
8001030c:	0001                	nop
8001030e:	0141                	add	sp,sp,16
80010310:	8082                	ret

Disassembly of section .text.pmp_config:

80010312 <pmp_config>:

    return status;
}

hpm_stat_t pmp_config(const pmp_entry_t *entry, uint32_t num_of_entries)
{
80010312:	7139                	add	sp,sp,-64
80010314:	de06                	sw	ra,60(sp)
80010316:	c62a                	sw	a0,12(sp)
80010318:	c42e                	sw	a1,8(sp)
    hpm_stat_t status = status_invalid_argument;
8001031a:	4789                	li	a5,2
8001031c:	d63e                	sw	a5,44(sp)
    do {
        HPM_BREAK_IF((entry == NULL) || (num_of_entries < 1U) || (num_of_entries > 15U));
8001031e:	47b2                	lw	a5,12(sp)
80010320:	cfcd                	beqz	a5,800103da <.L140>
80010322:	47a2                	lw	a5,8(sp)
80010324:	cbdd                	beqz	a5,800103da <.L140>
80010326:	4722                	lw	a4,8(sp)
80010328:	47bd                	li	a5,15
8001032a:	0ae7e863          	bltu	a5,a4,800103da <.L140>

8001032e <.LBB47>:

        for (uint32_t i = 0; i < num_of_entries; i++) {
8001032e:	d402                	sw	zero,40(sp)
80010330:	a871                	j	800103cc <.L141>

80010332 <.L142>:
            uint32_t idx = i / 4;
80010332:	57a2                	lw	a5,40(sp)
80010334:	8389                	srl	a5,a5,0x2
80010336:	d23e                	sw	a5,36(sp)
            uint32_t offset = (i * 8) & 0x1F;
80010338:	57a2                	lw	a5,40(sp)
8001033a:	078e                	sll	a5,a5,0x3
8001033c:	8be1                	and	a5,a5,24
8001033e:	d03e                	sw	a5,32(sp)
            uint32_t pmp_cfg = read_pmp_cfg(idx);
80010340:	5512                	lw	a0,36(sp)
80010342:	3365                	jal	800100ea <read_pmp_cfg>
80010344:	ce2a                	sw	a0,28(sp)
            pmp_cfg &= ~(0xFFUL << offset);
80010346:	5782                	lw	a5,32(sp)
80010348:	0ff00713          	li	a4,255
8001034c:	00f717b3          	sll	a5,a4,a5
80010350:	fff7c793          	not	a5,a5
80010354:	4772                	lw	a4,28(sp)
80010356:	8ff9                	and	a5,a5,a4
80010358:	ce3e                	sw	a5,28(sp)
            pmp_cfg |= ((uint32_t)entry->pmp_cfg.val) << offset;
8001035a:	47b2                	lw	a5,12(sp)
8001035c:	0007c783          	lbu	a5,0(a5)
80010360:	873e                	mv	a4,a5
80010362:	5782                	lw	a5,32(sp)
80010364:	00f717b3          	sll	a5,a4,a5
80010368:	4772                	lw	a4,28(sp)
8001036a:	8fd9                	or	a5,a5,a4
8001036c:	ce3e                	sw	a5,28(sp)
            write_pmp_addr(entry->pmp_addr, i);
8001036e:	47b2                	lw	a5,12(sp)
80010370:	43dc                	lw	a5,4(a5)
80010372:	55a2                	lw	a1,40(sp)
80010374:	853e                	mv	a0,a5
80010376:	33cd                	jal	80010158 <write_pmp_addr>
            write_pmp_cfg(pmp_cfg, idx);
80010378:	5592                	lw	a1,36(sp)
8001037a:	4572                	lw	a0,28(sp)
8001037c:	764030ef          	jal	80013ae0 <write_pmp_cfg>
#if (!defined(PMP_SUPPORT_PMA)) || (defined(PMP_SUPPORT_PMA) && (PMP_SUPPORT_PMA == 1))
            uint32_t pma_cfg = read_pma_cfg(idx);
80010380:	5512                	lw	a0,36(sp)
80010382:	3db5                	jal	800101fe <read_pma_cfg>
80010384:	cc2a                	sw	a0,24(sp)
            pma_cfg &= ~(0xFFUL << offset);
80010386:	5782                	lw	a5,32(sp)
80010388:	0ff00713          	li	a4,255
8001038c:	00f717b3          	sll	a5,a4,a5
80010390:	fff7c793          	not	a5,a5
80010394:	4762                	lw	a4,24(sp)
80010396:	8ff9                	and	a5,a5,a4
80010398:	cc3e                	sw	a5,24(sp)
            pma_cfg |= ((uint32_t)entry->pma_cfg.val) << offset;
8001039a:	47b2                	lw	a5,12(sp)
8001039c:	0087c783          	lbu	a5,8(a5)
800103a0:	873e                	mv	a4,a5
800103a2:	5782                	lw	a5,32(sp)
800103a4:	00f717b3          	sll	a5,a4,a5
800103a8:	4762                	lw	a4,24(sp)
800103aa:	8fd9                	or	a5,a5,a4
800103ac:	cc3e                	sw	a5,24(sp)
            write_pma_cfg(pma_cfg, idx);
800103ae:	5592                	lw	a1,36(sp)
800103b0:	4562                	lw	a0,24(sp)
800103b2:	78a030ef          	jal	80013b3c <write_pma_cfg>
            write_pma_addr(entry->pma_addr, i);
800103b6:	47b2                	lw	a5,12(sp)
800103b8:	47dc                	lw	a5,12(a5)
800103ba:	55a2                	lw	a1,40(sp)
800103bc:	853e                	mv	a0,a5
800103be:	357d                	jal	8001026c <write_pma_addr>
#endif
            ++entry;
800103c0:	47b2                	lw	a5,12(sp)
800103c2:	07c1                	add	a5,a5,16
800103c4:	c63e                	sw	a5,12(sp)

800103c6 <.LBE48>:
        for (uint32_t i = 0; i < num_of_entries; i++) {
800103c6:	57a2                	lw	a5,40(sp)
800103c8:	0785                	add	a5,a5,1
800103ca:	d43e                	sw	a5,40(sp)

800103cc <.L141>:
800103cc:	5722                	lw	a4,40(sp)
800103ce:	47a2                	lw	a5,8(sp)
800103d0:	f6f761e3          	bltu	a4,a5,80010332 <.L142>

800103d4 <.LBE47>:
        }
        fencei();
800103d4:	0000100f          	fence.i

        status = status_success;
800103d8:	d602                	sw	zero,44(sp)

800103da <.L140>:

    } while (false);

    return status;
800103da:	57b2                	lw	a5,44(sp)
}
800103dc:	853e                	mv	a0,a5
800103de:	50f2                	lw	ra,60(sp)
800103e0:	6121                	add	sp,sp,64
800103e2:	8082                	ret

Disassembly of section .text.gpio_set_pin_output_with_initial:

800103e4 <gpio_set_pin_output_with_initial>:
        return;
    }
}

void gpio_set_pin_output_with_initial(GPIO_Type *ptr, uint32_t port, uint8_t pin, uint8_t initial)
{
800103e4:	1141                	add	sp,sp,-16
800103e6:	c62a                	sw	a0,12(sp)
800103e8:	c42e                	sw	a1,8(sp)
800103ea:	87b2                	mv	a5,a2
800103ec:	8736                	mv	a4,a3
800103ee:	00f103a3          	sb	a5,7(sp)
800103f2:	87ba                	mv	a5,a4
800103f4:	00f10323          	sb	a5,6(sp)
    if (initial & 1) {
800103f8:	00614783          	lbu	a5,6(sp)
800103fc:	8b85                	and	a5,a5,1
800103fe:	cf91                	beqz	a5,8001041a <.L24>
        ptr->DO[port].SET = 1 << pin;
80010400:	00714783          	lbu	a5,7(sp)
80010404:	4705                	li	a4,1
80010406:	00f717b3          	sll	a5,a4,a5
8001040a:	86be                	mv	a3,a5
8001040c:	4732                	lw	a4,12(sp)
8001040e:	47a2                	lw	a5,8(sp)
80010410:	07c1                	add	a5,a5,16
80010412:	0792                	sll	a5,a5,0x4
80010414:	97ba                	add	a5,a5,a4
80010416:	c3d4                	sw	a3,4(a5)
80010418:	a829                	j	80010432 <.L25>

8001041a <.L24>:
    } else {
        ptr->DO[port].CLEAR = 1 << pin;
8001041a:	00714783          	lbu	a5,7(sp)
8001041e:	4705                	li	a4,1
80010420:	00f717b3          	sll	a5,a4,a5
80010424:	86be                	mv	a3,a5
80010426:	4732                	lw	a4,12(sp)
80010428:	47a2                	lw	a5,8(sp)
8001042a:	07c1                	add	a5,a5,16
8001042c:	0792                	sll	a5,a5,0x4
8001042e:	97ba                	add	a5,a5,a4
80010430:	c794                	sw	a3,8(a5)

80010432 <.L25>:
    }
    ptr->OE[port].SET = 1 << pin;
80010432:	00714783          	lbu	a5,7(sp)
80010436:	4705                	li	a4,1
80010438:	00f717b3          	sll	a5,a4,a5
8001043c:	86be                	mv	a3,a5
8001043e:	4732                	lw	a4,12(sp)
80010440:	47a2                	lw	a5,8(sp)
80010442:	02078793          	add	a5,a5,32
80010446:	0792                	sll	a5,a5,0x4
80010448:	97ba                	add	a5,a5,a4
8001044a:	c3d4                	sw	a3,4(a5)
}
8001044c:	0001                	nop
8001044e:	0141                	add	sp,sp,16
80010450:	8082                	ret

Disassembly of section .text.gptmr_channel_get_default_config:

80010452 <gptmr_channel_get_default_config>:
 */

#include "hpm_gptmr_drv.h"

void gptmr_channel_get_default_config(GPTMR_Type *ptr, gptmr_channel_config_t *config)
{
80010452:	1101                	add	sp,sp,-32
80010454:	c62a                	sw	a0,12(sp)
80010456:	c42e                	sw	a1,8(sp)
    (void) ptr;
    config->mode = gptmr_work_mode_no_capture;
80010458:	47a2                	lw	a5,8(sp)
8001045a:	00078023          	sb	zero,0(a5)
    config->dma_request_event = gptmr_dma_request_disabled;
8001045e:	47a2                	lw	a5,8(sp)
80010460:	577d                	li	a4,-1
80010462:	00e780a3          	sb	a4,1(a5)
    config->synci_edge = gptmr_synci_edge_none;
80010466:	47a2                	lw	a5,8(sp)
80010468:	00079123          	sh	zero,2(a5)

8001046c <.LBB2>:
    for (uint8_t i = 0; i < GPTMR_CH_CMP_COUNT; i++) {
8001046c:	00010fa3          	sb	zero,31(sp)
80010470:	a829                	j	8001048a <.L2>

80010472 <.L3>:
        config->cmp[i] = 0xFFFFFFFEUL;
80010472:	01f14783          	lbu	a5,31(sp)
80010476:	4722                	lw	a4,8(sp)
80010478:	078a                	sll	a5,a5,0x2
8001047a:	97ba                	add	a5,a5,a4
8001047c:	5779                	li	a4,-2
8001047e:	c3d8                	sw	a4,4(a5)
    for (uint8_t i = 0; i < GPTMR_CH_CMP_COUNT; i++) {
80010480:	01f14783          	lbu	a5,31(sp)
80010484:	0785                	add	a5,a5,1
80010486:	00f10fa3          	sb	a5,31(sp)

8001048a <.L2>:
8001048a:	01f14703          	lbu	a4,31(sp)
8001048e:	4785                	li	a5,1
80010490:	fee7f1e3          	bgeu	a5,a4,80010472 <.L3>

80010494 <.LBE2>:
    }
    config->reload = 0xFFFFFFFEUL;
80010494:	47a2                	lw	a5,8(sp)
80010496:	5779                	li	a4,-2
80010498:	c7d8                	sw	a4,12(a5)
    config->cmp_initial_polarity_high = true;
8001049a:	47a2                	lw	a5,8(sp)
8001049c:	4705                	li	a4,1
8001049e:	00e78823          	sb	a4,16(a5)
    config->enable_cmp_output = true;
800104a2:	47a2                	lw	a5,8(sp)
800104a4:	4705                	li	a4,1
800104a6:	00e788a3          	sb	a4,17(a5)
    config->enable_sync_follow_previous_channel = false;
800104aa:	47a2                	lw	a5,8(sp)
800104ac:	00078923          	sb	zero,18(a5)
    config->enable_software_sync = false;
800104b0:	47a2                	lw	a5,8(sp)
800104b2:	000789a3          	sb	zero,19(a5)
    config->debug_mode = true;
800104b6:	47a2                	lw	a5,8(sp)
800104b8:	4705                	li	a4,1
800104ba:	00e78a23          	sb	a4,20(a5)

#if defined(HPM_IP_FEATURE_GPTMR_MONITOR) && (HPM_IP_FEATURE_GPTMR_MONITOR  == 1)
    config->enable_monitor = false;
    gptmr_channel_get_default_monitor_config(ptr, &config->monitor_config);
#endif
}
800104be:	0001                	nop
800104c0:	6105                	add	sp,sp,32
800104c2:	8082                	ret

Disassembly of section .text.gptmr_channel_config:

800104c4 <gptmr_channel_config>:

hpm_stat_t gptmr_channel_config(GPTMR_Type *ptr,
                         uint8_t ch_index,
                         gptmr_channel_config_t *config,
                         bool enable)
{
800104c4:	1101                	add	sp,sp,-32
800104c6:	c62a                	sw	a0,12(sp)
800104c8:	87ae                	mv	a5,a1
800104ca:	c232                	sw	a2,4(sp)
800104cc:	8736                	mv	a4,a3
800104ce:	00f105a3          	sb	a5,11(sp)
800104d2:	87ba                	mv	a5,a4
800104d4:	00f10523          	sb	a5,10(sp)
    uint32_t v = 0;
800104d8:	ce02                	sw	zero,28(sp)
    uint32_t tmp_value;

    if (config->enable_sync_follow_previous_channel && !ch_index) {
800104da:	4792                	lw	a5,4(sp)
800104dc:	0127c783          	lbu	a5,18(a5)
800104e0:	c791                	beqz	a5,800104ec <.L5>
800104e2:	00b14783          	lbu	a5,11(sp)
800104e6:	e399                	bnez	a5,800104ec <.L5>
        return status_invalid_argument;
800104e8:	4789                	li	a5,2
800104ea:	aa19                	j	80010600 <.L6>

800104ec <.L5>:
    }

    if (config->dma_request_event != gptmr_dma_request_disabled) {
800104ec:	4792                	lw	a5,4(sp)
800104ee:	0017c703          	lbu	a4,1(a5)
800104f2:	0ff00793          	li	a5,255
800104f6:	00f70d63          	beq	a4,a5,80010510 <.L7>
        v |= GPTMR_CHANNEL_CR_DMAEN_MASK
            | GPTMR_CHANNEL_CR_DMASEL_SET(config->dma_request_event);
800104fa:	4792                	lw	a5,4(sp)
800104fc:	0017c783          	lbu	a5,1(a5)
80010500:	079a                	sll	a5,a5,0x6
80010502:	0ff7f713          	zext.b	a4,a5
        v |= GPTMR_CHANNEL_CR_DMAEN_MASK
80010506:	47f2                	lw	a5,28(sp)
80010508:	8fd9                	or	a5,a5,a4
8001050a:	0207e793          	or	a5,a5,32
8001050e:	ce3e                	sw	a5,28(sp)

80010510 <.L7>:
    }
    v |= GPTMR_CHANNEL_CR_CAPMODE_SET(config->mode)
80010510:	4792                	lw	a5,4(sp)
80010512:	0007c783          	lbu	a5,0(a5)
80010516:	0077f713          	and	a4,a5,7
        | GPTMR_CHANNEL_CR_DBGPAUSE_SET(config->debug_mode)
8001051a:	4792                	lw	a5,4(sp)
8001051c:	0147c783          	lbu	a5,20(a5)
80010520:	078e                	sll	a5,a5,0x3
80010522:	8ba1                	and	a5,a5,8
80010524:	8f5d                	or	a4,a4,a5
        | GPTMR_CHANNEL_CR_SWSYNCIEN_SET(config->enable_software_sync)
80010526:	4792                	lw	a5,4(sp)
80010528:	0137c783          	lbu	a5,19(a5)
8001052c:	0792                	sll	a5,a5,0x4
8001052e:	8bc1                	and	a5,a5,16
80010530:	8f5d                	or	a4,a4,a5
        | GPTMR_CHANNEL_CR_CMPINIT_SET(config->cmp_initial_polarity_high)
80010532:	4792                	lw	a5,4(sp)
80010534:	0107c783          	lbu	a5,16(a5)
80010538:	07a6                	sll	a5,a5,0x9
8001053a:	2007f793          	and	a5,a5,512
8001053e:	8f5d                	or	a4,a4,a5
        | GPTMR_CHANNEL_CR_SYNCFLW_SET(config->enable_sync_follow_previous_channel)
80010540:	4792                	lw	a5,4(sp)
80010542:	0127c783          	lbu	a5,18(a5)
80010546:	00d79693          	sll	a3,a5,0xd
8001054a:	6789                	lui	a5,0x2
8001054c:	8ff5                	and	a5,a5,a3
8001054e:	8f5d                	or	a4,a4,a5
        | GPTMR_CHANNEL_CR_CMPEN_SET(config->enable_cmp_output)
80010550:	4792                	lw	a5,4(sp)
80010552:	0117c783          	lbu	a5,17(a5) # 2011 <__APB_SRAM_segment_size__+0x11>
80010556:	07a2                	sll	a5,a5,0x8
80010558:	1007f793          	and	a5,a5,256
8001055c:	8f5d                	or	a4,a4,a5
        | GPTMR_CHANNEL_CR_CEN_SET(enable)
8001055e:	00a14783          	lbu	a5,10(sp)
80010562:	07aa                	sll	a5,a5,0xa
80010564:	4007f793          	and	a5,a5,1024
80010568:	8fd9                	or	a5,a5,a4
        | config->synci_edge;
8001056a:	4712                	lw	a4,4(sp)
8001056c:	00275703          	lhu	a4,2(a4)
80010570:	8fd9                	or	a5,a5,a4
    v |= GPTMR_CHANNEL_CR_CAPMODE_SET(config->mode)
80010572:	4772                	lw	a4,28(sp)
80010574:	8fd9                	or	a5,a5,a4
80010576:	ce3e                	sw	a5,28(sp)

80010578 <.LBB3>:
    v |= GPTMR_CHANNEL_CR_CNT_MODE_SET(config->counter_mode);
#endif
#if defined(HPM_IP_FEATURE_GPTMR_OP_MODE) && (HPM_IP_FEATURE_GPTMR_OP_MODE  == 1)
    v |= GPTMR_CHANNEL_CR_OPMODE_SET(config->enable_opmode);
#endif
    for (uint8_t i = GPTMR_CH_CMP_COUNT; i > 0; i--) {
80010578:	4789                	li	a5,2
8001057a:	00f10ba3          	sb	a5,23(sp)
8001057e:	a099                	j	800105c4 <.L8>

80010580 <.L10>:
        tmp_value = config->cmp[i - 1];
80010580:	01714783          	lbu	a5,23(sp)
80010584:	17fd                	add	a5,a5,-1
80010586:	4712                	lw	a4,4(sp)
80010588:	078a                	sll	a5,a5,0x2
8001058a:	97ba                	add	a5,a5,a4
8001058c:	43dc                	lw	a5,4(a5)
8001058e:	cc3e                	sw	a5,24(sp)
        if ((tmp_value > 0)  && (tmp_value != 0xFFFFFFFFu)) {
80010590:	47e2                	lw	a5,24(sp)
80010592:	cb81                	beqz	a5,800105a2 <.L9>
80010594:	4762                	lw	a4,24(sp)
80010596:	57fd                	li	a5,-1
80010598:	00f70563          	beq	a4,a5,800105a2 <.L9>
            tmp_value--;
8001059c:	47e2                	lw	a5,24(sp)
8001059e:	17fd                	add	a5,a5,-1
800105a0:	cc3e                	sw	a5,24(sp)

800105a2 <.L9>:
        }
        ptr->CHANNEL[ch_index].CMP[i - 1] = GPTMR_CHANNEL_CMP_CMP_SET(tmp_value);
800105a2:	00b14683          	lbu	a3,11(sp)
800105a6:	01714783          	lbu	a5,23(sp)
800105aa:	17fd                	add	a5,a5,-1
800105ac:	4732                	lw	a4,12(sp)
800105ae:	0692                	sll	a3,a3,0x4
800105b0:	97b6                	add	a5,a5,a3
800105b2:	078a                	sll	a5,a5,0x2
800105b4:	97ba                	add	a5,a5,a4
800105b6:	4762                	lw	a4,24(sp)
800105b8:	c3d8                	sw	a4,4(a5)
    for (uint8_t i = GPTMR_CH_CMP_COUNT; i > 0; i--) {
800105ba:	01714783          	lbu	a5,23(sp)
800105be:	17fd                	add	a5,a5,-1
800105c0:	00f10ba3          	sb	a5,23(sp)

800105c4 <.L8>:
800105c4:	01714783          	lbu	a5,23(sp)
800105c8:	ffc5                	bnez	a5,80010580 <.L10>

800105ca <.LBE3>:
    }
    tmp_value = config->reload;
800105ca:	4792                	lw	a5,4(sp)
800105cc:	47dc                	lw	a5,12(a5)
800105ce:	cc3e                	sw	a5,24(sp)
    if ((tmp_value > 0) && (tmp_value != 0xFFFFFFFFu)) {
800105d0:	47e2                	lw	a5,24(sp)
800105d2:	cb81                	beqz	a5,800105e2 <.L11>
800105d4:	4762                	lw	a4,24(sp)
800105d6:	57fd                	li	a5,-1
800105d8:	00f70563          	beq	a4,a5,800105e2 <.L11>
        tmp_value--;
800105dc:	47e2                	lw	a5,24(sp)
800105de:	17fd                	add	a5,a5,-1
800105e0:	cc3e                	sw	a5,24(sp)

800105e2 <.L11>:
    }
    ptr->CHANNEL[ch_index].RLD = GPTMR_CHANNEL_RLD_RLD_SET(tmp_value);
800105e2:	00b14783          	lbu	a5,11(sp)
800105e6:	4732                	lw	a4,12(sp)
800105e8:	079a                	sll	a5,a5,0x6
800105ea:	97ba                	add	a5,a5,a4
800105ec:	4762                	lw	a4,24(sp)
800105ee:	c7d8                	sw	a4,12(a5)
    ptr->CHANNEL[ch_index].CR = v;
800105f0:	00b14783          	lbu	a5,11(sp)
800105f4:	4732                	lw	a4,12(sp)
800105f6:	079a                	sll	a5,a5,0x6
800105f8:	97ba                	add	a5,a5,a4
800105fa:	4772                	lw	a4,28(sp)
800105fc:	c398                	sw	a4,0(a5)
#if defined(HPM_IP_FEATURE_GPTMR_MONITOR) && (HPM_IP_FEATURE_GPTMR_MONITOR  == 1)
    gptmr_channel_monitor_config(ptr, ch_index, &config->monitor_config, config->enable_monitor);
#endif

    return status_success;
800105fe:	4781                	li	a5,0

80010600 <.L6>:
}
80010600:	853e                	mv	a0,a5
80010602:	6105                	add	sp,sp,32
80010604:	8082                	ret

Disassembly of section .text.pllctl_pll_poweron:

80010606 <pllctl_pll_poweron>:
{
80010606:	1101                	add	sp,sp,-32
80010608:	c62a                	sw	a0,12(sp)
8001060a:	87ae                	mv	a5,a1
8001060c:	00f105a3          	sb	a5,11(sp)
    if (pll > (PLLCTL_SOC_PLL_MAX_COUNT - 1)) {
80010610:	00b14703          	lbu	a4,11(sp)
80010614:	4791                	li	a5,4
80010616:	00e7f463          	bgeu	a5,a4,8001061e <.L8>
        return status_invalid_argument;
8001061a:	4789                	li	a5,2
8001061c:	a849                	j	800106ae <.L9>

8001061e <.L8>:
    cfg = ptr->PLL[pll].CFG1;
8001061e:	00b14783          	lbu	a5,11(sp)
80010622:	4732                	lw	a4,12(sp)
80010624:	0785                	add	a5,a5,1
80010626:	079e                	sll	a5,a5,0x7
80010628:	97ba                	add	a5,a5,a4
8001062a:	43dc                	lw	a5,4(a5)
8001062c:	ce3e                	sw	a5,28(sp)
    if (!(cfg & PLLCTL_PLL_CFG1_PLLPD_SW_MASK)) {
8001062e:	4772                	lw	a4,28(sp)
80010630:	020007b7          	lui	a5,0x2000
80010634:	8ff9                	and	a5,a5,a4
80010636:	e399                	bnez	a5,8001063c <.L10>
        return status_success;
80010638:	4781                	li	a5,0
8001063a:	a895                	j	800106ae <.L9>

8001063c <.L10>:
    if (cfg & PLLCTL_PLL_CFG1_PLLCTRL_HW_EN_MASK) {
8001063c:	47f2                	lw	a5,28(sp)
8001063e:	0207d463          	bgez	a5,80010666 <.L11>
        ptr->PLL[pll].CFG1 &= ~PLLCTL_PLL_CFG1_PLLCTRL_HW_EN_MASK;
80010642:	00b14783          	lbu	a5,11(sp)
80010646:	4732                	lw	a4,12(sp)
80010648:	0785                	add	a5,a5,1 # 2000001 <__SHARE_RAM_segment_end__+0xe80001>
8001064a:	079e                	sll	a5,a5,0x7
8001064c:	97ba                	add	a5,a5,a4
8001064e:	43d4                	lw	a3,4(a5)
80010650:	00b14783          	lbu	a5,11(sp)
80010654:	80000737          	lui	a4,0x80000
80010658:	177d                	add	a4,a4,-1 # 7fffffff <__NONCACHEABLE_RAM_segment_end__+0x3effffff>
8001065a:	8f75                	and	a4,a4,a3
8001065c:	46b2                	lw	a3,12(sp)
8001065e:	0785                	add	a5,a5,1
80010660:	079e                	sll	a5,a5,0x7
80010662:	97b6                	add	a5,a5,a3
80010664:	c3d8                	sw	a4,4(a5)

80010666 <.L11>:
    ptr->PLL[pll].CFG1 &= ~PLLCTL_PLL_CFG1_PLLPD_SW_MASK;
80010666:	00b14783          	lbu	a5,11(sp)
8001066a:	4732                	lw	a4,12(sp)
8001066c:	0785                	add	a5,a5,1
8001066e:	079e                	sll	a5,a5,0x7
80010670:	97ba                	add	a5,a5,a4
80010672:	43d4                	lw	a3,4(a5)
80010674:	00b14783          	lbu	a5,11(sp)
80010678:	fe000737          	lui	a4,0xfe000
8001067c:	177d                	add	a4,a4,-1 # fdffffff <__APB_SRAM_segment_end__+0x9f0dfff>
8001067e:	8f75                	and	a4,a4,a3
80010680:	46b2                	lw	a3,12(sp)
80010682:	0785                	add	a5,a5,1
80010684:	079e                	sll	a5,a5,0x7
80010686:	97b6                	add	a5,a5,a3
80010688:	c3d8                	sw	a4,4(a5)
    ptr->PLL[pll].CFG1 |= PLLCTL_PLL_CFG1_PLLCTRL_HW_EN_MASK;
8001068a:	00b14783          	lbu	a5,11(sp)
8001068e:	4732                	lw	a4,12(sp)
80010690:	0785                	add	a5,a5,1
80010692:	079e                	sll	a5,a5,0x7
80010694:	97ba                	add	a5,a5,a4
80010696:	43d4                	lw	a3,4(a5)
80010698:	00b14783          	lbu	a5,11(sp)
8001069c:	80000737          	lui	a4,0x80000
800106a0:	8f55                	or	a4,a4,a3
800106a2:	46b2                	lw	a3,12(sp)
800106a4:	0785                	add	a5,a5,1
800106a6:	079e                	sll	a5,a5,0x7
800106a8:	97b6                	add	a5,a5,a3
800106aa:	c3d8                	sw	a4,4(a5)
    return status_success;
800106ac:	4781                	li	a5,0

800106ae <.L9>:
}
800106ae:	853e                	mv	a0,a5
800106b0:	6105                	add	sp,sp,32
800106b2:	8082                	ret

Disassembly of section .text.can_set_node_mode:

800106b4 <can_set_node_mode>:
{
800106b4:	1101                	add	sp,sp,-32
800106b6:	c62a                	sw	a0,12(sp)
800106b8:	87ae                	mv	a5,a1
800106ba:	00f105a3          	sb	a5,11(sp)
    uint32_t cfg_stat = base->CMD_STA_CMD_CTRL & ~(CAN_CMD_STA_CMD_CTRL_LBME_MASK | CAN_CMD_STA_CMD_CTRL_LBMI_MASK | CAN_CMD_STA_CMD_CTRL_LOM_MASK);
800106be:	47b2                	lw	a5,12(sp)
800106c0:	0a07a703          	lw	a4,160(a5)
800106c4:	77f1                	lui	a5,0xffffc
800106c6:	f9f78793          	add	a5,a5,-97 # ffffbf9f <__APB_SRAM_segment_end__+0xbf09f9f>
800106ca:	8ff9                	and	a5,a5,a4
800106cc:	ce3e                	sw	a5,28(sp)
    if (mode == can_mode_loopback_internal) {
800106ce:	00b14703          	lbu	a4,11(sp)
800106d2:	4785                	li	a5,1
800106d4:	00f71763          	bne	a4,a5,800106e2 <.L7>
        cfg_stat |= CAN_CMD_STA_CMD_CTRL_LBMI_MASK;
800106d8:	47f2                	lw	a5,28(sp)
800106da:	0207e793          	or	a5,a5,32
800106de:	ce3e                	sw	a5,28(sp)
800106e0:	a025                	j	80010708 <.L8>

800106e2 <.L7>:
    } else if (mode == can_mode_loopback_external) {
800106e2:	00b14703          	lbu	a4,11(sp)
800106e6:	4789                	li	a5,2
800106e8:	00f71763          	bne	a4,a5,800106f6 <.L9>
        cfg_stat |= CAN_CMD_STA_CMD_CTRL_LBME_MASK;
800106ec:	47f2                	lw	a5,28(sp)
800106ee:	0407e793          	or	a5,a5,64
800106f2:	ce3e                	sw	a5,28(sp)
800106f4:	a811                	j	80010708 <.L8>

800106f6 <.L9>:
    } else if (mode == can_mode_listen_only) {
800106f6:	00b14703          	lbu	a4,11(sp)
800106fa:	478d                	li	a5,3
800106fc:	00f71663          	bne	a4,a5,80010708 <.L8>
        cfg_stat |= CAN_CMD_STA_CMD_CTRL_LOM_MASK;
80010700:	4772                	lw	a4,28(sp)
80010702:	6791                	lui	a5,0x4
80010704:	8fd9                	or	a5,a5,a4
80010706:	ce3e                	sw	a5,28(sp)

80010708 <.L8>:
    base->CMD_STA_CMD_CTRL = cfg_stat;
80010708:	47b2                	lw	a5,12(sp)
8001070a:	4772                	lw	a4,28(sp)
8001070c:	0ae7a023          	sw	a4,160(a5) # 40a0 <__DLM_segment_used_size__+0xa0>
}
80010710:	0001                	nop
80010712:	6105                	add	sp,sp,32
80010714:	8082                	ret

Disassembly of section .text.can_select_tx_buffer_priority_mode:

80010716 <can_select_tx_buffer_priority_mode>:
{
80010716:	1141                	add	sp,sp,-16
80010718:	c62a                	sw	a0,12(sp)
8001071a:	87ae                	mv	a5,a1
8001071c:	00f105a3          	sb	a5,11(sp)
    if (enable_priority_decision) {
80010720:	00b14783          	lbu	a5,11(sp)
80010724:	cb99                	beqz	a5,8001073a <.L19>
        base->CMD_STA_CMD_CTRL |= CAN_CMD_STA_CMD_CTRL_TSMODE_MASK;
80010726:	47b2                	lw	a5,12(sp)
80010728:	0a07a703          	lw	a4,160(a5)
8001072c:	002007b7          	lui	a5,0x200
80010730:	8f5d                	or	a4,a4,a5
80010732:	47b2                	lw	a5,12(sp)
80010734:	0ae7a023          	sw	a4,160(a5) # 2000a0 <__AXI_SRAM_segment_size__+0x1400a0>
}
80010738:	a819                	j	8001074e <.L21>

8001073a <.L19>:
        base->CMD_STA_CMD_CTRL &= ~CAN_CMD_STA_CMD_CTRL_TSMODE_MASK;
8001073a:	47b2                	lw	a5,12(sp)
8001073c:	0a07a703          	lw	a4,160(a5)
80010740:	ffe007b7          	lui	a5,0xffe00
80010744:	17fd                	add	a5,a5,-1 # ffdfffff <__APB_SRAM_segment_end__+0xbd0dfff>
80010746:	8f7d                	and	a4,a4,a5
80010748:	47b2                	lw	a5,12(sp)
8001074a:	0ae7a023          	sw	a4,160(a5)

8001074e <.L21>:
}
8001074e:	0001                	nop
80010750:	0141                	add	sp,sp,16
80010752:	8082                	ret

Disassembly of section .text.can_enable_self_ack:

80010754 <can_enable_self_ack>:
{
80010754:	1141                	add	sp,sp,-16
80010756:	c62a                	sw	a0,12(sp)
80010758:	87ae                	mv	a5,a1
8001075a:	00f105a3          	sb	a5,11(sp)
    if (enable) {
8001075e:	00b14783          	lbu	a5,11(sp)
80010762:	cb99                	beqz	a5,80010778 <.L23>
        base->CMD_STA_CMD_CTRL |= CAN_CMD_STA_CMD_CTRL_SACK_MASK;
80010764:	47b2                	lw	a5,12(sp)
80010766:	0a07a703          	lw	a4,160(a5)
8001076a:	800007b7          	lui	a5,0x80000
8001076e:	8f5d                	or	a4,a4,a5
80010770:	47b2                	lw	a5,12(sp)
80010772:	0ae7a023          	sw	a4,160(a5) # 800000a0 <__NONCACHEABLE_RAM_segment_end__+0x3f0000a0>
}
80010776:	a819                	j	8001078c <.L25>

80010778 <.L23>:
        base->CMD_STA_CMD_CTRL &= ~CAN_CMD_STA_CMD_CTRL_SACK_MASK;
80010778:	47b2                	lw	a5,12(sp)
8001077a:	0a07a703          	lw	a4,160(a5)
8001077e:	800007b7          	lui	a5,0x80000
80010782:	17fd                	add	a5,a5,-1 # 7fffffff <__NONCACHEABLE_RAM_segment_end__+0x3effffff>
80010784:	8f7d                	and	a4,a4,a5
80010786:	47b2                	lw	a5,12(sp)
80010788:	0ae7a023          	sw	a4,160(a5)

8001078c <.L25>:
}
8001078c:	0001                	nop
8001078e:	0141                	add	sp,sp,16
80010790:	8082                	ret

Disassembly of section .text.can_enable_can_fd_iso_mode:

80010792 <can_enable_can_fd_iso_mode>:
{
80010792:	1141                	add	sp,sp,-16
80010794:	c62a                	sw	a0,12(sp)
80010796:	87ae                	mv	a5,a1
80010798:	00f105a3          	sb	a5,11(sp)
    if (enable) {
8001079c:	00b14783          	lbu	a5,11(sp)
800107a0:	cb99                	beqz	a5,800107b6 <.L27>
        base->CMD_STA_CMD_CTRL |= CAN_CMD_STA_CMD_CTRL_FD_ISO_MASK;
800107a2:	47b2                	lw	a5,12(sp)
800107a4:	0a07a703          	lw	a4,160(a5)
800107a8:	008007b7          	lui	a5,0x800
800107ac:	8f5d                	or	a4,a4,a5
800107ae:	47b2                	lw	a5,12(sp)
800107b0:	0ae7a023          	sw	a4,160(a5) # 8000a0 <_flash_size+0xa0>
}
800107b4:	a819                	j	800107ca <.L29>

800107b6 <.L27>:
        base->CMD_STA_CMD_CTRL &= ~CAN_CMD_STA_CMD_CTRL_FD_ISO_MASK;
800107b6:	47b2                	lw	a5,12(sp)
800107b8:	0a07a703          	lw	a4,160(a5)
800107bc:	ff8007b7          	lui	a5,0xff800
800107c0:	17fd                	add	a5,a5,-1 # ff7fffff <__APB_SRAM_segment_end__+0xb70dfff>
800107c2:	8f7d                	and	a4,a4,a5
800107c4:	47b2                	lw	a5,12(sp)
800107c6:	0ae7a023          	sw	a4,160(a5)

800107ca <.L29>:
}
800107ca:	0001                	nop
800107cc:	0141                	add	sp,sp,16
800107ce:	8082                	ret

Disassembly of section .text.can_enable_tx_rx_irq:

800107d0 <can_enable_tx_rx_irq>:
{
800107d0:	1141                	add	sp,sp,-16
800107d2:	c62a                	sw	a0,12(sp)
800107d4:	87ae                	mv	a5,a1
800107d6:	00f105a3          	sb	a5,11(sp)
    base->RTIE |= mask;
800107da:	47b2                	lw	a5,12(sp)
800107dc:	0a47c783          	lbu	a5,164(a5)
800107e0:	0ff7f793          	zext.b	a5,a5
800107e4:	00b14703          	lbu	a4,11(sp)
800107e8:	8fd9                	or	a5,a5,a4
800107ea:	0ff7f713          	zext.b	a4,a5
800107ee:	47b2                	lw	a5,12(sp)
800107f0:	0ae78223          	sb	a4,164(a5)
}
800107f4:	0001                	nop
800107f6:	0141                	add	sp,sp,16
800107f8:	8082                	ret

Disassembly of section .text.can_enable_error_irq:

800107fa <can_enable_error_irq>:
{
800107fa:	1141                	add	sp,sp,-16
800107fc:	c62a                	sw	a0,12(sp)
800107fe:	87ae                	mv	a5,a1
80010800:	00f105a3          	sb	a5,11(sp)
    base->ERRINT |= mask;
80010804:	47b2                	lw	a5,12(sp)
80010806:	0a67c783          	lbu	a5,166(a5)
8001080a:	0ff7f793          	zext.b	a5,a5
8001080e:	00b14703          	lbu	a4,11(sp)
80010812:	8fd9                	or	a5,a5,a4
80010814:	0ff7f713          	zext.b	a4,a5
80010818:	47b2                	lw	a5,12(sp)
8001081a:	0ae78323          	sb	a4,166(a5)
}
8001081e:	0001                	nop
80010820:	0141                	add	sp,sp,16
80010822:	8082                	ret

Disassembly of section .text.can_disable_filter:

80010824 <can_disable_filter>:
 *
 * @param [in] base CAN base address
 * @param index  CAN filter index
 */
static inline void can_disable_filter(CAN_Type *base, uint32_t index)
{
80010824:	1141                	add	sp,sp,-16
80010826:	c62a                	sw	a0,12(sp)
80010828:	c42e                	sw	a1,8(sp)
    base->ACF_EN &= (uint16_t) ~(1U << index);
8001082a:	47b2                	lw	a5,12(sp)
8001082c:	0b67d783          	lhu	a5,182(a5)
80010830:	01079713          	sll	a4,a5,0x10
80010834:	8341                	srl	a4,a4,0x10
80010836:	47a2                	lw	a5,8(sp)
80010838:	4685                	li	a3,1
8001083a:	00f697b3          	sll	a5,a3,a5
8001083e:	07c2                	sll	a5,a5,0x10
80010840:	83c1                	srl	a5,a5,0x10
80010842:	fff7c793          	not	a5,a5
80010846:	07c2                	sll	a5,a5,0x10
80010848:	83c1                	srl	a5,a5,0x10
8001084a:	8ff9                	and	a5,a5,a4
8001084c:	01079713          	sll	a4,a5,0x10
80010850:	8341                	srl	a4,a4,0x10
80010852:	47b2                	lw	a5,12(sp)
80010854:	0ae79b23          	sh	a4,182(a5)
}
80010858:	0001                	nop
8001085a:	0141                	add	sp,sp,16
8001085c:	8082                	ret

Disassembly of section .text.can_set_slow_speed_timing:

8001085e <can_set_slow_speed_timing>:
 * @brief Configure the Slow Speed Bit timing using low-level interface
 * @param [in] base CAN base address
 * @param [in] param CAN bit timing parameter
 */
static inline void can_set_slow_speed_timing(CAN_Type *base, const can_bit_timing_param_t *param)
{
8001085e:	1141                	add	sp,sp,-16
80010860:	c62a                	sw	a0,12(sp)
80010862:	c42e                	sw	a1,8(sp)
    base->S_PRESC = CAN_S_PRESC_S_PRESC_SET(param->prescaler - 1U) | CAN_S_PRESC_S_SEG_1_SET(param->num_seg1 - 2U) |
80010864:	47a2                	lw	a5,8(sp)
80010866:	0007d783          	lhu	a5,0(a5)
8001086a:	17fd                	add	a5,a5,-1
8001086c:	01879713          	sll	a4,a5,0x18
80010870:	47a2                	lw	a5,8(sp)
80010872:	0027d783          	lhu	a5,2(a5)
80010876:	17f9                	add	a5,a5,-2
80010878:	0ff7f793          	zext.b	a5,a5
8001087c:	8f5d                	or	a4,a4,a5
                                CAN_S_PRESC_S_SEG_2_SET(param->num_seg2 - 1U) | CAN_S_PRESC_S_SJW_SET(param->num_sjw - 1U);
8001087e:	47a2                	lw	a5,8(sp)
80010880:	0047d783          	lhu	a5,4(a5)
80010884:	17fd                	add	a5,a5,-1
80010886:	00879693          	sll	a3,a5,0x8
8001088a:	67a1                	lui	a5,0x8
8001088c:	f0078793          	add	a5,a5,-256 # 7f00 <__DLM_segment_used_size__+0x3f00>
80010890:	8ff5                	and	a5,a5,a3
    base->S_PRESC = CAN_S_PRESC_S_PRESC_SET(param->prescaler - 1U) | CAN_S_PRESC_S_SEG_1_SET(param->num_seg1 - 2U) |
80010892:	8f5d                	or	a4,a4,a5
                                CAN_S_PRESC_S_SEG_2_SET(param->num_seg2 - 1U) | CAN_S_PRESC_S_SJW_SET(param->num_sjw - 1U);
80010894:	47a2                	lw	a5,8(sp)
80010896:	0067d783          	lhu	a5,6(a5)
8001089a:	17fd                	add	a5,a5,-1
8001089c:	01079693          	sll	a3,a5,0x10
800108a0:	007f07b7          	lui	a5,0x7f0
800108a4:	8ff5                	and	a5,a5,a3
800108a6:	8f5d                	or	a4,a4,a5
    base->S_PRESC = CAN_S_PRESC_S_PRESC_SET(param->prescaler - 1U) | CAN_S_PRESC_S_SEG_1_SET(param->num_seg1 - 2U) |
800108a8:	47b2                	lw	a5,12(sp)
800108aa:	0ae7a423          	sw	a4,168(a5) # 7f00a8 <__NONCACHEABLE_RAM_segment_size__+0x3f00a8>
}
800108ae:	0001                	nop
800108b0:	0141                	add	sp,sp,16
800108b2:	8082                	ret

Disassembly of section .text.is_can_bit_timing_param_valid:

800108b4 <is_can_bit_timing_param_valid>:

    return status;
}

static bool is_can_bit_timing_param_valid(can_bit_timing_option_t option, const can_bit_timing_param_t *param)
{
800108b4:	1101                	add	sp,sp,-32
800108b6:	87aa                	mv	a5,a0
800108b8:	c42e                	sw	a1,8(sp)
800108ba:	00f107a3          	sb	a5,15(sp)
    bool result = false;
800108be:	00010fa3          	sb	zero,31(sp)
    const can_bit_timing_table_t *tbl = &s_can_bit_timing_tbl[(uint8_t) option];
800108c2:	00f14703          	lbu	a4,15(sp)
800108c6:	87ba                	mv	a5,a4
800108c8:	078e                	sll	a5,a5,0x3
800108ca:	97ba                	add	a5,a5,a4
800108cc:	8000f737          	lui	a4,0x8000f
800108d0:	16870713          	add	a4,a4,360 # 8000f168 <s_can_bit_timing_tbl>
800108d4:	97ba                	add	a5,a5,a4
800108d6:	cc3e                	sw	a5,24(sp)
    do {
        if ((param->num_seg1 < tbl->seg1_min) || (param->num_seg1 > tbl->seg1_max)) {
800108d8:	47a2                	lw	a5,8(sp)
800108da:	0027d783          	lhu	a5,2(a5)
800108de:	4762                	lw	a4,24(sp)
800108e0:	00274703          	lbu	a4,2(a4)
800108e4:	06e7e663          	bltu	a5,a4,80010950 <.L66>
800108e8:	47a2                	lw	a5,8(sp)
800108ea:	0027d783          	lhu	a5,2(a5)
800108ee:	4762                	lw	a4,24(sp)
800108f0:	00374703          	lbu	a4,3(a4)
800108f4:	04f76e63          	bltu	a4,a5,80010950 <.L66>
            break;
        }
        if ((param->num_seg2 < tbl->seg2_min) || (param->num_seg2 > tbl->seg2_max)) {
800108f8:	47a2                	lw	a5,8(sp)
800108fa:	0047d783          	lhu	a5,4(a5)
800108fe:	4762                	lw	a4,24(sp)
80010900:	00474703          	lbu	a4,4(a4)
80010904:	04e7e663          	bltu	a5,a4,80010950 <.L66>
80010908:	47a2                	lw	a5,8(sp)
8001090a:	0047d783          	lhu	a5,4(a5)
8001090e:	4762                	lw	a4,24(sp)
80010910:	00574703          	lbu	a4,5(a4)
80010914:	02f76e63          	bltu	a4,a5,80010950 <.L66>
            break;
        }
        if ((param->num_sjw < tbl->sjw_min) || (param->num_sjw > tbl->sjw_max)) {
80010918:	47a2                	lw	a5,8(sp)
8001091a:	0067d783          	lhu	a5,6(a5)
8001091e:	4762                	lw	a4,24(sp)
80010920:	00674703          	lbu	a4,6(a4)
80010924:	02e7e663          	bltu	a5,a4,80010950 <.L66>
80010928:	47a2                	lw	a5,8(sp)
8001092a:	0067d783          	lhu	a5,6(a5)
8001092e:	4762                	lw	a4,24(sp)
80010930:	00774703          	lbu	a4,7(a4)
80010934:	00f76e63          	bltu	a4,a5,80010950 <.L66>
            break;
        }
        if (param->prescaler > NUM_PRESCALE_MAX) {
80010938:	47a2                	lw	a5,8(sp)
8001093a:	0007d703          	lhu	a4,0(a5)
8001093e:	10000793          	li	a5,256
80010942:	00e7e663          	bltu	a5,a4,8001094e <.L69>
            break;
        }
        result = true;
80010946:	4785                	li	a5,1
80010948:	00f10fa3          	sb	a5,31(sp)
8001094c:	a011                	j	80010950 <.L66>

8001094e <.L69>:
            break;
8001094e:	0001                	nop

80010950 <.L66>:
    } while (false);

    return result;
80010950:	01f14783          	lbu	a5,31(sp)
}
80010954:	853e                	mv	a0,a5
80010956:	6105                	add	sp,sp,32
80010958:	8082                	ret

Disassembly of section .text.can_set_bit_timing:

8001095a <can_set_bit_timing>:

hpm_stat_t can_set_bit_timing(CAN_Type *base, can_bit_timing_option_t option,
                              uint32_t src_clk_freq, uint32_t baudrate,
                              uint16_t samplepoint_min, uint16_t samplepoint_max)
{
8001095a:	7139                	add	sp,sp,-64
8001095c:	de06                	sw	ra,60(sp)
8001095e:	ce2a                	sw	a0,28(sp)
80010960:	ca32                	sw	a2,20(sp)
80010962:	c836                	sw	a3,16(sp)
80010964:	86ba                	mv	a3,a4
80010966:	873e                	mv	a4,a5
80010968:	87ae                	mv	a5,a1
8001096a:	00f10da3          	sb	a5,27(sp)
8001096e:	87b6                	mv	a5,a3
80010970:	00f11c23          	sh	a5,24(sp)
80010974:	87ba                	mv	a5,a4
80010976:	00f11723          	sh	a5,14(sp)
    hpm_stat_t status = status_invalid_argument;
8001097a:	4789                	li	a5,2
8001097c:	d63e                	sw	a5,44(sp)

8001097e <.LBB7>:

    do {
        if (base == NULL) {
8001097e:	47f2                	lw	a5,28(sp)
80010980:	cbc5                	beqz	a5,80010a30 <.L77>
            break;
        }

        can_bit_timing_param_t timing_param;
        status = can_calculate_bit_timing(src_clk_freq, option, baudrate, samplepoint_min, samplepoint_max, &timing_param);
80010982:	105c                	add	a5,sp,36
80010984:	00e15703          	lhu	a4,14(sp)
80010988:	01815683          	lhu	a3,24(sp)
8001098c:	01b14583          	lbu	a1,27(sp)
80010990:	4642                	lw	a2,16(sp)
80010992:	4552                	lw	a0,20(sp)
80010994:	099030ef          	jal	8001422c <can_calculate_bit_timing>
80010998:	d62a                	sw	a0,44(sp)

        if (status == status_success) {
8001099a:	57b2                	lw	a5,44(sp)
8001099c:	ebd9                	bnez	a5,80010a32 <.L72>
            if (option < can_bit_timing_canfd_data) {
8001099e:	01b14703          	lbu	a4,27(sp)
800109a2:	4785                	li	a5,1
800109a4:	04e7e463          	bltu	a5,a4,800109ec <.L74>
                base->S_PRESC = CAN_S_PRESC_S_PRESC_SET(timing_param.prescaler - 1U) | CAN_S_PRESC_S_SEG_1_SET(timing_param.num_seg1 - 2U) |
800109a8:	02415783          	lhu	a5,36(sp)
800109ac:	17fd                	add	a5,a5,-1
800109ae:	01879713          	sll	a4,a5,0x18
800109b2:	02615783          	lhu	a5,38(sp)
800109b6:	17f9                	add	a5,a5,-2
800109b8:	0ff7f793          	zext.b	a5,a5
800109bc:	8f5d                	or	a4,a4,a5
                                CAN_S_PRESC_S_SEG_2_SET(timing_param.num_seg2 - 1U) | CAN_S_PRESC_S_SJW_SET(timing_param.num_sjw - 1U);
800109be:	02815783          	lhu	a5,40(sp)
800109c2:	17fd                	add	a5,a5,-1
800109c4:	00879693          	sll	a3,a5,0x8
800109c8:	67a1                	lui	a5,0x8
800109ca:	f0078793          	add	a5,a5,-256 # 7f00 <__DLM_segment_used_size__+0x3f00>
800109ce:	8ff5                	and	a5,a5,a3
                base->S_PRESC = CAN_S_PRESC_S_PRESC_SET(timing_param.prescaler - 1U) | CAN_S_PRESC_S_SEG_1_SET(timing_param.num_seg1 - 2U) |
800109d0:	8f5d                	or	a4,a4,a5
                                CAN_S_PRESC_S_SEG_2_SET(timing_param.num_seg2 - 1U) | CAN_S_PRESC_S_SJW_SET(timing_param.num_sjw - 1U);
800109d2:	02a15783          	lhu	a5,42(sp)
800109d6:	17fd                	add	a5,a5,-1
800109d8:	01079693          	sll	a3,a5,0x10
800109dc:	007f07b7          	lui	a5,0x7f0
800109e0:	8ff5                	and	a5,a5,a3
800109e2:	8f5d                	or	a4,a4,a5
                base->S_PRESC = CAN_S_PRESC_S_PRESC_SET(timing_param.prescaler - 1U) | CAN_S_PRESC_S_SEG_1_SET(timing_param.num_seg1 - 2U) |
800109e4:	47f2                	lw	a5,28(sp)
800109e6:	0ae7a423          	sw	a4,168(a5) # 7f00a8 <__NONCACHEABLE_RAM_segment_size__+0x3f00a8>
800109ea:	a089                	j	80010a2c <.L75>

800109ec <.L74>:
            } else {
                base->F_PRESC = CAN_F_PRESC_F_PRESC_SET(timing_param.prescaler - 1U) | CAN_F_PRESC_F_SEG_1_SET(timing_param.num_seg1 - 2U) |
800109ec:	02415783          	lhu	a5,36(sp)
800109f0:	17fd                	add	a5,a5,-1
800109f2:	01879713          	sll	a4,a5,0x18
800109f6:	02615783          	lhu	a5,38(sp)
800109fa:	17f9                	add	a5,a5,-2
800109fc:	8bbd                	and	a5,a5,15
800109fe:	8f5d                	or	a4,a4,a5
                                CAN_F_PRESC_F_SEG_2_SET(timing_param.num_seg2 - 1U) | CAN_F_PRESC_F_SJW_SET(timing_param.num_sjw - 1U);
80010a00:	02815783          	lhu	a5,40(sp)
80010a04:	17fd                	add	a5,a5,-1
80010a06:	00879693          	sll	a3,a5,0x8
80010a0a:	6785                	lui	a5,0x1
80010a0c:	f0078793          	add	a5,a5,-256 # f00 <__NOR_CFG_OPTION_segment_size__+0x300>
80010a10:	8ff5                	and	a5,a5,a3
                base->F_PRESC = CAN_F_PRESC_F_PRESC_SET(timing_param.prescaler - 1U) | CAN_F_PRESC_F_SEG_1_SET(timing_param.num_seg1 - 2U) |
80010a12:	8f5d                	or	a4,a4,a5
                                CAN_F_PRESC_F_SEG_2_SET(timing_param.num_seg2 - 1U) | CAN_F_PRESC_F_SJW_SET(timing_param.num_sjw - 1U);
80010a14:	02a15783          	lhu	a5,42(sp)
80010a18:	17fd                	add	a5,a5,-1
80010a1a:	01079693          	sll	a3,a5,0x10
80010a1e:	000f07b7          	lui	a5,0xf0
80010a22:	8ff5                	and	a5,a5,a3
80010a24:	8f5d                	or	a4,a4,a5
                base->F_PRESC = CAN_F_PRESC_F_PRESC_SET(timing_param.prescaler - 1U) | CAN_F_PRESC_F_SEG_1_SET(timing_param.num_seg1 - 2U) |
80010a26:	47f2                	lw	a5,28(sp)
80010a28:	0ae7a623          	sw	a4,172(a5) # f00ac <__AXI_SRAM_segment_size__+0x300ac>

80010a2c <.L75>:

            }
            status = status_success;
80010a2c:	d602                	sw	zero,44(sp)
80010a2e:	a011                	j	80010a32 <.L72>

80010a30 <.L77>:
            break;
80010a30:	0001                	nop

80010a32 <.L72>:
        }

    } while (false);

    return status;
80010a32:	57b2                	lw	a5,44(sp)
}
80010a34:	853e                	mv	a0,a5
80010a36:	50f2                	lw	ra,60(sp)
80010a38:	6121                	add	sp,sp,64
80010a3a:	8082                	ret

Disassembly of section .text.can_set_filter:

80010a3c <can_set_filter>:

hpm_stat_t can_set_filter(CAN_Type *base, const can_filter_config_t *config)
{
80010a3c:	1101                	add	sp,sp,-32
80010a3e:	c62a                	sw	a0,12(sp)
80010a40:	c42e                	sw	a1,8(sp)
    hpm_stat_t status = status_invalid_argument;
80010a42:	4789                	li	a5,2
80010a44:	ce3e                	sw	a5,28(sp)

80010a46 <.LBB8>:

    do {
        if ((base == NULL) || (config == NULL)) {
80010a46:	47b2                	lw	a5,12(sp)
80010a48:	10078b63          	beqz	a5,80010b5e <.L79>
80010a4c:	47a2                	lw	a5,8(sp)
80010a4e:	10078863          	beqz	a5,80010b5e <.L79>
            break;
        }
        if (config->index > CAN_FILTER_INDEX_MAX) {
80010a52:	47a2                	lw	a5,8(sp)
80010a54:	0007d703          	lhu	a4,0(a5)
80010a58:	47bd                	li	a5,15
80010a5a:	00e7f763          	bgeu	a5,a4,80010a68 <.L80>
            status = status_can_filter_index_invalid;
80010a5e:	6795                	lui	a5,0x5
80010a60:	a3f78793          	add	a5,a5,-1473 # 4a3f <__DLM_segment_used_size__+0xa3f>
80010a64:	ce3e                	sw	a5,28(sp)
            break;
80010a66:	a8e5                	j	80010b5e <.L79>

80010a68 <.L80>:
        }

        /* Configure acceptance code */
        base->ACFCTRL = CAN_ACFCTRL_ACFADR_SET(config->index);
80010a68:	47a2                	lw	a5,8(sp)
80010a6a:	0007d783          	lhu	a5,0(a5)
80010a6e:	0ff7f793          	zext.b	a5,a5
80010a72:	8bbd                	and	a5,a5,15
80010a74:	0ff7f713          	zext.b	a4,a5
80010a78:	47b2                	lw	a5,12(sp)
80010a7a:	0ae78a23          	sb	a4,180(a5)
        base->ACF = CAN_ACF_CODE_MASK_SET(config->code);
80010a7e:	47a2                	lw	a5,8(sp)
80010a80:	43d8                	lw	a4,4(a5)
80010a82:	200007b7          	lui	a5,0x20000
80010a86:	17fd                	add	a5,a5,-1 # 1fffffff <__SHARE_RAM_segment_end__+0x1ee7ffff>
80010a88:	8f7d                	and	a4,a4,a5
80010a8a:	47b2                	lw	a5,12(sp)
80010a8c:	0ae7ac23          	sw	a4,184(a5)

        /* Configure acceptance mask */
        uint32_t acf_value = CAN_ACF_CODE_MASK_SET(config->mask);
80010a90:	47a2                	lw	a5,8(sp)
80010a92:	4798                	lw	a4,8(a5)
80010a94:	200007b7          	lui	a5,0x20000
80010a98:	17fd                	add	a5,a5,-1 # 1fffffff <__SHARE_RAM_segment_end__+0x1ee7ffff>
80010a9a:	8ff9                	and	a5,a5,a4
80010a9c:	cc3e                	sw	a5,24(sp)
        if (config->id_mode == can_filter_id_mode_standard_frames) {
80010a9e:	47a2                	lw	a5,8(sp)
80010aa0:	0027c703          	lbu	a4,2(a5)
80010aa4:	4785                	li	a5,1
80010aa6:	00f71863          	bne	a4,a5,80010ab6 <.L81>
            acf_value |= CAN_ACF_AIDEE_MASK;
80010aaa:	4762                	lw	a4,24(sp)
80010aac:	400007b7          	lui	a5,0x40000
80010ab0:	8fd9                	or	a5,a5,a4
80010ab2:	cc3e                	sw	a5,24(sp)
80010ab4:	a821                	j	80010acc <.L82>

80010ab6 <.L81>:
        } else if (config->id_mode == can_filter_id_mode_extended_frames) {
80010ab6:	47a2                	lw	a5,8(sp)
80010ab8:	0027c703          	lbu	a4,2(a5) # 40000002 <__SDRAM_segment_start__+0x2>
80010abc:	4789                	li	a5,2
80010abe:	00f71763          	bne	a4,a5,80010acc <.L82>
            acf_value |= CAN_ACF_AIDEE_MASK | CAN_ACF_AIDE_MASK;
80010ac2:	4762                	lw	a4,24(sp)
80010ac4:	600007b7          	lui	a5,0x60000
80010ac8:	8fd9                	or	a5,a5,a4
80010aca:	cc3e                	sw	a5,24(sp)

80010acc <.L82>:
        } else {
            /* Treat it as the default mode */
            acf_value |= 0;
        }

        base->ACFCTRL = CAN_ACFCTRL_SELMASK_MASK | CAN_ACFCTRL_ACFADR_SET(config->index);
80010acc:	47a2                	lw	a5,8(sp)
80010ace:	0007d783          	lhu	a5,0(a5) # 60000000 <__NONCACHEABLE_RAM_segment_end__+0x1f000000>
80010ad2:	0ff7f793          	zext.b	a5,a5
80010ad6:	8bbd                	and	a5,a5,15
80010ad8:	0ff7f793          	zext.b	a5,a5
80010adc:	0207e793          	or	a5,a5,32
80010ae0:	0ff7f713          	zext.b	a4,a5
80010ae4:	47b2                	lw	a5,12(sp)
80010ae6:	0ae78a23          	sb	a4,180(a5)
        base->ACF = acf_value;
80010aea:	47b2                	lw	a5,12(sp)
80010aec:	4762                	lw	a4,24(sp)
80010aee:	0ae7ac23          	sw	a4,184(a5)

        if (config->enable) {
80010af2:	47a2                	lw	a5,8(sp)
80010af4:	0037c783          	lbu	a5,3(a5)
80010af8:	cb85                	beqz	a5,80010b28 <.L84>
            base->ACF_EN |= (1U << config->index);
80010afa:	47b2                	lw	a5,12(sp)
80010afc:	0b67d783          	lhu	a5,182(a5)
80010b00:	01079713          	sll	a4,a5,0x10
80010b04:	8341                	srl	a4,a4,0x10
80010b06:	47a2                	lw	a5,8(sp)
80010b08:	0007d783          	lhu	a5,0(a5)
80010b0c:	86be                	mv	a3,a5
80010b0e:	4785                	li	a5,1
80010b10:	00d797b3          	sll	a5,a5,a3
80010b14:	07c2                	sll	a5,a5,0x10
80010b16:	83c1                	srl	a5,a5,0x10
80010b18:	8fd9                	or	a5,a5,a4
80010b1a:	01079713          	sll	a4,a5,0x10
80010b1e:	8341                	srl	a4,a4,0x10
80010b20:	47b2                	lw	a5,12(sp)
80010b22:	0ae79b23          	sh	a4,182(a5)
80010b26:	a81d                	j	80010b5c <.L85>

80010b28 <.L84>:
        } else {
            base->ACF_EN &= (uint16_t) ~(1U << config->index);
80010b28:	47b2                	lw	a5,12(sp)
80010b2a:	0b67d783          	lhu	a5,182(a5)
80010b2e:	01079713          	sll	a4,a5,0x10
80010b32:	8341                	srl	a4,a4,0x10
80010b34:	47a2                	lw	a5,8(sp)
80010b36:	0007d783          	lhu	a5,0(a5)
80010b3a:	86be                	mv	a3,a5
80010b3c:	4785                	li	a5,1
80010b3e:	00d797b3          	sll	a5,a5,a3
80010b42:	07c2                	sll	a5,a5,0x10
80010b44:	83c1                	srl	a5,a5,0x10
80010b46:	fff7c793          	not	a5,a5
80010b4a:	07c2                	sll	a5,a5,0x10
80010b4c:	83c1                	srl	a5,a5,0x10
80010b4e:	8ff9                	and	a5,a5,a4
80010b50:	01079713          	sll	a4,a5,0x10
80010b54:	8341                	srl	a4,a4,0x10
80010b56:	47b2                	lw	a5,12(sp)
80010b58:	0ae79b23          	sh	a4,182(a5)

80010b5c <.L85>:
        }
        status = status_success;
80010b5c:	ce02                	sw	zero,28(sp)

80010b5e <.L79>:
    } while (false);

    return status;
80010b5e:	47f2                	lw	a5,28(sp)
}
80010b60:	853e                	mv	a0,a5
80010b62:	6105                	add	sp,sp,32
80010b64:	8082                	ret

Disassembly of section .text.can_get_data_words_from_dlc:

80010b66 <can_get_data_words_from_dlc>:

static uint8_t can_get_data_words_from_dlc(uint32_t dlc)
{
80010b66:	1101                	add	sp,sp,-32
80010b68:	c62a                	sw	a0,12(sp)
    uint32_t copy_words = 0;
80010b6a:	ce02                	sw	zero,28(sp)

    dlc &= 0xFU;
80010b6c:	47b2                	lw	a5,12(sp)
80010b6e:	8bbd                	and	a5,a5,15
80010b70:	c63e                	sw	a5,12(sp)
    if (dlc <= 8U) {
80010b72:	4732                	lw	a4,12(sp)
80010b74:	47a1                	li	a5,8
80010b76:	00e7e763          	bltu	a5,a4,80010b84 <.L88>
        copy_words = (dlc + 3U) / sizeof(uint32_t);
80010b7a:	47b2                	lw	a5,12(sp)
80010b7c:	078d                	add	a5,a5,3
80010b7e:	8389                	srl	a5,a5,0x2
80010b80:	ce3e                	sw	a5,28(sp)
80010b82:	a099                	j	80010bc8 <.L89>

80010b84 <.L88>:
    } else {
        switch (dlc) {
80010b84:	47b2                	lw	a5,12(sp)
80010b86:	17dd                	add	a5,a5,-9
80010b88:	4719                	li	a4,6
80010b8a:	02f76e63          	bltu	a4,a5,80010bc6 <.L100>
80010b8e:	00279713          	sll	a4,a5,0x2
80010b92:	94818793          	add	a5,gp,-1720 # 8000d7c8 <.L92>
80010b96:	97ba                	add	a5,a5,a4
80010b98:	439c                	lw	a5,0(a5)
80010b9a:	8782                	jr	a5

80010b9c <.L98>:
        case can_payload_size_12:
            copy_words = 3U;
80010b9c:	478d                	li	a5,3
80010b9e:	ce3e                	sw	a5,28(sp)
            break;
80010ba0:	a025                	j	80010bc8 <.L89>

80010ba2 <.L97>:
        case can_payload_size_16:
            copy_words = 4U;
80010ba2:	4791                	li	a5,4
80010ba4:	ce3e                	sw	a5,28(sp)
            break;
80010ba6:	a00d                	j	80010bc8 <.L89>

80010ba8 <.L96>:
        case can_payload_size_20:
            copy_words = 5U;
80010ba8:	4795                	li	a5,5
80010baa:	ce3e                	sw	a5,28(sp)
            break;
80010bac:	a831                	j	80010bc8 <.L89>

80010bae <.L95>:
        case can_payload_size_24:
            copy_words = 6U;
80010bae:	4799                	li	a5,6
80010bb0:	ce3e                	sw	a5,28(sp)
            break;
80010bb2:	a819                	j	80010bc8 <.L89>

80010bb4 <.L94>:
        case can_payload_size_32:
            copy_words = 8U;
80010bb4:	47a1                	li	a5,8
80010bb6:	ce3e                	sw	a5,28(sp)
            break;
80010bb8:	a801                	j	80010bc8 <.L89>

80010bba <.L93>:
        case can_payload_size_48:
            copy_words = 12U;
80010bba:	47b1                	li	a5,12
80010bbc:	ce3e                	sw	a5,28(sp)
            break;
80010bbe:	a029                	j	80010bc8 <.L89>

80010bc0 <.L91>:
        case can_payload_size_64:
            copy_words = 16U;
80010bc0:	47c1                	li	a5,16
80010bc2:	ce3e                	sw	a5,28(sp)
            break;
80010bc4:	a011                	j	80010bc8 <.L89>

80010bc6 <.L100>:
        default:
            /* Code should never touch here */
            break;
80010bc6:	0001                	nop

80010bc8 <.L89>:
        }
    }

    return copy_words;
80010bc8:	47f2                	lw	a5,28(sp)
80010bca:	0ff7f793          	zext.b	a5,a5
}
80010bce:	853e                	mv	a0,a5
80010bd0:	6105                	add	sp,sp,32
80010bd2:	8082                	ret

Disassembly of section .text.can_init:

80010bd4 <can_init>:

    return status;
}

hpm_stat_t can_init(CAN_Type *base, can_config_t *config, uint32_t src_clk_freq)
{
80010bd4:	715d                	add	sp,sp,-80
80010bd6:	c686                	sw	ra,76(sp)
80010bd8:	c62a                	sw	a0,12(sp)
80010bda:	c42e                	sw	a1,8(sp)
80010bdc:	c232                	sw	a2,4(sp)
    hpm_stat_t status = status_invalid_argument;
80010bde:	4789                	li	a5,2
80010be0:	de3e                	sw	a5,60(sp)

80010be2 <.LBB16>:

    do {

        HPM_BREAK_IF((base == NULL) || (config == NULL) || (src_clk_freq == 0U) || (config->filter_list_num > 16U));
80010be2:	47b2                	lw	a5,12(sp)
80010be4:	2a078663          	beqz	a5,80010e90 <.L164>
80010be8:	47a2                	lw	a5,8(sp)
80010bea:	2a078363          	beqz	a5,80010e90 <.L164>
80010bee:	4792                	lw	a5,4(sp)
80010bf0:	2a078063          	beqz	a5,80010e90 <.L164>
80010bf4:	47a2                	lw	a5,8(sp)
80010bf6:	0177c703          	lbu	a4,23(a5)
80010bfa:	47c1                	li	a5,16
80010bfc:	28e7ea63          	bltu	a5,a4,80010e90 <.L164>

        can_reset(base, true);
80010c00:	4585                	li	a1,1
80010c02:	4532                	lw	a0,12(sp)
80010c04:	404030ef          	jal	80014008 <can_reset>

        base->TTCFG &= ~CAN_TTCFG_TTEN_MASK;
80010c08:	47b2                	lw	a5,12(sp)
80010c0a:	0bf7c783          	lbu	a5,191(a5)
80010c0e:	0ff7f793          	zext.b	a5,a5
80010c12:	9bf9                	and	a5,a5,-2
80010c14:	0ff7f713          	zext.b	a4,a5
80010c18:	47b2                	lw	a5,12(sp)
80010c1a:	0ae78fa3          	sb	a4,191(a5)
        base->CMD_STA_CMD_CTRL &= ~CAN_CMD_STA_CMD_CTRL_TTTBM_MASK;
80010c1e:	47b2                	lw	a5,12(sp)
80010c20:	0a07a703          	lw	a4,160(a5)
80010c24:	fff007b7          	lui	a5,0xfff00
80010c28:	17fd                	add	a5,a5,-1 # ffefffff <__APB_SRAM_segment_end__+0xbe0dfff>
80010c2a:	8f7d                	and	a4,a4,a5
80010c2c:	47b2                	lw	a5,12(sp)
80010c2e:	0ae7a023          	sw	a4,160(a5)

        if (!config->use_lowlevel_timing_setting) {
80010c32:	47a2                	lw	a5,8(sp)
80010c34:	0117c783          	lbu	a5,17(a5)
80010c38:	0017c793          	xor	a5,a5,1
80010c3c:	0ff7f793          	zext.b	a5,a5
80010c40:	c3ad                	beqz	a5,80010ca2 <.L165>
            if (config->enable_canfd) {
80010c42:	47a2                	lw	a5,8(sp)
80010c44:	0127c783          	lbu	a5,18(a5)
80010c48:	cf9d                	beqz	a5,80010c86 <.L166>
                status = can_set_bit_timing(base,
80010c4a:	47a2                	lw	a5,8(sp)
80010c4c:	4394                	lw	a3,0(a5)
80010c4e:	47a2                	lw	a5,8(sp)
80010c50:	0087d703          	lhu	a4,8(a5)
80010c54:	47a2                	lw	a5,8(sp)
80010c56:	00a7d783          	lhu	a5,10(a5)
80010c5a:	4612                	lw	a2,4(sp)
80010c5c:	4585                	li	a1,1
80010c5e:	4532                	lw	a0,12(sp)
80010c60:	39ed                	jal	8001095a <can_set_bit_timing>
80010c62:	de2a                	sw	a0,60(sp)
                                            can_bit_timing_canfd_nominal,
                                            src_clk_freq,
                                            config->baudrate,
                                            config->can20_samplepoint_min,
                                            config->can20_samplepoint_max);
                HPM_BREAK_IF(status != status_success);
80010c64:	57f2                	lw	a5,60(sp)
80010c66:	22079563          	bnez	a5,80010e90 <.L164>
                status = can_set_bit_timing(base,
80010c6a:	47a2                	lw	a5,8(sp)
80010c6c:	43d4                	lw	a3,4(a5)
80010c6e:	47a2                	lw	a5,8(sp)
80010c70:	00c7d703          	lhu	a4,12(a5)
80010c74:	47a2                	lw	a5,8(sp)
80010c76:	00e7d783          	lhu	a5,14(a5)
80010c7a:	4612                	lw	a2,4(sp)
80010c7c:	4589                	li	a1,2
80010c7e:	4532                	lw	a0,12(sp)
80010c80:	39e9                	jal	8001095a <can_set_bit_timing>
80010c82:	de2a                	sw	a0,60(sp)
80010c84:	a86d                	j	80010d3e <.L168>

80010c86 <.L166>:
                                            src_clk_freq,
                                            config->baudrate_fd,
                                            config->canfd_samplepoint_min,
                                            config->canfd_samplepoint_max);
            } else {
                status = can_set_bit_timing(base,
80010c86:	47a2                	lw	a5,8(sp)
80010c88:	4394                	lw	a3,0(a5)
80010c8a:	47a2                	lw	a5,8(sp)
80010c8c:	0087d703          	lhu	a4,8(a5)
80010c90:	47a2                	lw	a5,8(sp)
80010c92:	00a7d783          	lhu	a5,10(a5)
80010c96:	4612                	lw	a2,4(sp)
80010c98:	4581                	li	a1,0
80010c9a:	4532                	lw	a0,12(sp)
80010c9c:	397d                	jal	8001095a <can_set_bit_timing>
80010c9e:	de2a                	sw	a0,60(sp)
80010ca0:	a879                	j	80010d3e <.L168>

80010ca2 <.L165>:
                                            config->baudrate,
                                            config->can20_samplepoint_min,
                                            config->can20_samplepoint_max);
            }
        } else {
            if (config->enable_canfd) {
80010ca2:	47a2                	lw	a5,8(sp)
80010ca4:	0127c783          	lbu	a5,18(a5)
80010ca8:	c3bd                	beqz	a5,80010d0e <.L169>

80010caa <.LBB17>:
                bool param_valid = is_can_bit_timing_param_valid(can_bit_timing_canfd_nominal, &config->can_timing);
80010caa:	47a2                	lw	a5,8(sp)
80010cac:	85be                	mv	a1,a5
80010cae:	4505                	li	a0,1
80010cb0:	3111                	jal	800108b4 <is_can_bit_timing_param_valid>
80010cb2:	87aa                	mv	a5,a0
80010cb4:	02f10723          	sb	a5,46(sp)
                if (!param_valid) {
80010cb8:	02e14783          	lbu	a5,46(sp)
80010cbc:	0017c793          	xor	a5,a5,1
80010cc0:	0ff7f793          	zext.b	a5,a5
80010cc4:	c791                	beqz	a5,80010cd0 <.L170>
                    status = status_can_invalid_bit_timing;
80010cc6:	6795                	lui	a5,0x5
80010cc8:	a4178793          	add	a5,a5,-1471 # 4a41 <__DLM_segment_used_size__+0xa41>
80010ccc:	de3e                	sw	a5,60(sp)
                    break;
80010cce:	a2c9                	j	80010e90 <.L164>

80010cd0 <.L170>:
                }
                param_valid = is_can_bit_timing_param_valid(can_bit_timing_canfd_data, &config->canfd_timing);
80010cd0:	47a2                	lw	a5,8(sp)
80010cd2:	07a1                	add	a5,a5,8
80010cd4:	85be                	mv	a1,a5
80010cd6:	4509                	li	a0,2
80010cd8:	3ef1                	jal	800108b4 <is_can_bit_timing_param_valid>
80010cda:	87aa                	mv	a5,a0
80010cdc:	02f10723          	sb	a5,46(sp)
                if (!param_valid) {
80010ce0:	02e14783          	lbu	a5,46(sp)
80010ce4:	0017c793          	xor	a5,a5,1
80010ce8:	0ff7f793          	zext.b	a5,a5
80010cec:	c791                	beqz	a5,80010cf8 <.L171>
                    status = status_can_invalid_bit_timing;
80010cee:	6795                	lui	a5,0x5
80010cf0:	a4178793          	add	a5,a5,-1471 # 4a41 <__DLM_segment_used_size__+0xa41>
80010cf4:	de3e                	sw	a5,60(sp)
                    break;
80010cf6:	aa69                	j	80010e90 <.L164>

80010cf8 <.L171>:
                }
                can_set_slow_speed_timing(base, &config->can_timing);
80010cf8:	47a2                	lw	a5,8(sp)
80010cfa:	85be                	mv	a1,a5
80010cfc:	4532                	lw	a0,12(sp)
80010cfe:	3685                	jal	8001085e <can_set_slow_speed_timing>
                can_set_fast_speed_timing(base, &config->canfd_timing);
80010d00:	47a2                	lw	a5,8(sp)
80010d02:	07a1                	add	a5,a5,8
80010d04:	85be                	mv	a1,a5
80010d06:	4532                	lw	a0,12(sp)
80010d08:	448030ef          	jal	80014150 <can_set_fast_speed_timing>

80010d0c <.LBE17>:
80010d0c:	a805                	j	80010d3c <.L172>

80010d0e <.L169>:
            } else {
                bool param_valid = is_can_bit_timing_param_valid(can_bit_timing_can2_0, &config->can_timing);
80010d0e:	47a2                	lw	a5,8(sp)
80010d10:	85be                	mv	a1,a5
80010d12:	4501                	li	a0,0
80010d14:	3645                	jal	800108b4 <is_can_bit_timing_param_valid>
80010d16:	87aa                	mv	a5,a0
80010d18:	02f107a3          	sb	a5,47(sp)
                if (!param_valid) {
80010d1c:	02f14783          	lbu	a5,47(sp)
80010d20:	0017c793          	xor	a5,a5,1
80010d24:	0ff7f793          	zext.b	a5,a5
80010d28:	c791                	beqz	a5,80010d34 <.L173>
                    status = status_can_invalid_bit_timing;
80010d2a:	6795                	lui	a5,0x5
80010d2c:	a4178793          	add	a5,a5,-1471 # 4a41 <__DLM_segment_used_size__+0xa41>
80010d30:	de3e                	sw	a5,60(sp)
                    break;
80010d32:	aab9                	j	80010e90 <.L164>

80010d34 <.L173>:
                }
                can_set_slow_speed_timing(base, &config->can_timing);
80010d34:	47a2                	lw	a5,8(sp)
80010d36:	85be                	mv	a1,a5
80010d38:	4532                	lw	a0,12(sp)
80010d3a:	3615                	jal	8001085e <can_set_slow_speed_timing>

80010d3c <.L172>:
            }
            status = status_success;
80010d3c:	de02                	sw	zero,60(sp)

80010d3e <.L168>:
        }

        /* Enable Transmitter Delay Compensation as needed */
        uint32_t ssp_offset = CAN_F_PRESC_F_SEG_1_GET(base->F_PRESC) + 2U;
80010d3e:	47b2                	lw	a5,12(sp)
80010d40:	0ac7a783          	lw	a5,172(a5)
80010d44:	8bbd                	and	a5,a5,15
80010d46:	0789                	add	a5,a5,2
80010d48:	d43e                	sw	a5,40(sp)
        can_set_transmitter_delay_compensation(base, ssp_offset, config->enable_tdc);
80010d4a:	57a2                	lw	a5,40(sp)
80010d4c:	0ff7f713          	zext.b	a4,a5
80010d50:	47a2                	lw	a5,8(sp)
80010d52:	0167c783          	lbu	a5,22(a5)
80010d56:	863e                	mv	a2,a5
80010d58:	85ba                	mv	a1,a4
80010d5a:	4532                	lw	a0,12(sp)
80010d5c:	3cc030ef          	jal	80014128 <can_set_transmitter_delay_compensation>

        HPM_BREAK_IF(status != status_success);
80010d60:	57f2                	lw	a5,60(sp)
80010d62:	12079763          	bnez	a5,80010e90 <.L164>


        /* Configure the CAN filters */
        if (config->filter_list_num > CAN_FILTER_NUM_MAX) {
80010d66:	47a2                	lw	a5,8(sp)
80010d68:	0177c703          	lbu	a4,23(a5)
80010d6c:	47c1                	li	a5,16
80010d6e:	00e7f763          	bgeu	a5,a4,80010d7c <.L175>
            status = status_can_filter_num_invalid;
80010d72:	6795                	lui	a5,0x5
80010d74:	a4078793          	add	a5,a5,-1472 # 4a40 <__DLM_segment_used_size__+0xa40>
80010d78:	de3e                	sw	a5,60(sp)
            break;
80010d7a:	aa19                	j	80010e90 <.L164>

80010d7c <.L175>:
        } else if (config->filter_list_num == 0) {
80010d7c:	47a2                	lw	a5,8(sp)
80010d7e:	0177c783          	lbu	a5,23(a5)
80010d82:	ef95                	bnez	a5,80010dbe <.L176>

80010d84 <.LBB19>:
            can_filter_config_t default_filter = CAN_DEFAULT_FILTER_SETTING;
80010d84:	00011e23          	sh	zero,28(sp)
80010d88:	00010f23          	sb	zero,30(sp)
80010d8c:	4785                	li	a5,1
80010d8e:	00f10fa3          	sb	a5,31(sp)
80010d92:	d002                	sw	zero,32(sp)
80010d94:	200007b7          	lui	a5,0x20000
80010d98:	17fd                	add	a5,a5,-1 # 1fffffff <__SHARE_RAM_segment_end__+0x1ee7ffff>
80010d9a:	d23e                	sw	a5,36(sp)

80010d9c <.LBB20>:
            for (uint32_t i = 0; i < CAN_FILTER_NUM_MAX; i++) {
80010d9c:	dc02                	sw	zero,56(sp)
80010d9e:	a039                	j	80010dac <.L177>

80010da0 <.L178>:
                can_disable_filter(base, i);
80010da0:	55e2                	lw	a1,56(sp)
80010da2:	4532                	lw	a0,12(sp)
80010da4:	3441                	jal	80010824 <can_disable_filter>
            for (uint32_t i = 0; i < CAN_FILTER_NUM_MAX; i++) {
80010da6:	57e2                	lw	a5,56(sp)
80010da8:	0785                	add	a5,a5,1
80010daa:	dc3e                	sw	a5,56(sp)

80010dac <.L177>:
80010dac:	5762                	lw	a4,56(sp)
80010dae:	47bd                	li	a5,15
80010db0:	fee7f8e3          	bgeu	a5,a4,80010da0 <.L178>

80010db4 <.LBE20>:
            }
            (void) can_set_filter(base, &default_filter);
80010db4:	087c                	add	a5,sp,28
80010db6:	85be                	mv	a1,a5
80010db8:	4532                	lw	a0,12(sp)
80010dba:	3149                	jal	80010a3c <can_set_filter>

80010dbc <.LBE19>:
80010dbc:	a889                	j	80010e0e <.L179>

80010dbe <.L176>:
        } else {
            for (uint32_t i = 0; i < CAN_FILTER_NUM_MAX; i++) {
80010dbe:	da02                	sw	zero,52(sp)
80010dc0:	a039                	j	80010dce <.L180>

80010dc2 <.L181>:
                can_disable_filter(base, i);
80010dc2:	55d2                	lw	a1,52(sp)
80010dc4:	4532                	lw	a0,12(sp)
80010dc6:	3cb9                	jal	80010824 <can_disable_filter>
            for (uint32_t i = 0; i < CAN_FILTER_NUM_MAX; i++) {
80010dc8:	57d2                	lw	a5,52(sp)
80010dca:	0785                	add	a5,a5,1
80010dcc:	da3e                	sw	a5,52(sp)

80010dce <.L180>:
80010dce:	5752                	lw	a4,52(sp)
80010dd0:	47bd                	li	a5,15
80010dd2:	fee7f8e3          	bgeu	a5,a4,80010dc2 <.L181>

80010dd6 <.LBB22>:
            }
            for (uint32_t i = 0; i < config->filter_list_num; i++) {
80010dd6:	d802                	sw	zero,48(sp)
80010dd8:	a025                	j	80010e00 <.L182>

80010dda <.L185>:
                status = can_set_filter(base, &config->filter_list[i]);
80010dda:	47a2                	lw	a5,8(sp)
80010ddc:	4f94                	lw	a3,24(a5)
80010dde:	5742                	lw	a4,48(sp)
80010de0:	87ba                	mv	a5,a4
80010de2:	0786                	sll	a5,a5,0x1
80010de4:	97ba                	add	a5,a5,a4
80010de6:	078a                	sll	a5,a5,0x2
80010de8:	97b6                	add	a5,a5,a3
80010dea:	85be                	mv	a1,a5
80010dec:	4532                	lw	a0,12(sp)
80010dee:	31b9                	jal	80010a3c <can_set_filter>
80010df0:	de2a                	sw	a0,60(sp)
                if (status != status_success) {
80010df2:	57f2                	lw	a5,60(sp)
80010df4:	c399                	beqz	a5,80010dfa <.L183>
                    return status;
80010df6:	57f2                	lw	a5,60(sp)
80010df8:	a869                	j	80010e92 <.L184>

80010dfa <.L183>:
            for (uint32_t i = 0; i < config->filter_list_num; i++) {
80010dfa:	57c2                	lw	a5,48(sp)
80010dfc:	0785                	add	a5,a5,1
80010dfe:	d83e                	sw	a5,48(sp)

80010e00 <.L182>:
80010e00:	47a2                	lw	a5,8(sp)
80010e02:	0177c783          	lbu	a5,23(a5)
80010e06:	873e                	mv	a4,a5
80010e08:	57c2                	lw	a5,48(sp)
80010e0a:	fce7e8e3          	bltu	a5,a4,80010dda <.L185>

80010e0e <.L179>:
                }
            }
        }

        /* Set CAN FD standard */
        can_enable_can_fd_iso_mode(base, config->enable_can_fd_iso_mode);
80010e0e:	47a2                	lw	a5,8(sp)
80010e10:	01f7c783          	lbu	a5,31(a5)
80010e14:	85be                	mv	a1,a5
80010e16:	4532                	lw	a0,12(sp)
80010e18:	3aad                	jal	80010792 <can_enable_can_fd_iso_mode>

        can_reset(base, false);
80010e1a:	4581                	li	a1,0
80010e1c:	4532                	lw	a0,12(sp)
80010e1e:	1ea030ef          	jal	80014008 <can_reset>

        /* The following mode must be set when the CAN controller is not in reset mode */

        /* Disable re-transmission on PTB on demand */
        can_disable_ptb_retransmission(base, config->disable_ptb_retransmission);
80010e22:	47a2                	lw	a5,8(sp)
80010e24:	0147c783          	lbu	a5,20(a5)
80010e28:	85be                	mv	a1,a5
80010e2a:	4532                	lw	a0,12(sp)
80010e2c:	214030ef          	jal	80014040 <can_disable_ptb_retransmission>
        /* Disable re-transmission on STB on demand */
        can_disable_stb_retransmission(base, config->disable_stb_retransmission);
80010e30:	47a2                	lw	a5,8(sp)
80010e32:	0157c783          	lbu	a5,21(a5)
80010e36:	85be                	mv	a1,a5
80010e38:	4532                	lw	a0,12(sp)
80010e3a:	23e030ef          	jal	80014078 <can_disable_stb_retransmission>

        /* Set Self-ack mode*/
        can_enable_self_ack(base, config->enable_self_ack);
80010e3e:	47a2                	lw	a5,8(sp)
80010e40:	0137c783          	lbu	a5,19(a5)
80010e44:	85be                	mv	a1,a5
80010e46:	4532                	lw	a0,12(sp)
80010e48:	3231                	jal	80010754 <can_enable_self_ack>

        /* Set CAN work mode */
        can_set_node_mode(base, config->mode);
80010e4a:	47a2                	lw	a5,8(sp)
80010e4c:	0107c783          	lbu	a5,16(a5)
80010e50:	85be                	mv	a1,a5
80010e52:	4532                	lw	a0,12(sp)
80010e54:	3085                	jal	800106b4 <can_set_node_mode>

        /* Configure TX Buffer priority mode */
        can_select_tx_buffer_priority_mode(base, config->enable_tx_buffer_priority_mode);
80010e56:	47a2                	lw	a5,8(sp)
80010e58:	01e7c783          	lbu	a5,30(a5)
80010e5c:	85be                	mv	a1,a5
80010e5e:	4532                	lw	a0,12(sp)
80010e60:	385d                	jal	80010716 <can_select_tx_buffer_priority_mode>

        /* Configure interrupt */
        can_disable_tx_rx_irq(base, 0xFFU);
80010e62:	0ff00593          	li	a1,255
80010e66:	4532                	lw	a0,12(sp)
80010e68:	248030ef          	jal	800140b0 <can_disable_tx_rx_irq>
        can_disable_error_irq(base, 0xFFU);
80010e6c:	0ff00593          	li	a1,255
80010e70:	4532                	lw	a0,12(sp)
80010e72:	27a030ef          	jal	800140ec <can_disable_error_irq>
        can_enable_tx_rx_irq(base, config->irq_txrx_enable_mask);
80010e76:	47a2                	lw	a5,8(sp)
80010e78:	01c7c783          	lbu	a5,28(a5)
80010e7c:	85be                	mv	a1,a5
80010e7e:	4532                	lw	a0,12(sp)
80010e80:	3a81                	jal	800107d0 <can_enable_tx_rx_irq>
        can_enable_error_irq(base, config->irq_error_enable_mask);
80010e82:	47a2                	lw	a5,8(sp)
80010e84:	01d7c783          	lbu	a5,29(a5)
80010e88:	85be                	mv	a1,a5
80010e8a:	4532                	lw	a0,12(sp)
80010e8c:	32bd                	jal	800107fa <can_enable_error_irq>

        status = status_success;
80010e8e:	de02                	sw	zero,60(sp)

80010e90 <.L164>:
    } while (false);

    return status;
80010e90:	57f2                	lw	a5,60(sp)

80010e92 <.L184>:
}
80010e92:	853e                	mv	a0,a5
80010e94:	40b6                	lw	ra,76(sp)
80010e96:	6161                	add	sp,sp,80
80010e98:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_xtoa:

80010e9a <__SEGGER_RTL_xltoa>:
80010e9a:	882a                	mv	a6,a0
80010e9c:	88ae                	mv	a7,a1
80010e9e:	852e                	mv	a0,a1
80010ea0:	ca89                	beqz	a3,80010eb2 <.L2>
80010ea2:	02d00793          	li	a5,45
80010ea6:	00158893          	add	a7,a1,1
80010eaa:	00f58023          	sb	a5,0(a1)
80010eae:	41000833          	neg	a6,a6

80010eb2 <.L2>:
80010eb2:	8746                	mv	a4,a7
80010eb4:	4325                	li	t1,9

80010eb6 <.L5>:
80010eb6:	02c876b3          	remu	a3,a6,a2
80010eba:	85c2                	mv	a1,a6
80010ebc:	0ff6f793          	zext.b	a5,a3
80010ec0:	02c85833          	divu	a6,a6,a2
80010ec4:	02d37d63          	bgeu	t1,a3,80010efe <.L3>
80010ec8:	05778793          	add	a5,a5,87

80010ecc <.L11>:
80010ecc:	0ff7f793          	zext.b	a5,a5
80010ed0:	00f70023          	sb	a5,0(a4)
80010ed4:	00170693          	add	a3,a4,1
80010ed8:	02c5f163          	bgeu	a1,a2,80010efa <.L8>
80010edc:	000700a3          	sb	zero,1(a4)

80010ee0 <.L6>:
80010ee0:	0008c683          	lbu	a3,0(a7)
80010ee4:	00074783          	lbu	a5,0(a4)
80010ee8:	0885                	add	a7,a7,1
80010eea:	177d                	add	a4,a4,-1
80010eec:	00d700a3          	sb	a3,1(a4)
80010ef0:	fef88fa3          	sb	a5,-1(a7)
80010ef4:	fee8e6e3          	bltu	a7,a4,80010ee0 <.L6>
80010ef8:	8082                	ret

80010efa <.L8>:
80010efa:	8736                	mv	a4,a3
80010efc:	bf6d                	j	80010eb6 <.L5>

80010efe <.L3>:
80010efe:	03078793          	add	a5,a5,48
80010f02:	b7e9                	j	80010ecc <.L11>

Disassembly of section .text.libc.itoa:

80010f04 <itoa>:
80010f04:	46a9                	li	a3,10
80010f06:	87aa                	mv	a5,a0
80010f08:	882e                	mv	a6,a1
80010f0a:	8732                	mv	a4,a2
80010f0c:	00d61563          	bne	a2,a3,80010f16 <.L301>
80010f10:	4685                	li	a3,1
80010f12:	00054663          	bltz	a0,80010f1e <.L302>

80010f16 <.L301>:
80010f16:	4681                	li	a3,0
80010f18:	863a                	mv	a2,a4
80010f1a:	85c2                	mv	a1,a6
80010f1c:	853e                	mv	a0,a5

80010f1e <.L302>:
80010f1e:	bfb5                	j	80010e9a <__SEGGER_RTL_xltoa>

Disassembly of section .text.libc.fwrite:

80010f20 <fwrite>:
80010f20:	1101                	add	sp,sp,-32
80010f22:	c64e                	sw	s3,12(sp)
80010f24:	89aa                	mv	s3,a0
80010f26:	8536                	mv	a0,a3
80010f28:	cc22                	sw	s0,24(sp)
80010f2a:	ca26                	sw	s1,20(sp)
80010f2c:	c84a                	sw	s2,16(sp)
80010f2e:	ce06                	sw	ra,28(sp)
80010f30:	84ae                	mv	s1,a1
80010f32:	8432                	mv	s0,a2
80010f34:	8936                	mv	s2,a3
80010f36:	045030ef          	jal	8001477a <__SEGGER_RTL_X_file_stat>
80010f3a:	02054463          	bltz	a0,80010f62 <.L43>
80010f3e:	02848633          	mul	a2,s1,s0
80010f42:	4501                	li	a0,0
80010f44:	00966863          	bltu	a2,s1,80010f54 <.L41>
80010f48:	85ce                	mv	a1,s3
80010f4a:	854a                	mv	a0,s2
80010f4c:	7ba030ef          	jal	80014706 <__SEGGER_RTL_X_file_write>
80010f50:	02955533          	divu	a0,a0,s1

80010f54 <.L41>:
80010f54:	40f2                	lw	ra,28(sp)
80010f56:	4462                	lw	s0,24(sp)
80010f58:	44d2                	lw	s1,20(sp)
80010f5a:	4942                	lw	s2,16(sp)
80010f5c:	49b2                	lw	s3,12(sp)
80010f5e:	6105                	add	sp,sp,32
80010f60:	8082                	ret

80010f62 <.L43>:
80010f62:	4501                	li	a0,0
80010f64:	bfc5                	j	80010f54 <.L41>

Disassembly of section .text.libc.__subsf3:

80010f66 <__subsf3>:
80010f66:	80000637          	lui	a2,0x80000
80010f6a:	8db1                	xor	a1,a1,a2
80010f6c:	a009                	j	80010f6e <__addsf3>

Disassembly of section .text.libc.__addsf3:

80010f6e <__addsf3>:
80010f6e:	80000637          	lui	a2,0x80000
80010f72:	00b546b3          	xor	a3,a0,a1
80010f76:	0806ca63          	bltz	a3,8001100a <.L__addsf3_subtract>
80010f7a:	00b57563          	bgeu	a0,a1,80010f84 <.L__addsf3_add_already_ordered>
80010f7e:	86aa                	mv	a3,a0
80010f80:	852e                	mv	a0,a1
80010f82:	85b6                	mv	a1,a3

80010f84 <.L__addsf3_add_already_ordered>:
80010f84:	00151713          	sll	a4,a0,0x1
80010f88:	8361                	srl	a4,a4,0x18
80010f8a:	00159693          	sll	a3,a1,0x1
80010f8e:	82e1                	srl	a3,a3,0x18
80010f90:	0ff00293          	li	t0,255
80010f94:	06570563          	beq	a4,t0,80010ffe <.L__addsf3_add_inf_or_nan>
80010f98:	c325                	beqz	a4,80010ff8 <.L__addsf3_zero>
80010f9a:	ceb1                	beqz	a3,80010ff6 <.L__addsf3_add_done>
80010f9c:	40d706b3          	sub	a3,a4,a3
80010fa0:	42e1                	li	t0,24
80010fa2:	04d2ca63          	blt	t0,a3,80010ff6 <.L__addsf3_add_done>
80010fa6:	05a2                	sll	a1,a1,0x8
80010fa8:	8dd1                	or	a1,a1,a2
80010faa:	01755713          	srl	a4,a0,0x17
80010fae:	0522                	sll	a0,a0,0x8
80010fb0:	8d51                	or	a0,a0,a2
80010fb2:	47e5                	li	a5,25
80010fb4:	8f95                	sub	a5,a5,a3
80010fb6:	00f59633          	sll	a2,a1,a5
80010fba:	821d                	srl	a2,a2,0x7
80010fbc:	00d5d5b3          	srl	a1,a1,a3
80010fc0:	00b507b3          	add	a5,a0,a1
80010fc4:	00a7f463          	bgeu	a5,a0,80010fcc <.L__addsf3_add_no_normalization>
80010fc8:	8385                	srl	a5,a5,0x1
80010fca:	0709                	add	a4,a4,2

80010fcc <.L__addsf3_add_no_normalization>:
80010fcc:	177d                	add	a4,a4,-1
80010fce:	0ff77593          	zext.b	a1,a4
80010fd2:	f0158593          	add	a1,a1,-255
80010fd6:	cd91                	beqz	a1,80010ff2 <.L__addsf3_inf>
80010fd8:	075e                	sll	a4,a4,0x17
80010fda:	0087d513          	srl	a0,a5,0x8
80010fde:	07e2                	sll	a5,a5,0x18
80010fe0:	8fd1                	or	a5,a5,a2
80010fe2:	0007d663          	bgez	a5,80010fee <.L__addsf3_no_tie>
80010fe6:	0786                	sll	a5,a5,0x1
80010fe8:	0505                	add	a0,a0,1 # f4100001 <__APB_SRAM_segment_end__+0xe001>
80010fea:	e391                	bnez	a5,80010fee <.L__addsf3_no_tie>
80010fec:	9979                	and	a0,a0,-2

80010fee <.L__addsf3_no_tie>:
80010fee:	953a                	add	a0,a0,a4
80010ff0:	8082                	ret

80010ff2 <.L__addsf3_inf>:
80010ff2:	01771513          	sll	a0,a4,0x17

80010ff6 <.L__addsf3_add_done>:
80010ff6:	8082                	ret

80010ff8 <.L__addsf3_zero>:
80010ff8:	817d                	srl	a0,a0,0x1f
80010ffa:	057e                	sll	a0,a0,0x1f
80010ffc:	8082                	ret

80010ffe <.L__addsf3_add_inf_or_nan>:
80010ffe:	00951613          	sll	a2,a0,0x9
80011002:	da75                	beqz	a2,80010ff6 <.L__addsf3_add_done>

80011004 <.L__addsf3_return_nan>:
80011004:	7fc00537          	lui	a0,0x7fc00
80011008:	8082                	ret

8001100a <.L__addsf3_subtract>:
8001100a:	8db1                	xor	a1,a1,a2
8001100c:	40b506b3          	sub	a3,a0,a1
80011010:	00b57563          	bgeu	a0,a1,8001101a <.L__addsf3_sub_already_ordered>
80011014:	8eb1                	xor	a3,a3,a2
80011016:	8d15                	sub	a0,a0,a3
80011018:	95b6                	add	a1,a1,a3

8001101a <.L__addsf3_sub_already_ordered>:
8001101a:	00159693          	sll	a3,a1,0x1
8001101e:	82e1                	srl	a3,a3,0x18
80011020:	00151713          	sll	a4,a0,0x1
80011024:	8361                	srl	a4,a4,0x18
80011026:	05a2                	sll	a1,a1,0x8
80011028:	8dd1                	or	a1,a1,a2
8001102a:	0ff00293          	li	t0,255
8001102e:	0c570c63          	beq	a4,t0,80011106 <.L__addsf3_sub_inf_or_nan>
80011032:	c2f5                	beqz	a3,80011116 <.L__addsf3_sub_zero>
80011034:	40d706b3          	sub	a3,a4,a3
80011038:	c695                	beqz	a3,80011064 <.L__addsf3_exponents_equal>
8001103a:	4285                	li	t0,1
8001103c:	08569063          	bne	a3,t0,800110bc <.L__addsf3_exponents_differ_by_more_than_1>
80011040:	01755693          	srl	a3,a0,0x17
80011044:	0526                	sll	a0,a0,0x9
80011046:	00b532b3          	sltu	t0,a0,a1
8001104a:	8d0d                	sub	a0,a0,a1
8001104c:	02029263          	bnez	t0,80011070 <.L__addsf3_normalization_steps>
80011050:	06de                	sll	a3,a3,0x17
80011052:	01751593          	sll	a1,a0,0x17
80011056:	8125                	srl	a0,a0,0x9
80011058:	0005d463          	bgez	a1,80011060 <.L__addsf3_sub_no_tie_single>
8001105c:	0505                	add	a0,a0,1 # 7fc00001 <__NONCACHEABLE_RAM_segment_end__+0x3ec00001>
8001105e:	9979                	and	a0,a0,-2

80011060 <.L__addsf3_sub_no_tie_single>:
80011060:	9536                	add	a0,a0,a3

80011062 <.L__addsf3_sub_done>:
80011062:	8082                	ret

80011064 <.L__addsf3_exponents_equal>:
80011064:	01755693          	srl	a3,a0,0x17
80011068:	0526                	sll	a0,a0,0x9
8001106a:	0586                	sll	a1,a1,0x1
8001106c:	8d0d                	sub	a0,a0,a1
8001106e:	d975                	beqz	a0,80011062 <.L__addsf3_sub_done>

80011070 <.L__addsf3_normalization_steps>:
80011070:	4581                	li	a1,0
80011072:	01055793          	srl	a5,a0,0x10
80011076:	e399                	bnez	a5,8001107c <.L1^B1>
80011078:	0542                	sll	a0,a0,0x10
8001107a:	05c1                	add	a1,a1,16

8001107c <.L1^B1>:
8001107c:	01855793          	srl	a5,a0,0x18
80011080:	e399                	bnez	a5,80011086 <.L2^B1>
80011082:	0522                	sll	a0,a0,0x8
80011084:	05a1                	add	a1,a1,8

80011086 <.L2^B1>:
80011086:	01c55793          	srl	a5,a0,0x1c
8001108a:	e399                	bnez	a5,80011090 <.L3^B1>
8001108c:	0512                	sll	a0,a0,0x4
8001108e:	0591                	add	a1,a1,4

80011090 <.L3^B1>:
80011090:	01e55793          	srl	a5,a0,0x1e
80011094:	e399                	bnez	a5,8001109a <.L4^B1>
80011096:	050a                	sll	a0,a0,0x2
80011098:	0589                	add	a1,a1,2

8001109a <.L4^B1>:
8001109a:	00054463          	bltz	a0,800110a2 <.L5^B1>
8001109e:	0506                	sll	a0,a0,0x1
800110a0:	0585                	add	a1,a1,1

800110a2 <.L5^B1>:
800110a2:	0585                	add	a1,a1,1
800110a4:	0506                	sll	a0,a0,0x1
800110a6:	00e5f763          	bgeu	a1,a4,800110b4 <.L__addsf3_underflow>
800110aa:	8e8d                	sub	a3,a3,a1
800110ac:	06de                	sll	a3,a3,0x17
800110ae:	8125                	srl	a0,a0,0x9
800110b0:	9536                	add	a0,a0,a3
800110b2:	8082                	ret

800110b4 <.L__addsf3_underflow>:
800110b4:	0086d513          	srl	a0,a3,0x8
800110b8:	057e                	sll	a0,a0,0x1f
800110ba:	8082                	ret

800110bc <.L__addsf3_exponents_differ_by_more_than_1>:
800110bc:	42e5                	li	t0,25
800110be:	fad2e2e3          	bltu	t0,a3,80011062 <.L__addsf3_sub_done>
800110c2:	0685                	add	a3,a3,1 # 3001 <__SHARE_RAM_segment_used_size__+0xa1>
800110c4:	40d00733          	neg	a4,a3
800110c8:	00e59733          	sll	a4,a1,a4
800110cc:	00d5d5b3          	srl	a1,a1,a3
800110d0:	00e03733          	snez	a4,a4
800110d4:	95ae                	add	a1,a1,a1
800110d6:	95ba                	add	a1,a1,a4
800110d8:	01755693          	srl	a3,a0,0x17
800110dc:	0522                	sll	a0,a0,0x8
800110de:	8d51                	or	a0,a0,a2
800110e0:	40b50733          	sub	a4,a0,a1
800110e4:	00074463          	bltz	a4,800110ec <.L__addsf3_sub_already_normalized>
800110e8:	070a                	sll	a4,a4,0x2
800110ea:	8305                	srl	a4,a4,0x1

800110ec <.L__addsf3_sub_already_normalized>:
800110ec:	16fd                	add	a3,a3,-1
800110ee:	06de                	sll	a3,a3,0x17
800110f0:	00875513          	srl	a0,a4,0x8
800110f4:	0762                	sll	a4,a4,0x18
800110f6:	00075663          	bgez	a4,80011102 <.L__addsf3_sub_no_tie>
800110fa:	0706                	sll	a4,a4,0x1
800110fc:	0505                	add	a0,a0,1
800110fe:	e311                	bnez	a4,80011102 <.L__addsf3_sub_no_tie>
80011100:	9979                	and	a0,a0,-2

80011102 <.L__addsf3_sub_no_tie>:
80011102:	9536                	add	a0,a0,a3
80011104:	8082                	ret

80011106 <.L__addsf3_sub_inf_or_nan>:
80011106:	0ff00293          	li	t0,255
8001110a:	ee568de3          	beq	a3,t0,80011004 <.L__addsf3_return_nan>
8001110e:	00951593          	sll	a1,a0,0x9
80011112:	d9a1                	beqz	a1,80011062 <.L__addsf3_sub_done>
80011114:	bdc5                	j	80011004 <.L__addsf3_return_nan>

80011116 <.L__addsf3_sub_zero>:
80011116:	f731                	bnez	a4,80011062 <.L__addsf3_sub_done>
80011118:	4501                	li	a0,0
8001111a:	8082                	ret

Disassembly of section .text.libc.__ltsf2:

8001111c <__ltsf2>:
8001111c:	ff000637          	lui	a2,0xff000
80011120:	00151693          	sll	a3,a0,0x1
80011124:	02d66763          	bltu	a2,a3,80011152 <.L__ltsf2_zero>
80011128:	00159693          	sll	a3,a1,0x1
8001112c:	02d66363          	bltu	a2,a3,80011152 <.L__ltsf2_zero>
80011130:	00b56633          	or	a2,a0,a1
80011134:	00161693          	sll	a3,a2,0x1
80011138:	ce89                	beqz	a3,80011152 <.L__ltsf2_zero>
8001113a:	00064763          	bltz	a2,80011148 <.L__ltsf2_negative>
8001113e:	00b53533          	sltu	a0,a0,a1
80011142:	40a00533          	neg	a0,a0
80011146:	8082                	ret

80011148 <.L__ltsf2_negative>:
80011148:	00a5b533          	sltu	a0,a1,a0
8001114c:	40a00533          	neg	a0,a0
80011150:	8082                	ret

80011152 <.L__ltsf2_zero>:
80011152:	4501                	li	a0,0
80011154:	8082                	ret

Disassembly of section .text.libc.__lesf2:

80011156 <__lesf2>:
80011156:	ff000637          	lui	a2,0xff000
8001115a:	00151693          	sll	a3,a0,0x1
8001115e:	02d66363          	bltu	a2,a3,80011184 <.L__lesf2_nan>
80011162:	00159693          	sll	a3,a1,0x1
80011166:	00d66f63          	bltu	a2,a3,80011184 <.L__lesf2_nan>
8001116a:	00b56633          	or	a2,a0,a1
8001116e:	00161693          	sll	a3,a2,0x1
80011172:	ca99                	beqz	a3,80011188 <.L__lesf2_zero>
80011174:	00064563          	bltz	a2,8001117e <.L__lesf2_negative>
80011178:	00a5b533          	sltu	a0,a1,a0
8001117c:	8082                	ret

8001117e <.L__lesf2_negative>:
8001117e:	00b53533          	sltu	a0,a0,a1
80011182:	8082                	ret

80011184 <.L__lesf2_nan>:
80011184:	4505                	li	a0,1
80011186:	8082                	ret

80011188 <.L__lesf2_zero>:
80011188:	4501                	li	a0,0
8001118a:	8082                	ret

Disassembly of section .text.libc.__gtsf2:

8001118c <__gtsf2>:
8001118c:	ff000637          	lui	a2,0xff000
80011190:	00151693          	sll	a3,a0,0x1
80011194:	02d66363          	bltu	a2,a3,800111ba <.L__gtsf2_zero>
80011198:	00159693          	sll	a3,a1,0x1
8001119c:	00d66f63          	bltu	a2,a3,800111ba <.L__gtsf2_zero>
800111a0:	00b56633          	or	a2,a0,a1
800111a4:	00161693          	sll	a3,a2,0x1
800111a8:	ca89                	beqz	a3,800111ba <.L__gtsf2_zero>
800111aa:	00064563          	bltz	a2,800111b4 <.L__gtsf2_negative>
800111ae:	00a5b533          	sltu	a0,a1,a0
800111b2:	8082                	ret

800111b4 <.L__gtsf2_negative>:
800111b4:	00b53533          	sltu	a0,a0,a1
800111b8:	8082                	ret

800111ba <.L__gtsf2_zero>:
800111ba:	4501                	li	a0,0
800111bc:	8082                	ret

Disassembly of section .text.libc.__gesf2:

800111be <__gesf2>:
800111be:	ff000637          	lui	a2,0xff000
800111c2:	00151693          	sll	a3,a0,0x1
800111c6:	02d66763          	bltu	a2,a3,800111f4 <.L__gesf2_nan>
800111ca:	00159693          	sll	a3,a1,0x1
800111ce:	02d66363          	bltu	a2,a3,800111f4 <.L__gesf2_nan>
800111d2:	00b56633          	or	a2,a0,a1
800111d6:	00161693          	sll	a3,a2,0x1
800111da:	ce99                	beqz	a3,800111f8 <.L__gesf2_zero>
800111dc:	00064763          	bltz	a2,800111ea <.L__gesf2_negative>
800111e0:	00b53533          	sltu	a0,a0,a1
800111e4:	40a00533          	neg	a0,a0
800111e8:	8082                	ret

800111ea <.L__gesf2_negative>:
800111ea:	00a5b533          	sltu	a0,a1,a0
800111ee:	40a00533          	neg	a0,a0
800111f2:	8082                	ret

800111f4 <.L__gesf2_nan>:
800111f4:	557d                	li	a0,-1
800111f6:	8082                	ret

800111f8 <.L__gesf2_zero>:
800111f8:	4501                	li	a0,0
800111fa:	8082                	ret

Disassembly of section .text.libc.__fixunsdfsi:

800111fc <__fixunsdfsi>:
800111fc:	0205c563          	bltz	a1,80011226 <.L__fixunsdfsi_zero_result>
80011200:	0145d613          	srl	a2,a1,0x14
80011204:	c0160613          	add	a2,a2,-1023 # fefffc01 <__APB_SRAM_segment_end__+0xaf0dc01>
80011208:	00064f63          	bltz	a2,80011226 <.L__fixunsdfsi_zero_result>
8001120c:	477d                	li	a4,31
8001120e:	8f11                	sub	a4,a4,a2
80011210:	00074d63          	bltz	a4,8001122a <.L__fixunsdfsi_overflow_result>
80011214:	8155                	srl	a0,a0,0x15
80011216:	05ae                	sll	a1,a1,0xb
80011218:	8d4d                	or	a0,a0,a1
8001121a:	800006b7          	lui	a3,0x80000
8001121e:	8d55                	or	a0,a0,a3
80011220:	00e55533          	srl	a0,a0,a4
80011224:	8082                	ret

80011226 <.L__fixunsdfsi_zero_result>:
80011226:	4501                	li	a0,0
80011228:	8082                	ret

8001122a <.L__fixunsdfsi_overflow_result>:
8001122a:	557d                	li	a0,-1
8001122c:	8082                	ret

Disassembly of section .text.libc.__floatundisf:

8001122e <__floatundisf>:
8001122e:	c5bd                	beqz	a1,8001129c <.L__floatundisf_high_word_zero>
80011230:	4701                	li	a4,0
80011232:	0105d693          	srl	a3,a1,0x10
80011236:	e299                	bnez	a3,8001123c <.L8^B3>
80011238:	0741                	add	a4,a4,16
8001123a:	05c2                	sll	a1,a1,0x10

8001123c <.L8^B3>:
8001123c:	0185d693          	srl	a3,a1,0x18
80011240:	e299                	bnez	a3,80011246 <.L4^B10>
80011242:	0721                	add	a4,a4,8
80011244:	05a2                	sll	a1,a1,0x8

80011246 <.L4^B10>:
80011246:	01c5d693          	srl	a3,a1,0x1c
8001124a:	e299                	bnez	a3,80011250 <.L2^B10>
8001124c:	0711                	add	a4,a4,4
8001124e:	0592                	sll	a1,a1,0x4

80011250 <.L2^B10>:
80011250:	01e5d693          	srl	a3,a1,0x1e
80011254:	e299                	bnez	a3,8001125a <.L1^B10>
80011256:	0709                	add	a4,a4,2
80011258:	058a                	sll	a1,a1,0x2

8001125a <.L1^B10>:
8001125a:	0005c463          	bltz	a1,80011262 <.L0^B3>
8001125e:	0705                	add	a4,a4,1
80011260:	0586                	sll	a1,a1,0x1

80011262 <.L0^B3>:
80011262:	fff74613          	not	a2,a4
80011266:	00c556b3          	srl	a3,a0,a2
8001126a:	8285                	srl	a3,a3,0x1
8001126c:	8dd5                	or	a1,a1,a3
8001126e:	00e51533          	sll	a0,a0,a4
80011272:	0be60613          	add	a2,a2,190
80011276:	00a03533          	snez	a0,a0
8001127a:	8dc9                	or	a1,a1,a0

8001127c <.L__floatundisf_round_and_pack>:
8001127c:	065e                	sll	a2,a2,0x17
8001127e:	0085d513          	srl	a0,a1,0x8
80011282:	05de                	sll	a1,a1,0x17
80011284:	0005a333          	sltz	t1,a1
80011288:	95ae                	add	a1,a1,a1
8001128a:	959a                	add	a1,a1,t1
8001128c:	0005d663          	bgez	a1,80011298 <.L__floatundisf_round_down>
80011290:	95ae                	add	a1,a1,a1
80011292:	00b035b3          	snez	a1,a1
80011296:	952e                	add	a0,a0,a1

80011298 <.L__floatundisf_round_down>:
80011298:	9532                	add	a0,a0,a2

8001129a <.L__floatundisf_done>:
8001129a:	8082                	ret

8001129c <.L__floatundisf_high_word_zero>:
8001129c:	dd7d                	beqz	a0,8001129a <.L__floatundisf_done>
8001129e:	09d00613          	li	a2,157
800112a2:	01055693          	srl	a3,a0,0x10
800112a6:	e299                	bnez	a3,800112ac <.L1^B11>
800112a8:	0542                	sll	a0,a0,0x10
800112aa:	1641                	add	a2,a2,-16

800112ac <.L1^B11>:
800112ac:	01855693          	srl	a3,a0,0x18
800112b0:	e299                	bnez	a3,800112b6 <.L2^B11>
800112b2:	0522                	sll	a0,a0,0x8
800112b4:	1661                	add	a2,a2,-8

800112b6 <.L2^B11>:
800112b6:	01c55693          	srl	a3,a0,0x1c
800112ba:	e299                	bnez	a3,800112c0 <.L3^B8>
800112bc:	0512                	sll	a0,a0,0x4
800112be:	1671                	add	a2,a2,-4

800112c0 <.L3^B8>:
800112c0:	01e55693          	srl	a3,a0,0x1e
800112c4:	e299                	bnez	a3,800112ca <.L4^B11>
800112c6:	050a                	sll	a0,a0,0x2
800112c8:	1679                	add	a2,a2,-2

800112ca <.L4^B11>:
800112ca:	00054463          	bltz	a0,800112d2 <.L5^B8>
800112ce:	0506                	sll	a0,a0,0x1
800112d0:	167d                	add	a2,a2,-1

800112d2 <.L5^B8>:
800112d2:	85aa                	mv	a1,a0
800112d4:	4501                	li	a0,0
800112d6:	b75d                	j	8001127c <.L__floatundisf_round_and_pack>

Disassembly of section .text.libc.__truncdfsf2:

800112d8 <__truncdfsf2>:
800112d8:	00159693          	sll	a3,a1,0x1
800112dc:	82d5                	srl	a3,a3,0x15
800112de:	7ff00613          	li	a2,2047
800112e2:	04c68663          	beq	a3,a2,8001132e <.L__truncdfsf2_inf_nan>
800112e6:	c8068693          	add	a3,a3,-896 # 7ffffc80 <__NONCACHEABLE_RAM_segment_end__+0x3efffc80>
800112ea:	02d05e63          	blez	a3,80011326 <.L__truncdfsf2_underflow>
800112ee:	0ff00613          	li	a2,255
800112f2:	04c6f263          	bgeu	a3,a2,80011336 <.L__truncdfsf2_inf>
800112f6:	06de                	sll	a3,a3,0x17
800112f8:	01f5d613          	srl	a2,a1,0x1f
800112fc:	067e                	sll	a2,a2,0x1f
800112fe:	8ed1                	or	a3,a3,a2
80011300:	05b2                	sll	a1,a1,0xc
80011302:	01455613          	srl	a2,a0,0x14
80011306:	8dd1                	or	a1,a1,a2
80011308:	81a5                	srl	a1,a1,0x9
8001130a:	00251613          	sll	a2,a0,0x2
8001130e:	00062733          	sltz	a4,a2
80011312:	9632                	add	a2,a2,a2
80011314:	000627b3          	sltz	a5,a2
80011318:	9632                	add	a2,a2,a2
8001131a:	963a                	add	a2,a2,a4
8001131c:	c211                	beqz	a2,80011320 <.L__truncdfsf2_no_round_tie>
8001131e:	95be                	add	a1,a1,a5

80011320 <.L__truncdfsf2_no_round_tie>:
80011320:	00d58533          	add	a0,a1,a3
80011324:	8082                	ret

80011326 <.L__truncdfsf2_underflow>:
80011326:	01f5d513          	srl	a0,a1,0x1f
8001132a:	057e                	sll	a0,a0,0x1f
8001132c:	8082                	ret

8001132e <.L__truncdfsf2_inf_nan>:
8001132e:	00c59693          	sll	a3,a1,0xc
80011332:	8ec9                	or	a3,a3,a0
80011334:	ea81                	bnez	a3,80011344 <.L__truncdfsf2_nan>

80011336 <.L__truncdfsf2_inf>:
80011336:	81fd                	srl	a1,a1,0x1f
80011338:	05fe                	sll	a1,a1,0x1f
8001133a:	7f800537          	lui	a0,0x7f800
8001133e:	8d4d                	or	a0,a0,a1
80011340:	4581                	li	a1,0
80011342:	8082                	ret

80011344 <.L__truncdfsf2_nan>:
80011344:	800006b7          	lui	a3,0x80000
80011348:	00d5f633          	and	a2,a1,a3
8001134c:	058e                	sll	a1,a1,0x3
8001134e:	8175                	srl	a0,a0,0x1d
80011350:	8d4d                	or	a0,a0,a1
80011352:	0506                	sll	a0,a0,0x1
80011354:	8105                	srl	a0,a0,0x1
80011356:	8d51                	or	a0,a0,a2
80011358:	82a5                	srl	a3,a3,0x9
8001135a:	8d55                	or	a0,a0,a3
8001135c:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ldouble_to_double:

8001135e <__SEGGER_RTL_ldouble_to_double>:
8001135e:	4158                	lw	a4,4(a0)
80011360:	451c                	lw	a5,8(a0)
80011362:	4554                	lw	a3,12(a0)
80011364:	1141                	add	sp,sp,-16
80011366:	c23a                	sw	a4,4(sp)
80011368:	c43e                	sw	a5,8(sp)
8001136a:	7771                	lui	a4,0xffffc
8001136c:	00169793          	sll	a5,a3,0x1
80011370:	83c5                	srl	a5,a5,0x11
80011372:	40070713          	add	a4,a4,1024 # ffffc400 <__APB_SRAM_segment_end__+0xbf0a400>
80011376:	c636                	sw	a3,12(sp)
80011378:	97ba                	add	a5,a5,a4
8001137a:	00f04a63          	bgtz	a5,8001138e <.L27>
8001137e:	800007b7          	lui	a5,0x80000
80011382:	4701                	li	a4,0
80011384:	8ff5                	and	a5,a5,a3

80011386 <.L28>:
80011386:	853a                	mv	a0,a4
80011388:	85be                	mv	a1,a5
8001138a:	0141                	add	sp,sp,16
8001138c:	8082                	ret

8001138e <.L27>:
8001138e:	6711                	lui	a4,0x4
80011390:	3ff70713          	add	a4,a4,1023 # 43ff <__DLM_segment_used_size__+0x3ff>
80011394:	00e78c63          	beq	a5,a4,800113ac <.L29>
80011398:	7ff00713          	li	a4,2047
8001139c:	00f75a63          	bge	a4,a5,800113b0 <.L30>
800113a0:	4781                	li	a5,0
800113a2:	4801                	li	a6,0
800113a4:	c43e                	sw	a5,8(sp)
800113a6:	c642                	sw	a6,12(sp)
800113a8:	c03e                	sw	a5,0(sp)
800113aa:	c242                	sw	a6,4(sp)

800113ac <.L29>:
800113ac:	7ff00793          	li	a5,2047

800113b0 <.L30>:
800113b0:	45a2                	lw	a1,8(sp)
800113b2:	4732                	lw	a4,12(sp)
800113b4:	80000637          	lui	a2,0x80000
800113b8:	01c5d513          	srl	a0,a1,0x1c
800113bc:	8e79                	and	a2,a2,a4
800113be:	0712                	sll	a4,a4,0x4
800113c0:	4692                	lw	a3,4(sp)
800113c2:	8f49                	or	a4,a4,a0
800113c4:	0732                	sll	a4,a4,0xc
800113c6:	8331                	srl	a4,a4,0xc
800113c8:	8e59                	or	a2,a2,a4
800113ca:	82f1                	srl	a3,a3,0x1c
800113cc:	0592                	sll	a1,a1,0x4
800113ce:	07d2                	sll	a5,a5,0x14
800113d0:	00b6e733          	or	a4,a3,a1
800113d4:	8fd1                	or	a5,a5,a2
800113d6:	bf45                	j	80011386 <.L28>

Disassembly of section .text.libc.__SEGGER_RTL_float32_isnan:

800113d8 <__SEGGER_RTL_float32_isnan>:
800113d8:	ff0007b7          	lui	a5,0xff000
800113dc:	0785                	add	a5,a5,1 # ff000001 <__APB_SRAM_segment_end__+0xaf0e001>
800113de:	0506                	sll	a0,a0,0x1
800113e0:	00f53533          	sltu	a0,a0,a5
800113e4:	00154513          	xor	a0,a0,1
800113e8:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_float32_isinf:

800113ea <__SEGGER_RTL_float32_isinf>:
800113ea:	010007b7          	lui	a5,0x1000
800113ee:	0506                	sll	a0,a0,0x1
800113f0:	953e                	add	a0,a0,a5
800113f2:	00153513          	seqz	a0,a0
800113f6:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_float32_isnormal:

800113f8 <__SEGGER_RTL_float32_isnormal>:
800113f8:	ff0007b7          	lui	a5,0xff000
800113fc:	0506                	sll	a0,a0,0x1
800113fe:	953e                	add	a0,a0,a5
80011400:	fe0007b7          	lui	a5,0xfe000
80011404:	00f53533          	sltu	a0,a0,a5
80011408:	8082                	ret

Disassembly of section .text.libc.floorf:

8001140a <floorf>:
8001140a:	00151693          	sll	a3,a0,0x1
8001140e:	82e1                	srl	a3,a3,0x18
80011410:	01755793          	srl	a5,a0,0x17
80011414:	16fd                	add	a3,a3,-1 # 7fffffff <__NONCACHEABLE_RAM_segment_end__+0x3effffff>
80011416:	0fd00613          	li	a2,253
8001141a:	872a                	mv	a4,a0
8001141c:	0ff7f793          	zext.b	a5,a5
80011420:	00d67963          	bgeu	a2,a3,80011432 <.L1240>
80011424:	e789                	bnez	a5,8001142e <.L1241>
80011426:	800007b7          	lui	a5,0x80000
8001142a:	00f57733          	and	a4,a0,a5

8001142e <.L1241>:
8001142e:	853a                	mv	a0,a4
80011430:	8082                	ret

80011432 <.L1240>:
80011432:	f8178793          	add	a5,a5,-127 # 7fffff81 <__NONCACHEABLE_RAM_segment_end__+0x3effff81>
80011436:	0007d963          	bgez	a5,80011448 <.L1243>
8001143a:	00000513          	li	a0,0
8001143e:	02075863          	bgez	a4,8001146e <.L1242>
80011442:	1281a503          	lw	a0,296(gp) # 8000dfa8 <.Lmerged_single+0x18>
80011446:	8082                	ret

80011448 <.L1243>:
80011448:	46d9                	li	a3,22
8001144a:	02f6c263          	blt	a3,a5,8001146e <.L1242>
8001144e:	008006b7          	lui	a3,0x800
80011452:	fff68613          	add	a2,a3,-1 # 7fffff <__FLASH_segment_size__+0x2fff>
80011456:	00f65633          	srl	a2,a2,a5
8001145a:	fff64513          	not	a0,a2
8001145e:	8d79                	and	a0,a0,a4
80011460:	8f71                	and	a4,a4,a2
80011462:	c711                	beqz	a4,8001146e <.L1242>
80011464:	00055563          	bgez	a0,8001146e <.L1242>
80011468:	00f6d6b3          	srl	a3,a3,a5
8001146c:	9536                	add	a0,a0,a3

8001146e <.L1242>:
8001146e:	8082                	ret

Disassembly of section .text.libc.__ashldi3:

80011470 <__ashldi3>:
80011470:	02067793          	and	a5,a2,32
80011474:	ef89                	bnez	a5,8001148e <.L__ashldi3LongShift>
80011476:	00155793          	srl	a5,a0,0x1
8001147a:	fff64713          	not	a4,a2
8001147e:	00e7d7b3          	srl	a5,a5,a4
80011482:	00c595b3          	sll	a1,a1,a2
80011486:	8ddd                	or	a1,a1,a5
80011488:	00c51533          	sll	a0,a0,a2
8001148c:	8082                	ret

8001148e <.L__ashldi3LongShift>:
8001148e:	00c515b3          	sll	a1,a0,a2
80011492:	4501                	li	a0,0
80011494:	8082                	ret

Disassembly of section .text.libc.__udivdi3:

80011496 <__udivdi3>:
80011496:	1101                	add	sp,sp,-32
80011498:	cc22                	sw	s0,24(sp)
8001149a:	ca26                	sw	s1,20(sp)
8001149c:	c84a                	sw	s2,16(sp)
8001149e:	c64e                	sw	s3,12(sp)
800114a0:	ce06                	sw	ra,28(sp)
800114a2:	c452                	sw	s4,8(sp)
800114a4:	c256                	sw	s5,4(sp)
800114a6:	c05a                	sw	s6,0(sp)
800114a8:	842a                	mv	s0,a0
800114aa:	892e                	mv	s2,a1
800114ac:	89b2                	mv	s3,a2
800114ae:	84b6                	mv	s1,a3
800114b0:	2e069063          	bnez	a3,80011790 <.L47>
800114b4:	ed99                	bnez	a1,800114d2 <.L48>
800114b6:	02c55433          	divu	s0,a0,a2

800114ba <.L49>:
800114ba:	40f2                	lw	ra,28(sp)
800114bc:	8522                	mv	a0,s0
800114be:	4462                	lw	s0,24(sp)
800114c0:	44d2                	lw	s1,20(sp)
800114c2:	49b2                	lw	s3,12(sp)
800114c4:	4a22                	lw	s4,8(sp)
800114c6:	4a92                	lw	s5,4(sp)
800114c8:	4b02                	lw	s6,0(sp)
800114ca:	85ca                	mv	a1,s2
800114cc:	4942                	lw	s2,16(sp)
800114ce:	6105                	add	sp,sp,32
800114d0:	8082                	ret

800114d2 <.L48>:
800114d2:	010007b7          	lui	a5,0x1000
800114d6:	12f67863          	bgeu	a2,a5,80011606 <.L50>
800114da:	4791                	li	a5,4
800114dc:	08c7e763          	bltu	a5,a2,8001156a <.L52>
800114e0:	470d                	li	a4,3
800114e2:	02e60263          	beq	a2,a4,80011506 <.L54>
800114e6:	06f60a63          	beq	a2,a5,8001155a <.L55>
800114ea:	4785                	li	a5,1
800114ec:	fcf607e3          	beq	a2,a5,800114ba <.L49>
800114f0:	4789                	li	a5,2
800114f2:	3af61c63          	bne	a2,a5,800118aa <.L88>
800114f6:	01f59793          	sll	a5,a1,0x1f
800114fa:	00155413          	srl	s0,a0,0x1
800114fe:	8c5d                	or	s0,s0,a5
80011500:	0015d913          	srl	s2,a1,0x1
80011504:	bf5d                	j	800114ba <.L49>

80011506 <.L54>:
80011506:	555557b7          	lui	a5,0x55555
8001150a:	55578793          	add	a5,a5,1365 # 55555555 <__NONCACHEABLE_RAM_segment_end__+0x14555555>
8001150e:	02b7b6b3          	mulhu	a3,a5,a1
80011512:	02a7b633          	mulhu	a2,a5,a0
80011516:	02a78733          	mul	a4,a5,a0
8001151a:	02b787b3          	mul	a5,a5,a1
8001151e:	97b2                	add	a5,a5,a2
80011520:	00c7b633          	sltu	a2,a5,a2
80011524:	9636                	add	a2,a2,a3
80011526:	00f706b3          	add	a3,a4,a5
8001152a:	00e6b733          	sltu	a4,a3,a4
8001152e:	9732                	add	a4,a4,a2
80011530:	97ba                	add	a5,a5,a4
80011532:	00e7b5b3          	sltu	a1,a5,a4
80011536:	9736                	add	a4,a4,a3
80011538:	00d736b3          	sltu	a3,a4,a3
8001153c:	0705                	add	a4,a4,1
8001153e:	97b6                	add	a5,a5,a3
80011540:	00173713          	seqz	a4,a4
80011544:	00d7b6b3          	sltu	a3,a5,a3
80011548:	962e                	add	a2,a2,a1
8001154a:	97ba                	add	a5,a5,a4
8001154c:	00c68933          	add	s2,a3,a2
80011550:	00e7b733          	sltu	a4,a5,a4
80011554:	843e                	mv	s0,a5
80011556:	993a                	add	s2,s2,a4
80011558:	b78d                	j	800114ba <.L49>

8001155a <.L55>:
8001155a:	01e59793          	sll	a5,a1,0x1e
8001155e:	00255413          	srl	s0,a0,0x2
80011562:	8c5d                	or	s0,s0,a5
80011564:	0025d913          	srl	s2,a1,0x2
80011568:	bf89                	j	800114ba <.L49>

8001156a <.L52>:
8001156a:	67c1                	lui	a5,0x10
8001156c:	02c5d6b3          	divu	a3,a1,a2
80011570:	01055713          	srl	a4,a0,0x10
80011574:	02f67a63          	bgeu	a2,a5,800115a8 <.L62>
80011578:	01051413          	sll	s0,a0,0x10
8001157c:	8041                	srl	s0,s0,0x10
8001157e:	02c687b3          	mul	a5,a3,a2
80011582:	40f587b3          	sub	a5,a1,a5
80011586:	07c2                	sll	a5,a5,0x10
80011588:	97ba                	add	a5,a5,a4
8001158a:	02c7d933          	divu	s2,a5,a2
8001158e:	02c90733          	mul	a4,s2,a2
80011592:	0942                	sll	s2,s2,0x10
80011594:	8f99                	sub	a5,a5,a4
80011596:	07c2                	sll	a5,a5,0x10
80011598:	943e                	add	s0,s0,a5
8001159a:	02c45433          	divu	s0,s0,a2
8001159e:	944a                	add	s0,s0,s2
800115a0:	01243933          	sltu	s2,s0,s2
800115a4:	9936                	add	s2,s2,a3
800115a6:	bf11                	j	800114ba <.L49>

800115a8 <.L62>:
800115a8:	02c687b3          	mul	a5,a3,a2
800115ac:	01855613          	srl	a2,a0,0x18
800115b0:	0ff77713          	zext.b	a4,a4
800115b4:	0ff47413          	zext.b	s0,s0
800115b8:	8936                	mv	s2,a3
800115ba:	40f587b3          	sub	a5,a1,a5
800115be:	07a2                	sll	a5,a5,0x8
800115c0:	963e                	add	a2,a2,a5
800115c2:	033657b3          	divu	a5,a2,s3
800115c6:	033785b3          	mul	a1,a5,s3
800115ca:	07a2                	sll	a5,a5,0x8
800115cc:	8e0d                	sub	a2,a2,a1
800115ce:	0622                	sll	a2,a2,0x8
800115d0:	9732                	add	a4,a4,a2
800115d2:	033755b3          	divu	a1,a4,s3
800115d6:	97ae                	add	a5,a5,a1
800115d8:	07a2                	sll	a5,a5,0x8
800115da:	03358633          	mul	a2,a1,s3
800115de:	8f11                	sub	a4,a4,a2
800115e0:	00855613          	srl	a2,a0,0x8
800115e4:	0ff67613          	zext.b	a2,a2
800115e8:	0722                	sll	a4,a4,0x8
800115ea:	9732                	add	a4,a4,a2
800115ec:	03375633          	divu	a2,a4,s3
800115f0:	97b2                	add	a5,a5,a2
800115f2:	07a2                	sll	a5,a5,0x8
800115f4:	03360533          	mul	a0,a2,s3
800115f8:	8f09                	sub	a4,a4,a0
800115fa:	0722                	sll	a4,a4,0x8
800115fc:	943a                	add	s0,s0,a4
800115fe:	03345433          	divu	s0,s0,s3
80011602:	943e                	add	s0,s0,a5
80011604:	bd5d                	j	800114ba <.L49>

80011606 <.L50>:
80011606:	adc18a93          	add	s5,gp,-1316 # 8000d95c <__SEGGER_RTL_Moeller_inverse_lut>
8001160a:	0cc5f063          	bgeu	a1,a2,800116ca <.L64>
8001160e:	10000737          	lui	a4,0x10000
80011612:	87b2                	mv	a5,a2
80011614:	00e67563          	bgeu	a2,a4,8001161e <.L65>
80011618:	00461793          	sll	a5,a2,0x4
8001161c:	4491                	li	s1,4

8001161e <.L65>:
8001161e:	40000737          	lui	a4,0x40000
80011622:	00e7f463          	bgeu	a5,a4,8001162a <.L66>
80011626:	0489                	add	s1,s1,2
80011628:	078a                	sll	a5,a5,0x2

8001162a <.L66>:
8001162a:	0007c363          	bltz	a5,80011630 <.L67>
8001162e:	0485                	add	s1,s1,1

80011630 <.L67>:
80011630:	8626                	mv	a2,s1
80011632:	8522                	mv	a0,s0
80011634:	85ca                	mv	a1,s2
80011636:	3d2d                	jal	80011470 <__ashldi3>
80011638:	009994b3          	sll	s1,s3,s1
8001163c:	0164d793          	srl	a5,s1,0x16
80011640:	e0078793          	add	a5,a5,-512 # fe00 <__AHB_SRAM_segment_size__+0x7e00>
80011644:	0786                	sll	a5,a5,0x1
80011646:	97d6                	add	a5,a5,s5
80011648:	0007d783          	lhu	a5,0(a5)
8001164c:	00b4d813          	srl	a6,s1,0xb
80011650:	0014f713          	and	a4,s1,1
80011654:	02f78633          	mul	a2,a5,a5
80011658:	0792                	sll	a5,a5,0x4
8001165a:	0014d693          	srl	a3,s1,0x1
8001165e:	0805                	add	a6,a6,1
80011660:	03063633          	mulhu	a2,a2,a6
80011664:	8f91                	sub	a5,a5,a2
80011666:	96ba                	add	a3,a3,a4
80011668:	17fd                	add	a5,a5,-1
8001166a:	c319                	beqz	a4,80011670 <.L68>
8001166c:	0017d713          	srl	a4,a5,0x1

80011670 <.L68>:
80011670:	02f686b3          	mul	a3,a3,a5
80011674:	8f15                	sub	a4,a4,a3
80011676:	02e7b733          	mulhu	a4,a5,a4
8001167a:	07be                	sll	a5,a5,0xf
8001167c:	8305                	srl	a4,a4,0x1
8001167e:	97ba                	add	a5,a5,a4
80011680:	8726                	mv	a4,s1
80011682:	029786b3          	mul	a3,a5,s1
80011686:	9736                	add	a4,a4,a3
80011688:	00d736b3          	sltu	a3,a4,a3
8001168c:	8726                	mv	a4,s1
8001168e:	9736                	add	a4,a4,a3
80011690:	0297b6b3          	mulhu	a3,a5,s1
80011694:	9736                	add	a4,a4,a3
80011696:	8f99                	sub	a5,a5,a4
80011698:	02b7b733          	mulhu	a4,a5,a1
8001169c:	02b787b3          	mul	a5,a5,a1
800116a0:	00a786b3          	add	a3,a5,a0
800116a4:	00f6b7b3          	sltu	a5,a3,a5
800116a8:	95be                	add	a1,a1,a5
800116aa:	00b707b3          	add	a5,a4,a1
800116ae:	00178413          	add	s0,a5,1
800116b2:	02848733          	mul	a4,s1,s0
800116b6:	8d19                	sub	a0,a0,a4
800116b8:	00a6f463          	bgeu	a3,a0,800116c0 <.L69>
800116bc:	9526                	add	a0,a0,s1
800116be:	843e                	mv	s0,a5

800116c0 <.L69>:
800116c0:	00956363          	bltu	a0,s1,800116c6 <.L109>
800116c4:	0405                	add	s0,s0,1

800116c6 <.L109>:
800116c6:	4901                	li	s2,0
800116c8:	bbcd                	j	800114ba <.L49>

800116ca <.L64>:
800116ca:	02c5da33          	divu	s4,a1,a2
800116ce:	10000737          	lui	a4,0x10000
800116d2:	87b2                	mv	a5,a2
800116d4:	02ca05b3          	mul	a1,s4,a2
800116d8:	40b905b3          	sub	a1,s2,a1
800116dc:	00e67563          	bgeu	a2,a4,800116e6 <.L71>
800116e0:	00461793          	sll	a5,a2,0x4
800116e4:	4491                	li	s1,4

800116e6 <.L71>:
800116e6:	40000737          	lui	a4,0x40000
800116ea:	00e7f463          	bgeu	a5,a4,800116f2 <.L72>
800116ee:	0489                	add	s1,s1,2
800116f0:	078a                	sll	a5,a5,0x2

800116f2 <.L72>:
800116f2:	0007c363          	bltz	a5,800116f8 <.L73>
800116f6:	0485                	add	s1,s1,1

800116f8 <.L73>:
800116f8:	8626                	mv	a2,s1
800116fa:	8522                	mv	a0,s0
800116fc:	3b95                	jal	80011470 <__ashldi3>
800116fe:	009994b3          	sll	s1,s3,s1
80011702:	0164d793          	srl	a5,s1,0x16
80011706:	e0078793          	add	a5,a5,-512
8001170a:	0786                	sll	a5,a5,0x1
8001170c:	9abe                	add	s5,s5,a5
8001170e:	000ad783          	lhu	a5,0(s5)
80011712:	00b4d813          	srl	a6,s1,0xb
80011716:	0014f713          	and	a4,s1,1
8001171a:	02f78633          	mul	a2,a5,a5
8001171e:	0792                	sll	a5,a5,0x4
80011720:	0014d693          	srl	a3,s1,0x1
80011724:	0805                	add	a6,a6,1
80011726:	03063633          	mulhu	a2,a2,a6
8001172a:	8f91                	sub	a5,a5,a2
8001172c:	96ba                	add	a3,a3,a4
8001172e:	17fd                	add	a5,a5,-1
80011730:	c319                	beqz	a4,80011736 <.L74>
80011732:	0017d713          	srl	a4,a5,0x1

80011736 <.L74>:
80011736:	02f686b3          	mul	a3,a3,a5
8001173a:	8f15                	sub	a4,a4,a3
8001173c:	02e7b733          	mulhu	a4,a5,a4
80011740:	07be                	sll	a5,a5,0xf
80011742:	8305                	srl	a4,a4,0x1
80011744:	97ba                	add	a5,a5,a4
80011746:	8726                	mv	a4,s1
80011748:	029786b3          	mul	a3,a5,s1
8001174c:	9736                	add	a4,a4,a3
8001174e:	00d736b3          	sltu	a3,a4,a3
80011752:	8726                	mv	a4,s1
80011754:	9736                	add	a4,a4,a3
80011756:	0297b6b3          	mulhu	a3,a5,s1
8001175a:	9736                	add	a4,a4,a3
8001175c:	8f99                	sub	a5,a5,a4
8001175e:	02b7b733          	mulhu	a4,a5,a1
80011762:	02b787b3          	mul	a5,a5,a1
80011766:	00a786b3          	add	a3,a5,a0
8001176a:	00f6b7b3          	sltu	a5,a3,a5
8001176e:	95be                	add	a1,a1,a5
80011770:	00b707b3          	add	a5,a4,a1
80011774:	00178413          	add	s0,a5,1
80011778:	02848733          	mul	a4,s1,s0
8001177c:	8d19                	sub	a0,a0,a4
8001177e:	00a6f463          	bgeu	a3,a0,80011786 <.L75>
80011782:	9526                	add	a0,a0,s1
80011784:	843e                	mv	s0,a5

80011786 <.L75>:
80011786:	00956363          	bltu	a0,s1,8001178c <.L76>
8001178a:	0405                	add	s0,s0,1

8001178c <.L76>:
8001178c:	8952                	mv	s2,s4
8001178e:	b335                	j	800114ba <.L49>

80011790 <.L47>:
80011790:	67c1                	lui	a5,0x10
80011792:	8ab6                	mv	s5,a3
80011794:	4a01                	li	s4,0
80011796:	00f6f563          	bgeu	a3,a5,800117a0 <.L77>
8001179a:	01069493          	sll	s1,a3,0x10
8001179e:	4a41                	li	s4,16

800117a0 <.L77>:
800117a0:	010007b7          	lui	a5,0x1000
800117a4:	00f4f463          	bgeu	s1,a5,800117ac <.L78>
800117a8:	0a21                	add	s4,s4,8
800117aa:	04a2                	sll	s1,s1,0x8

800117ac <.L78>:
800117ac:	100007b7          	lui	a5,0x10000
800117b0:	00f4f463          	bgeu	s1,a5,800117b8 <.L79>
800117b4:	0a11                	add	s4,s4,4
800117b6:	0492                	sll	s1,s1,0x4

800117b8 <.L79>:
800117b8:	400007b7          	lui	a5,0x40000
800117bc:	00f4f463          	bgeu	s1,a5,800117c4 <.L80>
800117c0:	0a09                	add	s4,s4,2
800117c2:	048a                	sll	s1,s1,0x2

800117c4 <.L80>:
800117c4:	0004c363          	bltz	s1,800117ca <.L81>
800117c8:	0a05                	add	s4,s4,1

800117ca <.L81>:
800117ca:	01f91793          	sll	a5,s2,0x1f
800117ce:	8652                	mv	a2,s4
800117d0:	00145493          	srl	s1,s0,0x1
800117d4:	854e                	mv	a0,s3
800117d6:	85d6                	mv	a1,s5
800117d8:	8cdd                	or	s1,s1,a5
800117da:	3959                	jal	80011470 <__ashldi3>
800117dc:	0165d613          	srl	a2,a1,0x16
800117e0:	e0060613          	add	a2,a2,-512 # 7ffffe00 <__NONCACHEABLE_RAM_segment_end__+0x3efffe00>
800117e4:	0606                	sll	a2,a2,0x1
800117e6:	adc18793          	add	a5,gp,-1316 # 8000d95c <__SEGGER_RTL_Moeller_inverse_lut>
800117ea:	97b2                	add	a5,a5,a2
800117ec:	0007d783          	lhu	a5,0(a5) # 40000000 <__SDRAM_segment_start__>
800117f0:	00b5d513          	srl	a0,a1,0xb
800117f4:	0015f713          	and	a4,a1,1
800117f8:	02f78633          	mul	a2,a5,a5
800117fc:	0792                	sll	a5,a5,0x4
800117fe:	0015d693          	srl	a3,a1,0x1
80011802:	0505                	add	a0,a0,1 # 7f800001 <__NONCACHEABLE_RAM_segment_end__+0x3e800001>
80011804:	02a63633          	mulhu	a2,a2,a0
80011808:	8f91                	sub	a5,a5,a2
8001180a:	00195b13          	srl	s6,s2,0x1
8001180e:	96ba                	add	a3,a3,a4
80011810:	17fd                	add	a5,a5,-1
80011812:	c319                	beqz	a4,80011818 <.L82>
80011814:	0017d713          	srl	a4,a5,0x1

80011818 <.L82>:
80011818:	02f686b3          	mul	a3,a3,a5
8001181c:	8f15                	sub	a4,a4,a3
8001181e:	02e7b733          	mulhu	a4,a5,a4
80011822:	07be                	sll	a5,a5,0xf
80011824:	8305                	srl	a4,a4,0x1
80011826:	97ba                	add	a5,a5,a4
80011828:	872e                	mv	a4,a1
8001182a:	02b786b3          	mul	a3,a5,a1
8001182e:	9736                	add	a4,a4,a3
80011830:	00d736b3          	sltu	a3,a4,a3
80011834:	872e                	mv	a4,a1
80011836:	9736                	add	a4,a4,a3
80011838:	02b7b6b3          	mulhu	a3,a5,a1
8001183c:	9736                	add	a4,a4,a3
8001183e:	8f99                	sub	a5,a5,a4
80011840:	0367b733          	mulhu	a4,a5,s6
80011844:	036787b3          	mul	a5,a5,s6
80011848:	009786b3          	add	a3,a5,s1
8001184c:	00f6b7b3          	sltu	a5,a3,a5
80011850:	97da                	add	a5,a5,s6
80011852:	973e                	add	a4,a4,a5
80011854:	00170793          	add	a5,a4,1 # 40000001 <__SDRAM_segment_start__+0x1>
80011858:	02f58633          	mul	a2,a1,a5
8001185c:	8c91                	sub	s1,s1,a2
8001185e:	0096f463          	bgeu	a3,s1,80011866 <.L83>
80011862:	94ae                	add	s1,s1,a1
80011864:	87ba                	mv	a5,a4

80011866 <.L83>:
80011866:	00b4e363          	bltu	s1,a1,8001186c <.L84>
8001186a:	0785                	add	a5,a5,1

8001186c <.L84>:
8001186c:	477d                	li	a4,31
8001186e:	41470733          	sub	a4,a4,s4
80011872:	00e7d633          	srl	a2,a5,a4
80011876:	c211                	beqz	a2,8001187a <.L85>
80011878:	167d                	add	a2,a2,-1

8001187a <.L85>:
8001187a:	02ca87b3          	mul	a5,s5,a2
8001187e:	03360733          	mul	a4,a2,s3
80011882:	033636b3          	mulhu	a3,a2,s3
80011886:	40e40733          	sub	a4,s0,a4
8001188a:	00e43433          	sltu	s0,s0,a4
8001188e:	97b6                	add	a5,a5,a3
80011890:	40f907b3          	sub	a5,s2,a5
80011894:	40878433          	sub	s0,a5,s0
80011898:	01546763          	bltu	s0,s5,800118a6 <.L86>
8001189c:	008a9463          	bne	s5,s0,800118a4 <.L95>
800118a0:	01376363          	bltu	a4,s3,800118a6 <.L86>

800118a4 <.L95>:
800118a4:	0605                	add	a2,a2,1

800118a6 <.L86>:
800118a6:	8432                	mv	s0,a2
800118a8:	bd39                	j	800116c6 <.L109>

800118aa <.L88>:
800118aa:	4401                	li	s0,0
800118ac:	bd29                	j	800116c6 <.L109>

Disassembly of section .text.libc.__umoddi3:

800118ae <__umoddi3>:
800118ae:	1101                	add	sp,sp,-32
800118b0:	cc22                	sw	s0,24(sp)
800118b2:	ca26                	sw	s1,20(sp)
800118b4:	c84a                	sw	s2,16(sp)
800118b6:	c64e                	sw	s3,12(sp)
800118b8:	c452                	sw	s4,8(sp)
800118ba:	ce06                	sw	ra,28(sp)
800118bc:	c256                	sw	s5,4(sp)
800118be:	c05a                	sw	s6,0(sp)
800118c0:	892a                	mv	s2,a0
800118c2:	84ae                	mv	s1,a1
800118c4:	8432                	mv	s0,a2
800118c6:	89b6                	mv	s3,a3
800118c8:	8a36                	mv	s4,a3
800118ca:	2e069c63          	bnez	a3,80011bc2 <.L111>
800118ce:	e589                	bnez	a1,800118d8 <.L112>
800118d0:	02c557b3          	divu	a5,a0,a2

800118d4 <.L174>:
800118d4:	4701                	li	a4,0
800118d6:	a815                	j	8001190a <.L113>

800118d8 <.L112>:
800118d8:	010007b7          	lui	a5,0x1000
800118dc:	16f67163          	bgeu	a2,a5,80011a3e <.L114>
800118e0:	4791                	li	a5,4
800118e2:	0cc7e063          	bltu	a5,a2,800119a2 <.L116>
800118e6:	470d                	li	a4,3
800118e8:	04e60d63          	beq	a2,a4,80011942 <.L118>
800118ec:	0af60363          	beq	a2,a5,80011992 <.L119>
800118f0:	4785                	li	a5,1
800118f2:	3ef60363          	beq	a2,a5,80011cd8 <.L152>
800118f6:	4789                	li	a5,2
800118f8:	3ef61363          	bne	a2,a5,80011cde <.L153>
800118fc:	01f59713          	sll	a4,a1,0x1f
80011900:	00155793          	srl	a5,a0,0x1
80011904:	8fd9                	or	a5,a5,a4
80011906:	0015d713          	srl	a4,a1,0x1

8001190a <.L113>:
8001190a:	02870733          	mul	a4,a4,s0
8001190e:	40f2                	lw	ra,28(sp)
80011910:	4a22                	lw	s4,8(sp)
80011912:	4a92                	lw	s5,4(sp)
80011914:	4b02                	lw	s6,0(sp)
80011916:	02f989b3          	mul	s3,s3,a5
8001191a:	02f40533          	mul	a0,s0,a5
8001191e:	99ba                	add	s3,s3,a4
80011920:	02f43433          	mulhu	s0,s0,a5
80011924:	40a90533          	sub	a0,s2,a0
80011928:	00a935b3          	sltu	a1,s2,a0
8001192c:	4942                	lw	s2,16(sp)
8001192e:	99a2                	add	s3,s3,s0
80011930:	4462                	lw	s0,24(sp)
80011932:	413484b3          	sub	s1,s1,s3
80011936:	40b485b3          	sub	a1,s1,a1
8001193a:	49b2                	lw	s3,12(sp)
8001193c:	44d2                	lw	s1,20(sp)
8001193e:	6105                	add	sp,sp,32
80011940:	8082                	ret

80011942 <.L118>:
80011942:	555557b7          	lui	a5,0x55555
80011946:	55578793          	add	a5,a5,1365 # 55555555 <__NONCACHEABLE_RAM_segment_end__+0x14555555>
8001194a:	02b7b6b3          	mulhu	a3,a5,a1
8001194e:	02a7b633          	mulhu	a2,a5,a0
80011952:	02a78733          	mul	a4,a5,a0
80011956:	02b787b3          	mul	a5,a5,a1
8001195a:	97b2                	add	a5,a5,a2
8001195c:	00c7b633          	sltu	a2,a5,a2
80011960:	9636                	add	a2,a2,a3
80011962:	00f706b3          	add	a3,a4,a5
80011966:	00e6b733          	sltu	a4,a3,a4
8001196a:	9732                	add	a4,a4,a2
8001196c:	97ba                	add	a5,a5,a4
8001196e:	00e7b5b3          	sltu	a1,a5,a4
80011972:	9736                	add	a4,a4,a3
80011974:	00d736b3          	sltu	a3,a4,a3
80011978:	0705                	add	a4,a4,1
8001197a:	97b6                	add	a5,a5,a3
8001197c:	00173713          	seqz	a4,a4
80011980:	00d7b6b3          	sltu	a3,a5,a3
80011984:	962e                	add	a2,a2,a1
80011986:	97ba                	add	a5,a5,a4
80011988:	96b2                	add	a3,a3,a2
8001198a:	00e7b733          	sltu	a4,a5,a4
8001198e:	9736                	add	a4,a4,a3
80011990:	bfad                	j	8001190a <.L113>

80011992 <.L119>:
80011992:	01e59713          	sll	a4,a1,0x1e
80011996:	00255793          	srl	a5,a0,0x2
8001199a:	8fd9                	or	a5,a5,a4
8001199c:	0025d713          	srl	a4,a1,0x2
800119a0:	b7ad                	j	8001190a <.L113>

800119a2 <.L116>:
800119a2:	67c1                	lui	a5,0x10
800119a4:	02c5d733          	divu	a4,a1,a2
800119a8:	01055693          	srl	a3,a0,0x10
800119ac:	02f67b63          	bgeu	a2,a5,800119e2 <.L126>
800119b0:	02c707b3          	mul	a5,a4,a2
800119b4:	40f587b3          	sub	a5,a1,a5
800119b8:	07c2                	sll	a5,a5,0x10
800119ba:	97b6                	add	a5,a5,a3
800119bc:	02c7d633          	divu	a2,a5,a2
800119c0:	028606b3          	mul	a3,a2,s0
800119c4:	0642                	sll	a2,a2,0x10
800119c6:	8f95                	sub	a5,a5,a3
800119c8:	01079693          	sll	a3,a5,0x10
800119cc:	01051793          	sll	a5,a0,0x10
800119d0:	83c1                	srl	a5,a5,0x10
800119d2:	97b6                	add	a5,a5,a3
800119d4:	0287d7b3          	divu	a5,a5,s0
800119d8:	97b2                	add	a5,a5,a2
800119da:	00c7b633          	sltu	a2,a5,a2
800119de:	9732                	add	a4,a4,a2
800119e0:	b72d                	j	8001190a <.L113>

800119e2 <.L126>:
800119e2:	02c707b3          	mul	a5,a4,a2
800119e6:	01855613          	srl	a2,a0,0x18
800119ea:	0ff6f693          	zext.b	a3,a3
800119ee:	40f587b3          	sub	a5,a1,a5
800119f2:	07a2                	sll	a5,a5,0x8
800119f4:	963e                	add	a2,a2,a5
800119f6:	028657b3          	divu	a5,a2,s0
800119fa:	028785b3          	mul	a1,a5,s0
800119fe:	07a2                	sll	a5,a5,0x8
80011a00:	8e0d                	sub	a2,a2,a1
80011a02:	0622                	sll	a2,a2,0x8
80011a04:	96b2                	add	a3,a3,a2
80011a06:	0286d5b3          	divu	a1,a3,s0
80011a0a:	97ae                	add	a5,a5,a1
80011a0c:	07a2                	sll	a5,a5,0x8
80011a0e:	02858633          	mul	a2,a1,s0
80011a12:	8e91                	sub	a3,a3,a2
80011a14:	00855613          	srl	a2,a0,0x8
80011a18:	0ff67613          	zext.b	a2,a2
80011a1c:	06a2                	sll	a3,a3,0x8
80011a1e:	96b2                	add	a3,a3,a2
80011a20:	0286d633          	divu	a2,a3,s0
80011a24:	97b2                	add	a5,a5,a2
80011a26:	07a2                	sll	a5,a5,0x8
80011a28:	02860533          	mul	a0,a2,s0
80011a2c:	0ff97613          	zext.b	a2,s2
80011a30:	8e89                	sub	a3,a3,a0
80011a32:	06a2                	sll	a3,a3,0x8
80011a34:	96b2                	add	a3,a3,a2
80011a36:	0286d6b3          	divu	a3,a3,s0
80011a3a:	97b6                	add	a5,a5,a3
80011a3c:	b5f9                	j	8001190a <.L113>

80011a3e <.L114>:
80011a3e:	adc18b13          	add	s6,gp,-1316 # 8000d95c <__SEGGER_RTL_Moeller_inverse_lut>
80011a42:	0ac5fe63          	bgeu	a1,a2,80011afe <.L128>
80011a46:	10000737          	lui	a4,0x10000
80011a4a:	87b2                	mv	a5,a2
80011a4c:	00e67563          	bgeu	a2,a4,80011a56 <.L129>
80011a50:	00461793          	sll	a5,a2,0x4
80011a54:	4a11                	li	s4,4

80011a56 <.L129>:
80011a56:	40000737          	lui	a4,0x40000
80011a5a:	00e7f463          	bgeu	a5,a4,80011a62 <.L130>
80011a5e:	0a09                	add	s4,s4,2
80011a60:	078a                	sll	a5,a5,0x2

80011a62 <.L130>:
80011a62:	0007c363          	bltz	a5,80011a68 <.L131>
80011a66:	0a05                	add	s4,s4,1

80011a68 <.L131>:
80011a68:	8652                	mv	a2,s4
80011a6a:	854a                	mv	a0,s2
80011a6c:	85a6                	mv	a1,s1
80011a6e:	3409                	jal	80011470 <__ashldi3>
80011a70:	01441a33          	sll	s4,s0,s4
80011a74:	016a5793          	srl	a5,s4,0x16
80011a78:	e0078793          	add	a5,a5,-512 # fe00 <__AHB_SRAM_segment_size__+0x7e00>
80011a7c:	0786                	sll	a5,a5,0x1
80011a7e:	97da                	add	a5,a5,s6
80011a80:	0007d783          	lhu	a5,0(a5)
80011a84:	00ba5813          	srl	a6,s4,0xb
80011a88:	001a7713          	and	a4,s4,1
80011a8c:	02f78633          	mul	a2,a5,a5
80011a90:	0792                	sll	a5,a5,0x4
80011a92:	001a5693          	srl	a3,s4,0x1
80011a96:	0805                	add	a6,a6,1
80011a98:	03063633          	mulhu	a2,a2,a6
80011a9c:	8f91                	sub	a5,a5,a2
80011a9e:	96ba                	add	a3,a3,a4
80011aa0:	17fd                	add	a5,a5,-1
80011aa2:	c319                	beqz	a4,80011aa8 <.L132>
80011aa4:	0017d713          	srl	a4,a5,0x1

80011aa8 <.L132>:
80011aa8:	02f686b3          	mul	a3,a3,a5
80011aac:	8f15                	sub	a4,a4,a3
80011aae:	02e7b733          	mulhu	a4,a5,a4
80011ab2:	07be                	sll	a5,a5,0xf
80011ab4:	8305                	srl	a4,a4,0x1
80011ab6:	97ba                	add	a5,a5,a4
80011ab8:	8752                	mv	a4,s4
80011aba:	034786b3          	mul	a3,a5,s4
80011abe:	9736                	add	a4,a4,a3
80011ac0:	00d736b3          	sltu	a3,a4,a3
80011ac4:	8752                	mv	a4,s4
80011ac6:	9736                	add	a4,a4,a3
80011ac8:	0347b6b3          	mulhu	a3,a5,s4
80011acc:	9736                	add	a4,a4,a3
80011ace:	8f99                	sub	a5,a5,a4
80011ad0:	02b7b733          	mulhu	a4,a5,a1
80011ad4:	02b787b3          	mul	a5,a5,a1
80011ad8:	00a786b3          	add	a3,a5,a0
80011adc:	00f6b7b3          	sltu	a5,a3,a5
80011ae0:	95be                	add	a1,a1,a5
80011ae2:	972e                	add	a4,a4,a1
80011ae4:	00170793          	add	a5,a4,1 # 40000001 <__SDRAM_segment_start__+0x1>
80011ae8:	02fa0633          	mul	a2,s4,a5
80011aec:	8d11                	sub	a0,a0,a2
80011aee:	00a6f463          	bgeu	a3,a0,80011af6 <.L133>
80011af2:	9552                	add	a0,a0,s4
80011af4:	87ba                	mv	a5,a4

80011af6 <.L133>:
80011af6:	dd456fe3          	bltu	a0,s4,800118d4 <.L174>

80011afa <.L160>:
80011afa:	0785                	add	a5,a5,1
80011afc:	bbe1                	j	800118d4 <.L174>

80011afe <.L128>:
80011afe:	02c5dab3          	divu	s5,a1,a2
80011b02:	10000737          	lui	a4,0x10000
80011b06:	87b2                	mv	a5,a2
80011b08:	02ca85b3          	mul	a1,s5,a2
80011b0c:	40b485b3          	sub	a1,s1,a1
80011b10:	00e67563          	bgeu	a2,a4,80011b1a <.L135>
80011b14:	00461793          	sll	a5,a2,0x4
80011b18:	4a11                	li	s4,4

80011b1a <.L135>:
80011b1a:	40000737          	lui	a4,0x40000
80011b1e:	00e7f463          	bgeu	a5,a4,80011b26 <.L136>
80011b22:	0a09                	add	s4,s4,2
80011b24:	078a                	sll	a5,a5,0x2

80011b26 <.L136>:
80011b26:	0007c363          	bltz	a5,80011b2c <.L137>
80011b2a:	0a05                	add	s4,s4,1

80011b2c <.L137>:
80011b2c:	8652                	mv	a2,s4
80011b2e:	854a                	mv	a0,s2
80011b30:	3281                	jal	80011470 <__ashldi3>
80011b32:	01441a33          	sll	s4,s0,s4
80011b36:	016a5793          	srl	a5,s4,0x16
80011b3a:	e0078793          	add	a5,a5,-512
80011b3e:	0786                	sll	a5,a5,0x1
80011b40:	9b3e                	add	s6,s6,a5
80011b42:	000b5783          	lhu	a5,0(s6)
80011b46:	00ba5813          	srl	a6,s4,0xb
80011b4a:	001a7713          	and	a4,s4,1
80011b4e:	02f78633          	mul	a2,a5,a5
80011b52:	0792                	sll	a5,a5,0x4
80011b54:	001a5693          	srl	a3,s4,0x1
80011b58:	0805                	add	a6,a6,1
80011b5a:	03063633          	mulhu	a2,a2,a6
80011b5e:	8f91                	sub	a5,a5,a2
80011b60:	96ba                	add	a3,a3,a4
80011b62:	17fd                	add	a5,a5,-1
80011b64:	c319                	beqz	a4,80011b6a <.L138>
80011b66:	0017d713          	srl	a4,a5,0x1

80011b6a <.L138>:
80011b6a:	02f686b3          	mul	a3,a3,a5
80011b6e:	8f15                	sub	a4,a4,a3
80011b70:	02e7b733          	mulhu	a4,a5,a4
80011b74:	07be                	sll	a5,a5,0xf
80011b76:	8305                	srl	a4,a4,0x1
80011b78:	97ba                	add	a5,a5,a4
80011b7a:	8752                	mv	a4,s4
80011b7c:	034786b3          	mul	a3,a5,s4
80011b80:	9736                	add	a4,a4,a3
80011b82:	00d736b3          	sltu	a3,a4,a3
80011b86:	8752                	mv	a4,s4
80011b88:	9736                	add	a4,a4,a3
80011b8a:	0347b6b3          	mulhu	a3,a5,s4
80011b8e:	9736                	add	a4,a4,a3
80011b90:	8f99                	sub	a5,a5,a4
80011b92:	02b7b733          	mulhu	a4,a5,a1
80011b96:	02b787b3          	mul	a5,a5,a1
80011b9a:	00a786b3          	add	a3,a5,a0
80011b9e:	00f6b7b3          	sltu	a5,a3,a5
80011ba2:	95be                	add	a1,a1,a5
80011ba4:	972e                	add	a4,a4,a1
80011ba6:	00170793          	add	a5,a4,1 # 40000001 <__SDRAM_segment_start__+0x1>
80011baa:	02fa0633          	mul	a2,s4,a5
80011bae:	8d11                	sub	a0,a0,a2
80011bb0:	00a6f463          	bgeu	a3,a0,80011bb8 <.L139>
80011bb4:	9552                	add	a0,a0,s4
80011bb6:	87ba                	mv	a5,a4

80011bb8 <.L139>:
80011bb8:	01456363          	bltu	a0,s4,80011bbe <.L140>
80011bbc:	0785                	add	a5,a5,1

80011bbe <.L140>:
80011bbe:	8756                	mv	a4,s5
80011bc0:	b3a9                	j	8001190a <.L113>

80011bc2 <.L111>:
80011bc2:	67c1                	lui	a5,0x10
80011bc4:	4a81                	li	s5,0
80011bc6:	00f6f563          	bgeu	a3,a5,80011bd0 <.L141>
80011bca:	01069a13          	sll	s4,a3,0x10
80011bce:	4ac1                	li	s5,16

80011bd0 <.L141>:
80011bd0:	010007b7          	lui	a5,0x1000
80011bd4:	00fa7463          	bgeu	s4,a5,80011bdc <.L142>
80011bd8:	0aa1                	add	s5,s5,8
80011bda:	0a22                	sll	s4,s4,0x8

80011bdc <.L142>:
80011bdc:	100007b7          	lui	a5,0x10000
80011be0:	00fa7463          	bgeu	s4,a5,80011be8 <.L143>
80011be4:	0a91                	add	s5,s5,4
80011be6:	0a12                	sll	s4,s4,0x4

80011be8 <.L143>:
80011be8:	400007b7          	lui	a5,0x40000
80011bec:	00fa7463          	bgeu	s4,a5,80011bf4 <.L144>
80011bf0:	0a89                	add	s5,s5,2
80011bf2:	0a0a                	sll	s4,s4,0x2

80011bf4 <.L144>:
80011bf4:	000a4363          	bltz	s4,80011bfa <.L145>
80011bf8:	0a85                	add	s5,s5,1

80011bfa <.L145>:
80011bfa:	01f49793          	sll	a5,s1,0x1f
80011bfe:	8656                	mv	a2,s5
80011c00:	00195a13          	srl	s4,s2,0x1
80011c04:	8522                	mv	a0,s0
80011c06:	85ce                	mv	a1,s3
80011c08:	0147ea33          	or	s4,a5,s4
80011c0c:	3095                	jal	80011470 <__ashldi3>
80011c0e:	0165d613          	srl	a2,a1,0x16
80011c12:	e0060613          	add	a2,a2,-512
80011c16:	0606                	sll	a2,a2,0x1
80011c18:	adc18793          	add	a5,gp,-1316 # 8000d95c <__SEGGER_RTL_Moeller_inverse_lut>
80011c1c:	97b2                	add	a5,a5,a2
80011c1e:	0007d783          	lhu	a5,0(a5) # 40000000 <__SDRAM_segment_start__>
80011c22:	00b5d513          	srl	a0,a1,0xb
80011c26:	0015f713          	and	a4,a1,1
80011c2a:	02f78633          	mul	a2,a5,a5
80011c2e:	0792                	sll	a5,a5,0x4
80011c30:	0015d693          	srl	a3,a1,0x1
80011c34:	0505                	add	a0,a0,1
80011c36:	02a63633          	mulhu	a2,a2,a0
80011c3a:	8f91                	sub	a5,a5,a2
80011c3c:	0014db13          	srl	s6,s1,0x1
80011c40:	96ba                	add	a3,a3,a4
80011c42:	17fd                	add	a5,a5,-1
80011c44:	c319                	beqz	a4,80011c4a <.L146>
80011c46:	0017d713          	srl	a4,a5,0x1

80011c4a <.L146>:
80011c4a:	02f686b3          	mul	a3,a3,a5
80011c4e:	8f15                	sub	a4,a4,a3
80011c50:	02e7b733          	mulhu	a4,a5,a4
80011c54:	07be                	sll	a5,a5,0xf
80011c56:	8305                	srl	a4,a4,0x1
80011c58:	97ba                	add	a5,a5,a4
80011c5a:	872e                	mv	a4,a1
80011c5c:	02b786b3          	mul	a3,a5,a1
80011c60:	9736                	add	a4,a4,a3
80011c62:	00d736b3          	sltu	a3,a4,a3
80011c66:	872e                	mv	a4,a1
80011c68:	9736                	add	a4,a4,a3
80011c6a:	02b7b6b3          	mulhu	a3,a5,a1
80011c6e:	9736                	add	a4,a4,a3
80011c70:	8f99                	sub	a5,a5,a4
80011c72:	0367b733          	mulhu	a4,a5,s6
80011c76:	036787b3          	mul	a5,a5,s6
80011c7a:	014786b3          	add	a3,a5,s4
80011c7e:	00f6b7b3          	sltu	a5,a3,a5
80011c82:	97da                	add	a5,a5,s6
80011c84:	973e                	add	a4,a4,a5
80011c86:	00170793          	add	a5,a4,1
80011c8a:	02f58633          	mul	a2,a1,a5
80011c8e:	40ca0a33          	sub	s4,s4,a2
80011c92:	0146f463          	bgeu	a3,s4,80011c9a <.L147>
80011c96:	9a2e                	add	s4,s4,a1
80011c98:	87ba                	mv	a5,a4

80011c9a <.L147>:
80011c9a:	00ba6363          	bltu	s4,a1,80011ca0 <.L148>
80011c9e:	0785                	add	a5,a5,1

80011ca0 <.L148>:
80011ca0:	477d                	li	a4,31
80011ca2:	41570733          	sub	a4,a4,s5
80011ca6:	00e7d7b3          	srl	a5,a5,a4
80011caa:	c391                	beqz	a5,80011cae <.L149>
80011cac:	17fd                	add	a5,a5,-1

80011cae <.L149>:
80011cae:	0287b633          	mulhu	a2,a5,s0
80011cb2:	02f98733          	mul	a4,s3,a5
80011cb6:	028786b3          	mul	a3,a5,s0
80011cba:	9732                	add	a4,a4,a2
80011cbc:	40e48733          	sub	a4,s1,a4
80011cc0:	40d906b3          	sub	a3,s2,a3
80011cc4:	00d93633          	sltu	a2,s2,a3
80011cc8:	8f11                	sub	a4,a4,a2
80011cca:	c13765e3          	bltu	a4,s3,800118d4 <.L174>
80011cce:	e2e996e3          	bne	s3,a4,80011afa <.L160>
80011cd2:	c086e1e3          	bltu	a3,s0,800118d4 <.L174>
80011cd6:	b515                	j	80011afa <.L160>

80011cd8 <.L152>:
80011cd8:	87aa                	mv	a5,a0
80011cda:	872e                	mv	a4,a1
80011cdc:	b13d                	j	8001190a <.L113>

80011cde <.L153>:
80011cde:	4781                	li	a5,0
80011ce0:	bed5                	j	800118d4 <.L174>

Disassembly of section .text.libc.abs:

80011ce2 <abs>:
80011ce2:	41f55793          	sra	a5,a0,0x1f
80011ce6:	8d3d                	xor	a0,a0,a5
80011ce8:	8d1d                	sub	a0,a0,a5
80011cea:	8082                	ret

Disassembly of section .text.libc.memcpy:

80011cec <memcpy>:
80011cec:	c251                	beqz	a2,80011d70 <.Lmemcpy_done>
80011cee:	87aa                	mv	a5,a0
80011cf0:	00b546b3          	xor	a3,a0,a1
80011cf4:	06fa                	sll	a3,a3,0x1e
80011cf6:	e2bd                	bnez	a3,80011d5c <.Lmemcpy_byte_copy>
80011cf8:	01e51693          	sll	a3,a0,0x1e
80011cfc:	ce81                	beqz	a3,80011d14 <.Lmemcpy_aligned>

80011cfe <.Lmemcpy_word_align>:
80011cfe:	00058683          	lb	a3,0(a1)
80011d02:	00d50023          	sb	a3,0(a0)
80011d06:	0585                	add	a1,a1,1
80011d08:	0505                	add	a0,a0,1
80011d0a:	167d                	add	a2,a2,-1
80011d0c:	c22d                	beqz	a2,80011d6e <.Lmemcpy_memcpy_end>
80011d0e:	01e51693          	sll	a3,a0,0x1e
80011d12:	f6f5                	bnez	a3,80011cfe <.Lmemcpy_word_align>

80011d14 <.Lmemcpy_aligned>:
80011d14:	02000693          	li	a3,32
80011d18:	02d66763          	bltu	a2,a3,80011d46 <.Lmemcpy_word_copy>

80011d1c <.Lmemcpy_aligned_block_copy_loop>:
80011d1c:	4198                	lw	a4,0(a1)
80011d1e:	c118                	sw	a4,0(a0)
80011d20:	41d8                	lw	a4,4(a1)
80011d22:	c158                	sw	a4,4(a0)
80011d24:	4598                	lw	a4,8(a1)
80011d26:	c518                	sw	a4,8(a0)
80011d28:	45d8                	lw	a4,12(a1)
80011d2a:	c558                	sw	a4,12(a0)
80011d2c:	4998                	lw	a4,16(a1)
80011d2e:	c918                	sw	a4,16(a0)
80011d30:	49d8                	lw	a4,20(a1)
80011d32:	c958                	sw	a4,20(a0)
80011d34:	4d98                	lw	a4,24(a1)
80011d36:	cd18                	sw	a4,24(a0)
80011d38:	4dd8                	lw	a4,28(a1)
80011d3a:	cd58                	sw	a4,28(a0)
80011d3c:	9536                	add	a0,a0,a3
80011d3e:	95b6                	add	a1,a1,a3
80011d40:	8e15                	sub	a2,a2,a3
80011d42:	fcd67de3          	bgeu	a2,a3,80011d1c <.Lmemcpy_aligned_block_copy_loop>

80011d46 <.Lmemcpy_word_copy>:
80011d46:	c605                	beqz	a2,80011d6e <.Lmemcpy_memcpy_end>
80011d48:	4691                	li	a3,4
80011d4a:	00d66963          	bltu	a2,a3,80011d5c <.Lmemcpy_byte_copy>

80011d4e <.Lmemcpy_word_copy_loop>:
80011d4e:	4198                	lw	a4,0(a1)
80011d50:	c118                	sw	a4,0(a0)
80011d52:	9536                	add	a0,a0,a3
80011d54:	95b6                	add	a1,a1,a3
80011d56:	8e15                	sub	a2,a2,a3
80011d58:	fed67be3          	bgeu	a2,a3,80011d4e <.Lmemcpy_word_copy_loop>

80011d5c <.Lmemcpy_byte_copy>:
80011d5c:	ca09                	beqz	a2,80011d6e <.Lmemcpy_memcpy_end>

80011d5e <.Lmemcpy_byte_copy_loop>:
80011d5e:	00058703          	lb	a4,0(a1)
80011d62:	00e50023          	sb	a4,0(a0)
80011d66:	0585                	add	a1,a1,1
80011d68:	0505                	add	a0,a0,1
80011d6a:	167d                	add	a2,a2,-1
80011d6c:	fa6d                	bnez	a2,80011d5e <.Lmemcpy_byte_copy_loop>

80011d6e <.Lmemcpy_memcpy_end>:
80011d6e:	853e                	mv	a0,a5

80011d70 <.Lmemcpy_done>:
80011d70:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_pow10f:

80011d72 <__SEGGER_RTL_pow10f>:
80011d72:	1101                	add	sp,sp,-32
80011d74:	cc22                	sw	s0,24(sp)
80011d76:	c64e                	sw	s3,12(sp)
80011d78:	ce06                	sw	ra,28(sp)
80011d7a:	ca26                	sw	s1,20(sp)
80011d7c:	c84a                	sw	s2,16(sp)
80011d7e:	842a                	mv	s0,a0
80011d80:	4981                	li	s3,0
80011d82:	00055563          	bgez	a0,80011d8c <.L17>
80011d86:	40a00433          	neg	s0,a0
80011d8a:	4985                	li	s3,1

80011d8c <.L17>:
80011d8c:	1141a503          	lw	a0,276(gp) # 8000df94 <.Lmerged_single+0x4>
80011d90:	edc18493          	add	s1,gp,-292 # 8000dd5c <__SEGGER_RTL_aPower2f>

80011d94 <.L18>:
80011d94:	ec19                	bnez	s0,80011db2 <.L20>
80011d96:	00098763          	beqz	s3,80011da4 <.L16>
80011d9a:	85aa                	mv	a1,a0
80011d9c:	1141a503          	lw	a0,276(gp) # 8000df94 <.Lmerged_single+0x4>
80011da0:	76d020ef          	jal	80014d0c <__divsf3>

80011da4 <.L16>:
80011da4:	40f2                	lw	ra,28(sp)
80011da6:	4462                	lw	s0,24(sp)
80011da8:	44d2                	lw	s1,20(sp)
80011daa:	4942                	lw	s2,16(sp)
80011dac:	49b2                	lw	s3,12(sp)
80011dae:	6105                	add	sp,sp,32
80011db0:	8082                	ret

80011db2 <.L20>:
80011db2:	00147793          	and	a5,s0,1
80011db6:	c781                	beqz	a5,80011dbe <.L19>
80011db8:	408c                	lw	a1,0(s1)
80011dba:	593020ef          	jal	80014b4c <__mulsf3>

80011dbe <.L19>:
80011dbe:	8405                	sra	s0,s0,0x1
80011dc0:	0491                	add	s1,s1,4
80011dc2:	bfc9                	j	80011d94 <.L18>

Disassembly of section .text.libc.__SEGGER_RTL_prin_flush:

80011dc4 <__SEGGER_RTL_prin_flush>:
80011dc4:	4950                	lw	a2,20(a0)
80011dc6:	ce19                	beqz	a2,80011de4 <.L20>
80011dc8:	511c                	lw	a5,32(a0)
80011dca:	1141                	add	sp,sp,-16
80011dcc:	c422                	sw	s0,8(sp)
80011dce:	c606                	sw	ra,12(sp)
80011dd0:	842a                	mv	s0,a0
80011dd2:	c399                	beqz	a5,80011dd8 <.L12>
80011dd4:	490c                	lw	a1,16(a0)
80011dd6:	9782                	jalr	a5

80011dd8 <.L12>:
80011dd8:	40b2                	lw	ra,12(sp)
80011dda:	00042a23          	sw	zero,20(s0)
80011dde:	4422                	lw	s0,8(sp)
80011de0:	0141                	add	sp,sp,16
80011de2:	8082                	ret

80011de4 <.L20>:
80011de4:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_pre_padding:

80011de6 <__SEGGER_RTL_pre_padding>:
80011de6:	0105f793          	and	a5,a1,16
80011dea:	eb91                	bnez	a5,80011dfe <.L40>
80011dec:	2005f793          	and	a5,a1,512
80011df0:	02000593          	li	a1,32
80011df4:	c399                	beqz	a5,80011dfa <.L42>
80011df6:	03000593          	li	a1,48

80011dfa <.L42>:
80011dfa:	64e0306f          	j	80015448 <__SEGGER_RTL_print_padding>

80011dfe <.L40>:
80011dfe:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_init_prin_l:

80011e00 <__SEGGER_RTL_init_prin_l>:
80011e00:	1141                	add	sp,sp,-16
80011e02:	c226                	sw	s1,4(sp)
80011e04:	02400613          	li	a2,36
80011e08:	84ae                	mv	s1,a1
80011e0a:	4581                	li	a1,0
80011e0c:	c422                	sw	s0,8(sp)
80011e0e:	c606                	sw	ra,12(sp)
80011e10:	842a                	mv	s0,a0
80011e12:	426030ef          	jal	80015238 <memset>
80011e16:	40b2                	lw	ra,12(sp)
80011e18:	cc44                	sw	s1,28(s0)
80011e1a:	4422                	lw	s0,8(sp)
80011e1c:	4492                	lw	s1,4(sp)
80011e1e:	0141                	add	sp,sp,16
80011e20:	8082                	ret

Disassembly of section .text.libc.vfprintf:

80011e22 <vfprintf>:
80011e22:	1101                	add	sp,sp,-32
80011e24:	cc22                	sw	s0,24(sp)
80011e26:	ca26                	sw	s1,20(sp)
80011e28:	ce06                	sw	ra,28(sp)
80011e2a:	84ae                	mv	s1,a1
80011e2c:	842a                	mv	s0,a0
80011e2e:	c632                	sw	a2,12(sp)
80011e30:	388040ef          	jal	800161b8 <__SEGGER_RTL_current_locale>
80011e34:	85aa                	mv	a1,a0
80011e36:	8522                	mv	a0,s0
80011e38:	4462                	lw	s0,24(sp)
80011e3a:	46b2                	lw	a3,12(sp)
80011e3c:	40f2                	lw	ra,28(sp)
80011e3e:	8626                	mv	a2,s1
80011e40:	44d2                	lw	s1,20(sp)
80011e42:	6105                	add	sp,sp,32
80011e44:	62e0306f          	j	80015472 <vfprintf_l>

Disassembly of section .text.libc.printf:

80011e48 <printf>:
80011e48:	7139                	add	sp,sp,-64
80011e4a:	da3e                	sw	a5,52(sp)
80011e4c:	d22e                	sw	a1,36(sp)
80011e4e:	85aa                	mv	a1,a0
80011e50:	8a022503          	lw	a0,-1888(tp) # fffff8a0 <__APB_SRAM_segment_end__+0xbf0d8a0>
80011e54:	d432                	sw	a2,40(sp)
80011e56:	1050                	add	a2,sp,36
80011e58:	ce06                	sw	ra,28(sp)
80011e5a:	d636                	sw	a3,44(sp)
80011e5c:	d83a                	sw	a4,48(sp)
80011e5e:	dc42                	sw	a6,56(sp)
80011e60:	de46                	sw	a7,60(sp)
80011e62:	c632                	sw	a2,12(sp)
80011e64:	3f7d                	jal	80011e22 <vfprintf>
80011e66:	40f2                	lw	ra,28(sp)
80011e68:	6121                	add	sp,sp,64
80011e6a:	8082                	ret

Disassembly of section .segger.init.__SEGGER_init_heap:

80011e6c <__SEGGER_init_heap>:
80011e6c:	40000537          	lui	a0,0x40000
80011e70:	00050513          	mv	a0,a0
80011e74:	400045b7          	lui	a1,0x40004
80011e78:	00058593          	mv	a1,a1
80011e7c:	8d89                	sub	a1,a1,a0
80011e7e:	a009                	j	80011e80 <__SEGGER_RTL_init_heap>

Disassembly of section .text.libc.__SEGGER_RTL_init_heap:

80011e80 <__SEGGER_RTL_init_heap>:
80011e80:	479d                	li	a5,7
80011e82:	00b7f763          	bgeu	a5,a1,80011e90 <.L68>
80011e86:	88a22a23          	sw	a0,-1900(tp) # fffff894 <__APB_SRAM_segment_end__+0xbf0d894>
80011e8a:	00052023          	sw	zero,0(a0) # 40000000 <__SDRAM_segment_start__>
80011e8e:	c14c                	sw	a1,4(a0)

80011e90 <.L68>:
80011e90:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_toupper:

80011e92 <__SEGGER_RTL_ascii_toupper>:
80011e92:	f9f50713          	add	a4,a0,-97
80011e96:	47e5                	li	a5,25
80011e98:	00e7e363          	bltu	a5,a4,80011e9e <.L5>
80011e9c:	1501                	add	a0,a0,-32

80011e9e <.L5>:
80011e9e:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_towupper:

80011ea0 <__SEGGER_RTL_ascii_towupper>:
80011ea0:	f9f50713          	add	a4,a0,-97
80011ea4:	47e5                	li	a5,25
80011ea6:	00e7e363          	bltu	a5,a4,80011eac <.L12>
80011eaa:	1501                	add	a0,a0,-32

80011eac <.L12>:
80011eac:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_mbtowc:

80011eae <__SEGGER_RTL_ascii_mbtowc>:
80011eae:	87aa                	mv	a5,a0
80011eb0:	4501                	li	a0,0
80011eb2:	c195                	beqz	a1,80011ed6 <.L55>
80011eb4:	c20d                	beqz	a2,80011ed6 <.L55>
80011eb6:	0005c703          	lbu	a4,0(a1) # 40004000 <__SDRAM_segment_used_end__>
80011eba:	07f00613          	li	a2,127
80011ebe:	5579                	li	a0,-2
80011ec0:	00e66b63          	bltu	a2,a4,80011ed6 <.L55>
80011ec4:	c391                	beqz	a5,80011ec8 <.L57>
80011ec6:	c398                	sw	a4,0(a5)

80011ec8 <.L57>:
80011ec8:	0006a023          	sw	zero,0(a3)
80011ecc:	0006a223          	sw	zero,4(a3)
80011ed0:	00e03533          	snez	a0,a4
80011ed4:	8082                	ret

80011ed6 <.L55>:
80011ed6:	8082                	ret

Disassembly of section .text.can_get_tx_rx_flags:

80011ed8 <can_get_tx_rx_flags>:
{
80011ed8:	1141                	add	sp,sp,-16
80011eda:	c62a                	sw	a0,12(sp)
    return base->RTIF;
80011edc:	47b2                	lw	a5,12(sp)
80011ede:	0a57c783          	lbu	a5,165(a5)
80011ee2:	0ff7f793          	zext.b	a5,a5
}
80011ee6:	853e                	mv	a0,a5
80011ee8:	0141                	add	sp,sp,16
80011eea:	8082                	ret

Disassembly of section .text.can_get_error_interrupt_flags:

80011eec <can_get_error_interrupt_flags>:
{
80011eec:	1141                	add	sp,sp,-16
80011eee:	c62a                	sw	a0,12(sp)
    return (base->ERRINT & (uint8_t) ~(CAN_ERRINT_EPIE_MASK | CAN_ERRINT_ALIE_MASK | CAN_ERRINT_BEIE_MASK));
80011ef0:	47b2                	lw	a5,12(sp)
80011ef2:	0a67c783          	lbu	a5,166(a5)
80011ef6:	0ff7f793          	zext.b	a5,a5
80011efa:	fd57f793          	and	a5,a5,-43
80011efe:	0ff7f793          	zext.b	a5,a5
}
80011f02:	853e                	mv	a0,a5
80011f04:	0141                	add	sp,sp,16
80011f06:	8082                	ret

Disassembly of section .text.ram_buffer_block_init:

80011f08 <ram_buffer_block_init>:
{
80011f08:	1101                	add	sp,sp,-32
80011f0a:	ce06                	sw	ra,28(sp)

80011f0c <.LBB2>:
    for(int i = 0; i < RAM_BUFFER_BLOCK_SIZE; i++)
80011f0c:	c602                	sw	zero,12(sp)
80011f0e:	a825                	j	80011f46 <.L8>

80011f10 <.L9>:
        share_buffer_item_init(&ram_buffer_block_items[i], &ram_buffer[i][0], MAX_CAN_BUFFER_SIZE);
80011f10:	47b2                	lw	a5,12(sp)
80011f12:	00379713          	sll	a4,a5,0x3
80011f16:	0117c7b7          	lui	a5,0x117c
80011f1a:	02078793          	add	a5,a5,32 # 117c020 <ram_buffer_block_items>
80011f1e:	00f706b3          	add	a3,a4,a5
80011f22:	4732                	lw	a4,12(sp)
80011f24:	6785                	lui	a5,0x1
80011f26:	96078793          	add	a5,a5,-1696 # 960 <__ILM_segment_used_end__+0x382>
80011f2a:	02f70733          	mul	a4,a4,a5
80011f2e:	0117c7b7          	lui	a5,0x117c
80011f32:	08078793          	add	a5,a5,128 # 117c080 <ram_buffer>
80011f36:	97ba                	add	a5,a5,a4
80011f38:	4679                	li	a2,30
80011f3a:	85be                	mv	a1,a5
80011f3c:	8536                	mv	a0,a3
80011f3e:	2605                	jal	8001225e <share_buffer_item_init>
    for(int i = 0; i < RAM_BUFFER_BLOCK_SIZE; i++)
80011f40:	47b2                	lw	a5,12(sp)
80011f42:	0785                	add	a5,a5,1
80011f44:	c63e                	sw	a5,12(sp)

80011f46 <.L8>:
80011f46:	4732                	lw	a4,12(sp)
80011f48:	4791                	li	a5,4
80011f4a:	fce7d3e3          	bge	a5,a4,80011f10 <.L9>

80011f4e <.LBE2>:
    share_buffer_init(&ram_buffer_block, ram_buffer_block_items, RAM_BUFFER_BLOCK_SIZE);
80011f4e:	4615                	li	a2,5
80011f50:	0117c7b7          	lui	a5,0x117c
80011f54:	02078593          	add	a1,a5,32 # 117c020 <ram_buffer_block_items>
80011f58:	0117c7b7          	lui	a5,0x117c
80011f5c:	00078513          	mv	a0,a5
80011f60:	e2afc0ef          	jal	8000e58a <share_buffer_init>
    printf("Shared memory CAN buffer initialization completed:\n");
80011f64:	7f018513          	add	a0,gp,2032 # 8000e670 <.LC0>
80011f68:	35c5                	jal	80011e48 <printf>
    printf("- Buffer blocks: %d\n", RAM_BUFFER_BLOCK_SIZE);
80011f6a:	4595                	li	a1,5
80011f6c:	8000e7b7          	lui	a5,0x8000e
80011f70:	6a478513          	add	a0,a5,1700 # 8000e6a4 <.LC1>
80011f74:	3dd1                	jal	80011e48 <printf>
    printf("- Max frames per block: %d\n", MAX_CAN_BUFFER_SIZE);
80011f76:	45f9                	li	a1,30
80011f78:	8000e7b7          	lui	a5,0x8000e
80011f7c:	6bc78513          	add	a0,a5,1724 # 8000e6bc <.LC2>
80011f80:	35e1                	jal	80011e48 <printf>
    printf("- Total memory usage: %d bytes\n", 
80011f82:	678d                	lui	a5,0x3
80011f84:	ee078593          	add	a1,a5,-288 # 2ee0 <__APB_SRAM_segment_size__+0xee0>
80011f88:	8000e7b7          	lui	a5,0x8000e
80011f8c:	6d878513          	add	a0,a5,1752 # 8000e6d8 <.LC3>
80011f90:	3d65                	jal	80011e48 <printf>
}
80011f92:	0001                	nop
80011f94:	40f2                	lw	ra,28(sp)
80011f96:	6105                	add	sp,sp,32
80011f98:	8082                	ret

Disassembly of section .text.get_available_buffer_item:

80011f9a <get_available_buffer_item>:
{
80011f9a:	1141                	add	sp,sp,-16
    if (ram_buffer_block.wait >= ram_buffer_block.max_wait) {
80011f9c:	0117c7b7          	lui	a5,0x117c
80011fa0:	00078793          	mv	a5,a5
80011fa4:	0067d703          	lhu	a4,6(a5) # 117c006 <ram_buffer_block+0x6>
80011fa8:	0117c7b7          	lui	a5,0x117c
80011fac:	00078793          	mv	a5,a5
80011fb0:	0087d783          	lhu	a5,8(a5) # 117c008 <ram_buffer_block+0x8>
80011fb4:	00f76463          	bltu	a4,a5,80011fbc <.L11>
        return NULL;
80011fb8:	4781                	li	a5,0
80011fba:	a0bd                	j	80012028 <.L12>

80011fbc <.L11>:
    share_buffer_item_t* item = &ram_buffer_block.items[ram_buffer_block.tail];
80011fbc:	0117c7b7          	lui	a5,0x117c
80011fc0:	0007a703          	lw	a4,0(a5) # 117c000 <ram_buffer_block>
80011fc4:	0117c7b7          	lui	a5,0x117c
80011fc8:	00078793          	mv	a5,a5
80011fcc:	00c7d783          	lhu	a5,12(a5) # 117c00c <ram_buffer_block+0xc>
80011fd0:	078e                	sll	a5,a5,0x3
80011fd2:	97ba                	add	a5,a5,a4
80011fd4:	c63e                	sw	a5,12(sp)
    ram_buffer_block.tail = (ram_buffer_block.tail + 1) % ram_buffer_block.size;
80011fd6:	0117c7b7          	lui	a5,0x117c
80011fda:	00078793          	mv	a5,a5
80011fde:	00c7d783          	lhu	a5,12(a5) # 117c00c <ram_buffer_block+0xc>
80011fe2:	0785                	add	a5,a5,1
80011fe4:	0117c737          	lui	a4,0x117c
80011fe8:	00070713          	mv	a4,a4
80011fec:	00475703          	lhu	a4,4(a4) # 117c004 <ram_buffer_block+0x4>
80011ff0:	02e7e7b3          	rem	a5,a5,a4
80011ff4:	01079713          	sll	a4,a5,0x10
80011ff8:	8341                	srl	a4,a4,0x10
80011ffa:	0117c7b7          	lui	a5,0x117c
80011ffe:	00078793          	mv	a5,a5
80012002:	00e79623          	sh	a4,12(a5) # 117c00c <ram_buffer_block+0xc>
    ram_buffer_block.wait++;
80012006:	0117c7b7          	lui	a5,0x117c
8001200a:	00078793          	mv	a5,a5
8001200e:	0067d783          	lhu	a5,6(a5) # 117c006 <ram_buffer_block+0x6>
80012012:	0785                	add	a5,a5,1
80012014:	01079713          	sll	a4,a5,0x10
80012018:	8341                	srl	a4,a4,0x10
8001201a:	0117c7b7          	lui	a5,0x117c
8001201e:	00078793          	mv	a5,a5
80012022:	00e79323          	sh	a4,6(a5) # 117c006 <ram_buffer_block+0x6>
    return item;
80012026:	47b2                	lw	a5,12(sp)

80012028 <.L12>:
}
80012028:	853e                	mv	a0,a5
8001202a:	0141                	add	sp,sp,16
8001202c:	8082                	ret

Disassembly of section .text.write_can_data_to_shared_buffer:

8001202e <write_can_data_to_shared_buffer>:
{
8001202e:	7179                	add	sp,sp,-48
80012030:	d606                	sw	ra,44(sp)
80012032:	c62a                	sw	a0,12(sp)
    share_buffer_item_t* buffer_item = get_available_buffer_item();
80012034:	379d                	jal	80011f9a <get_available_buffer_item>
80012036:	ce2a                	sw	a0,28(sp)
    if (buffer_item == NULL) {
80012038:	47f2                	lw	a5,28(sp)
8001203a:	ef99                	bnez	a5,80012058 <.L14>
        printf("Warning: Shared memory buffer full, dropping CAN data ID=0x%08x\n", can_data->id);
8001203c:	47b2                	lw	a5,12(sp)
8001203e:	4398                	lw	a4,0(a5)
80012040:	200007b7          	lui	a5,0x20000
80012044:	17fd                	add	a5,a5,-1 # 1fffffff <__SHARE_RAM_segment_end__+0x1ee7ffff>
80012046:	8ff9                	and	a5,a5,a4
80012048:	85be                	mv	a1,a5
8001204a:	8000e7b7          	lui	a5,0x8000e
8001204e:	6f878513          	add	a0,a5,1784 # 8000e6f8 <.LC4>
80012052:	3bdd                	jal	80011e48 <printf>
        return status_fail;
80012054:	4785                	li	a5,1
80012056:	a8a1                	j	800120ae <.L15>

80012058 <.L14>:
    if (buffer_item->len >= buffer_item->size) {
80012058:	47f2                	lw	a5,28(sp)
8001205a:	0047d703          	lhu	a4,4(a5)
8001205e:	47f2                	lw	a5,28(sp)
80012060:	0067d783          	lhu	a5,6(a5)
80012064:	00f76963          	bltu	a4,a5,80012076 <.L16>
        printf("Warning: Current buffer item is full\n");
80012068:	8000e7b7          	lui	a5,0x8000e
8001206c:	73c78513          	add	a0,a5,1852 # 8000e73c <.LC5>
80012070:	3be1                	jal	80011e48 <printf>
        return status_fail;
80012072:	4785                	li	a5,1
80012074:	a82d                	j	800120ae <.L15>

80012076 <.L16>:
    can_receive_buf_t* dest = &buffer_item->data[buffer_item->len];
80012076:	47f2                	lw	a5,28(sp)
80012078:	4398                	lw	a4,0(a5)
8001207a:	47f2                	lw	a5,28(sp)
8001207c:	0047d783          	lhu	a5,4(a5)
80012080:	86be                	mv	a3,a5
80012082:	87b6                	mv	a5,a3
80012084:	078a                	sll	a5,a5,0x2
80012086:	97b6                	add	a5,a5,a3
80012088:	0792                	sll	a5,a5,0x4
8001208a:	97ba                	add	a5,a5,a4
8001208c:	cc3e                	sw	a5,24(sp)
    memcpy(dest, can_data, sizeof(can_receive_buf_t));
8001208e:	05000613          	li	a2,80
80012092:	45b2                	lw	a1,12(sp)
80012094:	4562                	lw	a0,24(sp)
80012096:	3999                	jal	80011cec <memcpy>
    buffer_item->len++;
80012098:	47f2                	lw	a5,28(sp)
8001209a:	0047d783          	lhu	a5,4(a5)
8001209e:	0785                	add	a5,a5,1
800120a0:	01079713          	sll	a4,a5,0x10
800120a4:	8341                	srl	a4,a4,0x10
800120a6:	47f2                	lw	a5,28(sp)
800120a8:	00e79223          	sh	a4,4(a5)
    return status_success;
800120ac:	4781                	li	a5,0

800120ae <.L15>:
}
800120ae:	853e                	mv	a0,a5
800120b0:	50b2                	lw	ra,44(sp)
800120b2:	6145                	add	sp,sp,48
800120b4:	8082                	ret

Disassembly of section .text.board_can_loopback_test_in_interrupt_mode:

800120b6 <board_can_loopback_test_in_interrupt_mode>:

    }
}

void board_can_loopback_test_in_interrupt_mode(void)
{
800120b6:	7131                	add	sp,sp,-192
800120b8:	df06                	sw	ra,188(sp)
    CAN_Type *ptr = BOARD_APP_CAN_BASE;
800120ba:	f00847b7          	lui	a5,0xf0084
800120be:	d33e                	sw	a5,164(sp)
    can_config_t can_config;
    can_get_default_config(&can_config);
800120c0:	00bc                	add	a5,sp,72
800120c2:	853e                	mv	a0,a5
800120c4:	4fa020ef          	jal	800145be <can_get_default_config>
    can_config.baudrate = 1000000; /* 1Mbps */
800120c8:	000f47b7          	lui	a5,0xf4
800120cc:	24078793          	add	a5,a5,576 # f4240 <__AXI_SRAM_segment_size__+0x34240>
800120d0:	c4be                	sw	a5,72(sp)
    can_config.mode = can_mode_loopback_internal;
800120d2:	4785                	li	a5,1
800120d4:	04f10c23          	sb	a5,88(sp)
    board_init_can(ptr);
800120d8:	551a                	lw	a0,164(sp)
800120da:	629000ef          	jal	80012f02 <board_init_can>
    uint32_t can_src_clk_freq = board_init_can_clock(ptr);
800120de:	551a                	lw	a0,164(sp)
800120e0:	635000ef          	jal	80012f14 <board_init_can_clock>
800120e4:	d12a                	sw	a0,160(sp)
    can_config.irq_txrx_enable_mask = CAN_EVENT_RECEIVE | CAN_EVENT_TX_PRIMARY_BUF | CAN_EVENT_TX_SECONDARY_BUF;
800120e6:	f8c00793          	li	a5,-116
800120ea:	06f10223          	sb	a5,100(sp)
    hpm_stat_t status = can_init(ptr, &can_config, can_src_clk_freq);
800120ee:	00bc                	add	a5,sp,72
800120f0:	560a                	lw	a2,160(sp)
800120f2:	85be                	mv	a1,a5
800120f4:	551a                	lw	a0,164(sp)
800120f6:	adffe0ef          	jal	80010bd4 <can_init>
800120fa:	cf2a                	sw	a0,156(sp)
    if (status != status_success) {
800120fc:	47fa                	lw	a5,156(sp)
800120fe:	cb81                	beqz	a5,8001210e <.L67>
        printf("CAN initialization failed, error code: %d\n", status);
80012100:	45fa                	lw	a1,156(sp)
80012102:	8000f7b7          	lui	a5,0x8000f
80012106:	d6078513          	add	a0,a5,-672 # 8000ed60 <.LC14>
8001210a:	3b3d                	jal	80011e48 <printf>
8001210c:	a2b1                	j	80012258 <.L66>

8001210e <.L67>:
8001210e:	03000793          	li	a5,48
80012112:	debe                	sw	a5,124(sp)
80012114:	4785                	li	a5,1
80012116:	dcbe                	sw	a5,120(sp)
80012118:	e40007b7          	lui	a5,0xe4000
8001211c:	dabe                	sw	a5,116(sp)
8001211e:	57f6                	lw	a5,124(sp)
80012120:	d8be                	sw	a5,112(sp)
80012122:	57e6                	lw	a5,120(sp)
80012124:	d6be                	sw	a5,108(sp)

80012126 <.LBB93>:
            HPM_PLIC_PRIORITY_OFFSET + ((irq-1) << HPM_PLIC_PRIORITY_SHIFT_PER_SOURCE));
80012126:	57c6                	lw	a5,112(sp)
80012128:	17fd                	add	a5,a5,-1 # e3ffffff <__FLASH_segment_end__+0x637fffff>
8001212a:	00279713          	sll	a4,a5,0x2
8001212e:	57d6                	lw	a5,116(sp)
80012130:	97ba                	add	a5,a5,a4
80012132:	0791                	add	a5,a5,4
    volatile uint32_t *priority_ptr = (volatile uint32_t *)(base +
80012134:	d4be                	sw	a5,104(sp)
    *priority_ptr = priority;
80012136:	57a6                	lw	a5,104(sp)
80012138:	5736                	lw	a4,108(sp)
8001213a:	c398                	sw	a4,0(a5)
}
8001213c:	0001                	nop

8001213e <.LBE95>:
}
8001213e:	0001                	nop
80012140:	cd02                	sw	zero,152(sp)
80012142:	03000793          	li	a5,48
80012146:	cb3e                	sw	a5,148(sp)
80012148:	e40007b7          	lui	a5,0xe4000
8001214c:	c93e                	sw	a5,144(sp)
8001214e:	47ea                	lw	a5,152(sp)
80012150:	c73e                	sw	a5,140(sp)
80012152:	47da                	lw	a5,148(sp)
80012154:	c53e                	sw	a5,136(sp)

80012156 <.LBB97>:
            (target << HPM_PLIC_ENABLE_SHIFT_PER_TARGET) +
80012156:	47ba                	lw	a5,140(sp)
80012158:	00779713          	sll	a4,a5,0x7
            HPM_PLIC_ENABLE_OFFSET +
8001215c:	47ca                	lw	a5,144(sp)
8001215e:	973e                	add	a4,a4,a5
            ((irq >> 5) << 2));
80012160:	47aa                	lw	a5,136(sp)
80012162:	8395                	srl	a5,a5,0x5
80012164:	078a                	sll	a5,a5,0x2
            (target << HPM_PLIC_ENABLE_SHIFT_PER_TARGET) +
80012166:	973e                	add	a4,a4,a5
80012168:	6789                	lui	a5,0x2
8001216a:	97ba                	add	a5,a5,a4
    volatile uint32_t *current_ptr = (volatile uint32_t *)(base +
8001216c:	c33e                	sw	a5,132(sp)
    uint32_t current = *current_ptr;
8001216e:	479a                	lw	a5,132(sp)
80012170:	439c                	lw	a5,0(a5)
80012172:	c13e                	sw	a5,128(sp)
    current = current | (1 << (irq & 0x1F));
80012174:	47aa                	lw	a5,136(sp)
80012176:	8bfd                	and	a5,a5,31
80012178:	4705                	li	a4,1
8001217a:	00f717b3          	sll	a5,a4,a5
8001217e:	873e                	mv	a4,a5
80012180:	478a                	lw	a5,128(sp)
80012182:	8fd9                	or	a5,a5,a4
80012184:	c13e                	sw	a5,128(sp)
    *current_ptr = current;
80012186:	479a                	lw	a5,132(sp)
80012188:	470a                	lw	a4,128(sp)
8001218a:	c398                	sw	a4,0(a5)
}
8001218c:	0001                	nop

8001218e <.LBE99>:
}
8001218e:	0001                	nop

80012190 <.LBE97>:
        return;
    }
    intc_m_enable_irq_with_priority(BOARD_APP_CAN_IRQn, 1);

    can_transmit_buf_t tx_buf;
    memset(&tx_buf, 0, sizeof(tx_buf));
80012190:	878a                	mv	a5,sp
80012192:	04800613          	li	a2,72
80012196:	4581                	li	a1,0
80012198:	853e                	mv	a0,a5
8001219a:	09e030ef          	jal	80015238 <memset>
    tx_buf.dlc = 8;
8001219e:	4792                	lw	a5,4(sp)
800121a0:	9bc1                	and	a5,a5,-16
800121a2:	0087e793          	or	a5,a5,8
800121a6:	c23e                	sw	a5,4(sp)

800121a8 <.LBB101>:

    for (uint32_t i = 0; i < 8; i++) {
800121a8:	d702                	sw	zero,172(sp)
800121aa:	a035                	j	800121d6 <.L69>

800121ac <.L70>:
        tx_buf.data[i] = (uint8_t) i | (i << 4);
800121ac:	57ba                	lw	a5,172(sp)
800121ae:	0ff7f713          	zext.b	a4,a5
800121b2:	57ba                	lw	a5,172(sp)
800121b4:	0ff7f793          	zext.b	a5,a5
800121b8:	0792                	sll	a5,a5,0x4
800121ba:	0ff7f793          	zext.b	a5,a5
800121be:	8fd9                	or	a5,a5,a4
800121c0:	0ff7f713          	zext.b	a4,a5
800121c4:	57ba                	lw	a5,172(sp)
800121c6:	0b078793          	add	a5,a5,176 # 20b0 <__APB_SRAM_segment_size__+0xb0>
800121ca:	978a                	add	a5,a5,sp
800121cc:	f4e78c23          	sb	a4,-168(a5)
    for (uint32_t i = 0; i < 8; i++) {
800121d0:	57ba                	lw	a5,172(sp)
800121d2:	0785                	add	a5,a5,1
800121d4:	d73e                	sw	a5,172(sp)

800121d6 <.L69>:
800121d6:	573a                	lw	a4,172(sp)
800121d8:	479d                	li	a5,7
800121da:	fce7f9e3          	bgeu	a5,a4,800121ac <.L70>

800121de <.LBB102>:
    }

        for (uint32_t i = 0; i < 100; i++) {
800121de:	d502                	sw	zero,168(sp)
800121e0:	a0bd                	j	8001224e <.L71>

800121e2 <.L74>:
        tx_buf.id = i;
800121e2:	572a                	lw	a4,168(sp)
800121e4:	200007b7          	lui	a5,0x20000
800121e8:	17fd                	add	a5,a5,-1 # 1fffffff <__SHARE_RAM_segment_end__+0x1ee7ffff>
800121ea:	8f7d                	and	a4,a4,a5
800121ec:	200007b7          	lui	a5,0x20000
800121f0:	17fd                	add	a5,a5,-1 # 1fffffff <__SHARE_RAM_segment_end__+0x1ee7ffff>
800121f2:	8ff9                	and	a5,a5,a4
800121f4:	4682                	lw	a3,0(sp)
800121f6:	e0000737          	lui	a4,0xe0000
800121fa:	8f75                	and	a4,a4,a3
800121fc:	8fd9                	or	a5,a5,a4
800121fe:	c03e                	sw	a5,0(sp)
        printf("sending%d\n",i);
80012200:	55aa                	lw	a1,168(sp)
80012202:	8000f7b7          	lui	a5,0x8000f
80012206:	d8c78513          	add	a0,a5,-628 # 8000ed8c <.LC15>
8001220a:	393d                	jal	80011e48 <printf>
        can_send_message_nonblocking(BOARD_APP_CAN_BASE, &tx_buf);
8001220c:	878a                	mv	a5,sp
8001220e:	85be                	mv	a1,a5
80012210:	f0084537          	lui	a0,0xf0084
80012214:	242020ef          	jal	80014456 <can_send_message_nonblocking>
        while (!has_sent_out) {
80012218:	0001                	nop

8001221a <.L72>:
8001221a:	89a24783          	lbu	a5,-1894(tp) # fffff89a <__APB_SRAM_segment_end__+0xbf0d89a>
8001221e:	0ff7f793          	zext.b	a5,a5
80012222:	0017c793          	xor	a5,a5,1
80012226:	0ff7f793          	zext.b	a5,a5
8001222a:	fbe5                	bnez	a5,8001221a <.L72>
        }

        while (!has_new_rcv_msg) {
8001222c:	0001                	nop

8001222e <.L73>:
8001222e:	89b24783          	lbu	a5,-1893(tp) # fffff89b <__APB_SRAM_segment_end__+0xbf0d89b>
80012232:	0ff7f793          	zext.b	a5,a5
80012236:	0017c793          	xor	a5,a5,1
8001223a:	0ff7f793          	zext.b	a5,a5
8001223e:	fbe5                	bnez	a5,8001222e <.L73>

        }
        has_new_rcv_msg = false;
80012240:	88020da3          	sb	zero,-1893(tp) # fffff89b <__APB_SRAM_segment_end__+0xbf0d89b>
        has_sent_out = false;
80012244:	88020d23          	sb	zero,-1894(tp) # fffff89a <__APB_SRAM_segment_end__+0xbf0d89a>
        for (uint32_t i = 0; i < 100; i++) {
80012248:	57aa                	lw	a5,168(sp)
8001224a:	0785                	add	a5,a5,1
8001224c:	d53e                	sw	a5,168(sp)

8001224e <.L71>:
8001224e:	572a                	lw	a4,168(sp)
80012250:	06300793          	li	a5,99
80012254:	f8e7f7e3          	bgeu	a5,a4,800121e2 <.L74>

80012258 <.L66>:
        //     printf("New message received, data[%d]=%02x ", j, s_can_rx_buf.data[j]);
        // }
        // printf("size of s_can_rx_buf = %d bytes\n", sizeof(s_can_rx_buf));
        // printf("\n");
    }
}
80012258:	50fa                	lw	ra,188(sp)
8001225a:	6129                	add	sp,sp,192
8001225c:	8082                	ret

Disassembly of section .text.share_buffer_item_init:

8001225e <share_buffer_item_init>:
{
8001225e:	1141                	add	sp,sp,-16
80012260:	c62a                	sw	a0,12(sp)
80012262:	c42e                	sw	a1,8(sp)
80012264:	87b2                	mv	a5,a2
80012266:	00f11323          	sh	a5,6(sp)
    item->data = data;
8001226a:	47b2                	lw	a5,12(sp)
8001226c:	4722                	lw	a4,8(sp)
8001226e:	c398                	sw	a4,0(a5)
    item->len = 0;
80012270:	47b2                	lw	a5,12(sp)
80012272:	00079223          	sh	zero,4(a5)
    item->size = size;
80012276:	47b2                	lw	a5,12(sp)
80012278:	00615703          	lhu	a4,6(sp)
8001227c:	00e79323          	sh	a4,6(a5)
}
80012280:	0001                	nop
80012282:	0141                	add	sp,sp,16
80012284:	8082                	ret

Disassembly of section .text.core_local_mem_to_sys_address:

80012286 <core_local_mem_to_sys_address>:
#define HPM_CORE0 (0U)
#define HPM_CORE1 (1U)

/* map core local memory(DLM/ILM) to system address */
static inline uint32_t core_local_mem_to_sys_address(uint8_t core_id, uint32_t addr)
{
80012286:	1101                	add	sp,sp,-32
80012288:	87aa                	mv	a5,a0
8001228a:	c42e                	sw	a1,8(sp)
8001228c:	00f107a3          	sb	a5,15(sp)
    uint32_t sys_addr;
    if (ADDRESS_IN_ILM(addr)) {
80012290:	4722                	lw	a4,8(sp)
80012292:	000407b7          	lui	a5,0x40
80012296:	00f77863          	bgeu	a4,a5,800122a6 <.L2>
        sys_addr = ILM_TO_SYSTEM(addr);
8001229a:	4722                	lw	a4,8(sp)
8001229c:	010007b7          	lui	a5,0x1000
800122a0:	97ba                	add	a5,a5,a4
800122a2:	ce3e                	sw	a5,28(sp)
800122a4:	a01d                	j	800122ca <.L3>

800122a6 <.L2>:
    } else if (ADDRESS_IN_DLM(addr)) {
800122a6:	4722                	lw	a4,8(sp)
800122a8:	000807b7          	lui	a5,0x80
800122ac:	00f76d63          	bltu	a4,a5,800122c6 <.L4>
800122b0:	4722                	lw	a4,8(sp)
800122b2:	000c07b7          	lui	a5,0xc0
800122b6:	00f77863          	bgeu	a4,a5,800122c6 <.L4>
        sys_addr = DLM_TO_SYSTEM(addr);
800122ba:	4722                	lw	a4,8(sp)
800122bc:	00fc07b7          	lui	a5,0xfc0
800122c0:	97ba                	add	a5,a5,a4
800122c2:	ce3e                	sw	a5,28(sp)
800122c4:	a019                	j	800122ca <.L3>

800122c6 <.L4>:
    } else {
        return addr;
800122c6:	47a2                	lw	a5,8(sp)
800122c8:	a821                	j	800122e0 <.L5>

800122ca <.L3>:
    }
    if (core_id == HPM_CORE1) {
800122ca:	00f14703          	lbu	a4,15(sp)
800122ce:	4785                	li	a5,1
800122d0:	00f71763          	bne	a4,a5,800122de <.L6>
        sys_addr += CORE1_ILM_SYSTEM_BASE - CORE0_ILM_SYSTEM_BASE;
800122d4:	4772                	lw	a4,28(sp)
800122d6:	001807b7          	lui	a5,0x180
800122da:	97ba                	add	a5,a5,a4
800122dc:	ce3e                	sw	a5,28(sp)

800122de <.L6>:
    }

    return sys_addr;
800122de:	47f2                	lw	a5,28(sp)

800122e0 <.L5>:
}
800122e0:	853e                	mv	a0,a5
800122e2:	6105                	add	sp,sp,32
800122e4:	8082                	ret

Disassembly of section .text.rom_sdp_memcpy:

800122e6 <rom_sdp_memcpy>:
 * @param [in] src Source address for memcpy
 * @param [in] length Size of data for memcpy operation
 * @return API execution status
 */
static inline hpm_stat_t rom_sdp_memcpy(sdp_dma_ctx_t *dma_ctx, void *dst, const void *src, uint32_t length)
{
800122e6:	1101                	add	sp,sp,-32
800122e8:	ce06                	sw	ra,28(sp)
800122ea:	c62a                	sw	a0,12(sp)
800122ec:	c42e                	sw	a1,8(sp)
800122ee:	c232                	sw	a2,4(sp)
800122f0:	c036                	sw	a3,0(sp)
    return ROM_API_TABLE_ROOT->sdp_driver_if->memcpy(dma_ctx, dst, src, length);
800122f2:	200207b7          	lui	a5,0x20020
800122f6:	f0078793          	add	a5,a5,-256 # 2001ff00 <__SHARE_RAM_segment_end__+0x1ee9ff00>
800122fa:	4fdc                	lw	a5,28(a5)
800122fc:	53dc                	lw	a5,36(a5)
800122fe:	4682                	lw	a3,0(sp)
80012300:	4612                	lw	a2,4(sp)
80012302:	45a2                	lw	a1,8(sp)
80012304:	4532                	lw	a0,12(sp)
80012306:	9782                	jalr	a5
80012308:	87aa                	mv	a5,a0
}
8001230a:	853e                	mv	a0,a5
8001230c:	40f2                	lw	ra,28(sp)
8001230e:	6105                	add	sp,sp,32
80012310:	8082                	ret

Disassembly of section .text._clean_up:

80012312 <_clean_up>:
#define MAIN_ENTRY main
#endif
extern int MAIN_ENTRY(void);

__attribute__((weak)) void _clean_up(void)
{
80012312:	7139                	add	sp,sp,-64

80012314 <.LBB18>:
    clear_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
80012314:	6785                	lui	a5,0x1
80012316:	80078793          	add	a5,a5,-2048 # 800 <__ILM_segment_used_end__+0x222>
8001231a:	3047b073          	csrc	mie,a5
}
8001231e:	0001                	nop
80012320:	da02                	sw	zero,52(sp)
80012322:	d802                	sw	zero,48(sp)
80012324:	e40007b7          	lui	a5,0xe4000
80012328:	d63e                	sw	a5,44(sp)
8001232a:	57d2                	lw	a5,52(sp)
8001232c:	d43e                	sw	a5,40(sp)
8001232e:	57c2                	lw	a5,48(sp)
80012330:	d23e                	sw	a5,36(sp)

80012332 <.LBB20>:
            (target << HPM_PLIC_THRESHOLD_SHIFT_PER_TARGET));
80012332:	57a2                	lw	a5,40(sp)
80012334:	00c79713          	sll	a4,a5,0xc
            HPM_PLIC_THRESHOLD_OFFSET +
80012338:	57b2                	lw	a5,44(sp)
8001233a:	973e                	add	a4,a4,a5
8001233c:	002007b7          	lui	a5,0x200
80012340:	97ba                	add	a5,a5,a4
    volatile uint32_t *threshold_ptr = (volatile uint32_t *)(base +
80012342:	d03e                	sw	a5,32(sp)
    *threshold_ptr = threshold;
80012344:	5782                	lw	a5,32(sp)
80012346:	5712                	lw	a4,36(sp)
80012348:	c398                	sw	a4,0(a5)
}
8001234a:	0001                	nop

8001234c <.LBE22>:
 * @param[in] threshold Threshold of IRQ can be serviced
 */
ATTR_ALWAYS_INLINE static inline void intc_set_threshold(uint32_t target, uint32_t threshold)
{
    __plic_set_threshold(HPM_PLIC_BASE, target, threshold);
}
8001234c:	0001                	nop

8001234e <.LBB24>:
    /* clean up plic, it will help while debugging */
    disable_irq_from_intc();
    intc_m_set_threshold(0);
    for (uint32_t irq = 0; irq < 128; irq++) {
8001234e:	de02                	sw	zero,60(sp)
80012350:	a82d                	j	8001238a <.L2>

80012352 <.L3>:
80012352:	ce02                	sw	zero,28(sp)
80012354:	57f2                	lw	a5,60(sp)
80012356:	cc3e                	sw	a5,24(sp)
80012358:	e40007b7          	lui	a5,0xe4000
8001235c:	ca3e                	sw	a5,20(sp)
8001235e:	47f2                	lw	a5,28(sp)
80012360:	c83e                	sw	a5,16(sp)
80012362:	47e2                	lw	a5,24(sp)
80012364:	c63e                	sw	a5,12(sp)

80012366 <.LBB25>:
                                                          uint32_t target,
                                                          uint32_t irq)
{
    volatile uint32_t *claim_addr = (volatile uint32_t *)(base +
            HPM_PLIC_CLAIM_OFFSET +
            (target << HPM_PLIC_CLAIM_SHIFT_PER_TARGET));
80012366:	47c2                	lw	a5,16(sp)
80012368:	00c79713          	sll	a4,a5,0xc
            HPM_PLIC_CLAIM_OFFSET +
8001236c:	47d2                	lw	a5,20(sp)
8001236e:	973e                	add	a4,a4,a5
80012370:	002007b7          	lui	a5,0x200
80012374:	0791                	add	a5,a5,4 # 200004 <__AXI_SRAM_segment_size__+0x140004>
80012376:	97ba                	add	a5,a5,a4
    volatile uint32_t *claim_addr = (volatile uint32_t *)(base +
80012378:	c43e                	sw	a5,8(sp)
    *claim_addr = irq;
8001237a:	47a2                	lw	a5,8(sp)
8001237c:	4732                	lw	a4,12(sp)
8001237e:	c398                	sw	a4,0(a5)
}
80012380:	0001                	nop

80012382 <.LBE27>:
 *
 */
ATTR_ALWAYS_INLINE static inline void intc_complete_irq(uint32_t target, uint32_t irq)
{
    __plic_complete_irq(HPM_PLIC_BASE, target, irq);
}
80012382:	0001                	nop

80012384 <.LBE25>:
80012384:	57f2                	lw	a5,60(sp)
80012386:	0785                	add	a5,a5,1
80012388:	de3e                	sw	a5,60(sp)

8001238a <.L2>:
8001238a:	5772                	lw	a4,60(sp)
8001238c:	07f00793          	li	a5,127
80012390:	fce7f1e3          	bgeu	a5,a4,80012352 <.L3>

80012394 <.LBB29>:
        intc_m_complete_irq(irq);
    }
    /* clear any bits left in plic enable register */
    for (uint32_t i = 0; i < 4; i++) {
80012394:	dc02                	sw	zero,56(sp)
80012396:	a821                	j	800123ae <.L4>

80012398 <.L5>:
        *(volatile uint32_t *)(HPM_PLIC_BASE + HPM_PLIC_ENABLE_OFFSET + (i << 2)) = 0;
80012398:	57e2                	lw	a5,56(sp)
8001239a:	00279713          	sll	a4,a5,0x2
8001239e:	e40027b7          	lui	a5,0xe4002
800123a2:	97ba                	add	a5,a5,a4
800123a4:	0007a023          	sw	zero,0(a5) # e4002000 <__FLASH_segment_end__+0x63802000>
    for (uint32_t i = 0; i < 4; i++) {
800123a8:	57e2                	lw	a5,56(sp)
800123aa:	0785                	add	a5,a5,1
800123ac:	dc3e                	sw	a5,56(sp)

800123ae <.L4>:
800123ae:	5762                	lw	a4,56(sp)
800123b0:	478d                	li	a5,3
800123b2:	fee7f3e3          	bgeu	a5,a4,80012398 <.L5>

800123b6 <.LBE29>:
    }
}
800123b6:	0001                	nop
800123b8:	0001                	nop
800123ba:	6121                	add	sp,sp,64
800123bc:	8082                	ret

Disassembly of section .text.reset_handler:

800123be <reset_handler>:
        ;
    }
}

__attribute__((weak)) void reset_handler(void)
{
800123be:	1141                	add	sp,sp,-16
800123c0:	c606                	sw	ra,12(sp)
    fencei();
800123c2:	0000100f          	fence.i

    /* Call platform specific hardware initialization */
    system_init();
800123c6:	e00fc0ef          	jal	8000e9c6 <system_init>

    /* Entry function */
    MAIN_ENTRY();
800123ca:	974fc0ef          	jal	8000e53e <main>
}
800123ce:	0001                	nop
800123d0:	40b2                	lw	ra,12(sp)
800123d2:	0141                	add	sp,sp,16
800123d4:	8082                	ret

Disassembly of section .text._init:

800123d6 <_init>:
__attribute__((weak)) void *__dso_handle = (void *) &__dso_handle;
#endif

__attribute__((weak)) void _init(void)
{
}
800123d6:	0001                	nop
800123d8:	8082                	ret

Disassembly of section .text.mchtmr_isr:

800123da <mchtmr_isr>:
}
800123da:	0001                	nop
800123dc:	8082                	ret

Disassembly of section .text.swi_isr:

800123de <swi_isr>:
}
800123de:	0001                	nop
800123e0:	8082                	ret

Disassembly of section .text.exception_handler:

800123e2 <exception_handler>:

__attribute__((weak)) long exception_handler(long cause, long epc)
{
800123e2:	1141                	add	sp,sp,-16
800123e4:	c62a                	sw	a0,12(sp)
800123e6:	c42e                	sw	a1,8(sp)
    switch (cause) {
800123e8:	4732                	lw	a4,12(sp)
800123ea:	47bd                	li	a5,15
800123ec:	00e7ec63          	bltu	a5,a4,80012404 <.L23>
800123f0:	47b2                	lw	a5,12(sp)
800123f2:	00279713          	sll	a4,a5,0x2
800123f6:	8000d7b7          	lui	a5,0x8000d
800123fa:	65478793          	add	a5,a5,1620 # 8000d654 <.L7>
800123fe:	97ba                	add	a5,a5,a4
80012400:	439c                	lw	a5,0(a5)
80012402:	8782                	jr	a5

80012404 <.L23>:
    case MCAUSE_LOAD_PAGE_FAULT:
        break;
    case MCAUSE_STORE_AMO_PAGE_FAULT:
        break;
    default:
        break;
80012404:	0001                	nop
    }
    /* Unhandled Trap */
    return epc;
80012406:	47a2                	lw	a5,8(sp)
}
80012408:	853e                	mv	a0,a5
8001240a:	0141                	add	sp,sp,16
8001240c:	8082                	ret

Disassembly of section .text.enable_plic_feature:

8001240e <enable_plic_feature>:
{
8001240e:	1141                	add	sp,sp,-16
    uint32_t plic_feature = 0;
80012410:	c602                	sw	zero,12(sp)
    plic_feature |= HPM_PLIC_FEATURE_VECTORED_MODE;
80012412:	47b2                	lw	a5,12(sp)
80012414:	0027e793          	or	a5,a5,2
80012418:	c63e                	sw	a5,12(sp)
    plic_feature |= HPM_PLIC_FEATURE_PREEMPTIVE_PRIORITY_IRQ;
8001241a:	47b2                	lw	a5,12(sp)
8001241c:	0017e793          	or	a5,a5,1
80012420:	c63e                	sw	a5,12(sp)
80012422:	e40007b7          	lui	a5,0xe4000
80012426:	c43e                	sw	a5,8(sp)
80012428:	47b2                	lw	a5,12(sp)
8001242a:	c23e                	sw	a5,4(sp)

8001242c <.LBB14>:
 * @param[in] feature Specific feature to be set
 *
 */
ATTR_ALWAYS_INLINE static inline void __plic_set_feature(uint32_t base, uint32_t feature)
{
    *(volatile uint32_t *)(base + HPM_PLIC_FEATURE_OFFSET) = feature;
8001242c:	47a2                	lw	a5,8(sp)
8001242e:	4712                	lw	a4,4(sp)
80012430:	c398                	sw	a4,0(a5)
}
80012432:	0001                	nop

80012434 <.LBE14>:
}
80012434:	0001                	nop
80012436:	0141                	add	sp,sp,16
80012438:	8082                	ret

Disassembly of section .text.sysctl_valid_cpu_index:

8001243a <sysctl_valid_cpu_index>:
{
8001243a:	1141                	add	sp,sp,-16
8001243c:	87aa                	mv	a5,a0
8001243e:	00f107a3          	sb	a5,15(sp)
    if ((cpu != SYSCTL_CPU_CPU0) && (cpu != SYSCTL_CPU_CPU1)) {
80012442:	00f14783          	lbu	a5,15(sp)
80012446:	cb81                	beqz	a5,80012456 <.L14>
80012448:	00f14703          	lbu	a4,15(sp)
8001244c:	4785                	li	a5,1
8001244e:	00f70463          	beq	a4,a5,80012456 <.L14>
        return false;
80012452:	4781                	li	a5,0
80012454:	a011                	j	80012458 <.L15>

80012456 <.L14>:
    return true;
80012456:	4785                	li	a5,1

80012458 <.L15>:
}
80012458:	853e                	mv	a0,a5
8001245a:	0141                	add	sp,sp,16
8001245c:	8082                	ret

Disassembly of section .text.sysctl_enable_group_resource:

8001245e <sysctl_enable_group_resource>:
{
8001245e:	7179                	add	sp,sp,-48
80012460:	d606                	sw	ra,44(sp)
80012462:	c62a                	sw	a0,12(sp)
80012464:	87ae                	mv	a5,a1
80012466:	8736                	mv	a4,a3
80012468:	00f105a3          	sb	a5,11(sp)
8001246c:	87b2                	mv	a5,a2
8001246e:	00f11423          	sh	a5,8(sp)
80012472:	87ba                	mv	a5,a4
80012474:	00f10523          	sb	a5,10(sp)
    if (resource < sysctl_resource_linkable_start) {
80012478:	00815703          	lhu	a4,8(sp)
8001247c:	0ff00793          	li	a5,255
80012480:	00e7e463          	bltu	a5,a4,80012488 <.L60>
        return status_invalid_argument;
80012484:	4789                	li	a5,2
80012486:	a8e5                	j	8001257e <.L61>

80012488 <.L60>:
    index = (resource - sysctl_resource_linkable_start) / 32;
80012488:	00815783          	lhu	a5,8(sp)
8001248c:	f0078793          	add	a5,a5,-256 # e3ffff00 <__FLASH_segment_end__+0x637fff00>
80012490:	41f7d713          	sra	a4,a5,0x1f
80012494:	8b7d                	and	a4,a4,31
80012496:	97ba                	add	a5,a5,a4
80012498:	8795                	sra	a5,a5,0x5
8001249a:	ce3e                	sw	a5,28(sp)
    offset = (resource - sysctl_resource_linkable_start) % 32;
8001249c:	00815783          	lhu	a5,8(sp)
800124a0:	f0078713          	add	a4,a5,-256
800124a4:	41f75793          	sra	a5,a4,0x1f
800124a8:	83ed                	srl	a5,a5,0x1b
800124aa:	973e                	add	a4,a4,a5
800124ac:	8b7d                	and	a4,a4,31
800124ae:	40f707b3          	sub	a5,a4,a5
800124b2:	cc3e                	sw	a5,24(sp)
    switch (group) {
800124b4:	00b14783          	lbu	a5,11(sp)
800124b8:	c789                	beqz	a5,800124c2 <.L62>
800124ba:	4705                	li	a4,1
800124bc:	04e78f63          	beq	a5,a4,8001251a <.L63>
800124c0:	a84d                	j	80012572 <.L74>

800124c2 <.L62>:
        ptr->GROUP0[index].VALUE = (ptr->GROUP0[index].VALUE & ~(1UL << offset))
800124c2:	4732                	lw	a4,12(sp)
800124c4:	47f2                	lw	a5,28(sp)
800124c6:	08078793          	add	a5,a5,128
800124ca:	0792                	sll	a5,a5,0x4
800124cc:	97ba                	add	a5,a5,a4
800124ce:	4398                	lw	a4,0(a5)
800124d0:	47e2                	lw	a5,24(sp)
800124d2:	4685                	li	a3,1
800124d4:	00f697b3          	sll	a5,a3,a5
800124d8:	fff7c793          	not	a5,a5
800124dc:	8f7d                	and	a4,a4,a5
            | (enable ? (1UL << offset) : 0);
800124de:	00a14783          	lbu	a5,10(sp)
800124e2:	c791                	beqz	a5,800124ee <.L65>
800124e4:	47e2                	lw	a5,24(sp)
800124e6:	4685                	li	a3,1
800124e8:	00f697b3          	sll	a5,a3,a5
800124ec:	a011                	j	800124f0 <.L66>

800124ee <.L65>:
800124ee:	4781                	li	a5,0

800124f0 <.L66>:
800124f0:	8f5d                	or	a4,a4,a5
        ptr->GROUP0[index].VALUE = (ptr->GROUP0[index].VALUE & ~(1UL << offset))
800124f2:	46b2                	lw	a3,12(sp)
800124f4:	47f2                	lw	a5,28(sp)
800124f6:	08078793          	add	a5,a5,128
800124fa:	0792                	sll	a5,a5,0x4
800124fc:	97b6                	add	a5,a5,a3
800124fe:	c398                	sw	a4,0(a5)
        if (enable) {
80012500:	00a14783          	lbu	a5,10(sp)
80012504:	cbad                	beqz	a5,80012576 <.L75>
            while (sysctl_resource_target_is_busy(ptr, resource)) {
80012506:	0001                	nop

80012508 <.L68>:
80012508:	00815783          	lhu	a5,8(sp)
8001250c:	85be                	mv	a1,a5
8001250e:	4532                	lw	a0,12(sp)
80012510:	d2efc0ef          	jal	8000ea3e <sysctl_resource_target_is_busy>
80012514:	87aa                	mv	a5,a0
80012516:	fbed                	bnez	a5,80012508 <.L68>
        break;
80012518:	a8b9                	j	80012576 <.L75>

8001251a <.L63>:
        ptr->GROUP1[index].VALUE = (ptr->GROUP1[index].VALUE & ~(1UL << offset))
8001251a:	4732                	lw	a4,12(sp)
8001251c:	47f2                	lw	a5,28(sp)
8001251e:	08478793          	add	a5,a5,132
80012522:	0792                	sll	a5,a5,0x4
80012524:	97ba                	add	a5,a5,a4
80012526:	4398                	lw	a4,0(a5)
80012528:	47e2                	lw	a5,24(sp)
8001252a:	4685                	li	a3,1
8001252c:	00f697b3          	sll	a5,a3,a5
80012530:	fff7c793          	not	a5,a5
80012534:	8f7d                	and	a4,a4,a5
            | (enable ? (1UL << offset) : 0);
80012536:	00a14783          	lbu	a5,10(sp)
8001253a:	c791                	beqz	a5,80012546 <.L70>
8001253c:	47e2                	lw	a5,24(sp)
8001253e:	4685                	li	a3,1
80012540:	00f697b3          	sll	a5,a3,a5
80012544:	a011                	j	80012548 <.L71>

80012546 <.L70>:
80012546:	4781                	li	a5,0

80012548 <.L71>:
80012548:	8f5d                	or	a4,a4,a5
        ptr->GROUP1[index].VALUE = (ptr->GROUP1[index].VALUE & ~(1UL << offset))
8001254a:	46b2                	lw	a3,12(sp)
8001254c:	47f2                	lw	a5,28(sp)
8001254e:	08478793          	add	a5,a5,132
80012552:	0792                	sll	a5,a5,0x4
80012554:	97b6                	add	a5,a5,a3
80012556:	c398                	sw	a4,0(a5)
        if (enable) {
80012558:	00a14783          	lbu	a5,10(sp)
8001255c:	cf99                	beqz	a5,8001257a <.L76>
            while (sysctl_resource_target_is_busy(ptr, resource)) {
8001255e:	0001                	nop

80012560 <.L73>:
80012560:	00815783          	lhu	a5,8(sp)
80012564:	85be                	mv	a1,a5
80012566:	4532                	lw	a0,12(sp)
80012568:	cd6fc0ef          	jal	8000ea3e <sysctl_resource_target_is_busy>
8001256c:	87aa                	mv	a5,a0
8001256e:	fbed                	bnez	a5,80012560 <.L73>
        break;
80012570:	a029                	j	8001257a <.L76>

80012572 <.L74>:
        return status_invalid_argument;
80012572:	4789                	li	a5,2
80012574:	a029                	j	8001257e <.L61>

80012576 <.L75>:
        break;
80012576:	0001                	nop
80012578:	a011                	j	8001257c <.L69>

8001257a <.L76>:
        break;
8001257a:	0001                	nop

8001257c <.L69>:
    return status_success;
8001257c:	4781                	li	a5,0

8001257e <.L61>:
}
8001257e:	853e                	mv	a0,a5
80012580:	50b2                	lw	ra,44(sp)
80012582:	6145                	add	sp,sp,48
80012584:	8082                	ret

Disassembly of section .text.get_frequency_for_source:

80012586 <get_frequency_for_source>:
{
80012586:	7179                	add	sp,sp,-48
80012588:	d606                	sw	ra,44(sp)
8001258a:	87aa                	mv	a5,a0
8001258c:	00f107a3          	sb	a5,15(sp)
    uint32_t clk_freq = 0UL;
80012590:	ce02                	sw	zero,28(sp)
    uint32_t div = 1;
80012592:	4785                	li	a5,1
80012594:	cc3e                	sw	a5,24(sp)
    switch (source) {
80012596:	00f14783          	lbu	a5,15(sp)
8001259a:	471d                	li	a4,7
8001259c:	0cf76c63          	bltu	a4,a5,80012674 <.L45>
800125a0:	00279713          	sll	a4,a5,0x2
800125a4:	86018793          	add	a5,gp,-1952 # 8000d6e0 <.L47>
800125a8:	97ba                	add	a5,a5,a4
800125aa:	439c                	lw	a5,0(a5)
800125ac:	8782                	jr	a5

800125ae <.L54>:
        clk_freq = FREQ_PRESET1_OSC0_CLK0;
800125ae:	016e37b7          	lui	a5,0x16e3
800125b2:	60078793          	add	a5,a5,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
800125b6:	ce3e                	sw	a5,28(sp)
        break;
800125b8:	a0c1                	j	80012678 <.L55>

800125ba <.L53>:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 0U);
800125ba:	4581                	li	a1,0
800125bc:	f4100537          	lui	a0,0xf4100
800125c0:	0d9010ef          	jal	80013e98 <pllctl_get_pll_freq_in_hz>
800125c4:	ce2a                	sw	a0,28(sp)
        break;
800125c6:	a84d                	j	80012678 <.L55>

800125c8 <.L52>:
        div = pllctl_get_div(HPM_PLLCTL, 1, 0);
800125c8:	4601                	li	a2,0
800125ca:	4585                	li	a1,1
800125cc:	f4100537          	lui	a0,0xf4100
800125d0:	c25fc0ef          	jal	8000f1f4 <pllctl_get_div>
800125d4:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 1U) / div;
800125d6:	4585                	li	a1,1
800125d8:	f4100537          	lui	a0,0xf4100
800125dc:	0bd010ef          	jal	80013e98 <pllctl_get_pll_freq_in_hz>
800125e0:	872a                	mv	a4,a0
800125e2:	47e2                	lw	a5,24(sp)
800125e4:	02f757b3          	divu	a5,a4,a5
800125e8:	ce3e                	sw	a5,28(sp)
        break;
800125ea:	a079                	j	80012678 <.L55>

800125ec <.L51>:
        div = pllctl_get_div(HPM_PLLCTL, 1, 1);
800125ec:	4605                	li	a2,1
800125ee:	4585                	li	a1,1
800125f0:	f4100537          	lui	a0,0xf4100
800125f4:	c01fc0ef          	jal	8000f1f4 <pllctl_get_div>
800125f8:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 1U) / div;
800125fa:	4585                	li	a1,1
800125fc:	f4100537          	lui	a0,0xf4100
80012600:	099010ef          	jal	80013e98 <pllctl_get_pll_freq_in_hz>
80012604:	872a                	mv	a4,a0
80012606:	47e2                	lw	a5,24(sp)
80012608:	02f757b3          	divu	a5,a4,a5
8001260c:	ce3e                	sw	a5,28(sp)
        break;
8001260e:	a0ad                	j	80012678 <.L55>

80012610 <.L50>:
        div = pllctl_get_div(HPM_PLLCTL, 2, 0);
80012610:	4601                	li	a2,0
80012612:	4589                	li	a1,2
80012614:	f4100537          	lui	a0,0xf4100
80012618:	bddfc0ef          	jal	8000f1f4 <pllctl_get_div>
8001261c:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 2U) / div;
8001261e:	4589                	li	a1,2
80012620:	f4100537          	lui	a0,0xf4100
80012624:	075010ef          	jal	80013e98 <pllctl_get_pll_freq_in_hz>
80012628:	872a                	mv	a4,a0
8001262a:	47e2                	lw	a5,24(sp)
8001262c:	02f757b3          	divu	a5,a4,a5
80012630:	ce3e                	sw	a5,28(sp)
        break;
80012632:	a099                	j	80012678 <.L55>

80012634 <.L49>:
        div = pllctl_get_div(HPM_PLLCTL, 2, 1);
80012634:	4605                	li	a2,1
80012636:	4589                	li	a1,2
80012638:	f4100537          	lui	a0,0xf4100
8001263c:	bb9fc0ef          	jal	8000f1f4 <pllctl_get_div>
80012640:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 2U) / div;
80012642:	4589                	li	a1,2
80012644:	f4100537          	lui	a0,0xf4100
80012648:	051010ef          	jal	80013e98 <pllctl_get_pll_freq_in_hz>
8001264c:	872a                	mv	a4,a0
8001264e:	47e2                	lw	a5,24(sp)
80012650:	02f757b3          	divu	a5,a4,a5
80012654:	ce3e                	sw	a5,28(sp)
        break;
80012656:	a00d                	j	80012678 <.L55>

80012658 <.L48>:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 3U);
80012658:	458d                	li	a1,3
8001265a:	f4100537          	lui	a0,0xf4100
8001265e:	03b010ef          	jal	80013e98 <pllctl_get_pll_freq_in_hz>
80012662:	ce2a                	sw	a0,28(sp)
        break;
80012664:	a811                	j	80012678 <.L55>

80012666 <.L46>:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 4U);
80012666:	4591                	li	a1,4
80012668:	f4100537          	lui	a0,0xf4100
8001266c:	02d010ef          	jal	80013e98 <pllctl_get_pll_freq_in_hz>
80012670:	ce2a                	sw	a0,28(sp)
        break;
80012672:	a019                	j	80012678 <.L55>

80012674 <.L45>:
        clk_freq = 0UL;
80012674:	ce02                	sw	zero,28(sp)
        break;
80012676:	0001                	nop

80012678 <.L55>:
    return clk_freq;
80012678:	47f2                	lw	a5,28(sp)
}
8001267a:	853e                	mv	a0,a5
8001267c:	50b2                	lw	ra,44(sp)
8001267e:	6145                	add	sp,sp,48
80012680:	8082                	ret

Disassembly of section .text.get_frequency_for_i2s_or_adc:

80012682 <get_frequency_for_i2s_or_adc>:
{
80012682:	7139                	add	sp,sp,-64
80012684:	de06                	sw	ra,60(sp)
80012686:	c62a                	sw	a0,12(sp)
80012688:	c42e                	sw	a1,8(sp)
    uint32_t clk_freq = 0UL;
8001268a:	d602                	sw	zero,44(sp)
    bool is_mux_valid = false;
8001268c:	020105a3          	sb	zero,43(sp)
    clock_node_t node = clock_node_end;
80012690:	04b00793          	li	a5,75
80012694:	02f10523          	sb	a5,42(sp)
    if (clk_src_type == CLK_SRC_GROUP_ADC) {
80012698:	4732                	lw	a4,12(sp)
8001269a:	4785                	li	a5,1
8001269c:	04f71563          	bne	a4,a5,800126e6 <.L61>

800126a0 <.LBB7>:
        uint32_t adc_index = instance;
800126a0:	47a2                	lw	a5,8(sp)
800126a2:	ce3e                	sw	a5,28(sp)
        if (adc_index < ADC_INSTANCE_NUM) {
800126a4:	4772                	lw	a4,28(sp)
800126a6:	478d                	li	a5,3
800126a8:	06e7ef63          	bltu	a5,a4,80012726 <.L62>

800126ac <.LBB8>:
            uint32_t mux_in_reg = SYSCTL_ADCCLK_MUX_GET(HPM_SYSCTL->ADCCLK[adc_index]);
800126ac:	f4000737          	lui	a4,0xf4000
800126b0:	47f2                	lw	a5,28(sp)
800126b2:	70078793          	add	a5,a5,1792
800126b6:	078a                	sll	a5,a5,0x2
800126b8:	97ba                	add	a5,a5,a4
800126ba:	439c                	lw	a5,0(a5)
800126bc:	83a1                	srl	a5,a5,0x8
800126be:	8b9d                	and	a5,a5,7
800126c0:	cc3e                	sw	a5,24(sp)
            if (mux_in_reg < ARRAY_SIZE(s_adc_clk_mux_node)) {
800126c2:	4762                	lw	a4,24(sp)
800126c4:	478d                	li	a5,3
800126c6:	06e7e063          	bltu	a5,a4,80012726 <.L62>
                node = s_adc_clk_mux_node[mux_in_reg];
800126ca:	8000d7b7          	lui	a5,0x8000d
800126ce:	69478713          	add	a4,a5,1684 # 8000d694 <s_adc_clk_mux_node>
800126d2:	47e2                	lw	a5,24(sp)
800126d4:	97ba                	add	a5,a5,a4
800126d6:	0007c783          	lbu	a5,0(a5)
800126da:	02f10523          	sb	a5,42(sp)
                is_mux_valid = true;
800126de:	4785                	li	a5,1
800126e0:	02f105a3          	sb	a5,43(sp)
800126e4:	a089                	j	80012726 <.L62>

800126e6 <.L61>:
        uint32_t i2s_index = instance;
800126e6:	47a2                	lw	a5,8(sp)
800126e8:	d23e                	sw	a5,36(sp)
        if (i2s_index < I2S_INSTANCE_NUM) {
800126ea:	5712                	lw	a4,36(sp)
800126ec:	478d                	li	a5,3
800126ee:	02e7ec63          	bltu	a5,a4,80012726 <.L62>

800126f2 <.LBB10>:
            uint32_t mux_in_reg = SYSCTL_I2SCLK_MUX_GET(HPM_SYSCTL->I2SCLK[i2s_index]);
800126f2:	f4000737          	lui	a4,0xf4000
800126f6:	5792                	lw	a5,36(sp)
800126f8:	70478793          	add	a5,a5,1796
800126fc:	078a                	sll	a5,a5,0x2
800126fe:	97ba                	add	a5,a5,a4
80012700:	439c                	lw	a5,0(a5)
80012702:	83a1                	srl	a5,a5,0x8
80012704:	8b9d                	and	a5,a5,7
80012706:	d03e                	sw	a5,32(sp)
            if (mux_in_reg < ARRAY_SIZE(s_i2s_clk_mux_node)) {
80012708:	5702                	lw	a4,32(sp)
8001270a:	478d                	li	a5,3
8001270c:	00e7ed63          	bltu	a5,a4,80012726 <.L62>
                node = s_i2s_clk_mux_node[mux_in_reg];
80012710:	81818713          	add	a4,gp,-2024 # 8000d698 <s_i2s_clk_mux_node>
80012714:	5782                	lw	a5,32(sp)
80012716:	97ba                	add	a5,a5,a4
80012718:	0007c783          	lbu	a5,0(a5)
8001271c:	02f10523          	sb	a5,42(sp)
                is_mux_valid = true;
80012720:	4785                	li	a5,1
80012722:	02f105a3          	sb	a5,43(sp)

80012726 <.L62>:
    if (is_mux_valid) {
80012726:	02b14783          	lbu	a5,43(sp)
8001272a:	c38d                	beqz	a5,8001274c <.L63>
        if (node == clock_node_ahb0) {
8001272c:	02a14703          	lbu	a4,42(sp)
80012730:	479d                	li	a5,7
80012732:	00f71763          	bne	a4,a5,80012740 <.L64>
            clk_freq = get_frequency_for_ip_in_common_group(clock_node_ahb0);
80012736:	451d                	li	a0,7
80012738:	bebfc0ef          	jal	8000f322 <get_frequency_for_ip_in_common_group>
8001273c:	d62a                	sw	a0,44(sp)
8001273e:	a039                	j	8001274c <.L63>

80012740 <.L64>:
            clk_freq = get_frequency_for_ip_in_common_group(node);
80012740:	02a14783          	lbu	a5,42(sp)
80012744:	853e                	mv	a0,a5
80012746:	bddfc0ef          	jal	8000f322 <get_frequency_for_ip_in_common_group>
8001274a:	d62a                	sw	a0,44(sp)

8001274c <.L63>:
    return clk_freq;
8001274c:	57b2                	lw	a5,44(sp)
}
8001274e:	853e                	mv	a0,a5
80012750:	50f2                	lw	ra,60(sp)
80012752:	6121                	add	sp,sp,64
80012754:	8082                	ret

Disassembly of section .text.get_frequency_for_wdg:

80012756 <get_frequency_for_wdg>:
{
80012756:	7179                	add	sp,sp,-48
80012758:	d606                	sw	ra,44(sp)
8001275a:	c62a                	sw	a0,12(sp)
    if (WDG_CTRL_CLKSEL_GET(s_wdgs[instance]->CTRL) == 0) {
8001275c:	81c18713          	add	a4,gp,-2020 # 8000d69c <s_wdgs>
80012760:	47b2                	lw	a5,12(sp)
80012762:	078a                	sll	a5,a5,0x2
80012764:	97ba                	add	a5,a5,a4
80012766:	439c                	lw	a5,0(a5)
80012768:	4b9c                	lw	a5,16(a5)
8001276a:	8b89                	and	a5,a5,2
8001276c:	e791                	bnez	a5,80012778 <.L67>
        freq_in_hz = get_frequency_for_ip_in_common_group(clock_node_ahb0);
8001276e:	451d                	li	a0,7
80012770:	bb3fc0ef          	jal	8000f322 <get_frequency_for_ip_in_common_group>
80012774:	ce2a                	sw	a0,28(sp)
80012776:	a019                	j	8001277c <.L68>

80012778 <.L67>:
        freq_in_hz = FREQ_32KHz;
80012778:	67a1                	lui	a5,0x8
8001277a:	ce3e                	sw	a5,28(sp)

8001277c <.L68>:
    return freq_in_hz;
8001277c:	47f2                	lw	a5,28(sp)
}
8001277e:	853e                	mv	a0,a5
80012780:	50b2                	lw	ra,44(sp)
80012782:	6145                	add	sp,sp,48
80012784:	8082                	ret

Disassembly of section .text.get_frequency_for_pwdg:

80012786 <get_frequency_for_pwdg>:
{
80012786:	1141                	add	sp,sp,-16
    if (WDG_CTRL_CLKSEL_GET(HPM_PWDG->CTRL) == 0) {
80012788:	f40e87b7          	lui	a5,0xf40e8
8001278c:	4b9c                	lw	a5,16(a5)
8001278e:	8b89                	and	a5,a5,2
80012790:	e799                	bnez	a5,8001279e <.L71>
        freq_in_hz = FREQ_PRESET1_OSC0_CLK0;
80012792:	016e37b7          	lui	a5,0x16e3
80012796:	60078793          	add	a5,a5,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
8001279a:	c63e                	sw	a5,12(sp)
8001279c:	a019                	j	800127a2 <.L72>

8001279e <.L71>:
        freq_in_hz = FREQ_32KHz;
8001279e:	67a1                	lui	a5,0x8
800127a0:	c63e                	sw	a5,12(sp)

800127a2 <.L72>:
    return freq_in_hz;
800127a2:	47b2                	lw	a5,12(sp)
}
800127a4:	853e                	mv	a0,a5
800127a6:	0141                	add	sp,sp,16
800127a8:	8082                	ret

Disassembly of section .text.clock_connect_group_to_cpu:

800127aa <clock_connect_group_to_cpu>:
{
800127aa:	1141                	add	sp,sp,-16
800127ac:	c62a                	sw	a0,12(sp)
800127ae:	c42e                	sw	a1,8(sp)
    if (cpu < 2U) {
800127b0:	4722                	lw	a4,8(sp)
800127b2:	4785                	li	a5,1
800127b4:	00e7ee63          	bltu	a5,a4,800127d0 <.L183>
        HPM_SYSCTL->AFFILIATE[cpu].SET = (1UL << group);
800127b8:	f40006b7          	lui	a3,0xf4000
800127bc:	47b2                	lw	a5,12(sp)
800127be:	4705                	li	a4,1
800127c0:	00f71733          	sll	a4,a4,a5
800127c4:	47a2                	lw	a5,8(sp)
800127c6:	09078793          	add	a5,a5,144 # 8090 <__AHB_SRAM_segment_size__+0x90>
800127ca:	0792                	sll	a5,a5,0x4
800127cc:	97b6                	add	a5,a5,a3
800127ce:	c3d8                	sw	a4,4(a5)

800127d0 <.L183>:
}
800127d0:	0001                	nop
800127d2:	0141                	add	sp,sp,16
800127d4:	8082                	ret

Disassembly of section .text.l1c_dc_invalidate_all:

800127d6 <l1c_dc_invalidate_all>:
{
800127d6:	1141                	add	sp,sp,-16
800127d8:	47dd                	li	a5,23
800127da:	00f107a3          	sb	a5,15(sp)

800127de <.LBB68>:
    write_csr(CSR_MCCTLCOMMAND, cmd);
800127de:	00f14783          	lbu	a5,15(sp)
800127e2:	7cc79073          	csrw	0x7cc,a5
}
800127e6:	0001                	nop

800127e8 <.LBE68>:
}
800127e8:	0001                	nop
800127ea:	0141                	add	sp,sp,16
800127ec:	8082                	ret

Disassembly of section .text.init_uart_pins:

800127ee <init_uart_pins>:
 */

#include "board.h"

void init_uart_pins(UART_Type *ptr)
{
800127ee:	1141                	add	sp,sp,-16
800127f0:	c62a                	sw	a0,12(sp)
    if (ptr == HPM_UART0) {
800127f2:	4732                	lw	a4,12(sp)
800127f4:	f00407b7          	lui	a5,0xf0040
800127f8:	02f71f63          	bne	a4,a5,80012836 <.L4>
        HPM_IOC->PAD[IOC_PAD_PY07].FUNC_CTL = IOC_PY07_FUNC_CTL_UART0_RXD;
800127fc:	f4040737          	lui	a4,0xf4040
80012800:	6785                	lui	a5,0x1
80012802:	97ba                	add	a5,a5,a4
80012804:	4709                	li	a4,2
80012806:	e2e7ac23          	sw	a4,-456(a5) # e38 <__NOR_CFG_OPTION_segment_size__+0x238>
        HPM_IOC->PAD[IOC_PAD_PY06].FUNC_CTL = IOC_PY06_FUNC_CTL_UART0_TXD;
8001280a:	f4040737          	lui	a4,0xf4040
8001280e:	6785                	lui	a5,0x1
80012810:	97ba                	add	a5,a5,a4
80012812:	4709                	li	a4,2
80012814:	e2e7a823          	sw	a4,-464(a5) # e30 <__NOR_CFG_OPTION_segment_size__+0x230>
        /* PY port IO needs to configure PIOC as well */
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_SOC_PY_07;
80012818:	f40d8737          	lui	a4,0xf40d8
8001281c:	6785                	lui	a5,0x1
8001281e:	97ba                	add	a5,a5,a4
80012820:	470d                	li	a4,3
80012822:	e2e7ac23          	sw	a4,-456(a5) # e38 <__NOR_CFG_OPTION_segment_size__+0x238>
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_SOC_PY_06;
80012826:	f40d8737          	lui	a4,0xf40d8
8001282a:	6785                	lui	a5,0x1
8001282c:	97ba                	add	a5,a5,a4
8001282e:	470d                	li	a4,3
80012830:	e2e7a823          	sw	a4,-464(a5) # e30 <__NOR_CFG_OPTION_segment_size__+0x230>
        HPM_BIOC->PAD[IOC_PAD_PZ11].FUNC_CTL = BIOC_PZ11_FUNC_CTL_SOC_PZ_11;
    } else if (ptr == HPM_PUART) {
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_PUART_RXD;
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_PUART_TXD;
    }
}
80012834:	a8c5                	j	80012924 <.L10>

80012836 <.L4>:
    } else if (ptr == HPM_UART6) {
80012836:	4732                	lw	a4,12(sp)
80012838:	f00587b7          	lui	a5,0xf0058
8001283c:	00f71d63          	bne	a4,a5,80012856 <.L6>
        HPM_IOC->PAD[IOC_PAD_PE27].FUNC_CTL = IOC_PE27_FUNC_CTL_UART6_RXD;
80012840:	f40407b7          	lui	a5,0xf4040
80012844:	4709                	li	a4,2
80012846:	4ce7ac23          	sw	a4,1240(a5) # f40404d8 <__AHB_SRAM_segment_end__+0x3d384d8>
        HPM_IOC->PAD[IOC_PAD_PE28].FUNC_CTL = IOC_PE28_FUNC_CTL_UART6_TXD;
8001284a:	f40407b7          	lui	a5,0xf4040
8001284e:	4709                	li	a4,2
80012850:	4ee7a023          	sw	a4,1248(a5) # f40404e0 <__AHB_SRAM_segment_end__+0x3d384e0>
}
80012854:	a8c1                	j	80012924 <.L10>

80012856 <.L6>:
    } else if (ptr == HPM_UART7) {
80012856:	4732                	lw	a4,12(sp)
80012858:	f005c7b7          	lui	a5,0xf005c
8001285c:	00f71d63          	bne	a4,a5,80012876 <.L7>
        HPM_IOC->PAD[IOC_PAD_PC02].FUNC_CTL = IOC_PC02_FUNC_CTL_UART7_RXD;
80012860:	f40407b7          	lui	a5,0xf4040
80012864:	4709                	li	a4,2
80012866:	20e7a823          	sw	a4,528(a5) # f4040210 <__AHB_SRAM_segment_end__+0x3d38210>
        HPM_IOC->PAD[IOC_PAD_PC03].FUNC_CTL = IOC_PC03_FUNC_CTL_UART7_TXD;
8001286a:	f40407b7          	lui	a5,0xf4040
8001286e:	4709                	li	a4,2
80012870:	20e7ac23          	sw	a4,536(a5) # f4040218 <__AHB_SRAM_segment_end__+0x3d38218>
}
80012874:	a845                	j	80012924 <.L10>

80012876 <.L7>:
    } else if (ptr == HPM_UART13) {
80012876:	4732                	lw	a4,12(sp)
80012878:	f00747b7          	lui	a5,0xf0074
8001287c:	02f71f63          	bne	a4,a5,800128ba <.L8>
        HPM_IOC->PAD[IOC_PAD_PZ08].FUNC_CTL = IOC_PZ08_FUNC_CTL_UART13_RXD;
80012880:	f4040737          	lui	a4,0xf4040
80012884:	6785                	lui	a5,0x1
80012886:	97ba                	add	a5,a5,a4
80012888:	4709                	li	a4,2
8001288a:	f4e7a023          	sw	a4,-192(a5) # f40 <__NOR_CFG_OPTION_segment_size__+0x340>
        HPM_IOC->PAD[IOC_PAD_PZ09].FUNC_CTL = IOC_PZ09_FUNC_CTL_UART13_TXD;
8001288e:	f4040737          	lui	a4,0xf4040
80012892:	6785                	lui	a5,0x1
80012894:	97ba                	add	a5,a5,a4
80012896:	4709                	li	a4,2
80012898:	f4e7a423          	sw	a4,-184(a5) # f48 <__NOR_CFG_OPTION_segment_size__+0x348>
        HPM_BIOC->PAD[IOC_PAD_PZ08].FUNC_CTL = BIOC_PZ08_FUNC_CTL_SOC_PZ_08;
8001289c:	f5010737          	lui	a4,0xf5010
800128a0:	6785                	lui	a5,0x1
800128a2:	97ba                	add	a5,a5,a4
800128a4:	470d                	li	a4,3
800128a6:	f4e7a023          	sw	a4,-192(a5) # f40 <__NOR_CFG_OPTION_segment_size__+0x340>
        HPM_BIOC->PAD[IOC_PAD_PZ09].FUNC_CTL = BIOC_PZ09_FUNC_CTL_SOC_PZ_09;
800128aa:	f5010737          	lui	a4,0xf5010
800128ae:	6785                	lui	a5,0x1
800128b0:	97ba                	add	a5,a5,a4
800128b2:	470d                	li	a4,3
800128b4:	f4e7a423          	sw	a4,-184(a5) # f48 <__NOR_CFG_OPTION_segment_size__+0x348>
}
800128b8:	a0b5                	j	80012924 <.L10>

800128ba <.L8>:
    } else if (ptr == HPM_UART14) {
800128ba:	4732                	lw	a4,12(sp)
800128bc:	f00787b7          	lui	a5,0xf0078
800128c0:	02f71f63          	bne	a4,a5,800128fe <.L9>
        HPM_IOC->PAD[IOC_PAD_PZ10].FUNC_CTL = IOC_PZ10_FUNC_CTL_UART14_RXD;
800128c4:	f4040737          	lui	a4,0xf4040
800128c8:	6785                	lui	a5,0x1
800128ca:	97ba                	add	a5,a5,a4
800128cc:	4709                	li	a4,2
800128ce:	f4e7a823          	sw	a4,-176(a5) # f50 <__NOR_CFG_OPTION_segment_size__+0x350>
        HPM_IOC->PAD[IOC_PAD_PZ11].FUNC_CTL = IOC_PZ11_FUNC_CTL_UART14_TXD;
800128d2:	f4040737          	lui	a4,0xf4040
800128d6:	6785                	lui	a5,0x1
800128d8:	97ba                	add	a5,a5,a4
800128da:	4709                	li	a4,2
800128dc:	f4e7ac23          	sw	a4,-168(a5) # f58 <__NOR_CFG_OPTION_segment_size__+0x358>
        HPM_BIOC->PAD[IOC_PAD_PZ10].FUNC_CTL = BIOC_PZ10_FUNC_CTL_SOC_PZ_10;
800128e0:	f5010737          	lui	a4,0xf5010
800128e4:	6785                	lui	a5,0x1
800128e6:	97ba                	add	a5,a5,a4
800128e8:	470d                	li	a4,3
800128ea:	f4e7a823          	sw	a4,-176(a5) # f50 <__NOR_CFG_OPTION_segment_size__+0x350>
        HPM_BIOC->PAD[IOC_PAD_PZ11].FUNC_CTL = BIOC_PZ11_FUNC_CTL_SOC_PZ_11;
800128ee:	f5010737          	lui	a4,0xf5010
800128f2:	6785                	lui	a5,0x1
800128f4:	97ba                	add	a5,a5,a4
800128f6:	470d                	li	a4,3
800128f8:	f4e7ac23          	sw	a4,-168(a5) # f58 <__NOR_CFG_OPTION_segment_size__+0x358>
}
800128fc:	a025                	j	80012924 <.L10>

800128fe <.L9>:
    } else if (ptr == HPM_PUART) {
800128fe:	4732                	lw	a4,12(sp)
80012900:	f40e47b7          	lui	a5,0xf40e4
80012904:	02f71063          	bne	a4,a5,80012924 <.L10>
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_PUART_RXD;
80012908:	f40d8737          	lui	a4,0xf40d8
8001290c:	6785                	lui	a5,0x1
8001290e:	97ba                	add	a5,a5,a4
80012910:	4705                	li	a4,1
80012912:	e2e7ac23          	sw	a4,-456(a5) # e38 <__NOR_CFG_OPTION_segment_size__+0x238>
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_PUART_TXD;
80012916:	f40d8737          	lui	a4,0xf40d8
8001291a:	6785                	lui	a5,0x1
8001291c:	97ba                	add	a5,a5,a4
8001291e:	4705                	li	a4,1
80012920:	e2e7a823          	sw	a4,-464(a5) # e30 <__NOR_CFG_OPTION_segment_size__+0x230>

80012924 <.L10>:
}
80012924:	0001                	nop
80012926:	0141                	add	sp,sp,16
80012928:	8082                	ret

Disassembly of section .text.init_femc_pins:

8001292a <init_femc_pins>:
        }
    }
}
void init_femc_pins(void)
{
    HPM_IOC->PAD[IOC_PAD_PC01].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001292a:	f40407b7          	lui	a5,0xf4040
8001292e:	4731                	li	a4,12
80012930:	20e7a423          	sw	a4,520(a5) # f4040208 <__AHB_SRAM_segment_end__+0x3d38208>
    HPM_IOC->PAD[IOC_PAD_PC00].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012934:	f40407b7          	lui	a5,0xf4040
80012938:	4731                	li	a4,12
8001293a:	20e7a023          	sw	a4,512(a5) # f4040200 <__AHB_SRAM_segment_end__+0x3d38200>
    HPM_IOC->PAD[IOC_PAD_PB31].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001293e:	f40407b7          	lui	a5,0xf4040
80012942:	4731                	li	a4,12
80012944:	1ee7ac23          	sw	a4,504(a5) # f40401f8 <__AHB_SRAM_segment_end__+0x3d381f8>
    HPM_IOC->PAD[IOC_PAD_PB30].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012948:	f40407b7          	lui	a5,0xf4040
8001294c:	4731                	li	a4,12
8001294e:	1ee7a823          	sw	a4,496(a5) # f40401f0 <__AHB_SRAM_segment_end__+0x3d381f0>
    HPM_IOC->PAD[IOC_PAD_PB29].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012952:	f40407b7          	lui	a5,0xf4040
80012956:	4731                	li	a4,12
80012958:	1ee7a423          	sw	a4,488(a5) # f40401e8 <__AHB_SRAM_segment_end__+0x3d381e8>
    HPM_IOC->PAD[IOC_PAD_PB28].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001295c:	f40407b7          	lui	a5,0xf4040
80012960:	4731                	li	a4,12
80012962:	1ee7a023          	sw	a4,480(a5) # f40401e0 <__AHB_SRAM_segment_end__+0x3d381e0>
    HPM_IOC->PAD[IOC_PAD_PB27].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012966:	f40407b7          	lui	a5,0xf4040
8001296a:	4731                	li	a4,12
8001296c:	1ce7ac23          	sw	a4,472(a5) # f40401d8 <__AHB_SRAM_segment_end__+0x3d381d8>
    HPM_IOC->PAD[IOC_PAD_PB26].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012970:	f40407b7          	lui	a5,0xf4040
80012974:	4731                	li	a4,12
80012976:	1ce7a823          	sw	a4,464(a5) # f40401d0 <__AHB_SRAM_segment_end__+0x3d381d0>
    HPM_IOC->PAD[IOC_PAD_PB25].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001297a:	f40407b7          	lui	a5,0xf4040
8001297e:	4731                	li	a4,12
80012980:	1ce7a423          	sw	a4,456(a5) # f40401c8 <__AHB_SRAM_segment_end__+0x3d381c8>
    HPM_IOC->PAD[IOC_PAD_PB24].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012984:	f40407b7          	lui	a5,0xf4040
80012988:	4731                	li	a4,12
8001298a:	1ce7a023          	sw	a4,448(a5) # f40401c0 <__AHB_SRAM_segment_end__+0x3d381c0>
    HPM_IOC->PAD[IOC_PAD_PB23].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001298e:	f40407b7          	lui	a5,0xf4040
80012992:	4731                	li	a4,12
80012994:	1ae7ac23          	sw	a4,440(a5) # f40401b8 <__AHB_SRAM_segment_end__+0x3d381b8>
    HPM_IOC->PAD[IOC_PAD_PB22].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012998:	f40407b7          	lui	a5,0xf4040
8001299c:	4731                	li	a4,12
8001299e:	1ae7a823          	sw	a4,432(a5) # f40401b0 <__AHB_SRAM_segment_end__+0x3d381b0>
    HPM_IOC->PAD[IOC_PAD_PB21].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800129a2:	f40407b7          	lui	a5,0xf4040
800129a6:	4731                	li	a4,12
800129a8:	1ae7a423          	sw	a4,424(a5) # f40401a8 <__AHB_SRAM_segment_end__+0x3d381a8>
    HPM_IOC->PAD[IOC_PAD_PB20].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800129ac:	f40407b7          	lui	a5,0xf4040
800129b0:	4731                	li	a4,12
800129b2:	1ae7a023          	sw	a4,416(a5) # f40401a0 <__AHB_SRAM_segment_end__+0x3d381a0>
    HPM_IOC->PAD[IOC_PAD_PB19].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800129b6:	f40407b7          	lui	a5,0xf4040
800129ba:	4731                	li	a4,12
800129bc:	18e7ac23          	sw	a4,408(a5) # f4040198 <__AHB_SRAM_segment_end__+0x3d38198>
    HPM_IOC->PAD[IOC_PAD_PB18].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800129c0:	f40407b7          	lui	a5,0xf4040
800129c4:	4731                	li	a4,12
800129c6:	18e7a823          	sw	a4,400(a5) # f4040190 <__AHB_SRAM_segment_end__+0x3d38190>

    HPM_IOC->PAD[IOC_PAD_PD13].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800129ca:	f40407b7          	lui	a5,0xf4040
800129ce:	4731                	li	a4,12
800129d0:	36e7a423          	sw	a4,872(a5) # f4040368 <__AHB_SRAM_segment_end__+0x3d38368>
    HPM_IOC->PAD[IOC_PAD_PD12].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800129d4:	f40407b7          	lui	a5,0xf4040
800129d8:	4731                	li	a4,12
800129da:	36e7a023          	sw	a4,864(a5) # f4040360 <__AHB_SRAM_segment_end__+0x3d38360>
    HPM_IOC->PAD[IOC_PAD_PD10].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800129de:	f40407b7          	lui	a5,0xf4040
800129e2:	4731                	li	a4,12
800129e4:	34e7a823          	sw	a4,848(a5) # f4040350 <__AHB_SRAM_segment_end__+0x3d38350>
    HPM_IOC->PAD[IOC_PAD_PD09].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800129e8:	f40407b7          	lui	a5,0xf4040
800129ec:	4731                	li	a4,12
800129ee:	34e7a423          	sw	a4,840(a5) # f4040348 <__AHB_SRAM_segment_end__+0x3d38348>
    HPM_IOC->PAD[IOC_PAD_PD08].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800129f2:	f40407b7          	lui	a5,0xf4040
800129f6:	4731                	li	a4,12
800129f8:	34e7a023          	sw	a4,832(a5) # f4040340 <__AHB_SRAM_segment_end__+0x3d38340>
    HPM_IOC->PAD[IOC_PAD_PD07].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800129fc:	f40407b7          	lui	a5,0xf4040
80012a00:	4731                	li	a4,12
80012a02:	32e7ac23          	sw	a4,824(a5) # f4040338 <__AHB_SRAM_segment_end__+0x3d38338>
    HPM_IOC->PAD[IOC_PAD_PD06].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a06:	f40407b7          	lui	a5,0xf4040
80012a0a:	4731                	li	a4,12
80012a0c:	32e7a823          	sw	a4,816(a5) # f4040330 <__AHB_SRAM_segment_end__+0x3d38330>
    HPM_IOC->PAD[IOC_PAD_PD05].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a10:	f40407b7          	lui	a5,0xf4040
80012a14:	4731                	li	a4,12
80012a16:	32e7a423          	sw	a4,808(a5) # f4040328 <__AHB_SRAM_segment_end__+0x3d38328>
    HPM_IOC->PAD[IOC_PAD_PD04].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a1a:	f40407b7          	lui	a5,0xf4040
80012a1e:	4731                	li	a4,12
80012a20:	32e7a023          	sw	a4,800(a5) # f4040320 <__AHB_SRAM_segment_end__+0x3d38320>
    HPM_IOC->PAD[IOC_PAD_PD03].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a24:	f40407b7          	lui	a5,0xf4040
80012a28:	4731                	li	a4,12
80012a2a:	30e7ac23          	sw	a4,792(a5) # f4040318 <__AHB_SRAM_segment_end__+0x3d38318>
    HPM_IOC->PAD[IOC_PAD_PD02].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a2e:	f40407b7          	lui	a5,0xf4040
80012a32:	4731                	li	a4,12
80012a34:	30e7a823          	sw	a4,784(a5) # f4040310 <__AHB_SRAM_segment_end__+0x3d38310>
    HPM_IOC->PAD[IOC_PAD_PD01].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a38:	f40407b7          	lui	a5,0xf4040
80012a3c:	4731                	li	a4,12
80012a3e:	30e7a423          	sw	a4,776(a5) # f4040308 <__AHB_SRAM_segment_end__+0x3d38308>
    HPM_IOC->PAD[IOC_PAD_PD00].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a42:	f40407b7          	lui	a5,0xf4040
80012a46:	4731                	li	a4,12
80012a48:	30e7a023          	sw	a4,768(a5) # f4040300 <__AHB_SRAM_segment_end__+0x3d38300>
    HPM_IOC->PAD[IOC_PAD_PC29].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a4c:	f40407b7          	lui	a5,0xf4040
80012a50:	4731                	li	a4,12
80012a52:	2ee7a423          	sw	a4,744(a5) # f40402e8 <__AHB_SRAM_segment_end__+0x3d382e8>
    HPM_IOC->PAD[IOC_PAD_PC28].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a56:	f40407b7          	lui	a5,0xf4040
80012a5a:	4731                	li	a4,12
80012a5c:	2ee7a023          	sw	a4,736(a5) # f40402e0 <__AHB_SRAM_segment_end__+0x3d382e0>
    HPM_IOC->PAD[IOC_PAD_PC27].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a60:	f40407b7          	lui	a5,0xf4040
80012a64:	4731                	li	a4,12
80012a66:	2ce7ac23          	sw	a4,728(a5) # f40402d8 <__AHB_SRAM_segment_end__+0x3d382d8>

    HPM_IOC->PAD[IOC_PAD_PC21].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #WE */
80012a6a:	f40407b7          	lui	a5,0xf4040
80012a6e:	4731                	li	a4,12
80012a70:	2ae7a423          	sw	a4,680(a5) # f40402a8 <__AHB_SRAM_segment_end__+0x3d382a8>
    HPM_IOC->PAD[IOC_PAD_PC17].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a74:	f40407b7          	lui	a5,0xf4040
80012a78:	4731                	li	a4,12
80012a7a:	28e7a423          	sw	a4,648(a5) # f4040288 <__AHB_SRAM_segment_end__+0x3d38288>
    HPM_IOC->PAD[IOC_PAD_PC15].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a7e:	f40407b7          	lui	a5,0xf4040
80012a82:	4731                	li	a4,12
80012a84:	26e7ac23          	sw	a4,632(a5) # f4040278 <__AHB_SRAM_segment_end__+0x3d38278>
    HPM_IOC->PAD[IOC_PAD_PC12].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a88:	f40407b7          	lui	a5,0xf4040
80012a8c:	4731                	li	a4,12
80012a8e:	26e7a023          	sw	a4,608(a5) # f4040260 <__AHB_SRAM_segment_end__+0x3d38260>
    HPM_IOC->PAD[IOC_PAD_PC11].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a92:	f40407b7          	lui	a5,0xf4040
80012a96:	4731                	li	a4,12
80012a98:	24e7ac23          	sw	a4,600(a5) # f4040258 <__AHB_SRAM_segment_end__+0x3d38258>
    HPM_IOC->PAD[IOC_PAD_PC10].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012a9c:	f40407b7          	lui	a5,0xf4040
80012aa0:	4731                	li	a4,12
80012aa2:	24e7a823          	sw	a4,592(a5) # f4040250 <__AHB_SRAM_segment_end__+0x3d38250>
    HPM_IOC->PAD[IOC_PAD_PC09].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012aa6:	f40407b7          	lui	a5,0xf4040
80012aaa:	4731                	li	a4,12
80012aac:	24e7a423          	sw	a4,584(a5) # f4040248 <__AHB_SRAM_segment_end__+0x3d38248>
    HPM_IOC->PAD[IOC_PAD_PC08].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012ab0:	f40407b7          	lui	a5,0xf4040
80012ab4:	4731                	li	a4,12
80012ab6:	24e7a023          	sw	a4,576(a5) # f4040240 <__AHB_SRAM_segment_end__+0x3d38240>
    HPM_IOC->PAD[IOC_PAD_PC07].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012aba:	f40407b7          	lui	a5,0xf4040
80012abe:	4731                	li	a4,12
80012ac0:	22e7ac23          	sw	a4,568(a5) # f4040238 <__AHB_SRAM_segment_end__+0x3d38238>
    HPM_IOC->PAD[IOC_PAD_PC06].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012ac4:	f40407b7          	lui	a5,0xf4040
80012ac8:	4731                	li	a4,12
80012aca:	22e7a823          	sw	a4,560(a5) # f4040230 <__AHB_SRAM_segment_end__+0x3d38230>
    HPM_IOC->PAD[IOC_PAD_PC05].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012ace:	f40407b7          	lui	a5,0xf4040
80012ad2:	4731                	li	a4,12
80012ad4:	22e7a423          	sw	a4,552(a5) # f4040228 <__AHB_SRAM_segment_end__+0x3d38228>
    HPM_IOC->PAD[IOC_PAD_PC04].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012ad8:	f40407b7          	lui	a5,0xf4040
80012adc:	4731                	li	a4,12
80012ade:	22e7a023          	sw	a4,544(a5) # f4040220 <__AHB_SRAM_segment_end__+0x3d38220>

    HPM_IOC->PAD[IOC_PAD_PC14].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #ADV */
80012ae2:	f40407b7          	lui	a5,0xf4040
80012ae6:	4731                	li	a4,12
80012ae8:	26e7a823          	sw	a4,624(a5) # f4040270 <__AHB_SRAM_segment_end__+0x3d38270>
    HPM_IOC->PAD[IOC_PAD_PC13].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012aec:	f40407b7          	lui	a5,0xf4040
80012af0:	4731                	li	a4,12
80012af2:	26e7a423          	sw	a4,616(a5) # f4040268 <__AHB_SRAM_segment_end__+0x3d38268>
    HPM_IOC->PAD[IOC_PAD_PC16].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12) | IOC_PAD_FUNC_CTL_LOOP_BACK_MASK;
80012af6:	f40407b7          	lui	a5,0xf4040
80012afa:	6741                	lui	a4,0x10
80012afc:	0731                	add	a4,a4,12 # 1000c <__AHB_SRAM_segment_size__+0x800c>
80012afe:	28e7a023          	sw	a4,640(a5) # f4040280 <__AHB_SRAM_segment_end__+0x3d38280>
    HPM_IOC->PAD[IOC_PAD_PC26].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012b02:	f40407b7          	lui	a5,0xf4040
80012b06:	4731                	li	a4,12
80012b08:	2ce7a823          	sw	a4,720(a5) # f40402d0 <__AHB_SRAM_segment_end__+0x3d382d0>
    HPM_IOC->PAD[IOC_PAD_PC25].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012b0c:	f40407b7          	lui	a5,0xf4040
80012b10:	4731                	li	a4,12
80012b12:	2ce7a423          	sw	a4,712(a5) # f40402c8 <__AHB_SRAM_segment_end__+0x3d382c8>
    HPM_IOC->PAD[IOC_PAD_PC19].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012b16:	f40407b7          	lui	a5,0xf4040
80012b1a:	4731                	li	a4,12
80012b1c:	28e7ac23          	sw	a4,664(a5) # f4040298 <__AHB_SRAM_segment_end__+0x3d38298>
    HPM_IOC->PAD[IOC_PAD_PC18].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012b20:	f40407b7          	lui	a5,0xf4040
80012b24:	4731                	li	a4,12
80012b26:	28e7a823          	sw	a4,656(a5) # f4040290 <__AHB_SRAM_segment_end__+0x3d38290>
    HPM_IOC->PAD[IOC_PAD_PC23].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012b2a:	f40407b7          	lui	a5,0xf4040
80012b2e:	4731                	li	a4,12
80012b30:	2ae7ac23          	sw	a4,696(a5) # f40402b8 <__AHB_SRAM_segment_end__+0x3d382b8>
    HPM_IOC->PAD[IOC_PAD_PC24].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012b34:	f40407b7          	lui	a5,0xf4040
80012b38:	4731                	li	a4,12
80012b3a:	2ce7a023          	sw	a4,704(a5) # f40402c0 <__AHB_SRAM_segment_end__+0x3d382c0>
    HPM_IOC->PAD[IOC_PAD_PC30].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #LB */
80012b3e:	f40407b7          	lui	a5,0xf4040
80012b42:	4731                	li	a4,12
80012b44:	2ee7a823          	sw	a4,752(a5) # f40402f0 <__AHB_SRAM_segment_end__+0x3d382f0>
    HPM_IOC->PAD[IOC_PAD_PC31].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #UB */
80012b48:	f40407b7          	lui	a5,0xf4040
80012b4c:	4731                	li	a4,12
80012b4e:	2ee7ac23          	sw	a4,760(a5) # f40402f8 <__AHB_SRAM_segment_end__+0x3d382f8>
    HPM_IOC->PAD[IOC_PAD_PC02].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012b52:	f40407b7          	lui	a5,0xf4040
80012b56:	4731                	li	a4,12
80012b58:	20e7a823          	sw	a4,528(a5) # f4040210 <__AHB_SRAM_segment_end__+0x3d38210>
    HPM_IOC->PAD[IOC_PAD_PC03].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80012b5c:	f40407b7          	lui	a5,0xf4040
80012b60:	4731                	li	a4,12
80012b62:	20e7ac23          	sw	a4,536(a5) # f4040218 <__AHB_SRAM_segment_end__+0x3d38218>

    HPM_IOC->PAD[IOC_PAD_PC20].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #CE */
80012b66:	f40407b7          	lui	a5,0xf4040
80012b6a:	4731                	li	a4,12
80012b6c:	2ae7a023          	sw	a4,672(a5) # f40402a0 <__AHB_SRAM_segment_end__+0x3d382a0>
    HPM_IOC->PAD[IOC_PAD_PC22].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #OE */
80012b70:	f40407b7          	lui	a5,0xf4040
80012b74:	4731                	li	a4,12
80012b76:	2ae7a823          	sw	a4,688(a5) # f40402b0 <__AHB_SRAM_segment_end__+0x3d382b0>
}
80012b7a:	0001                	nop
80012b7c:	8082                	ret

Disassembly of section .text.init_can_pins:

80012b7e <init_can_pins>:
        HPM_IOC->PAD[IOC_PAD_PF08].FUNC_CTL = IOC_PF08_FUNC_CTL_USB0_OC;
    }
}

void init_can_pins(CAN_Type *ptr)
{
80012b7e:	1141                	add	sp,sp,-16
80012b80:	c62a                	sw	a0,12(sp)
    if (ptr == HPM_CAN1) {
80012b82:	4732                	lw	a4,12(sp)
80012b84:	f00847b7          	lui	a5,0xf0084
80012b88:	00f71c63          	bne	a4,a5,80012ba0 <.L71>
        HPM_IOC->PAD[IOC_PAD_PE31].FUNC_CTL = IOC_PE31_FUNC_CTL_CAN1_TXD;
80012b8c:	f40407b7          	lui	a5,0xf4040
80012b90:	471d                	li	a4,7
80012b92:	4ee7ac23          	sw	a4,1272(a5) # f40404f8 <__AHB_SRAM_segment_end__+0x3d384f8>
        HPM_IOC->PAD[IOC_PAD_PE30].FUNC_CTL = IOC_PE30_FUNC_CTL_CAN1_RXD;
80012b96:	f40407b7          	lui	a5,0xf4040
80012b9a:	471d                	li	a4,7
80012b9c:	4ee7a823          	sw	a4,1264(a5) # f40404f0 <__AHB_SRAM_segment_end__+0x3d384f0>

80012ba0 <.L71>:
    }
}
80012ba0:	0001                	nop
80012ba2:	0141                	add	sp,sp,16
80012ba4:	8082                	ret

Disassembly of section .text.init_led_pins_as_gpio:

80012ba6 <init_led_pins_as_gpio>:
    HPM_IOC->PAD[IOC_PAD_PB19].FUNC_CTL = IOC_PB19_FUNC_CTL_PWM1_P_0;
}

void init_led_pins_as_gpio(void)
{
    HPM_IOC->PAD[IOC_PAD_PB18].FUNC_CTL = IOC_PB18_FUNC_CTL_GPIO_B_18;
80012ba6:	f40407b7          	lui	a5,0xf4040
80012baa:	1807a823          	sw	zero,400(a5) # f4040190 <__AHB_SRAM_segment_end__+0x3d38190>
    HPM_IOC->PAD[IOC_PAD_PB19].FUNC_CTL = IOC_PB19_FUNC_CTL_GPIO_B_19;
80012bae:	f40407b7          	lui	a5,0xf4040
80012bb2:	1807ac23          	sw	zero,408(a5) # f4040198 <__AHB_SRAM_segment_end__+0x3d38198>
    HPM_IOC->PAD[IOC_PAD_PB20].FUNC_CTL = IOC_PB20_FUNC_CTL_GPIO_B_20;
80012bb6:	f40407b7          	lui	a5,0xf4040
80012bba:	1a07a023          	sw	zero,416(a5) # f40401a0 <__AHB_SRAM_segment_end__+0x3d381a0>
}
80012bbe:	0001                	nop
80012bc0:	8082                	ret

Disassembly of section .text.sysctl_clock_set_preset:

80012bc2 <sysctl_clock_set_preset>:
{
80012bc2:	1141                	add	sp,sp,-16
80012bc4:	c62a                	sw	a0,12(sp)
80012bc6:	87ae                	mv	a5,a1
80012bc8:	00f105a3          	sb	a5,11(sp)
    ptr->GLOBAL00 = (ptr->GLOBAL00 & ~SYSCTL_GLOBAL00_PRESET_MASK)
80012bcc:	4732                	lw	a4,12(sp)
80012bce:	6789                	lui	a5,0x2
80012bd0:	97ba                	add	a5,a5,a4
80012bd2:	439c                	lw	a5,0(a5)
80012bd4:	ff07f713          	and	a4,a5,-16
                | SYSCTL_GLOBAL00_PRESET_SET(preset);
80012bd8:	00b14783          	lbu	a5,11(sp)
80012bdc:	8bbd                	and	a5,a5,15
80012bde:	8f5d                	or	a4,a4,a5
    ptr->GLOBAL00 = (ptr->GLOBAL00 & ~SYSCTL_GLOBAL00_PRESET_MASK)
80012be0:	46b2                	lw	a3,12(sp)
80012be2:	6789                	lui	a5,0x2
80012be4:	97b6                	add	a5,a5,a3
80012be6:	c398                	sw	a4,0(a5)
}
80012be8:	0001                	nop
80012bea:	0141                	add	sp,sp,16
80012bec:	8082                	ret

Disassembly of section .text.gptmr_enable_irq:

80012bee <gptmr_enable_irq>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] irq_mask irq mask
 */
static inline void gptmr_enable_irq(GPTMR_Type *ptr, uint32_t irq_mask)
{
80012bee:	1141                	add	sp,sp,-16
80012bf0:	c62a                	sw	a0,12(sp)
80012bf2:	c42e                	sw	a1,8(sp)
    ptr->IRQEN |= irq_mask;
80012bf4:	47b2                	lw	a5,12(sp)
80012bf6:	2047a703          	lw	a4,516(a5) # 2204 <__APB_SRAM_segment_size__+0x204>
80012bfa:	47a2                	lw	a5,8(sp)
80012bfc:	8f5d                	or	a4,a4,a5
80012bfe:	47b2                	lw	a5,12(sp)
80012c00:	20e7a223          	sw	a4,516(a5)
}
80012c04:	0001                	nop
80012c06:	0141                	add	sp,sp,16
80012c08:	8082                	ret

Disassembly of section .text.gptmr_check_status:

80012c0a <gptmr_check_status>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] mask channel flag mask
 */
static inline bool gptmr_check_status(GPTMR_Type *ptr, uint32_t mask)
{
80012c0a:	1141                	add	sp,sp,-16
80012c0c:	c62a                	sw	a0,12(sp)
80012c0e:	c42e                	sw	a1,8(sp)
    return (ptr->SR & mask) == mask;
80012c10:	47b2                	lw	a5,12(sp)
80012c12:	2007a703          	lw	a4,512(a5)
80012c16:	47a2                	lw	a5,8(sp)
80012c18:	8ff9                	and	a5,a5,a4
80012c1a:	4722                	lw	a4,8(sp)
80012c1c:	40f707b3          	sub	a5,a4,a5
80012c20:	0017b793          	seqz	a5,a5
80012c24:	0ff7f793          	zext.b	a5,a5
}
80012c28:	853e                	mv	a0,a5
80012c2a:	0141                	add	sp,sp,16
80012c2c:	8082                	ret

Disassembly of section .text.gptmr_clear_status:

80012c2e <gptmr_clear_status>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] mask channel flag mask
 */
static inline void gptmr_clear_status(GPTMR_Type *ptr, uint32_t mask)
{
80012c2e:	1141                	add	sp,sp,-16
80012c30:	c62a                	sw	a0,12(sp)
80012c32:	c42e                	sw	a1,8(sp)
    ptr->SR = mask;
80012c34:	47b2                	lw	a5,12(sp)
80012c36:	4722                	lw	a4,8(sp)
80012c38:	20e7a023          	sw	a4,512(a5)
}
80012c3c:	0001                	nop
80012c3e:	0141                	add	sp,sp,16
80012c40:	8082                	ret

Disassembly of section .text.gptmr_start_counter:

80012c42 <gptmr_start_counter>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] ch_index channel index
 */
static inline void gptmr_start_counter(GPTMR_Type *ptr, uint8_t ch_index)
{
80012c42:	1141                	add	sp,sp,-16
80012c44:	c62a                	sw	a0,12(sp)
80012c46:	87ae                	mv	a5,a1
80012c48:	00f105a3          	sb	a5,11(sp)
    /* if support opmode, should clear CEN and set CEN */
     if (gptmr_channel_is_opmode(ptr, ch_index) == true) {
        ptr->CHANNEL[ch_index].CR &= ~GPTMR_CHANNEL_CR_CEN_MASK;
     }
#endif
    ptr->CHANNEL[ch_index].CR |= GPTMR_CHANNEL_CR_CEN_MASK;
80012c4c:	00b14783          	lbu	a5,11(sp)
80012c50:	4732                	lw	a4,12(sp)
80012c52:	079a                	sll	a5,a5,0x6
80012c54:	97ba                	add	a5,a5,a4
80012c56:	4398                	lw	a4,0(a5)
80012c58:	00b14783          	lbu	a5,11(sp)
80012c5c:	40076713          	or	a4,a4,1024
80012c60:	46b2                	lw	a3,12(sp)
80012c62:	079a                	sll	a5,a5,0x6
80012c64:	97b6                	add	a5,a5,a3
80012c66:	c398                	sw	a4,0(a5)
}
80012c68:	0001                	nop
80012c6a:	0141                	add	sp,sp,16
80012c6c:	8082                	ret

Disassembly of section .text.gpio_read_pin:

80012c6e <gpio_read_pin>:
 * @param pin Pin index
 *
 * @return Pin status mask
 */
static inline uint8_t gpio_read_pin(GPIO_Type *ptr, uint32_t port, uint8_t pin)
{
80012c6e:	1141                	add	sp,sp,-16
80012c70:	c62a                	sw	a0,12(sp)
80012c72:	c42e                	sw	a1,8(sp)
80012c74:	87b2                	mv	a5,a2
80012c76:	00f103a3          	sb	a5,7(sp)
    return (ptr->DI[port].VALUE & (1 << pin)) >> pin;
80012c7a:	4732                	lw	a4,12(sp)
80012c7c:	47a2                	lw	a5,8(sp)
80012c7e:	0792                	sll	a5,a5,0x4
80012c80:	97ba                	add	a5,a5,a4
80012c82:	439c                	lw	a5,0(a5)
80012c84:	00714703          	lbu	a4,7(sp)
80012c88:	4685                	li	a3,1
80012c8a:	00e69733          	sll	a4,a3,a4
80012c8e:	8f7d                	and	a4,a4,a5
80012c90:	00714783          	lbu	a5,7(sp)
80012c94:	00f757b3          	srl	a5,a4,a5
80012c98:	0ff7f793          	zext.b	a5,a5
}
80012c9c:	853e                	mv	a0,a5
80012c9e:	0141                	add	sp,sp,16
80012ca0:	8082                	ret

Disassembly of section .text.gpio_write_port:

80012ca2 <gpio_write_port>:
 * @param ptr GPIO base address
 * @param port Port index
 * @param value Value to be written
 */
static inline void gpio_write_port(GPIO_Type *ptr, uint32_t port, uint32_t value)
{
80012ca2:	1141                	add	sp,sp,-16
80012ca4:	c62a                	sw	a0,12(sp)
80012ca6:	c42e                	sw	a1,8(sp)
80012ca8:	c232                	sw	a2,4(sp)
    ptr->DO[port].VALUE = value;
80012caa:	4732                	lw	a4,12(sp)
80012cac:	47a2                	lw	a5,8(sp)
80012cae:	07c1                	add	a5,a5,16
80012cb0:	0792                	sll	a5,a5,0x4
80012cb2:	97ba                	add	a5,a5,a4
80012cb4:	4712                	lw	a4,4(sp)
80012cb6:	c398                	sw	a4,0(a5)
}
80012cb8:	0001                	nop
80012cba:	0141                	add	sp,sp,16
80012cbc:	8082                	ret

Disassembly of section .text.board_init_console:

80012cbe <board_init_console>:
{
80012cbe:	1101                	add	sp,sp,-32
80012cc0:	ce06                	sw	ra,28(sp)
    init_uart_pins((UART_Type *) BOARD_CONSOLE_UART_BASE);
80012cc2:	f0040537          	lui	a0,0xf0040
80012cc6:	3625                	jal	800127ee <init_uart_pins>
    clock_add_to_group(BOARD_CONSOLE_UART_CLK_NAME, 0);
80012cc8:	4581                	li	a1,0
80012cca:	012207b7          	lui	a5,0x1220
80012cce:	01378513          	add	a0,a5,19 # 1220013 <__SHARE_RAM_segment_end__+0xa0013>
80012cd2:	f98fc0ef          	jal	8000f46a <clock_add_to_group>
    cfg.type = BOARD_CONSOLE_TYPE;
80012cd6:	c002                	sw	zero,0(sp)
    cfg.base = (uint32_t) BOARD_CONSOLE_UART_BASE;
80012cd8:	f00407b7          	lui	a5,0xf0040
80012cdc:	c23e                	sw	a5,4(sp)
    cfg.src_freq_in_hz = clock_get_frequency(BOARD_CONSOLE_UART_CLK_NAME);
80012cde:	012207b7          	lui	a5,0x1220
80012ce2:	01378513          	add	a0,a5,19 # 1220013 <__SHARE_RAM_segment_end__+0xa0013>
80012ce6:	d78fc0ef          	jal	8000f25e <clock_get_frequency>
80012cea:	87aa                	mv	a5,a0
80012cec:	c43e                	sw	a5,8(sp)
    cfg.baudrate = BOARD_CONSOLE_UART_BAUDRATE;
80012cee:	67f1                	lui	a5,0x1c
80012cf0:	20078793          	add	a5,a5,512 # 1c200 <__FLASH_segment_used_size__+0x89a8>
80012cf4:	c63e                	sw	a5,12(sp)
    if (status_success != console_init(&cfg)) {
80012cf6:	878a                	mv	a5,sp
80012cf8:	853e                	mv	a0,a5
80012cfa:	1ad010ef          	jal	800146a6 <console_init>
80012cfe:	87aa                	mv	a5,a0
80012d00:	c391                	beqz	a5,80012d04 <.L74>

80012d02 <.L73>:
        while (1) {
80012d02:	a001                	j	80012d02 <.L73>

80012d04 <.L74>:
}
80012d04:	0001                	nop
80012d06:	40f2                	lw	ra,28(sp)
80012d08:	6105                	add	sp,sp,32
80012d0a:	8082                	ret

Disassembly of section .text.board_turnoff_rgb_led:

80012d0c <board_turnoff_rgb_led>:
{
80012d0c:	1101                	add	sp,sp,-32
80012d0e:	ce06                	sw	ra,28(sp)
    uint32_t pad_ctl = IOC_PAD_PAD_CTL_PE_SET(1) | IOC_PAD_PAD_CTL_PS_SET(1);
80012d10:	6785                	lui	a5,0x1
80012d12:	81078793          	add	a5,a5,-2032 # 810 <__ILM_segment_used_end__+0x232>
80012d16:	c63e                	sw	a5,12(sp)
    HPM_IOC->PAD[IOC_PAD_PB18].FUNC_CTL = IOC_PB18_FUNC_CTL_GPIO_B_18;
80012d18:	f40407b7          	lui	a5,0xf4040
80012d1c:	1807a823          	sw	zero,400(a5) # f4040190 <__AHB_SRAM_segment_end__+0x3d38190>
    HPM_IOC->PAD[IOC_PAD_PB19].FUNC_CTL = IOC_PB19_FUNC_CTL_GPIO_B_19;
80012d20:	f40407b7          	lui	a5,0xf4040
80012d24:	1807ac23          	sw	zero,408(a5) # f4040198 <__AHB_SRAM_segment_end__+0x3d38198>
    HPM_IOC->PAD[IOC_PAD_PB20].FUNC_CTL = IOC_PB20_FUNC_CTL_GPIO_B_20;
80012d28:	f40407b7          	lui	a5,0xf4040
80012d2c:	1a07a023          	sw	zero,416(a5) # f40401a0 <__AHB_SRAM_segment_end__+0x3d381a0>
    HPM_IOC->PAD[IOC_PAD_PB18].PAD_CTL = pad_ctl;
80012d30:	f40407b7          	lui	a5,0xf4040
80012d34:	4732                	lw	a4,12(sp)
80012d36:	18e7aa23          	sw	a4,404(a5) # f4040194 <__AHB_SRAM_segment_end__+0x3d38194>
    HPM_IOC->PAD[IOC_PAD_PB19].PAD_CTL = pad_ctl;
80012d3a:	f40407b7          	lui	a5,0xf4040
80012d3e:	4732                	lw	a4,12(sp)
80012d40:	18e7ae23          	sw	a4,412(a5) # f404019c <__AHB_SRAM_segment_end__+0x3d3819c>
    HPM_IOC->PAD[IOC_PAD_PB20].PAD_CTL = pad_ctl;
80012d44:	f40407b7          	lui	a5,0xf4040
80012d48:	4732                	lw	a4,12(sp)
80012d4a:	1ae7a223          	sw	a4,420(a5) # f40401a4 <__AHB_SRAM_segment_end__+0x3d381a4>
    port_pin18_status = gpio_read_pin(BOARD_G_GPIO_CTRL, GPIO_DI_GPIOB, 18);
80012d4e:	4649                	li	a2,18
80012d50:	4585                	li	a1,1
80012d52:	f0000537          	lui	a0,0xf0000
80012d56:	3f21                	jal	80012c6e <gpio_read_pin>
80012d58:	87aa                	mv	a5,a0
80012d5a:	00f105a3          	sb	a5,11(sp)
    port_pin19_status = gpio_read_pin(BOARD_G_GPIO_CTRL, GPIO_DI_GPIOB, 19);
80012d5e:	464d                	li	a2,19
80012d60:	4585                	li	a1,1
80012d62:	f0000537          	lui	a0,0xf0000
80012d66:	3721                	jal	80012c6e <gpio_read_pin>
80012d68:	87aa                	mv	a5,a0
80012d6a:	00f10523          	sb	a5,10(sp)
    port_pin20_status = gpio_read_pin(BOARD_G_GPIO_CTRL, GPIO_DI_GPIOB, 20);
80012d6e:	4651                	li	a2,20
80012d70:	4585                	li	a1,1
80012d72:	f0000537          	lui	a0,0xf0000
80012d76:	3de5                	jal	80012c6e <gpio_read_pin>
80012d78:	87aa                	mv	a5,a0
80012d7a:	00f104a3          	sb	a5,9(sp)
    invert_led_level = false;
80012d7e:	88020c23          	sb	zero,-1896(tp) # fffff898 <__APB_SRAM_segment_end__+0xbf0d898>
    if ((port_pin18_status & port_pin19_status & port_pin20_status) == 0) {
80012d82:	00b14783          	lbu	a5,11(sp)
80012d86:	873e                	mv	a4,a5
80012d88:	00a14783          	lbu	a5,10(sp)
80012d8c:	8ff9                	and	a5,a5,a4
80012d8e:	0ff7f793          	zext.b	a5,a5
80012d92:	00914703          	lbu	a4,9(sp)
80012d96:	8ff9                	and	a5,a5,a4
80012d98:	0ff7f793          	zext.b	a5,a5
80012d9c:	e78d                	bnez	a5,80012dc6 <.L80>
        invert_led_level = true;
80012d9e:	4705                	li	a4,1
80012da0:	88e20c23          	sb	a4,-1896(tp) # fffff898 <__APB_SRAM_segment_end__+0xbf0d898>
        pad_ctl = IOC_PAD_PAD_CTL_PE_SET(1) | IOC_PAD_PAD_CTL_PS_SET(0);
80012da4:	47c1                	li	a5,16
80012da6:	c63e                	sw	a5,12(sp)
        HPM_IOC->PAD[IOC_PAD_PB18].PAD_CTL = pad_ctl;
80012da8:	f40407b7          	lui	a5,0xf4040
80012dac:	4732                	lw	a4,12(sp)
80012dae:	18e7aa23          	sw	a4,404(a5) # f4040194 <__AHB_SRAM_segment_end__+0x3d38194>
        HPM_IOC->PAD[IOC_PAD_PB19].PAD_CTL = pad_ctl;
80012db2:	f40407b7          	lui	a5,0xf4040
80012db6:	4732                	lw	a4,12(sp)
80012db8:	18e7ae23          	sw	a4,412(a5) # f404019c <__AHB_SRAM_segment_end__+0x3d3819c>
        HPM_IOC->PAD[IOC_PAD_PB20].PAD_CTL = pad_ctl;
80012dbc:	f40407b7          	lui	a5,0xf4040
80012dc0:	4732                	lw	a4,12(sp)
80012dc2:	1ae7a223          	sw	a4,420(a5) # f40401a4 <__AHB_SRAM_segment_end__+0x3d381a4>

80012dc6 <.L80>:
}
80012dc6:	0001                	nop
80012dc8:	40f2                	lw	ra,28(sp)
80012dca:	6105                	add	sp,sp,32
80012dcc:	8082                	ret

Disassembly of section .text.board_get_led_gpio_off_level:

80012dce <board_get_led_gpio_off_level>:
    if (invert_led_level) {
80012dce:	89824783          	lbu	a5,-1896(tp) # fffff898 <__APB_SRAM_segment_end__+0xbf0d898>
80012dd2:	c399                	beqz	a5,80012dd8 <.L85>
        return BOARD_LED_ON_LEVEL;
80012dd4:	4781                	li	a5,0
80012dd6:	a011                	j	80012dda <.L86>

80012dd8 <.L85>:
        return BOARD_LED_OFF_LEVEL;
80012dd8:	4785                	li	a5,1

80012dda <.L86>:
}
80012dda:	853e                	mv	a0,a5
80012ddc:	8082                	ret

Disassembly of section .text.board_init:

80012dde <board_init>:
{
80012dde:	1141                	add	sp,sp,-16
80012de0:	c606                	sw	ra,12(sp)
    board_turnoff_rgb_led();
80012de2:	372d                	jal	80012d0c <board_turnoff_rgb_led>
    board_init_clock();
80012de4:	d67fc0ef          	jal	8000fb4a <board_init_clock>
    board_init_console();
80012de8:	3dd9                	jal	80012cbe <board_init_console>
    board_init_pmp();
80012dea:	b49fc0ef          	jal	8000f932 <board_init_pmp>
    board_print_clock_freq();
80012dee:	8f5fc0ef          	jal	8000f6e2 <board_print_clock_freq>
    board_print_banner();
80012df2:	a0dfc0ef          	jal	8000f7fe <board_print_banner>
}
80012df6:	0001                	nop
80012df8:	40b2                	lw	ra,12(sp)
80012dfa:	0141                	add	sp,sp,16
80012dfc:	8082                	ret

Disassembly of section .text.board_init_sdram_pins:

80012dfe <board_init_sdram_pins>:
{
80012dfe:	1141                	add	sp,sp,-16
80012e00:	c606                	sw	ra,12(sp)
    init_femc_pins();
80012e02:	3625                	jal	8001292a <init_femc_pins>
}
80012e04:	0001                	nop
80012e06:	40b2                	lw	ra,12(sp)
80012e08:	0141                	add	sp,sp,16
80012e0a:	8082                	ret

Disassembly of section .text.board_init_femc_clock:

80012e0c <board_init_femc_clock>:
{
80012e0c:	1141                	add	sp,sp,-16
80012e0e:	c606                	sw	ra,12(sp)
    clock_add_to_group(clock_femc, 0);
80012e10:	4581                	li	a1,0
80012e12:	010407b7          	lui	a5,0x1040
80012e16:	00878513          	add	a0,a5,8 # 1040008 <_extram_size+0x40008>
80012e1a:	e50fc0ef          	jal	8000f46a <clock_add_to_group>
    clock_set_source_divider(clock_femc, clk_src_pll2_clk0, 2U); /* 166Mhz */
80012e1e:	4609                	li	a2,2
80012e20:	4591                	li	a1,4
80012e22:	010407b7          	lui	a5,0x1040
80012e26:	00878513          	add	a0,a5,8 # 1040008 <_extram_size+0x40008>
80012e2a:	d66fc0ef          	jal	8000f390 <clock_set_source_divider>
    return clock_get_frequency(clock_femc);
80012e2e:	010407b7          	lui	a5,0x1040
80012e32:	00878513          	add	a0,a5,8 # 1040008 <_extram_size+0x40008>
80012e36:	c28fc0ef          	jal	8000f25e <clock_get_frequency>
80012e3a:	87aa                	mv	a5,a0
}
80012e3c:	853e                	mv	a0,a5
80012e3e:	40b2                	lw	ra,12(sp)
80012e40:	0141                	add	sp,sp,16
80012e42:	8082                	ret

Disassembly of section .text.board_init_led_pins:

80012e44 <board_init_led_pins>:
{
80012e44:	1141                	add	sp,sp,-16
80012e46:	c606                	sw	ra,12(sp)
    board_turnoff_rgb_led();
80012e48:	35d1                	jal	80012d0c <board_turnoff_rgb_led>
    init_led_pins_as_gpio();
80012e4a:	3bb1                	jal	80012ba6 <init_led_pins_as_gpio>
    gpio_set_pin_output_with_initial(BOARD_R_GPIO_CTRL, BOARD_R_GPIO_INDEX, BOARD_R_GPIO_PIN, board_get_led_gpio_off_level());
80012e4c:	3749                	jal	80012dce <board_get_led_gpio_off_level>
80012e4e:	87aa                	mv	a5,a0
80012e50:	86be                	mv	a3,a5
80012e52:	464d                	li	a2,19
80012e54:	4585                	li	a1,1
80012e56:	f0000537          	lui	a0,0xf0000
80012e5a:	d8afd0ef          	jal	800103e4 <gpio_set_pin_output_with_initial>
    gpio_set_pin_output_with_initial(BOARD_G_GPIO_CTRL, BOARD_G_GPIO_INDEX, BOARD_G_GPIO_PIN, board_get_led_gpio_off_level());
80012e5e:	3f85                	jal	80012dce <board_get_led_gpio_off_level>
80012e60:	87aa                	mv	a5,a0
80012e62:	86be                	mv	a3,a5
80012e64:	4649                	li	a2,18
80012e66:	4585                	li	a1,1
80012e68:	f0000537          	lui	a0,0xf0000
80012e6c:	d78fd0ef          	jal	800103e4 <gpio_set_pin_output_with_initial>
    gpio_set_pin_output_with_initial(BOARD_B_GPIO_CTRL, BOARD_B_GPIO_INDEX, BOARD_B_GPIO_PIN, board_get_led_gpio_off_level());
80012e70:	3fb9                	jal	80012dce <board_get_led_gpio_off_level>
80012e72:	87aa                	mv	a5,a0
80012e74:	86be                	mv	a3,a5
80012e76:	4651                	li	a2,20
80012e78:	4585                	li	a1,1
80012e7a:	f0000537          	lui	a0,0xf0000
80012e7e:	d66fd0ef          	jal	800103e4 <gpio_set_pin_output_with_initial>
}
80012e82:	0001                	nop
80012e84:	40b2                	lw	ra,12(sp)
80012e86:	0141                	add	sp,sp,16
80012e88:	8082                	ret

Disassembly of section .text.board_led_toggle:

80012e8a <board_led_toggle>:
{
80012e8a:	1141                	add	sp,sp,-16
80012e8c:	c606                	sw	ra,12(sp)
    if (!invert_led_level) {
80012e8e:	89824783          	lbu	a5,-1896(tp) # fffff898 <__APB_SRAM_segment_end__+0xbf0d898>
80012e92:	0017c793          	xor	a5,a5,1
80012e96:	0ff7f793          	zext.b	a5,a5
80012e9a:	c785                	beqz	a5,80012ec2 <.L137>
        gpio_write_port(BOARD_G_GPIO_CTRL, BOARD_G_GPIO_INDEX, (7 & ~(1 << i)) << BOARD_G_GPIO_PIN);
80012e9c:	89924783          	lbu	a5,-1895(tp) # fffff899 <__APB_SRAM_segment_end__+0xbf0d899>
80012ea0:	873e                	mv	a4,a5
80012ea2:	4785                	li	a5,1
80012ea4:	00e797b3          	sll	a5,a5,a4
80012ea8:	fff7c793          	not	a5,a5
80012eac:	01279713          	sll	a4,a5,0x12
80012eb0:	001c07b7          	lui	a5,0x1c0
80012eb4:	8ff9                	and	a5,a5,a4
80012eb6:	863e                	mv	a2,a5
80012eb8:	4585                	li	a1,1
80012eba:	f0000537          	lui	a0,0xf0000
80012ebe:	33d5                	jal	80012ca2 <gpio_write_port>
80012ec0:	a829                	j	80012eda <.L138>

80012ec2 <.L137>:
        gpio_write_port(BOARD_G_GPIO_CTRL, BOARD_G_GPIO_INDEX, ((1 << i)) << BOARD_G_GPIO_PIN);
80012ec2:	89924783          	lbu	a5,-1895(tp) # fffff899 <__APB_SRAM_segment_end__+0xbf0d899>
80012ec6:	873e                	mv	a4,a5
80012ec8:	4785                	li	a5,1
80012eca:	00e797b3          	sll	a5,a5,a4
80012ece:	07ca                	sll	a5,a5,0x12
80012ed0:	863e                	mv	a2,a5
80012ed2:	4585                	li	a1,1
80012ed4:	f0000537          	lui	a0,0xf0000
80012ed8:	33e9                	jal	80012ca2 <gpio_write_port>

80012eda <.L138>:
    i++;
80012eda:	89924783          	lbu	a5,-1895(tp) # fffff899 <__APB_SRAM_segment_end__+0xbf0d899>
80012ede:	0785                	add	a5,a5,1 # 1c0001 <__AXI_SRAM_segment_size__+0x100001>
80012ee0:	0ff7f713          	zext.b	a4,a5
80012ee4:	88e20ca3          	sb	a4,-1895(tp) # fffff899 <__APB_SRAM_segment_end__+0xbf0d899>
    i = i % 3;
80012ee8:	89924703          	lbu	a4,-1895(tp) # fffff899 <__APB_SRAM_segment_end__+0xbf0d899>
80012eec:	478d                	li	a5,3
80012eee:	02f777b3          	remu	a5,a4,a5
80012ef2:	0ff7f713          	zext.b	a4,a5
80012ef6:	88e20ca3          	sb	a4,-1895(tp) # fffff899 <__APB_SRAM_segment_end__+0xbf0d899>
}
80012efa:	0001                	nop
80012efc:	40b2                	lw	ra,12(sp)
80012efe:	0141                	add	sp,sp,16
80012f00:	8082                	ret

Disassembly of section .text.board_init_can:

80012f02 <board_init_can>:
    (void)ptr;
    clock_add_to_group(BOARD_ACMP_CLK, BOARD_RUNNING_CORE & 0x1);
}

void board_init_can(CAN_Type *ptr)
{
80012f02:	1101                	add	sp,sp,-32
80012f04:	ce06                	sw	ra,28(sp)
80012f06:	c62a                	sw	a0,12(sp)
    init_can_pins(ptr);
80012f08:	4532                	lw	a0,12(sp)
80012f0a:	3995                	jal	80012b7e <init_can_pins>
}
80012f0c:	0001                	nop
80012f0e:	40f2                	lw	ra,28(sp)
80012f10:	6105                	add	sp,sp,32
80012f12:	8082                	ret

Disassembly of section .text.board_init_can_clock:

80012f14 <board_init_can_clock>:

uint32_t board_init_can_clock(CAN_Type *ptr)
{
80012f14:	7179                	add	sp,sp,-48
80012f16:	d606                	sw	ra,44(sp)
80012f18:	c62a                	sw	a0,12(sp)
    uint32_t freq = 0;
80012f1a:	ce02                	sw	zero,28(sp)
    if (ptr == HPM_CAN0) {
80012f1c:	4732                	lw	a4,12(sp)
80012f1e:	f00807b7          	lui	a5,0xf0080
80012f22:	02f71963          	bne	a4,a5,80012f54 <.L194>
        /* Set the CAN0 peripheral clock to 80MHz */
        clock_set_source_divider(clock_can0, clk_src_pll1_clk1, 5);
80012f26:	4615                	li	a2,5
80012f28:	458d                	li	a1,3
80012f2a:	013a07b7          	lui	a5,0x13a0
80012f2e:	02b78513          	add	a0,a5,43 # 13a002b <__SHARE_RAM_segment_end__+0x22002b>
80012f32:	c5efc0ef          	jal	8000f390 <clock_set_source_divider>
        clock_add_to_group(clock_can0, 0);
80012f36:	4581                	li	a1,0
80012f38:	013a07b7          	lui	a5,0x13a0
80012f3c:	02b78513          	add	a0,a5,43 # 13a002b <__SHARE_RAM_segment_end__+0x22002b>
80012f40:	d2afc0ef          	jal	8000f46a <clock_add_to_group>
        freq = clock_get_frequency(clock_can0);
80012f44:	013a07b7          	lui	a5,0x13a0
80012f48:	02b78513          	add	a0,a5,43 # 13a002b <__SHARE_RAM_segment_end__+0x22002b>
80012f4c:	b12fc0ef          	jal	8000f25e <clock_get_frequency>
80012f50:	ce2a                	sw	a0,28(sp)
80012f52:	a065                	j	80012ffa <.L195>

80012f54 <.L194>:
    } else if (ptr == HPM_CAN1) {
80012f54:	4732                	lw	a4,12(sp)
80012f56:	f00847b7          	lui	a5,0xf0084
80012f5a:	02f71963          	bne	a4,a5,80012f8c <.L196>
        /* Set the CAN1 peripheral clock to 80MHz */
        clock_set_source_divider(clock_can1, clk_src_pll1_clk1, 5);
80012f5e:	4615                	li	a2,5
80012f60:	458d                	li	a1,3
80012f62:	013b07b7          	lui	a5,0x13b0
80012f66:	02c78513          	add	a0,a5,44 # 13b002c <__SHARE_RAM_segment_end__+0x23002c>
80012f6a:	c26fc0ef          	jal	8000f390 <clock_set_source_divider>
        clock_add_to_group(clock_can1, 0);
80012f6e:	4581                	li	a1,0
80012f70:	013b07b7          	lui	a5,0x13b0
80012f74:	02c78513          	add	a0,a5,44 # 13b002c <__SHARE_RAM_segment_end__+0x23002c>
80012f78:	cf2fc0ef          	jal	8000f46a <clock_add_to_group>
        freq = clock_get_frequency(clock_can1);
80012f7c:	013b07b7          	lui	a5,0x13b0
80012f80:	02c78513          	add	a0,a5,44 # 13b002c <__SHARE_RAM_segment_end__+0x23002c>
80012f84:	adafc0ef          	jal	8000f25e <clock_get_frequency>
80012f88:	ce2a                	sw	a0,28(sp)
80012f8a:	a885                	j	80012ffa <.L195>

80012f8c <.L196>:
    } else if (ptr == HPM_CAN2) {
80012f8c:	4732                	lw	a4,12(sp)
80012f8e:	f00887b7          	lui	a5,0xf0088
80012f92:	02f71963          	bne	a4,a5,80012fc4 <.L197>
        /* Set the CAN2 peripheral clock to 80MHz */
        clock_set_source_divider(clock_can2, clk_src_pll1_clk1, 5);
80012f96:	4615                	li	a2,5
80012f98:	458d                	li	a1,3
80012f9a:	013c07b7          	lui	a5,0x13c0
80012f9e:	02d78513          	add	a0,a5,45 # 13c002d <__SHARE_RAM_segment_end__+0x24002d>
80012fa2:	beefc0ef          	jal	8000f390 <clock_set_source_divider>
        clock_add_to_group(clock_can2, 0);
80012fa6:	4581                	li	a1,0
80012fa8:	013c07b7          	lui	a5,0x13c0
80012fac:	02d78513          	add	a0,a5,45 # 13c002d <__SHARE_RAM_segment_end__+0x24002d>
80012fb0:	cbafc0ef          	jal	8000f46a <clock_add_to_group>
        freq = clock_get_frequency(clock_can2);
80012fb4:	013c07b7          	lui	a5,0x13c0
80012fb8:	02d78513          	add	a0,a5,45 # 13c002d <__SHARE_RAM_segment_end__+0x24002d>
80012fbc:	aa2fc0ef          	jal	8000f25e <clock_get_frequency>
80012fc0:	ce2a                	sw	a0,28(sp)
80012fc2:	a825                	j	80012ffa <.L195>

80012fc4 <.L197>:
    } else if (ptr == HPM_CAN3) {
80012fc4:	4732                	lw	a4,12(sp)
80012fc6:	f008c7b7          	lui	a5,0xf008c
80012fca:	02f71863          	bne	a4,a5,80012ffa <.L195>
        /* Set the CAN3 peripheral clock to 80MHz */
        clock_set_source_divider(clock_can3, clk_src_pll1_clk1, 5);
80012fce:	4615                	li	a2,5
80012fd0:	458d                	li	a1,3
80012fd2:	013d07b7          	lui	a5,0x13d0
80012fd6:	02e78513          	add	a0,a5,46 # 13d002e <__SHARE_RAM_segment_end__+0x25002e>
80012fda:	bb6fc0ef          	jal	8000f390 <clock_set_source_divider>
        clock_add_to_group(clock_can3, 0);
80012fde:	4581                	li	a1,0
80012fe0:	013d07b7          	lui	a5,0x13d0
80012fe4:	02e78513          	add	a0,a5,46 # 13d002e <__SHARE_RAM_segment_end__+0x25002e>
80012fe8:	c82fc0ef          	jal	8000f46a <clock_add_to_group>
        freq = clock_get_frequency(clock_can3);
80012fec:	013d07b7          	lui	a5,0x13d0
80012ff0:	02e78513          	add	a0,a5,46 # 13d002e <__SHARE_RAM_segment_end__+0x25002e>
80012ff4:	a6afc0ef          	jal	8000f25e <clock_get_frequency>
80012ff8:	ce2a                	sw	a0,28(sp)

80012ffa <.L195>:
    } else {
        /* Invalid CAN instance */
    }
    return freq;
80012ffa:	47f2                	lw	a5,28(sp)
}
80012ffc:	853e                	mv	a0,a5
80012ffe:	50b2                	lw	ra,44(sp)
80013000:	6145                	add	sp,sp,48
80013002:	8082                	ret

Disassembly of section .text._init_ext_ram:

80013004 <_init_ext_ram>:
#ifdef INIT_EXT_RAM_FOR_DATA
/*
 * this function will be called during startup to initialize external memory for data use
 */
void _init_ext_ram(void)
{
80013004:	715d                	add	sp,sp,-80
80013006:	c686                	sw	ra,76(sp)
    uint32_t femc_clk_in_hz;
    femc_config_t config = {0};
80013008:	d402                	sw	zero,40(sp)
8001300a:	d602                	sw	zero,44(sp)
8001300c:	d802                	sw	zero,48(sp)
8001300e:	da02                	sw	zero,52(sp)
80013010:	02010c23          	sb	zero,56(sp)
    femc_sdram_config_t sdram_config = {0};
80013014:	c202                	sw	zero,4(sp)
80013016:	c402                	sw	zero,8(sp)
80013018:	c602                	sw	zero,12(sp)
8001301a:	c802                	sw	zero,16(sp)
8001301c:	ca02                	sw	zero,20(sp)
8001301e:	cc02                	sw	zero,24(sp)
80013020:	ce02                	sw	zero,28(sp)
80013022:	d002                	sw	zero,32(sp)
80013024:	d202                	sw	zero,36(sp)

    board_init_sdram_pins();
80013026:	3be1                	jal	80012dfe <board_init_sdram_pins>
    femc_clk_in_hz = board_init_femc_clock();
80013028:	33d5                	jal	80012e0c <board_init_femc_clock>
8001302a:	de2a                	sw	a0,60(sp)
    femc_default_config(HPM_FEMC, &config);
8001302c:	103c                	add	a5,sp,40
8001302e:	85be                	mv	a1,a5
80013030:	f3050537          	lui	a0,0xf3050
80013034:	e8bfc0ef          	jal	8000febe <femc_default_config>
    femc_init(HPM_FEMC, &config);
80013038:	103c                	add	a5,sp,40
8001303a:	85be                	mv	a1,a5
8001303c:	f3050537          	lui	a0,0xf3050
80013040:	f05fc0ef          	jal	8000ff44 <femc_init>

    femc_get_typical_sdram_config(HPM_FEMC, &sdram_config);
80013044:	005c                	add	a5,sp,4
80013046:	85be                	mv	a1,a5
80013048:	f3050537          	lui	a0,0xf3050
8001304c:	2bf5                	jal	80013648 <femc_get_typical_sdram_config>

    sdram_config.bank_num = FEMC_SDRAM_BANK_NUM_4;
8001304e:	000109a3          	sb	zero,19(sp)
    sdram_config.prescaler = 0x3;
80013052:	478d                	li	a5,3
80013054:	00f10a23          	sb	a5,20(sp)
    sdram_config.burst_len_in_byte = 8;
80013058:	47a1                	li	a5,8
8001305a:	00f10b23          	sb	a5,22(sp)
    sdram_config.auto_refresh_count_in_one_burst = 1;
8001305e:	4785                	li	a5,1
80013060:	02f101a3          	sb	a5,35(sp)
    sdram_config.col_addr_bits = BOARD_SDRAM_COLUMN_ADDR_BITS;
80013064:	478d                	li	a5,3
80013066:	00f10823          	sb	a5,16(sp)
    sdram_config.cas_latency = FEMC_SDRAM_CAS_LATENCY_3;
8001306a:	478d                	li	a5,3
8001306c:	00f108a3          	sb	a5,17(sp)

    sdram_config.refresh_to_refresh_in_ns = 60;     /* Trc */
80013070:	03c00793          	li	a5,60
80013074:	00f10e23          	sb	a5,28(sp)
    sdram_config.refresh_recover_in_ns = 60;        /* Trc */
80013078:	03c00793          	li	a5,60
8001307c:	00f10fa3          	sb	a5,31(sp)
    sdram_config.act_to_precharge_in_ns = 42;       /* Tras */
80013080:	02a00793          	li	a5,42
80013084:	00f10c23          	sb	a5,24(sp)
    sdram_config.act_to_rw_in_ns = 18;              /* Trcd */
80013088:	47c9                	li	a5,18
8001308a:	00f10d23          	sb	a5,26(sp)
    sdram_config.precharge_to_act_in_ns = 18;       /* Trp */
8001308e:	47c9                	li	a5,18
80013090:	00f10ca3          	sb	a5,25(sp)
    sdram_config.act_to_act_in_ns = 12;             /* Trrd */
80013094:	47b1                	li	a5,12
80013096:	00f10da3          	sb	a5,27(sp)
    sdram_config.write_recover_in_ns = 12;          /* Twr/Tdpl */
8001309a:	47b1                	li	a5,12
8001309c:	00f10ea3          	sb	a5,29(sp)
    sdram_config.self_refresh_recover_in_ns = 72;   /* Txsr */
800130a0:	04800793          	li	a5,72
800130a4:	00f10f23          	sb	a5,30(sp)

    sdram_config.cs = BOARD_SDRAM_CS;
800130a8:	00010923          	sb	zero,18(sp)
    sdram_config.base_address = BOARD_SDRAM_ADDRESS;
800130ac:	400007b7          	lui	a5,0x40000
800130b0:	c23e                	sw	a5,4(sp)
    sdram_config.size_in_byte = BOARD_SDRAM_SIZE;
800130b2:	010007b7          	lui	a5,0x1000
800130b6:	c43e                	sw	a5,8(sp)
    sdram_config.port_size = BOARD_SDRAM_PORT_SIZE;
800130b8:	4785                	li	a5,1
800130ba:	00f10aa3          	sb	a5,21(sp)
    sdram_config.refresh_count = BOARD_SDRAM_REFRESH_COUNT;
800130be:	6785                	lui	a5,0x1
800130c0:	c63e                	sw	a5,12(sp)
    sdram_config.refresh_in_ms = BOARD_SDRAM_REFRESH_IN_MS;
800130c2:	04000793          	li	a5,64
800130c6:	02f10023          	sb	a5,32(sp)
    sdram_config.delay_cell_disable = true;
800130ca:	4785                	li	a5,1
800130cc:	02f10223          	sb	a5,36(sp)
    sdram_config.delay_cell_value = 0;
800130d0:	020102a3          	sb	zero,37(sp)

    femc_config_sdram(HPM_FEMC, femc_clk_in_hz, &sdram_config);
800130d4:	005c                	add	a5,sp,4
800130d6:	863e                	mv	a2,a5
800130d8:	55f2                	lw	a1,60(sp)
800130da:	f3050537          	lui	a0,0xf3050
800130de:	25bd                	jal	8001374c <femc_config_sdram>
}
800130e0:	0001                	nop
800130e2:	40b6                	lw	ra,76(sp)
800130e4:	6161                	add	sp,sp,80
800130e6:	8082                	ret

Disassembly of section .text.uart_modem_config:

800130e8 <uart_modem_config>:
 *
 * @param [in] ptr UART base address
 * @param config Pointer to modem config struct
 */
static inline void uart_modem_config(UART_Type *ptr, uart_modem_config_t *config)
{
800130e8:	1141                	add	sp,sp,-16
800130ea:	c62a                	sw	a0,12(sp)
800130ec:	c42e                	sw	a1,8(sp)
    ptr->MCR = UART_MCR_AFE_SET(config->auto_flow_ctrl_en)
800130ee:	47a2                	lw	a5,8(sp)
800130f0:	0007c783          	lbu	a5,0(a5) # 1000 <__NOR_CFG_OPTION_segment_size__+0x400>
800130f4:	0796                	sll	a5,a5,0x5
800130f6:	0207f713          	and	a4,a5,32
        | UART_MCR_LOOP_SET(config->loop_back_en)
800130fa:	47a2                	lw	a5,8(sp)
800130fc:	0017c783          	lbu	a5,1(a5)
80013100:	0792                	sll	a5,a5,0x4
80013102:	8bc1                	and	a5,a5,16
80013104:	8f5d                	or	a4,a4,a5
        | UART_MCR_RTS_SET(!config->set_rts_high);
80013106:	47a2                	lw	a5,8(sp)
80013108:	0027c783          	lbu	a5,2(a5)
8001310c:	0017c793          	xor	a5,a5,1
80013110:	0ff7f793          	zext.b	a5,a5
80013114:	0786                	sll	a5,a5,0x1
80013116:	8b89                	and	a5,a5,2
80013118:	8f5d                	or	a4,a4,a5
    ptr->MCR = UART_MCR_AFE_SET(config->auto_flow_ctrl_en)
8001311a:	47b2                	lw	a5,12(sp)
8001311c:	db98                	sw	a4,48(a5)
}
8001311e:	0001                	nop
80013120:	0141                	add	sp,sp,16
80013122:	8082                	ret

Disassembly of section .text.uart_calculate_baudrate:

80013124 <uart_calculate_baudrate>:
{
80013124:	7119                	add	sp,sp,-128
80013126:	de86                	sw	ra,124(sp)
80013128:	dca2                	sw	s0,120(sp)
8001312a:	daa6                	sw	s1,116(sp)
8001312c:	d8ca                	sw	s2,112(sp)
8001312e:	d6ce                	sw	s3,108(sp)
80013130:	d4d2                	sw	s4,104(sp)
80013132:	d2d6                	sw	s5,100(sp)
80013134:	d0da                	sw	s6,96(sp)
80013136:	cede                	sw	s7,92(sp)
80013138:	cce2                	sw	s8,88(sp)
8001313a:	cae6                	sw	s9,84(sp)
8001313c:	c8ea                	sw	s10,80(sp)
8001313e:	c6ee                	sw	s11,76(sp)
80013140:	ce2a                	sw	a0,28(sp)
80013142:	cc2e                	sw	a1,24(sp)
80013144:	ca32                	sw	a2,20(sp)
80013146:	c836                	sw	a3,16(sp)
    if ((div_out == NULL) || (!freq) || (!baudrate)
80013148:	46d2                	lw	a3,20(sp)
8001314a:	ca85                	beqz	a3,8001317a <.L4>
8001314c:	46f2                	lw	a3,28(sp)
8001314e:	c695                	beqz	a3,8001317a <.L4>
80013150:	46e2                	lw	a3,24(sp)
80013152:	c685                	beqz	a3,8001317a <.L4>
            || (baudrate < HPM_UART_MINIMUM_BAUDRATE)
80013154:	4662                	lw	a2,24(sp)
80013156:	0c700693          	li	a3,199
8001315a:	02c6f063          	bgeu	a3,a2,8001317a <.L4>
            || (freq / HPM_UART_BAUDRATE_DIV_MIN < baudrate * HPM_UART_OSC_MIN)
8001315e:	46e2                	lw	a3,24(sp)
80013160:	068e                	sll	a3,a3,0x3
80013162:	4672                	lw	a2,28(sp)
80013164:	00d66b63          	bltu	a2,a3,8001317a <.L4>
            || (freq / HPM_UART_BAUDRATE_DIV_MAX > (baudrate * HPM_UART_OSC_MAX))) {
80013168:	4672                	lw	a2,28(sp)
8001316a:	66c1                	lui	a3,0x10
8001316c:	16fd                	add	a3,a3,-1 # ffff <__AHB_SRAM_segment_size__+0x7fff>
8001316e:	02d65633          	divu	a2,a2,a3
80013172:	46e2                	lw	a3,24(sp)
80013174:	0696                	sll	a3,a3,0x5
80013176:	00c6f463          	bgeu	a3,a2,8001317e <.L5>

8001317a <.L4>:
        return 0;
8001317a:	4781                	li	a5,0
8001317c:	ac21                	j	80013394 <.L6>

8001317e <.L5>:
    tmp = ((uint64_t)freq * HPM_UART_BAUDRATE_SCALE) / baudrate;
8001317e:	46f2                	lw	a3,28(sp)
80013180:	8736                	mv	a4,a3
80013182:	4781                	li	a5,0
80013184:	3e800693          	li	a3,1000
80013188:	02d78633          	mul	a2,a5,a3
8001318c:	4681                	li	a3,0
8001318e:	02d706b3          	mul	a3,a4,a3
80013192:	9636                	add	a2,a2,a3
80013194:	3e800693          	li	a3,1000
80013198:	02d705b3          	mul	a1,a4,a3
8001319c:	02d738b3          	mulhu	a7,a4,a3
800131a0:	882e                	mv	a6,a1
800131a2:	011607b3          	add	a5,a2,a7
800131a6:	88be                	mv	a7,a5
800131a8:	47e2                	lw	a5,24(sp)
800131aa:	833e                	mv	t1,a5
800131ac:	4381                	li	t2,0
800131ae:	861a                	mv	a2,t1
800131b0:	869e                	mv	a3,t2
800131b2:	8542                	mv	a0,a6
800131b4:	85c6                	mv	a1,a7
800131b6:	ae0fe0ef          	jal	80011496 <__udivdi3>
800131ba:	872a                	mv	a4,a0
800131bc:	87ae                	mv	a5,a1
800131be:	d83a                	sw	a4,48(sp)
800131c0:	da3e                	sw	a5,52(sp)
    for (osc = HPM_UART_OSC_MIN; osc <= UART_SOC_OVERSAMPLE_MAX; osc += 2) {
800131c2:	47a1                	li	a5,8
800131c4:	02f11f23          	sh	a5,62(sp)
800131c8:	aa7d                	j	80013386 <.L7>

800131ca <.L18>:
        delta = 0;
800131ca:	02011e23          	sh	zero,60(sp)
        div = (uint16_t)((tmp + osc * (HPM_UART_BAUDRATE_SCALE / 2)) / (osc * HPM_UART_BAUDRATE_SCALE));
800131ce:	03e15703          	lhu	a4,62(sp)
800131d2:	1f400793          	li	a5,500
800131d6:	02f707b3          	mul	a5,a4,a5
800131da:	843e                	mv	s0,a5
800131dc:	4481                	li	s1,0
800131de:	5642                	lw	a2,48(sp)
800131e0:	56d2                	lw	a3,52(sp)
800131e2:	00c40733          	add	a4,s0,a2
800131e6:	85ba                	mv	a1,a4
800131e8:	0085b5b3          	sltu	a1,a1,s0
800131ec:	00d487b3          	add	a5,s1,a3
800131f0:	00f586b3          	add	a3,a1,a5
800131f4:	87b6                	mv	a5,a3
800131f6:	853a                	mv	a0,a4
800131f8:	85be                	mv	a1,a5
800131fa:	03e15703          	lhu	a4,62(sp)
800131fe:	3e800793          	li	a5,1000
80013202:	02f707b3          	mul	a5,a4,a5
80013206:	8d3e                	mv	s10,a5
80013208:	4d81                	li	s11,0
8001320a:	866a                	mv	a2,s10
8001320c:	86ee                	mv	a3,s11
8001320e:	a88fe0ef          	jal	80011496 <__udivdi3>
80013212:	872a                	mv	a4,a0
80013214:	87ae                	mv	a5,a1
80013216:	02e11723          	sh	a4,46(sp)
        if (div < HPM_UART_BAUDRATE_DIV_MIN) {
8001321a:	02e15783          	lhu	a5,46(sp)
8001321e:	14078c63          	beqz	a5,80013376 <.L21>
        if ((div * osc * HPM_UART_BAUDRATE_SCALE) > tmp) {
80013222:	02e15703          	lhu	a4,46(sp)
80013226:	03e15783          	lhu	a5,62(sp)
8001322a:	02f707b3          	mul	a5,a4,a5
8001322e:	873e                	mv	a4,a5
80013230:	3e800793          	li	a5,1000
80013234:	02f707b3          	mul	a5,a4,a5
80013238:	8b3e                	mv	s6,a5
8001323a:	4b81                	li	s7,0
8001323c:	57d2                	lw	a5,52(sp)
8001323e:	875e                	mv	a4,s7
80013240:	00e7ea63          	bltu	a5,a4,80013254 <.L19>
80013244:	57d2                	lw	a5,52(sp)
80013246:	875e                	mv	a4,s7
80013248:	04e79b63          	bne	a5,a4,8001329e <.L10>
8001324c:	57c2                	lw	a5,48(sp)
8001324e:	875a                	mv	a4,s6
80013250:	04e7f763          	bgeu	a5,a4,8001329e <.L10>

80013254 <.L19>:
            delta = (uint16_t)(((div * osc * HPM_UART_BAUDRATE_SCALE) - tmp) / HPM_UART_BAUDRATE_SCALE);
80013254:	02e15703          	lhu	a4,46(sp)
80013258:	03e15783          	lhu	a5,62(sp)
8001325c:	02f707b3          	mul	a5,a4,a5
80013260:	873e                	mv	a4,a5
80013262:	3e800793          	li	a5,1000
80013266:	02f707b3          	mul	a5,a4,a5
8001326a:	893e                	mv	s2,a5
8001326c:	4981                	li	s3,0
8001326e:	5642                	lw	a2,48(sp)
80013270:	56d2                	lw	a3,52(sp)
80013272:	40c90733          	sub	a4,s2,a2
80013276:	85ba                	mv	a1,a4
80013278:	00b935b3          	sltu	a1,s2,a1
8001327c:	40d987b3          	sub	a5,s3,a3
80013280:	40b786b3          	sub	a3,a5,a1
80013284:	87b6                	mv	a5,a3
80013286:	3e800613          	li	a2,1000
8001328a:	4681                	li	a3,0
8001328c:	853a                	mv	a0,a4
8001328e:	85be                	mv	a1,a5
80013290:	a06fe0ef          	jal	80011496 <__udivdi3>
80013294:	872a                	mv	a4,a0
80013296:	87ae                	mv	a5,a1
80013298:	02e11e23          	sh	a4,60(sp)
8001329c:	a8a5                	j	80013314 <.L12>

8001329e <.L10>:
        } else if (div * osc < tmp) {
8001329e:	02e15703          	lhu	a4,46(sp)
800132a2:	03e15783          	lhu	a5,62(sp)
800132a6:	02f707b3          	mul	a5,a4,a5
800132aa:	8c3e                	mv	s8,a5
800132ac:	87fd                	sra	a5,a5,0x1f
800132ae:	8cbe                	mv	s9,a5
800132b0:	57d2                	lw	a5,52(sp)
800132b2:	8766                	mv	a4,s9
800132b4:	00f76a63          	bltu	a4,a5,800132c8 <.L20>
800132b8:	57d2                	lw	a5,52(sp)
800132ba:	8766                	mv	a4,s9
800132bc:	04e79c63          	bne	a5,a4,80013314 <.L12>
800132c0:	57c2                	lw	a5,48(sp)
800132c2:	8762                	mv	a4,s8
800132c4:	04f77863          	bgeu	a4,a5,80013314 <.L12>

800132c8 <.L20>:
            delta = (uint16_t)((tmp - (div * osc * HPM_UART_BAUDRATE_SCALE)) / HPM_UART_BAUDRATE_SCALE);
800132c8:	02e15703          	lhu	a4,46(sp)
800132cc:	03e15783          	lhu	a5,62(sp)
800132d0:	02f707b3          	mul	a5,a4,a5
800132d4:	873e                	mv	a4,a5
800132d6:	3e800793          	li	a5,1000
800132da:	02f707b3          	mul	a5,a4,a5
800132de:	8a3e                	mv	s4,a5
800132e0:	4a81                	li	s5,0
800132e2:	5742                	lw	a4,48(sp)
800132e4:	57d2                	lw	a5,52(sp)
800132e6:	41470633          	sub	a2,a4,s4
800132ea:	85b2                	mv	a1,a2
800132ec:	00b735b3          	sltu	a1,a4,a1
800132f0:	415786b3          	sub	a3,a5,s5
800132f4:	40b687b3          	sub	a5,a3,a1
800132f8:	86be                	mv	a3,a5
800132fa:	8732                	mv	a4,a2
800132fc:	87b6                	mv	a5,a3
800132fe:	3e800613          	li	a2,1000
80013302:	4681                	li	a3,0
80013304:	853a                	mv	a0,a4
80013306:	85be                	mv	a1,a5
80013308:	98efe0ef          	jal	80011496 <__udivdi3>
8001330c:	872a                	mv	a4,a0
8001330e:	87ae                	mv	a5,a1
80013310:	02e11e23          	sh	a4,60(sp)

80013314 <.L12>:
        if (delta && (((delta * 100 * HPM_UART_BAUDRATE_SCALE) / tmp) > HPM_UART_BAUDRATE_TOLERANCE)) {
80013314:	03c15783          	lhu	a5,60(sp)
80013318:	cb8d                	beqz	a5,8001334a <.L14>
8001331a:	03c15703          	lhu	a4,60(sp)
8001331e:	67e1                	lui	a5,0x18
80013320:	6a078793          	add	a5,a5,1696 # 186a0 <__FLASH_segment_used_size__+0x4e48>
80013324:	02f707b3          	mul	a5,a4,a5
80013328:	c43e                	sw	a5,8(sp)
8001332a:	c602                	sw	zero,12(sp)
8001332c:	5642                	lw	a2,48(sp)
8001332e:	56d2                	lw	a3,52(sp)
80013330:	4522                	lw	a0,8(sp)
80013332:	45b2                	lw	a1,12(sp)
80013334:	962fe0ef          	jal	80011496 <__udivdi3>
80013338:	872a                	mv	a4,a0
8001333a:	87ae                	mv	a5,a1
8001333c:	86be                	mv	a3,a5
8001333e:	ee95                	bnez	a3,8001337a <.L22>
80013340:	86be                	mv	a3,a5
80013342:	e681                	bnez	a3,8001334a <.L14>
80013344:	478d                	li	a5,3
80013346:	02e7ea63          	bltu	a5,a4,8001337a <.L22>

8001334a <.L14>:
            *div_out = div;
8001334a:	47d2                	lw	a5,20(sp)
8001334c:	02e15703          	lhu	a4,46(sp)
80013350:	00e79023          	sh	a4,0(a5)
            *osc_out = (osc == HPM_UART_OSC_MAX) ? 0 : osc; /* osc == 0 in bitfield, oversample rate is 32 */
80013354:	03e15703          	lhu	a4,62(sp)
80013358:	02000793          	li	a5,32
8001335c:	00f70763          	beq	a4,a5,8001336a <.L16>
80013360:	03e15783          	lhu	a5,62(sp)
80013364:	0ff7f793          	zext.b	a5,a5
80013368:	a011                	j	8001336c <.L17>

8001336a <.L16>:
8001336a:	4781                	li	a5,0

8001336c <.L17>:
8001336c:	4742                	lw	a4,16(sp)
8001336e:	00f70023          	sb	a5,0(a4)
            return true;
80013372:	4785                	li	a5,1
80013374:	a005                	j	80013394 <.L6>

80013376 <.L21>:
            continue;
80013376:	0001                	nop
80013378:	a011                	j	8001337c <.L9>

8001337a <.L22>:
            continue;
8001337a:	0001                	nop

8001337c <.L9>:
    for (osc = HPM_UART_OSC_MIN; osc <= UART_SOC_OVERSAMPLE_MAX; osc += 2) {
8001337c:	03e15783          	lhu	a5,62(sp)
80013380:	0789                	add	a5,a5,2
80013382:	02f11f23          	sh	a5,62(sp)

80013386 <.L7>:
80013386:	03e15703          	lhu	a4,62(sp)
8001338a:	02000793          	li	a5,32
8001338e:	e2e7fee3          	bgeu	a5,a4,800131ca <.L18>
    return false;
80013392:	4781                	li	a5,0

80013394 <.L6>:
}
80013394:	853e                	mv	a0,a5
80013396:	50f6                	lw	ra,124(sp)
80013398:	5466                	lw	s0,120(sp)
8001339a:	54d6                	lw	s1,116(sp)
8001339c:	5946                	lw	s2,112(sp)
8001339e:	59b6                	lw	s3,108(sp)
800133a0:	5a26                	lw	s4,104(sp)
800133a2:	5a96                	lw	s5,100(sp)
800133a4:	5b06                	lw	s6,96(sp)
800133a6:	4bf6                	lw	s7,92(sp)
800133a8:	4c66                	lw	s8,88(sp)
800133aa:	4cd6                	lw	s9,84(sp)
800133ac:	4d46                	lw	s10,80(sp)
800133ae:	4db6                	lw	s11,76(sp)
800133b0:	6109                	add	sp,sp,128
800133b2:	8082                	ret

Disassembly of section .text.uart_init:

800133b4 <uart_init>:
{
800133b4:	7179                	add	sp,sp,-48
800133b6:	d606                	sw	ra,44(sp)
800133b8:	c62a                	sw	a0,12(sp)
800133ba:	c42e                	sw	a1,8(sp)
    ptr->IER = 0;
800133bc:	47b2                	lw	a5,12(sp)
800133be:	0207a223          	sw	zero,36(a5)
    ptr->LCR |= UART_LCR_DLAB_MASK;
800133c2:	47b2                	lw	a5,12(sp)
800133c4:	57dc                	lw	a5,44(a5)
800133c6:	0807e713          	or	a4,a5,128
800133ca:	47b2                	lw	a5,12(sp)
800133cc:	d7d8                	sw	a4,44(a5)
    if (!uart_calculate_baudrate(config->src_freq_in_hz, config->baudrate, &div, &osc)) {
800133ce:	47a2                	lw	a5,8(sp)
800133d0:	4398                	lw	a4,0(a5)
800133d2:	47a2                	lw	a5,8(sp)
800133d4:	43dc                	lw	a5,4(a5)
800133d6:	01b10693          	add	a3,sp,27
800133da:	0830                	add	a2,sp,24
800133dc:	85be                	mv	a1,a5
800133de:	853a                	mv	a0,a4
800133e0:	3391                	jal	80013124 <uart_calculate_baudrate>
800133e2:	87aa                	mv	a5,a0
800133e4:	0017c793          	xor	a5,a5,1
800133e8:	0ff7f793          	zext.b	a5,a5
800133ec:	c781                	beqz	a5,800133f4 <.L24>
        return status_uart_no_suitable_baudrate_parameter_found;
800133ee:	3e900793          	li	a5,1001
800133f2:	aa1d                	j	80013528 <.L40>

800133f4 <.L24>:
    ptr->OSCR = (ptr->OSCR & ~UART_OSCR_OSC_MASK)
800133f4:	47b2                	lw	a5,12(sp)
800133f6:	4bdc                	lw	a5,20(a5)
800133f8:	fe07f713          	and	a4,a5,-32
        | UART_OSCR_OSC_SET(osc);
800133fc:	01b14783          	lbu	a5,27(sp)
80013400:	8bfd                	and	a5,a5,31
80013402:	8f5d                	or	a4,a4,a5
    ptr->OSCR = (ptr->OSCR & ~UART_OSCR_OSC_MASK)
80013404:	47b2                	lw	a5,12(sp)
80013406:	cbd8                	sw	a4,20(a5)
    ptr->DLL = UART_DLL_DLL_SET(div >> 0);
80013408:	01815783          	lhu	a5,24(sp)
8001340c:	0ff7f713          	zext.b	a4,a5
80013410:	47b2                	lw	a5,12(sp)
80013412:	d398                	sw	a4,32(a5)
    ptr->DLM = UART_DLM_DLM_SET(div >> 8);
80013414:	01815783          	lhu	a5,24(sp)
80013418:	83a1                	srl	a5,a5,0x8
8001341a:	07c2                	sll	a5,a5,0x10
8001341c:	83c1                	srl	a5,a5,0x10
8001341e:	0ff7f713          	zext.b	a4,a5
80013422:	47b2                	lw	a5,12(sp)
80013424:	d3d8                	sw	a4,36(a5)
    tmp = ptr->LCR & (~UART_LCR_DLAB_MASK);
80013426:	47b2                	lw	a5,12(sp)
80013428:	57dc                	lw	a5,44(a5)
8001342a:	f7f7f793          	and	a5,a5,-129
8001342e:	ce3e                	sw	a5,28(sp)
    tmp &= ~(UART_LCR_SPS_MASK | UART_LCR_EPS_MASK | UART_LCR_PEN_MASK);
80013430:	47f2                	lw	a5,28(sp)
80013432:	fc77f793          	and	a5,a5,-57
80013436:	ce3e                	sw	a5,28(sp)
    switch (config->parity) {
80013438:	47a2                	lw	a5,8(sp)
8001343a:	00a7c783          	lbu	a5,10(a5)
8001343e:	4711                	li	a4,4
80013440:	02f76d63          	bltu	a4,a5,8001347a <.L26>
80013444:	00279713          	sll	a4,a5,0x2
80013448:	8b418793          	add	a5,gp,-1868 # 8000d734 <.L28>
8001344c:	97ba                	add	a5,a5,a4
8001344e:	439c                	lw	a5,0(a5)
80013450:	8782                	jr	a5

80013452 <.L31>:
        tmp |= UART_LCR_PEN_MASK;
80013452:	47f2                	lw	a5,28(sp)
80013454:	0087e793          	or	a5,a5,8
80013458:	ce3e                	sw	a5,28(sp)
        break;
8001345a:	a01d                	j	80013480 <.L33>

8001345c <.L30>:
        tmp |= UART_LCR_PEN_MASK | UART_LCR_EPS_MASK;
8001345c:	47f2                	lw	a5,28(sp)
8001345e:	0187e793          	or	a5,a5,24
80013462:	ce3e                	sw	a5,28(sp)
        break;
80013464:	a831                	j	80013480 <.L33>

80013466 <.L29>:
        tmp |= UART_LCR_PEN_MASK | UART_LCR_SPS_MASK;
80013466:	47f2                	lw	a5,28(sp)
80013468:	0287e793          	or	a5,a5,40
8001346c:	ce3e                	sw	a5,28(sp)
        break;
8001346e:	a809                	j	80013480 <.L33>

80013470 <.L27>:
        tmp |= UART_LCR_EPS_MASK | UART_LCR_PEN_MASK
80013470:	47f2                	lw	a5,28(sp)
80013472:	0387e793          	or	a5,a5,56
80013476:	ce3e                	sw	a5,28(sp)
        break;
80013478:	a021                	j	80013480 <.L33>

8001347a <.L26>:
        return status_invalid_argument;
8001347a:	4789                	li	a5,2
8001347c:	a075                	j	80013528 <.L40>

8001347e <.L41>:
        break;
8001347e:	0001                	nop

80013480 <.L33>:
    tmp &= ~(UART_LCR_STB_MASK | UART_LCR_WLS_MASK);
80013480:	47f2                	lw	a5,28(sp)
80013482:	9be1                	and	a5,a5,-8
80013484:	ce3e                	sw	a5,28(sp)
    switch (config->num_of_stop_bits) {
80013486:	47a2                	lw	a5,8(sp)
80013488:	0087c783          	lbu	a5,8(a5)
8001348c:	4709                	li	a4,2
8001348e:	00e78e63          	beq	a5,a4,800134aa <.L34>
80013492:	4709                	li	a4,2
80013494:	02f74663          	blt	a4,a5,800134c0 <.L35>
80013498:	c795                	beqz	a5,800134c4 <.L42>
8001349a:	4705                	li	a4,1
8001349c:	02e79263          	bne	a5,a4,800134c0 <.L35>
        tmp |= UART_LCR_STB_MASK;
800134a0:	47f2                	lw	a5,28(sp)
800134a2:	0047e793          	or	a5,a5,4
800134a6:	ce3e                	sw	a5,28(sp)
        break;
800134a8:	a839                	j	800134c6 <.L38>

800134aa <.L34>:
        if (config->word_length < word_length_6_bits) {
800134aa:	47a2                	lw	a5,8(sp)
800134ac:	0097c783          	lbu	a5,9(a5)
800134b0:	e399                	bnez	a5,800134b6 <.L39>
            return status_invalid_argument;
800134b2:	4789                	li	a5,2
800134b4:	a895                	j	80013528 <.L40>

800134b6 <.L39>:
        tmp |= UART_LCR_STB_MASK;
800134b6:	47f2                	lw	a5,28(sp)
800134b8:	0047e793          	or	a5,a5,4
800134bc:	ce3e                	sw	a5,28(sp)
        break;
800134be:	a021                	j	800134c6 <.L38>

800134c0 <.L35>:
        return status_invalid_argument;
800134c0:	4789                	li	a5,2
800134c2:	a09d                	j	80013528 <.L40>

800134c4 <.L42>:
        break;
800134c4:	0001                	nop

800134c6 <.L38>:
    ptr->LCR = tmp | UART_LCR_WLS_SET(config->word_length);
800134c6:	47a2                	lw	a5,8(sp)
800134c8:	0097c783          	lbu	a5,9(a5)
800134cc:	0037f713          	and	a4,a5,3
800134d0:	47f2                	lw	a5,28(sp)
800134d2:	8f5d                	or	a4,a4,a5
800134d4:	47b2                	lw	a5,12(sp)
800134d6:	d7d8                	sw	a4,44(a5)
    ptr->FCR = UART_FCR_TFIFORST_MASK | UART_FCR_RFIFORST_MASK;
800134d8:	47b2                	lw	a5,12(sp)
800134da:	4719                	li	a4,6
800134dc:	d798                	sw	a4,40(a5)
    tmp = UART_FCR_FIFOE_SET(config->fifo_enable)
800134de:	47a2                	lw	a5,8(sp)
800134e0:	00e7c783          	lbu	a5,14(a5)
800134e4:	873e                	mv	a4,a5
        | UART_FCR_TFIFOT_SET(config->tx_fifo_level)
800134e6:	47a2                	lw	a5,8(sp)
800134e8:	00b7c783          	lbu	a5,11(a5)
800134ec:	0792                	sll	a5,a5,0x4
800134ee:	0307f793          	and	a5,a5,48
800134f2:	8f5d                	or	a4,a4,a5
        | UART_FCR_RFIFOT_SET(config->rx_fifo_level)
800134f4:	47a2                	lw	a5,8(sp)
800134f6:	00c7c783          	lbu	a5,12(a5)
800134fa:	079a                	sll	a5,a5,0x6
800134fc:	0ff7f793          	zext.b	a5,a5
80013500:	8f5d                	or	a4,a4,a5
        | UART_FCR_DMAE_SET(config->dma_enable);
80013502:	47a2                	lw	a5,8(sp)
80013504:	00d7c783          	lbu	a5,13(a5)
80013508:	078e                	sll	a5,a5,0x3
8001350a:	8ba1                	and	a5,a5,8
    tmp = UART_FCR_FIFOE_SET(config->fifo_enable)
8001350c:	8fd9                	or	a5,a5,a4
8001350e:	ce3e                	sw	a5,28(sp)
    ptr->FCR = tmp;
80013510:	47b2                	lw	a5,12(sp)
80013512:	4772                	lw	a4,28(sp)
80013514:	d798                	sw	a4,40(a5)
    ptr->GPR = tmp;
80013516:	47b2                	lw	a5,12(sp)
80013518:	4772                	lw	a4,28(sp)
8001351a:	dfd8                	sw	a4,60(a5)
    uart_modem_config(ptr, &config->modem_config);
8001351c:	47a2                	lw	a5,8(sp)
8001351e:	07bd                	add	a5,a5,15
80013520:	85be                	mv	a1,a5
80013522:	4532                	lw	a0,12(sp)
80013524:	36d1                	jal	800130e8 <uart_modem_config>
    return status_success;
80013526:	4781                	li	a5,0

80013528 <.L40>:
}
80013528:	853e                	mv	a0,a5
8001352a:	50b2                	lw	ra,44(sp)
8001352c:	6145                	add	sp,sp,48
8001352e:	8082                	ret

Disassembly of section .text.uart_flush:

80013530 <uart_flush>:

hpm_stat_t uart_flush(UART_Type *ptr)
{
80013530:	1101                	add	sp,sp,-32
80013532:	c62a                	sw	a0,12(sp)
    uint32_t retry = 0;
80013534:	ce02                	sw	zero,28(sp)

    while (!(ptr->LSR & UART_LSR_TEMT_MASK)) {
80013536:	a811                	j	8001354a <.L56>

80013538 <.L59>:
        if (retry > HPM_UART_DRV_RETRY_COUNT) {
80013538:	4772                	lw	a4,28(sp)
8001353a:	6785                	lui	a5,0x1
8001353c:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
80013540:	00e7eb63          	bltu	a5,a4,80013556 <.L62>
            break;
        }
        retry++;
80013544:	47f2                	lw	a5,28(sp)
80013546:	0785                	add	a5,a5,1
80013548:	ce3e                	sw	a5,28(sp)

8001354a <.L56>:
    while (!(ptr->LSR & UART_LSR_TEMT_MASK)) {
8001354a:	47b2                	lw	a5,12(sp)
8001354c:	5bdc                	lw	a5,52(a5)
8001354e:	0407f793          	and	a5,a5,64
80013552:	d3fd                	beqz	a5,80013538 <.L59>
80013554:	a011                	j	80013558 <.L58>

80013556 <.L62>:
            break;
80013556:	0001                	nop

80013558 <.L58>:
    }
    if (retry > HPM_UART_DRV_RETRY_COUNT) {
80013558:	4772                	lw	a4,28(sp)
8001355a:	6785                	lui	a5,0x1
8001355c:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
80013560:	00e7f463          	bgeu	a5,a4,80013568 <.L60>
        return status_timeout;
80013564:	478d                	li	a5,3
80013566:	a011                	j	8001356a <.L61>

80013568 <.L60>:
    }

    return status_success;
80013568:	4781                	li	a5,0

8001356a <.L61>:
}
8001356a:	853e                	mv	a0,a5
8001356c:	6105                	add	sp,sp,32
8001356e:	8082                	ret

Disassembly of section .text.femc_sw_reset:

80013570 <femc_sw_reset>:
 * Perform software reset
 *
 * @param[in] ptr FEMC base address
 */
static inline void femc_sw_reset(FEMC_Type *ptr)
{
80013570:	1141                	add	sp,sp,-16
80013572:	c62a                	sw	a0,12(sp)
    ptr->CTRL = FEMC_CTRL_RST_MASK;
80013574:	47b2                	lw	a5,12(sp)
80013576:	4705                	li	a4,1
80013578:	c398                	sw	a4,0(a5)
    while ((ptr->CTRL & (uint32_t) FEMC_CTRL_RST_MASK) != 0) {
8001357a:	0001                	nop

8001357c <.L5>:
8001357c:	47b2                	lw	a5,12(sp)
8001357e:	439c                	lw	a5,0(a5)
80013580:	8b85                	and	a5,a5,1
80013582:	ffed                	bnez	a5,8001357c <.L5>
    }
}
80013584:	0001                	nop
80013586:	0001                	nop
80013588:	0141                	add	sp,sp,16
8001358a:	8082                	ret

Disassembly of section .text.femc_config_delay_cell:

8001358c <femc_config_delay_cell>:
{
8001358c:	1101                	add	sp,sp,-32
8001358e:	c62a                	sw	a0,12(sp)
80013590:	87ae                	mv	a5,a1
80013592:	c232                	sw	a2,4(sp)
80013594:	00f105a3          	sb	a5,11(sp)
    delay_config = (FEMC_DLYCFG_DLYSEL_SET(delay_cell_value) | FEMC_DLYCFG_DLYEN_SET(delay_cell_en));
80013598:	4792                	lw	a5,4(sp)
8001359a:	0786                	sll	a5,a5,0x1
8001359c:	03e7f713          	and	a4,a5,62
800135a0:	00b14783          	lbu	a5,11(sp)
800135a4:	8fd9                	or	a5,a5,a4
800135a6:	ce3e                	sw	a5,28(sp)
    ptr->DLYCFG &= ~FEMC_DLYCFG_OE_MASK;
800135a8:	47b2                	lw	a5,12(sp)
800135aa:	1507a703          	lw	a4,336(a5)
800135ae:	77f9                	lui	a5,0xffffe
800135b0:	17fd                	add	a5,a5,-1 # ffffdfff <__APB_SRAM_segment_end__+0xbf0bfff>
800135b2:	8f7d                	and	a4,a4,a5
800135b4:	47b2                	lw	a5,12(sp)
800135b6:	14e7a823          	sw	a4,336(a5)
    ptr->DLYCFG = delay_config | (delay_config << 8u) | (delay_config << 16u) | (delay_config << 24u);
800135ba:	47f2                	lw	a5,28(sp)
800135bc:	00879713          	sll	a4,a5,0x8
800135c0:	47f2                	lw	a5,28(sp)
800135c2:	8f5d                	or	a4,a4,a5
800135c4:	47f2                	lw	a5,28(sp)
800135c6:	07c2                	sll	a5,a5,0x10
800135c8:	8f5d                	or	a4,a4,a5
800135ca:	47f2                	lw	a5,28(sp)
800135cc:	07e2                	sll	a5,a5,0x18
800135ce:	8f5d                	or	a4,a4,a5
800135d0:	47b2                	lw	a5,12(sp)
800135d2:	14e7a823          	sw	a4,336(a5)
    ptr->DLYCFG |= FEMC_DLYCFG_OE_MASK;
800135d6:	47b2                	lw	a5,12(sp)
800135d8:	1507a703          	lw	a4,336(a5)
800135dc:	6789                	lui	a5,0x2
800135de:	8f5d                	or	a4,a4,a5
800135e0:	47b2                	lw	a5,12(sp)
800135e2:	14e7a823          	sw	a4,336(a5) # 2150 <__APB_SRAM_segment_size__+0x150>
}
800135e6:	0001                	nop
800135e8:	6105                	add	sp,sp,32
800135ea:	8082                	ret

Disassembly of section .text.femc_ip_cmd_done:

800135ec <femc_ip_cmd_done>:
{
800135ec:	1101                	add	sp,sp,-32
800135ee:	c62a                	sw	a0,12(sp)
    uint32_t intr_status = 0;
800135f0:	ce02                	sw	zero,28(sp)
    uint32_t retry = 0;
800135f2:	cc02                	sw	zero,24(sp)

800135f4 <.L10>:
        if (retry > HPM_FEMC_DRV_RETRY_COUNT) {
800135f4:	4762                	lw	a4,24(sp)
800135f6:	6785                	lui	a5,0x1
800135f8:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
800135fc:	00e7ec63          	bltu	a5,a4,80013614 <.L14>
        retry++;
80013600:	47e2                	lw	a5,24(sp)
80013602:	0785                	add	a5,a5,1
80013604:	cc3e                	sw	a5,24(sp)
        intr_status = ptr->INTR
80013606:	47b2                	lw	a5,12(sp)
80013608:	5fdc                	lw	a5,60(a5)
8001360a:	8b8d                	and	a5,a5,3
8001360c:	ce3e                	sw	a5,28(sp)
    } while (intr_status == 0);
8001360e:	47f2                	lw	a5,28(sp)
80013610:	d3f5                	beqz	a5,800135f4 <.L10>
80013612:	a011                	j	80013616 <.L9>

80013614 <.L14>:
            break;
80013614:	0001                	nop

80013616 <.L9>:
    if (retry > HPM_FEMC_DRV_RETRY_COUNT) {
80013616:	4762                	lw	a4,24(sp)
80013618:	6785                	lui	a5,0x1
8001361a:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
8001361e:	00e7f463          	bgeu	a5,a4,80013626 <.L11>
        return status_timeout;
80013622:	478d                	li	a5,3
80013624:	a839                	j	80013642 <.L12>

80013626 <.L11>:
    ptr->INTR |= FEMC_INTR_IPCMDDONE_MASK | FEMC_INTR_IPCMDERR_MASK;
80013626:	47b2                	lw	a5,12(sp)
80013628:	5fdc                	lw	a5,60(a5)
8001362a:	0037e713          	or	a4,a5,3
8001362e:	47b2                	lw	a5,12(sp)
80013630:	dfd8                	sw	a4,60(a5)
    if (intr_status & FEMC_INTR_IPCMDERR_MASK) {
80013632:	47f2                	lw	a5,28(sp)
80013634:	8b89                	and	a5,a5,2
80013636:	c789                	beqz	a5,80013640 <.L13>
        return status_femc_cmd_err;
80013638:	6789                	lui	a5,0x2
8001363a:	32978793          	add	a5,a5,809 # 2329 <__APB_SRAM_segment_size__+0x329>
8001363e:	a011                	j	80013642 <.L12>

80013640 <.L13>:
    return status_success;
80013640:	4781                	li	a5,0

80013642 <.L12>:
}
80013642:	853e                	mv	a0,a5
80013644:	6105                	add	sp,sp,32
80013646:	8082                	ret

Disassembly of section .text.femc_get_typical_sdram_config:

80013648 <femc_get_typical_sdram_config>:
{
80013648:	1141                	add	sp,sp,-16
8001364a:	c62a                	sw	a0,12(sp)
8001364c:	c42e                	sw	a1,8(sp)
    config->col_addr_bits = FEMC_SDRAM_COLUMN_ADDR_9_BITS;
8001364e:	47a2                	lw	a5,8(sp)
80013650:	470d                	li	a4,3
80013652:	00e78623          	sb	a4,12(a5)
    config->cas_latency = FEMC_SDRAM_CAS_LATENCY_3;
80013656:	47a2                	lw	a5,8(sp)
80013658:	470d                	li	a4,3
8001365a:	00e786a3          	sb	a4,13(a5)
    config->bank_num = FEMC_SDRAM_BANK_NUM_4;
8001365e:	47a2                	lw	a5,8(sp)
80013660:	000787a3          	sb	zero,15(a5)
    config->prescaler = HPM_FEMC_DRV_DEFAULT_PRESCALER;
80013664:	47a2                	lw	a5,8(sp)
80013666:	470d                	li	a4,3
80013668:	00e78823          	sb	a4,16(a5)
    config->burst_len_in_byte = 8;
8001366c:	47a2                	lw	a5,8(sp)
8001366e:	4721                	li	a4,8
80013670:	00e78923          	sb	a4,18(a5)
    config->auto_refresh_count_in_one_burst = 1;
80013674:	47a2                	lw	a5,8(sp)
80013676:	4705                	li	a4,1
80013678:	00e78fa3          	sb	a4,31(a5)
    config->precharge_to_act_in_ns = 18;
8001367c:	47a2                	lw	a5,8(sp)
8001367e:	4749                	li	a4,18
80013680:	00e78aa3          	sb	a4,21(a5)
    config->act_to_rw_in_ns = 18;
80013684:	47a2                	lw	a5,8(sp)
80013686:	4749                	li	a4,18
80013688:	00e78b23          	sb	a4,22(a5)
    config->refresh_recover_in_ns = 60;
8001368c:	47a2                	lw	a5,8(sp)
8001368e:	03c00713          	li	a4,60
80013692:	00e78da3          	sb	a4,27(a5)
    config->write_recover_in_ns = 12;
80013696:	47a2                	lw	a5,8(sp)
80013698:	4731                	li	a4,12
8001369a:	00e78ca3          	sb	a4,25(a5)
    config->cke_off_in_ns = 42;
8001369e:	47a2                	lw	a5,8(sp)
800136a0:	02a00713          	li	a4,42
800136a4:	00e789a3          	sb	a4,19(a5)
    config->act_to_precharge_in_ns = 42;
800136a8:	47a2                	lw	a5,8(sp)
800136aa:	02a00713          	li	a4,42
800136ae:	00e78a23          	sb	a4,20(a5)
    config->self_refresh_recover_in_ns = 72;
800136b2:	47a2                	lw	a5,8(sp)
800136b4:	04800713          	li	a4,72
800136b8:	00e78d23          	sb	a4,26(a5)
    config->refresh_to_refresh_in_ns = 60;
800136bc:	47a2                	lw	a5,8(sp)
800136be:	03c00713          	li	a4,60
800136c2:	00e78c23          	sb	a4,24(a5)
    config->act_to_act_in_ns = 12;
800136c6:	47a2                	lw	a5,8(sp)
800136c8:	4731                	li	a4,12
800136ca:	00e78ba3          	sb	a4,23(a5)
    config->idle_timeout_in_ns = 6;
800136ce:	47a2                	lw	a5,8(sp)
800136d0:	4719                	li	a4,6
800136d2:	00e78ea3          	sb	a4,29(a5)
    config->cmd_data_width = 4;
800136d6:	47a2                	lw	a5,8(sp)
800136d8:	4711                	li	a4,4
800136da:	00e78f23          	sb	a4,30(a5)
    config->auto_refresh_cmd_count = 8;
800136de:	47a2                	lw	a5,8(sp)
800136e0:	4721                	li	a4,8
800136e2:	02e78123          	sb	a4,34(a5)
}
800136e6:	0001                	nop
800136e8:	0141                	add	sp,sp,16
800136ea:	8082                	ret

Disassembly of section .text.femc_convert_burst_len:

800136ec <femc_convert_burst_len>:
{
800136ec:	1141                	add	sp,sp,-16
800136ee:	87aa                	mv	a5,a0
800136f0:	00f107a3          	sb	a5,15(sp)
    if ((burst_len_in_byte == 0)
800136f4:	00f14783          	lbu	a5,15(sp)
800136f8:	c791                	beqz	a5,80013704 <.L38>
            || (burst_len_in_byte > FEMC_SDRAM_MAX_BURST_LENGTH_IN_BYTE)) {
800136fa:	00f14703          	lbu	a4,15(sp)
800136fe:	47a1                	li	a5,8
80013700:	00e7f463          	bgeu	a5,a4,80013708 <.L39>

80013704 <.L38>:
        return FEMC_SDRAM_MAX_BURST_LENGTH_IN_BYTE + 1;
80013704:	47a5                	li	a5,9
80013706:	a081                	j	80013746 <.L40>

80013708 <.L39>:
    switch (burst_len_in_byte) {
80013708:	00f14783          	lbu	a5,15(sp)
8001370c:	4721                	li	a4,8
8001370e:	02e78463          	beq	a5,a4,80013736 <.L41>
80013712:	4721                	li	a4,8
80013714:	02f74863          	blt	a4,a5,80013744 <.L42>
80013718:	4709                	li	a4,2
8001371a:	00f74563          	blt	a4,a5,80013724 <.L43>
8001371e:	00f04663          	bgtz	a5,8001372a <.L44>
80013722:	a00d                	j	80013744 <.L42>

80013724 <.L43>:
80013724:	4711                	li	a4,4
80013726:	00e79f63          	bne	a5,a4,80013744 <.L42>

8001372a <.L44>:
        return burst_len_in_byte >> 1;
8001372a:	00f14783          	lbu	a5,15(sp)
8001372e:	8385                	srl	a5,a5,0x1
80013730:	0ff7f793          	zext.b	a5,a5
80013734:	a809                	j	80013746 <.L40>

80013736 <.L41>:
        return (burst_len_in_byte - 1) >> 1;
80013736:	00f14783          	lbu	a5,15(sp)
8001373a:	17fd                	add	a5,a5,-1
8001373c:	8785                	sra	a5,a5,0x1
8001373e:	0ff7f793          	zext.b	a5,a5
80013742:	a011                	j	80013746 <.L40>

80013744 <.L42>:
        return FEMC_SDRAM_MAX_BURST_LENGTH_IN_BYTE + 1;
80013744:	47a5                	li	a5,9

80013746 <.L40>:
}
80013746:	853e                	mv	a0,a5
80013748:	0141                	add	sp,sp,16
8001374a:	8082                	ret

Disassembly of section .text.femc_config_sdram:

8001374c <femc_config_sdram>:

hpm_stat_t femc_config_sdram(FEMC_Type *ptr, uint32_t clk_in_hz, femc_sdram_config_t *config)
{
8001374c:	7139                	add	sp,sp,-64
8001374e:	de06                	sw	ra,60(sp)
80013750:	dc22                	sw	s0,56(sp)
80013752:	c62a                	sw	a0,12(sp)
80013754:	c42e                	sw	a1,8(sp)
80013756:	c232                	sw	a2,4(sp)
    hpm_stat_t err;
    uint32_t prescaler;
    uint32_t refresh_cycle;
    uint32_t clk_in_khz = clk_in_hz / 1000;
80013758:	4722                	lw	a4,8(sp)
8001375a:	3e800793          	li	a5,1000
8001375e:	02f757b3          	divu	a5,a4,a5
80013762:	d03e                	sw	a5,32(sp)
    femc_cmd_t cmd = {0};
80013764:	c802                	sw	zero,16(sp)
80013766:	ca02                	sw	zero,20(sp)
    uint8_t size = femc_convert_actual_size_to_memory_size(config->size_in_byte >> 10);
80013768:	4792                	lw	a5,4(sp)
8001376a:	43dc                	lw	a5,4(a5)
8001376c:	83a9                	srl	a5,a5,0xa
8001376e:	853e                	mv	a0,a5
80013770:	8f3fc0ef          	jal	80010062 <femc_convert_actual_size_to_memory_size>
80013774:	87aa                	mv	a5,a0
80013776:	00f10fa3          	sb	a5,31(sp)
    uint8_t burst_len = femc_convert_burst_len(config->burst_len_in_byte);
8001377a:	4792                	lw	a5,4(sp)
8001377c:	0127c783          	lbu	a5,18(a5)
80013780:	853e                	mv	a0,a5
80013782:	37ad                	jal	800136ec <femc_convert_burst_len>
80013784:	87aa                	mv	a5,a0
80013786:	00f10f23          	sb	a5,30(sp)

    prescaler = ((config->prescaler == 0) ? FEMC_PRESCALER_MAX : config->prescaler);
8001378a:	4792                	lw	a5,4(sp)
8001378c:	0107c783          	lbu	a5,16(a5)
80013790:	c789                	beqz	a5,8001379a <.L49>
80013792:	4792                	lw	a5,4(sp)
80013794:	0107c783          	lbu	a5,16(a5)
80013798:	a019                	j	8001379e <.L50>

8001379a <.L49>:
8001379a:	10000793          	li	a5,256

8001379e <.L50>:
8001379e:	d63e                	sw	a5,44(sp)
    refresh_cycle = clk_in_khz * config->refresh_in_ms / config->refresh_count / (prescaler << 4);
800137a0:	4792                	lw	a5,4(sp)
800137a2:	01c7c783          	lbu	a5,28(a5)
800137a6:	873e                	mv	a4,a5
800137a8:	5782                	lw	a5,32(sp)
800137aa:	02f70733          	mul	a4,a4,a5
800137ae:	4792                	lw	a5,4(sp)
800137b0:	479c                	lw	a5,8(a5)
800137b2:	02f75733          	divu	a4,a4,a5
800137b6:	57b2                	lw	a5,44(sp)
800137b8:	0792                	sll	a5,a5,0x4
800137ba:	02f757b3          	divu	a5,a4,a5
800137be:	d43e                	sw	a5,40(sp)

    if ((prescaler == 0) || (prescaler > FEMC_PRESCALER_MAX)
800137c0:	57b2                	lw	a5,44(sp)
800137c2:	cf89                	beqz	a5,800137dc <.L51>
800137c4:	5732                	lw	a4,44(sp)
800137c6:	10000793          	li	a5,256
800137ca:	00e7e963          	bltu	a5,a4,800137dc <.L51>
            || (refresh_cycle == 0) || (refresh_cycle > FEMC_PRESCALER_MAX)) {
800137ce:	57a2                	lw	a5,40(sp)
800137d0:	c791                	beqz	a5,800137dc <.L51>
800137d2:	5722                	lw	a4,40(sp)
800137d4:	10000793          	li	a5,256
800137d8:	00e7f463          	bgeu	a5,a4,800137e0 <.L52>

800137dc <.L51>:
        return status_invalid_argument;
800137dc:	4789                	li	a5,2
800137de:	ace5                	j	80013ad6 <.L64>

800137e0 <.L52>:
    }

    if (prescaler == FEMC_PRESCALER_MAX) {
800137e0:	5732                	lw	a4,44(sp)
800137e2:	10000793          	li	a5,256
800137e6:	00f71363          	bne	a4,a5,800137ec <.L54>
        prescaler = 0;
800137ea:	d602                	sw	zero,44(sp)

800137ec <.L54>:
    }

    if (refresh_cycle == FEMC_PRESCALER_MAX) {
800137ec:	5722                	lw	a4,40(sp)
800137ee:	10000793          	li	a5,256
800137f2:	00f71363          	bne	a4,a5,800137f8 <.L55>
        refresh_cycle = 0;
800137f6:	d402                	sw	zero,40(sp)

800137f8 <.L55>:
    }

    if (config->cs == 1) {
800137f8:	4792                	lw	a5,4(sp)
800137fa:	00e7c703          	lbu	a4,14(a5)
800137fe:	4785                	li	a5,1
80013800:	00f71a63          	bne	a4,a5,80013814 <.L56>
        ptr->IOCTRL = (ptr->IOCTRL & ~FEMC_IOCTRL_IO_CSX_MASK) | FEMC_IOCTRL_IO_CSX_SET(FEMC_IO_CSX_SDRAM_CS1);
80013804:	47b2                	lw	a5,12(sp)
80013806:	43dc                	lw	a5,4(a5)
80013808:	f0f7f793          	and	a5,a5,-241
8001380c:	0107e713          	or	a4,a5,16
80013810:	47b2                	lw	a5,12(sp)
80013812:	c3d8                	sw	a4,4(a5)

80013814 <.L56>:
    }

    ptr->SDRCTRL0 = FEMC_SDRCTRL0_PORTSZ_SET(config->port_size)
80013814:	4792                	lw	a5,4(sp)
80013816:	0117c783          	lbu	a5,17(a5)
8001381a:	0037f713          	and	a4,a5,3
                  | FEMC_SDRCTRL0_BURSTLEN_SET(burst_len)
8001381e:	01e14783          	lbu	a5,30(sp)
80013822:	0792                	sll	a5,a5,0x4
80013824:	0707f793          	and	a5,a5,112
80013828:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL0_COL_SET(config->col_addr_bits)
8001382a:	4792                	lw	a5,4(sp)
8001382c:	00c7c783          	lbu	a5,12(a5)
80013830:	07a2                	sll	a5,a5,0x8
80013832:	3007f793          	and	a5,a5,768
80013836:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL0_COL8_SET(config->col_addr_bits == FEMC_SDRAM_COLUMN_ADDR_8_BITS)
80013838:	4792                	lw	a5,4(sp)
8001383a:	00c7c683          	lbu	a3,12(a5)
8001383e:	4791                	li	a5,4
80013840:	00f69563          	bne	a3,a5,8001384a <.L57>
80013844:	08000793          	li	a5,128
80013848:	a011                	j	8001384c <.L58>

8001384a <.L57>:
8001384a:	4781                	li	a5,0

8001384c <.L58>:
8001384c:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL0_CAS_SET(config->cas_latency)
8001384e:	4792                	lw	a5,4(sp)
80013850:	00d7c783          	lbu	a5,13(a5)
80013854:	00a79693          	sll	a3,a5,0xa
80013858:	6785                	lui	a5,0x1
8001385a:	c0078793          	add	a5,a5,-1024 # c00 <__NOR_CFG_OPTION_segment_size__>
8001385e:	8ff5                	and	a5,a5,a3
80013860:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL0_BANK2_SET(config->bank_num);
80013862:	4792                	lw	a5,4(sp)
80013864:	00f7c783          	lbu	a5,15(a5)
80013868:	00e79693          	sll	a3,a5,0xe
8001386c:	6791                	lui	a5,0x4
8001386e:	8ff5                	and	a5,a5,a3
80013870:	8f5d                	or	a4,a4,a5
    ptr->SDRCTRL0 = FEMC_SDRCTRL0_PORTSZ_SET(config->port_size)
80013872:	47b2                	lw	a5,12(sp)
80013874:	c3b8                	sw	a4,64(a5)

    ptr->SDRCTRL1 = FEMC_SDRCTRL1_PRE2ACT_SET(ns2cycle(clk_in_hz, config->precharge_to_act_in_ns, FEMC_SDRCTRL1_PRE2ACT_MASK >> FEMC_SDRCTRL1_PRE2ACT_SHIFT))
80013876:	4792                	lw	a5,4(sp)
80013878:	0157c783          	lbu	a5,21(a5) # 4015 <__DLM_segment_used_size__+0x15>
8001387c:	463d                	li	a2,15
8001387e:	85be                	mv	a1,a5
80013880:	4522                	lw	a0,8(sp)
80013882:	833fc0ef          	jal	800100b4 <ns2cycle>
80013886:	87aa                	mv	a5,a0
80013888:	00f7f413          	and	s0,a5,15
                  | FEMC_SDRCTRL1_ACT2RW_SET(ns2cycle(clk_in_hz, config->act_to_rw_in_ns, FEMC_SDRCTRL1_ACT2RW_MASK >> FEMC_SDRCTRL1_ACT2RW_SHIFT))
8001388c:	4792                	lw	a5,4(sp)
8001388e:	0167c783          	lbu	a5,22(a5)
80013892:	463d                	li	a2,15
80013894:	85be                	mv	a1,a5
80013896:	4522                	lw	a0,8(sp)
80013898:	81dfc0ef          	jal	800100b4 <ns2cycle>
8001389c:	87aa                	mv	a5,a0
8001389e:	0792                	sll	a5,a5,0x4
800138a0:	0f07f793          	and	a5,a5,240
800138a4:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL1_RFRC_SET(ns2cycle(clk_in_hz, config->refresh_recover_in_ns, FEMC_SDRCTRL1_RFRC_MASK >> FEMC_SDRCTRL1_RFRC_SHIFT))
800138a6:	4792                	lw	a5,4(sp)
800138a8:	01b7c783          	lbu	a5,27(a5)
800138ac:	467d                	li	a2,31
800138ae:	85be                	mv	a1,a5
800138b0:	4522                	lw	a0,8(sp)
800138b2:	803fc0ef          	jal	800100b4 <ns2cycle>
800138b6:	87aa                	mv	a5,a0
800138b8:	00879713          	sll	a4,a5,0x8
800138bc:	6789                	lui	a5,0x2
800138be:	f0078793          	add	a5,a5,-256 # 1f00 <__NOR_CFG_OPTION_segment_size__+0x1300>
800138c2:	8ff9                	and	a5,a5,a4
800138c4:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL1_WRC_SET(ns2cycle(clk_in_hz, config->write_recover_in_ns, FEMC_SDRCTRL1_WRC_MASK >> FEMC_SDRCTRL1_WRC_SHIFT))
800138c6:	4792                	lw	a5,4(sp)
800138c8:	0197c783          	lbu	a5,25(a5)
800138cc:	461d                	li	a2,7
800138ce:	85be                	mv	a1,a5
800138d0:	4522                	lw	a0,8(sp)
800138d2:	fe2fc0ef          	jal	800100b4 <ns2cycle>
800138d6:	87aa                	mv	a5,a0
800138d8:	00d79713          	sll	a4,a5,0xd
800138dc:	67b9                	lui	a5,0xe
800138de:	8ff9                	and	a5,a5,a4
800138e0:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL1_CKEOFF_SET(ns2cycle(clk_in_hz, config->cke_off_in_ns, FEMC_SDRCTRL1_CKEOFF_MASK >> FEMC_SDRCTRL1_CKEOFF_SHIFT))
800138e2:	4792                	lw	a5,4(sp)
800138e4:	0137c783          	lbu	a5,19(a5) # e013 <__AHB_SRAM_segment_size__+0x6013>
800138e8:	463d                	li	a2,15
800138ea:	85be                	mv	a1,a5
800138ec:	4522                	lw	a0,8(sp)
800138ee:	fc6fc0ef          	jal	800100b4 <ns2cycle>
800138f2:	87aa                	mv	a5,a0
800138f4:	01079713          	sll	a4,a5,0x10
800138f8:	000f07b7          	lui	a5,0xf0
800138fc:	8ff9                	and	a5,a5,a4
800138fe:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL1_ACT2PRE_SET(ns2cycle(clk_in_hz, config->act_to_precharge_in_ns, FEMC_SDRCTRL1_ACT2PRE_MASK >> FEMC_SDRCTRL1_ACT2PRE_SHIFT));
80013900:	4792                	lw	a5,4(sp)
80013902:	0147c783          	lbu	a5,20(a5) # f0014 <__AXI_SRAM_segment_size__+0x30014>
80013906:	463d                	li	a2,15
80013908:	85be                	mv	a1,a5
8001390a:	4522                	lw	a0,8(sp)
8001390c:	fa8fc0ef          	jal	800100b4 <ns2cycle>
80013910:	87aa                	mv	a5,a0
80013912:	01479713          	sll	a4,a5,0x14
80013916:	00f007b7          	lui	a5,0xf00
8001391a:	8ff9                	and	a5,a5,a4
8001391c:	00f46733          	or	a4,s0,a5
    ptr->SDRCTRL1 = FEMC_SDRCTRL1_PRE2ACT_SET(ns2cycle(clk_in_hz, config->precharge_to_act_in_ns, FEMC_SDRCTRL1_PRE2ACT_MASK >> FEMC_SDRCTRL1_PRE2ACT_SHIFT))
80013920:	47b2                	lw	a5,12(sp)
80013922:	c3f8                	sw	a4,68(a5)

    ptr->SDRCTRL2 = FEMC_SDRCTRL2_SRRC_SET(ns2cycle(clk_in_hz, config->self_refresh_recover_in_ns, FEMC_SDRCTRL2_SRRC_MASK >> FEMC_SDRCTRL2_SRRC_SHIFT))
80013924:	4792                	lw	a5,4(sp)
80013926:	01a7c783          	lbu	a5,26(a5) # f0001a <__SDRAM_segment_size__+0x30001a>
8001392a:	0ff00613          	li	a2,255
8001392e:	85be                	mv	a1,a5
80013930:	4522                	lw	a0,8(sp)
80013932:	f82fc0ef          	jal	800100b4 <ns2cycle>
80013936:	87aa                	mv	a5,a0
80013938:	0ff7f413          	zext.b	s0,a5
                  | FEMC_SDRCTRL2_REF2REF_SET(ns2cycle(clk_in_hz, config->refresh_to_refresh_in_ns, FEMC_SDRCTRL2_REF2REF_MASK >> FEMC_SDRCTRL2_REF2REF_SHIFT))
8001393c:	4792                	lw	a5,4(sp)
8001393e:	0187c783          	lbu	a5,24(a5)
80013942:	0ff00613          	li	a2,255
80013946:	85be                	mv	a1,a5
80013948:	4522                	lw	a0,8(sp)
8001394a:	f6afc0ef          	jal	800100b4 <ns2cycle>
8001394e:	87aa                	mv	a5,a0
80013950:	00879713          	sll	a4,a5,0x8
80013954:	67c1                	lui	a5,0x10
80013956:	f0078793          	add	a5,a5,-256 # ff00 <__AHB_SRAM_segment_size__+0x7f00>
8001395a:	8ff9                	and	a5,a5,a4
8001395c:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL2_ACT2ACT_SET(ns2cycle(clk_in_hz, config->act_to_act_in_ns, FEMC_SDRCTRL2_ACT2ACT_MASK >> FEMC_SDRCTRL2_ACT2ACT_SHIFT))
8001395e:	4792                	lw	a5,4(sp)
80013960:	0177c783          	lbu	a5,23(a5)
80013964:	0ff00613          	li	a2,255
80013968:	85be                	mv	a1,a5
8001396a:	4522                	lw	a0,8(sp)
8001396c:	f48fc0ef          	jal	800100b4 <ns2cycle>
80013970:	87aa                	mv	a5,a0
80013972:	01079713          	sll	a4,a5,0x10
80013976:	00ff07b7          	lui	a5,0xff0
8001397a:	8ff9                	and	a5,a5,a4
8001397c:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL2_ITO_SET(ns2cycle(clk_in_hz, config->idle_timeout_in_ns, FEMC_SDRCTRL2_ITO_MASK >> FEMC_SDRCTRL2_ITO_SHIFT));
8001397e:	4792                	lw	a5,4(sp)
80013980:	01d7c783          	lbu	a5,29(a5) # ff001d <__SDRAM_segment_size__+0x3f001d>
80013984:	0ff00613          	li	a2,255
80013988:	85be                	mv	a1,a5
8001398a:	4522                	lw	a0,8(sp)
8001398c:	f28fc0ef          	jal	800100b4 <ns2cycle>
80013990:	87aa                	mv	a5,a0
80013992:	07e2                	sll	a5,a5,0x18
80013994:	00f46733          	or	a4,s0,a5
    ptr->SDRCTRL2 = FEMC_SDRCTRL2_SRRC_SET(ns2cycle(clk_in_hz, config->self_refresh_recover_in_ns, FEMC_SDRCTRL2_SRRC_MASK >> FEMC_SDRCTRL2_SRRC_SHIFT))
80013998:	47b2                	lw	a5,12(sp)
8001399a:	c7b8                	sw	a4,72(a5)

    ptr->SDRCTRL3 = FEMC_SDRCTRL3_PRESCALE_SET(prescaler)
8001399c:	57b2                	lw	a5,44(sp)
8001399e:	00879713          	sll	a4,a5,0x8
800139a2:	67c1                	lui	a5,0x10
800139a4:	17fd                	add	a5,a5,-1 # ffff <__AHB_SRAM_segment_size__+0x7fff>
800139a6:	8f7d                	and	a4,a4,a5
                  | FEMC_SDRCTRL3_RT_SET(refresh_cycle)
800139a8:	57a2                	lw	a5,40(sp)
800139aa:	01079693          	sll	a3,a5,0x10
800139ae:	00ff07b7          	lui	a5,0xff0
800139b2:	8ff5                	and	a5,a5,a3
800139b4:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL3_UT_SET(refresh_cycle)
800139b6:	57a2                	lw	a5,40(sp)
800139b8:	07e2                	sll	a5,a5,0x18
800139ba:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL3_REBL_SET(config->auto_refresh_count_in_one_burst - 1);
800139bc:	4792                	lw	a5,4(sp)
800139be:	01f7c783          	lbu	a5,31(a5) # ff001f <__SDRAM_segment_size__+0x3f001f>
800139c2:	17fd                	add	a5,a5,-1
800139c4:	0786                	sll	a5,a5,0x1
800139c6:	8bb9                	and	a5,a5,14
800139c8:	8f5d                	or	a4,a4,a5
    ptr->SDRCTRL3 = FEMC_SDRCTRL3_PRESCALE_SET(prescaler)
800139ca:	47b2                	lw	a5,12(sp)
800139cc:	c7f8                	sw	a4,76(a5)

    ptr->BR[config->cs] = FEMC_BR_BASE_SET(config->base_address >> FEMC_BR_BASE_SHIFT) | FEMC_BR_SIZE_SET(size) | FEMC_BR_VLD_MASK;
800139ce:	4792                	lw	a5,4(sp)
800139d0:	4398                	lw	a4,0(a5)
800139d2:	77fd                	lui	a5,0xfffff
800139d4:	8f7d                	and	a4,a4,a5
800139d6:	01f14783          	lbu	a5,31(sp)
800139da:	0786                	sll	a5,a5,0x1
800139dc:	03e7f793          	and	a5,a5,62
800139e0:	8fd9                	or	a5,a5,a4
800139e2:	4712                	lw	a4,4(sp)
800139e4:	00e74703          	lbu	a4,14(a4)
800139e8:	863a                	mv	a2,a4
800139ea:	0017e713          	or	a4,a5,1
800139ee:	46b2                	lw	a3,12(sp)
800139f0:	00460793          	add	a5,a2,4
800139f4:	078a                	sll	a5,a5,0x2
800139f6:	97b6                	add	a5,a5,a3
800139f8:	c398                	sw	a4,0(a5)

    /*
     * config delay cell
     */
    femc_config_delay_cell(ptr, !config->delay_cell_disable, config->delay_cell_value);
800139fa:	4792                	lw	a5,4(sp)
800139fc:	0207c783          	lbu	a5,32(a5) # fffff020 <__APB_SRAM_segment_end__+0xbf0d020>
80013a00:	00f037b3          	snez	a5,a5
80013a04:	0ff7f793          	zext.b	a5,a5
80013a08:	0017c793          	xor	a5,a5,1
80013a0c:	0ff7f793          	zext.b	a5,a5
80013a10:	8b85                	and	a5,a5,1
80013a12:	0ff7f713          	zext.b	a4,a5
80013a16:	4792                	lw	a5,4(sp)
80013a18:	0217c783          	lbu	a5,33(a5)
80013a1c:	863e                	mv	a2,a5
80013a1e:	85ba                	mv	a1,a4
80013a20:	4532                	lw	a0,12(sp)
80013a22:	36ad                	jal	8001358c <femc_config_delay_cell>
     *     0b - 4
     *     1b - 1
     *     2b - 2
     *     3b - 3
     */
    ptr->DATSZ = FEMC_DATSZ_DATSZ_SET((config->cmd_data_width & (0x3UL)));
80013a24:	4792                	lw	a5,4(sp)
80013a26:	01e7c783          	lbu	a5,30(a5)
80013a2a:	0037f713          	and	a4,a5,3
80013a2e:	47b2                	lw	a5,12(sp)
80013a30:	08e7aa23          	sw	a4,148(a5)
    ptr->BYTEMSK = 0;
80013a34:	47b2                	lw	a5,12(sp)
80013a36:	0807ac23          	sw	zero,152(a5)

    cmd.opcode = FEMC_CMD_SDRAM_PRECHARGE_ALL;
80013a3a:	47bd                	li	a5,15
80013a3c:	c83e                	sw	a5,16(sp)
    cmd.data = 0;
80013a3e:	ca02                	sw	zero,20(sp)
    err = femc_issue_ip_cmd(ptr, config->base_address, &cmd);
80013a40:	4792                	lw	a5,4(sp)
80013a42:	439c                	lw	a5,0(a5)
80013a44:	0818                	add	a4,sp,16
80013a46:	863a                	mv	a2,a4
80013a48:	85be                	mv	a1,a5
80013a4a:	4532                	lw	a0,12(sp)
80013a4c:	be4fc0ef          	jal	8000fe30 <femc_issue_ip_cmd>
80013a50:	cc2a                	sw	a0,24(sp)
    if (status_success != err) {
80013a52:	47e2                	lw	a5,24(sp)
80013a54:	c399                	beqz	a5,80013a5a <.L59>
        return err;
80013a56:	47e2                	lw	a5,24(sp)
80013a58:	a8bd                	j	80013ad6 <.L64>

80013a5a <.L59>:
    }

    cmd.opcode = FEMC_CMD_SDRAM_AUTO_REFRESH;
80013a5a:	47b1                	li	a5,12
80013a5c:	c83e                	sw	a5,16(sp)

80013a5e <.LBB2>:
    for (uint8_t i = 0; i < config->auto_refresh_cmd_count; i++) {
80013a5e:	020103a3          	sb	zero,39(sp)
80013a62:	a01d                	j	80013a88 <.L60>

80013a64 <.L62>:
        err = femc_issue_ip_cmd(ptr, config->base_address, &cmd);
80013a64:	4792                	lw	a5,4(sp)
80013a66:	439c                	lw	a5,0(a5)
80013a68:	0818                	add	a4,sp,16
80013a6a:	863a                	mv	a2,a4
80013a6c:	85be                	mv	a1,a5
80013a6e:	4532                	lw	a0,12(sp)
80013a70:	bc0fc0ef          	jal	8000fe30 <femc_issue_ip_cmd>
80013a74:	cc2a                	sw	a0,24(sp)
        if (status_success != err) {
80013a76:	47e2                	lw	a5,24(sp)
80013a78:	c399                	beqz	a5,80013a7e <.L61>
            return err;
80013a7a:	47e2                	lw	a5,24(sp)
80013a7c:	a8a9                	j	80013ad6 <.L64>

80013a7e <.L61>:
    for (uint8_t i = 0; i < config->auto_refresh_cmd_count; i++) {
80013a7e:	02714783          	lbu	a5,39(sp)
80013a82:	0785                	add	a5,a5,1
80013a84:	02f103a3          	sb	a5,39(sp)

80013a88 <.L60>:
80013a88:	4792                	lw	a5,4(sp)
80013a8a:	0227c783          	lbu	a5,34(a5)
80013a8e:	02714703          	lbu	a4,39(sp)
80013a92:	fcf769e3          	bltu	a4,a5,80013a64 <.L62>

80013a96 <.LBE2>:
        }
    }

    cmd.opcode = FEMC_CMD_SDRAM_MODE_SET;
80013a96:	800007b7          	lui	a5,0x80000
80013a9a:	07a9                	add	a5,a5,10 # 8000000a <__NONCACHEABLE_RAM_segment_end__+0x3f00000a>
80013a9c:	c83e                	sw	a5,16(sp)
    /* FIXME: the mode register layout definition better to be passed in? */
    cmd.data = (uint32_t)(burst_len | config->cas_latency << 4);
80013a9e:	01e14703          	lbu	a4,30(sp)
80013aa2:	4792                	lw	a5,4(sp)
80013aa4:	00d7c783          	lbu	a5,13(a5)
80013aa8:	0792                	sll	a5,a5,0x4
80013aaa:	8fd9                	or	a5,a5,a4
80013aac:	ca3e                	sw	a5,20(sp)
    err = femc_issue_ip_cmd(ptr, config->base_address, &cmd);
80013aae:	4792                	lw	a5,4(sp)
80013ab0:	439c                	lw	a5,0(a5)
80013ab2:	0818                	add	a4,sp,16
80013ab4:	863a                	mv	a2,a4
80013ab6:	85be                	mv	a1,a5
80013ab8:	4532                	lw	a0,12(sp)
80013aba:	b76fc0ef          	jal	8000fe30 <femc_issue_ip_cmd>
80013abe:	cc2a                	sw	a0,24(sp)
    if (status_success != err) {
80013ac0:	47e2                	lw	a5,24(sp)
80013ac2:	c399                	beqz	a5,80013ac8 <.L63>
        return err;
80013ac4:	47e2                	lw	a5,24(sp)
80013ac6:	a801                	j	80013ad6 <.L64>

80013ac8 <.L63>:
    }
    ptr->SDRCTRL3 |= FEMC_SDRCTRL3_REN_MASK;
80013ac8:	47b2                	lw	a5,12(sp)
80013aca:	47fc                	lw	a5,76(a5)
80013acc:	0017e713          	or	a4,a5,1
80013ad0:	47b2                	lw	a5,12(sp)
80013ad2:	c7f8                	sw	a4,76(a5)

    return status_success;
80013ad4:	4781                	li	a5,0

80013ad6 <.L64>:
}
80013ad6:	853e                	mv	a0,a5
80013ad8:	50f2                	lw	ra,60(sp)
80013ada:	5462                	lw	s0,56(sp)
80013adc:	6121                	add	sp,sp,64
80013ade:	8082                	ret

Disassembly of section .text.write_pmp_cfg:

80013ae0 <write_pmp_cfg>:
{
80013ae0:	1141                	add	sp,sp,-16
80013ae2:	c62a                	sw	a0,12(sp)
80013ae4:	c42e                	sw	a1,8(sp)
    switch (idx) {
80013ae6:	4722                	lw	a4,8(sp)
80013ae8:	478d                	li	a5,3
80013aea:	04f70163          	beq	a4,a5,80013b2c <.L11>
80013aee:	4722                	lw	a4,8(sp)
80013af0:	478d                	li	a5,3
80013af2:	04e7e163          	bltu	a5,a4,80013b34 <.L17>
80013af6:	4722                	lw	a4,8(sp)
80013af8:	4789                	li	a5,2
80013afa:	02f70563          	beq	a4,a5,80013b24 <.L13>
80013afe:	4722                	lw	a4,8(sp)
80013b00:	4789                	li	a5,2
80013b02:	02e7e963          	bltu	a5,a4,80013b34 <.L17>
80013b06:	47a2                	lw	a5,8(sp)
80013b08:	c791                	beqz	a5,80013b14 <.L14>
80013b0a:	4722                	lw	a4,8(sp)
80013b0c:	4785                	li	a5,1
80013b0e:	00f70763          	beq	a4,a5,80013b1c <.L15>
        break;
80013b12:	a00d                	j	80013b34 <.L17>

80013b14 <.L14>:
        write_csr(CSR_PMPCFG0, value);
80013b14:	47b2                	lw	a5,12(sp)
80013b16:	3a079073          	csrw	pmpcfg0,a5
        break;
80013b1a:	a831                	j	80013b36 <.L16>

80013b1c <.L15>:
        write_csr(CSR_PMPCFG1, value);
80013b1c:	47b2                	lw	a5,12(sp)
80013b1e:	3a179073          	csrw	pmpcfg1,a5
        break;
80013b22:	a811                	j	80013b36 <.L16>

80013b24 <.L13>:
        write_csr(CSR_PMPCFG2, value);
80013b24:	47b2                	lw	a5,12(sp)
80013b26:	3a279073          	csrw	pmpcfg2,a5
        break;
80013b2a:	a031                	j	80013b36 <.L16>

80013b2c <.L11>:
        write_csr(CSR_PMPCFG3, value);
80013b2c:	47b2                	lw	a5,12(sp)
80013b2e:	3a379073          	csrw	pmpcfg3,a5
        break;
80013b32:	a011                	j	80013b36 <.L16>

80013b34 <.L17>:
        break;
80013b34:	0001                	nop

80013b36 <.L16>:
}
80013b36:	0001                	nop
80013b38:	0141                	add	sp,sp,16
80013b3a:	8082                	ret

Disassembly of section .text.write_pma_cfg:

80013b3c <write_pma_cfg>:
{
80013b3c:	1141                	add	sp,sp,-16
80013b3e:	c62a                	sw	a0,12(sp)
80013b40:	c42e                	sw	a1,8(sp)
    switch (idx) {
80013b42:	4722                	lw	a4,8(sp)
80013b44:	478d                	li	a5,3
80013b46:	04f70163          	beq	a4,a5,80013b88 <.L81>
80013b4a:	4722                	lw	a4,8(sp)
80013b4c:	478d                	li	a5,3
80013b4e:	04e7e163          	bltu	a5,a4,80013b90 <.L87>
80013b52:	4722                	lw	a4,8(sp)
80013b54:	4789                	li	a5,2
80013b56:	02f70563          	beq	a4,a5,80013b80 <.L83>
80013b5a:	4722                	lw	a4,8(sp)
80013b5c:	4789                	li	a5,2
80013b5e:	02e7e963          	bltu	a5,a4,80013b90 <.L87>
80013b62:	47a2                	lw	a5,8(sp)
80013b64:	c791                	beqz	a5,80013b70 <.L84>
80013b66:	4722                	lw	a4,8(sp)
80013b68:	4785                	li	a5,1
80013b6a:	00f70763          	beq	a4,a5,80013b78 <.L85>
        break;
80013b6e:	a00d                	j	80013b90 <.L87>

80013b70 <.L84>:
        write_csr(CSR_PMACFG0, value);
80013b70:	47b2                	lw	a5,12(sp)
80013b72:	bc079073          	csrw	0xbc0,a5
        break;
80013b76:	a831                	j	80013b92 <.L86>

80013b78 <.L85>:
        write_csr(CSR_PMACFG1, value);
80013b78:	47b2                	lw	a5,12(sp)
80013b7a:	bc179073          	csrw	0xbc1,a5
        break;
80013b7e:	a811                	j	80013b92 <.L86>

80013b80 <.L83>:
        write_csr(CSR_PMACFG2, value);
80013b80:	47b2                	lw	a5,12(sp)
80013b82:	bc279073          	csrw	0xbc2,a5
        break;
80013b86:	a031                	j	80013b92 <.L86>

80013b88 <.L81>:
        write_csr(CSR_PMACFG3, value);
80013b88:	47b2                	lw	a5,12(sp)
80013b8a:	bc379073          	csrw	0xbc3,a5
        break;
80013b8e:	a011                	j	80013b92 <.L86>

80013b90 <.L87>:
        break;
80013b90:	0001                	nop

80013b92 <.L86>:
}
80013b92:	0001                	nop
80013b94:	0141                	add	sp,sp,16
80013b96:	8082                	ret

Disassembly of section .text.pllctl_pll_powerdown:

80013b98 <pllctl_pll_powerdown>:
{
80013b98:	1141                	add	sp,sp,-16
80013b9a:	c62a                	sw	a0,12(sp)
80013b9c:	87ae                	mv	a5,a1
80013b9e:	00f105a3          	sb	a5,11(sp)
    if (pll > (PLLCTL_SOC_PLL_MAX_COUNT - 1)) {
80013ba2:	00b14703          	lbu	a4,11(sp)
80013ba6:	4791                	li	a5,4
80013ba8:	00e7f463          	bgeu	a5,a4,80013bb0 <.L5>
        return status_invalid_argument;
80013bac:	4789                	li	a5,2
80013bae:	a805                	j	80013bde <.L6>

80013bb0 <.L5>:
    ptr->PLL[pll].CFG1 = (ptr->PLL[pll].CFG1 &
80013bb0:	00b14783          	lbu	a5,11(sp)
80013bb4:	4732                	lw	a4,12(sp)
80013bb6:	0785                	add	a5,a5,1
80013bb8:	079e                	sll	a5,a5,0x7
80013bba:	97ba                	add	a5,a5,a4
80013bbc:	43d8                	lw	a4,4(a5)
            | PLLCTL_PLL_CFG1_PLLPD_SW_MASK;
80013bbe:	7a0007b7          	lui	a5,0x7a000
80013bc2:	17fd                	add	a5,a5,-1 # 79ffffff <__NONCACHEABLE_RAM_segment_end__+0x38ffffff>
80013bc4:	00f776b3          	and	a3,a4,a5
    ptr->PLL[pll].CFG1 = (ptr->PLL[pll].CFG1 &
80013bc8:	00b14783          	lbu	a5,11(sp)
            | PLLCTL_PLL_CFG1_PLLPD_SW_MASK;
80013bcc:	02000737          	lui	a4,0x2000
80013bd0:	8f55                	or	a4,a4,a3
    ptr->PLL[pll].CFG1 = (ptr->PLL[pll].CFG1 &
80013bd2:	46b2                	lw	a3,12(sp)
80013bd4:	0785                	add	a5,a5,1
80013bd6:	079e                	sll	a5,a5,0x7
80013bd8:	97b6                	add	a5,a5,a3
80013bda:	c3d8                	sw	a4,4(a5)
    return status_success;
80013bdc:	4781                	li	a5,0

80013bde <.L6>:
}
80013bde:	853e                	mv	a0,a5
80013be0:	0141                	add	sp,sp,16
80013be2:	8082                	ret

Disassembly of section .text.pllctl_pll_is_enabled:

80013be4 <pllctl_pll_is_enabled>:
{
80013be4:	1141                	add	sp,sp,-16
80013be6:	c62a                	sw	a0,12(sp)
80013be8:	87ae                	mv	a5,a1
80013bea:	00f105a3          	sb	a5,11(sp)
    return (ptr->PLL[pll].STATUS & PLLCTL_PLL_STATUS_ENABLE_MASK);
80013bee:	00b14783          	lbu	a5,11(sp)
80013bf2:	4732                	lw	a4,12(sp)
80013bf4:	079e                	sll	a5,a5,0x7
80013bf6:	97ba                	add	a5,a5,a4
80013bf8:	0a07a703          	lw	a4,160(a5)
80013bfc:	080007b7          	lui	a5,0x8000
80013c00:	8ff9                	and	a5,a5,a4
80013c02:	00f037b3          	snez	a5,a5
80013c06:	0ff7f793          	zext.b	a5,a5
}
80013c0a:	853e                	mv	a0,a5
80013c0c:	0141                	add	sp,sp,16
80013c0e:	8082                	ret

Disassembly of section .text.pllctl_pll_is_locked:

80013c10 <pllctl_pll_is_locked>:
 * @param [in] ptr Base address of the PLLCTL peripheral
 * @param [in] pll Index of the PLL to check
 * @return true if PLL is locked, false otherwise
 */
static inline bool pllctl_pll_is_locked(PLLCTL_Type *ptr, uint8_t pll)
{
80013c10:	1141                	add	sp,sp,-16
80013c12:	c62a                	sw	a0,12(sp)
80013c14:	87ae                	mv	a5,a1
80013c16:	00f105a3          	sb	a5,11(sp)
    return ((ptr->PLL[pll].STATUS & PLLCTL_PLL_STATUS_PLL_LOCK_COMB_MASK));
80013c1a:	00b14783          	lbu	a5,11(sp)
80013c1e:	4732                	lw	a4,12(sp)
80013c20:	079e                	sll	a5,a5,0x7
80013c22:	97ba                	add	a5,a5,a4
80013c24:	0a07a783          	lw	a5,160(a5) # 80000a0 <__SHARE_RAM_segment_end__+0x6e800a0>
80013c28:	8b89                	and	a5,a5,2
80013c2a:	00f037b3          	snez	a5,a5
80013c2e:	0ff7f793          	zext.b	a5,a5
}
80013c32:	853e                	mv	a0,a5
80013c34:	0141                	add	sp,sp,16
80013c36:	8082                	ret

Disassembly of section .text.pllctl_init_int_pll_with_freq:

80013c38 <pllctl_init_int_pll_with_freq>:
    return status_success;
}

hpm_stat_t pllctl_init_int_pll_with_freq(PLLCTL_Type *ptr, uint8_t pll,
                                    uint32_t freq_in_hz)
{
80013c38:	7179                	add	sp,sp,-48
80013c3a:	d606                	sw	ra,44(sp)
80013c3c:	c62a                	sw	a0,12(sp)
80013c3e:	87ae                	mv	a5,a1
80013c40:	c232                	sw	a2,4(sp)
80013c42:	00f105a3          	sb	a5,11(sp)
    if ((ptr == NULL) || (pll >= PLLCTL_SOC_PLL_MAX_COUNT)) {
80013c46:	47b2                	lw	a5,12(sp)
80013c48:	c791                	beqz	a5,80013c54 <.L33>
80013c4a:	00b14703          	lbu	a4,11(sp)
80013c4e:	4791                	li	a5,4
80013c50:	00e7f463          	bgeu	a5,a4,80013c58 <.L34>

80013c54 <.L33>:
        return status_invalid_argument;
80013c54:	4789                	li	a5,2
80013c56:	ac2d                	j	80013e90 <.L35>

80013c58 <.L34>:
    }
    uint32_t freq, fbdiv, refdiv, postdiv;
    if ((freq_in_hz < PLLCTL_PLL_VCO_FREQ_MIN)
80013c58:	4712                	lw	a4,4(sp)
80013c5a:	165a17b7          	lui	a5,0x165a1
80013c5e:	bbf78793          	add	a5,a5,-1089 # 165a0bbf <__SHARE_RAM_segment_end__+0x15420bbf>
80013c62:	00e7f963          	bgeu	a5,a4,80013c74 <.L36>
            || (freq_in_hz > PLLCTL_PLL_VCO_FREQ_MAX)) {
80013c66:	4712                	lw	a4,4(sp)
80013c68:	832157b7          	lui	a5,0x83215
80013c6c:	60078793          	add	a5,a5,1536 # 83215600 <__FLASH_segment_end__+0x2a15600>
80013c70:	00e7f463          	bgeu	a5,a4,80013c78 <.L37>

80013c74 <.L36>:
        return status_invalid_argument;
80013c74:	4789                	li	a5,2
80013c76:	ac29                	j	80013e90 <.L35>

80013c78 <.L37>:
    }

    freq = freq_in_hz;
80013c78:	4792                	lw	a5,4(sp)
80013c7a:	ca3e                	sw	a5,20(sp)
    refdiv = PLLCTL_PLL_CFG0_REFDIV_GET(ptr->PLL[pll].CFG0);
80013c7c:	00b14783          	lbu	a5,11(sp)
80013c80:	4732                	lw	a4,12(sp)
80013c82:	0785                	add	a5,a5,1
80013c84:	079e                	sll	a5,a5,0x7
80013c86:	97ba                	add	a5,a5,a4
80013c88:	439c                	lw	a5,0(a5)
80013c8a:	83e1                	srl	a5,a5,0x18
80013c8c:	03f7f793          	and	a5,a5,63
80013c90:	cc3e                	sw	a5,24(sp)
    postdiv = PLLCTL_PLL_CFG0_POSTDIV1_GET(ptr->PLL[pll].CFG0);
80013c92:	00b14783          	lbu	a5,11(sp)
80013c96:	4732                	lw	a4,12(sp)
80013c98:	0785                	add	a5,a5,1
80013c9a:	079e                	sll	a5,a5,0x7
80013c9c:	97ba                	add	a5,a5,a4
80013c9e:	439c                	lw	a5,0(a5)
80013ca0:	83d1                	srl	a5,a5,0x14
80013ca2:	8b9d                	and	a5,a5,7
80013ca4:	c83e                	sw	a5,16(sp)
    fbdiv = freq / (PLLCTL_SOC_PLL_REFCLK_FREQ / (refdiv * postdiv));
80013ca6:	4762                	lw	a4,24(sp)
80013ca8:	47c2                	lw	a5,16(sp)
80013caa:	02f707b3          	mul	a5,a4,a5
80013cae:	016e3737          	lui	a4,0x16e3
80013cb2:	60070713          	add	a4,a4,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
80013cb6:	02f757b3          	divu	a5,a4,a5
80013cba:	4752                	lw	a4,20(sp)
80013cbc:	02f757b3          	divu	a5,a4,a5
80013cc0:	ce3e                	sw	a5,28(sp)
    if (fbdiv > PLLCTL_INT_PLL_MAX_FBDIV) {
80013cc2:	4772                	lw	a4,28(sp)
80013cc4:	6785                	lui	a5,0x1
80013cc6:	96078793          	add	a5,a5,-1696 # 960 <__ILM_segment_used_end__+0x382>
80013cca:	04e7f163          	bgeu	a5,a4,80013d0c <.L38>
        /* current refdiv can't be used for the given frequency */
        refdiv--;
80013cce:	47e2                	lw	a5,24(sp)
80013cd0:	17fd                	add	a5,a5,-1
80013cd2:	cc3e                	sw	a5,24(sp)

80013cd4 <.L42>:
        do {
            fbdiv = freq / (PLLCTL_SOC_PLL_REFCLK_FREQ / (refdiv * postdiv));
80013cd4:	4762                	lw	a4,24(sp)
80013cd6:	47c2                	lw	a5,16(sp)
80013cd8:	02f707b3          	mul	a5,a4,a5
80013cdc:	016e3737          	lui	a4,0x16e3
80013ce0:	60070713          	add	a4,a4,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
80013ce4:	02f757b3          	divu	a5,a4,a5
80013ce8:	4752                	lw	a4,20(sp)
80013cea:	02f757b3          	divu	a5,a4,a5
80013cee:	ce3e                	sw	a5,28(sp)
            if (fbdiv > PLLCTL_INT_PLL_MAX_FBDIV) {
80013cf0:	4772                	lw	a4,28(sp)
80013cf2:	6785                	lui	a5,0x1
80013cf4:	96078793          	add	a5,a5,-1696 # 960 <__ILM_segment_used_end__+0x382>
80013cf8:	04e7fc63          	bgeu	a5,a4,80013d50 <.L54>
                refdiv--;
80013cfc:	47e2                	lw	a5,24(sp)
80013cfe:	17fd                	add	a5,a5,-1
80013d00:	cc3e                	sw	a5,24(sp)
            } else {
                break;
            }
        } while (refdiv > PLLCTL_PLL_MIN_REFDIV);
80013d02:	4762                	lw	a4,24(sp)
80013d04:	4785                	li	a5,1
80013d06:	fce7e7e3          	bltu	a5,a4,80013cd4 <.L42>
80013d0a:	a0b1                	j	80013d56 <.L43>

80013d0c <.L38>:
    } else if (fbdiv < PLLCTL_INT_PLL_MIN_FBDIV) {
80013d0c:	4772                	lw	a4,28(sp)
80013d0e:	47bd                	li	a5,15
80013d10:	04e7e363          	bltu	a5,a4,80013d56 <.L43>
        /* current refdiv can't be used for the given frequency */
        refdiv++;
80013d14:	47e2                	lw	a5,24(sp)
80013d16:	0785                	add	a5,a5,1
80013d18:	cc3e                	sw	a5,24(sp)

80013d1a <.L46>:
        do {
            fbdiv = freq / (PLLCTL_SOC_PLL_REFCLK_FREQ / (refdiv * postdiv));
80013d1a:	4762                	lw	a4,24(sp)
80013d1c:	47c2                	lw	a5,16(sp)
80013d1e:	02f707b3          	mul	a5,a4,a5
80013d22:	016e3737          	lui	a4,0x16e3
80013d26:	60070713          	add	a4,a4,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
80013d2a:	02f757b3          	divu	a5,a4,a5
80013d2e:	4752                	lw	a4,20(sp)
80013d30:	02f757b3          	divu	a5,a4,a5
80013d34:	ce3e                	sw	a5,28(sp)
            if (fbdiv < PLLCTL_INT_PLL_MIN_FBDIV) {
80013d36:	4772                	lw	a4,28(sp)
80013d38:	47bd                	li	a5,15
80013d3a:	00e7ed63          	bltu	a5,a4,80013d54 <.L55>
                refdiv++;
80013d3e:	47e2                	lw	a5,24(sp)
80013d40:	0785                	add	a5,a5,1
80013d42:	cc3e                	sw	a5,24(sp)
            } else {
                break;
            }
        } while (refdiv < PLLCTL_PLL_MAX_REFDIV);
80013d44:	4762                	lw	a4,24(sp)
80013d46:	03e00793          	li	a5,62
80013d4a:	fce7f8e3          	bgeu	a5,a4,80013d1a <.L46>
80013d4e:	a021                	j	80013d56 <.L43>

80013d50 <.L54>:
                break;
80013d50:	0001                	nop
80013d52:	a011                	j	80013d56 <.L43>

80013d54 <.L55>:
                break;
80013d54:	0001                	nop

80013d56 <.L43>:
    }

    if ((refdiv > PLLCTL_PLL_MAX_REFDIV)
80013d56:	4762                	lw	a4,24(sp)
80013d58:	03f00793          	li	a5,63
80013d5c:	02e7eb63          	bltu	a5,a4,80013d92 <.L47>
            || (refdiv < PLLCTL_PLL_MIN_REFDIV)
80013d60:	47e2                	lw	a5,24(sp)
80013d62:	cb85                	beqz	a5,80013d92 <.L47>
            || (fbdiv > PLLCTL_INT_PLL_MAX_FBDIV)
80013d64:	4772                	lw	a4,28(sp)
80013d66:	6785                	lui	a5,0x1
80013d68:	96078793          	add	a5,a5,-1696 # 960 <__ILM_segment_used_end__+0x382>
80013d6c:	02e7e363          	bltu	a5,a4,80013d92 <.L47>
            || (fbdiv < PLLCTL_INT_PLL_MIN_FBDIV)
80013d70:	4772                	lw	a4,28(sp)
80013d72:	47bd                	li	a5,15
80013d74:	00e7ff63          	bgeu	a5,a4,80013d92 <.L47>
            || (((PLLCTL_SOC_PLL_REFCLK_FREQ / refdiv) < PLLCTL_INT_PLL_MIN_REF))) {
80013d78:	016e37b7          	lui	a5,0x16e3
80013d7c:	60078713          	add	a4,a5,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
80013d80:	47e2                	lw	a5,24(sp)
80013d82:	02f75733          	divu	a4,a4,a5
80013d86:	000f47b7          	lui	a5,0xf4
80013d8a:	23f78793          	add	a5,a5,575 # f423f <__AXI_SRAM_segment_size__+0x3423f>
80013d8e:	00e7e663          	bltu	a5,a4,80013d9a <.L48>

80013d92 <.L47>:
        return status_pllctl_out_of_range;
80013d92:	6799                	lui	a5,0x6
80013d94:	9da78793          	add	a5,a5,-1574 # 59da <__DLM_segment_used_size__+0x19da>
80013d98:	a8e5                	j	80013e90 <.L35>

80013d9a <.L48>:
    }

    if (!(ptr->PLL[pll].CFG0 & PLLCTL_PLL_CFG0_DSMPD_MASK)) {
80013d9a:	00b14783          	lbu	a5,11(sp)
80013d9e:	4732                	lw	a4,12(sp)
80013da0:	0785                	add	a5,a5,1
80013da2:	079e                	sll	a5,a5,0x7
80013da4:	97ba                	add	a5,a5,a4
80013da6:	439c                	lw	a5,0(a5)
80013da8:	8ba1                	and	a5,a5,8
80013daa:	e795                	bnez	a5,80013dd6 <.L49>
        /* it was at frac mode, then it needs to be power down */
        pllctl_pll_powerdown(ptr, pll);
80013dac:	00b14783          	lbu	a5,11(sp)
80013db0:	85be                	mv	a1,a5
80013db2:	4532                	lw	a0,12(sp)
80013db4:	33d5                	jal	80013b98 <pllctl_pll_powerdown>
        ptr->PLL[pll].CFG0 |= PLLCTL_PLL_CFG0_DSMPD_MASK;
80013db6:	00b14783          	lbu	a5,11(sp)
80013dba:	4732                	lw	a4,12(sp)
80013dbc:	0785                	add	a5,a5,1
80013dbe:	079e                	sll	a5,a5,0x7
80013dc0:	97ba                	add	a5,a5,a4
80013dc2:	4398                	lw	a4,0(a5)
80013dc4:	00b14783          	lbu	a5,11(sp)
80013dc8:	00876713          	or	a4,a4,8
80013dcc:	46b2                	lw	a3,12(sp)
80013dce:	0785                	add	a5,a5,1
80013dd0:	079e                	sll	a5,a5,0x7
80013dd2:	97b6                	add	a5,a5,a3
80013dd4:	c398                	sw	a4,0(a5)

80013dd6 <.L49>:
    }

    if (PLLCTL_PLL_CFG0_REFDIV_GET(ptr->PLL[pll].CFG0) != refdiv) {
80013dd6:	00b14783          	lbu	a5,11(sp)
80013dda:	4732                	lw	a4,12(sp)
80013ddc:	0785                	add	a5,a5,1
80013dde:	079e                	sll	a5,a5,0x7
80013de0:	97ba                	add	a5,a5,a4
80013de2:	439c                	lw	a5,0(a5)
80013de4:	83e1                	srl	a5,a5,0x18
80013de6:	03f7f793          	and	a5,a5,63
80013dea:	4762                	lw	a4,24(sp)
80013dec:	04f70163          	beq	a4,a5,80013e2e <.L50>
        /* if refdiv is different, it needs to be power down */
        pllctl_pll_powerdown(ptr, pll);
80013df0:	00b14783          	lbu	a5,11(sp)
80013df4:	85be                	mv	a1,a5
80013df6:	4532                	lw	a0,12(sp)
80013df8:	3345                	jal	80013b98 <pllctl_pll_powerdown>
        ptr->PLL[pll].CFG0 = (ptr->PLL[pll].CFG0 & ~PLLCTL_PLL_CFG0_REFDIV_MASK)
80013dfa:	00b14783          	lbu	a5,11(sp)
80013dfe:	4732                	lw	a4,12(sp)
80013e00:	0785                	add	a5,a5,1
80013e02:	079e                	sll	a5,a5,0x7
80013e04:	97ba                	add	a5,a5,a4
80013e06:	4398                	lw	a4,0(a5)
80013e08:	c10007b7          	lui	a5,0xc1000
80013e0c:	17fd                	add	a5,a5,-1 # c0ffffff <__FLASH_segment_end__+0x407fffff>
80013e0e:	00f776b3          	and	a3,a4,a5
            | PLLCTL_PLL_CFG0_REFDIV_SET(refdiv);
80013e12:	47e2                	lw	a5,24(sp)
80013e14:	01879713          	sll	a4,a5,0x18
80013e18:	3f0007b7          	lui	a5,0x3f000
80013e1c:	8f7d                	and	a4,a4,a5
        ptr->PLL[pll].CFG0 = (ptr->PLL[pll].CFG0 & ~PLLCTL_PLL_CFG0_REFDIV_MASK)
80013e1e:	00b14783          	lbu	a5,11(sp)
            | PLLCTL_PLL_CFG0_REFDIV_SET(refdiv);
80013e22:	8f55                	or	a4,a4,a3
        ptr->PLL[pll].CFG0 = (ptr->PLL[pll].CFG0 & ~PLLCTL_PLL_CFG0_REFDIV_MASK)
80013e24:	46b2                	lw	a3,12(sp)
80013e26:	0785                	add	a5,a5,1 # 3f000001 <__SHARE_RAM_segment_end__+0x3de80001>
80013e28:	079e                	sll	a5,a5,0x7
80013e2a:	97b6                	add	a5,a5,a3
80013e2c:	c398                	sw	a4,0(a5)

80013e2e <.L50>:
    }

    ptr->PLL[pll].CFG2 = (ptr->PLL[pll].CFG2 & ~(PLLCTL_PLL_CFG2_FBDIV_INT_MASK)) | PLLCTL_PLL_CFG2_FBDIV_INT_SET(fbdiv);
80013e2e:	00b14783          	lbu	a5,11(sp)
80013e32:	4732                	lw	a4,12(sp)
80013e34:	0785                	add	a5,a5,1
80013e36:	079e                	sll	a5,a5,0x7
80013e38:	97ba                	add	a5,a5,a4
80013e3a:	4798                	lw	a4,8(a5)
80013e3c:	77fd                	lui	a5,0xfffff
80013e3e:	00f776b3          	and	a3,a4,a5
80013e42:	4772                	lw	a4,28(sp)
80013e44:	6785                	lui	a5,0x1
80013e46:	17fd                	add	a5,a5,-1 # fff <__NOR_CFG_OPTION_segment_size__+0x3ff>
80013e48:	8f7d                	and	a4,a4,a5
80013e4a:	00b14783          	lbu	a5,11(sp)
80013e4e:	8f55                	or	a4,a4,a3
80013e50:	46b2                	lw	a3,12(sp)
80013e52:	0785                	add	a5,a5,1
80013e54:	079e                	sll	a5,a5,0x7
80013e56:	97b6                	add	a5,a5,a3
80013e58:	c798                	sw	a4,8(a5)

    pllctl_pll_poweron(ptr, pll);
80013e5a:	00b14783          	lbu	a5,11(sp)
80013e5e:	85be                	mv	a1,a5
80013e60:	4532                	lw	a0,12(sp)
80013e62:	fa4fc0ef          	jal	80010606 <pllctl_pll_poweron>

    while (pllctl_pll_is_enabled(ptr, pll) && !pllctl_pll_is_locked(ptr, pll)) {
80013e66:	a011                	j	80013e6a <.L51>

80013e68 <.L53>:
        NOP();
80013e68:	0001                	nop

80013e6a <.L51>:
    while (pllctl_pll_is_enabled(ptr, pll) && !pllctl_pll_is_locked(ptr, pll)) {
80013e6a:	00b14783          	lbu	a5,11(sp)
80013e6e:	85be                	mv	a1,a5
80013e70:	4532                	lw	a0,12(sp)
80013e72:	3b8d                	jal	80013be4 <pllctl_pll_is_enabled>
80013e74:	87aa                	mv	a5,a0
80013e76:	cf81                	beqz	a5,80013e8e <.L52>
80013e78:	00b14783          	lbu	a5,11(sp)
80013e7c:	85be                	mv	a1,a5
80013e7e:	4532                	lw	a0,12(sp)
80013e80:	3b41                	jal	80013c10 <pllctl_pll_is_locked>
80013e82:	87aa                	mv	a5,a0
80013e84:	0017c793          	xor	a5,a5,1
80013e88:	0ff7f793          	zext.b	a5,a5
80013e8c:	fff1                	bnez	a5,80013e68 <.L53>

80013e8e <.L52>:
    }
    return status_success;
80013e8e:	4781                	li	a5,0

80013e90 <.L35>:
}
80013e90:	853e                	mv	a0,a5
80013e92:	50b2                	lw	ra,44(sp)
80013e94:	6145                	add	sp,sp,48
80013e96:	8082                	ret

Disassembly of section .text.pllctl_get_pll_freq_in_hz:

80013e98 <pllctl_get_pll_freq_in_hz>:
    }
    return status_success;
}

uint32_t pllctl_get_pll_freq_in_hz(PLLCTL_Type *ptr, uint8_t pll)
{
80013e98:	715d                	add	sp,sp,-80
80013e9a:	c686                	sw	ra,76(sp)
80013e9c:	c4a2                	sw	s0,72(sp)
80013e9e:	c2a6                	sw	s1,68(sp)
80013ea0:	c0ca                	sw	s2,64(sp)
80013ea2:	de4e                	sw	s3,60(sp)
80013ea4:	c62a                	sw	a0,12(sp)
80013ea6:	87ae                	mv	a5,a1
80013ea8:	00f105a3          	sb	a5,11(sp)
    if ((ptr == NULL) || (pll >= PLLCTL_SOC_PLL_MAX_COUNT)) {
80013eac:	47b2                	lw	a5,12(sp)
80013eae:	c791                	beqz	a5,80013eba <.L79>
80013eb0:	00b14703          	lbu	a4,11(sp)
80013eb4:	4791                	li	a5,4
80013eb6:	00e7f463          	bgeu	a5,a4,80013ebe <.L80>

80013eba <.L79>:
        return status_invalid_argument;
80013eba:	4789                	li	a5,2
80013ebc:	aa35                	j	80013ff8 <.L81>

80013ebe <.L80>:
    }
    uint32_t fbdiv, frac, refdiv, postdiv, refclk, freq;
    if (ptr->PLL[pll].CFG1 & PLLCTL_PLL_CFG1_PLLPD_SW_MASK) {
80013ebe:	00b14783          	lbu	a5,11(sp)
80013ec2:	4732                	lw	a4,12(sp)
80013ec4:	0785                	add	a5,a5,1
80013ec6:	079e                	sll	a5,a5,0x7
80013ec8:	97ba                	add	a5,a5,a4
80013eca:	43d8                	lw	a4,4(a5)
80013ecc:	020007b7          	lui	a5,0x2000
80013ed0:	8ff9                	and	a5,a5,a4
80013ed2:	c399                	beqz	a5,80013ed8 <.L82>
        /* pll is powered down */
        return 0;
80013ed4:	4781                	li	a5,0
80013ed6:	a20d                	j	80013ff8 <.L81>

80013ed8 <.L82>:
    }

    refdiv = PLLCTL_PLL_CFG0_REFDIV_GET(ptr->PLL[pll].CFG0);
80013ed8:	00b14783          	lbu	a5,11(sp)
80013edc:	4732                	lw	a4,12(sp)
80013ede:	0785                	add	a5,a5,1 # 2000001 <__SHARE_RAM_segment_end__+0xe80001>
80013ee0:	079e                	sll	a5,a5,0x7
80013ee2:	97ba                	add	a5,a5,a4
80013ee4:	439c                	lw	a5,0(a5)
80013ee6:	83e1                	srl	a5,a5,0x18
80013ee8:	03f7f793          	and	a5,a5,63
80013eec:	d43e                	sw	a5,40(sp)
    postdiv = PLLCTL_PLL_CFG0_POSTDIV1_GET(ptr->PLL[pll].CFG0);
80013eee:	00b14783          	lbu	a5,11(sp)
80013ef2:	4732                	lw	a4,12(sp)
80013ef4:	0785                	add	a5,a5,1
80013ef6:	079e                	sll	a5,a5,0x7
80013ef8:	97ba                	add	a5,a5,a4
80013efa:	439c                	lw	a5,0(a5)
80013efc:	83d1                	srl	a5,a5,0x14
80013efe:	8b9d                	and	a5,a5,7
80013f00:	d23e                	sw	a5,36(sp)
    refclk = PLLCTL_SOC_PLL_REFCLK_FREQ / (refdiv * postdiv);
80013f02:	5722                	lw	a4,40(sp)
80013f04:	5792                	lw	a5,36(sp)
80013f06:	02f707b3          	mul	a5,a4,a5
80013f0a:	016e3737          	lui	a4,0x16e3
80013f0e:	60070713          	add	a4,a4,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
80013f12:	02f757b3          	divu	a5,a4,a5
80013f16:	d03e                	sw	a5,32(sp)

    if (ptr->PLL[pll].CFG0 & PLLCTL_PLL_CFG0_DSMPD_MASK) {
80013f18:	00b14783          	lbu	a5,11(sp)
80013f1c:	4732                	lw	a4,12(sp)
80013f1e:	0785                	add	a5,a5,1
80013f20:	079e                	sll	a5,a5,0x7
80013f22:	97ba                	add	a5,a5,a4
80013f24:	439c                	lw	a5,0(a5)
80013f26:	8ba1                	and	a5,a5,8
80013f28:	c395                	beqz	a5,80013f4c <.L83>
        /* pll int mode */
        fbdiv = PLLCTL_PLL_CFG2_FBDIV_INT_GET(ptr->PLL[pll].CFG2);
80013f2a:	00b14783          	lbu	a5,11(sp)
80013f2e:	4732                	lw	a4,12(sp)
80013f30:	0785                	add	a5,a5,1
80013f32:	079e                	sll	a5,a5,0x7
80013f34:	97ba                	add	a5,a5,a4
80013f36:	4798                	lw	a4,8(a5)
80013f38:	6785                	lui	a5,0x1
80013f3a:	17fd                	add	a5,a5,-1 # fff <__NOR_CFG_OPTION_segment_size__+0x3ff>
80013f3c:	8ff9                	and	a5,a5,a4
80013f3e:	ce3e                	sw	a5,28(sp)
        freq = refclk * fbdiv;
80013f40:	5702                	lw	a4,32(sp)
80013f42:	47f2                	lw	a5,28(sp)
80013f44:	02f707b3          	mul	a5,a4,a5
80013f48:	d63e                	sw	a5,44(sp)
80013f4a:	a075                	j	80013ff6 <.L84>

80013f4c <.L83>:
    } else {
        /* pll frac mode */
        fbdiv = PLLCTL_PLL_FREQ_FBDIV_FRAC_GET(ptr->PLL[pll].FREQ);
80013f4c:	00b14783          	lbu	a5,11(sp)
80013f50:	4732                	lw	a4,12(sp)
80013f52:	0785                	add	a5,a5,1
80013f54:	079e                	sll	a5,a5,0x7
80013f56:	97ba                	add	a5,a5,a4
80013f58:	47dc                	lw	a5,12(a5)
80013f5a:	0ff7f793          	zext.b	a5,a5
80013f5e:	ce3e                	sw	a5,28(sp)
        frac = PLLCTL_PLL_FREQ_FRAC_GET(ptr->PLL[pll].FREQ);
80013f60:	00b14783          	lbu	a5,11(sp)
80013f64:	4732                	lw	a4,12(sp)
80013f66:	0785                	add	a5,a5,1
80013f68:	079e                	sll	a5,a5,0x7
80013f6a:	97ba                	add	a5,a5,a4
80013f6c:	47dc                	lw	a5,12(a5)
80013f6e:	0087d713          	srl	a4,a5,0x8
80013f72:	010007b7          	lui	a5,0x1000
80013f76:	17fd                	add	a5,a5,-1 # ffffff <__SDRAM_segment_size__+0x3fffff>
80013f78:	8ff9                	and	a5,a5,a4
80013f7a:	cc3e                	sw	a5,24(sp)
        freq = (uint32_t)((refclk * (fbdiv + ((double) frac / (1 << 24)))) + 0.5);
80013f7c:	5502                	lw	a0,32(sp)
80013f7e:	0da010ef          	jal	80015058 <__floatunsidf>
80013f82:	842a                	mv	s0,a0
80013f84:	84ae                	mv	s1,a1
80013f86:	4572                	lw	a0,28(sp)
80013f88:	0d0010ef          	jal	80015058 <__floatunsidf>
80013f8c:	892a                	mv	s2,a0
80013f8e:	89ae                	mv	s3,a1
80013f90:	4562                	lw	a0,24(sp)
80013f92:	0c6010ef          	jal	80015058 <__floatunsidf>
80013f96:	872a                	mv	a4,a0
80013f98:	87ae                	mv	a5,a1
80013f9a:	800036b7          	lui	a3,0x80003
80013f9e:	0906a603          	lw	a2,144(a3) # 80003090 <.LC1>
80013fa2:	0946a683          	lw	a3,148(a3)
80013fa6:	853a                	mv	a0,a4
80013fa8:	85be                	mv	a1,a5
80013faa:	663000ef          	jal	80014e0c <__divdf3>
80013fae:	872a                	mv	a4,a0
80013fb0:	87ae                	mv	a5,a1
80013fb2:	863a                	mv	a2,a4
80013fb4:	86be                	mv	a3,a5
80013fb6:	854a                	mv	a0,s2
80013fb8:	85ce                	mv	a1,s3
80013fba:	0bb000ef          	jal	80014874 <__adddf3>
80013fbe:	872a                	mv	a4,a0
80013fc0:	87ae                	mv	a5,a1
80013fc2:	863a                	mv	a2,a4
80013fc4:	86be                	mv	a3,a5
80013fc6:	8522                	mv	a0,s0
80013fc8:	85a6                	mv	a1,s1
80013fca:	433000ef          	jal	80014bfc <__muldf3>
80013fce:	872a                	mv	a4,a0
80013fd0:	87ae                	mv	a5,a1
80013fd2:	853a                	mv	a0,a4
80013fd4:	85be                	mv	a1,a5
80013fd6:	800037b7          	lui	a5,0x80003
80013fda:	0987a603          	lw	a2,152(a5) # 80003098 <.LC2>
80013fde:	09c7a683          	lw	a3,156(a5)
80013fe2:	093000ef          	jal	80014874 <__adddf3>
80013fe6:	872a                	mv	a4,a0
80013fe8:	87ae                	mv	a5,a1
80013fea:	853a                	mv	a0,a4
80013fec:	85be                	mv	a1,a5
80013fee:	a0efd0ef          	jal	800111fc <__fixunsdfsi>
80013ff2:	87aa                	mv	a5,a0
80013ff4:	d63e                	sw	a5,44(sp)

80013ff6 <.L84>:
    }
    return freq;
80013ff6:	57b2                	lw	a5,44(sp)

80013ff8 <.L81>:
}
80013ff8:	853e                	mv	a0,a5
80013ffa:	40b6                	lw	ra,76(sp)
80013ffc:	4426                	lw	s0,72(sp)
80013ffe:	4496                	lw	s1,68(sp)
80014000:	4906                	lw	s2,64(sp)
80014002:	59f2                	lw	s3,60(sp)
80014004:	6161                	add	sp,sp,80
80014006:	8082                	ret

Disassembly of section .text.can_reset:

80014008 <can_reset>:
{
80014008:	1141                	add	sp,sp,-16
8001400a:	c62a                	sw	a0,12(sp)
8001400c:	87ae                	mv	a5,a1
8001400e:	00f105a3          	sb	a5,11(sp)
    if (enable) {
80014012:	00b14783          	lbu	a5,11(sp)
80014016:	cb91                	beqz	a5,8001402a <.L2>
        base->CMD_STA_CMD_CTRL |= CAN_CMD_STA_CMD_CTRL_RESET_MASK;
80014018:	47b2                	lw	a5,12(sp)
8001401a:	0a07a783          	lw	a5,160(a5)
8001401e:	0807e713          	or	a4,a5,128
80014022:	47b2                	lw	a5,12(sp)
80014024:	0ae7a023          	sw	a4,160(a5)
}
80014028:	a809                	j	8001403a <.L4>

8001402a <.L2>:
        base->CMD_STA_CMD_CTRL &= ~CAN_CMD_STA_CMD_CTRL_RESET_MASK;
8001402a:	47b2                	lw	a5,12(sp)
8001402c:	0a07a783          	lw	a5,160(a5)
80014030:	f7f7f713          	and	a4,a5,-129
80014034:	47b2                	lw	a5,12(sp)
80014036:	0ae7a023          	sw	a4,160(a5)

8001403a <.L4>:
}
8001403a:	0001                	nop
8001403c:	0141                	add	sp,sp,16
8001403e:	8082                	ret

Disassembly of section .text.can_disable_ptb_retransmission:

80014040 <can_disable_ptb_retransmission>:
{
80014040:	1141                	add	sp,sp,-16
80014042:	c62a                	sw	a0,12(sp)
80014044:	87ae                	mv	a5,a1
80014046:	00f105a3          	sb	a5,11(sp)
    if (enable) {
8001404a:	00b14783          	lbu	a5,11(sp)
8001404e:	cb91                	beqz	a5,80014062 <.L11>
        base->CMD_STA_CMD_CTRL |= CAN_CMD_STA_CMD_CTRL_TPSS_MASK;
80014050:	47b2                	lw	a5,12(sp)
80014052:	0a07a783          	lw	a5,160(a5)
80014056:	0107e713          	or	a4,a5,16
8001405a:	47b2                	lw	a5,12(sp)
8001405c:	0ae7a023          	sw	a4,160(a5)
}
80014060:	a809                	j	80014072 <.L13>

80014062 <.L11>:
        base->CMD_STA_CMD_CTRL &= ~CAN_CMD_STA_CMD_CTRL_TPSS_MASK;
80014062:	47b2                	lw	a5,12(sp)
80014064:	0a07a783          	lw	a5,160(a5)
80014068:	fef7f713          	and	a4,a5,-17
8001406c:	47b2                	lw	a5,12(sp)
8001406e:	0ae7a023          	sw	a4,160(a5)

80014072 <.L13>:
}
80014072:	0001                	nop
80014074:	0141                	add	sp,sp,16
80014076:	8082                	ret

Disassembly of section .text.can_disable_stb_retransmission:

80014078 <can_disable_stb_retransmission>:
{
80014078:	1141                	add	sp,sp,-16
8001407a:	c62a                	sw	a0,12(sp)
8001407c:	87ae                	mv	a5,a1
8001407e:	00f105a3          	sb	a5,11(sp)
    if (enable) {
80014082:	00b14783          	lbu	a5,11(sp)
80014086:	cb91                	beqz	a5,8001409a <.L15>
        base->CMD_STA_CMD_CTRL |= CAN_CMD_STA_CMD_CTRL_TSSS_MASK;
80014088:	47b2                	lw	a5,12(sp)
8001408a:	0a07a783          	lw	a5,160(a5)
8001408e:	0087e713          	or	a4,a5,8
80014092:	47b2                	lw	a5,12(sp)
80014094:	0ae7a023          	sw	a4,160(a5)
}
80014098:	a809                	j	800140aa <.L17>

8001409a <.L15>:
        base->CMD_STA_CMD_CTRL &= ~CAN_CMD_STA_CMD_CTRL_TSSS_MASK;
8001409a:	47b2                	lw	a5,12(sp)
8001409c:	0a07a783          	lw	a5,160(a5)
800140a0:	ff77f713          	and	a4,a5,-9
800140a4:	47b2                	lw	a5,12(sp)
800140a6:	0ae7a023          	sw	a4,160(a5)

800140aa <.L17>:
}
800140aa:	0001                	nop
800140ac:	0141                	add	sp,sp,16
800140ae:	8082                	ret

Disassembly of section .text.can_disable_tx_rx_irq:

800140b0 <can_disable_tx_rx_irq>:
{
800140b0:	1141                	add	sp,sp,-16
800140b2:	c62a                	sw	a0,12(sp)
800140b4:	87ae                	mv	a5,a1
800140b6:	00f105a3          	sb	a5,11(sp)
    base->RTIE &= ~mask;
800140ba:	47b2                	lw	a5,12(sp)
800140bc:	0a47c783          	lbu	a5,164(a5)
800140c0:	0ff7f793          	zext.b	a5,a5
800140c4:	01879713          	sll	a4,a5,0x18
800140c8:	8761                	sra	a4,a4,0x18
800140ca:	00b10783          	lb	a5,11(sp)
800140ce:	fff7c793          	not	a5,a5
800140d2:	07e2                	sll	a5,a5,0x18
800140d4:	87e1                	sra	a5,a5,0x18
800140d6:	8ff9                	and	a5,a5,a4
800140d8:	07e2                	sll	a5,a5,0x18
800140da:	87e1                	sra	a5,a5,0x18
800140dc:	0ff7f713          	zext.b	a4,a5
800140e0:	47b2                	lw	a5,12(sp)
800140e2:	0ae78223          	sb	a4,164(a5)
}
800140e6:	0001                	nop
800140e8:	0141                	add	sp,sp,16
800140ea:	8082                	ret

Disassembly of section .text.can_disable_error_irq:

800140ec <can_disable_error_irq>:
{
800140ec:	1141                	add	sp,sp,-16
800140ee:	c62a                	sw	a0,12(sp)
800140f0:	87ae                	mv	a5,a1
800140f2:	00f105a3          	sb	a5,11(sp)
    base->ERRINT &= ~mask;
800140f6:	47b2                	lw	a5,12(sp)
800140f8:	0a67c783          	lbu	a5,166(a5)
800140fc:	0ff7f793          	zext.b	a5,a5
80014100:	01879713          	sll	a4,a5,0x18
80014104:	8761                	sra	a4,a4,0x18
80014106:	00b10783          	lb	a5,11(sp)
8001410a:	fff7c793          	not	a5,a5
8001410e:	07e2                	sll	a5,a5,0x18
80014110:	87e1                	sra	a5,a5,0x18
80014112:	8ff9                	and	a5,a5,a4
80014114:	07e2                	sll	a5,a5,0x18
80014116:	87e1                	sra	a5,a5,0x18
80014118:	0ff7f713          	zext.b	a4,a5
8001411c:	47b2                	lw	a5,12(sp)
8001411e:	0ae78323          	sb	a4,166(a5)
}
80014122:	0001                	nop
80014124:	0141                	add	sp,sp,16
80014126:	8082                	ret

Disassembly of section .text.can_set_transmitter_delay_compensation:

80014128 <can_set_transmitter_delay_compensation>:
{
80014128:	1141                	add	sp,sp,-16
8001412a:	c62a                	sw	a0,12(sp)
8001412c:	87ae                	mv	a5,a1
8001412e:	8732                	mv	a4,a2
80014130:	00f105a3          	sb	a5,11(sp)
80014134:	87ba                	mv	a5,a4
80014136:	00f10523          	sb	a5,10(sp)
    base->TDC = CAN_TDC_TDCEN_SET((uint8_t) enable);
8001413a:	00a14783          	lbu	a5,10(sp)
8001413e:	079e                	sll	a5,a5,0x7
80014140:	0ff7f713          	zext.b	a4,a5
80014144:	47b2                	lw	a5,12(sp)
80014146:	0ae788a3          	sb	a4,177(a5)
}
8001414a:	0001                	nop
8001414c:	0141                	add	sp,sp,16
8001414e:	8082                	ret

Disassembly of section .text.can_set_fast_speed_timing:

80014150 <can_set_fast_speed_timing>:
 * @brief Configure the Fast Speed Bit timing using low-level interface
 * @param [in] base CAN base address
 * @param [in] param CAN bit timing parameter
 */
static inline void can_set_fast_speed_timing(CAN_Type *base, const can_bit_timing_param_t *param)
{
80014150:	1141                	add	sp,sp,-16
80014152:	c62a                	sw	a0,12(sp)
80014154:	c42e                	sw	a1,8(sp)
    base->F_PRESC = CAN_F_PRESC_F_PRESC_SET(param->prescaler - 1U) | CAN_F_PRESC_F_SEG_1_SET(param->num_seg1 - 2U) |
80014156:	47a2                	lw	a5,8(sp)
80014158:	0007d783          	lhu	a5,0(a5)
8001415c:	17fd                	add	a5,a5,-1
8001415e:	01879713          	sll	a4,a5,0x18
80014162:	47a2                	lw	a5,8(sp)
80014164:	0027d783          	lhu	a5,2(a5)
80014168:	17f9                	add	a5,a5,-2
8001416a:	8bbd                	and	a5,a5,15
8001416c:	8f5d                	or	a4,a4,a5
                                CAN_F_PRESC_F_SEG_2_SET(param->num_seg2 - 1U) | CAN_F_PRESC_F_SJW_SET(param->num_sjw - 1U);
8001416e:	47a2                	lw	a5,8(sp)
80014170:	0047d783          	lhu	a5,4(a5)
80014174:	17fd                	add	a5,a5,-1
80014176:	00879693          	sll	a3,a5,0x8
8001417a:	6785                	lui	a5,0x1
8001417c:	f0078793          	add	a5,a5,-256 # f00 <__NOR_CFG_OPTION_segment_size__+0x300>
80014180:	8ff5                	and	a5,a5,a3
    base->F_PRESC = CAN_F_PRESC_F_PRESC_SET(param->prescaler - 1U) | CAN_F_PRESC_F_SEG_1_SET(param->num_seg1 - 2U) |
80014182:	8f5d                	or	a4,a4,a5
                                CAN_F_PRESC_F_SEG_2_SET(param->num_seg2 - 1U) | CAN_F_PRESC_F_SJW_SET(param->num_sjw - 1U);
80014184:	47a2                	lw	a5,8(sp)
80014186:	0067d783          	lhu	a5,6(a5)
8001418a:	17fd                	add	a5,a5,-1
8001418c:	01079693          	sll	a3,a5,0x10
80014190:	000f07b7          	lui	a5,0xf0
80014194:	8ff5                	and	a5,a5,a3
80014196:	8f5d                	or	a4,a4,a5
    base->F_PRESC = CAN_F_PRESC_F_PRESC_SET(param->prescaler - 1U) | CAN_F_PRESC_F_SEG_1_SET(param->num_seg1 - 2U) |
80014198:	47b2                	lw	a5,12(sp)
8001419a:	0ae7a623          	sw	a4,172(a5) # f00ac <__AXI_SRAM_segment_size__+0x300ac>
}
8001419e:	0001                	nop
800141a0:	0141                	add	sp,sp,16
800141a2:	8082                	ret

Disassembly of section .text.find_optimal_prescaler:

800141a4 <find_optimal_prescaler>:
{
800141a4:	1101                	add	sp,sp,-32
800141a6:	c62a                	sw	a0,12(sp)
800141a8:	c42e                	sw	a1,8(sp)
800141aa:	c232                	sw	a2,4(sp)
800141ac:	c036                	sw	a3,0(sp)
    bool has_found = false;
800141ae:	00010fa3          	sb	zero,31(sp)
    uint32_t prescaler = start_prescaler;
800141b2:	47a2                	lw	a5,8(sp)
800141b4:	cc3e                	sw	a5,24(sp)
    while (!has_found) {
800141b6:	a899                	j	8001420c <.L39>

800141b8 <.L45>:
        if ((num_tq_mul_prescaler / prescaler > max_tq) || (num_tq_mul_prescaler % prescaler != 0)) {
800141b8:	4732                	lw	a4,12(sp)
800141ba:	47e2                	lw	a5,24(sp)
800141bc:	02f757b3          	divu	a5,a4,a5
800141c0:	4712                	lw	a4,4(sp)
800141c2:	00f76763          	bltu	a4,a5,800141d0 <.L40>
800141c6:	4732                	lw	a4,12(sp)
800141c8:	47e2                	lw	a5,24(sp)
800141ca:	02f777b3          	remu	a5,a4,a5
800141ce:	c789                	beqz	a5,800141d8 <.L41>

800141d0 <.L40>:
            ++prescaler;
800141d0:	47e2                	lw	a5,24(sp)
800141d2:	0785                	add	a5,a5,1
800141d4:	cc3e                	sw	a5,24(sp)
            continue;
800141d6:	a81d                	j	8001420c <.L39>

800141d8 <.L41>:
            uint32_t tq = num_tq_mul_prescaler / prescaler;
800141d8:	4732                	lw	a4,12(sp)
800141da:	47e2                	lw	a5,24(sp)
800141dc:	02f757b3          	divu	a5,a4,a5
800141e0:	ca3e                	sw	a5,20(sp)
            if (tq * prescaler == num_tq_mul_prescaler) {
800141e2:	4752                	lw	a4,20(sp)
800141e4:	47e2                	lw	a5,24(sp)
800141e6:	02f707b3          	mul	a5,a4,a5
800141ea:	4732                	lw	a4,12(sp)
800141ec:	00f71663          	bne	a4,a5,800141f8 <.L42>
                has_found = true;
800141f0:	4785                	li	a5,1
800141f2:	00f10fa3          	sb	a5,31(sp)
                break;
800141f6:	a015                	j	8001421a <.L43>

800141f8 <.L42>:
            } else if (tq < min_tq) {
800141f8:	4752                	lw	a4,20(sp)
800141fa:	4782                	lw	a5,0(sp)
800141fc:	00f77563          	bgeu	a4,a5,80014206 <.L44>
                has_found = false;
80014200:	00010fa3          	sb	zero,31(sp)
                break;
80014204:	a819                	j	8001421a <.L43>

80014206 <.L44>:
                ++prescaler;
80014206:	47e2                	lw	a5,24(sp)
80014208:	0785                	add	a5,a5,1
8001420a:	cc3e                	sw	a5,24(sp)

8001420c <.L39>:
    while (!has_found) {
8001420c:	01f14783          	lbu	a5,31(sp)
80014210:	0017c793          	xor	a5,a5,1
80014214:	0ff7f793          	zext.b	a5,a5
80014218:	f3c5                	bnez	a5,800141b8 <.L45>

8001421a <.L43>:
    return has_found ? prescaler : 0U;
8001421a:	01f14783          	lbu	a5,31(sp)
8001421e:	c399                	beqz	a5,80014224 <.L46>
80014220:	47e2                	lw	a5,24(sp)
80014222:	a011                	j	80014226 <.L48>

80014224 <.L46>:
80014224:	4781                	li	a5,0

80014226 <.L48>:
}
80014226:	853e                	mv	a0,a5
80014228:	6105                	add	sp,sp,32
8001422a:	8082                	ret

Disassembly of section .text.can_calculate_bit_timing:

8001422c <can_calculate_bit_timing>:
{
8001422c:	711d                	add	sp,sp,-96
8001422e:	ce86                	sw	ra,92(sp)
80014230:	ce2a                	sw	a0,28(sp)
80014232:	ca32                	sw	a2,20(sp)
80014234:	c63e                	sw	a5,12(sp)
80014236:	87ae                	mv	a5,a1
80014238:	00f10da3          	sb	a5,27(sp)
8001423c:	87b6                	mv	a5,a3
8001423e:	00f11c23          	sh	a5,24(sp)
80014242:	87ba                	mv	a5,a4
80014244:	00f11923          	sh	a5,18(sp)
    hpm_stat_t status = status_invalid_argument;
80014248:	4789                	li	a5,2
8001424a:	c6be                	sw	a5,76(sp)

8001424c <.LBB3>:
        if ((option > can_bit_timing_canfd_data) || (baudrate == 0U) ||
8001424c:	01b14703          	lbu	a4,27(sp)
80014250:	4789                	li	a5,2
80014252:	18e7eb63          	bltu	a5,a4,800143e8 <.L50>
80014256:	47d2                	lw	a5,20(sp)
80014258:	18078863          	beqz	a5,800143e8 <.L50>
            (src_clk_freq / baudrate < MIN_TQ_MUL_PRESCALE) || (timing_param == NULL)) {
8001425c:	4772                	lw	a4,28(sp)
8001425e:	47d2                	lw	a5,20(sp)
80014260:	02f75733          	divu	a4,a4,a5
        if ((option > can_bit_timing_canfd_data) || (baudrate == 0U) ||
80014264:	47a5                	li	a5,9
80014266:	18e7f163          	bgeu	a5,a4,800143e8 <.L50>
            (src_clk_freq / baudrate < MIN_TQ_MUL_PRESCALE) || (timing_param == NULL)) {
8001426a:	47b2                	lw	a5,12(sp)
8001426c:	16078e63          	beqz	a5,800143e8 <.L50>
        const can_bit_timing_table_t *tbl = &s_can_bit_timing_tbl[(uint8_t) option];
80014270:	01b14703          	lbu	a4,27(sp)
80014274:	87ba                	mv	a5,a4
80014276:	078e                	sll	a5,a5,0x3
80014278:	97ba                	add	a5,a5,a4
8001427a:	8000f737          	lui	a4,0x8000f
8001427e:	16870713          	add	a4,a4,360 # 8000f168 <s_can_bit_timing_tbl>
80014282:	97ba                	add	a5,a5,a4
80014284:	da3e                	sw	a5,52(sp)
        if (src_clk_freq / baudrate < tbl->tq_min) {
80014286:	4772                	lw	a4,28(sp)
80014288:	47d2                	lw	a5,20(sp)
8001428a:	02f757b3          	divu	a5,a4,a5
8001428e:	5752                	lw	a4,52(sp)
80014290:	00074703          	lbu	a4,0(a4)
80014294:	14e7e963          	bltu	a5,a4,800143e6 <.L63>
        uint32_t num_tq_mul_prescaler = src_clk_freq / baudrate;
80014298:	4772                	lw	a4,28(sp)
8001429a:	47d2                	lw	a5,20(sp)
8001429c:	02f757b3          	divu	a5,a4,a5
800142a0:	d83e                	sw	a5,48(sp)
        uint32_t start_prescaler = 1U;
800142a2:	4785                	li	a5,1
800142a4:	c4be                	sw	a5,72(sp)
        bool has_found = false;
800142a6:	02010fa3          	sb	zero,63(sp)
        while (!has_found) {
800142aa:	a8d9                	j	80014380 <.L52>

800142ac <.L60>:
                                                       tbl->tq_max,
800142ac:	57d2                	lw	a5,52(sp)
800142ae:	0017c783          	lbu	a5,1(a5)
            current_prescaler = find_optimal_prescaler(num_tq_mul_prescaler, start_prescaler,
800142b2:	873e                	mv	a4,a5
                                                       tbl->tq_min);
800142b4:	57d2                	lw	a5,52(sp)
800142b6:	0007c783          	lbu	a5,0(a5)
            current_prescaler = find_optimal_prescaler(num_tq_mul_prescaler, start_prescaler,
800142ba:	86be                	mv	a3,a5
800142bc:	863a                	mv	a2,a4
800142be:	45a6                	lw	a1,72(sp)
800142c0:	5542                	lw	a0,48(sp)
800142c2:	35cd                	jal	800141a4 <find_optimal_prescaler>
800142c4:	dc2a                	sw	a0,56(sp)
            if ((current_prescaler < start_prescaler) || (current_prescaler > NUM_PRESCALE_MAX)) {
800142c6:	5762                	lw	a4,56(sp)
800142c8:	47a6                	lw	a5,72(sp)
800142ca:	0cf76463          	bltu	a4,a5,80014392 <.L53>
800142ce:	5762                	lw	a4,56(sp)
800142d0:	10000793          	li	a5,256
800142d4:	0ae7ef63          	bltu	a5,a4,80014392 <.L53>
            uint32_t num_tq = num_tq_mul_prescaler / current_prescaler;
800142d8:	5742                	lw	a4,48(sp)
800142da:	57e2                	lw	a5,56(sp)
800142dc:	02f757b3          	divu	a5,a4,a5
800142e0:	d63e                	sw	a5,44(sp)
            num_seg2 = (num_tq - tbl->min_diff_seg1_minus_seg2) / 2U;
800142e2:	57d2                	lw	a5,52(sp)
800142e4:	0087c783          	lbu	a5,8(a5)
800142e8:	873e                	mv	a4,a5
800142ea:	57b2                	lw	a5,44(sp)
800142ec:	8f99                	sub	a5,a5,a4
800142ee:	8385                	srl	a5,a5,0x1
800142f0:	c0be                	sw	a5,64(sp)
            num_seg1 = num_tq - num_seg2;
800142f2:	5732                	lw	a4,44(sp)
800142f4:	4786                	lw	a5,64(sp)
800142f6:	40f707b3          	sub	a5,a4,a5
800142fa:	c2be                	sw	a5,68(sp)
            while (num_seg2 > tbl->seg2_max) {
800142fc:	a039                	j	8001430a <.L54>

800142fe <.L55>:
                num_seg2--;
800142fe:	4786                	lw	a5,64(sp)
80014300:	17fd                	add	a5,a5,-1
80014302:	c0be                	sw	a5,64(sp)
                num_seg1++;
80014304:	4796                	lw	a5,68(sp)
80014306:	0785                	add	a5,a5,1
80014308:	c2be                	sw	a5,68(sp)

8001430a <.L54>:
            while (num_seg2 > tbl->seg2_max) {
8001430a:	57d2                	lw	a5,52(sp)
8001430c:	0057c783          	lbu	a5,5(a5)
80014310:	873e                	mv	a4,a5
80014312:	4786                	lw	a5,64(sp)
80014314:	fef765e3          	bltu	a4,a5,800142fe <.L55>
            while ((num_seg1 * 1000U) / num_tq < samplepoint_min) {
80014318:	a039                	j	80014326 <.L56>

8001431a <.L57>:
                ++num_seg1;
8001431a:	4796                	lw	a5,68(sp)
8001431c:	0785                	add	a5,a5,1
8001431e:	c2be                	sw	a5,68(sp)
                --num_seg2;
80014320:	4786                	lw	a5,64(sp)
80014322:	17fd                	add	a5,a5,-1
80014324:	c0be                	sw	a5,64(sp)

80014326 <.L56>:
            while ((num_seg1 * 1000U) / num_tq < samplepoint_min) {
80014326:	4716                	lw	a4,68(sp)
80014328:	3e800793          	li	a5,1000
8001432c:	02f70733          	mul	a4,a4,a5
80014330:	57b2                	lw	a5,44(sp)
80014332:	02f75733          	divu	a4,a4,a5
80014336:	01815783          	lhu	a5,24(sp)
8001433a:	fef760e3          	bltu	a4,a5,8001431a <.L57>
            if ((num_seg1 * 1000U) / num_tq > samplepoint_max) {
8001433e:	4716                	lw	a4,68(sp)
80014340:	3e800793          	li	a5,1000
80014344:	02f70733          	mul	a4,a4,a5
80014348:	57b2                	lw	a5,44(sp)
8001434a:	02f75733          	divu	a4,a4,a5
8001434e:	01215783          	lhu	a5,18(sp)
80014352:	02e7ef63          	bltu	a5,a4,80014390 <.L64>
            if ((num_seg2 >= tbl->seg2_min) && (num_seg1 <= tbl->seg1_max)) {
80014356:	57d2                	lw	a5,52(sp)
80014358:	0047c783          	lbu	a5,4(a5)
8001435c:	873e                	mv	a4,a5
8001435e:	4786                	lw	a5,64(sp)
80014360:	00e7ed63          	bltu	a5,a4,8001437a <.L59>
80014364:	57d2                	lw	a5,52(sp)
80014366:	0037c783          	lbu	a5,3(a5)
8001436a:	873e                	mv	a4,a5
8001436c:	4796                	lw	a5,68(sp)
8001436e:	00f76663          	bltu	a4,a5,8001437a <.L59>
                has_found = true;
80014372:	4785                	li	a5,1
80014374:	02f10fa3          	sb	a5,63(sp)
80014378:	a021                	j	80014380 <.L52>

8001437a <.L59>:
                start_prescaler = current_prescaler + 1U;
8001437a:	57e2                	lw	a5,56(sp)
8001437c:	0785                	add	a5,a5,1
8001437e:	c4be                	sw	a5,72(sp)

80014380 <.L52>:
        while (!has_found) {
80014380:	03f14783          	lbu	a5,63(sp)
80014384:	0017c793          	xor	a5,a5,1
80014388:	0ff7f793          	zext.b	a5,a5
8001438c:	f385                	bnez	a5,800142ac <.L60>
8001438e:	a011                	j	80014392 <.L53>

80014390 <.L64>:
                break;
80014390:	0001                	nop

80014392 <.L53>:
        if (has_found) {
80014392:	03f14783          	lbu	a5,63(sp)
80014396:	cba9                	beqz	a5,800143e8 <.L50>

80014398 <.LBB6>:
            uint32_t num_sjw = MIN(tbl->sjw_max, num_seg2);
80014398:	57d2                	lw	a5,52(sp)
8001439a:	0077c783          	lbu	a5,7(a5)
8001439e:	873e                	mv	a4,a5
800143a0:	4786                	lw	a5,64(sp)
800143a2:	00f77363          	bgeu	a4,a5,800143a8 <.L61>
800143a6:	87ba                	mv	a5,a4

800143a8 <.L61>:
800143a8:	d43e                	sw	a5,40(sp)
            timing_param->num_seg1 = num_seg1;
800143aa:	4796                	lw	a5,68(sp)
800143ac:	01079713          	sll	a4,a5,0x10
800143b0:	8341                	srl	a4,a4,0x10
800143b2:	47b2                	lw	a5,12(sp)
800143b4:	00e79123          	sh	a4,2(a5)
            timing_param->num_seg2 = num_seg2;
800143b8:	4786                	lw	a5,64(sp)
800143ba:	01079713          	sll	a4,a5,0x10
800143be:	8341                	srl	a4,a4,0x10
800143c0:	47b2                	lw	a5,12(sp)
800143c2:	00e79223          	sh	a4,4(a5)
            timing_param->num_sjw = num_sjw;
800143c6:	57a2                	lw	a5,40(sp)
800143c8:	01079713          	sll	a4,a5,0x10
800143cc:	8341                	srl	a4,a4,0x10
800143ce:	47b2                	lw	a5,12(sp)
800143d0:	00e79323          	sh	a4,6(a5)
            timing_param->prescaler = current_prescaler;
800143d4:	57e2                	lw	a5,56(sp)
800143d6:	01079713          	sll	a4,a5,0x10
800143da:	8341                	srl	a4,a4,0x10
800143dc:	47b2                	lw	a5,12(sp)
800143de:	00e79023          	sh	a4,0(a5)
            status = status_success;
800143e2:	c682                	sw	zero,76(sp)
800143e4:	a011                	j	800143e8 <.L50>

800143e6 <.L63>:
            break;
800143e6:	0001                	nop

800143e8 <.L50>:
    return status;
800143e8:	47b6                	lw	a5,76(sp)
}
800143ea:	853e                	mv	a0,a5
800143ec:	40f6                	lw	ra,92(sp)
800143ee:	6125                	add	sp,sp,96
800143f0:	8082                	ret

Disassembly of section .text.can_fill_tx_buffer:

800143f2 <can_fill_tx_buffer>:
{
800143f2:	7179                	add	sp,sp,-48
800143f4:	d606                	sw	ra,44(sp)
800143f6:	c62a                	sw	a0,12(sp)
800143f8:	c42e                	sw	a1,8(sp)
    base->TBUF[0] = message->buffer[0];
800143fa:	47a2                	lw	a5,8(sp)
800143fc:	4398                	lw	a4,0(a5)
800143fe:	47b2                	lw	a5,12(sp)
80014400:	cbb8                	sw	a4,80(a5)
    base->TBUF[1] = message->buffer[1];
80014402:	47a2                	lw	a5,8(sp)
80014404:	43d8                	lw	a4,4(a5)
80014406:	47b2                	lw	a5,12(sp)
80014408:	cbf8                	sw	a4,84(a5)
    uint32_t copy_words = can_get_data_words_from_dlc(message->dlc);
8001440a:	47a2                	lw	a5,8(sp)
8001440c:	43dc                	lw	a5,4(a5)
8001440e:	8bbd                	and	a5,a5,15
80014410:	0ff7f793          	zext.b	a5,a5
80014414:	853e                	mv	a0,a5
80014416:	f50fc0ef          	jal	80010b66 <can_get_data_words_from_dlc>
8001441a:	87aa                	mv	a5,a0
8001441c:	cc3e                	sw	a5,24(sp)

8001441e <.LBB9>:
    for (uint32_t i = 0U; i < copy_words; i++) {
8001441e:	ce02                	sw	zero,28(sp)
80014420:	a015                	j	80014444 <.L102>

80014422 <.L103>:
        base->TBUF[2U + i] = message->buffer[2U + i];
80014422:	47f2                	lw	a5,28(sp)
80014424:	00278713          	add	a4,a5,2
80014428:	47f2                	lw	a5,28(sp)
8001442a:	0789                	add	a5,a5,2
8001442c:	46a2                	lw	a3,8(sp)
8001442e:	070a                	sll	a4,a4,0x2
80014430:	9736                	add	a4,a4,a3
80014432:	4318                	lw	a4,0(a4)
80014434:	46b2                	lw	a3,12(sp)
80014436:	07d1                	add	a5,a5,20
80014438:	078a                	sll	a5,a5,0x2
8001443a:	97b6                	add	a5,a5,a3
8001443c:	c398                	sw	a4,0(a5)
    for (uint32_t i = 0U; i < copy_words; i++) {
8001443e:	47f2                	lw	a5,28(sp)
80014440:	0785                	add	a5,a5,1
80014442:	ce3e                	sw	a5,28(sp)

80014444 <.L102>:
80014444:	4772                	lw	a4,28(sp)
80014446:	47e2                	lw	a5,24(sp)
80014448:	fcf76de3          	bltu	a4,a5,80014422 <.L103>

8001444c <.LBE9>:
}
8001444c:	0001                	nop
8001444e:	0001                	nop
80014450:	50b2                	lw	ra,44(sp)
80014452:	6145                	add	sp,sp,48
80014454:	8082                	ret

Disassembly of section .text.can_send_message_nonblocking:

80014456 <can_send_message_nonblocking>:
{
80014456:	7179                	add	sp,sp,-48
80014458:	d606                	sw	ra,44(sp)
8001445a:	c62a                	sw	a0,12(sp)
8001445c:	c42e                	sw	a1,8(sp)
    hpm_stat_t status = status_invalid_argument;
8001445e:	4789                	li	a5,2
80014460:	ce3e                	sw	a5,28(sp)
        if ((base == NULL) || (message == NULL)) {
80014462:	47b2                	lw	a5,12(sp)
80014464:	cba9                	beqz	a5,800144b6 <.L120>
80014466:	47a2                	lw	a5,8(sp)
80014468:	c7b9                	beqz	a5,800144b6 <.L120>
        if (CAN_CMD_STA_CMD_CTRL_TSSTAT_GET(base->CMD_STA_CMD_CTRL) == CAN_STB_IS_FULL) {
8001446a:	47b2                	lw	a5,12(sp)
8001446c:	0a07a703          	lw	a4,160(a5)
80014470:	000307b7          	lui	a5,0x30
80014474:	8f7d                	and	a4,a4,a5
80014476:	000307b7          	lui	a5,0x30
8001447a:	00f71763          	bne	a4,a5,80014488 <.L121>
            status = status_can_tx_fifo_full;
8001447e:	6795                	lui	a5,0x5
80014480:	a3e78793          	add	a5,a5,-1474 # 4a3e <__DLM_segment_used_size__+0xa3e>
80014484:	ce3e                	sw	a5,28(sp)
            break;
80014486:	a805                	j	800144b6 <.L120>

80014488 <.L121>:
        base->CMD_STA_CMD_CTRL |= CAN_CMD_STA_CMD_CTRL_TBSEL_MASK;
80014488:	47b2                	lw	a5,12(sp)
8001448a:	0a07a703          	lw	a4,160(a5)
8001448e:	67a1                	lui	a5,0x8
80014490:	8f5d                	or	a4,a4,a5
80014492:	47b2                	lw	a5,12(sp)
80014494:	0ae7a023          	sw	a4,160(a5) # 80a0 <__AHB_SRAM_segment_size__+0xa0>
        can_fill_tx_buffer(base, message);
80014498:	45a2                	lw	a1,8(sp)
8001449a:	4532                	lw	a0,12(sp)
8001449c:	3f99                	jal	800143f2 <can_fill_tx_buffer>
        base->CMD_STA_CMD_CTRL |= CAN_CMD_STA_CMD_CTRL_TSNEXT_MASK | CAN_CMD_STA_CMD_CTRL_TSONE_MASK;
8001449e:	47b2                	lw	a5,12(sp)
800144a0:	0a07a703          	lw	a4,160(a5)
800144a4:	004007b7          	lui	a5,0x400
800144a8:	40078793          	add	a5,a5,1024 # 400400 <__NONCACHEABLE_RAM_segment_size__+0x400>
800144ac:	8f5d                	or	a4,a4,a5
800144ae:	47b2                	lw	a5,12(sp)
800144b0:	0ae7a023          	sw	a4,160(a5)
        status = status_success;
800144b4:	ce02                	sw	zero,28(sp)

800144b6 <.L120>:
    return status;
800144b6:	47f2                	lw	a5,28(sp)
}
800144b8:	853e                	mv	a0,a5
800144ba:	50b2                	lw	ra,44(sp)
800144bc:	6145                	add	sp,sp,48
800144be:	8082                	ret

Disassembly of section .text.can_read_received_message:

800144c0 <can_read_received_message>:
{
800144c0:	7179                	add	sp,sp,-48
800144c2:	d606                	sw	ra,44(sp)
800144c4:	c62a                	sw	a0,12(sp)
800144c6:	c42e                	sw	a1,8(sp)
    assert((base != NULL) && (message != NULL));
800144c8:	47b2                	lw	a5,12(sp)
800144ca:	c399                	beqz	a5,800144d0 <.L144>
800144cc:	47a2                	lw	a5,8(sp)
800144ce:	eb81                	bnez	a5,800144de <.L145>

800144d0 <.L144>:
800144d0:	23a00613          	li	a2,570
800144d4:	96418593          	add	a1,gp,-1692 # 8000d7e4 <.LC0>
800144d8:	9a018513          	add	a0,gp,-1632 # 8000d820 <.LC1>
800144dc:	268d                	jal	8001483e <__SEGGER_RTL_X_assert>

800144de <.L145>:
        message->buffer[0] = base->RBUF[0];
800144de:	47b2                	lw	a5,12(sp)
800144e0:	4398                	lw	a4,0(a5)
800144e2:	47a2                	lw	a5,8(sp)
800144e4:	c398                	sw	a4,0(a5)
        message->buffer[1] = base->RBUF[1];
800144e6:	47b2                	lw	a5,12(sp)
800144e8:	43d8                	lw	a4,4(a5)
800144ea:	47a2                	lw	a5,8(sp)
800144ec:	c3d8                	sw	a4,4(a5)
        if (message->error_type != 0U) {
800144ee:	47a2                	lw	a5,8(sp)
800144f0:	43d8                	lw	a4,4(a5)
800144f2:	67b9                	lui	a5,0xe
800144f4:	8ff9                	and	a5,a5,a4
800144f6:	c3a5                	beqz	a5,80014556 <.L146>
            switch (message->error_type) {
800144f8:	47a2                	lw	a5,8(sp)
800144fa:	43dc                	lw	a5,4(a5)
800144fc:	83b5                	srl	a5,a5,0xd
800144fe:	8b9d                	and	a5,a5,7
80014500:	0ff7f793          	zext.b	a5,a5
80014504:	4715                	li	a4,5
80014506:	04f76263          	bltu	a4,a5,8001454a <.L147>
8001450a:	00279713          	sll	a4,a5,0x2
8001450e:	9c418793          	add	a5,gp,-1596 # 8000d844 <.L149>
80014512:	97ba                	add	a5,a5,a4
80014514:	439c                	lw	a5,0(a5)
80014516:	8782                	jr	a5

80014518 <.L153>:
                status = status_can_bit_error;
80014518:	6795                	lui	a5,0x5
8001451a:	a3878793          	add	a5,a5,-1480 # 4a38 <__DLM_segment_used_size__+0xa38>
8001451e:	ce3e                	sw	a5,28(sp)
                break;
80014520:	a815                	j	80014554 <.L154>

80014522 <.L152>:
                status = status_can_form_error;
80014522:	6795                	lui	a5,0x5
80014524:	a3978793          	add	a5,a5,-1479 # 4a39 <__DLM_segment_used_size__+0xa39>
80014528:	ce3e                	sw	a5,28(sp)
                break;
8001452a:	a02d                	j	80014554 <.L154>

8001452c <.L151>:
                status = status_can_stuff_error;
8001452c:	6795                	lui	a5,0x5
8001452e:	a3a78793          	add	a5,a5,-1478 # 4a3a <__DLM_segment_used_size__+0xa3a>
80014532:	ce3e                	sw	a5,28(sp)
                break;
80014534:	a005                	j	80014554 <.L154>

80014536 <.L150>:
                status = status_can_ack_error;
80014536:	6795                	lui	a5,0x5
80014538:	a3b78793          	add	a5,a5,-1477 # 4a3b <__DLM_segment_used_size__+0xa3b>
8001453c:	ce3e                	sw	a5,28(sp)
                break;
8001453e:	a819                	j	80014554 <.L154>

80014540 <.L148>:
                status = status_can_crc_error;
80014540:	6795                	lui	a5,0x5
80014542:	a3c78793          	add	a5,a5,-1476 # 4a3c <__DLM_segment_used_size__+0xa3c>
80014546:	ce3e                	sw	a5,28(sp)
                break;
80014548:	a031                	j	80014554 <.L154>

8001454a <.L147>:
                status = status_can_other_error;
8001454a:	6795                	lui	a5,0x5
8001454c:	a3d78793          	add	a5,a5,-1475 # 4a3d <__DLM_segment_used_size__+0xa3d>
80014550:	ce3e                	sw	a5,28(sp)
                break;
80014552:	0001                	nop

80014554 <.L154>:
            break;
80014554:	a085                	j	800145b4 <.L155>

80014556 <.L146>:
        if (message->remote_frame == 0U) {
80014556:	47a2                	lw	a5,8(sp)
80014558:	43dc                	lw	a5,4(a5)
8001455a:	0407f793          	and	a5,a5,64
8001455e:	e3a9                	bnez	a5,800145a0 <.L156>

80014560 <.LBB14>:
            uint32_t copy_words = can_get_data_words_from_dlc(message->dlc);
80014560:	47a2                	lw	a5,8(sp)
80014562:	43dc                	lw	a5,4(a5)
80014564:	8bbd                	and	a5,a5,15
80014566:	0ff7f793          	zext.b	a5,a5
8001456a:	853e                	mv	a0,a5
8001456c:	dfafc0ef          	jal	80010b66 <can_get_data_words_from_dlc>
80014570:	87aa                	mv	a5,a0
80014572:	ca3e                	sw	a5,20(sp)

80014574 <.LBB15>:
            for (uint32_t i = 0; i < copy_words; i++) {
80014574:	cc02                	sw	zero,24(sp)
80014576:	a00d                	j	80014598 <.L157>

80014578 <.L158>:
                message->buffer[2U + i] = base->RBUF[2U + i];
80014578:	47e2                	lw	a5,24(sp)
8001457a:	00278713          	add	a4,a5,2
8001457e:	47e2                	lw	a5,24(sp)
80014580:	0789                	add	a5,a5,2
80014582:	46b2                	lw	a3,12(sp)
80014584:	070a                	sll	a4,a4,0x2
80014586:	9736                	add	a4,a4,a3
80014588:	4318                	lw	a4,0(a4)
8001458a:	46a2                	lw	a3,8(sp)
8001458c:	078a                	sll	a5,a5,0x2
8001458e:	97b6                	add	a5,a5,a3
80014590:	c398                	sw	a4,0(a5)
            for (uint32_t i = 0; i < copy_words; i++) {
80014592:	47e2                	lw	a5,24(sp)
80014594:	0785                	add	a5,a5,1
80014596:	cc3e                	sw	a5,24(sp)

80014598 <.L157>:
80014598:	4762                	lw	a4,24(sp)
8001459a:	47d2                	lw	a5,20(sp)
8001459c:	fcf76ee3          	bltu	a4,a5,80014578 <.L158>

800145a0 <.L156>:
        base->CMD_STA_CMD_CTRL |= CAN_CMD_STA_CMD_CTRL_RREL_MASK;
800145a0:	47b2                	lw	a5,12(sp)
800145a2:	0a07a703          	lw	a4,160(a5)
800145a6:	100007b7          	lui	a5,0x10000
800145aa:	8f5d                	or	a4,a4,a5
800145ac:	47b2                	lw	a5,12(sp)
800145ae:	0ae7a023          	sw	a4,160(a5) # 100000a0 <__SHARE_RAM_segment_end__+0xee800a0>
        status = status_success;
800145b2:	ce02                	sw	zero,28(sp)

800145b4 <.L155>:
    return status;
800145b4:	47f2                	lw	a5,28(sp)
}
800145b6:	853e                	mv	a0,a5
800145b8:	50b2                	lw	ra,44(sp)
800145ba:	6145                	add	sp,sp,48
800145bc:	8082                	ret

Disassembly of section .text.can_get_default_config:

800145be <can_get_default_config>:
{
800145be:	1101                	add	sp,sp,-32
800145c0:	c62a                	sw	a0,12(sp)
    hpm_stat_t status = status_invalid_argument;
800145c2:	4789                	li	a5,2
800145c4:	ce3e                	sw	a5,28(sp)
    if (config != NULL) {
800145c6:	47b2                	lw	a5,12(sp)
800145c8:	c7d9                	beqz	a5,80014656 <.L161>
        config->baudrate = 1000000UL; /* 1Mbit/s */
800145ca:	47b2                	lw	a5,12(sp)
800145cc:	000f4737          	lui	a4,0xf4
800145d0:	24070713          	add	a4,a4,576 # f4240 <__AXI_SRAM_segment_size__+0x34240>
800145d4:	c398                	sw	a4,0(a5)
        config->baudrate_fd = 0U;
800145d6:	47b2                	lw	a5,12(sp)
800145d8:	0007a223          	sw	zero,4(a5)
        config->use_lowlevel_timing_setting = false;
800145dc:	47b2                	lw	a5,12(sp)
800145de:	000788a3          	sb	zero,17(a5)
        config->can20_samplepoint_min = CAN_SAMPLEPOINT_MIN;
800145e2:	47b2                	lw	a5,12(sp)
800145e4:	2ee00713          	li	a4,750
800145e8:	00e79423          	sh	a4,8(a5)
        config->can20_samplepoint_max = CAN_SAMPLEPOINT_MAX;
800145ec:	47b2                	lw	a5,12(sp)
800145ee:	36b00713          	li	a4,875
800145f2:	00e79523          	sh	a4,10(a5)
        config->canfd_samplepoint_min = CAN_SAMPLEPOINT_MIN;
800145f6:	47b2                	lw	a5,12(sp)
800145f8:	2ee00713          	li	a4,750
800145fc:	00e79623          	sh	a4,12(a5)
        config->canfd_samplepoint_max = CAN_SAMPLEPOINT_MAX;
80014600:	47b2                	lw	a5,12(sp)
80014602:	36b00713          	li	a4,875
80014606:	00e79723          	sh	a4,14(a5)
        config->enable_canfd = false;
8001460a:	47b2                	lw	a5,12(sp)
8001460c:	00078923          	sb	zero,18(a5)
        config->enable_can_fd_iso_mode = true;
80014610:	47b2                	lw	a5,12(sp)
80014612:	4705                	li	a4,1
80014614:	00e78fa3          	sb	a4,31(a5)
        config->mode = can_mode_normal;
80014618:	47b2                	lw	a5,12(sp)
8001461a:	00078823          	sb	zero,16(a5)
        config->enable_self_ack = false;
8001461e:	47b2                	lw	a5,12(sp)
80014620:	000789a3          	sb	zero,19(a5)
        config->disable_stb_retransmission = false;
80014624:	47b2                	lw	a5,12(sp)
80014626:	00078aa3          	sb	zero,21(a5)
        config->disable_ptb_retransmission = false;
8001462a:	47b2                	lw	a5,12(sp)
8001462c:	00078a23          	sb	zero,20(a5)
        config->enable_tx_buffer_priority_mode = false;
80014630:	47b2                	lw	a5,12(sp)
80014632:	00078f23          	sb	zero,30(a5)
        config->enable_tdc = false;
80014636:	47b2                	lw	a5,12(sp)
80014638:	00078b23          	sb	zero,22(a5)
        config->filter_list_num = 0;
8001463c:	47b2                	lw	a5,12(sp)
8001463e:	00078ba3          	sb	zero,23(a5)
        config->filter_list = NULL;
80014642:	47b2                	lw	a5,12(sp)
80014644:	0007ac23          	sw	zero,24(a5)
        config->irq_txrx_enable_mask = 0;
80014648:	47b2                	lw	a5,12(sp)
8001464a:	00078e23          	sb	zero,28(a5)
        config->irq_error_enable_mask = 0;
8001464e:	47b2                	lw	a5,12(sp)
80014650:	00078ea3          	sb	zero,29(a5)
        status = status_success;
80014654:	ce02                	sw	zero,28(sp)

80014656 <.L161>:
    return status;
80014656:	47f2                	lw	a5,28(sp)
}
80014658:	853e                	mv	a0,a5
8001465a:	6105                	add	sp,sp,32
8001465c:	8082                	ret

Disassembly of section .text.pcfg_dcdc_set_voltage:

8001465e <pcfg_dcdc_set_voltage>:

    return PCFG_DCDC_CURRENT_LEVEL_GET(ptr->DCDC_CURRENT) * PCFG_CURRENT_MEASUREMENT_STEP;
}

hpm_stat_t pcfg_dcdc_set_voltage(PCFG_Type *ptr, uint16_t mv)
{
8001465e:	1101                	add	sp,sp,-32
80014660:	c62a                	sw	a0,12(sp)
80014662:	87ae                	mv	a5,a1
80014664:	00f11523          	sh	a5,10(sp)
    hpm_stat_t stat = status_success;
80014668:	ce02                	sw	zero,28(sp)
    if ((mv < PCFG_SOC_DCDC_MIN_VOLTAGE_IN_MV) || (mv > PCFG_SOC_DCDC_MAX_VOLTAGE_IN_MV)) {
8001466a:	00a15703          	lhu	a4,10(sp)
8001466e:	25700793          	li	a5,599
80014672:	00e7f863          	bgeu	a5,a4,80014682 <.L26>
80014676:	00a15703          	lhu	a4,10(sp)
8001467a:	55f00793          	li	a5,1375
8001467e:	00e7f463          	bgeu	a5,a4,80014686 <.L27>

80014682 <.L26>:
        return status_invalid_argument;
80014682:	4789                	li	a5,2
80014684:	a831                	j	800146a0 <.L28>

80014686 <.L27>:
    }
    ptr->DCDC_MODE = (ptr->DCDC_MODE & ~PCFG_DCDC_MODE_VOLT_MASK) | PCFG_DCDC_MODE_VOLT_SET(mv);
80014686:	47b2                	lw	a5,12(sp)
80014688:	4b98                	lw	a4,16(a5)
8001468a:	77fd                	lui	a5,0xfffff
8001468c:	8f7d                	and	a4,a4,a5
8001468e:	00a15683          	lhu	a3,10(sp)
80014692:	6785                	lui	a5,0x1
80014694:	17fd                	add	a5,a5,-1 # fff <__NOR_CFG_OPTION_segment_size__+0x3ff>
80014696:	8ff5                	and	a5,a5,a3
80014698:	8f5d                	or	a4,a4,a5
8001469a:	47b2                	lw	a5,12(sp)
8001469c:	cb98                	sw	a4,16(a5)
    return stat;
8001469e:	47f2                	lw	a5,28(sp)

800146a0 <.L28>:
}
800146a0:	853e                	mv	a0,a5
800146a2:	6105                	add	sp,sp,32
800146a4:	8082                	ret

Disassembly of section .text.console_init:

800146a6 <console_init>:
#include "hpm_uart_drv.h"

static UART_Type* g_console_uart = NULL;

hpm_stat_t console_init(console_config_t *cfg)
{
800146a6:	7139                	add	sp,sp,-64
800146a8:	de06                	sw	ra,60(sp)
800146aa:	c62a                	sw	a0,12(sp)
    hpm_stat_t stat = status_fail;
800146ac:	4785                	li	a5,1
800146ae:	d63e                	sw	a5,44(sp)

    if (cfg->type == CONSOLE_TYPE_UART) {
800146b0:	47b2                	lw	a5,12(sp)
800146b2:	439c                	lw	a5,0(a5)
800146b4:	e7a1                	bnez	a5,800146fc <.L2>

800146b6 <.LBB2>:
        uart_config_t config = {0};
800146b6:	cc02                	sw	zero,24(sp)
800146b8:	ce02                	sw	zero,28(sp)
800146ba:	d002                	sw	zero,32(sp)
800146bc:	d202                	sw	zero,36(sp)
800146be:	d402                	sw	zero,40(sp)
        uart_default_config((UART_Type *)cfg->base, &config);
800146c0:	47b2                	lw	a5,12(sp)
800146c2:	43dc                	lw	a5,4(a5)
800146c4:	873e                	mv	a4,a5
800146c6:	083c                	add	a5,sp,24
800146c8:	85be                	mv	a1,a5
800146ca:	853a                	mv	a0,a4
800146cc:	e64fb0ef          	jal	8000fd30 <uart_default_config>
        config.src_freq_in_hz = cfg->src_freq_in_hz;
800146d0:	47b2                	lw	a5,12(sp)
800146d2:	479c                	lw	a5,8(a5)
800146d4:	cc3e                	sw	a5,24(sp)
        config.baudrate = cfg->baudrate;
800146d6:	47b2                	lw	a5,12(sp)
800146d8:	47dc                	lw	a5,12(a5)
800146da:	ce3e                	sw	a5,28(sp)
        stat = uart_init((UART_Type *)cfg->base, &config);
800146dc:	47b2                	lw	a5,12(sp)
800146de:	43dc                	lw	a5,4(a5)
800146e0:	873e                	mv	a4,a5
800146e2:	083c                	add	a5,sp,24
800146e4:	85be                	mv	a1,a5
800146e6:	853a                	mv	a0,a4
800146e8:	ccdfe0ef          	jal	800133b4 <uart_init>
800146ec:	d62a                	sw	a0,44(sp)
        if (status_success == stat) {
800146ee:	57b2                	lw	a5,44(sp)
800146f0:	e791                	bnez	a5,800146fc <.L2>
            g_console_uart = (UART_Type *)cfg->base;
800146f2:	47b2                	lw	a5,12(sp)
800146f4:	43dc                	lw	a5,4(a5)
800146f6:	873e                	mv	a4,a5
800146f8:	88e22223          	sw	a4,-1916(tp) # fffff884 <__APB_SRAM_segment_end__+0xbf0d884>

800146fc <.L2>:
        }
    }

    return stat;
800146fc:	57b2                	lw	a5,44(sp)
}
800146fe:	853e                	mv	a0,a5
80014700:	50f2                	lw	ra,60(sp)
80014702:	6121                	add	sp,sp,64
80014704:	8082                	ret

Disassembly of section .text.__SEGGER_RTL_X_file_write:

80014706 <__SEGGER_RTL_X_file_write>:
__attribute__((used)) FILE *stdin  = &__SEGGER_RTL_stdin_file;  /* NOTE: Provide implementation of stdin for RTL. */
__attribute__((used)) FILE *stdout = &__SEGGER_RTL_stdout_file; /* NOTE: Provide implementation of stdout for RTL. */
__attribute__((used)) FILE *stderr = &__SEGGER_RTL_stderr_file; /* NOTE: Provide implementation of stderr for RTL. */

__attribute__((used)) int __SEGGER_RTL_X_file_write(__SEGGER_RTL_FILE *file, const char *data, unsigned int size)
{
80014706:	7179                	add	sp,sp,-48
80014708:	d606                	sw	ra,44(sp)
8001470a:	c62a                	sw	a0,12(sp)
8001470c:	c42e                	sw	a1,8(sp)
8001470e:	c232                	sw	a2,4(sp)
    unsigned int count;
    (void)file;
    for (count = 0; count < size; count++) {
80014710:	ce02                	sw	zero,28(sp)
80014712:	a099                	j	80014758 <.L13>

80014714 <.L17>:
        if (data[count] == '\n') {
80014714:	4722                	lw	a4,8(sp)
80014716:	47f2                	lw	a5,28(sp)
80014718:	97ba                	add	a5,a5,a4
8001471a:	0007c703          	lbu	a4,0(a5)
8001471e:	47a9                	li	a5,10
80014720:	00f71b63          	bne	a4,a5,80014736 <.L20>
            while (status_success != uart_send_byte(g_console_uart, '\r')) {
80014724:	0001                	nop

80014726 <.L15>:
80014726:	88422783          	lw	a5,-1916(tp) # fffff884 <__APB_SRAM_segment_end__+0xbf0d884>
8001472a:	45b5                	li	a1,13
8001472c:	853e                	mv	a0,a5
8001472e:	e58fb0ef          	jal	8000fd86 <uart_send_byte>
80014732:	87aa                	mv	a5,a0
80014734:	fbed                	bnez	a5,80014726 <.L15>

80014736 <.L20>:
            }
        }
        while (status_success != uart_send_byte(g_console_uart, data[count])) {
80014736:	0001                	nop

80014738 <.L16>:
80014738:	88422683          	lw	a3,-1916(tp) # fffff884 <__APB_SRAM_segment_end__+0xbf0d884>
8001473c:	4722                	lw	a4,8(sp)
8001473e:	47f2                	lw	a5,28(sp)
80014740:	97ba                	add	a5,a5,a4
80014742:	0007c783          	lbu	a5,0(a5)
80014746:	85be                	mv	a1,a5
80014748:	8536                	mv	a0,a3
8001474a:	e3cfb0ef          	jal	8000fd86 <uart_send_byte>
8001474e:	87aa                	mv	a5,a0
80014750:	f7e5                	bnez	a5,80014738 <.L16>
    for (count = 0; count < size; count++) {
80014752:	47f2                	lw	a5,28(sp)
80014754:	0785                	add	a5,a5,1
80014756:	ce3e                	sw	a5,28(sp)

80014758 <.L13>:
80014758:	4772                	lw	a4,28(sp)
8001475a:	4792                	lw	a5,4(sp)
8001475c:	faf76ce3          	bltu	a4,a5,80014714 <.L17>
        }
    }
    while (status_success != uart_flush(g_console_uart)) {
80014760:	0001                	nop

80014762 <.L18>:
80014762:	88422783          	lw	a5,-1916(tp) # fffff884 <__APB_SRAM_segment_end__+0xbf0d884>
80014766:	853e                	mv	a0,a5
80014768:	dc9fe0ef          	jal	80013530 <uart_flush>
8001476c:	87aa                	mv	a5,a0
8001476e:	fbf5                	bnez	a5,80014762 <.L18>
    }
    return count;
80014770:	47f2                	lw	a5,28(sp)

}
80014772:	853e                	mv	a0,a5
80014774:	50b2                	lw	ra,44(sp)
80014776:	6145                	add	sp,sp,48
80014778:	8082                	ret

Disassembly of section .text.__SEGGER_RTL_X_file_stat:

8001477a <__SEGGER_RTL_X_file_stat>:
    }
    return 1;
}

__attribute__((used)) int __SEGGER_RTL_X_file_stat(__SEGGER_RTL_FILE *stream)
{
8001477a:	1141                	add	sp,sp,-16
8001477c:	c62a                	sw	a0,12(sp)
    (void) stream;
    return 0;
8001477e:	4781                	li	a5,0
}
80014780:	853e                	mv	a0,a5
80014782:	0141                	add	sp,sp,16
80014784:	8082                	ret

Disassembly of section .text.__SEGGER_RTL_X_file_bufsize:

80014786 <__SEGGER_RTL_X_file_bufsize>:

__attribute__((used)) int __SEGGER_RTL_X_file_bufsize(__SEGGER_RTL_FILE *stream)
{
80014786:	1141                	add	sp,sp,-16
80014788:	c62a                	sw	a0,12(sp)
    (void) stream;
    return 1;
8001478a:	4785                	li	a5,1
}
8001478c:	853e                	mv	a0,a5
8001478e:	0141                	add	sp,sp,16
80014790:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_puts_no_nl:

80014792 <__SEGGER_RTL_puts_no_nl>:
80014792:	1101                	add	sp,sp,-32
80014794:	cc22                	sw	s0,24(sp)
80014796:	8a022403          	lw	s0,-1888(tp) # fffff8a0 <__APB_SRAM_segment_end__+0xbf0d8a0>
8001479a:	ce06                	sw	ra,28(sp)
8001479c:	c62a                	sw	a0,12(sp)
8001479e:	303000ef          	jal	800152a0 <strlen>
800147a2:	862a                	mv	a2,a0
800147a4:	8522                	mv	a0,s0
800147a6:	4462                	lw	s0,24(sp)
800147a8:	45b2                	lw	a1,12(sp)
800147aa:	40f2                	lw	ra,28(sp)
800147ac:	6105                	add	sp,sp,32
800147ae:	bfa1                	j	80014706 <__SEGGER_RTL_X_file_write>

Disassembly of section .text.libc.signal:

800147b0 <signal>:
800147b0:	4795                	li	a5,5
800147b2:	02a7e063          	bltu	a5,a0,800147d2 <.L18>
800147b6:	86420693          	add	a3,tp,-1948 # fffff864 <__APB_SRAM_segment_end__+0xbf0d864>
800147ba:	00251793          	sll	a5,a0,0x2
800147be:	96be                	add	a3,a3,a5
800147c0:	4288                	lw	a0,0(a3)
800147c2:	86420713          	add	a4,tp,-1948 # fffff864 <__APB_SRAM_segment_end__+0xbf0d864>
800147c6:	e119                	bnez	a0,800147cc <.L17>
800147c8:	6fe18513          	add	a0,gp,1790 # 8000e57e <__SEGGER_RTL_SIGNAL_SIG_DFL>

800147cc <.L17>:
800147cc:	973e                	add	a4,a4,a5
800147ce:	c30c                	sw	a1,0(a4)
800147d0:	8082                	ret

800147d2 <.L18>:
800147d2:	8000f537          	lui	a0,0x8000f
800147d6:	bca50513          	add	a0,a0,-1078 # 8000ebca <__SEGGER_RTL_SIGNAL_SIG_ERR>
800147da:	8082                	ret

Disassembly of section .text.libc.raise:

800147dc <raise>:
800147dc:	1141                	add	sp,sp,-16
800147de:	c04a                	sw	s2,0(sp)
800147e0:	8000f937          	lui	s2,0x8000f
800147e4:	97e90593          	add	a1,s2,-1666 # 8000e97e <__SEGGER_RTL_SIGNAL_SIG_IGN>
800147e8:	c226                	sw	s1,4(sp)
800147ea:	c606                	sw	ra,12(sp)
800147ec:	c422                	sw	s0,8(sp)
800147ee:	84aa                	mv	s1,a0
800147f0:	37c1                	jal	800147b0 <signal>
800147f2:	8000f7b7          	lui	a5,0x8000f
800147f6:	bca78793          	add	a5,a5,-1078 # 8000ebca <__SEGGER_RTL_SIGNAL_SIG_ERR>
800147fa:	02f50b63          	beq	a0,a5,80014830 <.L24>
800147fe:	97e90913          	add	s2,s2,-1666
80014802:	842a                	mv	s0,a0
80014804:	01250f63          	beq	a0,s2,80014822 <.L22>
80014808:	6fe18793          	add	a5,gp,1790 # 8000e57e <__SEGGER_RTL_SIGNAL_SIG_DFL>
8001480c:	00f51563          	bne	a0,a5,80014816 <.L23>
80014810:	4505                	li	a0,1
80014812:	86bee0ef          	jal	8000307c <exit>

80014816 <.L23>:
80014816:	6fe18593          	add	a1,gp,1790 # 8000e57e <__SEGGER_RTL_SIGNAL_SIG_DFL>
8001481a:	8526                	mv	a0,s1
8001481c:	3f51                	jal	800147b0 <signal>
8001481e:	8526                	mv	a0,s1
80014820:	9402                	jalr	s0

80014822 <.L22>:
80014822:	4501                	li	a0,0

80014824 <.L20>:
80014824:	40b2                	lw	ra,12(sp)
80014826:	4422                	lw	s0,8(sp)
80014828:	4492                	lw	s1,4(sp)
8001482a:	4902                	lw	s2,0(sp)
8001482c:	0141                	add	sp,sp,16
8001482e:	8082                	ret

80014830 <.L24>:
80014830:	557d                	li	a0,-1
80014832:	bfcd                	j	80014824 <.L20>

Disassembly of section .text.libc.abort:

80014834 <abort>:
80014834:	1141                	add	sp,sp,-16
80014836:	c606                	sw	ra,12(sp)

80014838 <.L27>:
80014838:	4501                	li	a0,0
8001483a:	374d                	jal	800147dc <raise>
8001483c:	bff5                	j	80014838 <.L27>

Disassembly of section .text.libc.__SEGGER_RTL_X_assert:

8001483e <__SEGGER_RTL_X_assert>:
8001483e:	1101                	add	sp,sp,-32
80014840:	cc22                	sw	s0,24(sp)
80014842:	ca26                	sw	s1,20(sp)
80014844:	842a                	mv	s0,a0
80014846:	84ae                	mv	s1,a1
80014848:	8532                	mv	a0,a2
8001484a:	858a                	mv	a1,sp
8001484c:	4629                	li	a2,10
8001484e:	ce06                	sw	ra,28(sp)
80014850:	eb4fc0ef          	jal	80010f04 <itoa>
80014854:	8526                	mv	a0,s1
80014856:	3f35                	jal	80014792 <__SEGGER_RTL_puts_no_nl>
80014858:	6a018513          	add	a0,gp,1696 # 8000e520 <.LC0>
8001485c:	3f1d                	jal	80014792 <__SEGGER_RTL_puts_no_nl>
8001485e:	850a                	mv	a0,sp
80014860:	3f0d                	jal	80014792 <__SEGGER_RTL_puts_no_nl>
80014862:	6a418513          	add	a0,gp,1700 # 8000e524 <.LC1>
80014866:	3735                	jal	80014792 <__SEGGER_RTL_puts_no_nl>
80014868:	8522                	mv	a0,s0
8001486a:	3725                	jal	80014792 <__SEGGER_RTL_puts_no_nl>
8001486c:	6bc18513          	add	a0,gp,1724 # 8000e53c <.LC2>
80014870:	370d                	jal	80014792 <__SEGGER_RTL_puts_no_nl>
80014872:	37c9                	jal	80014834 <abort>

Disassembly of section .text.libc.__adddf3:

80014874 <__adddf3>:
80014874:	800007b7          	lui	a5,0x80000
80014878:	00d5c8b3          	xor	a7,a1,a3
8001487c:	1008c263          	bltz	a7,80014980 <.L__adddf3_subtract>
80014880:	00b6e863          	bltu	a3,a1,80014890 <.L__adddf3_add_already_ordered>
80014884:	8d31                	xor	a0,a0,a2
80014886:	8e29                	xor	a2,a2,a0
80014888:	8d31                	xor	a0,a0,a2
8001488a:	8db5                	xor	a1,a1,a3
8001488c:	8ead                	xor	a3,a3,a1
8001488e:	8db5                	xor	a1,a1,a3

80014890 <.L__adddf3_add_already_ordered>:
80014890:	00159813          	sll	a6,a1,0x1
80014894:	01585813          	srl	a6,a6,0x15
80014898:	00169893          	sll	a7,a3,0x1
8001489c:	0158d893          	srl	a7,a7,0x15
800148a0:	0c088063          	beqz	a7,80014960 <.L__adddf3_add_zero>
800148a4:	00180713          	add	a4,a6,1
800148a8:	0756                	sll	a4,a4,0x15
800148aa:	c759                	beqz	a4,80014938 <.L__adddf3_done>
800148ac:	41180733          	sub	a4,a6,a7
800148b0:	03500293          	li	t0,53
800148b4:	08e2e263          	bltu	t0,a4,80014938 <.L__adddf3_done>
800148b8:	0145d813          	srl	a6,a1,0x14
800148bc:	06ae                	sll	a3,a3,0xb
800148be:	8edd                	or	a3,a3,a5
800148c0:	82ad                	srl	a3,a3,0xb
800148c2:	05ae                	sll	a1,a1,0xb
800148c4:	8ddd                	or	a1,a1,a5
800148c6:	85ad                	sra	a1,a1,0xb
800148c8:	02000293          	li	t0,32
800148cc:	06577763          	bgeu	a4,t0,8001493a <.L__adddf3_add_shifted_word>
800148d0:	4881                	li	a7,0
800148d2:	cf01                	beqz	a4,800148ea <.L__adddf3_add_no_shift>
800148d4:	40e002b3          	neg	t0,a4
800148d8:	005618b3          	sll	a7,a2,t0
800148dc:	00e65633          	srl	a2,a2,a4
800148e0:	005692b3          	sll	t0,a3,t0
800148e4:	9616                	add	a2,a2,t0
800148e6:	00e6d6b3          	srl	a3,a3,a4

800148ea <.L__adddf3_add_no_shift>:
800148ea:	9532                	add	a0,a0,a2
800148ec:	00c532b3          	sltu	t0,a0,a2
800148f0:	95b6                	add	a1,a1,a3
800148f2:	00d5b333          	sltu	t1,a1,a3
800148f6:	9596                	add	a1,a1,t0
800148f8:	00031463          	bnez	t1,80014900 <.L__adddf3_normalization_required>
800148fc:	0255f163          	bgeu	a1,t0,8001491e <.L__adddf3_already_normalized>

80014900 <.L__adddf3_normalization_required>:
80014900:	00280613          	add	a2,a6,2
80014904:	0656                	sll	a2,a2,0x15
80014906:	c235                	beqz	a2,8001496a <.L__adddf3_inf>
80014908:	01f51613          	sll	a2,a0,0x1f
8001490c:	011032b3          	snez	t0,a7
80014910:	005608b3          	add	a7,a2,t0
80014914:	8105                	srl	a0,a0,0x1
80014916:	01f59693          	sll	a3,a1,0x1f
8001491a:	8d55                	or	a0,a0,a3
8001491c:	8185                	srl	a1,a1,0x1

8001491e <.L__adddf3_already_normalized>:
8001491e:	0805                	add	a6,a6,1
80014920:	0852                	sll	a6,a6,0x14

80014922 <.L__adddf3_perform_rounding>:
80014922:	0008da63          	bgez	a7,80014936 <.L__adddf3_add_no_tie>
80014926:	0505                	add	a0,a0,1
80014928:	00153293          	seqz	t0,a0
8001492c:	9596                	add	a1,a1,t0
8001492e:	0886                	sll	a7,a7,0x1
80014930:	00089363          	bnez	a7,80014936 <.L__adddf3_add_no_tie>
80014934:	9979                	and	a0,a0,-2

80014936 <.L__adddf3_add_no_tie>:
80014936:	95c2                	add	a1,a1,a6

80014938 <.L__adddf3_done>:
80014938:	8082                	ret

8001493a <.L__adddf3_add_shifted_word>:
8001493a:	88b2                	mv	a7,a2
8001493c:	1701                	add	a4,a4,-32
8001493e:	cb11                	beqz	a4,80014952 <.L__adddf3_already_aligned>
80014940:	40e008b3          	neg	a7,a4
80014944:	011698b3          	sll	a7,a3,a7
80014948:	00e6d6b3          	srl	a3,a3,a4
8001494c:	00c03733          	snez	a4,a2
80014950:	98ba                	add	a7,a7,a4

80014952 <.L__adddf3_already_aligned>:
80014952:	9536                	add	a0,a0,a3
80014954:	00d532b3          	sltu	t0,a0,a3
80014958:	9596                	add	a1,a1,t0
8001495a:	fc55f2e3          	bgeu	a1,t0,8001491e <.L__adddf3_already_normalized>
8001495e:	b74d                	j	80014900 <.L__adddf3_normalization_required>

80014960 <.L__adddf3_add_zero>:
80014960:	fc081ce3          	bnez	a6,80014938 <.L__adddf3_done>
80014964:	8dfd                	and	a1,a1,a5
80014966:	4501                	li	a0,0
80014968:	bfc1                	j	80014938 <.L__adddf3_done>

8001496a <.L__adddf3_inf>:
8001496a:	0805                	add	a6,a6,1
8001496c:	01481593          	sll	a1,a6,0x14
80014970:	4501                	li	a0,0
80014972:	b7d9                	j	80014938 <.L__adddf3_done>

80014974 <.L__adddf3_sub_inf_nan>:
80014974:	fce892e3          	bne	a7,a4,80014938 <.L__adddf3_done>
80014978:	7ff805b7          	lui	a1,0x7ff80
8001497c:	4501                	li	a0,0
8001497e:	bf6d                	j	80014938 <.L__adddf3_done>

80014980 <.L__adddf3_subtract>:
80014980:	8ebd                	xor	a3,a3,a5
80014982:	00b6ed63          	bltu	a3,a1,8001499c <.L__adddf3_sub_already_ordered>
80014986:	00b69463          	bne	a3,a1,8001498e <.L__adddf3_sub_must_exchange>
8001498a:	00a66963          	bltu	a2,a0,8001499c <.L__adddf3_sub_already_ordered>

8001498e <.L__adddf3_sub_must_exchange>:
8001498e:	8ebd                	xor	a3,a3,a5
80014990:	8d31                	xor	a0,a0,a2
80014992:	8e29                	xor	a2,a2,a0
80014994:	8d31                	xor	a0,a0,a2
80014996:	8db5                	xor	a1,a1,a3
80014998:	8ead                	xor	a3,a3,a1
8001499a:	8db5                	xor	a1,a1,a3

8001499c <.L__adddf3_sub_already_ordered>:
8001499c:	00b58833          	add	a6,a1,a1
800149a0:	00d688b3          	add	a7,a3,a3
800149a4:	ffe00737          	lui	a4,0xffe00
800149a8:	fce876e3          	bgeu	a6,a4,80014974 <.L__adddf3_sub_inf_nan>
800149ac:	01585813          	srl	a6,a6,0x15
800149b0:	0158d893          	srl	a7,a7,0x15
800149b4:	0a088f63          	beqz	a7,80014a72 <.L__adddf3_subtracting_zero>
800149b8:	41180733          	sub	a4,a6,a7
800149bc:	03600293          	li	t0,54
800149c0:	f6e2ece3          	bltu	t0,a4,80014938 <.L__adddf3_done>
800149c4:	83c2                	mv	t2,a6
800149c6:	0145d813          	srl	a6,a1,0x14
800149ca:	06ae                	sll	a3,a3,0xb
800149cc:	8edd                	or	a3,a3,a5
800149ce:	82ad                	srl	a3,a3,0xb
800149d0:	05ae                	sll	a1,a1,0xb
800149d2:	8ddd                	or	a1,a1,a5
800149d4:	81ad                	srl	a1,a1,0xb
800149d6:	4285                	li	t0,1
800149d8:	0ae2ef63          	bltu	t0,a4,80014a96 <.L__adddf3_sub_align_far>
800149dc:	00571a63          	bne	a4,t0,800149f0 <.L__adddf3_sub_already_aligned>
800149e0:	01f61713          	sll	a4,a2,0x1f
800149e4:	8205                	srl	a2,a2,0x1
800149e6:	01f69893          	sll	a7,a3,0x1f
800149ea:	01166633          	or	a2,a2,a7
800149ee:	8285                	srl	a3,a3,0x1

800149f0 <.L__adddf3_sub_already_aligned>:
800149f0:	82aa                	mv	t0,a0
800149f2:	8d11                	sub	a0,a0,a2
800149f4:	00a2b2b3          	sltu	t0,t0,a0
800149f8:	8d95                	sub	a1,a1,a3
800149fa:	405585b3          	sub	a1,a1,t0
800149fe:	c711                	beqz	a4,80014a0a <.L__adddf3_sub_single_done>
80014a00:	00153293          	seqz	t0,a0
80014a04:	157d                	add	a0,a0,-1
80014a06:	405585b3          	sub	a1,a1,t0

80014a0a <.L__adddf3_sub_single_done>:
80014a0a:	c9ad                	beqz	a1,80014a7c <.L__adddf3_high_word_cancelled>
80014a0c:	00b59293          	sll	t0,a1,0xb
80014a10:	1202ca63          	bltz	t0,80014b44 <.L__adddf3_sub_normalized>

80014a14 <.L__adddf3_first_normalization_step>:
80014a14:	000522b3          	sltz	t0,a0
80014a18:	952a                	add	a0,a0,a0
80014a1a:	95ae                	add	a1,a1,a1
80014a1c:	9596                	add	a1,a1,t0
80014a1e:	837d                	srl	a4,a4,0x1f
80014a20:	953a                	add	a0,a0,a4
80014a22:	4705                	li	a4,1

80014a24 <.L__adddf3_try_shift_4>:
80014a24:	0115d293          	srl	t0,a1,0x11
80014a28:	00029963          	bnez	t0,80014a3a <.L__adddf3_cant_shift_4>
80014a2c:	0711                	add	a4,a4,4 # ffe00004 <__APB_SRAM_segment_end__+0xbd0e004>
80014a2e:	0592                	sll	a1,a1,0x4
80014a30:	01c55293          	srl	t0,a0,0x1c
80014a34:	0512                	sll	a0,a0,0x4
80014a36:	9596                	add	a1,a1,t0
80014a38:	b7f5                	j	80014a24 <.L__adddf3_try_shift_4>

80014a3a <.L__adddf3_cant_shift_4>:
80014a3a:	00b59293          	sll	t0,a1,0xb
80014a3e:	0002cc63          	bltz	t0,80014a56 <.L__adddf3_normalized>

80014a42 <.L__adddf3_normalize>:
80014a42:	0705                	add	a4,a4,1
80014a44:	000522b3          	sltz	t0,a0
80014a48:	952a                	add	a0,a0,a0
80014a4a:	95ae                	add	a1,a1,a1
80014a4c:	9596                	add	a1,a1,t0

80014a4e <.L__adddf3_pre_normalize>:
80014a4e:	00b59293          	sll	t0,a1,0xb
80014a52:	fe02d8e3          	bgez	t0,80014a42 <.L__adddf3_normalize>

80014a56 <.L__adddf3_normalized>:
80014a56:	861e                	mv	a2,t2
80014a58:	00c77863          	bgeu	a4,a2,80014a68 <.L__adddf3_signed_zero>
80014a5c:	40e80833          	sub	a6,a6,a4
80014a60:	187d                	add	a6,a6,-1
80014a62:	0852                	sll	a6,a6,0x14
80014a64:	95c2                	add	a1,a1,a6
80014a66:	bdc9                	j	80014938 <.L__adddf3_done>

80014a68 <.L__adddf3_signed_zero>:
80014a68:	00b85593          	srl	a1,a6,0xb
80014a6c:	05fe                	sll	a1,a1,0x1f
80014a6e:	4501                	li	a0,0
80014a70:	b5e1                	j	80014938 <.L__adddf3_done>

80014a72 <.L__adddf3_subtracting_zero>:
80014a72:	ec0813e3          	bnez	a6,80014938 <.L__adddf3_done>
80014a76:	4501                	li	a0,0
80014a78:	4581                	li	a1,0
80014a7a:	bd7d                	j	80014938 <.L__adddf3_done>

80014a7c <.L__adddf3_high_word_cancelled>:
80014a7c:	00e56633          	or	a2,a0,a4
80014a80:	ea060ce3          	beqz	a2,80014938 <.L__adddf3_done>
80014a84:	001008b7          	lui	a7,0x100
80014a88:	f91576e3          	bgeu	a0,a7,80014a14 <.L__adddf3_first_normalization_step>
80014a8c:	85aa                	mv	a1,a0
80014a8e:	853a                	mv	a0,a4
80014a90:	02000713          	li	a4,32
80014a94:	bf6d                	j	80014a4e <.L__adddf3_pre_normalize>

80014a96 <.L__adddf3_sub_align_far>:
80014a96:	02000293          	li	t0,32
80014a9a:	04574863          	blt	a4,t0,80014aea <.L__adddf3_aligned_on_top>
80014a9e:	04570263          	beq	a4,t0,80014ae2 <.L__adddf3_word_aligned_on_top>
80014aa2:	1701                	add	a4,a4,-32
80014aa4:	40e002b3          	neg	t0,a4
80014aa8:	00e65333          	srl	t1,a2,a4
80014aac:	005618b3          	sll	a7,a2,t0
80014ab0:	00569633          	sll	a2,a3,t0
80014ab4:	961a                	add	a2,a2,t1
80014ab6:	00e6d6b3          	srl	a3,a3,a4
80014aba:	011038b3          	snez	a7,a7
80014abe:	00c8e8b3          	or	a7,a7,a2
80014ac2:	4601                	li	a2,0
80014ac4:	82aa                	mv	t0,a0
80014ac6:	8d15                	sub	a0,a0,a3
80014ac8:	00a2b2b3          	sltu	t0,t0,a0
80014acc:	405585b3          	sub	a1,a1,t0
80014ad0:	41100733          	neg	a4,a7
80014ad4:	c729                	beqz	a4,80014b1e <.L__adddf3_sub_normalize>
80014ad6:	00153293          	seqz	t0,a0
80014ada:	157d                	add	a0,a0,-1
80014adc:	405585b3          	sub	a1,a1,t0
80014ae0:	a83d                	j	80014b1e <.L__adddf3_sub_normalize>

80014ae2 <.L__adddf3_word_aligned_on_top>:
80014ae2:	88b2                	mv	a7,a2
80014ae4:	8636                	mv	a2,a3
80014ae6:	4681                	li	a3,0
80014ae8:	a821                	j	80014b00 <.L__adddf3_aligned_subtract>

80014aea <.L__adddf3_aligned_on_top>:
80014aea:	40e002b3          	neg	t0,a4
80014aee:	00e65333          	srl	t1,a2,a4
80014af2:	005618b3          	sll	a7,a2,t0
80014af6:	00569633          	sll	a2,a3,t0
80014afa:	961a                	add	a2,a2,t1
80014afc:	00e6d6b3          	srl	a3,a3,a4

80014b00 <.L__adddf3_aligned_subtract>:
80014b00:	82aa                	mv	t0,a0
80014b02:	8d11                	sub	a0,a0,a2
80014b04:	00a2b2b3          	sltu	t0,t0,a0
80014b08:	8d95                	sub	a1,a1,a3
80014b0a:	405585b3          	sub	a1,a1,t0
80014b0e:	41100733          	neg	a4,a7
80014b12:	c711                	beqz	a4,80014b1e <.L__adddf3_sub_normalize>
80014b14:	00153293          	seqz	t0,a0
80014b18:	157d                	add	a0,a0,-1
80014b1a:	405585b3          	sub	a1,a1,t0

80014b1e <.L__adddf3_sub_normalize>:
80014b1e:	00c59893          	sll	a7,a1,0xc
80014b22:	00b59293          	sll	t0,a1,0xb
80014b26:	0002cf63          	bltz	t0,80014b44 <.L__adddf3_sub_normalized>
80014b2a:	187d                	add	a6,a6,-1
80014b2c:	000522b3          	sltz	t0,a0
80014b30:	952a                	add	a0,a0,a0
80014b32:	95ae                	add	a1,a1,a1
80014b34:	9596                	add	a1,a1,t0
80014b36:	000722b3          	sltz	t0,a4
80014b3a:	973a                	add	a4,a4,a4
80014b3c:	9516                	add	a0,a0,t0
80014b3e:	005532b3          	sltu	t0,a0,t0
80014b42:	9596                	add	a1,a1,t0

80014b44 <.L__adddf3_sub_normalized>:
80014b44:	187d                	add	a6,a6,-1
80014b46:	0852                	sll	a6,a6,0x14
80014b48:	88ba                	mv	a7,a4
80014b4a:	bbe1                	j	80014922 <.L__adddf3_perform_rounding>

Disassembly of section .text.libc.__mulsf3:

80014b4c <__mulsf3>:
80014b4c:	80000737          	lui	a4,0x80000
80014b50:	0ff00293          	li	t0,255
80014b54:	00b547b3          	xor	a5,a0,a1
80014b58:	8ff9                	and	a5,a5,a4
80014b5a:	00151613          	sll	a2,a0,0x1
80014b5e:	8261                	srl	a2,a2,0x18
80014b60:	00159693          	sll	a3,a1,0x1
80014b64:	82e1                	srl	a3,a3,0x18
80014b66:	ce29                	beqz	a2,80014bc0 <.L__mulsf3_lhs_zero_or_subnormal>
80014b68:	c6bd                	beqz	a3,80014bd6 <.L__mulsf3_rhs_zero_or_subnormal>
80014b6a:	04560f63          	beq	a2,t0,80014bc8 <.L__mulsf3_lhs_inf_or_nan>
80014b6e:	06568963          	beq	a3,t0,80014be0 <.L__mulsf3_rhs_inf_or_nan>
80014b72:	9636                	add	a2,a2,a3
80014b74:	0522                	sll	a0,a0,0x8
80014b76:	8d59                	or	a0,a0,a4
80014b78:	05a2                	sll	a1,a1,0x8
80014b7a:	8dd9                	or	a1,a1,a4
80014b7c:	02b506b3          	mul	a3,a0,a1
80014b80:	02b53533          	mulhu	a0,a0,a1
80014b84:	00d036b3          	snez	a3,a3
80014b88:	8d55                	or	a0,a0,a3
80014b8a:	00054463          	bltz	a0,80014b92 <.L__mulsf3_normalized>
80014b8e:	0506                	sll	a0,a0,0x1
80014b90:	167d                	add	a2,a2,-1

80014b92 <.L__mulsf3_normalized>:
80014b92:	f8160613          	add	a2,a2,-127
80014b96:	04064863          	bltz	a2,80014be6 <.L__mulsf3_zero_or_underflow>
80014b9a:	12fd                	add	t0,t0,-1 # ffffffff <__APB_SRAM_segment_end__+0xbf0dfff>
80014b9c:	00565f63          	bge	a2,t0,80014bba <.L__mulsf3_inf>
80014ba0:	01851693          	sll	a3,a0,0x18
80014ba4:	8121                	srl	a0,a0,0x8
80014ba6:	065e                	sll	a2,a2,0x17
80014ba8:	9532                	add	a0,a0,a2
80014baa:	0006d663          	bgez	a3,80014bb6 <.L__mulsf3_apply_sign>
80014bae:	0505                	add	a0,a0,1
80014bb0:	0686                	sll	a3,a3,0x1
80014bb2:	e291                	bnez	a3,80014bb6 <.L__mulsf3_apply_sign>
80014bb4:	9979                	and	a0,a0,-2

80014bb6 <.L__mulsf3_apply_sign>:
80014bb6:	8d5d                	or	a0,a0,a5
80014bb8:	8082                	ret

80014bba <.L__mulsf3_inf>:
80014bba:	7f800537          	lui	a0,0x7f800
80014bbe:	bfe5                	j	80014bb6 <.L__mulsf3_apply_sign>

80014bc0 <.L__mulsf3_lhs_zero_or_subnormal>:
80014bc0:	00568d63          	beq	a3,t0,80014bda <.L__mulsf3_nan>

80014bc4 <.L__mulsf3_signed_zero>:
80014bc4:	853e                	mv	a0,a5
80014bc6:	8082                	ret

80014bc8 <.L__mulsf3_lhs_inf_or_nan>:
80014bc8:	0526                	sll	a0,a0,0x9
80014bca:	e901                	bnez	a0,80014bda <.L__mulsf3_nan>
80014bcc:	fe5697e3          	bne	a3,t0,80014bba <.L__mulsf3_inf>
80014bd0:	05a6                	sll	a1,a1,0x9
80014bd2:	e581                	bnez	a1,80014bda <.L__mulsf3_nan>
80014bd4:	b7dd                	j	80014bba <.L__mulsf3_inf>

80014bd6 <.L__mulsf3_rhs_zero_or_subnormal>:
80014bd6:	fe5617e3          	bne	a2,t0,80014bc4 <.L__mulsf3_signed_zero>

80014bda <.L__mulsf3_nan>:
80014bda:	7fc00537          	lui	a0,0x7fc00
80014bde:	8082                	ret

80014be0 <.L__mulsf3_rhs_inf_or_nan>:
80014be0:	05a6                	sll	a1,a1,0x9
80014be2:	fde5                	bnez	a1,80014bda <.L__mulsf3_nan>
80014be4:	bfd9                	j	80014bba <.L__mulsf3_inf>

80014be6 <.L__mulsf3_zero_or_underflow>:
80014be6:	0605                	add	a2,a2,1
80014be8:	fe71                	bnez	a2,80014bc4 <.L__mulsf3_signed_zero>
80014bea:	8521                	sra	a0,a0,0x8
80014bec:	00150293          	add	t0,a0,1 # 7fc00001 <__NONCACHEABLE_RAM_segment_end__+0x3ec00001>
80014bf0:	0509                	add	a0,a0,2
80014bf2:	fc0299e3          	bnez	t0,80014bc4 <.L__mulsf3_signed_zero>
80014bf6:	00800537          	lui	a0,0x800
80014bfa:	bf75                	j	80014bb6 <.L__mulsf3_apply_sign>

Disassembly of section .text.libc.__muldf3:

80014bfc <__muldf3>:
80014bfc:	800008b7          	lui	a7,0x80000
80014c00:	00d5c833          	xor	a6,a1,a3
80014c04:	01187eb3          	and	t4,a6,a7
80014c08:	00b58733          	add	a4,a1,a1
80014c0c:	00d687b3          	add	a5,a3,a3
80014c10:	ffe00837          	lui	a6,0xffe00
80014c14:	0d077363          	bgeu	a4,a6,80014cda <.L__muldf3_lhs_nan_or_inf>
80014c18:	0d07ff63          	bgeu	a5,a6,80014cf6 <.L__muldf3_rhs_nan_or_inf>
80014c1c:	8355                	srl	a4,a4,0x15
80014c1e:	c76d                	beqz	a4,80014d08 <.L__muldf3_signed_zero>
80014c20:	83d5                	srl	a5,a5,0x15
80014c22:	c3fd                	beqz	a5,80014d08 <.L__muldf3_signed_zero>
80014c24:	06ae                	sll	a3,a3,0xb
80014c26:	0116e6b3          	or	a3,a3,a7
80014c2a:	82ad                	srl	a3,a3,0xb
80014c2c:	05ae                	sll	a1,a1,0xb
80014c2e:	0115e5b3          	or	a1,a1,a7
80014c32:	01555813          	srl	a6,a0,0x15
80014c36:	052e                	sll	a0,a0,0xb
80014c38:	010582b3          	add	t0,a1,a6
80014c3c:	00f70333          	add	t1,a4,a5
80014c40:	02c50733          	mul	a4,a0,a2
80014c44:	02c537b3          	mulhu	a5,a0,a2
80014c48:	02d50833          	mul	a6,a0,a3
80014c4c:	02d538b3          	mulhu	a7,a0,a3
80014c50:	983e                	add	a6,a6,a5
80014c52:	00f837b3          	sltu	a5,a6,a5
80014c56:	98be                	add	a7,a7,a5
80014c58:	02c28533          	mul	a0,t0,a2
80014c5c:	02c2b5b3          	mulhu	a1,t0,a2
80014c60:	982a                	add	a6,a6,a0
80014c62:	00a83533          	sltu	a0,a6,a0
80014c66:	98ae                	add	a7,a7,a1
80014c68:	00b8b5b3          	sltu	a1,a7,a1
80014c6c:	98aa                	add	a7,a7,a0
80014c6e:	00a8b533          	sltu	a0,a7,a0
80014c72:	00b50633          	add	a2,a0,a1
80014c76:	02d28533          	mul	a0,t0,a3
80014c7a:	02d2b5b3          	mulhu	a1,t0,a3
80014c7e:	9546                	add	a0,a0,a7
80014c80:	011538b3          	sltu	a7,a0,a7
80014c84:	95c6                	add	a1,a1,a7
80014c86:	95b2                	add	a1,a1,a2
80014c88:	00e03733          	snez	a4,a4
80014c8c:	00e86833          	or	a6,a6,a4
80014c90:	871a                	mv	a4,t1
80014c92:	00b59293          	sll	t0,a1,0xb
80014c96:	0002cc63          	bltz	t0,80014cae <.L__muldf3_normalized>
80014c9a:	000822b3          	sltz	t0,a6
80014c9e:	9842                	add	a6,a6,a6
80014ca0:	00052333          	sltz	t1,a0
80014ca4:	952a                	add	a0,a0,a0
80014ca6:	9516                	add	a0,a0,t0
80014ca8:	95ae                	add	a1,a1,a1
80014caa:	959a                	add	a1,a1,t1
80014cac:	177d                	add	a4,a4,-1 # 7fffffff <__NONCACHEABLE_RAM_segment_end__+0x3effffff>

80014cae <.L__muldf3_normalized>:
80014cae:	3ff00793          	li	a5,1023
80014cb2:	8f1d                	sub	a4,a4,a5
80014cb4:	04074a63          	bltz	a4,80014d08 <.L__muldf3_signed_zero>
80014cb8:	0786                	sll	a5,a5,0x1
80014cba:	04f75363          	bge	a4,a5,80014d00 <.L__muldf3_inf>
80014cbe:	0752                	sll	a4,a4,0x14
80014cc0:	95ba                	add	a1,a1,a4
80014cc2:	00085a63          	bgez	a6,80014cd6 <.L__muldf3_apply_sign>
80014cc6:	0505                	add	a0,a0,1 # 800001 <_flash_size+0x1>
80014cc8:	00153613          	seqz	a2,a0
80014ccc:	95b2                	add	a1,a1,a2
80014cce:	0806                	sll	a6,a6,0x1
80014cd0:	00081363          	bnez	a6,80014cd6 <.L__muldf3_apply_sign>
80014cd4:	9979                	and	a0,a0,-2

80014cd6 <.L__muldf3_apply_sign>:
80014cd6:	95f6                	add	a1,a1,t4
80014cd8:	8082                	ret

80014cda <.L__muldf3_lhs_nan_or_inf>:
80014cda:	01071a63          	bne	a4,a6,80014cee <.L__muldf3_nan>
80014cde:	e901                	bnez	a0,80014cee <.L__muldf3_nan>
80014ce0:	00f86763          	bltu	a6,a5,80014cee <.L__muldf3_nan>
80014ce4:	0107e363          	bltu	a5,a6,80014cea <.L__muldf3_rhs_could_be_zero>
80014ce8:	e219                	bnez	a2,80014cee <.L__muldf3_nan>

80014cea <.L__muldf3_rhs_could_be_zero>:
80014cea:	83d5                	srl	a5,a5,0x15
80014cec:	eb91                	bnez	a5,80014d00 <.L__muldf3_inf>

80014cee <.L__muldf3_nan>:
80014cee:	7ff805b7          	lui	a1,0x7ff80

80014cf2 <.L__muldf3_load_zero_lo>:
80014cf2:	4501                	li	a0,0
80014cf4:	8082                	ret

80014cf6 <.L__muldf3_rhs_nan_or_inf>:
80014cf6:	ff079ce3          	bne	a5,a6,80014cee <.L__muldf3_nan>
80014cfa:	fa75                	bnez	a2,80014cee <.L__muldf3_nan>
80014cfc:	8355                	srl	a4,a4,0x15
80014cfe:	db65                	beqz	a4,80014cee <.L__muldf3_nan>

80014d00 <.L__muldf3_inf>:
80014d00:	7ff005b7          	lui	a1,0x7ff00
80014d04:	4501                	li	a0,0
80014d06:	bfc1                	j	80014cd6 <.L__muldf3_apply_sign>

80014d08 <.L__muldf3_signed_zero>:
80014d08:	85f6                	mv	a1,t4
80014d0a:	b7e5                	j	80014cf2 <.L__muldf3_load_zero_lo>

Disassembly of section .text.libc.__divsf3:

80014d0c <__divsf3>:
80014d0c:	0ff00293          	li	t0,255
80014d10:	00151713          	sll	a4,a0,0x1
80014d14:	8361                	srl	a4,a4,0x18
80014d16:	00159793          	sll	a5,a1,0x1
80014d1a:	83e1                	srl	a5,a5,0x18
80014d1c:	00b54333          	xor	t1,a0,a1
80014d20:	01f35313          	srl	t1,t1,0x1f
80014d24:	037e                	sll	t1,t1,0x1f
80014d26:	cf4d                	beqz	a4,80014de0 <.L__divsf3_lhs_zero_or_subnormal>
80014d28:	cbe9                	beqz	a5,80014dfa <.L__divsf3_rhs_zero_or_subnormal>
80014d2a:	0c570363          	beq	a4,t0,80014df0 <.L__divsf3_lhs_inf_or_nan>
80014d2e:	0c578b63          	beq	a5,t0,80014e04 <.L__divsf3_rhs_inf_or_nan>
80014d32:	8f1d                	sub	a4,a4,a5
80014d34:	9dc18293          	add	t0,gp,-1572 # 8000d85c <__SEGGER_RTL_fdiv_reciprocal_table>
80014d38:	00f5d693          	srl	a3,a1,0xf
80014d3c:	0fc6f693          	and	a3,a3,252
80014d40:	9696                	add	a3,a3,t0
80014d42:	429c                	lw	a5,0(a3)
80014d44:	4187d613          	sra	a2,a5,0x18
80014d48:	00f59693          	sll	a3,a1,0xf
80014d4c:	82e1                	srl	a3,a3,0x18
80014d4e:	0016f293          	and	t0,a3,1
80014d52:	8285                	srl	a3,a3,0x1
80014d54:	fc068693          	add	a3,a3,-64
80014d58:	9696                	add	a3,a3,t0
80014d5a:	02d60633          	mul	a2,a2,a3
80014d5e:	07a2                	sll	a5,a5,0x8
80014d60:	83a1                	srl	a5,a5,0x8
80014d62:	963e                	add	a2,a2,a5
80014d64:	05a2                	sll	a1,a1,0x8
80014d66:	81a1                	srl	a1,a1,0x8
80014d68:	008007b7          	lui	a5,0x800
80014d6c:	8ddd                	or	a1,a1,a5
80014d6e:	02c586b3          	mul	a3,a1,a2
80014d72:	0522                	sll	a0,a0,0x8
80014d74:	8121                	srl	a0,a0,0x8
80014d76:	8d5d                	or	a0,a0,a5
80014d78:	02c697b3          	mulh	a5,a3,a2
80014d7c:	00b532b3          	sltu	t0,a0,a1
80014d80:	00551533          	sll	a0,a0,t0
80014d84:	40570733          	sub	a4,a4,t0
80014d88:	01465693          	srl	a3,a2,0x14
80014d8c:	8a85                	and	a3,a3,1
80014d8e:	0016c693          	xor	a3,a3,1
80014d92:	062e                	sll	a2,a2,0xb
80014d94:	8e1d                	sub	a2,a2,a5
80014d96:	8e15                	sub	a2,a2,a3
80014d98:	050a                	sll	a0,a0,0x2
80014d9a:	02a617b3          	mulh	a5,a2,a0
80014d9e:	07e70613          	add	a2,a4,126
80014da2:	055a                	sll	a0,a0,0x16
80014da4:	8d0d                	sub	a0,a0,a1
80014da6:	02b786b3          	mul	a3,a5,a1
80014daa:	0fe00293          	li	t0,254
80014dae:	00567f63          	bgeu	a2,t0,80014dcc <.L__divsf3_underflow_or_overflow>
80014db2:	40a68533          	sub	a0,a3,a0
80014db6:	000522b3          	sltz	t0,a0
80014dba:	9796                	add	a5,a5,t0
80014dbc:	0017f513          	and	a0,a5,1
80014dc0:	8385                	srl	a5,a5,0x1
80014dc2:	953e                	add	a0,a0,a5
80014dc4:	065e                	sll	a2,a2,0x17
80014dc6:	9532                	add	a0,a0,a2
80014dc8:	951a                	add	a0,a0,t1
80014dca:	8082                	ret

80014dcc <.L__divsf3_underflow_or_overflow>:
80014dcc:	851a                	mv	a0,t1
80014dce:	00564563          	blt	a2,t0,80014dd8 <.L__divsf3_done>
80014dd2:	7f800337          	lui	t1,0x7f800

80014dd6 <.L__divsf3_apply_sign>:
80014dd6:	951a                	add	a0,a0,t1

80014dd8 <.L__divsf3_done>:
80014dd8:	8082                	ret

80014dda <.L__divsf3_inf>:
80014dda:	7f800537          	lui	a0,0x7f800
80014dde:	bfe5                	j	80014dd6 <.L__divsf3_apply_sign>

80014de0 <.L__divsf3_lhs_zero_or_subnormal>:
80014de0:	c789                	beqz	a5,80014dea <.L__divsf3_nan>
80014de2:	02579363          	bne	a5,t0,80014e08 <.L__divsf3_signed_zero>
80014de6:	05a6                	sll	a1,a1,0x9
80014de8:	c185                	beqz	a1,80014e08 <.L__divsf3_signed_zero>

80014dea <.L__divsf3_nan>:
80014dea:	7fc00537          	lui	a0,0x7fc00
80014dee:	8082                	ret

80014df0 <.L__divsf3_lhs_inf_or_nan>:
80014df0:	0526                	sll	a0,a0,0x9
80014df2:	fd65                	bnez	a0,80014dea <.L__divsf3_nan>
80014df4:	fe5793e3          	bne	a5,t0,80014dda <.L__divsf3_inf>
80014df8:	bfcd                	j	80014dea <.L__divsf3_nan>

80014dfa <.L__divsf3_rhs_zero_or_subnormal>:
80014dfa:	fe5710e3          	bne	a4,t0,80014dda <.L__divsf3_inf>
80014dfe:	0526                	sll	a0,a0,0x9
80014e00:	f56d                	bnez	a0,80014dea <.L__divsf3_nan>
80014e02:	bfe1                	j	80014dda <.L__divsf3_inf>

80014e04 <.L__divsf3_rhs_inf_or_nan>:
80014e04:	05a6                	sll	a1,a1,0x9
80014e06:	f1f5                	bnez	a1,80014dea <.L__divsf3_nan>

80014e08 <.L__divsf3_signed_zero>:
80014e08:	851a                	mv	a0,t1
80014e0a:	8082                	ret

Disassembly of section .text.libc.__divdf3:

80014e0c <__divdf3>:
80014e0c:	00169813          	sll	a6,a3,0x1
80014e10:	01585813          	srl	a6,a6,0x15
80014e14:	00159893          	sll	a7,a1,0x1
80014e18:	0158d893          	srl	a7,a7,0x15
80014e1c:	00d5c3b3          	xor	t2,a1,a3
80014e20:	01f3d393          	srl	t2,t2,0x1f
80014e24:	03fe                	sll	t2,t2,0x1f
80014e26:	7ff00293          	li	t0,2047
80014e2a:	16588e63          	beq	a7,t0,80014fa6 <.L__divdf3_inf_nan_over>
80014e2e:	18080a63          	beqz	a6,80014fc2 <.L__divdf3_div_zero>
80014e32:	18580263          	beq	a6,t0,80014fb6 <.L__divdf3_div_inf_nan>
80014e36:	18088263          	beqz	a7,80014fba <.L__divdf3_signed_zero>
80014e3a:	410888b3          	sub	a7,a7,a6
80014e3e:	3ff88893          	add	a7,a7,1023 # 800003ff <__NONCACHEABLE_RAM_segment_end__+0x3f0003ff>
80014e42:	05b2                	sll	a1,a1,0xc
80014e44:	81b1                	srl	a1,a1,0xc
80014e46:	06b2                	sll	a3,a3,0xc
80014e48:	82b1                	srl	a3,a3,0xc
80014e4a:	00100737          	lui	a4,0x100
80014e4e:	8dd9                	or	a1,a1,a4
80014e50:	8ed9                	or	a3,a3,a4
80014e52:	00c53733          	sltu	a4,a0,a2
80014e56:	9736                	add	a4,a4,a3
80014e58:	8d99                	sub	a1,a1,a4
80014e5a:	8d11                	sub	a0,a0,a2
80014e5c:	0005dd63          	bgez	a1,80014e76 <.L__divdf3_can_subtract>
80014e60:	00052733          	sltz	a4,a0
80014e64:	95ae                	add	a1,a1,a1
80014e66:	95ba                	add	a1,a1,a4
80014e68:	95b6                	add	a1,a1,a3
80014e6a:	952a                	add	a0,a0,a0
80014e6c:	9532                	add	a0,a0,a2
80014e6e:	00c53733          	sltu	a4,a0,a2
80014e72:	95ba                	add	a1,a1,a4
80014e74:	18fd                	add	a7,a7,-1

80014e76 <.L__divdf3_can_subtract>:
80014e76:	1258dd63          	bge	a7,t0,80014fb0 <.L__divdf3_signed_inf>
80014e7a:	15105063          	blez	a7,80014fba <.L__divdf3_signed_zero>
80014e7e:	05aa                	sll	a1,a1,0xa
80014e80:	01655713          	srl	a4,a0,0x16
80014e84:	8dd9                	or	a1,a1,a4
80014e86:	052a                	sll	a0,a0,0xa
80014e88:	02d5d833          	divu	a6,a1,a3
80014e8c:	02d80e33          	mul	t3,a6,a3
80014e90:	41c585b3          	sub	a1,a1,t3
80014e94:	02c80733          	mul	a4,a6,a2
80014e98:	02c837b3          	mulhu	a5,a6,a2
80014e9c:	00e53e33          	sltu	t3,a0,a4
80014ea0:	97f2                	add	a5,a5,t3
80014ea2:	8d19                	sub	a0,a0,a4
80014ea4:	8d9d                	sub	a1,a1,a5
80014ea6:	0005d863          	bgez	a1,80014eb6 <.L__divdf3_qdash_correct_1>
80014eaa:	187d                	add	a6,a6,-1 # ffdfffff <__APB_SRAM_segment_end__+0xbd0dfff>
80014eac:	9532                	add	a0,a0,a2
80014eae:	95b6                	add	a1,a1,a3
80014eb0:	00c532b3          	sltu	t0,a0,a2
80014eb4:	9596                	add	a1,a1,t0

80014eb6 <.L__divdf3_qdash_correct_1>:
80014eb6:	05aa                	sll	a1,a1,0xa
80014eb8:	01655293          	srl	t0,a0,0x16
80014ebc:	9596                	add	a1,a1,t0
80014ebe:	052a                	sll	a0,a0,0xa
80014ec0:	02d5d2b3          	divu	t0,a1,a3
80014ec4:	02d28733          	mul	a4,t0,a3
80014ec8:	8d99                	sub	a1,a1,a4
80014eca:	02c28733          	mul	a4,t0,a2
80014ece:	02c2b7b3          	mulhu	a5,t0,a2
80014ed2:	00e53e33          	sltu	t3,a0,a4
80014ed6:	97f2                	add	a5,a5,t3
80014ed8:	8d19                	sub	a0,a0,a4
80014eda:	8d9d                	sub	a1,a1,a5
80014edc:	0005d863          	bgez	a1,80014eec <.L__divdf3_qdash_correct_2>
80014ee0:	12fd                	add	t0,t0,-1
80014ee2:	9532                	add	a0,a0,a2
80014ee4:	95b6                	add	a1,a1,a3
80014ee6:	00c53e33          	sltu	t3,a0,a2
80014eea:	95f2                	add	a1,a1,t3

80014eec <.L__divdf3_qdash_correct_2>:
80014eec:	082a                	sll	a6,a6,0xa
80014eee:	9816                	add	a6,a6,t0
80014ef0:	05ae                	sll	a1,a1,0xb
80014ef2:	01555e13          	srl	t3,a0,0x15
80014ef6:	95f2                	add	a1,a1,t3
80014ef8:	052e                	sll	a0,a0,0xb
80014efa:	02d5d2b3          	divu	t0,a1,a3
80014efe:	02d28733          	mul	a4,t0,a3
80014f02:	8d99                	sub	a1,a1,a4
80014f04:	02c28733          	mul	a4,t0,a2
80014f08:	02c2b7b3          	mulhu	a5,t0,a2
80014f0c:	00e53e33          	sltu	t3,a0,a4
80014f10:	97f2                	add	a5,a5,t3
80014f12:	8d19                	sub	a0,a0,a4
80014f14:	8d9d                	sub	a1,a1,a5
80014f16:	0005d863          	bgez	a1,80014f26 <.L__divdf3_qdash_correct_3>
80014f1a:	12fd                	add	t0,t0,-1
80014f1c:	9532                	add	a0,a0,a2
80014f1e:	95b6                	add	a1,a1,a3
80014f20:	00c53e33          	sltu	t3,a0,a2
80014f24:	95f2                	add	a1,a1,t3

80014f26 <.L__divdf3_qdash_correct_3>:
80014f26:	05ae                	sll	a1,a1,0xb
80014f28:	01555e13          	srl	t3,a0,0x15
80014f2c:	95f2                	add	a1,a1,t3
80014f2e:	052e                	sll	a0,a0,0xb
80014f30:	02d5d333          	divu	t1,a1,a3
80014f34:	02d30733          	mul	a4,t1,a3
80014f38:	8d99                	sub	a1,a1,a4
80014f3a:	02c30733          	mul	a4,t1,a2
80014f3e:	02c337b3          	mulhu	a5,t1,a2
80014f42:	00e53e33          	sltu	t3,a0,a4
80014f46:	97f2                	add	a5,a5,t3
80014f48:	8d19                	sub	a0,a0,a4
80014f4a:	8d9d                	sub	a1,a1,a5
80014f4c:	0005d863          	bgez	a1,80014f5c <.L__divdf3_qdash_correct_4>
80014f50:	137d                	add	t1,t1,-1 # 7f7fffff <__NONCACHEABLE_RAM_segment_end__+0x3e7fffff>
80014f52:	9532                	add	a0,a0,a2
80014f54:	95b6                	add	a1,a1,a3
80014f56:	00c53e33          	sltu	t3,a0,a2
80014f5a:	95f2                	add	a1,a1,t3

80014f5c <.L__divdf3_qdash_correct_4>:
80014f5c:	02d6                	sll	t0,t0,0x15
80014f5e:	032a                	sll	t1,t1,0xa
80014f60:	929a                	add	t0,t0,t1
80014f62:	05ae                	sll	a1,a1,0xb
80014f64:	01555e13          	srl	t3,a0,0x15
80014f68:	95f2                	add	a1,a1,t3
80014f6a:	052e                	sll	a0,a0,0xb
80014f6c:	02d5d333          	divu	t1,a1,a3
80014f70:	02d30733          	mul	a4,t1,a3
80014f74:	8d99                	sub	a1,a1,a4
80014f76:	02c30733          	mul	a4,t1,a2
80014f7a:	02c337b3          	mulhu	a5,t1,a2
80014f7e:	00e53e33          	sltu	t3,a0,a4
80014f82:	97f2                	add	a5,a5,t3
80014f84:	8d9d                	sub	a1,a1,a5
80014f86:	85fd                	sra	a1,a1,0x1f
80014f88:	932e                	add	t1,t1,a1
80014f8a:	08d2                	sll	a7,a7,0x14
80014f8c:	011805b3          	add	a1,a6,a7
80014f90:	00135513          	srl	a0,t1,0x1
80014f94:	9516                	add	a0,a0,t0
80014f96:	00137313          	and	t1,t1,1
80014f9a:	951a                	add	a0,a0,t1
80014f9c:	00653733          	sltu	a4,a0,t1
80014fa0:	95ba                	add	a1,a1,a4
80014fa2:	959e                	add	a1,a1,t2
80014fa4:	8082                	ret

80014fa6 <.L__divdf3_inf_nan_over>:
80014fa6:	05b2                	sll	a1,a1,0xc
80014fa8:	00580f63          	beq	a6,t0,80014fc6 <.L__divdf3_return_nan>
80014fac:	8dc9                	or	a1,a1,a0
80014fae:	ed81                	bnez	a1,80014fc6 <.L__divdf3_return_nan>

80014fb0 <.L__divdf3_signed_inf>:
80014fb0:	7ff005b7          	lui	a1,0x7ff00
80014fb4:	a021                	j	80014fbc <.L__divdf3_apply_sign>

80014fb6 <.L__divdf3_div_inf_nan>:
80014fb6:	06b2                	sll	a3,a3,0xc
80014fb8:	e699                	bnez	a3,80014fc6 <.L__divdf3_return_nan>

80014fba <.L__divdf3_signed_zero>:
80014fba:	4581                	li	a1,0

80014fbc <.L__divdf3_apply_sign>:
80014fbc:	959e                	add	a1,a1,t2

80014fbe <.L__divdf3_clr_low_ret>:
80014fbe:	4501                	li	a0,0
80014fc0:	8082                	ret

80014fc2 <.L__divdf3_div_zero>:
80014fc2:	fe0897e3          	bnez	a7,80014fb0 <.L__divdf3_signed_inf>

80014fc6 <.L__divdf3_return_nan>:
80014fc6:	7ff805b7          	lui	a1,0x7ff80
80014fca:	bfd5                	j	80014fbe <.L__divdf3_clr_low_ret>

Disassembly of section .text.libc.__eqsf2:

80014fcc <__eqsf2>:
80014fcc:	ff000637          	lui	a2,0xff000
80014fd0:	00151693          	sll	a3,a0,0x1
80014fd4:	02d66063          	bltu	a2,a3,80014ff4 <.L__eqsf2_one>
80014fd8:	00159693          	sll	a3,a1,0x1
80014fdc:	00d66c63          	bltu	a2,a3,80014ff4 <.L__eqsf2_one>
80014fe0:	00b56633          	or	a2,a0,a1
80014fe4:	0606                	sll	a2,a2,0x1
80014fe6:	c609                	beqz	a2,80014ff0 <.L__eqsf2_zero>
80014fe8:	8d0d                	sub	a0,a0,a1
80014fea:	00a03533          	snez	a0,a0
80014fee:	8082                	ret

80014ff0 <.L__eqsf2_zero>:
80014ff0:	4501                	li	a0,0
80014ff2:	8082                	ret

80014ff4 <.L__eqsf2_one>:
80014ff4:	4505                	li	a0,1
80014ff6:	8082                	ret

Disassembly of section .text.libc.__fixunssfdi:

80014ff8 <__fixunssfdi>:
80014ff8:	04054a63          	bltz	a0,8001504c <.L__fixunssfdi_zero_result>
80014ffc:	00151613          	sll	a2,a0,0x1
80015000:	8261                	srl	a2,a2,0x18
80015002:	f8160613          	add	a2,a2,-127 # feffff81 <__APB_SRAM_segment_end__+0xaf0df81>
80015006:	04064363          	bltz	a2,8001504c <.L__fixunssfdi_zero_result>
8001500a:	800006b7          	lui	a3,0x80000
8001500e:	02000293          	li	t0,32
80015012:	00565b63          	bge	a2,t0,80015028 <.L__fixunssfdi_long_shift>
80015016:	40c00633          	neg	a2,a2
8001501a:	067d                	add	a2,a2,31
8001501c:	0522                	sll	a0,a0,0x8
8001501e:	8d55                	or	a0,a0,a3
80015020:	00c55533          	srl	a0,a0,a2
80015024:	4581                	li	a1,0
80015026:	8082                	ret

80015028 <.L__fixunssfdi_long_shift>:
80015028:	40c00633          	neg	a2,a2
8001502c:	03f60613          	add	a2,a2,63
80015030:	02064163          	bltz	a2,80015052 <.L__fixunssfdi_overflow_result>
80015034:	00851593          	sll	a1,a0,0x8
80015038:	8dd5                	or	a1,a1,a3
8001503a:	4501                	li	a0,0
8001503c:	c619                	beqz	a2,8001504a <.L__fixunssfdi_shift_32>
8001503e:	40c006b3          	neg	a3,a2
80015042:	00d59533          	sll	a0,a1,a3
80015046:	00c5d5b3          	srl	a1,a1,a2

8001504a <.L__fixunssfdi_shift_32>:
8001504a:	8082                	ret

8001504c <.L__fixunssfdi_zero_result>:
8001504c:	4501                	li	a0,0
8001504e:	4581                	li	a1,0
80015050:	8082                	ret

80015052 <.L__fixunssfdi_overflow_result>:
80015052:	557d                	li	a0,-1
80015054:	55fd                	li	a1,-1
80015056:	8082                	ret

Disassembly of section .text.libc.__floatunsidf:

80015058 <__floatunsidf>:
80015058:	c131                	beqz	a0,8001509c <.L__floatunsidf_zero>
8001505a:	41d00613          	li	a2,1053
8001505e:	01055693          	srl	a3,a0,0x10
80015062:	e299                	bnez	a3,80015068 <.L1^B9>
80015064:	0542                	sll	a0,a0,0x10
80015066:	1641                	add	a2,a2,-16

80015068 <.L1^B9>:
80015068:	01855693          	srl	a3,a0,0x18
8001506c:	e299                	bnez	a3,80015072 <.L2^B9>
8001506e:	0522                	sll	a0,a0,0x8
80015070:	1661                	add	a2,a2,-8

80015072 <.L2^B9>:
80015072:	01c55693          	srl	a3,a0,0x1c
80015076:	e299                	bnez	a3,8001507c <.L3^B7>
80015078:	0512                	sll	a0,a0,0x4
8001507a:	1671                	add	a2,a2,-4

8001507c <.L3^B7>:
8001507c:	01e55693          	srl	a3,a0,0x1e
80015080:	e299                	bnez	a3,80015086 <.L4^B9>
80015082:	050a                	sll	a0,a0,0x2
80015084:	1679                	add	a2,a2,-2

80015086 <.L4^B9>:
80015086:	00054463          	bltz	a0,8001508e <.L5^B7>
8001508a:	0506                	sll	a0,a0,0x1
8001508c:	167d                	add	a2,a2,-1

8001508e <.L5^B7>:
8001508e:	0652                	sll	a2,a2,0x14
80015090:	00b55693          	srl	a3,a0,0xb
80015094:	0556                	sll	a0,a0,0x15
80015096:	00c685b3          	add	a1,a3,a2
8001509a:	8082                	ret

8001509c <.L__floatunsidf_zero>:
8001509c:	85aa                	mv	a1,a0
8001509e:	8082                	ret

Disassembly of section .text.libc.__trunctfsf2:

800150a0 <__trunctfsf2>:
800150a0:	4110                	lw	a2,0(a0)
800150a2:	4154                	lw	a3,4(a0)
800150a4:	4518                	lw	a4,8(a0)
800150a6:	455c                	lw	a5,12(a0)
800150a8:	1101                	add	sp,sp,-32
800150aa:	850a                	mv	a0,sp
800150ac:	ce06                	sw	ra,28(sp)
800150ae:	c032                	sw	a2,0(sp)
800150b0:	c236                	sw	a3,4(sp)
800150b2:	c43a                	sw	a4,8(sp)
800150b4:	c63e                	sw	a5,12(sp)
800150b6:	aa8fc0ef          	jal	8001135e <__SEGGER_RTL_ldouble_to_double>
800150ba:	a1efc0ef          	jal	800112d8 <__truncdfsf2>
800150be:	40f2                	lw	ra,28(sp)
800150c0:	6105                	add	sp,sp,32
800150c2:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_float32_signbit:

800150c4 <__SEGGER_RTL_float32_signbit>:
800150c4:	817d                	srl	a0,a0,0x1f
800150c6:	8082                	ret

Disassembly of section .text.libc.ldexpf:

800150c8 <ldexpf>:
800150c8:	01755713          	srl	a4,a0,0x17
800150cc:	0ff77713          	zext.b	a4,a4
800150d0:	fff70613          	add	a2,a4,-1 # fffff <__AXI_SRAM_segment_size__+0x3ffff>
800150d4:	0fd00693          	li	a3,253
800150d8:	87aa                	mv	a5,a0
800150da:	02c6e863          	bltu	a3,a2,8001510a <.L780>
800150de:	95ba                	add	a1,a1,a4
800150e0:	fff58713          	add	a4,a1,-1 # 7ff7ffff <__NONCACHEABLE_RAM_segment_end__+0x3ef7ffff>
800150e4:	00e6eb63          	bltu	a3,a4,800150fa <.L781>
800150e8:	80800737          	lui	a4,0x80800
800150ec:	177d                	add	a4,a4,-1 # 807fffff <__FLASH_segment_used_end__+0x7e97a7>
800150ee:	00e577b3          	and	a5,a0,a4
800150f2:	05de                	sll	a1,a1,0x17
800150f4:	00f5e533          	or	a0,a1,a5
800150f8:	8082                	ret

800150fa <.L781>:
800150fa:	80000537          	lui	a0,0x80000
800150fe:	8d7d                	and	a0,a0,a5
80015100:	00b05563          	blez	a1,8001510a <.L780>
80015104:	7f8007b7          	lui	a5,0x7f800
80015108:	8d5d                	or	a0,a0,a5

8001510a <.L780>:
8001510a:	8082                	ret

Disassembly of section .text.libc.frexpf:

8001510c <frexpf>:
8001510c:	01755793          	srl	a5,a0,0x17
80015110:	0ff7f793          	zext.b	a5,a5
80015114:	4701                	li	a4,0
80015116:	cf99                	beqz	a5,80015134 <.L959>
80015118:	0ff00613          	li	a2,255
8001511c:	00c78c63          	beq	a5,a2,80015134 <.L959>
80015120:	f8278713          	add	a4,a5,-126 # 7f7fff82 <__NONCACHEABLE_RAM_segment_end__+0x3e7fff82>
80015124:	808007b7          	lui	a5,0x80800
80015128:	17fd                	add	a5,a5,-1 # 807fffff <__FLASH_segment_used_end__+0x7e97a7>
8001512a:	00f576b3          	and	a3,a0,a5
8001512e:	3f000537          	lui	a0,0x3f000
80015132:	8d55                	or	a0,a0,a3

80015134 <.L959>:
80015134:	c198                	sw	a4,0(a1)
80015136:	8082                	ret

Disassembly of section .text.libc.fmodf:

80015138 <fmodf>:
80015138:	01755793          	srl	a5,a0,0x17
8001513c:	80000837          	lui	a6,0x80000
80015140:	17fd                	add	a5,a5,-1
80015142:	0fd00713          	li	a4,253
80015146:	86aa                	mv	a3,a0
80015148:	862e                	mv	a2,a1
8001514a:	00a87833          	and	a6,a6,a0
8001514e:	02f76463          	bltu	a4,a5,80015176 <.L991>
80015152:	0175d793          	srl	a5,a1,0x17
80015156:	17fd                	add	a5,a5,-1
80015158:	02f77e63          	bgeu	a4,a5,80015194 <.L992>
8001515c:	00151713          	sll	a4,a0,0x1

80015160 <.L993>:
80015160:	00159793          	sll	a5,a1,0x1
80015164:	ff000637          	lui	a2,0xff000
80015168:	0cf66663          	bltu	a2,a5,80015234 <.L1009>
8001516c:	ef01                	bnez	a4,80015184 <.L995>
8001516e:	eb91                	bnez	a5,80015182 <.L994>

80015170 <.L1011>:
80015170:	1241a503          	lw	a0,292(gp) # 8000dfa4 <.Lmerged_single+0x14>
80015174:	8082                	ret

80015176 <.L991>:
80015176:	00151713          	sll	a4,a0,0x1
8001517a:	ff0007b7          	lui	a5,0xff000
8001517e:	fee7f1e3          	bgeu	a5,a4,80015160 <.L993>

80015182 <.L994>:
80015182:	8082                	ret

80015184 <.L995>:
80015184:	fec706e3          	beq	a4,a2,80015170 <.L1011>
80015188:	fec78de3          	beq	a5,a2,80015182 <.L994>
8001518c:	d3f5                	beqz	a5,80015170 <.L1011>
8001518e:	0586                	sll	a1,a1,0x1
80015190:	0015d613          	srl	a2,a1,0x1

80015194 <.L992>:
80015194:	00169793          	sll	a5,a3,0x1
80015198:	8385                	srl	a5,a5,0x1
8001519a:	00f66663          	bltu	a2,a5,800151a6 <.L996>
8001519e:	fec792e3          	bne	a5,a2,80015182 <.L994>

800151a2 <.L1018>:
800151a2:	8542                	mv	a0,a6
800151a4:	8082                	ret

800151a6 <.L996>:
800151a6:	0177d713          	srl	a4,a5,0x17
800151aa:	cb0d                	beqz	a4,800151dc <.L1012>
800151ac:	008007b7          	lui	a5,0x800
800151b0:	fff78593          	add	a1,a5,-1 # 7fffff <__FLASH_segment_size__+0x2fff>
800151b4:	8eed                	and	a3,a3,a1
800151b6:	8fd5                	or	a5,a5,a3

800151b8 <.L998>:
800151b8:	01765593          	srl	a1,a2,0x17
800151bc:	c985                	beqz	a1,800151ec <.L1013>
800151be:	008006b7          	lui	a3,0x800
800151c2:	fff68513          	add	a0,a3,-1 # 7fffff <__FLASH_segment_size__+0x2fff>
800151c6:	8e69                	and	a2,a2,a0
800151c8:	8e55                	or	a2,a2,a3

800151ca <.L1002>:
800151ca:	40c786b3          	sub	a3,a5,a2
800151ce:	02e5c763          	blt	a1,a4,800151fc <.L1003>
800151d2:	0206cc63          	bltz	a3,8001520a <.L1015>
800151d6:	8542                	mv	a0,a6
800151d8:	ea95                	bnez	a3,8001520c <.L1004>
800151da:	8082                	ret

800151dc <.L1012>:
800151dc:	4701                	li	a4,0
800151de:	008006b7          	lui	a3,0x800

800151e2 <.L997>:
800151e2:	0786                	sll	a5,a5,0x1
800151e4:	177d                	add	a4,a4,-1
800151e6:	fed7eee3          	bltu	a5,a3,800151e2 <.L997>
800151ea:	b7f9                	j	800151b8 <.L998>

800151ec <.L1013>:
800151ec:	4581                	li	a1,0
800151ee:	008006b7          	lui	a3,0x800

800151f2 <.L999>:
800151f2:	0606                	sll	a2,a2,0x1
800151f4:	15fd                	add	a1,a1,-1
800151f6:	fed66ee3          	bltu	a2,a3,800151f2 <.L999>
800151fa:	bfc1                	j	800151ca <.L1002>

800151fc <.L1003>:
800151fc:	0006c463          	bltz	a3,80015204 <.L1001>
80015200:	d2cd                	beqz	a3,800151a2 <.L1018>
80015202:	87b6                	mv	a5,a3

80015204 <.L1001>:
80015204:	0786                	sll	a5,a5,0x1
80015206:	177d                	add	a4,a4,-1
80015208:	b7c9                	j	800151ca <.L1002>

8001520a <.L1015>:
8001520a:	86be                	mv	a3,a5

8001520c <.L1004>:
8001520c:	008007b7          	lui	a5,0x800

80015210 <.L1006>:
80015210:	fff70513          	add	a0,a4,-1
80015214:	00f6ed63          	bltu	a3,a5,8001522e <.L1007>
80015218:	00e04763          	bgtz	a4,80015226 <.L1008>
8001521c:	4785                	li	a5,1
8001521e:	8f99                	sub	a5,a5,a4
80015220:	00f6d6b3          	srl	a3,a3,a5
80015224:	4501                	li	a0,0

80015226 <.L1008>:
80015226:	9836                	add	a6,a6,a3
80015228:	055e                	sll	a0,a0,0x17
8001522a:	9542                	add	a0,a0,a6
8001522c:	8082                	ret

8001522e <.L1007>:
8001522e:	0686                	sll	a3,a3,0x1
80015230:	872a                	mv	a4,a0
80015232:	bff9                	j	80015210 <.L1006>

80015234 <.L1009>:
80015234:	852e                	mv	a0,a1
80015236:	8082                	ret

Disassembly of section .text.libc.memset:

80015238 <memset>:
80015238:	872a                	mv	a4,a0
8001523a:	c22d                	beqz	a2,8001529c <.Lmemset_memset_end>

8001523c <.Lmemset_unaligned_byte_set_loop>:
8001523c:	01e51693          	sll	a3,a0,0x1e
80015240:	c699                	beqz	a3,8001524e <.Lmemset_fast_set>
80015242:	00b50023          	sb	a1,0(a0) # 3f000000 <__SHARE_RAM_segment_end__+0x3de80000>
80015246:	0505                	add	a0,a0,1
80015248:	167d                	add	a2,a2,-1 # feffffff <__APB_SRAM_segment_end__+0xaf0dfff>
8001524a:	fa6d                	bnez	a2,8001523c <.Lmemset_unaligned_byte_set_loop>
8001524c:	a881                	j	8001529c <.Lmemset_memset_end>

8001524e <.Lmemset_fast_set>:
8001524e:	0ff5f593          	zext.b	a1,a1
80015252:	00859693          	sll	a3,a1,0x8
80015256:	8dd5                	or	a1,a1,a3
80015258:	01059693          	sll	a3,a1,0x10
8001525c:	8dd5                	or	a1,a1,a3
8001525e:	02000693          	li	a3,32
80015262:	00d66f63          	bltu	a2,a3,80015280 <.Lmemset_word_set>

80015266 <.Lmemset_fast_set_loop>:
80015266:	c10c                	sw	a1,0(a0)
80015268:	c14c                	sw	a1,4(a0)
8001526a:	c50c                	sw	a1,8(a0)
8001526c:	c54c                	sw	a1,12(a0)
8001526e:	c90c                	sw	a1,16(a0)
80015270:	c94c                	sw	a1,20(a0)
80015272:	cd0c                	sw	a1,24(a0)
80015274:	cd4c                	sw	a1,28(a0)
80015276:	9536                	add	a0,a0,a3
80015278:	8e15                	sub	a2,a2,a3
8001527a:	fed676e3          	bgeu	a2,a3,80015266 <.Lmemset_fast_set_loop>
8001527e:	ce19                	beqz	a2,8001529c <.Lmemset_memset_end>

80015280 <.Lmemset_word_set>:
80015280:	4691                	li	a3,4
80015282:	00d66863          	bltu	a2,a3,80015292 <.Lmemset_byte_set_loop>

80015286 <.Lmemset_word_set_loop>:
80015286:	c10c                	sw	a1,0(a0)
80015288:	9536                	add	a0,a0,a3
8001528a:	8e15                	sub	a2,a2,a3
8001528c:	fed67de3          	bgeu	a2,a3,80015286 <.Lmemset_word_set_loop>
80015290:	c611                	beqz	a2,8001529c <.Lmemset_memset_end>

80015292 <.Lmemset_byte_set_loop>:
80015292:	00b50023          	sb	a1,0(a0)
80015296:	0505                	add	a0,a0,1
80015298:	167d                	add	a2,a2,-1
8001529a:	fe65                	bnez	a2,80015292 <.Lmemset_byte_set_loop>

8001529c <.Lmemset_memset_end>:
8001529c:	853a                	mv	a0,a4
8001529e:	8082                	ret

Disassembly of section .text.libc.strlen:

800152a0 <strlen>:
800152a0:	85aa                	mv	a1,a0
800152a2:	00357693          	and	a3,a0,3
800152a6:	c29d                	beqz	a3,800152cc <.Lstrlen_aligned>
800152a8:	00054603          	lbu	a2,0(a0)
800152ac:	ce21                	beqz	a2,80015304 <.Lstrlen_done>
800152ae:	0505                	add	a0,a0,1
800152b0:	00357693          	and	a3,a0,3
800152b4:	ce81                	beqz	a3,800152cc <.Lstrlen_aligned>
800152b6:	00054603          	lbu	a2,0(a0)
800152ba:	c629                	beqz	a2,80015304 <.Lstrlen_done>
800152bc:	0505                	add	a0,a0,1
800152be:	00357693          	and	a3,a0,3
800152c2:	c689                	beqz	a3,800152cc <.Lstrlen_aligned>
800152c4:	00054603          	lbu	a2,0(a0)
800152c8:	ce15                	beqz	a2,80015304 <.Lstrlen_done>
800152ca:	0505                	add	a0,a0,1

800152cc <.Lstrlen_aligned>:
800152cc:	01010637          	lui	a2,0x1010
800152d0:	10160613          	add	a2,a2,257 # 1010101 <_extram_size+0x10101>
800152d4:	00761693          	sll	a3,a2,0x7

800152d8 <.Lstrlen_wordstrlen>:
800152d8:	4118                	lw	a4,0(a0)
800152da:	0511                	add	a0,a0,4
800152dc:	40c707b3          	sub	a5,a4,a2
800152e0:	fff74713          	not	a4,a4
800152e4:	8ff9                	and	a5,a5,a4
800152e6:	8ff5                	and	a5,a5,a3
800152e8:	dbe5                	beqz	a5,800152d8 <.Lstrlen_wordstrlen>
800152ea:	1571                	add	a0,a0,-4
800152ec:	01879713          	sll	a4,a5,0x18
800152f0:	eb11                	bnez	a4,80015304 <.Lstrlen_done>
800152f2:	0505                	add	a0,a0,1
800152f4:	01079713          	sll	a4,a5,0x10
800152f8:	e711                	bnez	a4,80015304 <.Lstrlen_done>
800152fa:	0505                	add	a0,a0,1
800152fc:	00879713          	sll	a4,a5,0x8
80015300:	e311                	bnez	a4,80015304 <.Lstrlen_done>
80015302:	0505                	add	a0,a0,1

80015304 <.Lstrlen_done>:
80015304:	8d0d                	sub	a0,a0,a1
80015306:	8082                	ret

Disassembly of section .text.libc.strnlen:

80015308 <strnlen>:
80015308:	862a                	mv	a2,a0
8001530a:	852e                	mv	a0,a1
8001530c:	c9c9                	beqz	a1,8001539e <.L528>
8001530e:	00064783          	lbu	a5,0(a2)
80015312:	c7c9                	beqz	a5,8001539c <.L534>
80015314:	00367793          	and	a5,a2,3
80015318:	00379693          	sll	a3,a5,0x3
8001531c:	00f58533          	add	a0,a1,a5
80015320:	ffc67713          	and	a4,a2,-4
80015324:	57fd                	li	a5,-1
80015326:	00d797b3          	sll	a5,a5,a3
8001532a:	4314                	lw	a3,0(a4)
8001532c:	fff7c793          	not	a5,a5
80015330:	feff05b7          	lui	a1,0xfeff0
80015334:	80808837          	lui	a6,0x80808
80015338:	8fd5                	or	a5,a5,a3
8001533a:	488d                	li	a7,3
8001533c:	eff58593          	add	a1,a1,-257 # fefefeff <__APB_SRAM_segment_end__+0xaefdeff>
80015340:	08080813          	add	a6,a6,128 # 80808080 <__FLASH_segment_end__+0x8080>

80015344 <.L530>:
80015344:	00a8ff63          	bgeu	a7,a0,80015362 <.L529>
80015348:	00b786b3          	add	a3,a5,a1
8001534c:	fff7c313          	not	t1,a5
80015350:	0066f6b3          	and	a3,a3,t1
80015354:	0106f6b3          	and	a3,a3,a6
80015358:	e689                	bnez	a3,80015362 <.L529>
8001535a:	0711                	add	a4,a4,4
8001535c:	1571                	add	a0,a0,-4
8001535e:	431c                	lw	a5,0(a4)
80015360:	b7d5                	j	80015344 <.L530>

80015362 <.L529>:
80015362:	0ff7f593          	zext.b	a1,a5
80015366:	c59d                	beqz	a1,80015394 <.L531>
80015368:	0087d593          	srl	a1,a5,0x8
8001536c:	0ff5f593          	zext.b	a1,a1
80015370:	4685                	li	a3,1
80015372:	cd89                	beqz	a1,8001538c <.L532>
80015374:	0107d593          	srl	a1,a5,0x10
80015378:	0ff5f593          	zext.b	a1,a1
8001537c:	4689                	li	a3,2
8001537e:	c599                	beqz	a1,8001538c <.L532>
80015380:	010005b7          	lui	a1,0x1000
80015384:	468d                	li	a3,3
80015386:	00b7e363          	bltu	a5,a1,8001538c <.L532>
8001538a:	4691                	li	a3,4

8001538c <.L532>:
8001538c:	85aa                	mv	a1,a0
8001538e:	00a6f363          	bgeu	a3,a0,80015394 <.L531>
80015392:	85b6                	mv	a1,a3

80015394 <.L531>:
80015394:	8f11                	sub	a4,a4,a2
80015396:	00b70533          	add	a0,a4,a1
8001539a:	8082                	ret

8001539c <.L534>:
8001539c:	4501                	li	a0,0

8001539e <.L528>:
8001539e:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_stream_write:

800153a0 <__SEGGER_RTL_stream_write>:
800153a0:	5154                	lw	a3,36(a0)
800153a2:	87ae                	mv	a5,a1
800153a4:	853e                	mv	a0,a5
800153a6:	4585                	li	a1,1
800153a8:	b79fb06f          	j	80010f20 <fwrite>

Disassembly of section .text.libc.__SEGGER_RTL_putc:

800153ac <__SEGGER_RTL_putc>:
800153ac:	4918                	lw	a4,16(a0)
800153ae:	1101                	add	sp,sp,-32
800153b0:	0ff5f593          	zext.b	a1,a1
800153b4:	cc22                	sw	s0,24(sp)
800153b6:	ce06                	sw	ra,28(sp)
800153b8:	00b107a3          	sb	a1,15(sp)
800153bc:	411c                	lw	a5,0(a0)
800153be:	842a                	mv	s0,a0
800153c0:	cb05                	beqz	a4,800153f0 <.L24>
800153c2:	4154                	lw	a3,4(a0)
800153c4:	00d7ff63          	bgeu	a5,a3,800153e2 <.L26>
800153c8:	495c                	lw	a5,20(a0)
800153ca:	00178693          	add	a3,a5,1 # 800001 <_flash_size+0x1>
800153ce:	973e                	add	a4,a4,a5
800153d0:	c954                	sw	a3,20(a0)
800153d2:	00b70023          	sb	a1,0(a4)
800153d6:	4958                	lw	a4,20(a0)
800153d8:	4d1c                	lw	a5,24(a0)
800153da:	00f71463          	bne	a4,a5,800153e2 <.L26>
800153de:	9e7fc0ef          	jal	80011dc4 <__SEGGER_RTL_prin_flush>

800153e2 <.L26>:
800153e2:	401c                	lw	a5,0(s0)
800153e4:	40f2                	lw	ra,28(sp)
800153e6:	0785                	add	a5,a5,1
800153e8:	c01c                	sw	a5,0(s0)
800153ea:	4462                	lw	s0,24(sp)
800153ec:	6105                	add	sp,sp,32
800153ee:	8082                	ret

800153f0 <.L24>:
800153f0:	4558                	lw	a4,12(a0)
800153f2:	c305                	beqz	a4,80015412 <.L28>
800153f4:	4154                	lw	a3,4(a0)
800153f6:	00178613          	add	a2,a5,1
800153fa:	00d61463          	bne	a2,a3,80015402 <.L29>
800153fe:	000107a3          	sb	zero,15(sp)

80015402 <.L29>:
80015402:	fed7f0e3          	bgeu	a5,a3,800153e2 <.L26>
80015406:	00f14683          	lbu	a3,15(sp)
8001540a:	973e                	add	a4,a4,a5
8001540c:	00d70023          	sb	a3,0(a4)
80015410:	bfc9                	j	800153e2 <.L26>

80015412 <.L28>:
80015412:	4518                	lw	a4,8(a0)
80015414:	c305                	beqz	a4,80015434 <.L30>
80015416:	4154                	lw	a3,4(a0)
80015418:	00178613          	add	a2,a5,1
8001541c:	00d61463          	bne	a2,a3,80015424 <.L31>
80015420:	000107a3          	sb	zero,15(sp)

80015424 <.L31>:
80015424:	fad7ffe3          	bgeu	a5,a3,800153e2 <.L26>
80015428:	078a                	sll	a5,a5,0x2
8001542a:	973e                	add	a4,a4,a5
8001542c:	00f14783          	lbu	a5,15(sp)
80015430:	c31c                	sw	a5,0(a4)
80015432:	bf45                	j	800153e2 <.L26>

80015434 <.L30>:
80015434:	5118                	lw	a4,32(a0)
80015436:	d755                	beqz	a4,800153e2 <.L26>
80015438:	4154                	lw	a3,4(a0)
8001543a:	fad7f4e3          	bgeu	a5,a3,800153e2 <.L26>
8001543e:	4605                	li	a2,1
80015440:	00f10593          	add	a1,sp,15
80015444:	9702                	jalr	a4
80015446:	bf71                	j	800153e2 <.L26>

Disassembly of section .text.libc.__SEGGER_RTL_print_padding:

80015448 <__SEGGER_RTL_print_padding>:
80015448:	1141                	add	sp,sp,-16
8001544a:	c422                	sw	s0,8(sp)
8001544c:	c226                	sw	s1,4(sp)
8001544e:	c04a                	sw	s2,0(sp)
80015450:	c606                	sw	ra,12(sp)
80015452:	84aa                	mv	s1,a0
80015454:	892e                	mv	s2,a1
80015456:	8432                	mv	s0,a2

80015458 <.L37>:
80015458:	147d                	add	s0,s0,-1
8001545a:	00045863          	bgez	s0,8001546a <.L38>
8001545e:	40b2                	lw	ra,12(sp)
80015460:	4422                	lw	s0,8(sp)
80015462:	4492                	lw	s1,4(sp)
80015464:	4902                	lw	s2,0(sp)
80015466:	0141                	add	sp,sp,16
80015468:	8082                	ret

8001546a <.L38>:
8001546a:	85ca                	mv	a1,s2
8001546c:	8526                	mv	a0,s1
8001546e:	3f3d                	jal	800153ac <__SEGGER_RTL_putc>
80015470:	b7e5                	j	80015458 <.L37>

Disassembly of section .text.libc.vfprintf_l:

80015472 <vfprintf_l>:
80015472:	711d                	add	sp,sp,-96
80015474:	ce86                	sw	ra,92(sp)
80015476:	cca2                	sw	s0,88(sp)
80015478:	caa6                	sw	s1,84(sp)
8001547a:	1080                	add	s0,sp,96
8001547c:	c8ca                	sw	s2,80(sp)
8001547e:	c6ce                	sw	s3,76(sp)
80015480:	8932                	mv	s2,a2
80015482:	fad42623          	sw	a3,-84(s0)
80015486:	89aa                	mv	s3,a0
80015488:	fab42423          	sw	a1,-88(s0)
8001548c:	afaff0ef          	jal	80014786 <__SEGGER_RTL_X_file_bufsize>
80015490:	fa842583          	lw	a1,-88(s0)
80015494:	00f50793          	add	a5,a0,15
80015498:	9bc1                	and	a5,a5,-16
8001549a:	40f10133          	sub	sp,sp,a5
8001549e:	84aa                	mv	s1,a0
800154a0:	fb840513          	add	a0,s0,-72
800154a4:	95dfc0ef          	jal	80011e00 <__SEGGER_RTL_init_prin_l>
800154a8:	800007b7          	lui	a5,0x80000
800154ac:	fac42603          	lw	a2,-84(s0)
800154b0:	17fd                	add	a5,a5,-1 # 7fffffff <__NONCACHEABLE_RAM_segment_end__+0x3effffff>
800154b2:	faf42e23          	sw	a5,-68(s0)
800154b6:	800157b7          	lui	a5,0x80015
800154ba:	3a078793          	add	a5,a5,928 # 800153a0 <__SEGGER_RTL_stream_write>
800154be:	85ca                	mv	a1,s2
800154c0:	fb840513          	add	a0,s0,-72
800154c4:	fc242423          	sw	sp,-56(s0)
800154c8:	fc942823          	sw	s1,-48(s0)
800154cc:	fd342e23          	sw	s3,-36(s0)
800154d0:	fcf42c23          	sw	a5,-40(s0)
800154d4:	2811                	jal	800154e8 <__SEGGER_RTL_vfprintf>
800154d6:	fa040113          	add	sp,s0,-96
800154da:	40f6                	lw	ra,92(sp)
800154dc:	4466                	lw	s0,88(sp)
800154de:	44d6                	lw	s1,84(sp)
800154e0:	4946                	lw	s2,80(sp)
800154e2:	49b6                	lw	s3,76(sp)
800154e4:	6125                	add	sp,sp,96
800154e6:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_vfprintf_short_float_long:

800154e8 <__SEGGER_RTL_vfprintf>:
800154e8:	7175                	add	sp,sp,-144
800154ea:	f4418793          	add	a5,gp,-188 # 8000ddc4 <.L9>
800154ee:	c83e                	sw	a5,16(sp)
800154f0:	dece                	sw	s3,124(sp)
800154f2:	dad6                	sw	s5,116(sp)
800154f4:	ceee                	sw	s11,92(sp)
800154f6:	c706                	sw	ra,140(sp)
800154f8:	c522                	sw	s0,136(sp)
800154fa:	c326                	sw	s1,132(sp)
800154fc:	c14a                	sw	s2,128(sp)
800154fe:	dcd2                	sw	s4,120(sp)
80015500:	d8da                	sw	s6,112(sp)
80015502:	d6de                	sw	s7,108(sp)
80015504:	d4e2                	sw	s8,104(sp)
80015506:	d2e6                	sw	s9,100(sp)
80015508:	d0ea                	sw	s10,96(sp)
8001550a:	f8818793          	add	a5,gp,-120 # 8000de08 <.L45>
8001550e:	00020db7          	lui	s11,0x20
80015512:	89aa                	mv	s3,a0
80015514:	8ab2                	mv	s5,a2
80015516:	00052023          	sw	zero,0(a0)
8001551a:	ca3e                	sw	a5,20(sp)
8001551c:	021d8d93          	add	s11,s11,33 # 20021 <__FLASH_segment_used_size__+0xc7c9>

80015520 <.L2>:
80015520:	00158a13          	add	s4,a1,1 # 1000001 <_extram_size+0x1>
80015524:	0005c583          	lbu	a1,0(a1)
80015528:	e19d                	bnez	a1,8001554e <.L229>
8001552a:	00c9a783          	lw	a5,12(s3)
8001552e:	cb91                	beqz	a5,80015542 <.L230>
80015530:	0009a703          	lw	a4,0(s3)
80015534:	0049a683          	lw	a3,4(s3)
80015538:	00d77563          	bgeu	a4,a3,80015542 <.L230>
8001553c:	97ba                	add	a5,a5,a4
8001553e:	00078023          	sb	zero,0(a5)

80015542 <.L230>:
80015542:	854e                	mv	a0,s3
80015544:	881fc0ef          	jal	80011dc4 <__SEGGER_RTL_prin_flush>
80015548:	0009a503          	lw	a0,0(s3)
8001554c:	a2f9                	j	8001571a <.L338>

8001554e <.L229>:
8001554e:	02500793          	li	a5,37
80015552:	00f58563          	beq	a1,a5,8001555c <.L231>

80015556 <.L362>:
80015556:	854e                	mv	a0,s3
80015558:	3d91                	jal	800153ac <__SEGGER_RTL_putc>
8001555a:	aab9                	j	800156b8 <.L4>

8001555c <.L231>:
8001555c:	4b81                	li	s7,0
8001555e:	03000613          	li	a2,48
80015562:	05e00593          	li	a1,94
80015566:	6505                	lui	a0,0x1
80015568:	487d                	li	a6,31
8001556a:	48c1                	li	a7,16
8001556c:	6321                	lui	t1,0x8
8001556e:	a03d                	j	8001559c <.L3>

80015570 <.L5>:
80015570:	04b78f63          	beq	a5,a1,800155ce <.L15>

80015574 <.L232>:
80015574:	8a36                	mv	s4,a3
80015576:	4b01                	li	s6,0
80015578:	46a5                	li	a3,9
8001557a:	45a9                	li	a1,10

8001557c <.L18>:
8001557c:	fd078713          	add	a4,a5,-48
80015580:	0ff77613          	zext.b	a2,a4
80015584:	08c6e363          	bltu	a3,a2,8001560a <.L20>
80015588:	02bb0b33          	mul	s6,s6,a1
8001558c:	0a05                	add	s4,s4,1
8001558e:	fffa4783          	lbu	a5,-1(s4)
80015592:	9b3a                	add	s6,s6,a4
80015594:	b7e5                	j	8001557c <.L18>

80015596 <.L14>:
80015596:	040beb93          	or	s7,s7,64

8001559a <.L16>:
8001559a:	8a36                	mv	s4,a3

8001559c <.L3>:
8001559c:	000a4783          	lbu	a5,0(s4)
800155a0:	001a0693          	add	a3,s4,1
800155a4:	fcf666e3          	bltu	a2,a5,80015570 <.L5>
800155a8:	fcf876e3          	bgeu	a6,a5,80015574 <.L232>
800155ac:	fe078713          	add	a4,a5,-32
800155b0:	0ff77713          	zext.b	a4,a4
800155b4:	02e8e963          	bltu	a7,a4,800155e6 <.L7>
800155b8:	4442                	lw	s0,16(sp)
800155ba:	070a                	sll	a4,a4,0x2
800155bc:	9722                	add	a4,a4,s0
800155be:	4318                	lw	a4,0(a4)
800155c0:	8702                	jr	a4

800155c2 <.L13>:
800155c2:	080beb93          	or	s7,s7,128
800155c6:	bfd1                	j	8001559a <.L16>

800155c8 <.L12>:
800155c8:	006bebb3          	or	s7,s7,t1
800155cc:	b7f9                	j	8001559a <.L16>

800155ce <.L15>:
800155ce:	00abebb3          	or	s7,s7,a0
800155d2:	b7e1                	j	8001559a <.L16>

800155d4 <.L11>:
800155d4:	020beb93          	or	s7,s7,32
800155d8:	b7c9                	j	8001559a <.L16>

800155da <.L10>:
800155da:	010beb93          	or	s7,s7,16
800155de:	bf75                	j	8001559a <.L16>

800155e0 <.L8>:
800155e0:	200beb93          	or	s7,s7,512
800155e4:	bf5d                	j	8001559a <.L16>

800155e6 <.L7>:
800155e6:	02a00713          	li	a4,42
800155ea:	f8e795e3          	bne	a5,a4,80015574 <.L232>
800155ee:	000aab03          	lw	s6,0(s5)
800155f2:	004a8713          	add	a4,s5,4
800155f6:	000b5663          	bgez	s6,80015602 <.L19>
800155fa:	41600b33          	neg	s6,s6
800155fe:	010beb93          	or	s7,s7,16

80015602 <.L19>:
80015602:	0006c783          	lbu	a5,0(a3) # 800000 <_flash_size>
80015606:	0a09                	add	s4,s4,2
80015608:	8aba                	mv	s5,a4

8001560a <.L20>:
8001560a:	000b5363          	bgez	s6,80015610 <.L22>
8001560e:	4b01                	li	s6,0

80015610 <.L22>:
80015610:	02e00713          	li	a4,46
80015614:	4481                	li	s1,0
80015616:	04e79263          	bne	a5,a4,8001565a <.L23>
8001561a:	000a4783          	lbu	a5,0(s4)
8001561e:	02a00713          	li	a4,42
80015622:	02e78263          	beq	a5,a4,80015646 <.L24>
80015626:	0a05                	add	s4,s4,1
80015628:	46a5                	li	a3,9
8001562a:	45a9                	li	a1,10

8001562c <.L25>:
8001562c:	fd078713          	add	a4,a5,-48
80015630:	0ff77613          	zext.b	a2,a4
80015634:	00c6ef63          	bltu	a3,a2,80015652 <.L26>
80015638:	02b484b3          	mul	s1,s1,a1
8001563c:	0a05                	add	s4,s4,1
8001563e:	fffa4783          	lbu	a5,-1(s4)
80015642:	94ba                	add	s1,s1,a4
80015644:	b7e5                	j	8001562c <.L25>

80015646 <.L24>:
80015646:	000aa483          	lw	s1,0(s5)
8001564a:	001a4783          	lbu	a5,1(s4)
8001564e:	0a91                	add	s5,s5,4
80015650:	0a09                	add	s4,s4,2

80015652 <.L26>:
80015652:	0004c463          	bltz	s1,8001565a <.L23>
80015656:	100beb93          	or	s7,s7,256

8001565a <.L23>:
8001565a:	06c00713          	li	a4,108
8001565e:	06e78263          	beq	a5,a4,800156c2 <.L28>
80015662:	02f76c63          	bltu	a4,a5,8001569a <.L29>
80015666:	06800713          	li	a4,104
8001566a:	06e78a63          	beq	a5,a4,800156de <.L30>
8001566e:	06a00713          	li	a4,106
80015672:	04e78563          	beq	a5,a4,800156bc <.L31>

80015676 <.L32>:
80015676:	05700713          	li	a4,87
8001567a:	2af760e3          	bltu	a4,a5,8001611a <.L38>
8001567e:	04500713          	li	a4,69
80015682:	2ce78563          	beq	a5,a4,8001594c <.L39>
80015686:	06f76763          	bltu	a4,a5,800156f4 <.L40>
8001568a:	c7c1                	beqz	a5,80015712 <.L41>
8001568c:	02500713          	li	a4,37
80015690:	02500593          	li	a1,37
80015694:	ece781e3          	beq	a5,a4,80015556 <.L362>
80015698:	a005                	j	800156b8 <.L4>

8001569a <.L29>:
8001569a:	07400713          	li	a4,116
8001569e:	00e78663          	beq	a5,a4,800156aa <.L346>
800156a2:	07a00713          	li	a4,122
800156a6:	26e796e3          	bne	a5,a4,80016112 <.L34>

800156aa <.L346>:
800156aa:	000a4783          	lbu	a5,0(s4)
800156ae:	0a05                	add	s4,s4,1

800156b0 <.L35>:
800156b0:	07800713          	li	a4,120
800156b4:	fcf771e3          	bgeu	a4,a5,80015676 <.L32>

800156b8 <.L4>:
800156b8:	85d2                	mv	a1,s4
800156ba:	b59d                	j	80015520 <.L2>

800156bc <.L31>:
800156bc:	002beb93          	or	s7,s7,2
800156c0:	b7ed                	j	800156aa <.L346>

800156c2 <.L28>:
800156c2:	000a4783          	lbu	a5,0(s4)
800156c6:	00e79863          	bne	a5,a4,800156d6 <.L36>
800156ca:	002beb93          	or	s7,s7,2

800156ce <.L347>:
800156ce:	001a4783          	lbu	a5,1(s4)
800156d2:	0a09                	add	s4,s4,2
800156d4:	bff1                	j	800156b0 <.L35>

800156d6 <.L36>:
800156d6:	0a05                	add	s4,s4,1
800156d8:	001beb93          	or	s7,s7,1
800156dc:	bfd1                	j	800156b0 <.L35>

800156de <.L30>:
800156de:	000a4783          	lbu	a5,0(s4)
800156e2:	00e79563          	bne	a5,a4,800156ec <.L37>
800156e6:	008beb93          	or	s7,s7,8
800156ea:	b7d5                	j	800156ce <.L347>

800156ec <.L37>:
800156ec:	0a05                	add	s4,s4,1
800156ee:	004beb93          	or	s7,s7,4
800156f2:	bf7d                	j	800156b0 <.L35>

800156f4 <.L40>:
800156f4:	04600713          	li	a4,70
800156f8:	2ce78263          	beq	a5,a4,800159bc <.L57>
800156fc:	04700713          	li	a4,71
80015700:	fae79ce3          	bne	a5,a4,800156b8 <.L4>
80015704:	6789                	lui	a5,0x2
80015706:	00fbebb3          	or	s7,s7,a5

8001570a <.L52>:
8001570a:	6905                	lui	s2,0x1
8001570c:	c0090913          	add	s2,s2,-1024 # c00 <__NOR_CFG_OPTION_segment_size__>
80015710:	ac65                	j	800159c8 <.L353>

80015712 <.L41>:
80015712:	854e                	mv	a0,s3
80015714:	eb0fc0ef          	jal	80011dc4 <__SEGGER_RTL_prin_flush>
80015718:	557d                	li	a0,-1

8001571a <.L338>:
8001571a:	40ba                	lw	ra,140(sp)
8001571c:	442a                	lw	s0,136(sp)
8001571e:	449a                	lw	s1,132(sp)
80015720:	490a                	lw	s2,128(sp)
80015722:	59f6                	lw	s3,124(sp)
80015724:	5a66                	lw	s4,120(sp)
80015726:	5ad6                	lw	s5,116(sp)
80015728:	5b46                	lw	s6,112(sp)
8001572a:	5bb6                	lw	s7,108(sp)
8001572c:	5c26                	lw	s8,104(sp)
8001572e:	5c96                	lw	s9,100(sp)
80015730:	5d06                	lw	s10,96(sp)
80015732:	4df6                	lw	s11,92(sp)
80015734:	6149                	add	sp,sp,144
80015736:	8082                	ret

80015738 <.L55>:
80015738:	000aa483          	lw	s1,0(s5)
8001573c:	1b7d                	add	s6,s6,-1
8001573e:	865a                	mv	a2,s6
80015740:	85de                	mv	a1,s7
80015742:	854e                	mv	a0,s3
80015744:	ea2fc0ef          	jal	80011de6 <__SEGGER_RTL_pre_padding>
80015748:	004a8413          	add	s0,s5,4
8001574c:	0ff4f593          	zext.b	a1,s1
80015750:	854e                	mv	a0,s3
80015752:	39a9                	jal	800153ac <__SEGGER_RTL_putc>
80015754:	8aa2                	mv	s5,s0

80015756 <.L371>:
80015756:	010bfb93          	and	s7,s7,16
8001575a:	f40b8fe3          	beqz	s7,800156b8 <.L4>
8001575e:	865a                	mv	a2,s6
80015760:	02000593          	li	a1,32
80015764:	854e                	mv	a0,s3
80015766:	31cd                	jal	80015448 <__SEGGER_RTL_print_padding>
80015768:	bf81                	j	800156b8 <.L4>

8001576a <.L50>:
8001576a:	008bf693          	and	a3,s7,8
8001576e:	000aa783          	lw	a5,0(s5)
80015772:	0009a703          	lw	a4,0(s3)
80015776:	0a91                	add	s5,s5,4
80015778:	c681                	beqz	a3,80015780 <.L62>
8001577a:	00e78023          	sb	a4,0(a5) # 2000 <__APB_SRAM_segment_size__>
8001577e:	bf2d                	j	800156b8 <.L4>

80015780 <.L62>:
80015780:	002bfb93          	and	s7,s7,2
80015784:	c398                	sw	a4,0(a5)
80015786:	f20b89e3          	beqz	s7,800156b8 <.L4>
8001578a:	0007a223          	sw	zero,4(a5)
8001578e:	b72d                	j	800156b8 <.L4>

80015790 <.L47>:
80015790:	000aa403          	lw	s0,0(s5)
80015794:	895e                	mv	s2,s7
80015796:	0a91                	add	s5,s5,4

80015798 <.L65>:
80015798:	e019                	bnez	s0,8001579e <.L66>
8001579a:	f1418413          	add	s0,gp,-236 # 8000dd94 <.LC0>

8001579e <.L66>:
8001579e:	dff97b93          	and	s7,s2,-513
800157a2:	10097913          	and	s2,s2,256
800157a6:	02090563          	beqz	s2,800157d0 <.L67>
800157aa:	85a6                	mv	a1,s1
800157ac:	8522                	mv	a0,s0
800157ae:	3ea9                	jal	80015308 <strnlen>

800157b0 <.L348>:
800157b0:	40ab0b33          	sub	s6,s6,a0
800157b4:	84aa                	mv	s1,a0
800157b6:	865a                	mv	a2,s6
800157b8:	85de                	mv	a1,s7
800157ba:	854e                	mv	a0,s3
800157bc:	e2afc0ef          	jal	80011de6 <__SEGGER_RTL_pre_padding>

800157c0 <.L69>:
800157c0:	d8d9                	beqz	s1,80015756 <.L371>
800157c2:	00044583          	lbu	a1,0(s0)
800157c6:	854e                	mv	a0,s3
800157c8:	0405                	add	s0,s0,1
800157ca:	36cd                	jal	800153ac <__SEGGER_RTL_putc>
800157cc:	14fd                	add	s1,s1,-1
800157ce:	bfcd                	j	800157c0 <.L69>

800157d0 <.L67>:
800157d0:	8522                	mv	a0,s0
800157d2:	34f9                	jal	800152a0 <strlen>
800157d4:	bff1                	j	800157b0 <.L348>

800157d6 <.L48>:
800157d6:	080bf713          	and	a4,s7,128
800157da:	000aa403          	lw	s0,0(s5)
800157de:	004a8693          	add	a3,s5,4
800157e2:	4581                	li	a1,0
800157e4:	02300c93          	li	s9,35
800157e8:	e311                	bnez	a4,800157ec <.L71>
800157ea:	4c81                	li	s9,0

800157ec <.L71>:
800157ec:	100beb93          	or	s7,s7,256
800157f0:	8ab6                	mv	s5,a3
800157f2:	44a1                	li	s1,8

800157f4 <.L72>:
800157f4:	100bf713          	and	a4,s7,256
800157f8:	e311                	bnez	a4,800157fc <.L203>
800157fa:	4485                	li	s1,1

800157fc <.L203>:
800157fc:	05800713          	li	a4,88
80015800:	04e78ae3          	beq	a5,a4,80016054 <.L204>
80015804:	f9c78693          	add	a3,a5,-100
80015808:	4705                	li	a4,1
8001580a:	00d71733          	sll	a4,a4,a3
8001580e:	01b776b3          	and	a3,a4,s11
80015812:	7c069c63          	bnez	a3,80015fea <.L205>
80015816:	00c75693          	srl	a3,a4,0xc
8001581a:	1016f693          	and	a3,a3,257
8001581e:	02069be3          	bnez	a3,80016054 <.L204>
80015822:	06f00713          	li	a4,111
80015826:	4c01                	li	s8,0
80015828:	04e791e3          	bne	a5,a4,8001606a <.L206>

8001582c <.L207>:
8001582c:	00b467b3          	or	a5,s0,a1
80015830:	02078de3          	beqz	a5,8001606a <.L206>
80015834:	183c                	add	a5,sp,56
80015836:	01878733          	add	a4,a5,s8
8001583a:	00747793          	and	a5,s0,7
8001583e:	03078793          	add	a5,a5,48
80015842:	00f70023          	sb	a5,0(a4)
80015846:	800d                	srl	s0,s0,0x3
80015848:	01d59793          	sll	a5,a1,0x1d
8001584c:	0c05                	add	s8,s8,1
8001584e:	8c5d                	or	s0,s0,a5
80015850:	818d                	srl	a1,a1,0x3
80015852:	bfe9                	j	8001582c <.L207>

80015854 <.L56>:
80015854:	6709                	lui	a4,0x2
80015856:	00ebebb3          	or	s7,s7,a4

8001585a <.L44>:
8001585a:	080bf713          	and	a4,s7,128
8001585e:	4c81                	li	s9,0
80015860:	cb19                	beqz	a4,80015876 <.L75>
80015862:	6c8d                	lui	s9,0x3
80015864:	07800713          	li	a4,120
80015868:	058c8c93          	add	s9,s9,88 # 3058 <__SHARE_RAM_segment_used_size__+0xf8>
8001586c:	00e79563          	bne	a5,a4,80015876 <.L75>
80015870:	6c8d                	lui	s9,0x3
80015872:	078c8c93          	add	s9,s9,120 # 3078 <__SHARE_RAM_segment_used_size__+0x118>

80015876 <.L75>:
80015876:	100bf713          	and	a4,s7,256

8001587a <.L365>:
8001587a:	c319                	beqz	a4,80015880 <.L74>
8001587c:	dffbfb93          	and	s7,s7,-513

80015880 <.L74>:
80015880:	011b9613          	sll	a2,s7,0x11
80015884:	002bf713          	and	a4,s7,2
80015888:	004bf693          	and	a3,s7,4
8001588c:	08065563          	bgez	a2,80015916 <.L76>
80015890:	cf31                	beqz	a4,800158ec <.L77>
80015892:	007a8713          	add	a4,s5,7
80015896:	9b61                	and	a4,a4,-8
80015898:	4300                	lw	s0,0(a4)
8001589a:	434c                	lw	a1,4(a4)
8001589c:	00870a93          	add	s5,a4,8 # 2008 <__APB_SRAM_segment_size__+0x8>

800158a0 <.L78>:
800158a0:	cea1                	beqz	a3,800158f8 <.L79>
800158a2:	0442                	sll	s0,s0,0x10
800158a4:	8441                	sra	s0,s0,0x10

800158a6 <.L351>:
800158a6:	41f45593          	sra	a1,s0,0x1f

800158aa <.L80>:
800158aa:	0405dd63          	bgez	a1,80015904 <.L82>
800158ae:	00803733          	snez	a4,s0
800158b2:	40b005b3          	neg	a1,a1
800158b6:	8d99                	sub	a1,a1,a4
800158b8:	40800433          	neg	s0,s0
800158bc:	02d00c93          	li	s9,45

800158c0 <.L84>:
800158c0:	100bf713          	and	a4,s7,256
800158c4:	db05                	beqz	a4,800157f4 <.L72>
800158c6:	dffbfb93          	and	s7,s7,-513
800158ca:	b72d                	j	800157f4 <.L72>

800158cc <.L49>:
800158cc:	080bf713          	and	a4,s7,128
800158d0:	03000c93          	li	s9,48
800158d4:	f34d                	bnez	a4,80015876 <.L75>
800158d6:	4c81                	li	s9,0
800158d8:	bf79                	j	80015876 <.L75>

800158da <.L46>:
800158da:	100bf713          	and	a4,s7,256
800158de:	4c81                	li	s9,0
800158e0:	bf69                	j	8001587a <.L365>

800158e2 <.L51>:
800158e2:	6711                	lui	a4,0x4
800158e4:	00ebebb3          	or	s7,s7,a4
800158e8:	4c81                	li	s9,0
800158ea:	bf59                	j	80015880 <.L74>

800158ec <.L77>:
800158ec:	000aa403          	lw	s0,0(s5)
800158f0:	0a91                	add	s5,s5,4
800158f2:	41f45593          	sra	a1,s0,0x1f
800158f6:	b76d                	j	800158a0 <.L78>

800158f8 <.L79>:
800158f8:	008bf713          	and	a4,s7,8
800158fc:	d75d                	beqz	a4,800158aa <.L80>
800158fe:	0462                	sll	s0,s0,0x18
80015900:	8461                	sra	s0,s0,0x18
80015902:	b755                	j	800158a6 <.L351>

80015904 <.L82>:
80015904:	020bf713          	and	a4,s7,32
80015908:	ef1d                	bnez	a4,80015946 <.L239>
8001590a:	040bf713          	and	a4,s7,64
8001590e:	db4d                	beqz	a4,800158c0 <.L84>
80015910:	02000c93          	li	s9,32
80015914:	b775                	j	800158c0 <.L84>

80015916 <.L76>:
80015916:	cf09                	beqz	a4,80015930 <.L85>
80015918:	007a8713          	add	a4,s5,7
8001591c:	9b61                	and	a4,a4,-8
8001591e:	4300                	lw	s0,0(a4)
80015920:	434c                	lw	a1,4(a4)
80015922:	00870a93          	add	s5,a4,8 # 4008 <__DLM_segment_used_size__+0x8>

80015926 <.L86>:
80015926:	ca91                	beqz	a3,8001593a <.L87>
80015928:	0442                	sll	s0,s0,0x10
8001592a:	8041                	srl	s0,s0,0x10

8001592c <.L352>:
8001592c:	4581                	li	a1,0
8001592e:	bf49                	j	800158c0 <.L84>

80015930 <.L85>:
80015930:	000aa403          	lw	s0,0(s5)
80015934:	4581                	li	a1,0
80015936:	0a91                	add	s5,s5,4
80015938:	b7fd                	j	80015926 <.L86>

8001593a <.L87>:
8001593a:	008bf713          	and	a4,s7,8
8001593e:	d349                	beqz	a4,800158c0 <.L84>
80015940:	0ff47413          	zext.b	s0,s0
80015944:	b7e5                	j	8001592c <.L352>

80015946 <.L239>:
80015946:	02b00c93          	li	s9,43
8001594a:	bf9d                	j	800158c0 <.L84>

8001594c <.L39>:
8001594c:	6789                	lui	a5,0x2
8001594e:	00fbebb3          	or	s7,s7,a5

80015952 <.L54>:
80015952:	400be913          	or	s2,s7,1024

80015956 <.L91>:
80015956:	00297793          	and	a5,s2,2
8001595a:	cbb5                	beqz	a5,800159ce <.L92>
8001595c:	000aa783          	lw	a5,0(s5)
80015960:	1008                	add	a0,sp,32
80015962:	004a8413          	add	s0,s5,4
80015966:	4398                	lw	a4,0(a5)
80015968:	8aa2                	mv	s5,s0
8001596a:	d03a                	sw	a4,32(sp)
8001596c:	43d8                	lw	a4,4(a5)
8001596e:	d23a                	sw	a4,36(sp)
80015970:	4798                	lw	a4,8(a5)
80015972:	d43a                	sw	a4,40(sp)
80015974:	47dc                	lw	a5,12(a5)
80015976:	d63e                	sw	a5,44(sp)
80015978:	f28ff0ef          	jal	800150a0 <__trunctfsf2>
8001597c:	8baa                	mv	s7,a0

8001597e <.L93>:
8001597e:	10097793          	and	a5,s2,256
80015982:	c3ad                	beqz	a5,800159e4 <.L240>
80015984:	e889                	bnez	s1,80015996 <.L94>
80015986:	6785                	lui	a5,0x1
80015988:	c0078793          	add	a5,a5,-1024 # c00 <__NOR_CFG_OPTION_segment_size__>
8001598c:	00f974b3          	and	s1,s2,a5
80015990:	8c9d                	sub	s1,s1,a5
80015992:	0014b493          	seqz	s1,s1

80015996 <.L94>:
80015996:	855e                	mv	a0,s7
80015998:	a53fb0ef          	jal	800113ea <__SEGGER_RTL_float32_isinf>
8001599c:	c531                	beqz	a0,800159e8 <.L95>

8001599e <.L117>:
8001599e:	6409                	lui	s0,0x2
800159a0:	00000593          	li	a1,0
800159a4:	855e                	mv	a0,s7
800159a6:	00897433          	and	s0,s2,s0
800159aa:	f72fb0ef          	jal	8001111c <__ltsf2>
800159ae:	3e055963          	bgez	a0,80015da0 <.L341>
800159b2:	3e040463          	beqz	s0,80015d9a <.L244>
800159b6:	f1c18413          	add	s0,gp,-228 # 8000dd9c <.LC1>
800159ba:	a089                	j	800159fc <.L122>

800159bc <.L57>:
800159bc:	6789                	lui	a5,0x2
800159be:	00fbebb3          	or	s7,s7,a5

800159c2 <.L53>:
800159c2:	6905                	lui	s2,0x1
800159c4:	80090913          	add	s2,s2,-2048 # 800 <__ILM_segment_used_end__+0x222>

800159c8 <.L353>:
800159c8:	012be933          	or	s2,s7,s2
800159cc:	b769                	j	80015956 <.L91>

800159ce <.L92>:
800159ce:	007a8793          	add	a5,s5,7
800159d2:	9be1                	and	a5,a5,-8
800159d4:	4388                	lw	a0,0(a5)
800159d6:	43cc                	lw	a1,4(a5)
800159d8:	00878a93          	add	s5,a5,8 # 2008 <__APB_SRAM_segment_size__+0x8>
800159dc:	8fdfb0ef          	jal	800112d8 <__truncdfsf2>
800159e0:	8baa                	mv	s7,a0
800159e2:	bf71                	j	8001597e <.L93>

800159e4 <.L240>:
800159e4:	4499                	li	s1,6
800159e6:	bf45                	j	80015996 <.L94>

800159e8 <.L95>:
800159e8:	855e                	mv	a0,s7
800159ea:	9effb0ef          	jal	800113d8 <__SEGGER_RTL_float32_isnan>
800159ee:	cd09                	beqz	a0,80015a08 <.L101>
800159f0:	01291793          	sll	a5,s2,0x12
800159f4:	0007d763          	bgez	a5,80015a02 <.L243>
800159f8:	f3c18413          	add	s0,gp,-196 # 8000ddbc <.LC5>

800159fc <.L122>:
800159fc:	eff97913          	and	s2,s2,-257
80015a00:	bb61                	j	80015798 <.L65>

80015a02 <.L243>:
80015a02:	f4018413          	add	s0,gp,-192 # 8000ddc0 <.LC6>
80015a06:	bfdd                	j	800159fc <.L122>

80015a08 <.L101>:
80015a08:	855e                	mv	a0,s7
80015a0a:	9effb0ef          	jal	800113f8 <__SEGGER_RTL_float32_isnormal>
80015a0e:	e119                	bnez	a0,80015a14 <.L103>
80015a10:	00000b93          	li	s7,0

80015a14 <.L103>:
80015a14:	855e                	mv	a0,s7
80015a16:	845e                	mv	s0,s7
80015a18:	eacff0ef          	jal	800150c4 <__SEGGER_RTL_float32_signbit>
80015a1c:	c519                	beqz	a0,80015a2a <.L104>
80015a1e:	80000437          	lui	s0,0x80000
80015a22:	06096913          	or	s2,s2,96
80015a26:	01744433          	xor	s0,s0,s7

80015a2a <.L104>:
80015a2a:	184c                	add	a1,sp,52
80015a2c:	8522                	mv	a0,s0
80015a2e:	edeff0ef          	jal	8001510c <frexpf>
80015a32:	5752                	lw	a4,52(sp)
80015a34:	478d                	li	a5,3
80015a36:	00000593          	li	a1,0
80015a3a:	02e787b3          	mul	a5,a5,a4
80015a3e:	4729                	li	a4,10
80015a40:	8522                	mv	a0,s0
80015a42:	8ba2                	mv	s7,s0
80015a44:	02e7c7b3          	div	a5,a5,a4
80015a48:	da3e                	sw	a5,52(sp)
80015a4a:	d82ff0ef          	jal	80014fcc <__eqsf2>
80015a4e:	24051063          	bnez	a0,80015c8e <.L105>

80015a52 <.L111>:
80015a52:	6785                	lui	a5,0x1
80015a54:	c0078793          	add	a5,a5,-1024 # c00 <__NOR_CFG_OPTION_segment_size__>
80015a58:	00f97c33          	and	s8,s2,a5
80015a5c:	40000713          	li	a4,1024
80015a60:	5552                	lw	a0,52(sp)
80015a62:	24ec1d63          	bne	s8,a4,80015cbc <.L340>

80015a66 <.L106>:
80015a66:	02600793          	li	a5,38
80015a6a:	30f51f63          	bne	a0,a5,80015d88 <.L113>
80015a6e:	1201a583          	lw	a1,288(gp) # 8000dfa0 <.Lmerged_single+0x10>
80015a72:	855e                	mv	a0,s7
80015a74:	a98ff0ef          	jal	80014d0c <__divsf3>

80015a78 <.L354>:
80015a78:	00000593          	li	a1,0
80015a7c:	8baa                	mv	s7,a0
80015a7e:	842a                	mv	s0,a0
80015a80:	d4cff0ef          	jal	80014fcc <__eqsf2>
80015a84:	cd39                	beqz	a0,80015ae2 <.L116>
80015a86:	855e                	mv	a0,s7
80015a88:	963fb0ef          	jal	800113ea <__SEGGER_RTL_float32_isinf>
80015a8c:	f00519e3          	bnez	a0,8001599e <.L117>
80015a90:	57d2                	lw	a5,52(sp)
80015a92:	4701                	li	a4,0

80015a94 <.L118>:
80015a94:	c63e                	sw	a5,12(sp)
80015a96:	00178d13          	add	s10,a5,1
80015a9a:	1181a583          	lw	a1,280(gp) # 8000df98 <.Lmerged_single+0x8>
80015a9e:	855e                	mv	a0,s7
80015aa0:	cc3a                	sw	a4,24(sp)
80015aa2:	f1cfb0ef          	jal	800111be <__gesf2>
80015aa6:	47b2                	lw	a5,12(sp)
80015aa8:	4762                	lw	a4,24(sp)
80015aaa:	30055763          	bgez	a0,80015db8 <.L124>
80015aae:	c319                	beqz	a4,80015ab4 <.L125>
80015ab0:	845e                	mv	s0,s7
80015ab2:	da3e                	sw	a5,52(sp)

80015ab4 <.L125>:
80015ab4:	1141a703          	lw	a4,276(gp) # 8000df94 <.Lmerged_single+0x4>
80015ab8:	5d52                	lw	s10,52(sp)
80015aba:	1181ac83          	lw	s9,280(gp) # 8000df98 <.Lmerged_single+0x8>
80015abe:	87a2                	mv	a5,s0
80015ac0:	4681                	li	a3,0
80015ac2:	c63a                	sw	a4,12(sp)

80015ac4 <.L126>:
80015ac4:	45b2                	lw	a1,12(sp)
80015ac6:	853e                	mv	a0,a5
80015ac8:	ce36                	sw	a3,28(sp)
80015aca:	cc3e                	sw	a5,24(sp)
80015acc:	e50fb0ef          	jal	8001111c <__ltsf2>
80015ad0:	47e2                	lw	a5,24(sp)
80015ad2:	46f2                	lw	a3,28(sp)
80015ad4:	fffd0b93          	add	s7,s10,-1
80015ad8:	2e054963          	bltz	a0,80015dca <.L127>
80015adc:	c299                	beqz	a3,80015ae2 <.L116>
80015ade:	843e                	mv	s0,a5
80015ae0:	da6a                	sw	s10,52(sp)

80015ae2 <.L116>:
80015ae2:	c499                	beqz	s1,80015af0 <.L129>
80015ae4:	6785                	lui	a5,0x1
80015ae6:	c0078793          	add	a5,a5,-1024 # c00 <__NOR_CFG_OPTION_segment_size__>
80015aea:	00fc1363          	bne	s8,a5,80015af0 <.L129>
80015aee:	14fd                	add	s1,s1,-1

80015af0 <.L129>:
80015af0:	40900533          	neg	a0,s1
80015af4:	a7efc0ef          	jal	80011d72 <__SEGGER_RTL_pow10f>
80015af8:	55fd                	li	a1,-1
80015afa:	dceff0ef          	jal	800150c8 <ldexpf>
80015afe:	85a2                	mv	a1,s0
80015b00:	c6efb0ef          	jal	80010f6e <__addsf3>
80015b04:	1181a583          	lw	a1,280(gp) # 8000df98 <.Lmerged_single+0x8>
80015b08:	8baa                	mv	s7,a0
80015b0a:	842a                	mv	s0,a0
80015b0c:	eb2fb0ef          	jal	800111be <__gesf2>
80015b10:	00054b63          	bltz	a0,80015b26 <.L130>
80015b14:	57d2                	lw	a5,52(sp)
80015b16:	1181a583          	lw	a1,280(gp) # 8000df98 <.Lmerged_single+0x8>
80015b1a:	855e                	mv	a0,s7
80015b1c:	0785                	add	a5,a5,1
80015b1e:	da3e                	sw	a5,52(sp)
80015b20:	9ecff0ef          	jal	80014d0c <__divsf3>
80015b24:	842a                	mv	s0,a0

80015b26 <.L130>:
80015b26:	c622                	sw	s0,12(sp)
80015b28:	2a049963          	bnez	s1,80015dda <.L132>

80015b2c <.L135>:
80015b2c:	4481                	li	s1,0

80015b2e <.L133>:
80015b2e:	00548793          	add	a5,s1,5
80015b32:	7c7d                	lui	s8,0xfffff
80015b34:	40fb0b33          	sub	s6,s6,a5
80015b38:	08097793          	and	a5,s2,128
80015b3c:	7ffc0c13          	add	s8,s8,2047 # fffff7ff <__APB_SRAM_segment_end__+0xbf0d7ff>
80015b40:	8fc5                	or	a5,a5,s1
80015b42:	01897c33          	and	s8,s2,s8
80015b46:	c391                	beqz	a5,80015b4a <.L139>
80015b48:	1b7d                	add	s6,s6,-1

80015b4a <.L139>:
80015b4a:	01391793          	sll	a5,s2,0x13
80015b4e:	4d05                	li	s10,1
80015b50:	0207dc63          	bgez	a5,80015b88 <.L140>
80015b54:	5bd2                	lw	s7,52(sp)
80015b56:	470d                	li	a4,3
80015b58:	02ebe733          	rem	a4,s7,a4
80015b5c:	c31d                	beqz	a4,80015b82 <.L141>
80015b5e:	0709                	add	a4,a4,2
80015b60:	56b5                	li	a3,-19
80015b62:	40e6d733          	sra	a4,a3,a4
80015b66:	8b05                	and	a4,a4,1
80015b68:	2c070663          	beqz	a4,80015e34 <.L142>
80015b6c:	1181a583          	lw	a1,280(gp) # 8000df98 <.Lmerged_single+0x8>
80015b70:	4532                	lw	a0,12(sp)
80015b72:	1b7d                	add	s6,s6,-1
80015b74:	4d09                	li	s10,2
80015b76:	fd7fe0ef          	jal	80014b4c <__mulsf3>
80015b7a:	fffb8793          	add	a5,s7,-1
80015b7e:	842a                	mv	s0,a0
80015b80:	da3e                	sw	a5,52(sp)

80015b82 <.L141>:
80015b82:	0004d363          	bgez	s1,80015b88 <.L140>
80015b86:	4481                	li	s1,0

80015b88 <.L140>:
80015b88:	06097913          	and	s2,s2,96
80015b8c:	00090363          	beqz	s2,80015b92 <.L144>
80015b90:	1b7d                	add	s6,s6,-1

80015b92 <.L144>:
80015b92:	5552                	lw	a0,52(sp)
80015b94:	94efc0ef          	jal	80011ce2 <abs>
80015b98:	06300793          	li	a5,99
80015b9c:	00a7d363          	bge	a5,a0,80015ba2 <.L145>
80015ba0:	1b7d                	add	s6,s6,-1

80015ba2 <.L145>:
80015ba2:	8522                	mv	a0,s0
80015ba4:	c54ff0ef          	jal	80014ff8 <__fixunssfdi>
80015ba8:	8bae                	mv	s7,a1
80015baa:	8caa                	mv	s9,a0
80015bac:	e82fb0ef          	jal	8001122e <__floatundisf>
80015bb0:	85aa                	mv	a1,a0
80015bb2:	8522                	mv	a0,s0
80015bb4:	bb2fb0ef          	jal	80010f66 <__subsf3>
80015bb8:	842a                	mv	s0,a0

80015bba <.L146>:
80015bba:	895a                	mv	s2,s6
80015bbc:	000b5363          	bgez	s6,80015bc2 <.L165>
80015bc0:	4901                	li	s2,0

80015bc2 <.L165>:
80015bc2:	210c7793          	and	a5,s8,528
80015bc6:	e399                	bnez	a5,80015bcc <.L167>

80015bc8 <.L166>:
80015bc8:	2e091d63          	bnez	s2,80015ec2 <.L168>

80015bcc <.L167>:
80015bcc:	020c7713          	and	a4,s8,32
80015bd0:	040c7793          	and	a5,s8,64
80015bd4:	2e070e63          	beqz	a4,80015ed0 <.L169>
80015bd8:	02b00593          	li	a1,43
80015bdc:	c399                	beqz	a5,80015be2 <.L358>
80015bde:	02d00593          	li	a1,45

80015be2 <.L358>:
80015be2:	854e                	mv	a0,s3
80015be4:	fc8ff0ef          	jal	800153ac <__SEGGER_RTL_putc>

80015be8 <.L171>:
80015be8:	010c7793          	and	a5,s8,16
80015bec:	e399                	bnez	a5,80015bf2 <.L173>

80015bee <.L172>:
80015bee:	2e091663          	bnez	s2,80015eda <.L174>

80015bf2 <.L173>:
80015bf2:	80003b37          	lui	s6,0x80003
80015bf6:	0a0b0b13          	add	s6,s6,160 # 800030a0 <__SEGGER_RTL_ipow10>

80015bfa <.L178>:
80015bfa:	1d7d                	add	s10,s10,-1
80015bfc:	003d1793          	sll	a5,s10,0x3
80015c00:	97da                	add	a5,a5,s6
80015c02:	4398                	lw	a4,0(a5)
80015c04:	43dc                	lw	a5,4(a5)
80015c06:	03000593          	li	a1,48

80015c0a <.L175>:
80015c0a:	00fbe663          	bltu	s7,a5,80015c16 <.L258>
80015c0e:	2d779d63          	bne	a5,s7,80015ee8 <.L176>
80015c12:	2cecfb63          	bgeu	s9,a4,80015ee8 <.L176>

80015c16 <.L258>:
80015c16:	854e                	mv	a0,s3
80015c18:	f94ff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015c1c:	fc0d1fe3          	bnez	s10,80015bfa <.L178>
80015c20:	6b85                	lui	s7,0x1
80015c22:	800b8b93          	add	s7,s7,-2048 # 800 <__ILM_segment_used_end__+0x222>
80015c26:	017c7bb3          	and	s7,s8,s7
80015c2a:	2e0b9363          	bnez	s7,80015f10 <.L179>

80015c2e <.L183>:
80015c2e:	080c7793          	and	a5,s8,128
80015c32:	8fc5                	or	a5,a5,s1
80015c34:	c3a1                	beqz	a5,80015c74 <.L181>
80015c36:	02e00593          	li	a1,46
80015c3a:	854e                	mv	a0,s3
80015c3c:	f70ff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015c40:	47c1                	li	a5,16
80015c42:	8ca6                	mv	s9,s1
80015c44:	2c97da63          	bge	a5,s1,80015f18 <.L186>
80015c48:	4cc1                	li	s9,16

80015c4a <.L187>:
80015c4a:	419484b3          	sub	s1,s1,s9
80015c4e:	8566                	mv	a0,s9
80015c50:	000b8563          	beqz	s7,80015c5a <.L359>
80015c54:	5552                	lw	a0,52(sp)
80015c56:	40ac8533          	sub	a0,s9,a0

80015c5a <.L359>:
80015c5a:	918fc0ef          	jal	80011d72 <__SEGGER_RTL_pow10f>
80015c5e:	85a2                	mv	a1,s0
80015c60:	eedfe0ef          	jal	80014b4c <__mulsf3>
80015c64:	b94ff0ef          	jal	80014ff8 <__fixunssfdi>
80015c68:	8baa                	mv	s7,a0
80015c6a:	842e                	mv	s0,a1

80015c6c <.L193>:
80015c6c:	2a0c9a63          	bnez	s9,80015f20 <.L194>

80015c70 <.L195>:
80015c70:	2e049563          	bnez	s1,80015f5a <.L196>

80015c74 <.L181>:
80015c74:	400c7793          	and	a5,s8,1024
80015c78:	2e079863          	bnez	a5,80015f68 <.L184>

80015c7c <.L201>:
80015c7c:	a2090ee3          	beqz	s2,800156b8 <.L4>
80015c80:	197d                	add	s2,s2,-1
80015c82:	02000593          	li	a1,32
80015c86:	ae81                	j	80015fd6 <.L360>

80015c88 <.L108>:
80015c88:	57d2                	lw	a5,52(sp)
80015c8a:	0785                	add	a5,a5,1
80015c8c:	da3e                	sw	a5,52(sp)

80015c8e <.L105>:
80015c8e:	5552                	lw	a0,52(sp)
80015c90:	0505                	add	a0,a0,1 # 1001 <__NOR_CFG_OPTION_segment_size__+0x401>
80015c92:	8e0fc0ef          	jal	80011d72 <__SEGGER_RTL_pow10f>
80015c96:	85aa                	mv	a1,a0
80015c98:	855e                	mv	a0,s7
80015c9a:	cf2fb0ef          	jal	8001118c <__gtsf2>
80015c9e:	fea045e3          	bgtz	a0,80015c88 <.L108>

80015ca2 <.L109>:
80015ca2:	5552                	lw	a0,52(sp)
80015ca4:	8cefc0ef          	jal	80011d72 <__SEGGER_RTL_pow10f>
80015ca8:	85aa                	mv	a1,a0
80015caa:	855e                	mv	a0,s7
80015cac:	c70fb0ef          	jal	8001111c <__ltsf2>
80015cb0:	da0551e3          	bgez	a0,80015a52 <.L111>
80015cb4:	57d2                	lw	a5,52(sp)
80015cb6:	17fd                	add	a5,a5,-1
80015cb8:	da3e                	sw	a5,52(sp)
80015cba:	b7e5                	j	80015ca2 <.L109>

80015cbc <.L340>:
80015cbc:	00fc1763          	bne	s8,a5,80015cca <.L112>
80015cc0:	da9553e3          	bge	a0,s1,80015a66 <.L106>
80015cc4:	57f1                	li	a5,-4
80015cc6:	0cf54163          	blt	a0,a5,80015d88 <.L113>

80015cca <.L112>:
80015cca:	08097793          	and	a5,s2,128
80015cce:	c63e                	sw	a5,12(sp)
80015cd0:	40097793          	and	a5,s2,1024
80015cd4:	c789                	beqz	a5,80015cde <.L147>
80015cd6:	47b9                	li	a5,14
80015cd8:	16a7da63          	bge	a5,a0,80015e4c <.L148>

80015cdc <.L153>:
80015cdc:	4481                	li	s1,0

80015cde <.L147>:
80015cde:	57d2                	lw	a5,52(sp)
80015ce0:	40900533          	neg	a0,s1
80015ce4:	bff97c13          	and	s8,s2,-1025
80015ce8:	ff178713          	add	a4,a5,-15
80015cec:	00e55463          	bge	a0,a4,80015cf4 <.L154>
80015cf0:	ff078513          	add	a0,a5,-16

80015cf4 <.L154>:
80015cf4:	87efc0ef          	jal	80011d72 <__SEGGER_RTL_pow10f>
80015cf8:	55fd                	li	a1,-1
80015cfa:	bceff0ef          	jal	800150c8 <ldexpf>
80015cfe:	85aa                	mv	a1,a0
80015d00:	855e                	mv	a0,s7
80015d02:	a6cfb0ef          	jal	80010f6e <__addsf3>
80015d06:	8d2a                	mv	s10,a0
80015d08:	842a                	mv	s0,a0
80015d0a:	5552                	lw	a0,52(sp)
80015d0c:	0505                	add	a0,a0,1
80015d0e:	864fc0ef          	jal	80011d72 <__SEGGER_RTL_pow10f>
80015d12:	85ea                	mv	a1,s10
80015d14:	c42fb0ef          	jal	80011156 <__lesf2>
80015d18:	00a04563          	bgtz	a0,80015d22 <.L156>
80015d1c:	57d2                	lw	a5,52(sp)
80015d1e:	0785                	add	a5,a5,1
80015d20:	da3e                	sw	a5,52(sp)

80015d22 <.L156>:
80015d22:	57d2                	lw	a5,52(sp)
80015d24:	1807c963          	bltz	a5,80015eb6 <.L158>
80015d28:	4541                	li	a0,16
80015d2a:	16f55863          	bge	a0,a5,80015e9a <.L159>
80015d2e:	ff078713          	add	a4,a5,-16
80015d32:	8d1d                	sub	a0,a0,a5
80015d34:	da3a                	sw	a4,52(sp)
80015d36:	83cfc0ef          	jal	80011d72 <__SEGGER_RTL_pow10f>
80015d3a:	85ea                	mv	a1,s10
80015d3c:	e11fe0ef          	jal	80014b4c <__mulsf3>
80015d40:	ab8ff0ef          	jal	80014ff8 <__fixunssfdi>
80015d44:	8caa                	mv	s9,a0
80015d46:	8bae                	mv	s7,a1
80015d48:	00000413          	li	s0,0

80015d4c <.L160>:
80015d4c:	800037b7          	lui	a5,0x80003
80015d50:	0a078793          	add	a5,a5,160 # 800030a0 <__SEGGER_RTL_ipow10>
80015d54:	4d05                	li	s10,1

80015d56 <.L161>:
80015d56:	47d8                	lw	a4,12(a5)
80015d58:	07a1                	add	a5,a5,8
80015d5a:	00ebe763          	bltu	s7,a4,80015d68 <.L257>
80015d5e:	17771063          	bne	a4,s7,80015ebe <.L162>
80015d62:	4398                	lw	a4,0(a5)
80015d64:	14ecfd63          	bgeu	s9,a4,80015ebe <.L162>

80015d68 <.L257>:
80015d68:	5752                	lw	a4,52(sp)
80015d6a:	009d07b3          	add	a5,s10,s1
80015d6e:	97ba                	add	a5,a5,a4
80015d70:	40fb0b33          	sub	s6,s6,a5
80015d74:	47b2                	lw	a5,12(sp)
80015d76:	8fc5                	or	a5,a5,s1
80015d78:	c391                	beqz	a5,80015d7c <.L164>
80015d7a:	1b7d                	add	s6,s6,-1

80015d7c <.L164>:
80015d7c:	06097793          	and	a5,s2,96
80015d80:	e2078de3          	beqz	a5,80015bba <.L146>
80015d84:	1b7d                	add	s6,s6,-1
80015d86:	bd15                	j	80015bba <.L146>

80015d88 <.L113>:
80015d88:	40a00533          	neg	a0,a0
80015d8c:	fe7fb0ef          	jal	80011d72 <__SEGGER_RTL_pow10f>
80015d90:	85aa                	mv	a1,a0
80015d92:	855e                	mv	a0,s7
80015d94:	db9fe0ef          	jal	80014b4c <__mulsf3>
80015d98:	b1c5                	j	80015a78 <.L354>

80015d9a <.L244>:
80015d9a:	f2418413          	add	s0,gp,-220 # 8000dda4 <.LC2>
80015d9e:	b9b9                	j	800159fc <.L122>

80015da0 <.L341>:
80015da0:	c809                	beqz	s0,80015db2 <.L245>
80015da2:	f2c18413          	add	s0,gp,-212 # 8000ddac <.LC3>

80015da6 <.L123>:
80015da6:	02097793          	and	a5,s2,32
80015daa:	c40799e3          	bnez	a5,800159fc <.L122>
80015dae:	0405                	add	s0,s0,1 # 80000001 <__NONCACHEABLE_RAM_segment_end__+0x3f000001>
80015db0:	b1b1                	j	800159fc <.L122>

80015db2 <.L245>:
80015db2:	f3418413          	add	s0,gp,-204 # 8000ddb4 <.LC4>
80015db6:	bfc5                	j	80015da6 <.L123>

80015db8 <.L124>:
80015db8:	1181a583          	lw	a1,280(gp) # 8000df98 <.Lmerged_single+0x8>
80015dbc:	855e                	mv	a0,s7
80015dbe:	f4ffe0ef          	jal	80014d0c <__divsf3>
80015dc2:	8baa                	mv	s7,a0
80015dc4:	87ea                	mv	a5,s10
80015dc6:	4705                	li	a4,1
80015dc8:	b1f1                	j	80015a94 <.L118>

80015dca <.L127>:
80015dca:	853e                	mv	a0,a5
80015dcc:	85e6                	mv	a1,s9
80015dce:	d7ffe0ef          	jal	80014b4c <__mulsf3>
80015dd2:	87aa                	mv	a5,a0
80015dd4:	8d5e                	mv	s10,s7
80015dd6:	4685                	li	a3,1
80015dd8:	b1f5                	j	80015ac4 <.L126>

80015dda <.L132>:
80015dda:	6785                	lui	a5,0x1
80015ddc:	88078793          	add	a5,a5,-1920 # 880 <__ILM_segment_used_end__+0x2a2>
80015de0:	00f977b3          	and	a5,s2,a5
80015de4:	80078793          	add	a5,a5,-2048
80015de8:	d40793e3          	bnez	a5,80015b2e <.L133>
80015dec:	47c1                	li	a5,16
80015dee:	0097d363          	bge	a5,s1,80015df4 <.L134>
80015df2:	44c1                	li	s1,16

80015df4 <.L134>:
80015df4:	8526                	mv	a0,s1
80015df6:	f7dfb0ef          	jal	80011d72 <__SEGGER_RTL_pow10f>
80015dfa:	85a2                	mv	a1,s0
80015dfc:	d51fe0ef          	jal	80014b4c <__mulsf3>
80015e00:	9f8ff0ef          	jal	80014ff8 <__fixunssfdi>
80015e04:	00a5e7b3          	or	a5,a1,a0
80015e08:	8c2a                	mv	s8,a0
80015e0a:	8d2e                	mv	s10,a1
80015e0c:	d20780e3          	beqz	a5,80015b2c <.L135>

80015e10 <.L357>:
80015e10:	4629                	li	a2,10
80015e12:	4681                	li	a3,0
80015e14:	a9bfb0ef          	jal	800118ae <__umoddi3>
80015e18:	8d4d                	or	a0,a0,a1
80015e1a:	d0051ae3          	bnez	a0,80015b2e <.L133>
80015e1e:	8562                	mv	a0,s8
80015e20:	85ea                	mv	a1,s10
80015e22:	4629                	li	a2,10
80015e24:	4681                	li	a3,0
80015e26:	e70fb0ef          	jal	80011496 <__udivdi3>
80015e2a:	14fd                	add	s1,s1,-1
80015e2c:	8c2a                	mv	s8,a0
80015e2e:	8d2e                	mv	s10,a1
80015e30:	f0e5                	bnez	s1,80015e10 <.L357>
80015e32:	b9ed                	j	80015b2c <.L135>

80015e34 <.L142>:
80015e34:	11c1a583          	lw	a1,284(gp) # 8000df9c <.Lmerged_single+0xc>
80015e38:	4532                	lw	a0,12(sp)
80015e3a:	1b79                	add	s6,s6,-2
80015e3c:	4d0d                	li	s10,3
80015e3e:	d0ffe0ef          	jal	80014b4c <__mulsf3>
80015e42:	ffeb8793          	add	a5,s7,-2
80015e46:	842a                	mv	s0,a0
80015e48:	da3e                	sw	a5,52(sp)
80015e4a:	bb25                	j	80015b82 <.L141>

80015e4c <.L148>:
80015e4c:	0505                	add	a0,a0,1
80015e4e:	8c89                	sub	s1,s1,a0
80015e50:	47c1                	li	a5,16
80015e52:	0097d363          	bge	a5,s1,80015e58 <.L149>
80015e56:	44c1                	li	s1,16

80015e58 <.L149>:
80015e58:	08097793          	and	a5,s2,128
80015e5c:	e80791e3          	bnez	a5,80015cde <.L147>
80015e60:	1101ac03          	lw	s8,272(gp) # 8000df90 <.Lmerged_single>
80015e64:	1181a403          	lw	s0,280(gp) # 8000df98 <.Lmerged_single+0x8>

80015e68 <.L150>:
80015e68:	e6048ae3          	beqz	s1,80015cdc <.L153>
80015e6c:	8526                	mv	a0,s1
80015e6e:	f05fb0ef          	jal	80011d72 <__SEGGER_RTL_pow10f>
80015e72:	85aa                	mv	a1,a0
80015e74:	855e                	mv	a0,s7
80015e76:	cd7fe0ef          	jal	80014b4c <__mulsf3>
80015e7a:	85e2                	mv	a1,s8
80015e7c:	8f2fb0ef          	jal	80010f6e <__addsf3>
80015e80:	d8afb0ef          	jal	8001140a <floorf>
80015e84:	85a2                	mv	a1,s0
80015e86:	ab2ff0ef          	jal	80015138 <fmodf>
80015e8a:	00000593          	li	a1,0
80015e8e:	93eff0ef          	jal	80014fcc <__eqsf2>
80015e92:	e40516e3          	bnez	a0,80015cde <.L147>
80015e96:	14fd                	add	s1,s1,-1
80015e98:	bfc1                	j	80015e68 <.L150>

80015e9a <.L159>:
80015e9a:	856a                	mv	a0,s10
80015e9c:	da02                	sw	zero,52(sp)
80015e9e:	95aff0ef          	jal	80014ff8 <__fixunssfdi>
80015ea2:	8bae                	mv	s7,a1
80015ea4:	8caa                	mv	s9,a0
80015ea6:	b88fb0ef          	jal	8001122e <__floatundisf>
80015eaa:	85aa                	mv	a1,a0
80015eac:	856a                	mv	a0,s10
80015eae:	8b8fb0ef          	jal	80010f66 <__subsf3>
80015eb2:	842a                	mv	s0,a0
80015eb4:	bd61                	j	80015d4c <.L160>

80015eb6 <.L158>:
80015eb6:	da02                	sw	zero,52(sp)
80015eb8:	4c81                	li	s9,0
80015eba:	4b81                	li	s7,0
80015ebc:	bd41                	j	80015d4c <.L160>

80015ebe <.L162>:
80015ebe:	0d05                	add	s10,s10,1
80015ec0:	bd59                	j	80015d56 <.L161>

80015ec2 <.L168>:
80015ec2:	02000593          	li	a1,32
80015ec6:	854e                	mv	a0,s3
80015ec8:	197d                	add	s2,s2,-1
80015eca:	ce2ff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015ece:	b9ed                	j	80015bc8 <.L166>

80015ed0 <.L169>:
80015ed0:	d0078ce3          	beqz	a5,80015be8 <.L171>
80015ed4:	02000593          	li	a1,32
80015ed8:	b329                	j	80015be2 <.L358>

80015eda <.L174>:
80015eda:	03000593          	li	a1,48
80015ede:	854e                	mv	a0,s3
80015ee0:	197d                	add	s2,s2,-1
80015ee2:	ccaff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015ee6:	b321                	j	80015bee <.L172>

80015ee8 <.L176>:
80015ee8:	40ec86b3          	sub	a3,s9,a4
80015eec:	00dcb633          	sltu	a2,s9,a3
80015ef0:	0585                	add	a1,a1,1
80015ef2:	40fb8bb3          	sub	s7,s7,a5
80015ef6:	0ff5f593          	zext.b	a1,a1
80015efa:	8cb6                	mv	s9,a3
80015efc:	40cb8bb3          	sub	s7,s7,a2
80015f00:	b329                	j	80015c0a <.L175>

80015f02 <.L182>:
80015f02:	17fd                	add	a5,a5,-1
80015f04:	03000593          	li	a1,48
80015f08:	854e                	mv	a0,s3
80015f0a:	da3e                	sw	a5,52(sp)
80015f0c:	ca0ff0ef          	jal	800153ac <__SEGGER_RTL_putc>

80015f10 <.L179>:
80015f10:	57d2                	lw	a5,52(sp)
80015f12:	fef048e3          	bgtz	a5,80015f02 <.L182>
80015f16:	bb21                	j	80015c2e <.L183>

80015f18 <.L186>:
80015f18:	d204d9e3          	bgez	s1,80015c4a <.L187>
80015f1c:	4c81                	li	s9,0
80015f1e:	b335                	j	80015c4a <.L187>

80015f20 <.L194>:
80015f20:	1cfd                	add	s9,s9,-1
80015f22:	003c9793          	sll	a5,s9,0x3
80015f26:	97da                	add	a5,a5,s6
80015f28:	4398                	lw	a4,0(a5)
80015f2a:	43dc                	lw	a5,4(a5)
80015f2c:	03000593          	li	a1,48

80015f30 <.L190>:
80015f30:	00f46663          	bltu	s0,a5,80015f3c <.L259>
80015f34:	00879863          	bne	a5,s0,80015f44 <.L191>
80015f38:	00ebf663          	bgeu	s7,a4,80015f44 <.L191>

80015f3c <.L259>:
80015f3c:	854e                	mv	a0,s3
80015f3e:	c6eff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015f42:	b32d                	j	80015c6c <.L193>

80015f44 <.L191>:
80015f44:	40eb86b3          	sub	a3,s7,a4
80015f48:	00dbb633          	sltu	a2,s7,a3
80015f4c:	0585                	add	a1,a1,1
80015f4e:	8c1d                	sub	s0,s0,a5
80015f50:	0ff5f593          	zext.b	a1,a1
80015f54:	8bb6                	mv	s7,a3
80015f56:	8c11                	sub	s0,s0,a2
80015f58:	bfe1                	j	80015f30 <.L190>

80015f5a <.L196>:
80015f5a:	03000593          	li	a1,48
80015f5e:	854e                	mv	a0,s3
80015f60:	14fd                	add	s1,s1,-1
80015f62:	c4aff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015f66:	b329                	j	80015c70 <.L195>

80015f68 <.L184>:
80015f68:	012c1793          	sll	a5,s8,0x12
80015f6c:	06500593          	li	a1,101
80015f70:	0007d463          	bgez	a5,80015f78 <.L197>
80015f74:	04500593          	li	a1,69

80015f78 <.L197>:
80015f78:	854e                	mv	a0,s3
80015f7a:	c32ff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015f7e:	57d2                	lw	a5,52(sp)
80015f80:	0407df63          	bgez	a5,80015fde <.L198>
80015f84:	02d00593          	li	a1,45
80015f88:	854e                	mv	a0,s3
80015f8a:	c22ff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015f8e:	57d2                	lw	a5,52(sp)
80015f90:	40f007b3          	neg	a5,a5
80015f94:	da3e                	sw	a5,52(sp)

80015f96 <.L199>:
80015f96:	55d2                	lw	a1,52(sp)
80015f98:	06300793          	li	a5,99
80015f9c:	00b7df63          	bge	a5,a1,80015fba <.L200>
80015fa0:	06400413          	li	s0,100
80015fa4:	0285c5b3          	div	a1,a1,s0
80015fa8:	854e                	mv	a0,s3
80015faa:	03058593          	add	a1,a1,48
80015fae:	bfeff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015fb2:	57d2                	lw	a5,52(sp)
80015fb4:	0287e7b3          	rem	a5,a5,s0
80015fb8:	da3e                	sw	a5,52(sp)

80015fba <.L200>:
80015fba:	55d2                	lw	a1,52(sp)
80015fbc:	4429                	li	s0,10
80015fbe:	854e                	mv	a0,s3
80015fc0:	0285c5b3          	div	a1,a1,s0
80015fc4:	03058593          	add	a1,a1,48
80015fc8:	be4ff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015fcc:	55d2                	lw	a1,52(sp)
80015fce:	0285e5b3          	rem	a1,a1,s0
80015fd2:	03058593          	add	a1,a1,48

80015fd6 <.L360>:
80015fd6:	854e                	mv	a0,s3
80015fd8:	bd4ff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015fdc:	b145                	j	80015c7c <.L201>

80015fde <.L198>:
80015fde:	02b00593          	li	a1,43
80015fe2:	854e                	mv	a0,s3
80015fe4:	bc8ff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80015fe8:	b77d                	j	80015f96 <.L199>

80015fea <.L205>:
80015fea:	6d21                	lui	s10,0x8
80015fec:	892e                	mv	s2,a1
80015fee:	4c01                	li	s8,0
80015ff0:	01abfd33          	and	s10,s7,s10
80015ff4:	470d                	li	a4,3
80015ff6:	02c00813          	li	a6,44

80015ffa <.L208>:
80015ffa:	012467b3          	or	a5,s0,s2
80015ffe:	c7b5                	beqz	a5,8001606a <.L206>
80016000:	000d0d63          	beqz	s10,8001601a <.L214>
80016004:	003c7793          	and	a5,s8,3
80016008:	00e79963          	bne	a5,a4,8001601a <.L214>
8001600c:	030c0793          	add	a5,s8,48
80016010:	1018                	add	a4,sp,32
80016012:	97ba                	add	a5,a5,a4
80016014:	ff078423          	sb	a6,-24(a5)
80016018:	0c05                	add	s8,s8,1

8001601a <.L214>:
8001601a:	1018                	add	a4,sp,32
8001601c:	030c0793          	add	a5,s8,48
80016020:	97ba                	add	a5,a5,a4
80016022:	4629                	li	a2,10
80016024:	4681                	li	a3,0
80016026:	8522                	mv	a0,s0
80016028:	85ca                	mv	a1,s2
8001602a:	c63e                	sw	a5,12(sp)
8001602c:	883fb0ef          	jal	800118ae <__umoddi3>
80016030:	47b2                	lw	a5,12(sp)
80016032:	03050513          	add	a0,a0,48
80016036:	85ca                	mv	a1,s2
80016038:	fea78423          	sb	a0,-24(a5)
8001603c:	4629                	li	a2,10
8001603e:	8522                	mv	a0,s0
80016040:	4681                	li	a3,0
80016042:	c54fb0ef          	jal	80011496 <__udivdi3>
80016046:	0c05                	add	s8,s8,1
80016048:	842a                	mv	s0,a0
8001604a:	892e                	mv	s2,a1
8001604c:	02c00813          	li	a6,44
80016050:	470d                	li	a4,3
80016052:	b765                	j	80015ffa <.L208>

80016054 <.L204>:
80016054:	6709                	lui	a4,0x2
80016056:	4c01                	li	s8,0
80016058:	00ebf733          	and	a4,s7,a4
8001605c:	ef418693          	add	a3,gp,-268 # 8000dd74 <__SEGGER_RTL_hex_lc>
80016060:	f0418613          	add	a2,gp,-252 # 8000dd84 <__SEGGER_RTL_hex_uc>

80016064 <.L209>:
80016064:	00b467b3          	or	a5,s0,a1
80016068:	e38d                	bnez	a5,8001608a <.L212>

8001606a <.L206>:
8001606a:	418484b3          	sub	s1,s1,s8
8001606e:	0004d363          	bgez	s1,80016074 <.L216>
80016072:	4481                	li	s1,0

80016074 <.L216>:
80016074:	409b0b33          	sub	s6,s6,s1
80016078:	0ff00793          	li	a5,255
8001607c:	418b0b33          	sub	s6,s6,s8
80016080:	0397f863          	bgeu	a5,s9,800160b0 <.L217>
80016084:	1b7d                	add	s6,s6,-1

80016086 <.L218>:
80016086:	1b7d                	add	s6,s6,-1
80016088:	a035                	j	800160b4 <.L219>

8001608a <.L212>:
8001608a:	00f47793          	and	a5,s0,15
8001608e:	cf19                	beqz	a4,800160ac <.L210>
80016090:	97b2                	add	a5,a5,a2

80016092 <.L361>:
80016092:	0007c783          	lbu	a5,0(a5)
80016096:	1828                	add	a0,sp,56
80016098:	9562                	add	a0,a0,s8
8001609a:	00f50023          	sb	a5,0(a0)
8001609e:	8011                	srl	s0,s0,0x4
800160a0:	01c59793          	sll	a5,a1,0x1c
800160a4:	0c05                	add	s8,s8,1
800160a6:	8c5d                	or	s0,s0,a5
800160a8:	8191                	srl	a1,a1,0x4
800160aa:	bf6d                	j	80016064 <.L209>

800160ac <.L210>:
800160ac:	97b6                	add	a5,a5,a3
800160ae:	b7d5                	j	80016092 <.L361>

800160b0 <.L217>:
800160b0:	fc0c9be3          	bnez	s9,80016086 <.L218>

800160b4 <.L219>:
800160b4:	200bf793          	and	a5,s7,512
800160b8:	e799                	bnez	a5,800160c6 <.L220>
800160ba:	865a                	mv	a2,s6
800160bc:	85de                	mv	a1,s7
800160be:	854e                	mv	a0,s3
800160c0:	d27fb0ef          	jal	80011de6 <__SEGGER_RTL_pre_padding>
800160c4:	4b01                	li	s6,0

800160c6 <.L220>:
800160c6:	0ff00793          	li	a5,255
800160ca:	0197fc63          	bgeu	a5,s9,800160e2 <.L221>
800160ce:	03000593          	li	a1,48
800160d2:	854e                	mv	a0,s3
800160d4:	ad8ff0ef          	jal	800153ac <__SEGGER_RTL_putc>

800160d8 <.L222>:
800160d8:	85e6                	mv	a1,s9
800160da:	854e                	mv	a0,s3
800160dc:	ad0ff0ef          	jal	800153ac <__SEGGER_RTL_putc>
800160e0:	a019                	j	800160e6 <.L223>

800160e2 <.L221>:
800160e2:	fe0c9be3          	bnez	s9,800160d8 <.L222>

800160e6 <.L223>:
800160e6:	865a                	mv	a2,s6
800160e8:	85de                	mv	a1,s7
800160ea:	854e                	mv	a0,s3
800160ec:	cfbfb0ef          	jal	80011de6 <__SEGGER_RTL_pre_padding>
800160f0:	8626                	mv	a2,s1
800160f2:	03000593          	li	a1,48
800160f6:	854e                	mv	a0,s3
800160f8:	b50ff0ef          	jal	80015448 <__SEGGER_RTL_print_padding>

800160fc <.L224>:
800160fc:	1c7d                	add	s8,s8,-1
800160fe:	e40c4c63          	bltz	s8,80015756 <.L371>
80016102:	183c                	add	a5,sp,56
80016104:	97e2                	add	a5,a5,s8
80016106:	0007c583          	lbu	a1,0(a5)
8001610a:	854e                	mv	a0,s3
8001610c:	aa0ff0ef          	jal	800153ac <__SEGGER_RTL_putc>
80016110:	b7f5                	j	800160fc <.L224>

80016112 <.L34>:
80016112:	07800713          	li	a4,120
80016116:	daf76163          	bltu	a4,a5,800156b8 <.L4>

8001611a <.L38>:
8001611a:	fa878713          	add	a4,a5,-88
8001611e:	0ff77713          	zext.b	a4,a4
80016122:	02000693          	li	a3,32
80016126:	d8e6e963          	bltu	a3,a4,800156b8 <.L4>
8001612a:	46d2                	lw	a3,20(sp)
8001612c:	070a                	sll	a4,a4,0x2
8001612e:	9736                	add	a4,a4,a3
80016130:	4318                	lw	a4,0(a4)
80016132:	8702                	jr	a4

Disassembly of section .text.libc.__SEGGER_RTL_ascii_isctype:

80016134 <__SEGGER_RTL_ascii_isctype>:
80016134:	07f00793          	li	a5,127
80016138:	02a7e063          	bltu	a5,a0,80016158 <.L3>
8001613c:	09018793          	add	a5,gp,144 # 8000df10 <__SEGGER_RTL_ascii_ctype_map>
80016140:	953e                	add	a0,a0,a5
80016142:	8000f7b7          	lui	a5,0x8000f
80016146:	a6878793          	add	a5,a5,-1432 # 8000ea68 <__SEGGER_RTL_ascii_ctype_mask>
8001614a:	95be                	add	a1,a1,a5
8001614c:	00054503          	lbu	a0,0(a0)
80016150:	0005c783          	lbu	a5,0(a1)
80016154:	8d7d                	and	a0,a0,a5
80016156:	8082                	ret

80016158 <.L3>:
80016158:	4501                	li	a0,0
8001615a:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_tolower:

8001615c <__SEGGER_RTL_ascii_tolower>:
8001615c:	fbf50713          	add	a4,a0,-65
80016160:	47e5                	li	a5,25
80016162:	00e7e463          	bltu	a5,a4,8001616a <.L7>
80016166:	02050513          	add	a0,a0,32

8001616a <.L7>:
8001616a:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_iswctype:

8001616c <__SEGGER_RTL_ascii_iswctype>:
8001616c:	07f00793          	li	a5,127
80016170:	02a7e063          	bltu	a5,a0,80016190 <.L10>
80016174:	09018793          	add	a5,gp,144 # 8000df10 <__SEGGER_RTL_ascii_ctype_map>
80016178:	953e                	add	a0,a0,a5
8001617a:	8000f7b7          	lui	a5,0x8000f
8001617e:	a6878793          	add	a5,a5,-1432 # 8000ea68 <__SEGGER_RTL_ascii_ctype_mask>
80016182:	95be                	add	a1,a1,a5
80016184:	00054503          	lbu	a0,0(a0)
80016188:	0005c783          	lbu	a5,0(a1)
8001618c:	8d7d                	and	a0,a0,a5
8001618e:	8082                	ret

80016190 <.L10>:
80016190:	4501                	li	a0,0
80016192:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_towlower:

80016194 <__SEGGER_RTL_ascii_towlower>:
80016194:	fbf50713          	add	a4,a0,-65
80016198:	47e5                	li	a5,25
8001619a:	00e7e463          	bltu	a5,a4,800161a2 <.L14>
8001619e:	02050513          	add	a0,a0,32

800161a2 <.L14>:
800161a2:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_wctomb:

800161a4 <__SEGGER_RTL_ascii_wctomb>:
800161a4:	07f00793          	li	a5,127
800161a8:	00b7e663          	bltu	a5,a1,800161b4 <.L66>
800161ac:	00b50023          	sb	a1,0(a0)
800161b0:	4505                	li	a0,1
800161b2:	8082                	ret

800161b4 <.L66>:
800161b4:	5579                	li	a0,-2
800161b6:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_current_locale:

800161b8 <__SEGGER_RTL_current_locale>:
800161b8:	89022503          	lw	a0,-1904(tp) # fffff890 <__APB_SRAM_segment_end__+0xbf0d890>
800161bc:	e119                	bnez	a0,800161c2 <.L155>
800161be:	80020513          	add	a0,tp,-2048 # fffff800 <__APB_SRAM_segment_end__+0xbf0d800>

800161c2 <.L155>:
800161c2:	8082                	ret

Disassembly of section .segger.init.__SEGGER_init_zero:

80016828 <__SEGGER_init_zero>:
80016828:	4008                	lw	a0,0(s0)
8001682a:	404c                	lw	a1,4(s0)
8001682c:	0421                	add	s0,s0,8
8001682e:	c591                	beqz	a1,8001683a <.L__SEGGER_init_zero_Done>

80016830 <.L__SEGGER_init_zero_Loop>:
80016830:	00050023          	sb	zero,0(a0)
80016834:	0505                	add	a0,a0,1
80016836:	15fd                	add	a1,a1,-1
80016838:	fde5                	bnez	a1,80016830 <.L__SEGGER_init_zero_Loop>

8001683a <.L__SEGGER_init_zero_Done>:
8001683a:	8082                	ret

Disassembly of section .segger.init.__SEGGER_init_copy:

8001683c <__SEGGER_init_copy>:
8001683c:	4008                	lw	a0,0(s0)
8001683e:	404c                	lw	a1,4(s0)
80016840:	4410                	lw	a2,8(s0)
80016842:	0431                	add	s0,s0,12
80016844:	ca09                	beqz	a2,80016856 <.L__SEGGER_init_copy_Done>

80016846 <.L__SEGGER_init_copy_Loop>:
80016846:	00058683          	lb	a3,0(a1)
8001684a:	00d50023          	sb	a3,0(a0)
8001684e:	0505                	add	a0,a0,1
80016850:	0585                	add	a1,a1,1
80016852:	167d                	add	a2,a2,-1
80016854:	fa6d                	bnez	a2,80016846 <.L__SEGGER_init_copy_Loop>

80016856 <.L__SEGGER_init_copy_Done>:
80016856:	8082                	ret
