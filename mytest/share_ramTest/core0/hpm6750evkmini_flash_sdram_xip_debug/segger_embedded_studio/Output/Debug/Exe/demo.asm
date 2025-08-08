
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
80003004:	ed018193          	add	gp,gp,-304 # 8000ded0 <__global_pointer$>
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
80003036:	3670e0ef          	jal	80011b9c <_init_ext_ram>
#endif

        lui     t0,     %hi(__stack_end__)
8000303a:	000c02b7          	lui	t0,0xc0
        addi    sp, t0, %lo(__stack_end__)
8000303e:	00028113          	mv	sp,t0

#ifdef CONFIG_NOT_ENABLE_ICACHE
        call    l1c_ic_disable
#else
        call    l1c_ic_enable
80003042:	5730b0ef          	jal	8000edb4 <l1c_ic_enable>
#endif
#ifdef CONFIG_NOT_ENABLE_DCACHE
        call    l1c_dc_invalidate_all
        call    l1c_dc_disable
#else
        call    l1c_dc_enable
80003046:	53b0b0ef          	jal	8000ed80 <l1c_dc_enable>
        call    l1c_dc_invalidate_all
8000304a:	44e0e0ef          	jal	80011498 <l1c_dc_invalidate_all>

#ifndef __NO_SYSTEM_INIT
        //
        // Call _init
        //
        call    _init
8000304e:	04a0e0ef          	jal	80011098 <_init>

80003052 <.Lpcrel_hi1>:
        // Call linker init functions which in turn performs the following:
        // * Perform segment init
        // * Perform heap init (if used)
        // * Call constructors of global Objects (if any exist)
        //
        la      s0, __SEGGER_init_table__       // Set table pointer to start of initialization table
80003052:	80014437          	lui	s0,0x80014
80003056:	70840413          	add	s0,s0,1800 # 80014708 <.L155+0x2>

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
80003062:	7730d0ef          	jal	80010fd4 <_clean_up>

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
80003076:	00a0e0ef          	jal	80011080 <reset_handler>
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
80003082:	7ff0d0ef          	jal	80011080 <reset_handler>
        tail    exit
80003086:	bfdd                	j	8000307c <exit>

Disassembly of section .text.main:

8000dfa2 <main>:
#include "multicore_common.h"
#endif

#if (BOARD_RUNNING_CORE == HPM_CORE0)
int main(void)
{
8000dfa2:	1141                	add	sp,sp,-16
8000dfa4:	c606                	sw	ra,12(sp)
    g_shared_memory.core0_flag = 2;
8000dfa6:	0117c7b7          	lui	a5,0x117c
8000dfaa:	00078793          	mv	a5,a5
8000dfae:	4709                	li	a4,2
8000dfb0:	c398                	sw	a4,0(a5)
    
    int u;
    
    board_init();
8000dfb2:	2c7030ef          	jal	80011a78 <board_init>
    board_init_led_pins();
8000dfb6:	329030ef          	jal	80011ade <board_init_led_pins>
    multicore_release_cpu(HPM_CORE1, SEC_CORE_IMG_START);
8000dfba:	4581                	li	a1,0
8000dfbc:	4505                	li	a0,1
8000dfbe:	23e5                	jal	8000e5a6 <multicore_release_cpu>
    board_timer_create(LED_FLASH_PERIOD_IN_MS, board_led_toggle);
8000dfc0:	800127b7          	lui	a5,0x80012
8000dfc4:	b2478593          	add	a1,a5,-1244 # 80011b24 <board_led_toggle>
8000dfc8:	12c00513          	li	a0,300
8000dfcc:	0ca010ef          	jal	8000f096 <board_timer_create>
    printf("0core0_flag = %d\n",g_shared_memory.core0_flag);
8000dfd0:	0117c7b7          	lui	a5,0x117c
8000dfd4:	00078793          	mv	a5,a5
8000dfd8:	439c                	lw	a5,0(a5)
8000dfda:	85be                	mv	a1,a5
8000dfdc:	8000e7b7          	lui	a5,0x8000e
8000dfe0:	75078513          	add	a0,a5,1872 # 8000e750 <.LC0>
8000dfe4:	6d5020ef          	jal	80010eb8 <printf>
    
    printf("hello world\n");
8000dfe8:	8000e7b7          	lui	a5,0x8000e
8000dfec:	76478513          	add	a0,a5,1892 # 8000e764 <.LC1>
8000dff0:	6c9020ef          	jal	80010eb8 <printf>

8000dff4 <.L3>:
    while(1)
    {
        if(g_shared_memory.core1_flag == 0)
8000dff4:	0117c7b7          	lui	a5,0x117c
8000dff8:	00078793          	mv	a5,a5
8000dffc:	43dc                	lw	a5,4(a5)
8000dffe:	fbfd                	bnez	a5,8000dff4 <.L3>
        {
            g_shared_memory.data_buffer[0] += 1;
8000e000:	0117c7b7          	lui	a5,0x117c
8000e004:	00078793          	mv	a5,a5
8000e008:	479c                	lw	a5,8(a5)
8000e00a:	00178713          	add	a4,a5,1 # 117c001 <g_shared_memory+0x1>
8000e00e:	0117c7b7          	lui	a5,0x117c
8000e012:	00078793          	mv	a5,a5
8000e016:	c798                	sw	a4,8(a5)
            if(g_shared_memory.data_buffer[0] == 10)
8000e018:	0117c7b7          	lui	a5,0x117c
8000e01c:	00078793          	mv	a5,a5
8000e020:	4798                	lw	a4,8(a5)
8000e022:	47a9                	li	a5,10
8000e024:	fcf718e3          	bne	a4,a5,8000dff4 <.L3>
            {
                g_shared_memory.core0_flag = 0;
8000e028:	0117c7b7          	lui	a5,0x117c
8000e02c:	00078793          	mv	a5,a5
8000e030:	0007a023          	sw	zero,0(a5) # 117c000 <g_shared_memory>
        if(g_shared_memory.core1_flag == 0)
8000e034:	b7c1                	j	8000dff4 <.L3>

Disassembly of section .text.libc.__SEGGER_RTL_SIGNAL_SIG_DFL:

8000e036 <__SEGGER_RTL_SIGNAL_SIG_DFL>:
8000e036:	8082                	ret

Disassembly of section .text.sysctl_release_cpu:

8000e522 <sysctl_release_cpu>:
 *
 * @param[in] ptr SYSCTL_Type base address
 * @param[in] cpu_index CPU index
 */
static inline void sysctl_release_cpu(SYSCTL_Type *ptr, uint8_t cpu_index)
{
8000e522:	1141                	add	sp,sp,-16
8000e524:	c62a                	sw	a0,12(sp)
8000e526:	87ae                	mv	a5,a1
8000e528:	00f105a3          	sb	a5,11(sp)
    ptr->CPU[cpu_index].LP &= ~SYSCTL_CPU_LP_HALT_MASK;
8000e52c:	00b14783          	lbu	a5,11(sp)
8000e530:	4732                	lw	a4,12(sp)
8000e532:	07a9                	add	a5,a5,10
8000e534:	07aa                	sll	a5,a5,0xa
8000e536:	97ba                	add	a5,a5,a4
8000e538:	4394                	lw	a3,0(a5)
8000e53a:	00b14783          	lbu	a5,11(sp)
8000e53e:	7741                	lui	a4,0xffff0
8000e540:	177d                	add	a4,a4,-1 # fffeffff <__APB_SRAM_segment_end__+0xbefdfff>
8000e542:	8f75                	and	a4,a4,a3
8000e544:	46b2                	lw	a3,12(sp)
8000e546:	07a9                	add	a5,a5,10
8000e548:	07aa                	sll	a5,a5,0xa
8000e54a:	97b6                	add	a5,a5,a3
8000e54c:	c398                	sw	a4,0(a5)
}
8000e54e:	0001                	nop
8000e550:	0141                	add	sp,sp,16
8000e552:	8082                	ret

Disassembly of section .text.sysctl_is_cpu_released:

8000e572 <sysctl_is_cpu_released>:
 * @param[in] cpu_index CPU index
 * @retval true CPU is released
 * @retval false CPU is on-hold
 */
static inline bool sysctl_is_cpu_released(SYSCTL_Type *ptr, uint8_t cpu_index)
{
8000e572:	1141                	add	sp,sp,-16
8000e574:	c62a                	sw	a0,12(sp)
8000e576:	87ae                	mv	a5,a1
8000e578:	00f105a3          	sb	a5,11(sp)
    return ((ptr->CPU[cpu_index].LP & SYSCTL_CPU_LP_HALT_MASK) == 0U);
8000e57c:	00b14783          	lbu	a5,11(sp)
8000e580:	4732                	lw	a4,12(sp)
8000e582:	07a9                	add	a5,a5,10
8000e584:	07aa                	sll	a5,a5,0xa
8000e586:	97ba                	add	a5,a5,a4
8000e588:	4398                	lw	a4,0(a5)
8000e58a:	67c1                	lui	a5,0x10
8000e58c:	8ff9                	and	a5,a5,a4
8000e58e:	0017b793          	seqz	a5,a5
8000e592:	0ff7f793          	zext.b	a5,a5
}
8000e596:	853e                	mv	a0,a5
8000e598:	0141                	add	sp,sp,16
8000e59a:	8082                	ret

Disassembly of section .text.multicore_release_cpu:

8000e5a6 <multicore_release_cpu>:
#include "multicore_common.h"

ATTR_PLACE_AT_NONCACHEABLE static sdp_dma_ctx_t s_dma_ctx;

void multicore_release_cpu(uint8_t cpu_id, uint32_t start_addr)
{
8000e5a6:	7139                	add	sp,sp,-64
8000e5a8:	de06                	sw	ra,60(sp)
8000e5aa:	87aa                	mv	a5,a0
8000e5ac:	c42e                	sw	a1,8(sp)
8000e5ae:	00f107a3          	sb	a5,15(sp)
    sdp_dma_ctx_t *p_sdp_ctx = (sdp_dma_ctx_t *) core_local_mem_to_sys_address(HPM_CORE0, (uint32_t) &s_dma_ctx);
8000e5b2:	40c007b7          	lui	a5,0x40c00
8000e5b6:	00078793          	mv	a5,a5
8000e5ba:	85be                	mv	a1,a5
8000e5bc:	4501                	li	a0,0
8000e5be:	18b020ef          	jal	80010f48 <core_local_mem_to_sys_address>
8000e5c2:	87aa                	mv	a5,a0
8000e5c4:	d63e                	sw	a5,44(sp)
    uint32_t sec_core_app_sys_addr = core_local_mem_to_sys_address(cpu_id, (uint32_t)start_addr);
8000e5c6:	00f14783          	lbu	a5,15(sp)
8000e5ca:	45a2                	lw	a1,8(sp)
8000e5cc:	853e                	mv	a0,a5
8000e5ce:	17b020ef          	jal	80010f48 <core_local_mem_to_sys_address>
8000e5d2:	d42a                	sw	a0,40(sp)
    uint32_t sec_core_img_sys_addr = core_local_mem_to_sys_address(0, (uint32_t)sec_core_img);
8000e5d4:	800037b7          	lui	a5,0x80003
8000e5d8:	14478793          	add	a5,a5,324 # 80003144 <sec_core_img>
8000e5dc:	85be                	mv	a1,a5
8000e5de:	4501                	li	a0,0
8000e5e0:	169020ef          	jal	80010f48 <core_local_mem_to_sys_address>
8000e5e4:	d22a                	sw	a0,36(sp)
    uint32_t aligned_start;
    uint32_t aligned_end;
    uint32_t aligned_size;

    if (!sysctl_is_cpu_released(HPM_SYSCTL, cpu_id)) {
8000e5e6:	00f14783          	lbu	a5,15(sp)
8000e5ea:	85be                	mv	a1,a5
8000e5ec:	f4000537          	lui	a0,0xf4000
8000e5f0:	3749                	jal	8000e572 <sysctl_is_cpu_released>
8000e5f2:	87aa                	mv	a5,a0
8000e5f4:	0017c793          	xor	a5,a5,1
8000e5f8:	0ff7f793          	zext.b	a5,a5
8000e5fc:	c3cd                	beqz	a5,8000e69e <.L20>
        printf("\nCopying secondary core image to destination memory: %#x\n", sec_core_img_sys_addr);
8000e5fe:	5592                	lw	a1,36(sp)
8000e600:	09818513          	add	a0,gp,152 # 8000df68 <.LC0>
8000e604:	0b5020ef          	jal	80010eb8 <printf>
        clock_add_to_group(clock_sdp, 0);
8000e608:	4581                	li	a1,0
8000e60a:	010e07b7          	lui	a5,0x10e0
8000e60e:	60078513          	add	a0,a5,1536 # 10e0600 <__thread_pointer$+0x5fe00>
8000e612:	257d                	jal	8000ecc0 <clock_add_to_group>
        rom_sdp_memcpy(p_sdp_ctx, (void *)sec_core_app_sys_addr, (void *)sec_core_img_sys_addr, sec_core_img_size);
8000e614:	5722                	lw	a4,40(sp)
8000e616:	5612                	lw	a2,36(sp)
8000e618:	800037b7          	lui	a5,0x80003
8000e61c:	1407a783          	lw	a5,320(a5) # 80003140 <sec_core_img_size>
8000e620:	86be                	mv	a3,a5
8000e622:	85ba                	mv	a1,a4
8000e624:	5532                	lw	a0,44(sp)
8000e626:	183020ef          	jal	80010fa8 <rom_sdp_memcpy>

8000e62a <.LBB18>:
#endif

/* get cache control register value */
ATTR_ALWAYS_INLINE static inline uint32_t l1c_get_control(void)
{
    return read_csr(CSR_MCACHE_CTL);
8000e62a:	7ca027f3          	csrr	a5,0x7ca
8000e62e:	ca3e                	sw	a5,20(sp)
8000e630:	47d2                	lw	a5,20(sp)

8000e632 <.LBE22>:
8000e632:	0001                	nop

8000e634 <.LBE20>:
    return l1c_get_control() & HPM_MCACHE_CTL_DC_EN_MASK;
}

ATTR_ALWAYS_INLINE static inline bool l1c_ic_is_enabled(void)
{
    return l1c_get_control() & HPM_MCACHE_CTL_IC_EN_MASK;
8000e634:	8b85                	and	a5,a5,1
8000e636:	00f037b3          	snez	a5,a5
8000e63a:	0ff7f793          	zext.b	a5,a5

8000e63e <.LBE18>:
        if (l1c_ic_is_enabled() || l1c_dc_is_enabled()) {
8000e63e:	ef81                	bnez	a5,8000e656 <.L16>

8000e640 <.LBB23>:
    return read_csr(CSR_MCACHE_CTL);
8000e640:	7ca027f3          	csrr	a5,0x7ca
8000e644:	c83e                	sw	a5,16(sp)
8000e646:	47c2                	lw	a5,16(sp)

8000e648 <.LBE27>:
8000e648:	0001                	nop

8000e64a <.LBE25>:
    return l1c_get_control() & HPM_MCACHE_CTL_DC_EN_MASK;
8000e64a:	8b89                	and	a5,a5,2
8000e64c:	00f037b3          	snez	a5,a5
8000e650:	0ff7f793          	zext.b	a5,a5

8000e654 <.LBE23>:
8000e654:	cb85                	beqz	a5,8000e684 <.L19>

8000e656 <.L16>:
            aligned_start = HPM_L1C_CACHELINE_ALIGN_DOWN(sec_core_img_sys_addr);
8000e656:	5792                	lw	a5,36(sp)
8000e658:	fc07f793          	and	a5,a5,-64
8000e65c:	d03e                	sw	a5,32(sp)
            aligned_end = HPM_L1C_CACHELINE_ALIGN_UP(sec_core_img_sys_addr + sec_core_img_size);
8000e65e:	800037b7          	lui	a5,0x80003
8000e662:	1407a703          	lw	a4,320(a5) # 80003140 <sec_core_img_size>
8000e666:	5792                	lw	a5,36(sp)
8000e668:	97ba                	add	a5,a5,a4
8000e66a:	03f78793          	add	a5,a5,63
8000e66e:	fc07f793          	and	a5,a5,-64
8000e672:	ce3e                	sw	a5,28(sp)
            aligned_size = aligned_end - aligned_start;
8000e674:	4772                	lw	a4,28(sp)
8000e676:	5782                	lw	a5,32(sp)
8000e678:	40f707b3          	sub	a5,a4,a5
8000e67c:	cc3e                	sw	a5,24(sp)
            l1c_dc_flush(aligned_start, aligned_size);
8000e67e:	45e2                	lw	a1,24(sp)
8000e680:	5502                	lw	a0,32(sp)
8000e682:	2785                	jal	8000ede2 <l1c_dc_flush>

8000e684 <.L19>:
        }

        sysctl_set_cpu_entry(HPM_SYSCTL, cpu_id, (uint32_t)start_addr);
8000e684:	00f14783          	lbu	a5,15(sp)
8000e688:	4622                	lw	a2,8(sp)
8000e68a:	85be                	mv	a1,a5
8000e68c:	f4000537          	lui	a0,0xf4000
8000e690:	22bd                	jal	8000e7fe <sysctl_set_cpu_entry>
        sysctl_release_cpu(HPM_SYSCTL, cpu_id);
8000e692:	00f14783          	lbu	a5,15(sp)
8000e696:	85be                	mv	a1,a5
8000e698:	f4000537          	lui	a0,0xf4000
8000e69c:	3559                	jal	8000e522 <sysctl_release_cpu>

8000e69e <.L20>:
    }
}
8000e69e:	0001                	nop
8000e6a0:	50f2                	lw	ra,60(sp)
8000e6a2:	6121                	add	sp,sp,64
8000e6a4:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_SIGNAL_SIG_IGN:

8000e6a6 <__SEGGER_RTL_SIGNAL_SIG_IGN>:
8000e6a6:	8082                	ret

Disassembly of section .text.syscall_handler:

8000e6aa <syscall_handler>:
__attribute__((weak)) void swi_isr(void)
{
}

__attribute__((weak)) void syscall_handler(long n, long a0, long a1, long a2, long a3)
{
8000e6aa:	1101                	add	sp,sp,-32
8000e6ac:	ce2a                	sw	a0,28(sp)
8000e6ae:	cc2e                	sw	a1,24(sp)
8000e6b0:	ca32                	sw	a2,20(sp)
8000e6b2:	c836                	sw	a3,16(sp)
8000e6b4:	c63a                	sw	a4,12(sp)
    (void) n;
    (void) a0;
    (void) a1;
    (void) a2;
    (void) a3;
}
8000e6b6:	0001                	nop
8000e6b8:	6105                	add	sp,sp,32
8000e6ba:	8082                	ret

Disassembly of section .text.system_init:

8000e6f6 <system_init>:
#endif
    __plic_set_feature(HPM_PLIC_BASE, plic_feature);
}

__attribute__((weak)) void system_init(void)
{
8000e6f6:	7179                	add	sp,sp,-48
8000e6f8:	d606                	sw	ra,44(sp)
8000e6fa:	47a1                	li	a5,8
8000e6fc:	c83e                	sw	a5,16(sp)

8000e6fe <.LBB16>:
 * @param[in] mask interrupt mask to be disabled
 * @retval current mstatus value before irq mask is disabled
 */
ATTR_ALWAYS_INLINE static inline uint32_t disable_global_irq(uint32_t mask)
{
    return read_clear_csr(CSR_MSTATUS, mask);
8000e6fe:	c602                	sw	zero,12(sp)
8000e700:	47c2                	lw	a5,16(sp)
8000e702:	3007b7f3          	csrrc	a5,mstatus,a5
8000e706:	c63e                	sw	a5,12(sp)
8000e708:	47b2                	lw	a5,12(sp)

8000e70a <.LBE18>:
8000e70a:	0001                	nop

8000e70c <.LBB19>:
 * @brief   Disable IRQ from interrupt controller
 *
 */
ATTR_ALWAYS_INLINE static inline void disable_irq_from_intc(void)
{
    clear_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
8000e70c:	6785                	lui	a5,0x1
8000e70e:	80078793          	add	a5,a5,-2048 # 800 <__ILM_segment_used_end__+0x3d2>
8000e712:	3047b073          	csrc	mie,a5
}
8000e716:	0001                	nop

8000e718 <.LBE19>:
    disable_global_irq(CSR_MSTATUS_MIE_MASK);
    disable_irq_from_intc();
    enable_plic_feature();
8000e718:	1b9020ef          	jal	800110d0 <enable_plic_feature>

8000e71c <.LBB21>:
    set_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
8000e71c:	6785                	lui	a5,0x1
8000e71e:	80078793          	add	a5,a5,-2048 # 800 <__ILM_segment_used_end__+0x3d2>
8000e722:	3047a073          	csrs	mie,a5
}
8000e726:	0001                	nop
8000e728:	47a1                	li	a5,8
8000e72a:	ca3e                	sw	a5,20(sp)

8000e72c <.LBB23>:
    set_csr(CSR_MSTATUS, mask);
8000e72c:	47d2                	lw	a5,20(sp)
8000e72e:	3007a073          	csrs	mstatus,a5
}
8000e732:	0001                	nop

8000e734 <.LBB25>:
#if !CONFIG_DISABLE_GLOBAL_IRQ_ON_STARTUP
    enable_global_irq(CSR_MSTATUS_MIE_MASK);
#endif

#ifndef CONFIG_NOT_ENALBE_ACCESS_TO_CYCLE_CSR
    uint32_t mcounteren = read_csr(CSR_MCOUNTEREN);
8000e734:	306027f3          	csrr	a5,mcounteren
8000e738:	ce3e                	sw	a5,28(sp)
8000e73a:	47f2                	lw	a5,28(sp)

8000e73c <.LBE25>:
8000e73c:	cc3e                	sw	a5,24(sp)
    write_csr(CSR_MCOUNTEREN, mcounteren | 1); /* Enable MCYCLE */
8000e73e:	47e2                	lw	a5,24(sp)
8000e740:	0017e793          	or	a5,a5,1
8000e744:	30679073          	csrw	mcounteren,a5
#endif

#if defined(CONFIG_ENABLE_BPOR_RETENTION) && CONFIG_ENABLE_BPOR_RETENTION
    bpor_enable_reg_value_retention(HPM_BPOR);
#endif
}
8000e748:	0001                	nop
8000e74a:	50b2                	lw	ra,44(sp)
8000e74c:	6145                	add	sp,sp,48
8000e74e:	8082                	ret

Disassembly of section .text.sysctl_resource_target_is_busy:

8000e772 <sysctl_resource_target_is_busy>:
 * @param[in] ptr SYSCTL_Type base address
 * @param[in] resource target resource index
 * @return true if target resource is busy
 */
static inline bool sysctl_resource_target_is_busy(SYSCTL_Type *ptr, sysctl_resource_t resource)
{
8000e772:	1141                	add	sp,sp,-16
8000e774:	c62a                	sw	a0,12(sp)
8000e776:	87ae                	mv	a5,a1
8000e778:	00f11523          	sh	a5,10(sp)
    return ptr->RESOURCE[resource] & SYSCTL_RESOURCE_LOC_BUSY_MASK;
8000e77c:	00a15783          	lhu	a5,10(sp)
8000e780:	4732                	lw	a4,12(sp)
8000e782:	078a                	sll	a5,a5,0x2
8000e784:	97ba                	add	a5,a5,a4
8000e786:	4398                	lw	a4,0(a5)
8000e788:	400007b7          	lui	a5,0x40000
8000e78c:	8ff9                	and	a5,a5,a4
8000e78e:	00f037b3          	snez	a5,a5
8000e792:	0ff7f793          	zext.b	a5,a5
}
8000e796:	853e                	mv	a0,a5
8000e798:	0141                	add	sp,sp,16
8000e79a:	8082                	ret

Disassembly of section .text.sysctl_clock_target_is_busy:

8000e79e <sysctl_clock_target_is_busy>:
 * @param[in] clock target clock
 * @return true if target clock is busy
 */
static inline bool sysctl_clock_target_is_busy(SYSCTL_Type *ptr,
                                               clock_node_t clock)
{
8000e79e:	1141                	add	sp,sp,-16
8000e7a0:	c62a                	sw	a0,12(sp)
8000e7a2:	87ae                	mv	a5,a1
8000e7a4:	00f105a3          	sb	a5,11(sp)
    return ptr->CLOCK[clock] & SYSCTL_CLOCK_LOC_BUSY_MASK;
8000e7a8:	00b14783          	lbu	a5,11(sp)
8000e7ac:	4732                	lw	a4,12(sp)
8000e7ae:	60078793          	add	a5,a5,1536 # 40000600 <__SDRAM_segment_start__+0x600>
8000e7b2:	078a                	sll	a5,a5,0x2
8000e7b4:	97ba                	add	a5,a5,a4
8000e7b6:	4398                	lw	a4,0(a5)
8000e7b8:	400007b7          	lui	a5,0x40000
8000e7bc:	8ff9                	and	a5,a5,a4
8000e7be:	00f037b3          	snez	a5,a5
8000e7c2:	0ff7f793          	zext.b	a5,a5
}
8000e7c6:	853e                	mv	a0,a5
8000e7c8:	0141                	add	sp,sp,16
8000e7ca:	8082                	ret

Disassembly of section .text.sysctl_set_cpu_entry:

8000e7fe <sysctl_set_cpu_entry>:
    }
    return frequency;
}

hpm_stat_t sysctl_set_cpu_entry(SYSCTL_Type *ptr, uint8_t cpu, uint32_t entry)
{
8000e7fe:	1101                	add	sp,sp,-32
8000e800:	ce06                	sw	ra,28(sp)
8000e802:	c62a                	sw	a0,12(sp)
8000e804:	87ae                	mv	a5,a1
8000e806:	c232                	sw	a2,4(sp)
8000e808:	00f105a3          	sb	a5,11(sp)
    if (!sysctl_valid_cpu_index(cpu)) {
8000e80c:	00b14783          	lbu	a5,11(sp)
8000e810:	853e                	mv	a0,a5
8000e812:	0eb020ef          	jal	800110fc <sysctl_valid_cpu_index>
8000e816:	87aa                	mv	a5,a0
8000e818:	0017c793          	xor	a5,a5,1
8000e81c:	0ff7f793          	zext.b	a5,a5
8000e820:	c399                	beqz	a5,8000e826 <.L53>
        return status_invalid_argument;
8000e822:	4789                	li	a5,2
8000e824:	a081                	j	8000e864 <.L54>

8000e826 <.L53>:
    }
    ptr->CPU[cpu].GPR[0] = entry;
8000e826:	00b14783          	lbu	a5,11(sp)
8000e82a:	4732                	lw	a4,12(sp)
8000e82c:	07a9                	add	a5,a5,10 # 4000000a <__SDRAM_segment_start__+0xa>
8000e82e:	07aa                	sll	a5,a5,0xa
8000e830:	97ba                	add	a5,a5,a4
8000e832:	4712                	lw	a4,4(sp)
8000e834:	c798                	sw	a4,8(a5)
    ptr->CPU[cpu].GPR[1] = SYSCTL_CPU_RELEASE_KEY(cpu);
8000e836:	00b14783          	lbu	a5,11(sp)
8000e83a:	01879713          	sll	a4,a5,0x18
8000e83e:	010007b7          	lui	a5,0x1000
8000e842:	00f776b3          	and	a3,a4,a5
8000e846:	00b14783          	lbu	a5,11(sp)
8000e84a:	c0bef737          	lui	a4,0xc0bef
8000e84e:	1a970713          	add	a4,a4,425 # c0bef1a9 <__FLASH_segment_end__+0x403ef1a9>
8000e852:	8f55                	or	a4,a4,a3
8000e854:	46b2                	lw	a3,12(sp)
8000e856:	07aa                	sll	a5,a5,0xa
8000e858:	97b6                	add	a5,a5,a3
8000e85a:	668d                	lui	a3,0x3
8000e85c:	97b6                	add	a5,a5,a3
8000e85e:	80e7a623          	sw	a4,-2036(a5) # fff80c <__SDRAM_segment_size__+0x3ff80c>
    return status_success;
8000e862:	4781                	li	a5,0

8000e864 <.L54>:
}
8000e864:	853e                	mv	a0,a5
8000e866:	40f2                	lw	ra,28(sp)
8000e868:	6105                	add	sp,sp,32
8000e86a:	8082                	ret

Disassembly of section .text.sysctl_config_clock:

8000e88a <sysctl_config_clock>:
    return status_success;
}

hpm_stat_t sysctl_config_clock(SYSCTL_Type *ptr, clock_node_t node,
                                clock_source_t source, uint32_t divide_by)
{
8000e88a:	1101                	add	sp,sp,-32
8000e88c:	ce06                	sw	ra,28(sp)
8000e88e:	c62a                	sw	a0,12(sp)
8000e890:	87ae                	mv	a5,a1
8000e892:	8732                	mv	a4,a2
8000e894:	c236                	sw	a3,4(sp)
8000e896:	00f105a3          	sb	a5,11(sp)
8000e89a:	87ba                	mv	a5,a4
8000e89c:	00f10523          	sb	a5,10(sp)
    if (node >= clock_node_adc_i2s_start) {
8000e8a0:	00b14703          	lbu	a4,11(sp)
8000e8a4:	04200793          	li	a5,66
8000e8a8:	00e7f463          	bgeu	a5,a4,8000e8b0 <.L114>
        return status_invalid_argument;
8000e8ac:	4789                	li	a5,2
8000e8ae:	a89d                	j	8000e924 <.L115>

8000e8b0 <.L114>:
    }

    if (source >= clock_source_general_source_end) {
8000e8b0:	00a14703          	lbu	a4,10(sp)
8000e8b4:	479d                	li	a5,7
8000e8b6:	00e7f463          	bgeu	a5,a4,8000e8be <.L116>
        return status_invalid_argument;
8000e8ba:	4789                	li	a5,2
8000e8bc:	a0a5                	j	8000e924 <.L115>

8000e8be <.L116>:
    }
    ptr->CLOCK[node] = (ptr->CLOCK[node] &
8000e8be:	00b14783          	lbu	a5,11(sp)
8000e8c2:	4732                	lw	a4,12(sp)
8000e8c4:	60078793          	add	a5,a5,1536
8000e8c8:	078a                	sll	a5,a5,0x2
8000e8ca:	97ba                	add	a5,a5,a4
8000e8cc:	4398                	lw	a4,0(a5)
8000e8ce:	77fd                	lui	a5,0xfffff
8000e8d0:	00f776b3          	and	a3,a4,a5
            ~(SYSCTL_CLOCK_MUX_MASK | SYSCTL_CLOCK_DIV_MASK))
            | (SYSCTL_CLOCK_MUX_SET(source) | SYSCTL_CLOCK_DIV_SET(divide_by - 1));
8000e8d4:	00a14783          	lbu	a5,10(sp)
8000e8d8:	00879713          	sll	a4,a5,0x8
8000e8dc:	6785                	lui	a5,0x1
8000e8de:	f0078793          	add	a5,a5,-256 # f00 <__NOR_CFG_OPTION_segment_size__+0x300>
8000e8e2:	8f7d                	and	a4,a4,a5
8000e8e4:	4792                	lw	a5,4(sp)
8000e8e6:	17fd                	add	a5,a5,-1
8000e8e8:	0ff7f793          	zext.b	a5,a5
8000e8ec:	8f5d                	or	a4,a4,a5
    ptr->CLOCK[node] = (ptr->CLOCK[node] &
8000e8ee:	00b14783          	lbu	a5,11(sp)
            | (SYSCTL_CLOCK_MUX_SET(source) | SYSCTL_CLOCK_DIV_SET(divide_by - 1));
8000e8f2:	8f55                	or	a4,a4,a3
    ptr->CLOCK[node] = (ptr->CLOCK[node] &
8000e8f4:	46b2                	lw	a3,12(sp)
8000e8f6:	60078793          	add	a5,a5,1536
8000e8fa:	078a                	sll	a5,a5,0x2
8000e8fc:	97b6                	add	a5,a5,a3
8000e8fe:	c398                	sw	a4,0(a5)
    while (sysctl_clock_target_is_busy(ptr, node)) {
8000e900:	0001                	nop

8000e902 <.L117>:
8000e902:	00b14783          	lbu	a5,11(sp)
8000e906:	85be                	mv	a1,a5
8000e908:	4532                	lw	a0,12(sp)
8000e90a:	3d51                	jal	8000e79e <sysctl_clock_target_is_busy>
8000e90c:	87aa                	mv	a5,a0
8000e90e:	fbf5                	bnez	a5,8000e902 <.L117>
    }

    if ((node == clock_node_cpu0) || (node == clock_node_cpu1)) {
8000e910:	00b14783          	lbu	a5,11(sp)
8000e914:	c791                	beqz	a5,8000e920 <.L118>
8000e916:	00b14703          	lbu	a4,11(sp)
8000e91a:	4789                	li	a5,2
8000e91c:	00f71363          	bne	a4,a5,8000e922 <.L119>

8000e920 <.L118>:
        clock_update_core_clock();
8000e920:	2ee9                	jal	8000ecfa <clock_update_core_clock>

8000e922 <.L119>:
    }
    return status_success;
8000e922:	4781                	li	a5,0

8000e924 <.L115>:
}
8000e924:	853e                	mv	a0,a5
8000e926:	40f2                	lw	ra,28(sp)
8000e928:	6105                	add	sp,sp,32
8000e92a:	8082                	ret

Disassembly of section .text.pllctl_get_div:

8000e93a <pllctl_get_div>:
 * @param [in] pll Index of the PLL to query
 * @param [in] div_index Divider index (0: DIV0, 1: DIV1)
 * @return Current divider value (1-based) or error status
 */
static inline hpm_stat_t pllctl_get_div(PLLCTL_Type *ptr, uint8_t pll, uint8_t div_index)
{
8000e93a:	1141                	add	sp,sp,-16
8000e93c:	c62a                	sw	a0,12(sp)
8000e93e:	87ae                	mv	a5,a1
8000e940:	8732                	mv	a4,a2
8000e942:	00f105a3          	sb	a5,11(sp)
8000e946:	87ba                	mv	a5,a4
8000e948:	00f10523          	sb	a5,10(sp)
    if ((pll > (PLLCTL_SOC_PLL_MAX_COUNT - 1))
8000e94c:	00b14703          	lbu	a4,11(sp)
8000e950:	4791                	li	a5,4
8000e952:	00e7ec63          	bltu	a5,a4,8000e96a <.L6>
            || !(PLLCTL_SOC_PLL_HAS_DIV0(pll))) {
8000e956:	00b14703          	lbu	a4,11(sp)
8000e95a:	4785                	li	a5,1
8000e95c:	00f70963          	beq	a4,a5,8000e96e <.L7>
8000e960:	00b14703          	lbu	a4,11(sp)
8000e964:	4789                	li	a5,2
8000e966:	00f70463          	beq	a4,a5,8000e96e <.L7>

8000e96a <.L6>:
        return status_invalid_argument;
8000e96a:	4789                	li	a5,2
8000e96c:	a80d                	j	8000e99e <.L8>

8000e96e <.L7>:
    }
    if (div_index) {
8000e96e:	00a14783          	lbu	a5,10(sp)
8000e972:	cf81                	beqz	a5,8000e98a <.L9>
        return PLLCTL_PLL_DIV0_DIV_GET(ptr->PLL[pll].DIV1) + 1;
8000e974:	00b14783          	lbu	a5,11(sp)
8000e978:	4732                	lw	a4,12(sp)
8000e97a:	079e                	sll	a5,a5,0x7
8000e97c:	97ba                	add	a5,a5,a4
8000e97e:	0c47a783          	lw	a5,196(a5)
8000e982:	0ff7f793          	zext.b	a5,a5
8000e986:	0785                	add	a5,a5,1
8000e988:	a819                	j	8000e99e <.L8>

8000e98a <.L9>:
    } else {
        return PLLCTL_PLL_DIV0_DIV_GET(ptr->PLL[pll].DIV0) + 1;
8000e98a:	00b14783          	lbu	a5,11(sp)
8000e98e:	4732                	lw	a4,12(sp)
8000e990:	079e                	sll	a5,a5,0x7
8000e992:	97ba                	add	a5,a5,a4
8000e994:	0c07a783          	lw	a5,192(a5)
8000e998:	0ff7f793          	zext.b	a5,a5
8000e99c:	0785                	add	a5,a5,1

8000e99e <.L8>:
    }
}
8000e99e:	853e                	mv	a0,a5
8000e9a0:	0141                	add	sp,sp,16
8000e9a2:	8082                	ret

Disassembly of section .text.clock_get_frequency:

8000e9ae <clock_get_frequency>:

/***********************************************************************************************************************
 * Codes
 **********************************************************************************************************************/
uint32_t clock_get_frequency(clock_name_t clock_name)
{
8000e9ae:	7179                	add	sp,sp,-48
8000e9b0:	d606                	sw	ra,44(sp)
8000e9b2:	c62a                	sw	a0,12(sp)
    uint32_t clk_freq = 0UL;
8000e9b4:	ce02                	sw	zero,28(sp)
    uint32_t clk_src_type = GET_CLK_SRC_GROUP_FROM_NAME(clock_name);
8000e9b6:	47b2                	lw	a5,12(sp)
8000e9b8:	83a1                	srl	a5,a5,0x8
8000e9ba:	0ff7f793          	zext.b	a5,a5
8000e9be:	cc3e                	sw	a5,24(sp)
    uint32_t node_or_instance = GET_CLK_NODE_FROM_NAME(clock_name);
8000e9c0:	47b2                	lw	a5,12(sp)
8000e9c2:	0ff7f793          	zext.b	a5,a5
8000e9c6:	ca3e                	sw	a5,20(sp)
    switch (clk_src_type) {
8000e9c8:	4762                	lw	a4,24(sp)
8000e9ca:	47b1                	li	a5,12
8000e9cc:	08e7ec63          	bltu	a5,a4,8000ea64 <.L27>
8000e9d0:	47e2                	lw	a5,24(sp)
8000e9d2:	00279713          	sll	a4,a5,0x2
8000e9d6:	82c18793          	add	a5,gp,-2004 # 8000d6fc <.L29>
8000e9da:	97ba                	add	a5,a5,a4
8000e9dc:	439c                	lw	a5,0(a5)
8000e9de:	8782                	jr	a5

8000e9e0 <.L41>:
    case CLK_SRC_GROUP_COMMON:
        clk_freq = get_frequency_for_ip_in_common_group((clock_node_t) node_or_instance);
8000e9e0:	47d2                	lw	a5,20(sp)
8000e9e2:	0ff7f793          	zext.b	a5,a5
8000e9e6:	853e                	mv	a0,a5
8000e9e8:	2859                	jal	8000ea7e <get_frequency_for_ip_in_common_group>
8000e9ea:	ce2a                	sw	a0,28(sp)
        break;
8000e9ec:	a8b5                	j	8000ea68 <.L42>

8000e9ee <.L40>:
    case CLK_SRC_GROUP_ADC:
        clk_freq = get_frequency_for_i2s_or_adc(CLK_SRC_GROUP_ADC, node_or_instance);
8000e9ee:	45d2                	lw	a1,20(sp)
8000e9f0:	4505                	li	a0,1
8000e9f2:	153020ef          	jal	80011344 <get_frequency_for_i2s_or_adc>
8000e9f6:	ce2a                	sw	a0,28(sp)
        break;
8000e9f8:	a885                	j	8000ea68 <.L42>

8000e9fa <.L39>:
    case CLK_SRC_GROUP_I2S:
        clk_freq = get_frequency_for_i2s_or_adc(CLK_SRC_GROUP_I2S, node_or_instance);
8000e9fa:	45d2                	lw	a1,20(sp)
8000e9fc:	4509                	li	a0,2
8000e9fe:	147020ef          	jal	80011344 <get_frequency_for_i2s_or_adc>
8000ea02:	ce2a                	sw	a0,28(sp)
        break;
8000ea04:	a095                	j	8000ea68 <.L42>

8000ea06 <.L38>:
    case CLK_SRC_GROUP_WDG:
        clk_freq = get_frequency_for_wdg(node_or_instance);
8000ea06:	4552                	lw	a0,20(sp)
8000ea08:	211020ef          	jal	80011418 <get_frequency_for_wdg>
8000ea0c:	ce2a                	sw	a0,28(sp)
        break;
8000ea0e:	a8a9                	j	8000ea68 <.L42>

8000ea10 <.L28>:
    case CLK_SRC_GROUP_PWDG:
        clk_freq = get_frequency_for_pwdg();
8000ea10:	239020ef          	jal	80011448 <get_frequency_for_pwdg>
8000ea14:	ce2a                	sw	a0,28(sp)
        break;
8000ea16:	a889                	j	8000ea68 <.L42>

8000ea18 <.L37>:
    case CLK_SRC_GROUP_PMIC:
        clk_freq = FREQ_PRESET1_OSC0_CLK0;
8000ea18:	016e37b7          	lui	a5,0x16e3
8000ea1c:	60078793          	add	a5,a5,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
8000ea20:	ce3e                	sw	a5,28(sp)
        break;
8000ea22:	a099                	j	8000ea68 <.L42>

8000ea24 <.L36>:
    case CLK_SRC_GROUP_AHB:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_ahb0);
8000ea24:	451d                	li	a0,7
8000ea26:	28a1                	jal	8000ea7e <get_frequency_for_ip_in_common_group>
8000ea28:	ce2a                	sw	a0,28(sp)
        break;
8000ea2a:	a83d                	j	8000ea68 <.L42>

8000ea2c <.L35>:
    case CLK_SRC_GROUP_AXI0:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi0);
8000ea2c:	4511                	li	a0,4
8000ea2e:	2881                	jal	8000ea7e <get_frequency_for_ip_in_common_group>
8000ea30:	ce2a                	sw	a0,28(sp)
        break;
8000ea32:	a81d                	j	8000ea68 <.L42>

8000ea34 <.L34>:
    case CLK_SRC_GROUP_AXI1:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi1);
8000ea34:	4515                	li	a0,5
8000ea36:	20a1                	jal	8000ea7e <get_frequency_for_ip_in_common_group>
8000ea38:	ce2a                	sw	a0,28(sp)
        break;
8000ea3a:	a03d                	j	8000ea68 <.L42>

8000ea3c <.L33>:
    case CLK_SRC_GROUP_AXI2:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi2);
8000ea3c:	4519                	li	a0,6
8000ea3e:	2081                	jal	8000ea7e <get_frequency_for_ip_in_common_group>
8000ea40:	ce2a                	sw	a0,28(sp)
        break;
8000ea42:	a01d                	j	8000ea68 <.L42>

8000ea44 <.L32>:
    case CLK_SRC_GROUP_CPU0:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_cpu0);
8000ea44:	4501                	li	a0,0
8000ea46:	2825                	jal	8000ea7e <get_frequency_for_ip_in_common_group>
8000ea48:	ce2a                	sw	a0,28(sp)
        break;
8000ea4a:	a839                	j	8000ea68 <.L42>

8000ea4c <.L31>:
    case CLK_SRC_GROUP_CPU1:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_cpu1);
8000ea4c:	4509                	li	a0,2
8000ea4e:	2805                	jal	8000ea7e <get_frequency_for_ip_in_common_group>
8000ea50:	ce2a                	sw	a0,28(sp)
        break;
8000ea52:	a819                	j	8000ea68 <.L42>

8000ea54 <.L30>:
    case CLK_SRC_GROUP_SRC:
        clk_freq = get_frequency_for_source((clock_source_t) node_or_instance);
8000ea54:	47d2                	lw	a5,20(sp)
8000ea56:	0ff7f793          	zext.b	a5,a5
8000ea5a:	853e                	mv	a0,a5
8000ea5c:	7ec020ef          	jal	80011248 <get_frequency_for_source>
8000ea60:	ce2a                	sw	a0,28(sp)
        break;
8000ea62:	a019                	j	8000ea68 <.L42>

8000ea64 <.L27>:
    default:
        clk_freq = 0UL;
8000ea64:	ce02                	sw	zero,28(sp)
        break;
8000ea66:	0001                	nop

8000ea68 <.L42>:
    }
    return clk_freq;
8000ea68:	47f2                	lw	a5,28(sp)
}
8000ea6a:	853e                	mv	a0,a5
8000ea6c:	50b2                	lw	ra,44(sp)
8000ea6e:	6145                	add	sp,sp,48
8000ea70:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_SIGNAL_SIG_ERR:

8000ea72 <__SEGGER_RTL_SIGNAL_SIG_ERR>:
8000ea72:	8082                	ret

Disassembly of section .text.get_frequency_for_ip_in_common_group:

8000ea7e <get_frequency_for_ip_in_common_group>:

    return clk_freq;
}

static uint32_t get_frequency_for_ip_in_common_group(clock_node_t node)
{
8000ea7e:	7139                	add	sp,sp,-64
8000ea80:	de06                	sw	ra,60(sp)
8000ea82:	87aa                	mv	a5,a0
8000ea84:	00f107a3          	sb	a5,15(sp)
    uint32_t clk_freq = 0UL;
8000ea88:	d602                	sw	zero,44(sp)
    uint32_t node_or_instance = GET_CLK_NODE_FROM_NAME(node);
8000ea8a:	00f14783          	lbu	a5,15(sp)
8000ea8e:	d43e                	sw	a5,40(sp)

    if (node_or_instance < clock_node_end) {
8000ea90:	5722                	lw	a4,40(sp)
8000ea92:	04a00793          	li	a5,74
8000ea96:	04e7e663          	bltu	a5,a4,8000eae2 <.L58>

8000ea9a <.LBB6>:
        uint32_t clk_node = (uint32_t) node_or_instance;
8000ea9a:	57a2                	lw	a5,40(sp)
8000ea9c:	d23e                	sw	a5,36(sp)

        uint32_t clk_div = 1UL + SYSCTL_CLOCK_DIV_GET(HPM_SYSCTL->CLOCK[clk_node]);
8000ea9e:	f4000737          	lui	a4,0xf4000
8000eaa2:	5792                	lw	a5,36(sp)
8000eaa4:	60078793          	add	a5,a5,1536
8000eaa8:	078a                	sll	a5,a5,0x2
8000eaaa:	97ba                	add	a5,a5,a4
8000eaac:	439c                	lw	a5,0(a5)
8000eaae:	0ff7f793          	zext.b	a5,a5
8000eab2:	0785                	add	a5,a5,1
8000eab4:	d03e                	sw	a5,32(sp)
        clock_source_t clk_mux = (clock_source_t) SYSCTL_CLOCK_MUX_GET(HPM_SYSCTL->CLOCK[clk_node]);
8000eab6:	f4000737          	lui	a4,0xf4000
8000eaba:	5792                	lw	a5,36(sp)
8000eabc:	60078793          	add	a5,a5,1536
8000eac0:	078a                	sll	a5,a5,0x2
8000eac2:	97ba                	add	a5,a5,a4
8000eac4:	439c                	lw	a5,0(a5)
8000eac6:	83a1                	srl	a5,a5,0x8
8000eac8:	8bbd                	and	a5,a5,15
8000eaca:	00f10fa3          	sb	a5,31(sp)
        clk_freq = get_frequency_for_source(clk_mux) / clk_div;
8000eace:	01f14783          	lbu	a5,31(sp)
8000ead2:	853e                	mv	a0,a5
8000ead4:	774020ef          	jal	80011248 <get_frequency_for_source>
8000ead8:	872a                	mv	a4,a0
8000eada:	5782                	lw	a5,32(sp)
8000eadc:	02f757b3          	divu	a5,a4,a5
8000eae0:	d63e                	sw	a5,44(sp)

8000eae2 <.L58>:
    }
    return clk_freq;
8000eae2:	57b2                	lw	a5,44(sp)
}
8000eae4:	853e                	mv	a0,a5
8000eae6:	50f2                	lw	ra,60(sp)
8000eae8:	6121                	add	sp,sp,64
8000eaea:	8082                	ret

Disassembly of section .text.clock_set_source_divider:

8000ebe8 <clock_set_source_divider>:
    }
    return status_success;
}

hpm_stat_t clock_set_source_divider(clock_name_t clock_name, clk_src_t src, uint32_t div)
{
8000ebe8:	7179                	add	sp,sp,-48
8000ebea:	d606                	sw	ra,44(sp)
8000ebec:	c62a                	sw	a0,12(sp)
8000ebee:	87ae                	mv	a5,a1
8000ebf0:	c232                	sw	a2,4(sp)
8000ebf2:	00f105a3          	sb	a5,11(sp)
    hpm_stat_t status = status_success;
8000ebf6:	ce02                	sw	zero,28(sp)
    uint32_t clk_src_type = GET_CLK_SRC_GROUP_FROM_NAME(clock_name);
8000ebf8:	47b2                	lw	a5,12(sp)
8000ebfa:	83a1                	srl	a5,a5,0x8
8000ebfc:	0ff7f793          	zext.b	a5,a5
8000ec00:	cc3e                	sw	a5,24(sp)
    uint32_t node_or_instance = GET_CLK_NODE_FROM_NAME(clock_name);
8000ec02:	47b2                	lw	a5,12(sp)
8000ec04:	0ff7f793          	zext.b	a5,a5
8000ec08:	ca3e                	sw	a5,20(sp)
    switch (clk_src_type) {
8000ec0a:	4762                	lw	a4,24(sp)
8000ec0c:	47b1                	li	a5,12
8000ec0e:	08e7ef63          	bltu	a5,a4,8000ecac <.L150>
8000ec12:	47e2                	lw	a5,24(sp)
8000ec14:	00279713          	sll	a4,a5,0x2
8000ec18:	88018793          	add	a5,gp,-1920 # 8000d750 <.L152>
8000ec1c:	97ba                	add	a5,a5,a4
8000ec1e:	439c                	lw	a5,0(a5)
8000ec20:	8782                	jr	a5

8000ec22 <.L160>:
    case CLK_SRC_GROUP_COMMON:
        if ((div < 1U) || (div > 256U)) {
8000ec22:	4792                	lw	a5,4(sp)
8000ec24:	c791                	beqz	a5,8000ec30 <.L161>
8000ec26:	4712                	lw	a4,4(sp)
8000ec28:	10000793          	li	a5,256
8000ec2c:	00e7f763          	bgeu	a5,a4,8000ec3a <.L162>

8000ec30 <.L161>:
            status = status_clk_div_invalid;
8000ec30:	6795                	lui	a5,0x5
8000ec32:	5f078793          	add	a5,a5,1520 # 55f0 <__DLM_segment_used_size__+0x15f0>
8000ec36:	ce3e                	sw	a5,28(sp)
        } else {
            clock_source_t clk_src = GET_CLOCK_SOURCE_FROM_CLK_SRC(src);
            sysctl_config_clock(HPM_SYSCTL, (clock_node_t) node_or_instance, clk_src, div);
        }
        break;
8000ec38:	a8bd                	j	8000ecb6 <.L164>

8000ec3a <.L162>:
            clock_source_t clk_src = GET_CLOCK_SOURCE_FROM_CLK_SRC(src);
8000ec3a:	00b14783          	lbu	a5,11(sp)
8000ec3e:	8bbd                	and	a5,a5,15
8000ec40:	00f109a3          	sb	a5,19(sp)
            sysctl_config_clock(HPM_SYSCTL, (clock_node_t) node_or_instance, clk_src, div);
8000ec44:	47d2                	lw	a5,20(sp)
8000ec46:	0ff7f793          	zext.b	a5,a5
8000ec4a:	01314703          	lbu	a4,19(sp)
8000ec4e:	4692                	lw	a3,4(sp)
8000ec50:	863a                	mv	a2,a4
8000ec52:	85be                	mv	a1,a5
8000ec54:	f4000537          	lui	a0,0xf4000
8000ec58:	390d                	jal	8000e88a <sysctl_config_clock>

8000ec5a <.LBE15>:
        break;
8000ec5a:	a8b1                	j	8000ecb6 <.L164>

8000ec5c <.L151>:
    case CLK_SRC_GROUP_ADC:
    case CLK_SRC_GROUP_I2S:
    case CLK_SRC_GROUP_WDG:
    case CLK_SRC_GROUP_PWDG:
    case CLK_SRC_GROUP_SRC:
        status = status_clk_operation_unsupported;
8000ec5c:	6795                	lui	a5,0x5
8000ec5e:	5f378793          	add	a5,a5,1523 # 55f3 <__DLM_segment_used_size__+0x15f3>
8000ec62:	ce3e                	sw	a5,28(sp)
        break;
8000ec64:	a889                	j	8000ecb6 <.L164>

8000ec66 <.L159>:
    case CLK_SRC_GROUP_PMIC:
        status = status_clk_fixed;
8000ec66:	6795                	lui	a5,0x5
8000ec68:	5fa78793          	add	a5,a5,1530 # 55fa <__DLM_segment_used_size__+0x15fa>
8000ec6c:	ce3e                	sw	a5,28(sp)
        break;
8000ec6e:	a0a1                	j	8000ecb6 <.L164>

8000ec70 <.L158>:
    case CLK_SRC_GROUP_AHB:
        status = status_clk_shared_ahb;
8000ec70:	6795                	lui	a5,0x5
8000ec72:	5f478793          	add	a5,a5,1524 # 55f4 <__DLM_segment_used_size__+0x15f4>
8000ec76:	ce3e                	sw	a5,28(sp)
        break;
8000ec78:	a83d                	j	8000ecb6 <.L164>

8000ec7a <.L157>:
    case CLK_SRC_GROUP_AXI0:
        status = status_clk_shared_axi0;
8000ec7a:	6795                	lui	a5,0x5
8000ec7c:	5f578793          	add	a5,a5,1525 # 55f5 <__DLM_segment_used_size__+0x15f5>
8000ec80:	ce3e                	sw	a5,28(sp)
        break;
8000ec82:	a815                	j	8000ecb6 <.L164>

8000ec84 <.L156>:
    case CLK_SRC_GROUP_AXI1:
        status = status_clk_shared_axi1;
8000ec84:	6795                	lui	a5,0x5
8000ec86:	5f678793          	add	a5,a5,1526 # 55f6 <__DLM_segment_used_size__+0x15f6>
8000ec8a:	ce3e                	sw	a5,28(sp)
        break;
8000ec8c:	a02d                	j	8000ecb6 <.L164>

8000ec8e <.L155>:
    case CLK_SRC_GROUP_AXI2:
        status = status_clk_shared_axi2;
8000ec8e:	6795                	lui	a5,0x5
8000ec90:	5f778793          	add	a5,a5,1527 # 55f7 <__DLM_segment_used_size__+0x15f7>
8000ec94:	ce3e                	sw	a5,28(sp)
        break;
8000ec96:	a005                	j	8000ecb6 <.L164>

8000ec98 <.L154>:
    case CLK_SRC_GROUP_CPU0:
        status = status_clk_shared_cpu0;
8000ec98:	6795                	lui	a5,0x5
8000ec9a:	5f878793          	add	a5,a5,1528 # 55f8 <__DLM_segment_used_size__+0x15f8>
8000ec9e:	ce3e                	sw	a5,28(sp)
        break;
8000eca0:	a819                	j	8000ecb6 <.L164>

8000eca2 <.L153>:
    case CLK_SRC_GROUP_CPU1:
        status = status_clk_shared_cpu1;
8000eca2:	6795                	lui	a5,0x5
8000eca4:	5f978793          	add	a5,a5,1529 # 55f9 <__DLM_segment_used_size__+0x15f9>
8000eca8:	ce3e                	sw	a5,28(sp)
        break;
8000ecaa:	a031                	j	8000ecb6 <.L164>

8000ecac <.L150>:
    default:
        status = status_clk_src_invalid;
8000ecac:	6795                	lui	a5,0x5
8000ecae:	5f178793          	add	a5,a5,1521 # 55f1 <__DLM_segment_used_size__+0x15f1>
8000ecb2:	ce3e                	sw	a5,28(sp)
        break;
8000ecb4:	0001                	nop

8000ecb6 <.L164>:
    }

    return status;
8000ecb6:	47f2                	lw	a5,28(sp)
}
8000ecb8:	853e                	mv	a0,a5
8000ecba:	50b2                	lw	ra,44(sp)
8000ecbc:	6145                	add	sp,sp,48
8000ecbe:	8082                	ret

Disassembly of section .text.clock_add_to_group:

8000ecc0 <clock_add_to_group>:
{
    switch_ip_clock(clock_name, CLOCK_OFF);
}

void clock_add_to_group(clock_name_t clock_name, uint32_t group)
{
8000ecc0:	7179                	add	sp,sp,-48
8000ecc2:	d606                	sw	ra,44(sp)
8000ecc4:	c62a                	sw	a0,12(sp)
8000ecc6:	c42e                	sw	a1,8(sp)
    uint32_t resource = GET_CLK_RESOURCE_FROM_NAME(clock_name);
8000ecc8:	47b2                	lw	a5,12(sp)
8000ecca:	83c1                	srl	a5,a5,0x10
8000eccc:	ce3e                	sw	a5,28(sp)

    if (resource < sysctl_resource_end) {
8000ecce:	4772                	lw	a4,28(sp)
8000ecd0:	15d00793          	li	a5,349
8000ecd4:	00e7ef63          	bltu	a5,a4,8000ecf2 <.L175>
        sysctl_enable_group_resource(HPM_SYSCTL, group, resource, true);
8000ecd8:	47a2                	lw	a5,8(sp)
8000ecda:	0ff7f793          	zext.b	a5,a5
8000ecde:	4772                	lw	a4,28(sp)
8000ece0:	0742                	sll	a4,a4,0x10
8000ece2:	8341                	srl	a4,a4,0x10
8000ece4:	4685                	li	a3,1
8000ece6:	863a                	mv	a2,a4
8000ece8:	85be                	mv	a1,a5
8000ecea:	f4000537          	lui	a0,0xf4000
8000ecee:	432020ef          	jal	80011120 <sysctl_enable_group_resource>

8000ecf2 <.L175>:
    }
}
8000ecf2:	0001                	nop
8000ecf4:	50b2                	lw	ra,44(sp)
8000ecf6:	6145                	add	sp,sp,48
8000ecf8:	8082                	ret

Disassembly of section .text.clock_update_core_clock:

8000ecfa <clock_update_core_clock>:
    while (hpm_csr_get_core_cycle() < expected_ticks) {
    }
}

void clock_update_core_clock(void)
{
8000ecfa:	1101                	add	sp,sp,-32
8000ecfc:	ce06                	sw	ra,28(sp)

8000ecfe <.LBB17>:
    uint32_t hart_id = read_csr(CSR_MHARTID);
8000ecfe:	f14027f3          	csrr	a5,mhartid
8000ed02:	c63e                	sw	a5,12(sp)
8000ed04:	47b2                	lw	a5,12(sp)

8000ed06 <.LBE17>:
8000ed06:	c43e                	sw	a5,8(sp)
    clock_name_t cpu_clk_name = (hart_id == 1U) ? clock_cpu1 : clock_cpu0;
8000ed08:	4722                	lw	a4,8(sp)
8000ed0a:	4785                	li	a5,1
8000ed0c:	00f71663          	bne	a4,a5,8000ed18 <.L202>
8000ed10:	000807b7          	lui	a5,0x80
8000ed14:	0789                	add	a5,a5,2 # 80002 <__DLM_segment_start__+0x2>
8000ed16:	a011                	j	8000ed1a <.L203>

8000ed18 <.L202>:
8000ed18:	4781                	li	a5,0

8000ed1a <.L203>:
8000ed1a:	c23e                	sw	a5,4(sp)
    hpm_core_clock = clock_get_frequency(cpu_clk_name);
8000ed1c:	4512                	lw	a0,4(sp)
8000ed1e:	3941                	jal	8000e9ae <clock_get_frequency>
8000ed20:	872a                	mv	a4,a0
8000ed22:	82e22823          	sw	a4,-2000(tp) # fffff830 <__APB_SRAM_segment_end__+0xbf0d830>
8000ed26:	0001                	nop
8000ed28:	40f2                	lw	ra,28(sp)
8000ed2a:	6105                	add	sp,sp,32
8000ed2c:	8082                	ret

Disassembly of section .text.l1c_op:

8000ed2e <l1c_op>:
                                             assert(address % HPM_L1C_CACHELINE_SIZE == 0); \
                                             assert(size % HPM_L1C_CACHELINE_SIZE == 0); \
                                        } while (0)

static void l1c_op(uint8_t opcode, uint32_t address, uint32_t size)
{
8000ed2e:	7179                	add	sp,sp,-48
8000ed30:	d622                	sw	s0,44(sp)
8000ed32:	87aa                	mv	a5,a0
8000ed34:	c42e                	sw	a1,8(sp)
8000ed36:	c232                	sw	a2,4(sp)
8000ed38:	00f107a3          	sb	a5,15(sp)
        l1c_cctl_address_cmd(opcode, address + i * HPM_L1C_CACHELINE_SIZE);
        tmp += HPM_L1C_CACHELINE_SIZE;
    }
#else
    register uint32_t next_address;
    next_address = address;
8000ed3c:	4422                	lw	s0,8(sp)
8000ed3e:	ce22                	sw	s0,28(sp)

8000ed40 <.LBB41>:
    (uint32_t)(((x) << HPM_MCCTLBEGINADDR_WAY_SHIFT) & HPM_MCCTLBEGINADDR_WAY_MASK)

/* send IX command */
ATTR_ALWAYS_INLINE static inline void l1c_cctl_address(uint32_t address)
{
    write_csr(CSR_MCCTLBEGINADDR, address);
8000ed40:	47f2                	lw	a5,28(sp)
8000ed42:	7cb79073          	csrw	0x7cb,a5
}
8000ed46:	0001                	nop

8000ed48 <.LBE41>:
    l1c_cctl_address(next_address);
    while ((next_address < (address + size)) && (next_address >= address)) {
8000ed48:	a005                	j	8000ed68 <.L2>

8000ed4a <.L5>:
8000ed4a:	00f14783          	lbu	a5,15(sp)
8000ed4e:	00f10ba3          	sb	a5,23(sp)

8000ed52 <.LBB43>:

/* send command */
ATTR_ALWAYS_INLINE static inline void l1c_cctl_cmd(uint8_t cmd)
{
    write_csr(CSR_MCCTLCOMMAND, cmd);
8000ed52:	01714783          	lbu	a5,23(sp)
8000ed56:	7cc79073          	csrw	0x7cc,a5
}
8000ed5a:	0001                	nop

8000ed5c <.LBB45>:

ATTR_ALWAYS_INLINE static inline uint32_t l1c_cctl_get_address(void)
{
    return read_csr(CSR_MCCTLBEGINADDR);
8000ed5c:	7cb027f3          	csrr	a5,0x7cb
8000ed60:	cc3e                	sw	a5,24(sp)
8000ed62:	47e2                	lw	a5,24(sp)

8000ed64 <.LBE47>:
8000ed64:	0001                	nop

8000ed66 <.LBE45>:
        l1c_cctl_cmd(opcode);
        next_address = l1c_cctl_get_address();
8000ed66:	843e                	mv	s0,a5

8000ed68 <.L2>:
    while ((next_address < (address + size)) && (next_address >= address)) {
8000ed68:	4722                	lw	a4,8(sp)
8000ed6a:	4792                	lw	a5,4(sp)
8000ed6c:	97ba                	add	a5,a5,a4
8000ed6e:	00f47563          	bgeu	s0,a5,8000ed78 <.L6>
8000ed72:	47a2                	lw	a5,8(sp)
8000ed74:	fcf47be3          	bgeu	s0,a5,8000ed4a <.L5>

8000ed78 <.L6>:
    }
#endif
}
8000ed78:	0001                	nop
8000ed7a:	5432                	lw	s0,44(sp)
8000ed7c:	6145                	add	sp,sp,48
8000ed7e:	8082                	ret

Disassembly of section .text.l1c_dc_enable:

8000ed80 <l1c_dc_enable>:

void l1c_dc_enable(void)
{
8000ed80:	1101                	add	sp,sp,-32
8000ed82:	ce06                	sw	ra,28(sp)

8000ed84 <.LBB48>:
    return read_csr(CSR_MCACHE_CTL);
8000ed84:	7ca027f3          	csrr	a5,0x7ca
8000ed88:	c63e                	sw	a5,12(sp)
8000ed8a:	47b2                	lw	a5,12(sp)

8000ed8c <.LBE52>:
8000ed8c:	0001                	nop

8000ed8e <.LBE50>:
    return l1c_get_control() & HPM_MCACHE_CTL_DC_EN_MASK;
8000ed8e:	8b89                	and	a5,a5,2
8000ed90:	00f037b3          	snez	a5,a5
8000ed94:	0ff7f793          	zext.b	a5,a5

8000ed98 <.LBE48>:
    if (!l1c_dc_is_enabled()) {
8000ed98:	0017c793          	xor	a5,a5,1
8000ed9c:	0ff7f793          	zext.b	a5,a5
8000eda0:	c791                	beqz	a5,8000edac <.L11>
#ifdef L1C_DC_DISABLE_WRITEAROUND_ON_ENABLE
        l1c_dc_disable_writearound();
#else
        l1c_dc_enable_writearound();
8000eda2:	2861                	jal	8000ee3a <l1c_dc_enable_writearound>
#endif
        set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DPREF_EN_MASK | HPM_MCACHE_CTL_DC_EN_MASK);
8000eda4:	40200793          	li	a5,1026
8000eda8:	7ca7a073          	csrs	0x7ca,a5

8000edac <.L11>:
    }
}
8000edac:	0001                	nop
8000edae:	40f2                	lw	ra,28(sp)
8000edb0:	6105                	add	sp,sp,32
8000edb2:	8082                	ret

Disassembly of section .text.l1c_ic_enable:

8000edb4 <l1c_ic_enable>:
        clear_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DC_EN_MASK);
    }
}

void l1c_ic_enable(void)
{
8000edb4:	1141                	add	sp,sp,-16

8000edb6 <.LBB58>:
    return read_csr(CSR_MCACHE_CTL);
8000edb6:	7ca027f3          	csrr	a5,0x7ca
8000edba:	c63e                	sw	a5,12(sp)
8000edbc:	47b2                	lw	a5,12(sp)

8000edbe <.LBE62>:
8000edbe:	0001                	nop

8000edc0 <.LBE60>:
    return l1c_get_control() & HPM_MCACHE_CTL_IC_EN_MASK;
8000edc0:	8b85                	and	a5,a5,1
8000edc2:	00f037b3          	snez	a5,a5
8000edc6:	0ff7f793          	zext.b	a5,a5

8000edca <.LBE58>:
    if (!l1c_ic_is_enabled()) {
8000edca:	0017c793          	xor	a5,a5,1
8000edce:	0ff7f793          	zext.b	a5,a5
8000edd2:	c789                	beqz	a5,8000eddc <.L21>
        set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_IPREF_EN_MASK
8000edd4:	30100793          	li	a5,769
8000edd8:	7ca7a073          	csrs	0x7ca,a5

8000eddc <.L21>:
                              | HPM_MCACHE_CTL_CCTL_SUEN_MASK
                              | HPM_MCACHE_CTL_IC_EN_MASK);
    }
}
8000eddc:	0001                	nop
8000edde:	0141                	add	sp,sp,16
8000ede0:	8082                	ret

Disassembly of section .text.l1c_dc_flush:

8000ede2 <l1c_dc_flush>:
    ASSERT_ADDR_SIZE(address, size);
    l1c_op(HPM_L1C_CCTL_CMD_L1D_VA_WB, address, size);
}

void l1c_dc_flush(uint32_t address, uint32_t size)
{
8000ede2:	1101                	add	sp,sp,-32
8000ede4:	ce06                	sw	ra,28(sp)
8000ede6:	c62a                	sw	a0,12(sp)
8000ede8:	c42e                	sw	a1,8(sp)
    ASSERT_ADDR_SIZE(address, size);
8000edea:	47b2                	lw	a5,12(sp)
8000edec:	03f7f793          	and	a5,a5,63
8000edf0:	cf89                	beqz	a5,8000ee0a <.L44>
8000edf2:	07500613          	li	a2,117
8000edf6:	8000f7b7          	lui	a5,0x8000f
8000edfa:	aec78593          	add	a1,a5,-1300 # 8000eaec <.LC0>
8000edfe:	8000f7b7          	lui	a5,0x8000f
8000ee02:	b2c78513          	add	a0,a5,-1236 # 8000eb2c <.LC1>
8000ee06:	77d030ef          	jal	80012d82 <__SEGGER_RTL_X_assert>

8000ee0a <.L44>:
8000ee0a:	47a2                	lw	a5,8(sp)
8000ee0c:	03f7f793          	and	a5,a5,63
8000ee10:	cf89                	beqz	a5,8000ee2a <.L45>
8000ee12:	07500613          	li	a2,117
8000ee16:	8000f7b7          	lui	a5,0x8000f
8000ee1a:	aec78593          	add	a1,a5,-1300 # 8000eaec <.LC0>
8000ee1e:	8000f7b7          	lui	a5,0x8000f
8000ee22:	b5478513          	add	a0,a5,-1196 # 8000eb54 <.LC2>
8000ee26:	75d030ef          	jal	80012d82 <__SEGGER_RTL_X_assert>

8000ee2a <.L45>:
    l1c_op(HPM_L1C_CCTL_CMD_L1D_VA_WBINVAL, address, size);
8000ee2a:	4622                	lw	a2,8(sp)
8000ee2c:	45b2                	lw	a1,12(sp)
8000ee2e:	4509                	li	a0,2
8000ee30:	3dfd                	jal	8000ed2e <l1c_op>
}
8000ee32:	0001                	nop
8000ee34:	40f2                	lw	ra,28(sp)
8000ee36:	6105                	add	sp,sp,32
8000ee38:	8082                	ret

Disassembly of section .text.l1c_dc_enable_writearound:

8000ee3a <l1c_dc_enable_writearound>:
    l1c_op(HPM_L1C_CCTL_CMD_L1I_VA_UNLOCK, address, size);
}

void l1c_dc_enable_writearound(void)
{
    set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DC_WAROUND_MASK);
8000ee3a:	6799                	lui	a5,0x6
8000ee3c:	7ca7a073          	csrs	0x7ca,a5
}
8000ee40:	0001                	nop
8000ee42:	8082                	ret

Disassembly of section .text.pllctl_xtal_set_rampup_time:

8000ee44 <pllctl_xtal_set_rampup_time>:
 * @param [in] ptr Base address of the PLLCTL peripheral
 * @param [in] cycles Number of IRC24M clock cycles for ramp-up
 * @note The ramp-up time affects crystal oscillator startup
 */
static inline void pllctl_xtal_set_rampup_time(PLLCTL_Type *ptr, uint32_t cycles)
{
8000ee44:	1141                	add	sp,sp,-16
8000ee46:	c62a                	sw	a0,12(sp)
8000ee48:	c42e                	sw	a1,8(sp)
    ptr->XTAL = (ptr->XTAL & ~PLLCTL_XTAL_RAMP_TIME_MASK) | PLLCTL_XTAL_RAMP_TIME_SET(cycles);
8000ee4a:	47b2                	lw	a5,12(sp)
8000ee4c:	4398                	lw	a4,0(a5)
8000ee4e:	fff007b7          	lui	a5,0xfff00
8000ee52:	8f7d                	and	a4,a4,a5
8000ee54:	46a2                	lw	a3,8(sp)
8000ee56:	001007b7          	lui	a5,0x100
8000ee5a:	17fd                	add	a5,a5,-1 # fffff <__AXI_SRAM_segment_size__+0x3ffff>
8000ee5c:	8ff5                	and	a5,a5,a3
8000ee5e:	8f5d                	or	a4,a4,a5
8000ee60:	47b2                	lw	a5,12(sp)
8000ee62:	c398                	sw	a4,0(a5)
}
8000ee64:	0001                	nop
8000ee66:	0141                	add	sp,sp,16
8000ee68:	8082                	ret

Disassembly of section .text.pcfg_dcdc_switch_to_dcm_mode:

8000ee6a <pcfg_dcdc_switch_to_dcm_mode>:
 * @brief dcdc switch to dcm mode
 *
 * @param[in] ptr base address
 */
static inline void pcfg_dcdc_switch_to_dcm_mode(PCFG_Type *ptr)
{
8000ee6a:	7139                	add	sp,sp,-64
8000ee6c:	c62a                	sw	a0,12(sp)
    const uint8_t pcfc_dcdc_min_duty_cycle[] = {
8000ee6e:	16818793          	add	a5,gp,360 # 8000e038 <.LC0>
8000ee72:	0007a883          	lw	a7,0(a5)
8000ee76:	0047a803          	lw	a6,4(a5)
8000ee7a:	4788                	lw	a0,8(a5)
8000ee7c:	47cc                	lw	a1,12(a5)
8000ee7e:	4b90                	lw	a2,16(a5)
8000ee80:	4bd4                	lw	a3,20(a5)
8000ee82:	4f98                	lw	a4,24(a5)
8000ee84:	4fdc                	lw	a5,28(a5)
8000ee86:	ce46                	sw	a7,28(sp)
8000ee88:	d042                	sw	a6,32(sp)
8000ee8a:	d22a                	sw	a0,36(sp)
8000ee8c:	d42e                	sw	a1,40(sp)
8000ee8e:	d632                	sw	a2,44(sp)
8000ee90:	d836                	sw	a3,48(sp)
8000ee92:	da3a                	sw	a4,52(sp)
8000ee94:	dc3e                	sw	a5,56(sp)
        0x76, 0x78, 0x78, 0x78, 0x78, 0x7A, 0x7A, 0x7A,
        0x7A, 0x7C, 0x7C, 0x7C, 0x7E, 0x7E, 0x7E, 0x7E
    };
    uint16_t voltage;

    ptr->DCDC_MODE |= 0x77000u;
8000ee96:	47b2                	lw	a5,12(sp)
8000ee98:	4b98                	lw	a4,16(a5)
8000ee9a:	000777b7          	lui	a5,0x77
8000ee9e:	8f5d                	or	a4,a4,a5
8000eea0:	47b2                	lw	a5,12(sp)
8000eea2:	cb98                	sw	a4,16(a5)
    ptr->DCDC_ADVMODE = (ptr->DCDC_ADVMODE & ~0x73F0067u) | 0x4120067u;
8000eea4:	47b2                	lw	a5,12(sp)
8000eea6:	5398                	lw	a4,32(a5)
8000eea8:	f8c107b7          	lui	a5,0xf8c10
8000eeac:	f9878793          	add	a5,a5,-104 # f8c0ff98 <__APB_SRAM_segment_end__+0x4b1df98>
8000eeb0:	8f7d                	and	a4,a4,a5
8000eeb2:	041207b7          	lui	a5,0x4120
8000eeb6:	06778793          	add	a5,a5,103 # 4120067 <__SHARE_RAM_segment_end__+0x2fa0067>
8000eeba:	8f5d                	or	a4,a4,a5
8000eebc:	47b2                	lw	a5,12(sp)
8000eebe:	d398                	sw	a4,32(a5)
    ptr->DCDC_PROT &= ~PCFG_DCDC_PROT_SHORT_CURRENT_MASK;
8000eec0:	47b2                	lw	a5,12(sp)
8000eec2:	4f9c                	lw	a5,24(a5)
8000eec4:	fef7f713          	and	a4,a5,-17
8000eec8:	47b2                	lw	a5,12(sp)
8000eeca:	cf98                	sw	a4,24(a5)
    ptr->DCDC_PROT |= PCFG_DCDC_PROT_DISABLE_SHORT_MASK;
8000eecc:	47b2                	lw	a5,12(sp)
8000eece:	4f9c                	lw	a5,24(a5)
8000eed0:	0807e713          	or	a4,a5,128
8000eed4:	47b2                	lw	a5,12(sp)
8000eed6:	cf98                	sw	a4,24(a5)
    ptr->DCDC_MISC = 0x100000u;
8000eed8:	47b2                	lw	a5,12(sp)
8000eeda:	00100737          	lui	a4,0x100
8000eede:	d798                	sw	a4,40(a5)
    voltage = PCFG_DCDC_MODE_VOLT_GET(ptr->DCDC_MODE);
8000eee0:	47b2                	lw	a5,12(sp)
8000eee2:	4b9c                	lw	a5,16(a5)
8000eee4:	01079713          	sll	a4,a5,0x10
8000eee8:	8341                	srl	a4,a4,0x10
8000eeea:	6785                	lui	a5,0x1
8000eeec:	17fd                	add	a5,a5,-1 # fff <__NOR_CFG_OPTION_segment_size__+0x3ff>
8000eeee:	8ff9                	and	a5,a5,a4
8000eef0:	02f11f23          	sh	a5,62(sp)
    voltage = (voltage - 600) / 25;
8000eef4:	03e15783          	lhu	a5,62(sp)
8000eef8:	da878713          	add	a4,a5,-600
8000eefc:	47e5                	li	a5,25
8000eefe:	02f747b3          	div	a5,a4,a5
8000ef02:	02f11f23          	sh	a5,62(sp)
    ptr->DCDC_ADVPARAM = (ptr->DCDC_ADVPARAM & ~PCFG_DCDC_ADVPARAM_MIN_DUT_MASK) | PCFG_DCDC_ADVPARAM_MIN_DUT_SET(pcfc_dcdc_min_duty_cycle[voltage]);
8000ef06:	47b2                	lw	a5,12(sp)
8000ef08:	53d8                	lw	a4,36(a5)
8000ef0a:	77e1                	lui	a5,0xffff8
8000ef0c:	0ff78793          	add	a5,a5,255 # ffff80ff <__APB_SRAM_segment_end__+0xbf060ff>
8000ef10:	8f7d                	and	a4,a4,a5
8000ef12:	03e15783          	lhu	a5,62(sp)
8000ef16:	04078793          	add	a5,a5,64
8000ef1a:	978a                	add	a5,a5,sp
8000ef1c:	fdc7c783          	lbu	a5,-36(a5)
8000ef20:	00879693          	sll	a3,a5,0x8
8000ef24:	67a1                	lui	a5,0x8
8000ef26:	f0078793          	add	a5,a5,-256 # 7f00 <__DLM_segment_used_size__+0x3f00>
8000ef2a:	8ff5                	and	a5,a5,a3
8000ef2c:	8f5d                	or	a4,a4,a5
8000ef2e:	47b2                	lw	a5,12(sp)
8000ef30:	d3d8                	sw	a4,36(a5)
}
8000ef32:	0001                	nop
8000ef34:	6121                	add	sp,sp,64
8000ef36:	8082                	ret

Disassembly of section .text.board_print_clock_freq:

8000ef38 <board_print_clock_freq>:
#endif
#endif
}

void board_print_clock_freq(void)
{
8000ef38:	1141                	add	sp,sp,-16
8000ef3a:	c606                	sw	ra,12(sp)
    printf("==============================\n");
8000ef3c:	18818513          	add	a0,gp,392 # 8000e058 <.LC1>
8000ef40:	779010ef          	jal	80010eb8 <printf>
    printf(" %s clock summary\n", BOARD_NAME);
8000ef44:	1a818593          	add	a1,gp,424 # 8000e078 <.LC2>
8000ef48:	1b818513          	add	a0,gp,440 # 8000e088 <.LC3>
8000ef4c:	76d010ef          	jal	80010eb8 <printf>
    printf("==============================\n");
8000ef50:	18818513          	add	a0,gp,392 # 8000e058 <.LC1>
8000ef54:	765010ef          	jal	80010eb8 <printf>
    printf("cpu0:\t\t %luHz\n", clock_get_frequency(clock_cpu0));
8000ef58:	4501                	li	a0,0
8000ef5a:	3c91                	jal	8000e9ae <clock_get_frequency>
8000ef5c:	87aa                	mv	a5,a0
8000ef5e:	85be                	mv	a1,a5
8000ef60:	1cc18513          	add	a0,gp,460 # 8000e09c <.LC4>
8000ef64:	755010ef          	jal	80010eb8 <printf>
    printf("cpu1:\t\t %luHz\n", clock_get_frequency(clock_cpu1));
8000ef68:	000807b7          	lui	a5,0x80
8000ef6c:	00278513          	add	a0,a5,2 # 80002 <__DLM_segment_start__+0x2>
8000ef70:	3c3d                	jal	8000e9ae <clock_get_frequency>
8000ef72:	87aa                	mv	a5,a0
8000ef74:	85be                	mv	a1,a5
8000ef76:	1dc18513          	add	a0,gp,476 # 8000e0ac <.LC5>
8000ef7a:	73f010ef          	jal	80010eb8 <printf>
    printf("axi0:\t\t %luHz\n", clock_get_frequency(clock_axi0));
8000ef7e:	010107b7          	lui	a5,0x1010
8000ef82:	00478513          	add	a0,a5,4 # 1010004 <_extram_size+0x10004>
8000ef86:	3425                	jal	8000e9ae <clock_get_frequency>
8000ef88:	87aa                	mv	a5,a0
8000ef8a:	85be                	mv	a1,a5
8000ef8c:	1ec18513          	add	a0,gp,492 # 8000e0bc <.LC6>
8000ef90:	729010ef          	jal	80010eb8 <printf>
    printf("axi1:\t\t %luHz\n", clock_get_frequency(clock_axi1));
8000ef94:	010207b7          	lui	a5,0x1020
8000ef98:	00578513          	add	a0,a5,5 # 1020005 <_extram_size+0x20005>
8000ef9c:	3c09                	jal	8000e9ae <clock_get_frequency>
8000ef9e:	87aa                	mv	a5,a0
8000efa0:	85be                	mv	a1,a5
8000efa2:	1fc18513          	add	a0,gp,508 # 8000e0cc <.LC7>
8000efa6:	713010ef          	jal	80010eb8 <printf>
    printf("axi2:\t\t %luHz\n", clock_get_frequency(clock_axi2));
8000efaa:	010307b7          	lui	a5,0x1030
8000efae:	00678513          	add	a0,a5,6 # 1030006 <_extram_size+0x30006>
8000efb2:	3af5                	jal	8000e9ae <clock_get_frequency>
8000efb4:	87aa                	mv	a5,a0
8000efb6:	85be                	mv	a1,a5
8000efb8:	20c18513          	add	a0,gp,524 # 8000e0dc <.LC8>
8000efbc:	6fd010ef          	jal	80010eb8 <printf>
    printf("ahb:\t\t %luHz\n", clock_get_frequency(clock_ahb));
8000efc0:	010007b7          	lui	a5,0x1000
8000efc4:	00778513          	add	a0,a5,7 # 1000007 <_extram_size+0x7>
8000efc8:	32dd                	jal	8000e9ae <clock_get_frequency>
8000efca:	87aa                	mv	a5,a0
8000efcc:	85be                	mv	a1,a5
8000efce:	21c18513          	add	a0,gp,540 # 8000e0ec <.LC9>
8000efd2:	6e7010ef          	jal	80010eb8 <printf>
    printf("mchtmr0:\t %luHz\n", clock_get_frequency(clock_mchtmr0));
8000efd6:	010807b7          	lui	a5,0x1080
8000efda:	00178513          	add	a0,a5,1 # 1080001 <__RAL_global_locale+0x1>
8000efde:	3ac1                	jal	8000e9ae <clock_get_frequency>
8000efe0:	87aa                	mv	a5,a0
8000efe2:	85be                	mv	a1,a5
8000efe4:	22c18513          	add	a0,gp,556 # 8000e0fc <.LC10>
8000efe8:	6d1010ef          	jal	80010eb8 <printf>
    printf("mchtmr1:\t %luHz\n", clock_get_frequency(clock_mchtmr1));
8000efec:	010907b7          	lui	a5,0x1090
8000eff0:	00378513          	add	a0,a5,3 # 1090003 <__thread_pointer$+0xf803>
8000eff4:	3a6d                	jal	8000e9ae <clock_get_frequency>
8000eff6:	87aa                	mv	a5,a0
8000eff8:	85be                	mv	a1,a5
8000effa:	24018513          	add	a0,gp,576 # 8000e110 <.LC11>
8000effe:	6bb010ef          	jal	80010eb8 <printf>
    printf("xpi0:\t\t %luHz\n", clock_get_frequency(clock_xpi0));
8000f002:	010c07b7          	lui	a5,0x10c0
8000f006:	00978513          	add	a0,a5,9 # 10c0009 <__thread_pointer$+0x3f809>
8000f00a:	3255                	jal	8000e9ae <clock_get_frequency>
8000f00c:	87aa                	mv	a5,a0
8000f00e:	85be                	mv	a1,a5
8000f010:	25418513          	add	a0,gp,596 # 8000e124 <.LC12>
8000f014:	6a5010ef          	jal	80010eb8 <printf>
    printf("xpi1:\t\t %luHz\n", clock_get_frequency(clock_xpi1));
8000f018:	010d07b7          	lui	a5,0x10d0
8000f01c:	00a78513          	add	a0,a5,10 # 10d000a <__thread_pointer$+0x4f80a>
8000f020:	3279                	jal	8000e9ae <clock_get_frequency>
8000f022:	87aa                	mv	a5,a0
8000f024:	85be                	mv	a1,a5
8000f026:	26418513          	add	a0,gp,612 # 8000e134 <.LC13>
8000f02a:	68f010ef          	jal	80010eb8 <printf>
    printf("femc:\t\t %luHz\n", clock_get_frequency(clock_femc));
8000f02e:	010407b7          	lui	a5,0x1040
8000f032:	00878513          	add	a0,a5,8 # 1040008 <_extram_size+0x40008>
8000f036:	3aa5                	jal	8000e9ae <clock_get_frequency>
8000f038:	87aa                	mv	a5,a0
8000f03a:	85be                	mv	a1,a5
8000f03c:	27418513          	add	a0,gp,628 # 8000e144 <.LC14>
8000f040:	679010ef          	jal	80010eb8 <printf>
    printf("==============================\n");
8000f044:	18818513          	add	a0,gp,392 # 8000e058 <.LC1>
8000f048:	671010ef          	jal	80010eb8 <printf>
}
8000f04c:	0001                	nop
8000f04e:	40b2                	lw	ra,12(sp)
8000f050:	0141                	add	sp,sp,16
8000f052:	8082                	ret

Disassembly of section .text.board_print_banner:

8000f054 <board_print_banner>:
    init_uart_pins(ptr);
    board_init_uart_clock(ptr);
}

void board_print_banner(void)
{
8000f054:	d8010113          	add	sp,sp,-640
8000f058:	26112e23          	sw	ra,636(sp)
    const uint8_t banner[] = {"\n\
8000f05c:	2a018713          	add	a4,gp,672 # 8000e170 <.LC15>
8000f060:	878a                	mv	a5,sp
8000f062:	86ba                	mv	a3,a4
8000f064:	26f00713          	li	a4,623
8000f068:	863a                	mv	a2,a4
8000f06a:	85b6                	mv	a1,a3
8000f06c:	853e                	mv	a0,a5
8000f06e:	4ef010ef          	jal	80010d5c <memcpy>
$$ |  $$ |$$ |      $$ |\\$  /$$ |$$ |$$ |      $$ |      $$ |  $$ |\n\
$$ |  $$ |$$ |      $$ | \\_/ $$ |$$ |\\$$$$$$$\\ $$ |      \\$$$$$$  |\n\
\\__|  \\__|\\__|      \\__|     \\__|\\__| \\_______|\\__|       \\______/\n\
----------------------------------------------------------------------\n"};
#ifdef SDK_VERSION_STRING
    printf("hpm_sdk: %s\n", SDK_VERSION_STRING);
8000f072:	28418593          	add	a1,gp,644 # 8000e154 <.LC16>
8000f076:	28c18513          	add	a0,gp,652 # 8000e15c <.LC17>
8000f07a:	63f010ef          	jal	80010eb8 <printf>
#endif
    printf("%s", banner);
8000f07e:	878a                	mv	a5,sp
8000f080:	85be                	mv	a1,a5
8000f082:	29c18513          	add	a0,gp,668 # 8000e16c <.LC18>
8000f086:	633010ef          	jal	80010eb8 <printf>
}
8000f08a:	0001                	nop
8000f08c:	27c12083          	lw	ra,636(sp)
8000f090:	28010113          	add	sp,sp,640
8000f094:	8082                	ret

Disassembly of section .text.board_timer_create:

8000f096 <board_timer_create>:
        timer_cb();
    }
}

void board_timer_create(uint32_t ms, board_timer_cb cb)
{
8000f096:	7159                	add	sp,sp,-112
8000f098:	d686                	sw	ra,108(sp)
8000f09a:	c62a                	sw	a0,12(sp)
8000f09c:	c42e                	sw	a1,8(sp)
    uint32_t gptmr_freq;
    gptmr_channel_config_t config;

    timer_cb = cb;
8000f09e:	4722                	lw	a4,8(sp)
8000f0a0:	82e22623          	sw	a4,-2004(tp) # fffff82c <__APB_SRAM_segment_end__+0xbf0d82c>
    gptmr_channel_get_default_config(BOARD_CALLBACK_TIMER, &config);
8000f0a4:	081c                	add	a5,sp,16
8000f0a6:	85be                	mv	a1,a5
8000f0a8:	f301c537          	lui	a0,0xf301c
8000f0ac:	3fd000ef          	jal	8000fca8 <gptmr_channel_get_default_config>

    clock_add_to_group(BOARD_CALLBACK_TIMER_CLK_NAME, 0);
8000f0b0:	4581                	li	a1,0
8000f0b2:	012107b7          	lui	a5,0x1210
8000f0b6:	01278513          	add	a0,a5,18 # 1210012 <__SHARE_RAM_segment_end__+0x90012>
8000f0ba:	3119                	jal	8000ecc0 <clock_add_to_group>
    gptmr_freq = clock_get_frequency(BOARD_CALLBACK_TIMER_CLK_NAME);
8000f0bc:	012107b7          	lui	a5,0x1210
8000f0c0:	01278513          	add	a0,a5,18 # 1210012 <__SHARE_RAM_segment_end__+0x90012>
8000f0c4:	30ed                	jal	8000e9ae <clock_get_frequency>
8000f0c6:	ceaa                	sw	a0,92(sp)

    config.reload = gptmr_freq / 1000 * ms;
8000f0c8:	4776                	lw	a4,92(sp)
8000f0ca:	3e800793          	li	a5,1000
8000f0ce:	02f75733          	divu	a4,a4,a5
8000f0d2:	47b2                	lw	a5,12(sp)
8000f0d4:	02f707b3          	mul	a5,a4,a5
8000f0d8:	ce3e                	sw	a5,28(sp)
    gptmr_channel_config(BOARD_CALLBACK_TIMER, BOARD_CALLBACK_TIMER_CH, &config, false);
8000f0da:	081c                	add	a5,sp,16
8000f0dc:	4681                	li	a3,0
8000f0de:	863e                	mv	a2,a5
8000f0e0:	4585                	li	a1,1
8000f0e2:	f301c537          	lui	a0,0xf301c
8000f0e6:	435000ef          	jal	8000fd1a <gptmr_channel_config>
    gptmr_enable_irq(BOARD_CALLBACK_TIMER, GPTMR_CH_RLD_IRQ_MASK(BOARD_CALLBACK_TIMER_CH));
8000f0ea:	45c1                	li	a1,16
8000f0ec:	f301c537          	lui	a0,0xf301c
8000f0f0:	798020ef          	jal	80011888 <gptmr_enable_irq>
8000f0f4:	04300793          	li	a5,67
8000f0f8:	de3e                	sw	a5,60(sp)
8000f0fa:	4785                	li	a5,1
8000f0fc:	dc3e                	sw	a5,56(sp)
8000f0fe:	e40007b7          	lui	a5,0xe4000
8000f102:	da3e                	sw	a5,52(sp)
8000f104:	57f2                	lw	a5,60(sp)
8000f106:	d83e                	sw	a5,48(sp)
8000f108:	57e2                	lw	a5,56(sp)
8000f10a:	d63e                	sw	a5,44(sp)

8000f10c <.LBB22>:
ATTR_ALWAYS_INLINE static inline void __plic_set_irq_priority(uint32_t base,
                                               uint32_t irq,
                                               uint32_t priority)
{
    volatile uint32_t *priority_ptr = (volatile uint32_t *)(base +
            HPM_PLIC_PRIORITY_OFFSET + ((irq-1) << HPM_PLIC_PRIORITY_SHIFT_PER_SOURCE));
8000f10c:	57c2                	lw	a5,48(sp)
8000f10e:	17fd                	add	a5,a5,-1 # e3ffffff <__FLASH_segment_end__+0x637fffff>
8000f110:	00279713          	sll	a4,a5,0x2
8000f114:	57d2                	lw	a5,52(sp)
8000f116:	97ba                	add	a5,a5,a4
8000f118:	0791                	add	a5,a5,4
    volatile uint32_t *priority_ptr = (volatile uint32_t *)(base +
8000f11a:	d43e                	sw	a5,40(sp)
    *priority_ptr = priority;
8000f11c:	57a2                	lw	a5,40(sp)
8000f11e:	5732                	lw	a4,44(sp)
8000f120:	c398                	sw	a4,0(a5)
}
8000f122:	0001                	nop

8000f124 <.LBE24>:
 * @param[in] priority Priority of interrupt
 */
ATTR_ALWAYS_INLINE static inline void intc_set_irq_priority(uint32_t irq, uint32_t priority)
{
    __plic_set_irq_priority(HPM_PLIC_BASE, irq, priority);
}
8000f124:	0001                	nop
8000f126:	cc82                	sw	zero,88(sp)
8000f128:	04300793          	li	a5,67
8000f12c:	cabe                	sw	a5,84(sp)
8000f12e:	e40007b7          	lui	a5,0xe4000
8000f132:	c8be                	sw	a5,80(sp)
8000f134:	47e6                	lw	a5,88(sp)
8000f136:	c6be                	sw	a5,76(sp)
8000f138:	47d6                	lw	a5,84(sp)
8000f13a:	c4be                	sw	a5,72(sp)

8000f13c <.LBB26>:
                                                        uint32_t target,
                                                        uint32_t irq)
{
    volatile uint32_t *current_ptr = (volatile uint32_t *)(base +
            HPM_PLIC_ENABLE_OFFSET +
            (target << HPM_PLIC_ENABLE_SHIFT_PER_TARGET) +
8000f13c:	47b6                	lw	a5,76(sp)
8000f13e:	00779713          	sll	a4,a5,0x7
            HPM_PLIC_ENABLE_OFFSET +
8000f142:	47c6                	lw	a5,80(sp)
8000f144:	973e                	add	a4,a4,a5
            ((irq >> 5) << 2));
8000f146:	47a6                	lw	a5,72(sp)
8000f148:	8395                	srl	a5,a5,0x5
8000f14a:	078a                	sll	a5,a5,0x2
            (target << HPM_PLIC_ENABLE_SHIFT_PER_TARGET) +
8000f14c:	973e                	add	a4,a4,a5
8000f14e:	6789                	lui	a5,0x2
8000f150:	97ba                	add	a5,a5,a4
    volatile uint32_t *current_ptr = (volatile uint32_t *)(base +
8000f152:	c2be                	sw	a5,68(sp)
    uint32_t current = *current_ptr;
8000f154:	4796                	lw	a5,68(sp)
8000f156:	439c                	lw	a5,0(a5)
8000f158:	c0be                	sw	a5,64(sp)
    current = current | (1 << (irq & 0x1F));
8000f15a:	47a6                	lw	a5,72(sp)
8000f15c:	8bfd                	and	a5,a5,31
8000f15e:	4705                	li	a4,1
8000f160:	00f717b3          	sll	a5,a4,a5
8000f164:	873e                	mv	a4,a5
8000f166:	4786                	lw	a5,64(sp)
8000f168:	8fd9                	or	a5,a5,a4
8000f16a:	c0be                	sw	a5,64(sp)
    *current_ptr = current;
8000f16c:	4796                	lw	a5,68(sp)
8000f16e:	4706                	lw	a4,64(sp)
8000f170:	c398                	sw	a4,0(a5)
}
8000f172:	0001                	nop

8000f174 <.LBE28>:
}
8000f174:	0001                	nop

8000f176 <.LBE26>:
    intc_m_enable_irq_with_priority(BOARD_CALLBACK_TIMER_IRQ, 1);

    gptmr_start_counter(BOARD_CALLBACK_TIMER, BOARD_CALLBACK_TIMER_CH);
8000f176:	4585                	li	a1,1
8000f178:	f301c537          	lui	a0,0xf301c
8000f17c:	760020ef          	jal	800118dc <gptmr_start_counter>
}
8000f180:	0001                	nop
8000f182:	50b6                	lw	ra,108(sp)
8000f184:	6165                	add	sp,sp,112
8000f186:	8082                	ret

Disassembly of section .text.board_init_pmp:

8000f188 <board_init_pmp>:
        clock_add_to_group(clock_usb0, 0);
    }
}

void board_init_pmp(void)
{
8000f188:	712d                	add	sp,sp,-288
8000f18a:	10112e23          	sw	ra,284(sp)
    uint32_t start_addr;
    uint32_t end_addr;
    uint32_t length;
    pmp_entry_t pmp_entry[16];
    uint8_t index = 0;
8000f18e:	100107a3          	sb	zero,271(sp)

    /* Init noncachable memory */
    extern uint32_t __noncacheable_start__[];
    extern uint32_t __noncacheable_end__[];
    start_addr = (uint32_t) __noncacheable_start__;
8000f192:	40c007b7          	lui	a5,0x40c00
8000f196:	00078793          	mv	a5,a5
8000f19a:	10f12423          	sw	a5,264(sp)
    end_addr = (uint32_t) __noncacheable_end__;
8000f19e:	410007b7          	lui	a5,0x41000
8000f1a2:	00078793          	mv	a5,a5
8000f1a6:	10f12223          	sw	a5,260(sp)
    length = end_addr - start_addr;
8000f1aa:	10412703          	lw	a4,260(sp)
8000f1ae:	10812783          	lw	a5,264(sp)
8000f1b2:	40f707b3          	sub	a5,a4,a5
8000f1b6:	10f12023          	sw	a5,256(sp)
    if (length > 0) {
8000f1ba:	10012783          	lw	a5,256(sp)
8000f1be:	cbe1                	beqz	a5,8000f28e <.L145>
        /* Ensure the address and the length are power of 2 aligned */
        assert((length & (length - 1U)) == 0U);
8000f1c0:	10012783          	lw	a5,256(sp)
8000f1c4:	fff78713          	add	a4,a5,-1 # 40ffffff <__NONCACHEABLE_RAM_segment_used_end__+0x3fffdf>
8000f1c8:	10012783          	lw	a5,256(sp)
8000f1cc:	8ff9                	and	a5,a5,a4
8000f1ce:	cb89                	beqz	a5,8000f1e0 <.L146>
8000f1d0:	26400613          	li	a2,612
8000f1d4:	5ac18593          	add	a1,gp,1452 # 8000e47c <.LC24>
8000f1d8:	5ec18513          	add	a0,gp,1516 # 8000e4bc <.LC25>
8000f1dc:	3a7030ef          	jal	80012d82 <__SEGGER_RTL_X_assert>

8000f1e0 <.L146>:
        assert((start_addr & (length - 1U)) == 0U);
8000f1e0:	10012783          	lw	a5,256(sp)
8000f1e4:	fff78713          	add	a4,a5,-1
8000f1e8:	10812783          	lw	a5,264(sp)
8000f1ec:	8ff9                	and	a5,a5,a4
8000f1ee:	cb89                	beqz	a5,8000f200 <.L147>
8000f1f0:	26500613          	li	a2,613
8000f1f4:	5ac18593          	add	a1,gp,1452 # 8000e47c <.LC24>
8000f1f8:	60c18513          	add	a0,gp,1548 # 8000e4dc <.LC26>
8000f1fc:	387030ef          	jal	80012d82 <__SEGGER_RTL_X_assert>

8000f200 <.L147>:
        pmp_entry[index].pmp_addr = PMP_NAPOT_ADDR(start_addr, length);
8000f200:	10812783          	lw	a5,264(sp)
8000f204:	0027d713          	srl	a4,a5,0x2
8000f208:	10012783          	lw	a5,256(sp)
8000f20c:	17fd                	add	a5,a5,-1
8000f20e:	838d                	srl	a5,a5,0x3
8000f210:	00f766b3          	or	a3,a4,a5
8000f214:	10012783          	lw	a5,256(sp)
8000f218:	838d                	srl	a5,a5,0x3
8000f21a:	fff7c713          	not	a4,a5
8000f21e:	10f14783          	lbu	a5,271(sp)
8000f222:	8f75                	and	a4,a4,a3
8000f224:	0792                	sll	a5,a5,0x4
8000f226:	11078793          	add	a5,a5,272
8000f22a:	978a                	add	a5,a5,sp
8000f22c:	eee7aa23          	sw	a4,-268(a5)
        pmp_entry[index].pmp_cfg.val = PMP_CFG(READ_EN, WRITE_EN, EXECUTE_EN, ADDR_MATCH_NAPOT, REG_UNLOCK);
8000f230:	10f14783          	lbu	a5,271(sp)
8000f234:	0792                	sll	a5,a5,0x4
8000f236:	11078793          	add	a5,a5,272
8000f23a:	978a                	add	a5,a5,sp
8000f23c:	477d                	li	a4,31
8000f23e:	eee78823          	sb	a4,-272(a5)
        pmp_entry[index].pma_addr = PMA_NAPOT_ADDR(start_addr, length);
8000f242:	10812783          	lw	a5,264(sp)
8000f246:	0027d713          	srl	a4,a5,0x2
8000f24a:	10012783          	lw	a5,256(sp)
8000f24e:	17fd                	add	a5,a5,-1
8000f250:	838d                	srl	a5,a5,0x3
8000f252:	00f766b3          	or	a3,a4,a5
8000f256:	10012783          	lw	a5,256(sp)
8000f25a:	838d                	srl	a5,a5,0x3
8000f25c:	fff7c713          	not	a4,a5
8000f260:	10f14783          	lbu	a5,271(sp)
8000f264:	8f75                	and	a4,a4,a3
8000f266:	0792                	sll	a5,a5,0x4
8000f268:	11078793          	add	a5,a5,272
8000f26c:	978a                	add	a5,a5,sp
8000f26e:	eee7ae23          	sw	a4,-260(a5)
        pmp_entry[index].pma_cfg.val = PMA_CFG(ADDR_MATCH_NAPOT, MEM_TYPE_MEM_NON_CACHE_BUF, AMO_EN);
8000f272:	10f14783          	lbu	a5,271(sp)
8000f276:	0792                	sll	a5,a5,0x4
8000f278:	11078793          	add	a5,a5,272
8000f27c:	978a                	add	a5,a5,sp
8000f27e:	473d                	li	a4,15
8000f280:	eee78c23          	sb	a4,-264(a5)
        index++;
8000f284:	10f14783          	lbu	a5,271(sp)
8000f288:	0785                	add	a5,a5,1
8000f28a:	10f107a3          	sb	a5,271(sp)

8000f28e <.L145>:
    }

    /* Init share memory */
    extern uint32_t __share_mem_start__[];
    extern uint32_t __share_mem_end__[];
    start_addr = (uint32_t)__share_mem_start__;
8000f28e:	0117c7b7          	lui	a5,0x117c
8000f292:	00078793          	mv	a5,a5
8000f296:	10f12423          	sw	a5,264(sp)
    end_addr = (uint32_t)__share_mem_end__;
8000f29a:	011807b7          	lui	a5,0x1180
8000f29e:	00078793          	mv	a5,a5
8000f2a2:	10f12223          	sw	a5,260(sp)
    length = end_addr - start_addr;
8000f2a6:	10412703          	lw	a4,260(sp)
8000f2aa:	10812783          	lw	a5,264(sp)
8000f2ae:	40f707b3          	sub	a5,a4,a5
8000f2b2:	10f12023          	sw	a5,256(sp)
    if (length > 0) {
8000f2b6:	10012783          	lw	a5,256(sp)
8000f2ba:	cbe1                	beqz	a5,8000f38a <.L148>
        /* Ensure the address and the length are power of 2 aligned */
        assert((length & (length - 1U)) == 0U);
8000f2bc:	10012783          	lw	a5,256(sp)
8000f2c0:	fff78713          	add	a4,a5,-1 # 117ffff <__SHARE_RAM_segment_used_end__+0x37d7>
8000f2c4:	10012783          	lw	a5,256(sp)
8000f2c8:	8ff9                	and	a5,a5,a4
8000f2ca:	cb89                	beqz	a5,8000f2dc <.L149>
8000f2cc:	27500613          	li	a2,629
8000f2d0:	5ac18593          	add	a1,gp,1452 # 8000e47c <.LC24>
8000f2d4:	5ec18513          	add	a0,gp,1516 # 8000e4bc <.LC25>
8000f2d8:	2ab030ef          	jal	80012d82 <__SEGGER_RTL_X_assert>

8000f2dc <.L149>:
        assert((start_addr & (length - 1U)) == 0U);
8000f2dc:	10012783          	lw	a5,256(sp)
8000f2e0:	fff78713          	add	a4,a5,-1
8000f2e4:	10812783          	lw	a5,264(sp)
8000f2e8:	8ff9                	and	a5,a5,a4
8000f2ea:	cb89                	beqz	a5,8000f2fc <.L150>
8000f2ec:	27600613          	li	a2,630
8000f2f0:	5ac18593          	add	a1,gp,1452 # 8000e47c <.LC24>
8000f2f4:	60c18513          	add	a0,gp,1548 # 8000e4dc <.LC26>
8000f2f8:	28b030ef          	jal	80012d82 <__SEGGER_RTL_X_assert>

8000f2fc <.L150>:
        pmp_entry[index].pmp_addr = PMP_NAPOT_ADDR(start_addr, length);
8000f2fc:	10812783          	lw	a5,264(sp)
8000f300:	0027d713          	srl	a4,a5,0x2
8000f304:	10012783          	lw	a5,256(sp)
8000f308:	17fd                	add	a5,a5,-1
8000f30a:	838d                	srl	a5,a5,0x3
8000f30c:	00f766b3          	or	a3,a4,a5
8000f310:	10012783          	lw	a5,256(sp)
8000f314:	838d                	srl	a5,a5,0x3
8000f316:	fff7c713          	not	a4,a5
8000f31a:	10f14783          	lbu	a5,271(sp)
8000f31e:	8f75                	and	a4,a4,a3
8000f320:	0792                	sll	a5,a5,0x4
8000f322:	11078793          	add	a5,a5,272
8000f326:	978a                	add	a5,a5,sp
8000f328:	eee7aa23          	sw	a4,-268(a5)
        pmp_entry[index].pmp_cfg.val = PMP_CFG(READ_EN, WRITE_EN, EXECUTE_EN, ADDR_MATCH_NAPOT, REG_UNLOCK);
8000f32c:	10f14783          	lbu	a5,271(sp)
8000f330:	0792                	sll	a5,a5,0x4
8000f332:	11078793          	add	a5,a5,272
8000f336:	978a                	add	a5,a5,sp
8000f338:	477d                	li	a4,31
8000f33a:	eee78823          	sb	a4,-272(a5)
        pmp_entry[index].pma_addr = PMA_NAPOT_ADDR(start_addr, length);
8000f33e:	10812783          	lw	a5,264(sp)
8000f342:	0027d713          	srl	a4,a5,0x2
8000f346:	10012783          	lw	a5,256(sp)
8000f34a:	17fd                	add	a5,a5,-1
8000f34c:	838d                	srl	a5,a5,0x3
8000f34e:	00f766b3          	or	a3,a4,a5
8000f352:	10012783          	lw	a5,256(sp)
8000f356:	838d                	srl	a5,a5,0x3
8000f358:	fff7c713          	not	a4,a5
8000f35c:	10f14783          	lbu	a5,271(sp)
8000f360:	8f75                	and	a4,a4,a3
8000f362:	0792                	sll	a5,a5,0x4
8000f364:	11078793          	add	a5,a5,272
8000f368:	978a                	add	a5,a5,sp
8000f36a:	eee7ae23          	sw	a4,-260(a5)
        pmp_entry[index].pma_cfg.val = PMA_CFG(ADDR_MATCH_NAPOT, MEM_TYPE_MEM_NON_CACHE_BUF, AMO_EN);
8000f36e:	10f14783          	lbu	a5,271(sp)
8000f372:	0792                	sll	a5,a5,0x4
8000f374:	11078793          	add	a5,a5,272
8000f378:	978a                	add	a5,a5,sp
8000f37a:	473d                	li	a4,15
8000f37c:	eee78c23          	sb	a4,-264(a5)
        index++;
8000f380:	10f14783          	lbu	a5,271(sp)
8000f384:	0785                	add	a5,a5,1
8000f386:	10f107a3          	sb	a5,271(sp)

8000f38a <.L148>:
    }

    pmp_config(&pmp_entry[0], index);
8000f38a:	10f14703          	lbu	a4,271(sp)
8000f38e:	878a                	mv	a5,sp
8000f390:	85ba                	mv	a1,a4
8000f392:	853e                	mv	a0,a5
8000f394:	2fd1                	jal	8000fb68 <pmp_config>
}
8000f396:	0001                	nop
8000f398:	11c12083          	lw	ra,284(sp)
8000f39c:	6115                	add	sp,sp,288
8000f39e:	8082                	ret

Disassembly of section .text.board_init_clock:

8000f3a0 <board_init_clock>:

void board_init_clock(void)
{
8000f3a0:	1101                	add	sp,sp,-32
8000f3a2:	ce06                	sw	ra,28(sp)
    uint32_t cpu0_freq = clock_get_frequency(clock_cpu0);
8000f3a4:	4501                	li	a0,0
8000f3a6:	e08ff0ef          	jal	8000e9ae <clock_get_frequency>
8000f3aa:	c62a                	sw	a0,12(sp)
    if (cpu0_freq == PLLCTL_SOC_PLL_REFCLK_FREQ) {
8000f3ac:	4732                	lw	a4,12(sp)
8000f3ae:	016e37b7          	lui	a5,0x16e3
8000f3b2:	60078793          	add	a5,a5,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
8000f3b6:	00f71e63          	bne	a4,a5,8000f3d2 <.L152>
        /* Configure the External OSC ramp-up time: ~9ms */
        pllctl_xtal_set_rampup_time(HPM_PLLCTL, 32UL * 1000UL * 9U);
8000f3ba:	000467b7          	lui	a5,0x46
8000f3be:	50078593          	add	a1,a5,1280 # 46500 <__DLM_segment_size__+0x6500>
8000f3c2:	f4100537          	lui	a0,0xf4100
8000f3c6:	3cbd                	jal	8000ee44 <pllctl_xtal_set_rampup_time>

        /* Select clock setting preset1 */
        sysctl_clock_set_preset(HPM_SYSCTL, sysctl_preset_1);
8000f3c8:	4589                	li	a1,2
8000f3ca:	f4000537          	lui	a0,0xf4000
8000f3ce:	48e020ef          	jal	8001185c <sysctl_clock_set_preset>

8000f3d2 <.L152>:
    }

    /* Add clocks to group 0 */
    clock_add_to_group(clock_cpu0, 0);
8000f3d2:	4581                	li	a1,0
8000f3d4:	4501                	li	a0,0
8000f3d6:	30ed                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_mchtmr0, 0);
8000f3d8:	4581                	li	a1,0
8000f3da:	010807b7          	lui	a5,0x1080
8000f3de:	00178513          	add	a0,a5,1 # 1080001 <__RAL_global_locale+0x1>
8000f3e2:	38f9                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_axi0, 0);
8000f3e4:	4581                	li	a1,0
8000f3e6:	010107b7          	lui	a5,0x1010
8000f3ea:	00478513          	add	a0,a5,4 # 1010004 <_extram_size+0x10004>
8000f3ee:	38c9                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_axi1, 0);
8000f3f0:	4581                	li	a1,0
8000f3f2:	010207b7          	lui	a5,0x1020
8000f3f6:	00578513          	add	a0,a5,5 # 1020005 <_extram_size+0x20005>
8000f3fa:	30d9                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_axi2, 0);
8000f3fc:	4581                	li	a1,0
8000f3fe:	010307b7          	lui	a5,0x1030
8000f402:	00678513          	add	a0,a5,6 # 1030006 <_extram_size+0x30006>
8000f406:	386d                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_ahb, 0);
8000f408:	4581                	li	a1,0
8000f40a:	010007b7          	lui	a5,0x1000
8000f40e:	00778513          	add	a0,a5,7 # 1000007 <_extram_size+0x7>
8000f412:	307d                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_xdma, 0);
8000f414:	4581                	li	a1,0
8000f416:	011207b7          	lui	a5,0x1120
8000f41a:	60178513          	add	a0,a5,1537 # 1120601 <__thread_pointer$+0x9fe01>
8000f41e:	304d                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_hdma, 0);
8000f420:	4581                	li	a1,0
8000f422:	011107b7          	lui	a5,0x1110
8000f426:	50478513          	add	a0,a5,1284 # 1110504 <__thread_pointer$+0x8fd04>
8000f42a:	3859                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_xpi0, 0);
8000f42c:	4581                	li	a1,0
8000f42e:	010c07b7          	lui	a5,0x10c0
8000f432:	00978513          	add	a0,a5,9 # 10c0009 <__thread_pointer$+0x3f809>
8000f436:	3069                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_xpi1, 0);
8000f438:	4581                	li	a1,0
8000f43a:	010d07b7          	lui	a5,0x10d0
8000f43e:	00a78513          	add	a0,a5,10 # 10d000a <__thread_pointer$+0x4f80a>
8000f442:	38bd                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_ram0, 0);
8000f444:	4581                	li	a1,0
8000f446:	010a07b7          	lui	a5,0x10a0
8000f44a:	60378513          	add	a0,a5,1539 # 10a0603 <__thread_pointer$+0x1fe03>
8000f44e:	388d                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_ram1, 0);
8000f450:	4581                	li	a1,0
8000f452:	010b07b7          	lui	a5,0x10b0
8000f456:	60478513          	add	a0,a5,1540 # 10b0604 <__thread_pointer$+0x2fe04>
8000f45a:	309d                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_lmm0, 0);
8000f45c:	4581                	li	a1,0
8000f45e:	010617b7          	lui	a5,0x1061
8000f462:	90078513          	add	a0,a5,-1792 # 1060900 <_extram_size+0x60900>
8000f466:	38a9                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_lmm1, 0);
8000f468:	4581                	li	a1,0
8000f46a:	010717b7          	lui	a5,0x1071
8000f46e:	a0078513          	add	a0,a5,-1536 # 1070a00 <_extram_size+0x70a00>
8000f472:	30b9                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_gpio, 0);
8000f474:	4581                	li	a1,0
8000f476:	011307b7          	lui	a5,0x1130
8000f47a:	50178513          	add	a0,a5,1281 # 1130501 <__thread_pointer$+0xafd01>
8000f47e:	3089                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_mot0, 0);
8000f480:	4581                	li	a1,0
8000f482:	014b07b7          	lui	a5,0x14b0
8000f486:	50678513          	add	a0,a5,1286 # 14b0506 <__SHARE_RAM_segment_end__+0x330506>
8000f48a:	381d                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_mot1, 0);
8000f48c:	4581                	li	a1,0
8000f48e:	014c07b7          	lui	a5,0x14c0
8000f492:	50778513          	add	a0,a5,1287 # 14c0507 <__SHARE_RAM_segment_end__+0x340507>
8000f496:	302d                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_mot2, 0);
8000f498:	4581                	li	a1,0
8000f49a:	014d07b7          	lui	a5,0x14d0
8000f49e:	50878513          	add	a0,a5,1288 # 14d0508 <__SHARE_RAM_segment_end__+0x350508>
8000f4a2:	3839                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_mot3, 0);
8000f4a4:	4581                	li	a1,0
8000f4a6:	014e07b7          	lui	a5,0x14e0
8000f4aa:	50978513          	add	a0,a5,1289 # 14e0509 <__SHARE_RAM_segment_end__+0x360509>
8000f4ae:	3809                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_synt, 0);
8000f4b0:	4581                	li	a1,0
8000f4b2:	014a07b7          	lui	a5,0x14a0
8000f4b6:	50c78513          	add	a0,a5,1292 # 14a050c <__SHARE_RAM_segment_end__+0x32050c>
8000f4ba:	3019                	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_ptpc, 0);
8000f4bc:	4581                	li	a1,0
8000f4be:	013e07b7          	lui	a5,0x13e0
8000f4c2:	02f78513          	add	a0,a5,47 # 13e002f <__SHARE_RAM_segment_end__+0x26002f>
8000f4c6:	ffaff0ef          	jal	8000ecc0 <clock_add_to_group>
    /* Connect Group0 to CPU0 */
    clock_connect_group_to_cpu(0, 0);
8000f4ca:	4581                	li	a1,0
8000f4cc:	4501                	li	a0,0
8000f4ce:	79f010ef          	jal	8001146c <clock_connect_group_to_cpu>

    /* Add clocks to Group1 */
    clock_add_to_group(clock_cpu1, 1);
8000f4d2:	4585                	li	a1,1
8000f4d4:	000807b7          	lui	a5,0x80
8000f4d8:	00278513          	add	a0,a5,2 # 80002 <__DLM_segment_start__+0x2>
8000f4dc:	fe4ff0ef          	jal	8000ecc0 <clock_add_to_group>
    clock_add_to_group(clock_mchtmr1, 1);
8000f4e0:	4585                	li	a1,1
8000f4e2:	010907b7          	lui	a5,0x1090
8000f4e6:	00378513          	add	a0,a5,3 # 1090003 <__thread_pointer$+0xf803>
8000f4ea:	fd6ff0ef          	jal	8000ecc0 <clock_add_to_group>
    /* Connect Group1 to CPU1 */
    clock_connect_group_to_cpu(1, 1);
8000f4ee:	4585                	li	a1,1
8000f4f0:	4505                	li	a0,1
8000f4f2:	77b010ef          	jal	8001146c <clock_connect_group_to_cpu>

    /* Bump up DCDC voltage to 1275mv */
    pcfg_dcdc_set_voltage(HPM_PCFG, 1275);
8000f4f6:	4fb00593          	li	a1,1275
8000f4fa:	f40c4537          	lui	a0,0xf40c4
8000f4fe:	69c030ef          	jal	80012b9a <pcfg_dcdc_set_voltage>
    pcfg_dcdc_switch_to_dcm_mode(HPM_PCFG);
8000f502:	f40c4537          	lui	a0,0xf40c4
8000f506:	3295                	jal	8000ee6a <pcfg_dcdc_switch_to_dcm_mode>

    if (status_success != pllctl_init_int_pll_with_freq(HPM_PLLCTL, 0, BOARD_CPU_FREQ)) {
8000f508:	30a337b7          	lui	a5,0x30a33
8000f50c:	c0078613          	add	a2,a5,-1024 # 30a32c00 <__SHARE_RAM_segment_end__+0x2f8b2c00>
8000f510:	4581                	li	a1,0
8000f512:	f4100537          	lui	a0,0xf4100
8000f516:	2ba030ef          	jal	800127d0 <pllctl_init_int_pll_with_freq>
8000f51a:	87aa                	mv	a5,a0
8000f51c:	cb91                	beqz	a5,8000f530 <.L153>
        printf("Failed to set pll0_clk0 to %ldHz\n", BOARD_CPU_FREQ);
8000f51e:	30a337b7          	lui	a5,0x30a33
8000f522:	c0078593          	add	a1,a5,-1024 # 30a32c00 <__SHARE_RAM_segment_end__+0x2f8b2c00>
8000f526:	63018513          	add	a0,gp,1584 # 8000e500 <.LC27>
8000f52a:	18f010ef          	jal	80010eb8 <printf>

8000f52e <.L154>:
        while (1) {
8000f52e:	a001                	j	8000f52e <.L154>

8000f530 <.L153>:
        }
    }

    clock_set_source_divider(clock_cpu0, clk_src_pll0_clk0, 1);
8000f530:	4605                	li	a2,1
8000f532:	4585                	li	a1,1
8000f534:	4501                	li	a0,0
8000f536:	eb2ff0ef          	jal	8000ebe8 <clock_set_source_divider>
    clock_set_source_divider(clock_cpu1, clk_src_pll0_clk0, 1);
8000f53a:	4605                	li	a2,1
8000f53c:	4585                	li	a1,1
8000f53e:	000807b7          	lui	a5,0x80
8000f542:	00278513          	add	a0,a5,2 # 80002 <__DLM_segment_start__+0x2>
8000f546:	ea2ff0ef          	jal	8000ebe8 <clock_set_source_divider>
    clock_update_core_clock();
8000f54a:	fb0ff0ef          	jal	8000ecfa <clock_update_core_clock>

    clock_set_source_divider(clock_ahb, clk_src_pll1_clk1, 2); /*200m hz*/
8000f54e:	4609                	li	a2,2
8000f550:	458d                	li	a1,3
8000f552:	010007b7          	lui	a5,0x1000
8000f556:	00778513          	add	a0,a5,7 # 1000007 <_extram_size+0x7>
8000f55a:	e8eff0ef          	jal	8000ebe8 <clock_set_source_divider>
    clock_set_source_divider(clock_mchtmr0, clk_src_osc24m, 1);
8000f55e:	4605                	li	a2,1
8000f560:	4581                	li	a1,0
8000f562:	010807b7          	lui	a5,0x1080
8000f566:	00178513          	add	a0,a5,1 # 1080001 <__RAL_global_locale+0x1>
8000f56a:	e7eff0ef          	jal	8000ebe8 <clock_set_source_divider>
    clock_set_source_divider(clock_mchtmr1, clk_src_osc24m, 1);
8000f56e:	4605                	li	a2,1
8000f570:	4581                	li	a1,0
8000f572:	010907b7          	lui	a5,0x1090
8000f576:	00378513          	add	a0,a5,3 # 1090003 <__thread_pointer$+0xf803>
8000f57a:	e6eff0ef          	jal	8000ebe8 <clock_set_source_divider>
}
8000f57e:	0001                	nop
8000f580:	40f2                	lw	ra,28(sp)
8000f582:	6105                	add	sp,sp,32
8000f584:	8082                	ret

Disassembly of section .text.uart_default_config:

8000f586 <uart_default_config>:
#endif

#define HPM_UART_BAUDRATE_SCALE (1000U)

void uart_default_config(UART_Type *ptr, uart_config_t *config)
{
8000f586:	1141                	add	sp,sp,-16
8000f588:	c62a                	sw	a0,12(sp)
8000f58a:	c42e                	sw	a1,8(sp)
    (void) ptr;
    config->baudrate = 115200;
8000f58c:	47a2                	lw	a5,8(sp)
8000f58e:	6771                	lui	a4,0x1c
8000f590:	20070713          	add	a4,a4,512 # 1c200 <__FLASH_segment_used_size__+0xa624>
8000f594:	c3d8                	sw	a4,4(a5)
    config->word_length = word_length_8_bits;
8000f596:	47a2                	lw	a5,8(sp)
8000f598:	470d                	li	a4,3
8000f59a:	00e784a3          	sb	a4,9(a5)
    config->parity = parity_none;
8000f59e:	47a2                	lw	a5,8(sp)
8000f5a0:	00078523          	sb	zero,10(a5)
    config->num_of_stop_bits = stop_bits_1;
8000f5a4:	47a2                	lw	a5,8(sp)
8000f5a6:	00078423          	sb	zero,8(a5)
    config->fifo_enable = true;
8000f5aa:	47a2                	lw	a5,8(sp)
8000f5ac:	4705                	li	a4,1
8000f5ae:	00e78723          	sb	a4,14(a5)
    config->rx_fifo_level = uart_rx_fifo_trg_not_empty;
8000f5b2:	47a2                	lw	a5,8(sp)
8000f5b4:	00078623          	sb	zero,12(a5)
    config->tx_fifo_level = uart_tx_fifo_trg_not_full;
8000f5b8:	47a2                	lw	a5,8(sp)
8000f5ba:	000785a3          	sb	zero,11(a5)
    config->dma_enable = false;
8000f5be:	47a2                	lw	a5,8(sp)
8000f5c0:	000786a3          	sb	zero,13(a5)
    config->modem_config.auto_flow_ctrl_en = false;
8000f5c4:	47a2                	lw	a5,8(sp)
8000f5c6:	000787a3          	sb	zero,15(a5)
    config->modem_config.loop_back_en = false;
8000f5ca:	47a2                	lw	a5,8(sp)
8000f5cc:	00078823          	sb	zero,16(a5)
    config->modem_config.set_rts_high = false;
8000f5d0:	47a2                	lw	a5,8(sp)
8000f5d2:	000788a3          	sb	zero,17(a5)
    config->txidle_config.threshold = 10; /* 10-bit for typical UART configuration (8-N-1) */
#endif
#if defined(HPM_IP_FEATURE_UART_RX_EN) && (HPM_IP_FEATURE_UART_RX_EN == 1)
    config->rx_enable = true;
#endif
}
8000f5d6:	0001                	nop
8000f5d8:	0141                	add	sp,sp,16
8000f5da:	8082                	ret

Disassembly of section .text.uart_send_byte:

8000f5dc <uart_send_byte>:

    return status_success;
}

hpm_stat_t uart_send_byte(UART_Type *ptr, uint8_t c)
{
8000f5dc:	1101                	add	sp,sp,-32
8000f5de:	c62a                	sw	a0,12(sp)
8000f5e0:	87ae                	mv	a5,a1
8000f5e2:	00f105a3          	sb	a5,11(sp)
    uint32_t retry = 0;
8000f5e6:	ce02                	sw	zero,28(sp)

    while (!(ptr->LSR & UART_LSR_THRE_MASK)) {
8000f5e8:	a811                	j	8000f5fc <.L48>

8000f5ea <.L51>:
        if (retry > HPM_UART_DRV_RETRY_COUNT) {
8000f5ea:	4772                	lw	a4,28(sp)
8000f5ec:	6785                	lui	a5,0x1
8000f5ee:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
8000f5f2:	00e7eb63          	bltu	a5,a4,8000f608 <.L54>
            break;
        }
        retry++;
8000f5f6:	47f2                	lw	a5,28(sp)
8000f5f8:	0785                	add	a5,a5,1
8000f5fa:	ce3e                	sw	a5,28(sp)

8000f5fc <.L48>:
    while (!(ptr->LSR & UART_LSR_THRE_MASK)) {
8000f5fc:	47b2                	lw	a5,12(sp)
8000f5fe:	5bdc                	lw	a5,52(a5)
8000f600:	0207f793          	and	a5,a5,32
8000f604:	d3fd                	beqz	a5,8000f5ea <.L51>
8000f606:	a011                	j	8000f60a <.L50>

8000f608 <.L54>:
            break;
8000f608:	0001                	nop

8000f60a <.L50>:
    }

    if (retry > HPM_UART_DRV_RETRY_COUNT) {
8000f60a:	4772                	lw	a4,28(sp)
8000f60c:	6785                	lui	a5,0x1
8000f60e:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
8000f612:	00e7f463          	bgeu	a5,a4,8000f61a <.L52>
        return status_timeout;
8000f616:	478d                	li	a5,3
8000f618:	a031                	j	8000f624 <.L53>

8000f61a <.L52>:
    }

    ptr->THR = UART_THR_THR_SET(c);
8000f61a:	00b14703          	lbu	a4,11(sp)
8000f61e:	47b2                	lw	a5,12(sp)
8000f620:	d398                	sw	a4,32(a5)
    return status_success;
8000f622:	4781                	li	a5,0

8000f624 <.L53>:
}
8000f624:	853e                	mv	a0,a5
8000f626:	6105                	add	sp,sp,32
8000f628:	8082                	ret

Disassembly of section .text.femc_enable:

8000f62a <femc_enable>:
 * Enable FEMC
 *
 * @param[in] ptr FEMC base address
 */
static inline void femc_enable(FEMC_Type *ptr)
{
8000f62a:	1141                	add	sp,sp,-16
8000f62c:	c62a                	sw	a0,12(sp)
    ptr->CTRL &= ~FEMC_CTRL_DIS_MASK;
8000f62e:	47b2                	lw	a5,12(sp)
8000f630:	439c                	lw	a5,0(a5)
8000f632:	ffd7f713          	and	a4,a5,-3
8000f636:	47b2                	lw	a5,12(sp)
8000f638:	c398                	sw	a4,0(a5)
}
8000f63a:	0001                	nop
8000f63c:	0141                	add	sp,sp,16
8000f63e:	8082                	ret

Disassembly of section .text.femc_disable:

8000f640 <femc_disable>:
 * Disable FEMC
 *
 * @param[in] ptr FEMC base address
 */
static inline void femc_disable(FEMC_Type *ptr)
{
8000f640:	1141                	add	sp,sp,-16
8000f642:	c62a                	sw	a0,12(sp)
    while ((ptr->STAT0 & (uint32_t) FEMC_STAT0_IDLE_MASK) == 0) {
8000f644:	0001                	nop

8000f646 <.L3>:
8000f646:	47b2                	lw	a5,12(sp)
8000f648:	0c07a783          	lw	a5,192(a5)
8000f64c:	8b85                	and	a5,a5,1
8000f64e:	dfe5                	beqz	a5,8000f646 <.L3>
    }
    ptr->CTRL |= FEMC_CTRL_DIS_MASK;
8000f650:	47b2                	lw	a5,12(sp)
8000f652:	439c                	lw	a5,0(a5)
8000f654:	0027e713          	or	a4,a5,2
8000f658:	47b2                	lw	a5,12(sp)
8000f65a:	c398                	sw	a4,0(a5)
}
8000f65c:	0001                	nop
8000f65e:	0141                	add	sp,sp,16
8000f660:	8082                	ret

Disassembly of section .text.femc_make_cmd:

8000f662 <femc_make_cmd>:
    }
    return status_success;
}

static uint32_t femc_make_cmd(uint32_t opcode)
{
8000f662:	1141                	add	sp,sp,-16
8000f664:	c62a                	sw	a0,12(sp)
    return (opcode & ~FEMC_CMD_WRITE_FLAG) | FEMC_CMD_KEY;
8000f666:	4732                	lw	a4,12(sp)
8000f668:	a55a07b7          	lui	a5,0xa55a0
8000f66c:	8fd9                	or	a5,a5,a4
}
8000f66e:	853e                	mv	a0,a5
8000f670:	0141                	add	sp,sp,16
8000f672:	8082                	ret

Disassembly of section .text.femc_is_write_cmd:

8000f674 <femc_is_write_cmd>:

static bool femc_is_write_cmd(uint32_t opcode)
{
8000f674:	1141                	add	sp,sp,-16
8000f676:	c62a                	sw	a0,12(sp)
    return ((opcode & FEMC_CMD_WRITE_FLAG) == FEMC_CMD_WRITE_FLAG);
8000f678:	47b2                	lw	a5,12(sp)
8000f67a:	83fd                	srl	a5,a5,0x1f
8000f67c:	0ff7f793          	zext.b	a5,a5
}
8000f680:	853e                	mv	a0,a5
8000f682:	0141                	add	sp,sp,16
8000f684:	8082                	ret

Disassembly of section .text.femc_issue_ip_cmd:

8000f686 <femc_issue_ip_cmd>:

uint32_t femc_issue_ip_cmd(FEMC_Type *ptr, uint32_t base_address, femc_cmd_t *cmd)
{
8000f686:	7179                	add	sp,sp,-48
8000f688:	d606                	sw	ra,44(sp)
8000f68a:	c62a                	sw	a0,12(sp)
8000f68c:	c42e                	sw	a1,8(sp)
8000f68e:	c232                	sw	a2,4(sp)
    bool read_data = !femc_is_write_cmd(cmd->opcode);
8000f690:	4792                	lw	a5,4(sp)
8000f692:	439c                	lw	a5,0(a5)
8000f694:	853e                	mv	a0,a5
8000f696:	3ff9                	jal	8000f674 <femc_is_write_cmd>
8000f698:	87aa                	mv	a5,a0
8000f69a:	00f037b3          	snez	a5,a5
8000f69e:	0ff7f793          	zext.b	a5,a5
8000f6a2:	0017c793          	xor	a5,a5,1
8000f6a6:	0ff7f793          	zext.b	a5,a5
8000f6aa:	00f10fa3          	sb	a5,31(sp)
8000f6ae:	01f14783          	lbu	a5,31(sp)
8000f6b2:	8b85                	and	a5,a5,1
8000f6b4:	00f10fa3          	sb	a5,31(sp)
    ptr->SADDR = base_address;
8000f6b8:	47b2                	lw	a5,12(sp)
8000f6ba:	4722                	lw	a4,8(sp)
8000f6bc:	08e7a823          	sw	a4,144(a5) # a55a0090 <__FLASH_segment_end__+0x24da0090>
    if (!read_data) {
8000f6c0:	01f14783          	lbu	a5,31(sp)
8000f6c4:	0017c793          	xor	a5,a5,1
8000f6c8:	0ff7f793          	zext.b	a5,a5
8000f6cc:	c791                	beqz	a5,8000f6d8 <.L20>
        ptr->IPTX = cmd->data;
8000f6ce:	4792                	lw	a5,4(sp)
8000f6d0:	43d8                	lw	a4,4(a5)
8000f6d2:	47b2                	lw	a5,12(sp)
8000f6d4:	0ae7a023          	sw	a4,160(a5)

8000f6d8 <.L20>:
    }
    ptr->IPCMD = femc_make_cmd(cmd->opcode);
8000f6d8:	4792                	lw	a5,4(sp)
8000f6da:	439c                	lw	a5,0(a5)
8000f6dc:	853e                	mv	a0,a5
8000f6de:	3751                	jal	8000f662 <femc_make_cmd>
8000f6e0:	872a                	mv	a4,a0
8000f6e2:	47b2                	lw	a5,12(sp)
8000f6e4:	08e7ae23          	sw	a4,156(a5)

    if (femc_ip_cmd_done(ptr) != status_success) {
8000f6e8:	4532                	lw	a0,12(sp)
8000f6ea:	29b020ef          	jal	80012184 <femc_ip_cmd_done>
8000f6ee:	87aa                	mv	a5,a0
8000f6f0:	c789                	beqz	a5,8000f6fa <.L21>
        return status_femc_cmd_err;
8000f6f2:	6789                	lui	a5,0x2
8000f6f4:	32978793          	add	a5,a5,809 # 2329 <__APB_SRAM_segment_size__+0x329>
8000f6f8:	a811                	j	8000f70c <.L22>

8000f6fa <.L21>:
    }

    if (read_data) {
8000f6fa:	01f14783          	lbu	a5,31(sp)
8000f6fe:	c791                	beqz	a5,8000f70a <.L23>
        cmd->data = ptr->IPRX;
8000f700:	47b2                	lw	a5,12(sp)
8000f702:	0b07a703          	lw	a4,176(a5)
8000f706:	4792                	lw	a5,4(sp)
8000f708:	c3d8                	sw	a4,4(a5)

8000f70a <.L23>:
    }
    return status_success;
8000f70a:	4781                	li	a5,0

8000f70c <.L22>:
}
8000f70c:	853e                	mv	a0,a5
8000f70e:	50b2                	lw	ra,44(sp)
8000f710:	6145                	add	sp,sp,48
8000f712:	8082                	ret

Disassembly of section .text.femc_default_config:

8000f714 <femc_default_config>:

void femc_default_config(FEMC_Type *ptr, femc_config_t *config)
{
8000f714:	1101                	add	sp,sp,-32
8000f716:	c62a                	sw	a0,12(sp)
8000f718:	c42e                	sw	a1,8(sp)
    (void) ptr;
    femc_axi_q_weight_t *q;
    config->dqs = FEMC_DQS_FROM_PAD;
8000f71a:	47a2                	lw	a5,8(sp)
8000f71c:	4705                	li	a4,1
8000f71e:	00e78023          	sb	a4,0(a5)
    config->cmd_timeout = 0;
8000f722:	47a2                	lw	a5,8(sp)
8000f724:	000780a3          	sb	zero,1(a5)
    config->bus_timeout = 0x10;
8000f728:	47a2                	lw	a5,8(sp)
8000f72a:	4741                	li	a4,16
8000f72c:	00e78123          	sb	a4,2(a5)
    q = &config->axi_q_weight[FEMC_AXI_Q_A];
8000f730:	47a2                	lw	a5,8(sp)
8000f732:	078d                	add	a5,a5,3
8000f734:	ce3e                	sw	a5,28(sp)
    q->enable = true;
8000f736:	47f2                	lw	a5,28(sp)
8000f738:	4705                	li	a4,1
8000f73a:	00e78023          	sb	a4,0(a5)
    q->qos = 4;
8000f73e:	47f2                	lw	a5,28(sp)
8000f740:	4711                	li	a4,4
8000f742:	00e780a3          	sb	a4,1(a5)
    q->age = 2;
8000f746:	47f2                	lw	a5,28(sp)
8000f748:	4709                	li	a4,2
8000f74a:	00e78123          	sb	a4,2(a5)
    q->slave_hit = 0x5;
8000f74e:	47f2                	lw	a5,28(sp)
8000f750:	4715                	li	a4,5
8000f752:	00e78223          	sb	a4,4(a5)
    q->slave_hit_wo_rw = 0x3;
8000f756:	47f2                	lw	a5,28(sp)
8000f758:	470d                	li	a4,3
8000f75a:	00e781a3          	sb	a4,3(a5)

    q = &config->axi_q_weight[FEMC_AXI_Q_B];
8000f75e:	47a2                	lw	a5,8(sp)
8000f760:	07a9                	add	a5,a5,10
8000f762:	ce3e                	sw	a5,28(sp)
    q->enable = true;
8000f764:	47f2                	lw	a5,28(sp)
8000f766:	4705                	li	a4,1
8000f768:	00e78023          	sb	a4,0(a5)
    q->qos = 4;
8000f76c:	47f2                	lw	a5,28(sp)
8000f76e:	4711                	li	a4,4
8000f770:	00e780a3          	sb	a4,1(a5)
    q->age = 2;
8000f774:	47f2                	lw	a5,28(sp)
8000f776:	4709                	li	a4,2
8000f778:	00e78123          	sb	a4,2(a5)
    q->page_hit = 0x5;
8000f77c:	47f2                	lw	a5,28(sp)
8000f77e:	4715                	li	a4,5
8000f780:	00e782a3          	sb	a4,5(a5)
    q->slave_hit_wo_rw = 0x3;
8000f784:	47f2                	lw	a5,28(sp)
8000f786:	470d                	li	a4,3
8000f788:	00e781a3          	sb	a4,3(a5)
    q->bank_rotation = 0x6;
8000f78c:	47f2                	lw	a5,28(sp)
8000f78e:	4719                	li	a4,6
8000f790:	00e78323          	sb	a4,6(a5)
}
8000f794:	0001                	nop
8000f796:	6105                	add	sp,sp,32
8000f798:	8082                	ret

Disassembly of section .text.femc_init:

8000f79a <femc_init>:
    config->cmd_data_width = 4;
    config->auto_refresh_cmd_count = 8;
}

void femc_init(FEMC_Type *ptr, femc_config_t *config)
{
8000f79a:	7179                	add	sp,sp,-48
8000f79c:	d606                	sw	ra,44(sp)
8000f79e:	c62a                	sw	a0,12(sp)
8000f7a0:	c42e                	sw	a1,8(sp)
    femc_axi_q_weight_t *q;

    ptr->BR[FEMC_BR_BASE0] = 0;
8000f7a2:	47b2                	lw	a5,12(sp)
8000f7a4:	0007a823          	sw	zero,16(a5)
    ptr->BR[FEMC_BR_BASE1] = 0;
8000f7a8:	47b2                	lw	a5,12(sp)
8000f7aa:	0007aa23          	sw	zero,20(a5)
    ptr->BR[FEMC_BR_BASE6] = 0;
8000f7ae:	47b2                	lw	a5,12(sp)
8000f7b0:	0207a423          	sw	zero,40(a5)
#if defined (HPM_IP_FEATURE_FEMC_SRAM_CS1_CS2) && HPM_IP_FEATURE_FEMC_SRAM_CS1_CS2
    ptr->BR2[FEMC_BR2_BASE0] = 0;
    ptr->BR2[FEMC_BR2_BASE1] = 0;
#endif
    femc_sw_reset(ptr);
8000f7b4:	4532                	lw	a0,12(sp)
8000f7b6:	153020ef          	jal	80012108 <femc_sw_reset>
    femc_disable(ptr);
8000f7ba:	4532                	lw	a0,12(sp)
8000f7bc:	3551                	jal	8000f640 <femc_disable>
    ptr->CTRL |= FEMC_CTRL_BTO_SET(config->bus_timeout)
8000f7be:	47b2                	lw	a5,12(sp)
8000f7c0:	4398                	lw	a4,0(a5)
8000f7c2:	47a2                	lw	a5,8(sp)
8000f7c4:	0027c783          	lbu	a5,2(a5)
8000f7c8:	01879693          	sll	a3,a5,0x18
8000f7cc:	1f0007b7          	lui	a5,0x1f000
8000f7d0:	8efd                	and	a3,a3,a5
        | FEMC_CTRL_CTO_SET(config->cmd_timeout)
8000f7d2:	47a2                	lw	a5,8(sp)
8000f7d4:	0017c783          	lbu	a5,1(a5) # 1f000001 <__SHARE_RAM_segment_end__+0x1de80001>
8000f7d8:	01079613          	sll	a2,a5,0x10
8000f7dc:	00ff07b7          	lui	a5,0xff0
8000f7e0:	8ff1                	and	a5,a5,a2
8000f7e2:	8edd                	or	a3,a3,a5
        | FEMC_CTRL_DQS_SET(config->dqs);
8000f7e4:	47a2                	lw	a5,8(sp)
8000f7e6:	0007c783          	lbu	a5,0(a5) # ff0000 <__SDRAM_segment_size__+0x3f0000>
8000f7ea:	078a                	sll	a5,a5,0x2
8000f7ec:	8b91                	and	a5,a5,4
8000f7ee:	8fd5                	or	a5,a5,a3
    ptr->CTRL |= FEMC_CTRL_BTO_SET(config->bus_timeout)
8000f7f0:	8f5d                	or	a4,a4,a5
8000f7f2:	47b2                	lw	a5,12(sp)
8000f7f4:	c398                	sw	a4,0(a5)

    q = &config->axi_q_weight[FEMC_AXI_Q_A];
8000f7f6:	47a2                	lw	a5,8(sp)
8000f7f8:	078d                	add	a5,a5,3
8000f7fa:	ce3e                	sw	a5,28(sp)
    if (q->enable) {
8000f7fc:	47f2                	lw	a5,28(sp)
8000f7fe:	0007c783          	lbu	a5,0(a5)
8000f802:	c3b1                	beqz	a5,8000f846 <.L27>
        ptr->BMW0 = FEMC_BMW0_QOS_SET(q->qos)
8000f804:	47f2                	lw	a5,28(sp)
8000f806:	0017c783          	lbu	a5,1(a5)
8000f80a:	00f7f713          	and	a4,a5,15
            | FEMC_BMW0_AGE_SET(q->age)
8000f80e:	47f2                	lw	a5,28(sp)
8000f810:	0027c783          	lbu	a5,2(a5)
8000f814:	0792                	sll	a5,a5,0x4
8000f816:	0ff7f793          	zext.b	a5,a5
8000f81a:	8f5d                	or	a4,a4,a5
            | FEMC_BMW0_SH_SET(q->slave_hit)
8000f81c:	47f2                	lw	a5,28(sp)
8000f81e:	0047c783          	lbu	a5,4(a5)
8000f822:	00879693          	sll	a3,a5,0x8
8000f826:	67c1                	lui	a5,0x10
8000f828:	17fd                	add	a5,a5,-1 # ffff <__AHB_SRAM_segment_size__+0x7fff>
8000f82a:	8ff5                	and	a5,a5,a3
8000f82c:	8f5d                	or	a4,a4,a5
            | FEMC_BMW0_RWS_SET(q->slave_hit_wo_rw);
8000f82e:	47f2                	lw	a5,28(sp)
8000f830:	0037c783          	lbu	a5,3(a5)
8000f834:	01079693          	sll	a3,a5,0x10
8000f838:	00ff07b7          	lui	a5,0xff0
8000f83c:	8ff5                	and	a5,a5,a3
8000f83e:	8f5d                	or	a4,a4,a5
        ptr->BMW0 = FEMC_BMW0_QOS_SET(q->qos)
8000f840:	47b2                	lw	a5,12(sp)
8000f842:	c798                	sw	a4,8(a5)
8000f844:	a021                	j	8000f84c <.L28>

8000f846 <.L27>:
    } else {
        ptr->BMW0 = 0;
8000f846:	47b2                	lw	a5,12(sp)
8000f848:	0007a423          	sw	zero,8(a5) # ff0008 <__SDRAM_segment_size__+0x3f0008>

8000f84c <.L28>:
    }

    q = &config->axi_q_weight[FEMC_AXI_Q_B];
8000f84c:	47a2                	lw	a5,8(sp)
8000f84e:	07a9                	add	a5,a5,10
8000f850:	ce3e                	sw	a5,28(sp)
    if (q->enable) {
8000f852:	47f2                	lw	a5,28(sp)
8000f854:	0007c783          	lbu	a5,0(a5)
8000f858:	c7b9                	beqz	a5,8000f8a6 <.L29>
        ptr->BMW1 = FEMC_BMW1_QOS_SET(q->qos)
8000f85a:	47f2                	lw	a5,28(sp)
8000f85c:	0017c783          	lbu	a5,1(a5)
8000f860:	00f7f713          	and	a4,a5,15
            | FEMC_BMW1_AGE_SET(q->age)
8000f864:	47f2                	lw	a5,28(sp)
8000f866:	0027c783          	lbu	a5,2(a5)
8000f86a:	0792                	sll	a5,a5,0x4
8000f86c:	0ff7f793          	zext.b	a5,a5
8000f870:	8f5d                	or	a4,a4,a5
            | FEMC_BMW1_PH_SET(q->page_hit)
8000f872:	47f2                	lw	a5,28(sp)
8000f874:	0057c783          	lbu	a5,5(a5)
8000f878:	00879693          	sll	a3,a5,0x8
8000f87c:	67c1                	lui	a5,0x10
8000f87e:	17fd                	add	a5,a5,-1 # ffff <__AHB_SRAM_segment_size__+0x7fff>
8000f880:	8ff5                	and	a5,a5,a3
8000f882:	8f5d                	or	a4,a4,a5
            | FEMC_BMW1_BR_SET(q->bank_rotation)
8000f884:	47f2                	lw	a5,28(sp)
8000f886:	0067c783          	lbu	a5,6(a5)
8000f88a:	07e2                	sll	a5,a5,0x18
8000f88c:	8f5d                	or	a4,a4,a5
            | FEMC_BMW1_RWS_SET(q->slave_hit_wo_rw);
8000f88e:	47f2                	lw	a5,28(sp)
8000f890:	0037c783          	lbu	a5,3(a5)
8000f894:	01079693          	sll	a3,a5,0x10
8000f898:	00ff07b7          	lui	a5,0xff0
8000f89c:	8ff5                	and	a5,a5,a3
8000f89e:	8f5d                	or	a4,a4,a5
        ptr->BMW1 = FEMC_BMW1_QOS_SET(q->qos)
8000f8a0:	47b2                	lw	a5,12(sp)
8000f8a2:	c7d8                	sw	a4,12(a5)
8000f8a4:	a021                	j	8000f8ac <.L30>

8000f8a6 <.L29>:
    } else {
        ptr->BMW1 = 0;
8000f8a6:	47b2                	lw	a5,12(sp)
8000f8a8:	0007a623          	sw	zero,12(a5) # ff000c <__SDRAM_segment_size__+0x3f000c>

8000f8ac <.L30>:
    }

    femc_enable(ptr);
8000f8ac:	4532                	lw	a0,12(sp)
8000f8ae:	3bb5                	jal	8000f62a <femc_enable>
}
8000f8b0:	0001                	nop
8000f8b2:	50b2                	lw	ra,44(sp)
8000f8b4:	6145                	add	sp,sp,48
8000f8b6:	8082                	ret

Disassembly of section .text.femc_convert_actual_size_to_memory_size:

8000f8b8 <femc_convert_actual_size_to_memory_size>:

static uint8_t femc_convert_actual_size_to_memory_size(uint32_t size_in_kb)
{
8000f8b8:	1101                	add	sp,sp,-32
8000f8ba:	c62a                	sw	a0,12(sp)
    uint8_t size = 0;
8000f8bc:	00010fa3          	sb	zero,31(sp)
    if (size_in_kb == 4) {
8000f8c0:	4732                	lw	a4,12(sp)
8000f8c2:	4791                	li	a5,4
8000f8c4:	00f71463          	bne	a4,a5,8000f8cc <.L32>
        return 0;
8000f8c8:	4781                	li	a5,0
8000f8ca:	a82d                	j	8000f904 <.L33>

8000f8cc <.L32>:
    }

    if (size_in_kb > 2 * 1 << 20) {
8000f8cc:	4732                	lw	a4,12(sp)
8000f8ce:	002007b7          	lui	a5,0x200
8000f8d2:	00e7f463          	bgeu	a5,a4,8000f8da <.L34>
        return 0x1F;
8000f8d6:	47fd                	li	a5,31
8000f8d8:	a035                	j	8000f904 <.L33>

8000f8da <.L34>:
    }

    size = 1;
8000f8da:	4785                	li	a5,1
8000f8dc:	00f10fa3          	sb	a5,31(sp)
    size_in_kb >>= 3;
8000f8e0:	47b2                	lw	a5,12(sp)
8000f8e2:	838d                	srl	a5,a5,0x3
8000f8e4:	c63e                	sw	a5,12(sp)
    while (size_in_kb > 1) {
8000f8e6:	a809                	j	8000f8f8 <.L35>

8000f8e8 <.L36>:
        size_in_kb >>= 1;
8000f8e8:	47b2                	lw	a5,12(sp)
8000f8ea:	8385                	srl	a5,a5,0x1
8000f8ec:	c63e                	sw	a5,12(sp)
        size++;
8000f8ee:	01f14783          	lbu	a5,31(sp)
8000f8f2:	0785                	add	a5,a5,1 # 200001 <__AXI_SRAM_segment_size__+0x140001>
8000f8f4:	00f10fa3          	sb	a5,31(sp)

8000f8f8 <.L35>:
    while (size_in_kb > 1) {
8000f8f8:	4732                	lw	a4,12(sp)
8000f8fa:	4785                	li	a5,1
8000f8fc:	fee7e6e3          	bltu	a5,a4,8000f8e8 <.L36>
    }
    return size;
8000f900:	01f14783          	lbu	a5,31(sp)

8000f904 <.L33>:
}
8000f904:	853e                	mv	a0,a5
8000f906:	6105                	add	sp,sp,32
8000f908:	8082                	ret

Disassembly of section .text.ns2cycle:

8000f90a <ns2cycle>:
        return FEMC_SDRAM_MAX_BURST_LENGTH_IN_BYTE + 1;
    }
}

static uint32_t ns2cycle(uint32_t freq_in_hz, uint32_t ns, uint32_t max_cycle)
{
8000f90a:	1101                	add	sp,sp,-32
8000f90c:	c62a                	sw	a0,12(sp)
8000f90e:	c42e                	sw	a1,8(sp)
8000f910:	c232                	sw	a2,4(sp)
    uint32_t ns_per_cycle;
    uint32_t cycle;

    ns_per_cycle = 1000000000 / freq_in_hz;
8000f912:	3b9ad7b7          	lui	a5,0x3b9ad
8000f916:	a0078713          	add	a4,a5,-1536 # 3b9aca00 <__SHARE_RAM_segment_end__+0x3a82ca00>
8000f91a:	47b2                	lw	a5,12(sp)
8000f91c:	02f757b3          	divu	a5,a4,a5
8000f920:	cc3e                	sw	a5,24(sp)
    cycle = ns / ns_per_cycle;
8000f922:	4722                	lw	a4,8(sp)
8000f924:	47e2                	lw	a5,24(sp)
8000f926:	02f757b3          	divu	a5,a4,a5
8000f92a:	ce3e                	sw	a5,28(sp)
    if (cycle > max_cycle) {
8000f92c:	4772                	lw	a4,28(sp)
8000f92e:	4792                	lw	a5,4(sp)
8000f930:	00e7f463          	bgeu	a5,a4,8000f938 <.L46>
        cycle = max_cycle;
8000f934:	4792                	lw	a5,4(sp)
8000f936:	ce3e                	sw	a5,28(sp)

8000f938 <.L46>:
    }
    return cycle;
8000f938:	47f2                	lw	a5,28(sp)
}
8000f93a:	853e                	mv	a0,a5
8000f93c:	6105                	add	sp,sp,32
8000f93e:	8082                	ret

Disassembly of section .text.read_pmp_cfg:

8000f940 <read_pmp_cfg>:

#define PMP_ENTRY_MAX 16
#define PMA_ENTRY_MAX 16

uint32_t read_pmp_cfg(uint32_t idx)
{
8000f940:	7179                	add	sp,sp,-48
8000f942:	c62a                	sw	a0,12(sp)
    uint32_t pmp_cfg = 0;
8000f944:	d602                	sw	zero,44(sp)
    switch (idx) {
8000f946:	4732                	lw	a4,12(sp)
8000f948:	478d                	li	a5,3
8000f94a:	04f70763          	beq	a4,a5,8000f998 <.L2>
8000f94e:	4732                	lw	a4,12(sp)
8000f950:	478d                	li	a5,3
8000f952:	04e7e963          	bltu	a5,a4,8000f9a4 <.L9>
8000f956:	4732                	lw	a4,12(sp)
8000f958:	4789                	li	a5,2
8000f95a:	02f70963          	beq	a4,a5,8000f98c <.L4>
8000f95e:	4732                	lw	a4,12(sp)
8000f960:	4789                	li	a5,2
8000f962:	04e7e163          	bltu	a5,a4,8000f9a4 <.L9>
8000f966:	47b2                	lw	a5,12(sp)
8000f968:	c791                	beqz	a5,8000f974 <.L5>
8000f96a:	4732                	lw	a4,12(sp)
8000f96c:	4785                	li	a5,1
8000f96e:	00f70963          	beq	a4,a5,8000f980 <.L6>
    case 3:
        pmp_cfg = read_csr(CSR_PMPCFG3);
        break;
    default:
        /* Do nothing */
        break;
8000f972:	a80d                	j	8000f9a4 <.L9>

8000f974 <.L5>:
        pmp_cfg = read_csr(CSR_PMPCFG0);
8000f974:	3a0027f3          	csrr	a5,pmpcfg0
8000f978:	ce3e                	sw	a5,28(sp)
8000f97a:	47f2                	lw	a5,28(sp)

8000f97c <.LBE2>:
8000f97c:	d63e                	sw	a5,44(sp)
        break;
8000f97e:	a025                	j	8000f9a6 <.L7>

8000f980 <.L6>:
        pmp_cfg = read_csr(CSR_PMPCFG1);
8000f980:	3a1027f3          	csrr	a5,pmpcfg1
8000f984:	d03e                	sw	a5,32(sp)
8000f986:	5782                	lw	a5,32(sp)

8000f988 <.LBE3>:
8000f988:	d63e                	sw	a5,44(sp)
        break;
8000f98a:	a831                	j	8000f9a6 <.L7>

8000f98c <.L4>:
        pmp_cfg = read_csr(CSR_PMPCFG2);
8000f98c:	3a2027f3          	csrr	a5,pmpcfg2
8000f990:	d23e                	sw	a5,36(sp)
8000f992:	5792                	lw	a5,36(sp)

8000f994 <.LBE4>:
8000f994:	d63e                	sw	a5,44(sp)
        break;
8000f996:	a801                	j	8000f9a6 <.L7>

8000f998 <.L2>:
        pmp_cfg = read_csr(CSR_PMPCFG3);
8000f998:	3a3027f3          	csrr	a5,pmpcfg3
8000f99c:	d43e                	sw	a5,40(sp)
8000f99e:	57a2                	lw	a5,40(sp)

8000f9a0 <.LBE5>:
8000f9a0:	d63e                	sw	a5,44(sp)
        break;
8000f9a2:	a011                	j	8000f9a6 <.L7>

8000f9a4 <.L9>:
        break;
8000f9a4:	0001                	nop

8000f9a6 <.L7>:
    }
    return pmp_cfg;
8000f9a6:	57b2                	lw	a5,44(sp)
}
8000f9a8:	853e                	mv	a0,a5
8000f9aa:	6145                	add	sp,sp,48
8000f9ac:	8082                	ret

Disassembly of section .text.write_pmp_addr:

8000f9ae <write_pmp_addr>:
        break;
    }
}

void write_pmp_addr(uint32_t value, uint32_t idx)
{
8000f9ae:	1141                	add	sp,sp,-16
8000f9b0:	c62a                	sw	a0,12(sp)
8000f9b2:	c42e                	sw	a1,8(sp)
    switch (idx) {
8000f9b4:	4722                	lw	a4,8(sp)
8000f9b6:	47bd                	li	a5,15
8000f9b8:	08e7ea63          	bltu	a5,a4,8000fa4c <.L38>
8000f9bc:	47a2                	lw	a5,8(sp)
8000f9be:	00279713          	sll	a4,a5,0x2
8000f9c2:	8c818793          	add	a5,gp,-1848 # 8000d798 <.L21>
8000f9c6:	97ba                	add	a5,a5,a4
8000f9c8:	439c                	lw	a5,0(a5)
8000f9ca:	8782                	jr	a5

8000f9cc <.L36>:
    case 0:
        write_csr(CSR_PMPADDR0, value);
8000f9cc:	47b2                	lw	a5,12(sp)
8000f9ce:	3b079073          	csrw	pmpaddr0,a5
        break;
8000f9d2:	a8b5                	j	8000fa4e <.L37>

8000f9d4 <.L35>:
    case 1:
        write_csr(CSR_PMPADDR1, value);
8000f9d4:	47b2                	lw	a5,12(sp)
8000f9d6:	3b179073          	csrw	pmpaddr1,a5
        break;
8000f9da:	a895                	j	8000fa4e <.L37>

8000f9dc <.L34>:
    case 2:
        write_csr(CSR_PMPADDR2, value);
8000f9dc:	47b2                	lw	a5,12(sp)
8000f9de:	3b279073          	csrw	pmpaddr2,a5
        break;
8000f9e2:	a0b5                	j	8000fa4e <.L37>

8000f9e4 <.L33>:
    case 3:
        write_csr(CSR_PMPADDR3, value);
8000f9e4:	47b2                	lw	a5,12(sp)
8000f9e6:	3b379073          	csrw	pmpaddr3,a5
        break;
8000f9ea:	a095                	j	8000fa4e <.L37>

8000f9ec <.L32>:
    case 4:
        write_csr(CSR_PMPADDR4, value);
8000f9ec:	47b2                	lw	a5,12(sp)
8000f9ee:	3b479073          	csrw	pmpaddr4,a5
        break;
8000f9f2:	a8b1                	j	8000fa4e <.L37>

8000f9f4 <.L31>:
    case 5:
        write_csr(CSR_PMPADDR5, value);
8000f9f4:	47b2                	lw	a5,12(sp)
8000f9f6:	3b579073          	csrw	pmpaddr5,a5
        break;
8000f9fa:	a891                	j	8000fa4e <.L37>

8000f9fc <.L30>:
    case 6:
        write_csr(CSR_PMPADDR6, value);
8000f9fc:	47b2                	lw	a5,12(sp)
8000f9fe:	3b679073          	csrw	pmpaddr6,a5
        break;
8000fa02:	a0b1                	j	8000fa4e <.L37>

8000fa04 <.L29>:
    case 7:
        write_csr(CSR_PMPADDR7, value);
8000fa04:	47b2                	lw	a5,12(sp)
8000fa06:	3b779073          	csrw	pmpaddr7,a5
        break;
8000fa0a:	a091                	j	8000fa4e <.L37>

8000fa0c <.L28>:
    case 8:
        write_csr(CSR_PMPADDR8, value);
8000fa0c:	47b2                	lw	a5,12(sp)
8000fa0e:	3b879073          	csrw	pmpaddr8,a5
        break;
8000fa12:	a835                	j	8000fa4e <.L37>

8000fa14 <.L27>:
    case 9:
        write_csr(CSR_PMPADDR9, value);
8000fa14:	47b2                	lw	a5,12(sp)
8000fa16:	3b979073          	csrw	pmpaddr9,a5
        break;
8000fa1a:	a815                	j	8000fa4e <.L37>

8000fa1c <.L26>:
    case 10:
        write_csr(CSR_PMPADDR10, value);
8000fa1c:	47b2                	lw	a5,12(sp)
8000fa1e:	3ba79073          	csrw	pmpaddr10,a5
        break;
8000fa22:	a035                	j	8000fa4e <.L37>

8000fa24 <.L25>:
    case 11:
        write_csr(CSR_PMPADDR11, value);
8000fa24:	47b2                	lw	a5,12(sp)
8000fa26:	3bb79073          	csrw	pmpaddr11,a5
        break;
8000fa2a:	a015                	j	8000fa4e <.L37>

8000fa2c <.L24>:
    case 12:
        write_csr(CSR_PMPADDR12, value);
8000fa2c:	47b2                	lw	a5,12(sp)
8000fa2e:	3bc79073          	csrw	pmpaddr12,a5
        break;
8000fa32:	a831                	j	8000fa4e <.L37>

8000fa34 <.L23>:
    case 13:
        write_csr(CSR_PMPADDR13, value);
8000fa34:	47b2                	lw	a5,12(sp)
8000fa36:	3bd79073          	csrw	pmpaddr13,a5
        break;
8000fa3a:	a811                	j	8000fa4e <.L37>

8000fa3c <.L22>:
    case 14:
        write_csr(CSR_PMPADDR14, value);
8000fa3c:	47b2                	lw	a5,12(sp)
8000fa3e:	3be79073          	csrw	pmpaddr14,a5
        break;
8000fa42:	a031                	j	8000fa4e <.L37>

8000fa44 <.L20>:
    case 15:
        write_csr(CSR_PMPADDR15, value);
8000fa44:	47b2                	lw	a5,12(sp)
8000fa46:	3bf79073          	csrw	pmpaddr15,a5
        break;
8000fa4a:	a011                	j	8000fa4e <.L37>

8000fa4c <.L38>:
    default:
        /* Do nothing */
        break;
8000fa4c:	0001                	nop

8000fa4e <.L37>:
    }
}
8000fa4e:	0001                	nop
8000fa50:	0141                	add	sp,sp,16
8000fa52:	8082                	ret

Disassembly of section .text.read_pma_cfg:

8000fa54 <read_pma_cfg>:
    return status_success;
}

#if (!defined(PMP_SUPPORT_PMA)) || (defined(PMP_SUPPORT_PMA) && (PMP_SUPPORT_PMA == 1))
uint32_t read_pma_cfg(uint32_t idx)
{
8000fa54:	7179                	add	sp,sp,-48
8000fa56:	c62a                	sw	a0,12(sp)
    uint32_t pma_cfg = 0;
8000fa58:	d602                	sw	zero,44(sp)
    switch (idx) {
8000fa5a:	4732                	lw	a4,12(sp)
8000fa5c:	478d                	li	a5,3
8000fa5e:	04f70763          	beq	a4,a5,8000faac <.L72>
8000fa62:	4732                	lw	a4,12(sp)
8000fa64:	478d                	li	a5,3
8000fa66:	04e7e963          	bltu	a5,a4,8000fab8 <.L79>
8000fa6a:	4732                	lw	a4,12(sp)
8000fa6c:	4789                	li	a5,2
8000fa6e:	02f70963          	beq	a4,a5,8000faa0 <.L74>
8000fa72:	4732                	lw	a4,12(sp)
8000fa74:	4789                	li	a5,2
8000fa76:	04e7e163          	bltu	a5,a4,8000fab8 <.L79>
8000fa7a:	47b2                	lw	a5,12(sp)
8000fa7c:	c791                	beqz	a5,8000fa88 <.L75>
8000fa7e:	4732                	lw	a4,12(sp)
8000fa80:	4785                	li	a5,1
8000fa82:	00f70963          	beq	a4,a5,8000fa94 <.L76>
    case 3:
        pma_cfg = read_csr(CSR_PMACFG3);
        break;
    default:
        /* Do nothing */
        break;
8000fa86:	a80d                	j	8000fab8 <.L79>

8000fa88 <.L75>:
        pma_cfg = read_csr(CSR_PMACFG0);
8000fa88:	bc0027f3          	csrr	a5,0xbc0
8000fa8c:	ce3e                	sw	a5,28(sp)
8000fa8e:	47f2                	lw	a5,28(sp)

8000fa90 <.LBE24>:
8000fa90:	d63e                	sw	a5,44(sp)
        break;
8000fa92:	a025                	j	8000faba <.L77>

8000fa94 <.L76>:
        pma_cfg = read_csr(CSR_PMACFG1);
8000fa94:	bc1027f3          	csrr	a5,0xbc1
8000fa98:	d03e                	sw	a5,32(sp)
8000fa9a:	5782                	lw	a5,32(sp)

8000fa9c <.LBE25>:
8000fa9c:	d63e                	sw	a5,44(sp)
        break;
8000fa9e:	a831                	j	8000faba <.L77>

8000faa0 <.L74>:
        pma_cfg = read_csr(CSR_PMACFG2);
8000faa0:	bc2027f3          	csrr	a5,0xbc2
8000faa4:	d23e                	sw	a5,36(sp)
8000faa6:	5792                	lw	a5,36(sp)

8000faa8 <.LBE26>:
8000faa8:	d63e                	sw	a5,44(sp)
        break;
8000faaa:	a801                	j	8000faba <.L77>

8000faac <.L72>:
        pma_cfg = read_csr(CSR_PMACFG3);
8000faac:	bc3027f3          	csrr	a5,0xbc3
8000fab0:	d43e                	sw	a5,40(sp)
8000fab2:	57a2                	lw	a5,40(sp)

8000fab4 <.LBE27>:
8000fab4:	d63e                	sw	a5,44(sp)
        break;
8000fab6:	a011                	j	8000faba <.L77>

8000fab8 <.L79>:
        break;
8000fab8:	0001                	nop

8000faba <.L77>:
    }
    return pma_cfg;
8000faba:	57b2                	lw	a5,44(sp)
}
8000fabc:	853e                	mv	a0,a5
8000fabe:	6145                	add	sp,sp,48
8000fac0:	8082                	ret

Disassembly of section .text.write_pma_addr:

8000fac2 <write_pma_addr>:
        /* Do nothing */
        break;
    }
}
void write_pma_addr(uint32_t value, uint32_t idx)
{
8000fac2:	1141                	add	sp,sp,-16
8000fac4:	c62a                	sw	a0,12(sp)
8000fac6:	c42e                	sw	a1,8(sp)
    switch (idx) {
8000fac8:	4722                	lw	a4,8(sp)
8000faca:	47bd                	li	a5,15
8000facc:	08e7ea63          	bltu	a5,a4,8000fb60 <.L108>
8000fad0:	47a2                	lw	a5,8(sp)
8000fad2:	00279713          	sll	a4,a5,0x2
8000fad6:	90818793          	add	a5,gp,-1784 # 8000d7d8 <.L91>
8000fada:	97ba                	add	a5,a5,a4
8000fadc:	439c                	lw	a5,0(a5)
8000fade:	8782                	jr	a5

8000fae0 <.L106>:
    case 0:
        write_csr(CSR_PMAADDR0, value);
8000fae0:	47b2                	lw	a5,12(sp)
8000fae2:	bd079073          	csrw	0xbd0,a5
        break;
8000fae6:	a8b5                	j	8000fb62 <.L107>

8000fae8 <.L105>:
    case 1:
        write_csr(CSR_PMAADDR1, value);
8000fae8:	47b2                	lw	a5,12(sp)
8000faea:	bd179073          	csrw	0xbd1,a5
        break;
8000faee:	a895                	j	8000fb62 <.L107>

8000faf0 <.L104>:
    case 2:
        write_csr(CSR_PMAADDR2, value);
8000faf0:	47b2                	lw	a5,12(sp)
8000faf2:	bd279073          	csrw	0xbd2,a5
        break;
8000faf6:	a0b5                	j	8000fb62 <.L107>

8000faf8 <.L103>:
    case 3:
        write_csr(CSR_PMAADDR3, value);
8000faf8:	47b2                	lw	a5,12(sp)
8000fafa:	bd379073          	csrw	0xbd3,a5
        break;
8000fafe:	a095                	j	8000fb62 <.L107>

8000fb00 <.L102>:
    case 4:
        write_csr(CSR_PMAADDR4, value);
8000fb00:	47b2                	lw	a5,12(sp)
8000fb02:	bd479073          	csrw	0xbd4,a5
        break;
8000fb06:	a8b1                	j	8000fb62 <.L107>

8000fb08 <.L101>:
    case 5:
        write_csr(CSR_PMAADDR5, value);
8000fb08:	47b2                	lw	a5,12(sp)
8000fb0a:	bd579073          	csrw	0xbd5,a5
        break;
8000fb0e:	a891                	j	8000fb62 <.L107>

8000fb10 <.L100>:
    case 6:
        write_csr(CSR_PMAADDR6, value);
8000fb10:	47b2                	lw	a5,12(sp)
8000fb12:	bd679073          	csrw	0xbd6,a5
        break;
8000fb16:	a0b1                	j	8000fb62 <.L107>

8000fb18 <.L99>:
    case 7:
        write_csr(CSR_PMAADDR7, value);
8000fb18:	47b2                	lw	a5,12(sp)
8000fb1a:	bd779073          	csrw	0xbd7,a5
        break;
8000fb1e:	a091                	j	8000fb62 <.L107>

8000fb20 <.L98>:
    case 8:
        write_csr(CSR_PMAADDR8, value);
8000fb20:	47b2                	lw	a5,12(sp)
8000fb22:	bd879073          	csrw	0xbd8,a5
        break;
8000fb26:	a835                	j	8000fb62 <.L107>

8000fb28 <.L97>:
    case 9:
        write_csr(CSR_PMAADDR9, value);
8000fb28:	47b2                	lw	a5,12(sp)
8000fb2a:	bd979073          	csrw	0xbd9,a5
        break;
8000fb2e:	a815                	j	8000fb62 <.L107>

8000fb30 <.L96>:
    case 10:
        write_csr(CSR_PMAADDR10, value);
8000fb30:	47b2                	lw	a5,12(sp)
8000fb32:	bda79073          	csrw	0xbda,a5
        break;
8000fb36:	a035                	j	8000fb62 <.L107>

8000fb38 <.L95>:
    case 11:
        write_csr(CSR_PMAADDR11, value);
8000fb38:	47b2                	lw	a5,12(sp)
8000fb3a:	bdb79073          	csrw	0xbdb,a5
        break;
8000fb3e:	a015                	j	8000fb62 <.L107>

8000fb40 <.L94>:
    case 12:
        write_csr(CSR_PMAADDR12, value);
8000fb40:	47b2                	lw	a5,12(sp)
8000fb42:	bdc79073          	csrw	0xbdc,a5
        break;
8000fb46:	a831                	j	8000fb62 <.L107>

8000fb48 <.L93>:
    case 13:
        write_csr(CSR_PMAADDR13, value);
8000fb48:	47b2                	lw	a5,12(sp)
8000fb4a:	bdd79073          	csrw	0xbdd,a5
        break;
8000fb4e:	a811                	j	8000fb62 <.L107>

8000fb50 <.L92>:
    case 14:
        write_csr(CSR_PMAADDR14, value);
8000fb50:	47b2                	lw	a5,12(sp)
8000fb52:	bde79073          	csrw	0xbde,a5
        break;
8000fb56:	a031                	j	8000fb62 <.L107>

8000fb58 <.L90>:
    case 15:
        write_csr(CSR_PMAADDR15, value);
8000fb58:	47b2                	lw	a5,12(sp)
8000fb5a:	bdf79073          	csrw	0xbdf,a5
        break;
8000fb5e:	a011                	j	8000fb62 <.L107>

8000fb60 <.L108>:
    default:
        /* Do nothing */
        break;
8000fb60:	0001                	nop

8000fb62 <.L107>:
    }
}
8000fb62:	0001                	nop
8000fb64:	0141                	add	sp,sp,16
8000fb66:	8082                	ret

Disassembly of section .text.pmp_config:

8000fb68 <pmp_config>:

    return status;
}

hpm_stat_t pmp_config(const pmp_entry_t *entry, uint32_t num_of_entries)
{
8000fb68:	7139                	add	sp,sp,-64
8000fb6a:	de06                	sw	ra,60(sp)
8000fb6c:	c62a                	sw	a0,12(sp)
8000fb6e:	c42e                	sw	a1,8(sp)
    hpm_stat_t status = status_invalid_argument;
8000fb70:	4789                	li	a5,2
8000fb72:	d63e                	sw	a5,44(sp)
    do {
        HPM_BREAK_IF((entry == NULL) || (num_of_entries < 1U) || (num_of_entries > 15U));
8000fb74:	47b2                	lw	a5,12(sp)
8000fb76:	cfcd                	beqz	a5,8000fc30 <.L140>
8000fb78:	47a2                	lw	a5,8(sp)
8000fb7a:	cbdd                	beqz	a5,8000fc30 <.L140>
8000fb7c:	4722                	lw	a4,8(sp)
8000fb7e:	47bd                	li	a5,15
8000fb80:	0ae7e863          	bltu	a5,a4,8000fc30 <.L140>

8000fb84 <.LBB47>:

        for (uint32_t i = 0; i < num_of_entries; i++) {
8000fb84:	d402                	sw	zero,40(sp)
8000fb86:	a871                	j	8000fc22 <.L141>

8000fb88 <.L142>:
            uint32_t idx = i / 4;
8000fb88:	57a2                	lw	a5,40(sp)
8000fb8a:	8389                	srl	a5,a5,0x2
8000fb8c:	d23e                	sw	a5,36(sp)
            uint32_t offset = (i * 8) & 0x1F;
8000fb8e:	57a2                	lw	a5,40(sp)
8000fb90:	078e                	sll	a5,a5,0x3
8000fb92:	8be1                	and	a5,a5,24
8000fb94:	d03e                	sw	a5,32(sp)
            uint32_t pmp_cfg = read_pmp_cfg(idx);
8000fb96:	5512                	lw	a0,36(sp)
8000fb98:	3365                	jal	8000f940 <read_pmp_cfg>
8000fb9a:	ce2a                	sw	a0,28(sp)
            pmp_cfg &= ~(0xFFUL << offset);
8000fb9c:	5782                	lw	a5,32(sp)
8000fb9e:	0ff00713          	li	a4,255
8000fba2:	00f717b3          	sll	a5,a4,a5
8000fba6:	fff7c793          	not	a5,a5
8000fbaa:	4772                	lw	a4,28(sp)
8000fbac:	8ff9                	and	a5,a5,a4
8000fbae:	ce3e                	sw	a5,28(sp)
            pmp_cfg |= ((uint32_t)entry->pmp_cfg.val) << offset;
8000fbb0:	47b2                	lw	a5,12(sp)
8000fbb2:	0007c783          	lbu	a5,0(a5)
8000fbb6:	873e                	mv	a4,a5
8000fbb8:	5782                	lw	a5,32(sp)
8000fbba:	00f717b3          	sll	a5,a4,a5
8000fbbe:	4772                	lw	a4,28(sp)
8000fbc0:	8fd9                	or	a5,a5,a4
8000fbc2:	ce3e                	sw	a5,28(sp)
            write_pmp_addr(entry->pmp_addr, i);
8000fbc4:	47b2                	lw	a5,12(sp)
8000fbc6:	43dc                	lw	a5,4(a5)
8000fbc8:	55a2                	lw	a1,40(sp)
8000fbca:	853e                	mv	a0,a5
8000fbcc:	33cd                	jal	8000f9ae <write_pmp_addr>
            write_pmp_cfg(pmp_cfg, idx);
8000fbce:	5592                	lw	a1,36(sp)
8000fbd0:	4572                	lw	a0,28(sp)
8000fbd2:	2a7020ef          	jal	80012678 <write_pmp_cfg>
#if (!defined(PMP_SUPPORT_PMA)) || (defined(PMP_SUPPORT_PMA) && (PMP_SUPPORT_PMA == 1))
            uint32_t pma_cfg = read_pma_cfg(idx);
8000fbd6:	5512                	lw	a0,36(sp)
8000fbd8:	3db5                	jal	8000fa54 <read_pma_cfg>
8000fbda:	cc2a                	sw	a0,24(sp)
            pma_cfg &= ~(0xFFUL << offset);
8000fbdc:	5782                	lw	a5,32(sp)
8000fbde:	0ff00713          	li	a4,255
8000fbe2:	00f717b3          	sll	a5,a4,a5
8000fbe6:	fff7c793          	not	a5,a5
8000fbea:	4762                	lw	a4,24(sp)
8000fbec:	8ff9                	and	a5,a5,a4
8000fbee:	cc3e                	sw	a5,24(sp)
            pma_cfg |= ((uint32_t)entry->pma_cfg.val) << offset;
8000fbf0:	47b2                	lw	a5,12(sp)
8000fbf2:	0087c783          	lbu	a5,8(a5)
8000fbf6:	873e                	mv	a4,a5
8000fbf8:	5782                	lw	a5,32(sp)
8000fbfa:	00f717b3          	sll	a5,a4,a5
8000fbfe:	4762                	lw	a4,24(sp)
8000fc00:	8fd9                	or	a5,a5,a4
8000fc02:	cc3e                	sw	a5,24(sp)
            write_pma_cfg(pma_cfg, idx);
8000fc04:	5592                	lw	a1,36(sp)
8000fc06:	4562                	lw	a0,24(sp)
8000fc08:	2cd020ef          	jal	800126d4 <write_pma_cfg>
            write_pma_addr(entry->pma_addr, i);
8000fc0c:	47b2                	lw	a5,12(sp)
8000fc0e:	47dc                	lw	a5,12(a5)
8000fc10:	55a2                	lw	a1,40(sp)
8000fc12:	853e                	mv	a0,a5
8000fc14:	357d                	jal	8000fac2 <write_pma_addr>
#endif
            ++entry;
8000fc16:	47b2                	lw	a5,12(sp)
8000fc18:	07c1                	add	a5,a5,16
8000fc1a:	c63e                	sw	a5,12(sp)

8000fc1c <.LBE48>:
        for (uint32_t i = 0; i < num_of_entries; i++) {
8000fc1c:	57a2                	lw	a5,40(sp)
8000fc1e:	0785                	add	a5,a5,1
8000fc20:	d43e                	sw	a5,40(sp)

8000fc22 <.L141>:
8000fc22:	5722                	lw	a4,40(sp)
8000fc24:	47a2                	lw	a5,8(sp)
8000fc26:	f6f761e3          	bltu	a4,a5,8000fb88 <.L142>

8000fc2a <.LBE47>:
        }
        fencei();
8000fc2a:	0000100f          	fence.i

        status = status_success;
8000fc2e:	d602                	sw	zero,44(sp)

8000fc30 <.L140>:

    } while (false);

    return status;
8000fc30:	57b2                	lw	a5,44(sp)
}
8000fc32:	853e                	mv	a0,a5
8000fc34:	50f2                	lw	ra,60(sp)
8000fc36:	6121                	add	sp,sp,64
8000fc38:	8082                	ret

Disassembly of section .text.gpio_set_pin_output_with_initial:

8000fc3a <gpio_set_pin_output_with_initial>:
        return;
    }
}

void gpio_set_pin_output_with_initial(GPIO_Type *ptr, uint32_t port, uint8_t pin, uint8_t initial)
{
8000fc3a:	1141                	add	sp,sp,-16
8000fc3c:	c62a                	sw	a0,12(sp)
8000fc3e:	c42e                	sw	a1,8(sp)
8000fc40:	87b2                	mv	a5,a2
8000fc42:	8736                	mv	a4,a3
8000fc44:	00f103a3          	sb	a5,7(sp)
8000fc48:	87ba                	mv	a5,a4
8000fc4a:	00f10323          	sb	a5,6(sp)
    if (initial & 1) {
8000fc4e:	00614783          	lbu	a5,6(sp)
8000fc52:	8b85                	and	a5,a5,1
8000fc54:	cf91                	beqz	a5,8000fc70 <.L24>
        ptr->DO[port].SET = 1 << pin;
8000fc56:	00714783          	lbu	a5,7(sp)
8000fc5a:	4705                	li	a4,1
8000fc5c:	00f717b3          	sll	a5,a4,a5
8000fc60:	86be                	mv	a3,a5
8000fc62:	4732                	lw	a4,12(sp)
8000fc64:	47a2                	lw	a5,8(sp)
8000fc66:	07c1                	add	a5,a5,16
8000fc68:	0792                	sll	a5,a5,0x4
8000fc6a:	97ba                	add	a5,a5,a4
8000fc6c:	c3d4                	sw	a3,4(a5)
8000fc6e:	a829                	j	8000fc88 <.L25>

8000fc70 <.L24>:
    } else {
        ptr->DO[port].CLEAR = 1 << pin;
8000fc70:	00714783          	lbu	a5,7(sp)
8000fc74:	4705                	li	a4,1
8000fc76:	00f717b3          	sll	a5,a4,a5
8000fc7a:	86be                	mv	a3,a5
8000fc7c:	4732                	lw	a4,12(sp)
8000fc7e:	47a2                	lw	a5,8(sp)
8000fc80:	07c1                	add	a5,a5,16
8000fc82:	0792                	sll	a5,a5,0x4
8000fc84:	97ba                	add	a5,a5,a4
8000fc86:	c794                	sw	a3,8(a5)

8000fc88 <.L25>:
    }
    ptr->OE[port].SET = 1 << pin;
8000fc88:	00714783          	lbu	a5,7(sp)
8000fc8c:	4705                	li	a4,1
8000fc8e:	00f717b3          	sll	a5,a4,a5
8000fc92:	86be                	mv	a3,a5
8000fc94:	4732                	lw	a4,12(sp)
8000fc96:	47a2                	lw	a5,8(sp)
8000fc98:	02078793          	add	a5,a5,32
8000fc9c:	0792                	sll	a5,a5,0x4
8000fc9e:	97ba                	add	a5,a5,a4
8000fca0:	c3d4                	sw	a3,4(a5)
}
8000fca2:	0001                	nop
8000fca4:	0141                	add	sp,sp,16
8000fca6:	8082                	ret

Disassembly of section .text.gptmr_channel_get_default_config:

8000fca8 <gptmr_channel_get_default_config>:
 */

#include "hpm_gptmr_drv.h"

void gptmr_channel_get_default_config(GPTMR_Type *ptr, gptmr_channel_config_t *config)
{
8000fca8:	1101                	add	sp,sp,-32
8000fcaa:	c62a                	sw	a0,12(sp)
8000fcac:	c42e                	sw	a1,8(sp)
    (void) ptr;
    config->mode = gptmr_work_mode_no_capture;
8000fcae:	47a2                	lw	a5,8(sp)
8000fcb0:	00078023          	sb	zero,0(a5)
    config->dma_request_event = gptmr_dma_request_disabled;
8000fcb4:	47a2                	lw	a5,8(sp)
8000fcb6:	577d                	li	a4,-1
8000fcb8:	00e780a3          	sb	a4,1(a5)
    config->synci_edge = gptmr_synci_edge_none;
8000fcbc:	47a2                	lw	a5,8(sp)
8000fcbe:	00079123          	sh	zero,2(a5)

8000fcc2 <.LBB2>:
    for (uint8_t i = 0; i < GPTMR_CH_CMP_COUNT; i++) {
8000fcc2:	00010fa3          	sb	zero,31(sp)
8000fcc6:	a829                	j	8000fce0 <.L2>

8000fcc8 <.L3>:
        config->cmp[i] = 0xFFFFFFFEUL;
8000fcc8:	01f14783          	lbu	a5,31(sp)
8000fccc:	4722                	lw	a4,8(sp)
8000fcce:	078a                	sll	a5,a5,0x2
8000fcd0:	97ba                	add	a5,a5,a4
8000fcd2:	5779                	li	a4,-2
8000fcd4:	c3d8                	sw	a4,4(a5)
    for (uint8_t i = 0; i < GPTMR_CH_CMP_COUNT; i++) {
8000fcd6:	01f14783          	lbu	a5,31(sp)
8000fcda:	0785                	add	a5,a5,1
8000fcdc:	00f10fa3          	sb	a5,31(sp)

8000fce0 <.L2>:
8000fce0:	01f14703          	lbu	a4,31(sp)
8000fce4:	4785                	li	a5,1
8000fce6:	fee7f1e3          	bgeu	a5,a4,8000fcc8 <.L3>

8000fcea <.LBE2>:
    }
    config->reload = 0xFFFFFFFEUL;
8000fcea:	47a2                	lw	a5,8(sp)
8000fcec:	5779                	li	a4,-2
8000fcee:	c7d8                	sw	a4,12(a5)
    config->cmp_initial_polarity_high = true;
8000fcf0:	47a2                	lw	a5,8(sp)
8000fcf2:	4705                	li	a4,1
8000fcf4:	00e78823          	sb	a4,16(a5)
    config->enable_cmp_output = true;
8000fcf8:	47a2                	lw	a5,8(sp)
8000fcfa:	4705                	li	a4,1
8000fcfc:	00e788a3          	sb	a4,17(a5)
    config->enable_sync_follow_previous_channel = false;
8000fd00:	47a2                	lw	a5,8(sp)
8000fd02:	00078923          	sb	zero,18(a5)
    config->enable_software_sync = false;
8000fd06:	47a2                	lw	a5,8(sp)
8000fd08:	000789a3          	sb	zero,19(a5)
    config->debug_mode = true;
8000fd0c:	47a2                	lw	a5,8(sp)
8000fd0e:	4705                	li	a4,1
8000fd10:	00e78a23          	sb	a4,20(a5)

#if defined(HPM_IP_FEATURE_GPTMR_MONITOR) && (HPM_IP_FEATURE_GPTMR_MONITOR  == 1)
    config->enable_monitor = false;
    gptmr_channel_get_default_monitor_config(ptr, &config->monitor_config);
#endif
}
8000fd14:	0001                	nop
8000fd16:	6105                	add	sp,sp,32
8000fd18:	8082                	ret

Disassembly of section .text.gptmr_channel_config:

8000fd1a <gptmr_channel_config>:

hpm_stat_t gptmr_channel_config(GPTMR_Type *ptr,
                         uint8_t ch_index,
                         gptmr_channel_config_t *config,
                         bool enable)
{
8000fd1a:	1101                	add	sp,sp,-32
8000fd1c:	c62a                	sw	a0,12(sp)
8000fd1e:	87ae                	mv	a5,a1
8000fd20:	c232                	sw	a2,4(sp)
8000fd22:	8736                	mv	a4,a3
8000fd24:	00f105a3          	sb	a5,11(sp)
8000fd28:	87ba                	mv	a5,a4
8000fd2a:	00f10523          	sb	a5,10(sp)
    uint32_t v = 0;
8000fd2e:	ce02                	sw	zero,28(sp)
    uint32_t tmp_value;

    if (config->enable_sync_follow_previous_channel && !ch_index) {
8000fd30:	4792                	lw	a5,4(sp)
8000fd32:	0127c783          	lbu	a5,18(a5)
8000fd36:	c791                	beqz	a5,8000fd42 <.L5>
8000fd38:	00b14783          	lbu	a5,11(sp)
8000fd3c:	e399                	bnez	a5,8000fd42 <.L5>
        return status_invalid_argument;
8000fd3e:	4789                	li	a5,2
8000fd40:	aa19                	j	8000fe56 <.L6>

8000fd42 <.L5>:
    }

    if (config->dma_request_event != gptmr_dma_request_disabled) {
8000fd42:	4792                	lw	a5,4(sp)
8000fd44:	0017c703          	lbu	a4,1(a5)
8000fd48:	0ff00793          	li	a5,255
8000fd4c:	00f70d63          	beq	a4,a5,8000fd66 <.L7>
        v |= GPTMR_CHANNEL_CR_DMAEN_MASK
            | GPTMR_CHANNEL_CR_DMASEL_SET(config->dma_request_event);
8000fd50:	4792                	lw	a5,4(sp)
8000fd52:	0017c783          	lbu	a5,1(a5)
8000fd56:	079a                	sll	a5,a5,0x6
8000fd58:	0ff7f713          	zext.b	a4,a5
        v |= GPTMR_CHANNEL_CR_DMAEN_MASK
8000fd5c:	47f2                	lw	a5,28(sp)
8000fd5e:	8fd9                	or	a5,a5,a4
8000fd60:	0207e793          	or	a5,a5,32
8000fd64:	ce3e                	sw	a5,28(sp)

8000fd66 <.L7>:
    }
    v |= GPTMR_CHANNEL_CR_CAPMODE_SET(config->mode)
8000fd66:	4792                	lw	a5,4(sp)
8000fd68:	0007c783          	lbu	a5,0(a5)
8000fd6c:	0077f713          	and	a4,a5,7
        | GPTMR_CHANNEL_CR_DBGPAUSE_SET(config->debug_mode)
8000fd70:	4792                	lw	a5,4(sp)
8000fd72:	0147c783          	lbu	a5,20(a5)
8000fd76:	078e                	sll	a5,a5,0x3
8000fd78:	8ba1                	and	a5,a5,8
8000fd7a:	8f5d                	or	a4,a4,a5
        | GPTMR_CHANNEL_CR_SWSYNCIEN_SET(config->enable_software_sync)
8000fd7c:	4792                	lw	a5,4(sp)
8000fd7e:	0137c783          	lbu	a5,19(a5)
8000fd82:	0792                	sll	a5,a5,0x4
8000fd84:	8bc1                	and	a5,a5,16
8000fd86:	8f5d                	or	a4,a4,a5
        | GPTMR_CHANNEL_CR_CMPINIT_SET(config->cmp_initial_polarity_high)
8000fd88:	4792                	lw	a5,4(sp)
8000fd8a:	0107c783          	lbu	a5,16(a5)
8000fd8e:	07a6                	sll	a5,a5,0x9
8000fd90:	2007f793          	and	a5,a5,512
8000fd94:	8f5d                	or	a4,a4,a5
        | GPTMR_CHANNEL_CR_SYNCFLW_SET(config->enable_sync_follow_previous_channel)
8000fd96:	4792                	lw	a5,4(sp)
8000fd98:	0127c783          	lbu	a5,18(a5)
8000fd9c:	00d79693          	sll	a3,a5,0xd
8000fda0:	6789                	lui	a5,0x2
8000fda2:	8ff5                	and	a5,a5,a3
8000fda4:	8f5d                	or	a4,a4,a5
        | GPTMR_CHANNEL_CR_CMPEN_SET(config->enable_cmp_output)
8000fda6:	4792                	lw	a5,4(sp)
8000fda8:	0117c783          	lbu	a5,17(a5) # 2011 <__APB_SRAM_segment_size__+0x11>
8000fdac:	07a2                	sll	a5,a5,0x8
8000fdae:	1007f793          	and	a5,a5,256
8000fdb2:	8f5d                	or	a4,a4,a5
        | GPTMR_CHANNEL_CR_CEN_SET(enable)
8000fdb4:	00a14783          	lbu	a5,10(sp)
8000fdb8:	07aa                	sll	a5,a5,0xa
8000fdba:	4007f793          	and	a5,a5,1024
8000fdbe:	8fd9                	or	a5,a5,a4
        | config->synci_edge;
8000fdc0:	4712                	lw	a4,4(sp)
8000fdc2:	00275703          	lhu	a4,2(a4)
8000fdc6:	8fd9                	or	a5,a5,a4
    v |= GPTMR_CHANNEL_CR_CAPMODE_SET(config->mode)
8000fdc8:	4772                	lw	a4,28(sp)
8000fdca:	8fd9                	or	a5,a5,a4
8000fdcc:	ce3e                	sw	a5,28(sp)

8000fdce <.LBB3>:
    v |= GPTMR_CHANNEL_CR_CNT_MODE_SET(config->counter_mode);
#endif
#if defined(HPM_IP_FEATURE_GPTMR_OP_MODE) && (HPM_IP_FEATURE_GPTMR_OP_MODE  == 1)
    v |= GPTMR_CHANNEL_CR_OPMODE_SET(config->enable_opmode);
#endif
    for (uint8_t i = GPTMR_CH_CMP_COUNT; i > 0; i--) {
8000fdce:	4789                	li	a5,2
8000fdd0:	00f10ba3          	sb	a5,23(sp)
8000fdd4:	a099                	j	8000fe1a <.L8>

8000fdd6 <.L10>:
        tmp_value = config->cmp[i - 1];
8000fdd6:	01714783          	lbu	a5,23(sp)
8000fdda:	17fd                	add	a5,a5,-1
8000fddc:	4712                	lw	a4,4(sp)
8000fdde:	078a                	sll	a5,a5,0x2
8000fde0:	97ba                	add	a5,a5,a4
8000fde2:	43dc                	lw	a5,4(a5)
8000fde4:	cc3e                	sw	a5,24(sp)
        if ((tmp_value > 0)  && (tmp_value != 0xFFFFFFFFu)) {
8000fde6:	47e2                	lw	a5,24(sp)
8000fde8:	cb81                	beqz	a5,8000fdf8 <.L9>
8000fdea:	4762                	lw	a4,24(sp)
8000fdec:	57fd                	li	a5,-1
8000fdee:	00f70563          	beq	a4,a5,8000fdf8 <.L9>
            tmp_value--;
8000fdf2:	47e2                	lw	a5,24(sp)
8000fdf4:	17fd                	add	a5,a5,-1
8000fdf6:	cc3e                	sw	a5,24(sp)

8000fdf8 <.L9>:
        }
        ptr->CHANNEL[ch_index].CMP[i - 1] = GPTMR_CHANNEL_CMP_CMP_SET(tmp_value);
8000fdf8:	00b14683          	lbu	a3,11(sp)
8000fdfc:	01714783          	lbu	a5,23(sp)
8000fe00:	17fd                	add	a5,a5,-1
8000fe02:	4732                	lw	a4,12(sp)
8000fe04:	0692                	sll	a3,a3,0x4
8000fe06:	97b6                	add	a5,a5,a3
8000fe08:	078a                	sll	a5,a5,0x2
8000fe0a:	97ba                	add	a5,a5,a4
8000fe0c:	4762                	lw	a4,24(sp)
8000fe0e:	c3d8                	sw	a4,4(a5)
    for (uint8_t i = GPTMR_CH_CMP_COUNT; i > 0; i--) {
8000fe10:	01714783          	lbu	a5,23(sp)
8000fe14:	17fd                	add	a5,a5,-1
8000fe16:	00f10ba3          	sb	a5,23(sp)

8000fe1a <.L8>:
8000fe1a:	01714783          	lbu	a5,23(sp)
8000fe1e:	ffc5                	bnez	a5,8000fdd6 <.L10>

8000fe20 <.LBE3>:
    }
    tmp_value = config->reload;
8000fe20:	4792                	lw	a5,4(sp)
8000fe22:	47dc                	lw	a5,12(a5)
8000fe24:	cc3e                	sw	a5,24(sp)
    if ((tmp_value > 0) && (tmp_value != 0xFFFFFFFFu)) {
8000fe26:	47e2                	lw	a5,24(sp)
8000fe28:	cb81                	beqz	a5,8000fe38 <.L11>
8000fe2a:	4762                	lw	a4,24(sp)
8000fe2c:	57fd                	li	a5,-1
8000fe2e:	00f70563          	beq	a4,a5,8000fe38 <.L11>
        tmp_value--;
8000fe32:	47e2                	lw	a5,24(sp)
8000fe34:	17fd                	add	a5,a5,-1
8000fe36:	cc3e                	sw	a5,24(sp)

8000fe38 <.L11>:
    }
    ptr->CHANNEL[ch_index].RLD = GPTMR_CHANNEL_RLD_RLD_SET(tmp_value);
8000fe38:	00b14783          	lbu	a5,11(sp)
8000fe3c:	4732                	lw	a4,12(sp)
8000fe3e:	079a                	sll	a5,a5,0x6
8000fe40:	97ba                	add	a5,a5,a4
8000fe42:	4762                	lw	a4,24(sp)
8000fe44:	c7d8                	sw	a4,12(a5)
    ptr->CHANNEL[ch_index].CR = v;
8000fe46:	00b14783          	lbu	a5,11(sp)
8000fe4a:	4732                	lw	a4,12(sp)
8000fe4c:	079a                	sll	a5,a5,0x6
8000fe4e:	97ba                	add	a5,a5,a4
8000fe50:	4772                	lw	a4,28(sp)
8000fe52:	c398                	sw	a4,0(a5)
#if defined(HPM_IP_FEATURE_GPTMR_MONITOR) && (HPM_IP_FEATURE_GPTMR_MONITOR  == 1)
    gptmr_channel_monitor_config(ptr, ch_index, &config->monitor_config, config->enable_monitor);
#endif

    return status_success;
8000fe54:	4781                	li	a5,0

8000fe56 <.L6>:
}
8000fe56:	853e                	mv	a0,a5
8000fe58:	6105                	add	sp,sp,32
8000fe5a:	8082                	ret

Disassembly of section .text.pllctl_pll_poweron:

8000fe5c <pllctl_pll_poweron>:
{
8000fe5c:	1101                	add	sp,sp,-32
8000fe5e:	c62a                	sw	a0,12(sp)
8000fe60:	87ae                	mv	a5,a1
8000fe62:	00f105a3          	sb	a5,11(sp)
    if (pll > (PLLCTL_SOC_PLL_MAX_COUNT - 1)) {
8000fe66:	00b14703          	lbu	a4,11(sp)
8000fe6a:	4791                	li	a5,4
8000fe6c:	00e7f463          	bgeu	a5,a4,8000fe74 <.L8>
        return status_invalid_argument;
8000fe70:	4789                	li	a5,2
8000fe72:	a849                	j	8000ff04 <.L9>

8000fe74 <.L8>:
    cfg = ptr->PLL[pll].CFG1;
8000fe74:	00b14783          	lbu	a5,11(sp)
8000fe78:	4732                	lw	a4,12(sp)
8000fe7a:	0785                	add	a5,a5,1
8000fe7c:	079e                	sll	a5,a5,0x7
8000fe7e:	97ba                	add	a5,a5,a4
8000fe80:	43dc                	lw	a5,4(a5)
8000fe82:	ce3e                	sw	a5,28(sp)
    if (!(cfg & PLLCTL_PLL_CFG1_PLLPD_SW_MASK)) {
8000fe84:	4772                	lw	a4,28(sp)
8000fe86:	020007b7          	lui	a5,0x2000
8000fe8a:	8ff9                	and	a5,a5,a4
8000fe8c:	e399                	bnez	a5,8000fe92 <.L10>
        return status_success;
8000fe8e:	4781                	li	a5,0
8000fe90:	a895                	j	8000ff04 <.L9>

8000fe92 <.L10>:
    if (cfg & PLLCTL_PLL_CFG1_PLLCTRL_HW_EN_MASK) {
8000fe92:	47f2                	lw	a5,28(sp)
8000fe94:	0207d463          	bgez	a5,8000febc <.L11>
        ptr->PLL[pll].CFG1 &= ~PLLCTL_PLL_CFG1_PLLCTRL_HW_EN_MASK;
8000fe98:	00b14783          	lbu	a5,11(sp)
8000fe9c:	4732                	lw	a4,12(sp)
8000fe9e:	0785                	add	a5,a5,1 # 2000001 <__SHARE_RAM_segment_end__+0xe80001>
8000fea0:	079e                	sll	a5,a5,0x7
8000fea2:	97ba                	add	a5,a5,a4
8000fea4:	43d4                	lw	a3,4(a5)
8000fea6:	00b14783          	lbu	a5,11(sp)
8000feaa:	80000737          	lui	a4,0x80000
8000feae:	177d                	add	a4,a4,-1 # 7fffffff <__NONCACHEABLE_RAM_segment_end__+0x3effffff>
8000feb0:	8f75                	and	a4,a4,a3
8000feb2:	46b2                	lw	a3,12(sp)
8000feb4:	0785                	add	a5,a5,1
8000feb6:	079e                	sll	a5,a5,0x7
8000feb8:	97b6                	add	a5,a5,a3
8000feba:	c3d8                	sw	a4,4(a5)

8000febc <.L11>:
    ptr->PLL[pll].CFG1 &= ~PLLCTL_PLL_CFG1_PLLPD_SW_MASK;
8000febc:	00b14783          	lbu	a5,11(sp)
8000fec0:	4732                	lw	a4,12(sp)
8000fec2:	0785                	add	a5,a5,1
8000fec4:	079e                	sll	a5,a5,0x7
8000fec6:	97ba                	add	a5,a5,a4
8000fec8:	43d4                	lw	a3,4(a5)
8000feca:	00b14783          	lbu	a5,11(sp)
8000fece:	fe000737          	lui	a4,0xfe000
8000fed2:	177d                	add	a4,a4,-1 # fdffffff <__APB_SRAM_segment_end__+0x9f0dfff>
8000fed4:	8f75                	and	a4,a4,a3
8000fed6:	46b2                	lw	a3,12(sp)
8000fed8:	0785                	add	a5,a5,1
8000feda:	079e                	sll	a5,a5,0x7
8000fedc:	97b6                	add	a5,a5,a3
8000fede:	c3d8                	sw	a4,4(a5)
    ptr->PLL[pll].CFG1 |= PLLCTL_PLL_CFG1_PLLCTRL_HW_EN_MASK;
8000fee0:	00b14783          	lbu	a5,11(sp)
8000fee4:	4732                	lw	a4,12(sp)
8000fee6:	0785                	add	a5,a5,1
8000fee8:	079e                	sll	a5,a5,0x7
8000feea:	97ba                	add	a5,a5,a4
8000feec:	43d4                	lw	a3,4(a5)
8000feee:	00b14783          	lbu	a5,11(sp)
8000fef2:	80000737          	lui	a4,0x80000
8000fef6:	8f55                	or	a4,a4,a3
8000fef8:	46b2                	lw	a3,12(sp)
8000fefa:	0785                	add	a5,a5,1
8000fefc:	079e                	sll	a5,a5,0x7
8000fefe:	97b6                	add	a5,a5,a3
8000ff00:	c3d8                	sw	a4,4(a5)
    return status_success;
8000ff02:	4781                	li	a5,0

8000ff04 <.L9>:
}
8000ff04:	853e                	mv	a0,a5
8000ff06:	6105                	add	sp,sp,32
8000ff08:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_xtoa:

8000ff0a <__SEGGER_RTL_xltoa>:
8000ff0a:	882a                	mv	a6,a0
8000ff0c:	88ae                	mv	a7,a1
8000ff0e:	852e                	mv	a0,a1
8000ff10:	ca89                	beqz	a3,8000ff22 <.L2>
8000ff12:	02d00793          	li	a5,45
8000ff16:	00158893          	add	a7,a1,1
8000ff1a:	00f58023          	sb	a5,0(a1)
8000ff1e:	41000833          	neg	a6,a6

8000ff22 <.L2>:
8000ff22:	8746                	mv	a4,a7
8000ff24:	4325                	li	t1,9

8000ff26 <.L5>:
8000ff26:	02c876b3          	remu	a3,a6,a2
8000ff2a:	85c2                	mv	a1,a6
8000ff2c:	0ff6f793          	zext.b	a5,a3
8000ff30:	02c85833          	divu	a6,a6,a2
8000ff34:	02d37d63          	bgeu	t1,a3,8000ff6e <.L3>
8000ff38:	05778793          	add	a5,a5,87

8000ff3c <.L11>:
8000ff3c:	0ff7f793          	zext.b	a5,a5
8000ff40:	00f70023          	sb	a5,0(a4) # 80000000 <__NONCACHEABLE_RAM_segment_end__+0x3f000000>
8000ff44:	00170693          	add	a3,a4,1
8000ff48:	02c5f163          	bgeu	a1,a2,8000ff6a <.L8>
8000ff4c:	000700a3          	sb	zero,1(a4)

8000ff50 <.L6>:
8000ff50:	0008c683          	lbu	a3,0(a7)
8000ff54:	00074783          	lbu	a5,0(a4)
8000ff58:	0885                	add	a7,a7,1
8000ff5a:	177d                	add	a4,a4,-1
8000ff5c:	00d700a3          	sb	a3,1(a4)
8000ff60:	fef88fa3          	sb	a5,-1(a7)
8000ff64:	fee8e6e3          	bltu	a7,a4,8000ff50 <.L6>
8000ff68:	8082                	ret

8000ff6a <.L8>:
8000ff6a:	8736                	mv	a4,a3
8000ff6c:	bf6d                	j	8000ff26 <.L5>

8000ff6e <.L3>:
8000ff6e:	03078793          	add	a5,a5,48
8000ff72:	b7e9                	j	8000ff3c <.L11>

Disassembly of section .text.libc.itoa:

8000ff74 <itoa>:
8000ff74:	46a9                	li	a3,10
8000ff76:	87aa                	mv	a5,a0
8000ff78:	882e                	mv	a6,a1
8000ff7a:	8732                	mv	a4,a2
8000ff7c:	00d61563          	bne	a2,a3,8000ff86 <.L301>
8000ff80:	4685                	li	a3,1
8000ff82:	00054663          	bltz	a0,8000ff8e <.L302>

8000ff86 <.L301>:
8000ff86:	4681                	li	a3,0
8000ff88:	863a                	mv	a2,a4
8000ff8a:	85c2                	mv	a1,a6
8000ff8c:	853e                	mv	a0,a5

8000ff8e <.L302>:
8000ff8e:	bfb5                	j	8000ff0a <__SEGGER_RTL_xltoa>

Disassembly of section .text.libc.fwrite:

8000ff90 <fwrite>:
8000ff90:	1101                	add	sp,sp,-32
8000ff92:	c64e                	sw	s3,12(sp)
8000ff94:	89aa                	mv	s3,a0
8000ff96:	8536                	mv	a0,a3
8000ff98:	cc22                	sw	s0,24(sp)
8000ff9a:	ca26                	sw	s1,20(sp)
8000ff9c:	c84a                	sw	s2,16(sp)
8000ff9e:	ce06                	sw	ra,28(sp)
8000ffa0:	84ae                	mv	s1,a1
8000ffa2:	8432                	mv	s0,a2
8000ffa4:	8936                	mv	s2,a3
8000ffa6:	511020ef          	jal	80012cb6 <__SEGGER_RTL_X_file_stat>
8000ffaa:	02054463          	bltz	a0,8000ffd2 <.L43>
8000ffae:	02848633          	mul	a2,s1,s0
8000ffb2:	4501                	li	a0,0
8000ffb4:	00966863          	bltu	a2,s1,8000ffc4 <.L41>
8000ffb8:	85ce                	mv	a1,s3
8000ffba:	854a                	mv	a0,s2
8000ffbc:	487020ef          	jal	80012c42 <__SEGGER_RTL_X_file_write>
8000ffc0:	02955533          	divu	a0,a0,s1

8000ffc4 <.L41>:
8000ffc4:	40f2                	lw	ra,28(sp)
8000ffc6:	4462                	lw	s0,24(sp)
8000ffc8:	44d2                	lw	s1,20(sp)
8000ffca:	4942                	lw	s2,16(sp)
8000ffcc:	49b2                	lw	s3,12(sp)
8000ffce:	6105                	add	sp,sp,32
8000ffd0:	8082                	ret

8000ffd2 <.L43>:
8000ffd2:	4501                	li	a0,0
8000ffd4:	bfc5                	j	8000ffc4 <.L41>

Disassembly of section .text.libc.__subsf3:

8000ffd6 <__subsf3>:
8000ffd6:	80000637          	lui	a2,0x80000
8000ffda:	8db1                	xor	a1,a1,a2
8000ffdc:	a009                	j	8000ffde <__addsf3>

Disassembly of section .text.libc.__addsf3:

8000ffde <__addsf3>:
8000ffde:	80000637          	lui	a2,0x80000
8000ffe2:	00b546b3          	xor	a3,a0,a1
8000ffe6:	0806ca63          	bltz	a3,8001007a <.L__addsf3_subtract>
8000ffea:	00b57563          	bgeu	a0,a1,8000fff4 <.L__addsf3_add_already_ordered>
8000ffee:	86aa                	mv	a3,a0
8000fff0:	852e                	mv	a0,a1
8000fff2:	85b6                	mv	a1,a3

8000fff4 <.L__addsf3_add_already_ordered>:
8000fff4:	00151713          	sll	a4,a0,0x1
8000fff8:	8361                	srl	a4,a4,0x18
8000fffa:	00159693          	sll	a3,a1,0x1
8000fffe:	82e1                	srl	a3,a3,0x18
80010000:	0ff00293          	li	t0,255
80010004:	06570563          	beq	a4,t0,8001006e <.L__addsf3_add_inf_or_nan>
80010008:	c325                	beqz	a4,80010068 <.L__addsf3_zero>
8001000a:	ceb1                	beqz	a3,80010066 <.L__addsf3_add_done>
8001000c:	40d706b3          	sub	a3,a4,a3
80010010:	42e1                	li	t0,24
80010012:	04d2ca63          	blt	t0,a3,80010066 <.L__addsf3_add_done>
80010016:	05a2                	sll	a1,a1,0x8
80010018:	8dd1                	or	a1,a1,a2
8001001a:	01755713          	srl	a4,a0,0x17
8001001e:	0522                	sll	a0,a0,0x8
80010020:	8d51                	or	a0,a0,a2
80010022:	47e5                	li	a5,25
80010024:	8f95                	sub	a5,a5,a3
80010026:	00f59633          	sll	a2,a1,a5
8001002a:	821d                	srl	a2,a2,0x7
8001002c:	00d5d5b3          	srl	a1,a1,a3
80010030:	00b507b3          	add	a5,a0,a1
80010034:	00a7f463          	bgeu	a5,a0,8001003c <.L__addsf3_add_no_normalization>
80010038:	8385                	srl	a5,a5,0x1
8001003a:	0709                	add	a4,a4,2

8001003c <.L__addsf3_add_no_normalization>:
8001003c:	177d                	add	a4,a4,-1
8001003e:	0ff77593          	zext.b	a1,a4
80010042:	f0158593          	add	a1,a1,-255
80010046:	cd91                	beqz	a1,80010062 <.L__addsf3_inf>
80010048:	075e                	sll	a4,a4,0x17
8001004a:	0087d513          	srl	a0,a5,0x8
8001004e:	07e2                	sll	a5,a5,0x18
80010050:	8fd1                	or	a5,a5,a2
80010052:	0007d663          	bgez	a5,8001005e <.L__addsf3_no_tie>
80010056:	0786                	sll	a5,a5,0x1
80010058:	0505                	add	a0,a0,1 # f4100001 <__APB_SRAM_segment_end__+0xe001>
8001005a:	e391                	bnez	a5,8001005e <.L__addsf3_no_tie>
8001005c:	9979                	and	a0,a0,-2

8001005e <.L__addsf3_no_tie>:
8001005e:	953a                	add	a0,a0,a4
80010060:	8082                	ret

80010062 <.L__addsf3_inf>:
80010062:	01771513          	sll	a0,a4,0x17

80010066 <.L__addsf3_add_done>:
80010066:	8082                	ret

80010068 <.L__addsf3_zero>:
80010068:	817d                	srl	a0,a0,0x1f
8001006a:	057e                	sll	a0,a0,0x1f
8001006c:	8082                	ret

8001006e <.L__addsf3_add_inf_or_nan>:
8001006e:	00951613          	sll	a2,a0,0x9
80010072:	da75                	beqz	a2,80010066 <.L__addsf3_add_done>

80010074 <.L__addsf3_return_nan>:
80010074:	7fc00537          	lui	a0,0x7fc00
80010078:	8082                	ret

8001007a <.L__addsf3_subtract>:
8001007a:	8db1                	xor	a1,a1,a2
8001007c:	40b506b3          	sub	a3,a0,a1
80010080:	00b57563          	bgeu	a0,a1,8001008a <.L__addsf3_sub_already_ordered>
80010084:	8eb1                	xor	a3,a3,a2
80010086:	8d15                	sub	a0,a0,a3
80010088:	95b6                	add	a1,a1,a3

8001008a <.L__addsf3_sub_already_ordered>:
8001008a:	00159693          	sll	a3,a1,0x1
8001008e:	82e1                	srl	a3,a3,0x18
80010090:	00151713          	sll	a4,a0,0x1
80010094:	8361                	srl	a4,a4,0x18
80010096:	05a2                	sll	a1,a1,0x8
80010098:	8dd1                	or	a1,a1,a2
8001009a:	0ff00293          	li	t0,255
8001009e:	0c570c63          	beq	a4,t0,80010176 <.L__addsf3_sub_inf_or_nan>
800100a2:	c2f5                	beqz	a3,80010186 <.L__addsf3_sub_zero>
800100a4:	40d706b3          	sub	a3,a4,a3
800100a8:	c695                	beqz	a3,800100d4 <.L__addsf3_exponents_equal>
800100aa:	4285                	li	t0,1
800100ac:	08569063          	bne	a3,t0,8001012c <.L__addsf3_exponents_differ_by_more_than_1>
800100b0:	01755693          	srl	a3,a0,0x17
800100b4:	0526                	sll	a0,a0,0x9
800100b6:	00b532b3          	sltu	t0,a0,a1
800100ba:	8d0d                	sub	a0,a0,a1
800100bc:	02029263          	bnez	t0,800100e0 <.L__addsf3_normalization_steps>
800100c0:	06de                	sll	a3,a3,0x17
800100c2:	01751593          	sll	a1,a0,0x17
800100c6:	8125                	srl	a0,a0,0x9
800100c8:	0005d463          	bgez	a1,800100d0 <.L__addsf3_sub_no_tie_single>
800100cc:	0505                	add	a0,a0,1 # 7fc00001 <__NONCACHEABLE_RAM_segment_end__+0x3ec00001>
800100ce:	9979                	and	a0,a0,-2

800100d0 <.L__addsf3_sub_no_tie_single>:
800100d0:	9536                	add	a0,a0,a3

800100d2 <.L__addsf3_sub_done>:
800100d2:	8082                	ret

800100d4 <.L__addsf3_exponents_equal>:
800100d4:	01755693          	srl	a3,a0,0x17
800100d8:	0526                	sll	a0,a0,0x9
800100da:	0586                	sll	a1,a1,0x1
800100dc:	8d0d                	sub	a0,a0,a1
800100de:	d975                	beqz	a0,800100d2 <.L__addsf3_sub_done>

800100e0 <.L__addsf3_normalization_steps>:
800100e0:	4581                	li	a1,0
800100e2:	01055793          	srl	a5,a0,0x10
800100e6:	e399                	bnez	a5,800100ec <.L1^B1>
800100e8:	0542                	sll	a0,a0,0x10
800100ea:	05c1                	add	a1,a1,16

800100ec <.L1^B1>:
800100ec:	01855793          	srl	a5,a0,0x18
800100f0:	e399                	bnez	a5,800100f6 <.L2^B1>
800100f2:	0522                	sll	a0,a0,0x8
800100f4:	05a1                	add	a1,a1,8

800100f6 <.L2^B1>:
800100f6:	01c55793          	srl	a5,a0,0x1c
800100fa:	e399                	bnez	a5,80010100 <.L3^B1>
800100fc:	0512                	sll	a0,a0,0x4
800100fe:	0591                	add	a1,a1,4

80010100 <.L3^B1>:
80010100:	01e55793          	srl	a5,a0,0x1e
80010104:	e399                	bnez	a5,8001010a <.L4^B1>
80010106:	050a                	sll	a0,a0,0x2
80010108:	0589                	add	a1,a1,2

8001010a <.L4^B1>:
8001010a:	00054463          	bltz	a0,80010112 <.L5^B1>
8001010e:	0506                	sll	a0,a0,0x1
80010110:	0585                	add	a1,a1,1

80010112 <.L5^B1>:
80010112:	0585                	add	a1,a1,1
80010114:	0506                	sll	a0,a0,0x1
80010116:	00e5f763          	bgeu	a1,a4,80010124 <.L__addsf3_underflow>
8001011a:	8e8d                	sub	a3,a3,a1
8001011c:	06de                	sll	a3,a3,0x17
8001011e:	8125                	srl	a0,a0,0x9
80010120:	9536                	add	a0,a0,a3
80010122:	8082                	ret

80010124 <.L__addsf3_underflow>:
80010124:	0086d513          	srl	a0,a3,0x8
80010128:	057e                	sll	a0,a0,0x1f
8001012a:	8082                	ret

8001012c <.L__addsf3_exponents_differ_by_more_than_1>:
8001012c:	42e5                	li	t0,25
8001012e:	fad2e2e3          	bltu	t0,a3,800100d2 <.L__addsf3_sub_done>
80010132:	0685                	add	a3,a3,1 # 3001 <__APB_SRAM_segment_size__+0x1001>
80010134:	40d00733          	neg	a4,a3
80010138:	00e59733          	sll	a4,a1,a4
8001013c:	00d5d5b3          	srl	a1,a1,a3
80010140:	00e03733          	snez	a4,a4
80010144:	95ae                	add	a1,a1,a1
80010146:	95ba                	add	a1,a1,a4
80010148:	01755693          	srl	a3,a0,0x17
8001014c:	0522                	sll	a0,a0,0x8
8001014e:	8d51                	or	a0,a0,a2
80010150:	40b50733          	sub	a4,a0,a1
80010154:	00074463          	bltz	a4,8001015c <.L__addsf3_sub_already_normalized>
80010158:	070a                	sll	a4,a4,0x2
8001015a:	8305                	srl	a4,a4,0x1

8001015c <.L__addsf3_sub_already_normalized>:
8001015c:	16fd                	add	a3,a3,-1
8001015e:	06de                	sll	a3,a3,0x17
80010160:	00875513          	srl	a0,a4,0x8
80010164:	0762                	sll	a4,a4,0x18
80010166:	00075663          	bgez	a4,80010172 <.L__addsf3_sub_no_tie>
8001016a:	0706                	sll	a4,a4,0x1
8001016c:	0505                	add	a0,a0,1
8001016e:	e311                	bnez	a4,80010172 <.L__addsf3_sub_no_tie>
80010170:	9979                	and	a0,a0,-2

80010172 <.L__addsf3_sub_no_tie>:
80010172:	9536                	add	a0,a0,a3
80010174:	8082                	ret

80010176 <.L__addsf3_sub_inf_or_nan>:
80010176:	0ff00293          	li	t0,255
8001017a:	ee568de3          	beq	a3,t0,80010074 <.L__addsf3_return_nan>
8001017e:	00951593          	sll	a1,a0,0x9
80010182:	d9a1                	beqz	a1,800100d2 <.L__addsf3_sub_done>
80010184:	bdc5                	j	80010074 <.L__addsf3_return_nan>

80010186 <.L__addsf3_sub_zero>:
80010186:	f731                	bnez	a4,800100d2 <.L__addsf3_sub_done>
80010188:	4501                	li	a0,0
8001018a:	8082                	ret

Disassembly of section .text.libc.__ltsf2:

8001018c <__ltsf2>:
8001018c:	ff000637          	lui	a2,0xff000
80010190:	00151693          	sll	a3,a0,0x1
80010194:	02d66763          	bltu	a2,a3,800101c2 <.L__ltsf2_zero>
80010198:	00159693          	sll	a3,a1,0x1
8001019c:	02d66363          	bltu	a2,a3,800101c2 <.L__ltsf2_zero>
800101a0:	00b56633          	or	a2,a0,a1
800101a4:	00161693          	sll	a3,a2,0x1
800101a8:	ce89                	beqz	a3,800101c2 <.L__ltsf2_zero>
800101aa:	00064763          	bltz	a2,800101b8 <.L__ltsf2_negative>
800101ae:	00b53533          	sltu	a0,a0,a1
800101b2:	40a00533          	neg	a0,a0
800101b6:	8082                	ret

800101b8 <.L__ltsf2_negative>:
800101b8:	00a5b533          	sltu	a0,a1,a0
800101bc:	40a00533          	neg	a0,a0
800101c0:	8082                	ret

800101c2 <.L__ltsf2_zero>:
800101c2:	4501                	li	a0,0
800101c4:	8082                	ret

Disassembly of section .text.libc.__lesf2:

800101c6 <__lesf2>:
800101c6:	ff000637          	lui	a2,0xff000
800101ca:	00151693          	sll	a3,a0,0x1
800101ce:	02d66363          	bltu	a2,a3,800101f4 <.L__lesf2_nan>
800101d2:	00159693          	sll	a3,a1,0x1
800101d6:	00d66f63          	bltu	a2,a3,800101f4 <.L__lesf2_nan>
800101da:	00b56633          	or	a2,a0,a1
800101de:	00161693          	sll	a3,a2,0x1
800101e2:	ca99                	beqz	a3,800101f8 <.L__lesf2_zero>
800101e4:	00064563          	bltz	a2,800101ee <.L__lesf2_negative>
800101e8:	00a5b533          	sltu	a0,a1,a0
800101ec:	8082                	ret

800101ee <.L__lesf2_negative>:
800101ee:	00b53533          	sltu	a0,a0,a1
800101f2:	8082                	ret

800101f4 <.L__lesf2_nan>:
800101f4:	4505                	li	a0,1
800101f6:	8082                	ret

800101f8 <.L__lesf2_zero>:
800101f8:	4501                	li	a0,0
800101fa:	8082                	ret

Disassembly of section .text.libc.__gtsf2:

800101fc <__gtsf2>:
800101fc:	ff000637          	lui	a2,0xff000
80010200:	00151693          	sll	a3,a0,0x1
80010204:	02d66363          	bltu	a2,a3,8001022a <.L__gtsf2_zero>
80010208:	00159693          	sll	a3,a1,0x1
8001020c:	00d66f63          	bltu	a2,a3,8001022a <.L__gtsf2_zero>
80010210:	00b56633          	or	a2,a0,a1
80010214:	00161693          	sll	a3,a2,0x1
80010218:	ca89                	beqz	a3,8001022a <.L__gtsf2_zero>
8001021a:	00064563          	bltz	a2,80010224 <.L__gtsf2_negative>
8001021e:	00a5b533          	sltu	a0,a1,a0
80010222:	8082                	ret

80010224 <.L__gtsf2_negative>:
80010224:	00b53533          	sltu	a0,a0,a1
80010228:	8082                	ret

8001022a <.L__gtsf2_zero>:
8001022a:	4501                	li	a0,0
8001022c:	8082                	ret

Disassembly of section .text.libc.__gesf2:

8001022e <__gesf2>:
8001022e:	ff000637          	lui	a2,0xff000
80010232:	00151693          	sll	a3,a0,0x1
80010236:	02d66763          	bltu	a2,a3,80010264 <.L__gesf2_nan>
8001023a:	00159693          	sll	a3,a1,0x1
8001023e:	02d66363          	bltu	a2,a3,80010264 <.L__gesf2_nan>
80010242:	00b56633          	or	a2,a0,a1
80010246:	00161693          	sll	a3,a2,0x1
8001024a:	ce99                	beqz	a3,80010268 <.L__gesf2_zero>
8001024c:	00064763          	bltz	a2,8001025a <.L__gesf2_negative>
80010250:	00b53533          	sltu	a0,a0,a1
80010254:	40a00533          	neg	a0,a0
80010258:	8082                	ret

8001025a <.L__gesf2_negative>:
8001025a:	00a5b533          	sltu	a0,a1,a0
8001025e:	40a00533          	neg	a0,a0
80010262:	8082                	ret

80010264 <.L__gesf2_nan>:
80010264:	557d                	li	a0,-1
80010266:	8082                	ret

80010268 <.L__gesf2_zero>:
80010268:	4501                	li	a0,0
8001026a:	8082                	ret

Disassembly of section .text.libc.__fixunsdfsi:

8001026c <__fixunsdfsi>:
8001026c:	0205c563          	bltz	a1,80010296 <.L__fixunsdfsi_zero_result>
80010270:	0145d613          	srl	a2,a1,0x14
80010274:	c0160613          	add	a2,a2,-1023 # fefffc01 <__APB_SRAM_segment_end__+0xaf0dc01>
80010278:	00064f63          	bltz	a2,80010296 <.L__fixunsdfsi_zero_result>
8001027c:	477d                	li	a4,31
8001027e:	8f11                	sub	a4,a4,a2
80010280:	00074d63          	bltz	a4,8001029a <.L__fixunsdfsi_overflow_result>
80010284:	8155                	srl	a0,a0,0x15
80010286:	05ae                	sll	a1,a1,0xb
80010288:	8d4d                	or	a0,a0,a1
8001028a:	800006b7          	lui	a3,0x80000
8001028e:	8d55                	or	a0,a0,a3
80010290:	00e55533          	srl	a0,a0,a4
80010294:	8082                	ret

80010296 <.L__fixunsdfsi_zero_result>:
80010296:	4501                	li	a0,0
80010298:	8082                	ret

8001029a <.L__fixunsdfsi_overflow_result>:
8001029a:	557d                	li	a0,-1
8001029c:	8082                	ret

Disassembly of section .text.libc.__floatundisf:

8001029e <__floatundisf>:
8001029e:	c5bd                	beqz	a1,8001030c <.L__floatundisf_high_word_zero>
800102a0:	4701                	li	a4,0
800102a2:	0105d693          	srl	a3,a1,0x10
800102a6:	e299                	bnez	a3,800102ac <.L8^B3>
800102a8:	0741                	add	a4,a4,16
800102aa:	05c2                	sll	a1,a1,0x10

800102ac <.L8^B3>:
800102ac:	0185d693          	srl	a3,a1,0x18
800102b0:	e299                	bnez	a3,800102b6 <.L4^B10>
800102b2:	0721                	add	a4,a4,8
800102b4:	05a2                	sll	a1,a1,0x8

800102b6 <.L4^B10>:
800102b6:	01c5d693          	srl	a3,a1,0x1c
800102ba:	e299                	bnez	a3,800102c0 <.L2^B10>
800102bc:	0711                	add	a4,a4,4
800102be:	0592                	sll	a1,a1,0x4

800102c0 <.L2^B10>:
800102c0:	01e5d693          	srl	a3,a1,0x1e
800102c4:	e299                	bnez	a3,800102ca <.L1^B10>
800102c6:	0709                	add	a4,a4,2
800102c8:	058a                	sll	a1,a1,0x2

800102ca <.L1^B10>:
800102ca:	0005c463          	bltz	a1,800102d2 <.L0^B3>
800102ce:	0705                	add	a4,a4,1
800102d0:	0586                	sll	a1,a1,0x1

800102d2 <.L0^B3>:
800102d2:	fff74613          	not	a2,a4
800102d6:	00c556b3          	srl	a3,a0,a2
800102da:	8285                	srl	a3,a3,0x1
800102dc:	8dd5                	or	a1,a1,a3
800102de:	00e51533          	sll	a0,a0,a4
800102e2:	0be60613          	add	a2,a2,190
800102e6:	00a03533          	snez	a0,a0
800102ea:	8dc9                	or	a1,a1,a0

800102ec <.L__floatundisf_round_and_pack>:
800102ec:	065e                	sll	a2,a2,0x17
800102ee:	0085d513          	srl	a0,a1,0x8
800102f2:	05de                	sll	a1,a1,0x17
800102f4:	0005a333          	sltz	t1,a1
800102f8:	95ae                	add	a1,a1,a1
800102fa:	959a                	add	a1,a1,t1
800102fc:	0005d663          	bgez	a1,80010308 <.L__floatundisf_round_down>
80010300:	95ae                	add	a1,a1,a1
80010302:	00b035b3          	snez	a1,a1
80010306:	952e                	add	a0,a0,a1

80010308 <.L__floatundisf_round_down>:
80010308:	9532                	add	a0,a0,a2

8001030a <.L__floatundisf_done>:
8001030a:	8082                	ret

8001030c <.L__floatundisf_high_word_zero>:
8001030c:	dd7d                	beqz	a0,8001030a <.L__floatundisf_done>
8001030e:	09d00613          	li	a2,157
80010312:	01055693          	srl	a3,a0,0x10
80010316:	e299                	bnez	a3,8001031c <.L1^B11>
80010318:	0542                	sll	a0,a0,0x10
8001031a:	1641                	add	a2,a2,-16

8001031c <.L1^B11>:
8001031c:	01855693          	srl	a3,a0,0x18
80010320:	e299                	bnez	a3,80010326 <.L2^B11>
80010322:	0522                	sll	a0,a0,0x8
80010324:	1661                	add	a2,a2,-8

80010326 <.L2^B11>:
80010326:	01c55693          	srl	a3,a0,0x1c
8001032a:	e299                	bnez	a3,80010330 <.L3^B8>
8001032c:	0512                	sll	a0,a0,0x4
8001032e:	1671                	add	a2,a2,-4

80010330 <.L3^B8>:
80010330:	01e55693          	srl	a3,a0,0x1e
80010334:	e299                	bnez	a3,8001033a <.L4^B11>
80010336:	050a                	sll	a0,a0,0x2
80010338:	1679                	add	a2,a2,-2

8001033a <.L4^B11>:
8001033a:	00054463          	bltz	a0,80010342 <.L5^B8>
8001033e:	0506                	sll	a0,a0,0x1
80010340:	167d                	add	a2,a2,-1

80010342 <.L5^B8>:
80010342:	85aa                	mv	a1,a0
80010344:	4501                	li	a0,0
80010346:	b75d                	j	800102ec <.L__floatundisf_round_and_pack>

Disassembly of section .text.libc.__truncdfsf2:

80010348 <__truncdfsf2>:
80010348:	00159693          	sll	a3,a1,0x1
8001034c:	82d5                	srl	a3,a3,0x15
8001034e:	7ff00613          	li	a2,2047
80010352:	04c68663          	beq	a3,a2,8001039e <.L__truncdfsf2_inf_nan>
80010356:	c8068693          	add	a3,a3,-896 # 7ffffc80 <__NONCACHEABLE_RAM_segment_end__+0x3efffc80>
8001035a:	02d05e63          	blez	a3,80010396 <.L__truncdfsf2_underflow>
8001035e:	0ff00613          	li	a2,255
80010362:	04c6f263          	bgeu	a3,a2,800103a6 <.L__truncdfsf2_inf>
80010366:	06de                	sll	a3,a3,0x17
80010368:	01f5d613          	srl	a2,a1,0x1f
8001036c:	067e                	sll	a2,a2,0x1f
8001036e:	8ed1                	or	a3,a3,a2
80010370:	05b2                	sll	a1,a1,0xc
80010372:	01455613          	srl	a2,a0,0x14
80010376:	8dd1                	or	a1,a1,a2
80010378:	81a5                	srl	a1,a1,0x9
8001037a:	00251613          	sll	a2,a0,0x2
8001037e:	00062733          	sltz	a4,a2
80010382:	9632                	add	a2,a2,a2
80010384:	000627b3          	sltz	a5,a2
80010388:	9632                	add	a2,a2,a2
8001038a:	963a                	add	a2,a2,a4
8001038c:	c211                	beqz	a2,80010390 <.L__truncdfsf2_no_round_tie>
8001038e:	95be                	add	a1,a1,a5

80010390 <.L__truncdfsf2_no_round_tie>:
80010390:	00d58533          	add	a0,a1,a3
80010394:	8082                	ret

80010396 <.L__truncdfsf2_underflow>:
80010396:	01f5d513          	srl	a0,a1,0x1f
8001039a:	057e                	sll	a0,a0,0x1f
8001039c:	8082                	ret

8001039e <.L__truncdfsf2_inf_nan>:
8001039e:	00c59693          	sll	a3,a1,0xc
800103a2:	8ec9                	or	a3,a3,a0
800103a4:	ea81                	bnez	a3,800103b4 <.L__truncdfsf2_nan>

800103a6 <.L__truncdfsf2_inf>:
800103a6:	81fd                	srl	a1,a1,0x1f
800103a8:	05fe                	sll	a1,a1,0x1f
800103aa:	7f800537          	lui	a0,0x7f800
800103ae:	8d4d                	or	a0,a0,a1
800103b0:	4581                	li	a1,0
800103b2:	8082                	ret

800103b4 <.L__truncdfsf2_nan>:
800103b4:	800006b7          	lui	a3,0x80000
800103b8:	00d5f633          	and	a2,a1,a3
800103bc:	058e                	sll	a1,a1,0x3
800103be:	8175                	srl	a0,a0,0x1d
800103c0:	8d4d                	or	a0,a0,a1
800103c2:	0506                	sll	a0,a0,0x1
800103c4:	8105                	srl	a0,a0,0x1
800103c6:	8d51                	or	a0,a0,a2
800103c8:	82a5                	srl	a3,a3,0x9
800103ca:	8d55                	or	a0,a0,a3
800103cc:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ldouble_to_double:

800103ce <__SEGGER_RTL_ldouble_to_double>:
800103ce:	4158                	lw	a4,4(a0)
800103d0:	451c                	lw	a5,8(a0)
800103d2:	4554                	lw	a3,12(a0)
800103d4:	1141                	add	sp,sp,-16
800103d6:	c23a                	sw	a4,4(sp)
800103d8:	c43e                	sw	a5,8(sp)
800103da:	7771                	lui	a4,0xffffc
800103dc:	00169793          	sll	a5,a3,0x1
800103e0:	83c5                	srl	a5,a5,0x11
800103e2:	40070713          	add	a4,a4,1024 # ffffc400 <__APB_SRAM_segment_end__+0xbf0a400>
800103e6:	c636                	sw	a3,12(sp)
800103e8:	97ba                	add	a5,a5,a4
800103ea:	00f04a63          	bgtz	a5,800103fe <.L27>
800103ee:	800007b7          	lui	a5,0x80000
800103f2:	4701                	li	a4,0
800103f4:	8ff5                	and	a5,a5,a3

800103f6 <.L28>:
800103f6:	853a                	mv	a0,a4
800103f8:	85be                	mv	a1,a5
800103fa:	0141                	add	sp,sp,16
800103fc:	8082                	ret

800103fe <.L27>:
800103fe:	6711                	lui	a4,0x4
80010400:	3ff70713          	add	a4,a4,1023 # 43ff <__DLM_segment_used_size__+0x3ff>
80010404:	00e78c63          	beq	a5,a4,8001041c <.L29>
80010408:	7ff00713          	li	a4,2047
8001040c:	00f75a63          	bge	a4,a5,80010420 <.L30>
80010410:	4781                	li	a5,0
80010412:	4801                	li	a6,0
80010414:	c43e                	sw	a5,8(sp)
80010416:	c642                	sw	a6,12(sp)
80010418:	c03e                	sw	a5,0(sp)
8001041a:	c242                	sw	a6,4(sp)

8001041c <.L29>:
8001041c:	7ff00793          	li	a5,2047

80010420 <.L30>:
80010420:	45a2                	lw	a1,8(sp)
80010422:	4732                	lw	a4,12(sp)
80010424:	80000637          	lui	a2,0x80000
80010428:	01c5d513          	srl	a0,a1,0x1c
8001042c:	8e79                	and	a2,a2,a4
8001042e:	0712                	sll	a4,a4,0x4
80010430:	4692                	lw	a3,4(sp)
80010432:	8f49                	or	a4,a4,a0
80010434:	0732                	sll	a4,a4,0xc
80010436:	8331                	srl	a4,a4,0xc
80010438:	8e59                	or	a2,a2,a4
8001043a:	82f1                	srl	a3,a3,0x1c
8001043c:	0592                	sll	a1,a1,0x4
8001043e:	07d2                	sll	a5,a5,0x14
80010440:	00b6e733          	or	a4,a3,a1
80010444:	8fd1                	or	a5,a5,a2
80010446:	bf45                	j	800103f6 <.L28>

Disassembly of section .text.libc.__SEGGER_RTL_float32_isnan:

80010448 <__SEGGER_RTL_float32_isnan>:
80010448:	ff0007b7          	lui	a5,0xff000
8001044c:	0785                	add	a5,a5,1 # ff000001 <__APB_SRAM_segment_end__+0xaf0e001>
8001044e:	0506                	sll	a0,a0,0x1
80010450:	00f53533          	sltu	a0,a0,a5
80010454:	00154513          	xor	a0,a0,1
80010458:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_float32_isinf:

8001045a <__SEGGER_RTL_float32_isinf>:
8001045a:	010007b7          	lui	a5,0x1000
8001045e:	0506                	sll	a0,a0,0x1
80010460:	953e                	add	a0,a0,a5
80010462:	00153513          	seqz	a0,a0
80010466:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_float32_isnormal:

80010468 <__SEGGER_RTL_float32_isnormal>:
80010468:	ff0007b7          	lui	a5,0xff000
8001046c:	0506                	sll	a0,a0,0x1
8001046e:	953e                	add	a0,a0,a5
80010470:	fe0007b7          	lui	a5,0xfe000
80010474:	00f53533          	sltu	a0,a0,a5
80010478:	8082                	ret

Disassembly of section .text.libc.floorf:

8001047a <floorf>:
8001047a:	00151693          	sll	a3,a0,0x1
8001047e:	82e1                	srl	a3,a3,0x18
80010480:	01755793          	srl	a5,a0,0x17
80010484:	16fd                	add	a3,a3,-1 # 7fffffff <__NONCACHEABLE_RAM_segment_end__+0x3effffff>
80010486:	0fd00613          	li	a2,253
8001048a:	872a                	mv	a4,a0
8001048c:	0ff7f793          	zext.b	a5,a5
80010490:	00d67963          	bgeu	a2,a3,800104a2 <.L1240>
80010494:	e789                	bnez	a5,8001049e <.L1241>
80010496:	800007b7          	lui	a5,0x80000
8001049a:	00f57733          	and	a4,a0,a5

8001049e <.L1241>:
8001049e:	853a                	mv	a0,a4
800104a0:	8082                	ret

800104a2 <.L1240>:
800104a2:	f8178793          	add	a5,a5,-127 # 7fffff81 <__NONCACHEABLE_RAM_segment_end__+0x3effff81>
800104a6:	0007d963          	bgez	a5,800104b8 <.L1243>
800104aa:	00000513          	li	a0,0
800104ae:	02075863          	bgez	a4,800104de <.L1242>
800104b2:	0941a503          	lw	a0,148(gp) # 8000df64 <.Lmerged_single+0x18>
800104b6:	8082                	ret

800104b8 <.L1243>:
800104b8:	46d9                	li	a3,22
800104ba:	02f6c263          	blt	a3,a5,800104de <.L1242>
800104be:	008006b7          	lui	a3,0x800
800104c2:	fff68613          	add	a2,a3,-1 # 7fffff <__FLASH_segment_size__+0x2fff>
800104c6:	00f65633          	srl	a2,a2,a5
800104ca:	fff64513          	not	a0,a2
800104ce:	8d79                	and	a0,a0,a4
800104d0:	8f71                	and	a4,a4,a2
800104d2:	c711                	beqz	a4,800104de <.L1242>
800104d4:	00055563          	bgez	a0,800104de <.L1242>
800104d8:	00f6d6b3          	srl	a3,a3,a5
800104dc:	9536                	add	a0,a0,a3

800104de <.L1242>:
800104de:	8082                	ret

Disassembly of section .text.libc.__ashldi3:

800104e0 <__ashldi3>:
800104e0:	02067793          	and	a5,a2,32
800104e4:	ef89                	bnez	a5,800104fe <.L__ashldi3LongShift>
800104e6:	00155793          	srl	a5,a0,0x1
800104ea:	fff64713          	not	a4,a2
800104ee:	00e7d7b3          	srl	a5,a5,a4
800104f2:	00c595b3          	sll	a1,a1,a2
800104f6:	8ddd                	or	a1,a1,a5
800104f8:	00c51533          	sll	a0,a0,a2
800104fc:	8082                	ret

800104fe <.L__ashldi3LongShift>:
800104fe:	00c515b3          	sll	a1,a0,a2
80010502:	4501                	li	a0,0
80010504:	8082                	ret

Disassembly of section .text.libc.__udivdi3:

80010506 <__udivdi3>:
80010506:	1101                	add	sp,sp,-32
80010508:	cc22                	sw	s0,24(sp)
8001050a:	ca26                	sw	s1,20(sp)
8001050c:	c84a                	sw	s2,16(sp)
8001050e:	c64e                	sw	s3,12(sp)
80010510:	ce06                	sw	ra,28(sp)
80010512:	c452                	sw	s4,8(sp)
80010514:	c256                	sw	s5,4(sp)
80010516:	c05a                	sw	s6,0(sp)
80010518:	842a                	mv	s0,a0
8001051a:	892e                	mv	s2,a1
8001051c:	89b2                	mv	s3,a2
8001051e:	84b6                	mv	s1,a3
80010520:	2e069063          	bnez	a3,80010800 <.L47>
80010524:	ed99                	bnez	a1,80010542 <.L48>
80010526:	02c55433          	divu	s0,a0,a2

8001052a <.L49>:
8001052a:	40f2                	lw	ra,28(sp)
8001052c:	8522                	mv	a0,s0
8001052e:	4462                	lw	s0,24(sp)
80010530:	44d2                	lw	s1,20(sp)
80010532:	49b2                	lw	s3,12(sp)
80010534:	4a22                	lw	s4,8(sp)
80010536:	4a92                	lw	s5,4(sp)
80010538:	4b02                	lw	s6,0(sp)
8001053a:	85ca                	mv	a1,s2
8001053c:	4942                	lw	s2,16(sp)
8001053e:	6105                	add	sp,sp,32
80010540:	8082                	ret

80010542 <.L48>:
80010542:	010007b7          	lui	a5,0x1000
80010546:	12f67863          	bgeu	a2,a5,80010676 <.L50>
8001054a:	4791                	li	a5,4
8001054c:	08c7e763          	bltu	a5,a2,800105da <.L52>
80010550:	470d                	li	a4,3
80010552:	02e60263          	beq	a2,a4,80010576 <.L54>
80010556:	06f60a63          	beq	a2,a5,800105ca <.L55>
8001055a:	4785                	li	a5,1
8001055c:	fcf607e3          	beq	a2,a5,8001052a <.L49>
80010560:	4789                	li	a5,2
80010562:	3af61c63          	bne	a2,a5,8001091a <.L88>
80010566:	01f59793          	sll	a5,a1,0x1f
8001056a:	00155413          	srl	s0,a0,0x1
8001056e:	8c5d                	or	s0,s0,a5
80010570:	0015d913          	srl	s2,a1,0x1
80010574:	bf5d                	j	8001052a <.L49>

80010576 <.L54>:
80010576:	555557b7          	lui	a5,0x55555
8001057a:	55578793          	add	a5,a5,1365 # 55555555 <__NONCACHEABLE_RAM_segment_end__+0x14555555>
8001057e:	02b7b6b3          	mulhu	a3,a5,a1
80010582:	02a7b633          	mulhu	a2,a5,a0
80010586:	02a78733          	mul	a4,a5,a0
8001058a:	02b787b3          	mul	a5,a5,a1
8001058e:	97b2                	add	a5,a5,a2
80010590:	00c7b633          	sltu	a2,a5,a2
80010594:	9636                	add	a2,a2,a3
80010596:	00f706b3          	add	a3,a4,a5
8001059a:	00e6b733          	sltu	a4,a3,a4
8001059e:	9732                	add	a4,a4,a2
800105a0:	97ba                	add	a5,a5,a4
800105a2:	00e7b5b3          	sltu	a1,a5,a4
800105a6:	9736                	add	a4,a4,a3
800105a8:	00d736b3          	sltu	a3,a4,a3
800105ac:	0705                	add	a4,a4,1
800105ae:	97b6                	add	a5,a5,a3
800105b0:	00173713          	seqz	a4,a4
800105b4:	00d7b6b3          	sltu	a3,a5,a3
800105b8:	962e                	add	a2,a2,a1
800105ba:	97ba                	add	a5,a5,a4
800105bc:	00c68933          	add	s2,a3,a2
800105c0:	00e7b733          	sltu	a4,a5,a4
800105c4:	843e                	mv	s0,a5
800105c6:	993a                	add	s2,s2,a4
800105c8:	b78d                	j	8001052a <.L49>

800105ca <.L55>:
800105ca:	01e59793          	sll	a5,a1,0x1e
800105ce:	00255413          	srl	s0,a0,0x2
800105d2:	8c5d                	or	s0,s0,a5
800105d4:	0025d913          	srl	s2,a1,0x2
800105d8:	bf89                	j	8001052a <.L49>

800105da <.L52>:
800105da:	67c1                	lui	a5,0x10
800105dc:	02c5d6b3          	divu	a3,a1,a2
800105e0:	01055713          	srl	a4,a0,0x10
800105e4:	02f67a63          	bgeu	a2,a5,80010618 <.L62>
800105e8:	01051413          	sll	s0,a0,0x10
800105ec:	8041                	srl	s0,s0,0x10
800105ee:	02c687b3          	mul	a5,a3,a2
800105f2:	40f587b3          	sub	a5,a1,a5
800105f6:	07c2                	sll	a5,a5,0x10
800105f8:	97ba                	add	a5,a5,a4
800105fa:	02c7d933          	divu	s2,a5,a2
800105fe:	02c90733          	mul	a4,s2,a2
80010602:	0942                	sll	s2,s2,0x10
80010604:	8f99                	sub	a5,a5,a4
80010606:	07c2                	sll	a5,a5,0x10
80010608:	943e                	add	s0,s0,a5
8001060a:	02c45433          	divu	s0,s0,a2
8001060e:	944a                	add	s0,s0,s2
80010610:	01243933          	sltu	s2,s0,s2
80010614:	9936                	add	s2,s2,a3
80010616:	bf11                	j	8001052a <.L49>

80010618 <.L62>:
80010618:	02c687b3          	mul	a5,a3,a2
8001061c:	01855613          	srl	a2,a0,0x18
80010620:	0ff77713          	zext.b	a4,a4
80010624:	0ff47413          	zext.b	s0,s0
80010628:	8936                	mv	s2,a3
8001062a:	40f587b3          	sub	a5,a1,a5
8001062e:	07a2                	sll	a5,a5,0x8
80010630:	963e                	add	a2,a2,a5
80010632:	033657b3          	divu	a5,a2,s3
80010636:	033785b3          	mul	a1,a5,s3
8001063a:	07a2                	sll	a5,a5,0x8
8001063c:	8e0d                	sub	a2,a2,a1
8001063e:	0622                	sll	a2,a2,0x8
80010640:	9732                	add	a4,a4,a2
80010642:	033755b3          	divu	a1,a4,s3
80010646:	97ae                	add	a5,a5,a1
80010648:	07a2                	sll	a5,a5,0x8
8001064a:	03358633          	mul	a2,a1,s3
8001064e:	8f11                	sub	a4,a4,a2
80010650:	00855613          	srl	a2,a0,0x8
80010654:	0ff67613          	zext.b	a2,a2
80010658:	0722                	sll	a4,a4,0x8
8001065a:	9732                	add	a4,a4,a2
8001065c:	03375633          	divu	a2,a4,s3
80010660:	97b2                	add	a5,a5,a2
80010662:	07a2                	sll	a5,a5,0x8
80010664:	03360533          	mul	a0,a2,s3
80010668:	8f09                	sub	a4,a4,a0
8001066a:	0722                	sll	a4,a4,0x8
8001066c:	943a                	add	s0,s0,a4
8001066e:	03345433          	divu	s0,s0,s3
80010672:	943e                	add	s0,s0,a5
80010674:	bd5d                	j	8001052a <.L49>

80010676 <.L50>:
80010676:	a4818a93          	add	s5,gp,-1464 # 8000d918 <__SEGGER_RTL_Moeller_inverse_lut>
8001067a:	0cc5f063          	bgeu	a1,a2,8001073a <.L64>
8001067e:	10000737          	lui	a4,0x10000
80010682:	87b2                	mv	a5,a2
80010684:	00e67563          	bgeu	a2,a4,8001068e <.L65>
80010688:	00461793          	sll	a5,a2,0x4
8001068c:	4491                	li	s1,4

8001068e <.L65>:
8001068e:	40000737          	lui	a4,0x40000
80010692:	00e7f463          	bgeu	a5,a4,8001069a <.L66>
80010696:	0489                	add	s1,s1,2
80010698:	078a                	sll	a5,a5,0x2

8001069a <.L66>:
8001069a:	0007c363          	bltz	a5,800106a0 <.L67>
8001069e:	0485                	add	s1,s1,1

800106a0 <.L67>:
800106a0:	8626                	mv	a2,s1
800106a2:	8522                	mv	a0,s0
800106a4:	85ca                	mv	a1,s2
800106a6:	3d2d                	jal	800104e0 <__ashldi3>
800106a8:	009994b3          	sll	s1,s3,s1
800106ac:	0164d793          	srl	a5,s1,0x16
800106b0:	e0078793          	add	a5,a5,-512 # fe00 <__AHB_SRAM_segment_size__+0x7e00>
800106b4:	0786                	sll	a5,a5,0x1
800106b6:	97d6                	add	a5,a5,s5
800106b8:	0007d783          	lhu	a5,0(a5)
800106bc:	00b4d813          	srl	a6,s1,0xb
800106c0:	0014f713          	and	a4,s1,1
800106c4:	02f78633          	mul	a2,a5,a5
800106c8:	0792                	sll	a5,a5,0x4
800106ca:	0014d693          	srl	a3,s1,0x1
800106ce:	0805                	add	a6,a6,1
800106d0:	03063633          	mulhu	a2,a2,a6
800106d4:	8f91                	sub	a5,a5,a2
800106d6:	96ba                	add	a3,a3,a4
800106d8:	17fd                	add	a5,a5,-1
800106da:	c319                	beqz	a4,800106e0 <.L68>
800106dc:	0017d713          	srl	a4,a5,0x1

800106e0 <.L68>:
800106e0:	02f686b3          	mul	a3,a3,a5
800106e4:	8f15                	sub	a4,a4,a3
800106e6:	02e7b733          	mulhu	a4,a5,a4
800106ea:	07be                	sll	a5,a5,0xf
800106ec:	8305                	srl	a4,a4,0x1
800106ee:	97ba                	add	a5,a5,a4
800106f0:	8726                	mv	a4,s1
800106f2:	029786b3          	mul	a3,a5,s1
800106f6:	9736                	add	a4,a4,a3
800106f8:	00d736b3          	sltu	a3,a4,a3
800106fc:	8726                	mv	a4,s1
800106fe:	9736                	add	a4,a4,a3
80010700:	0297b6b3          	mulhu	a3,a5,s1
80010704:	9736                	add	a4,a4,a3
80010706:	8f99                	sub	a5,a5,a4
80010708:	02b7b733          	mulhu	a4,a5,a1
8001070c:	02b787b3          	mul	a5,a5,a1
80010710:	00a786b3          	add	a3,a5,a0
80010714:	00f6b7b3          	sltu	a5,a3,a5
80010718:	95be                	add	a1,a1,a5
8001071a:	00b707b3          	add	a5,a4,a1
8001071e:	00178413          	add	s0,a5,1
80010722:	02848733          	mul	a4,s1,s0
80010726:	8d19                	sub	a0,a0,a4
80010728:	00a6f463          	bgeu	a3,a0,80010730 <.L69>
8001072c:	9526                	add	a0,a0,s1
8001072e:	843e                	mv	s0,a5

80010730 <.L69>:
80010730:	00956363          	bltu	a0,s1,80010736 <.L109>
80010734:	0405                	add	s0,s0,1

80010736 <.L109>:
80010736:	4901                	li	s2,0
80010738:	bbcd                	j	8001052a <.L49>

8001073a <.L64>:
8001073a:	02c5da33          	divu	s4,a1,a2
8001073e:	10000737          	lui	a4,0x10000
80010742:	87b2                	mv	a5,a2
80010744:	02ca05b3          	mul	a1,s4,a2
80010748:	40b905b3          	sub	a1,s2,a1
8001074c:	00e67563          	bgeu	a2,a4,80010756 <.L71>
80010750:	00461793          	sll	a5,a2,0x4
80010754:	4491                	li	s1,4

80010756 <.L71>:
80010756:	40000737          	lui	a4,0x40000
8001075a:	00e7f463          	bgeu	a5,a4,80010762 <.L72>
8001075e:	0489                	add	s1,s1,2
80010760:	078a                	sll	a5,a5,0x2

80010762 <.L72>:
80010762:	0007c363          	bltz	a5,80010768 <.L73>
80010766:	0485                	add	s1,s1,1

80010768 <.L73>:
80010768:	8626                	mv	a2,s1
8001076a:	8522                	mv	a0,s0
8001076c:	3b95                	jal	800104e0 <__ashldi3>
8001076e:	009994b3          	sll	s1,s3,s1
80010772:	0164d793          	srl	a5,s1,0x16
80010776:	e0078793          	add	a5,a5,-512
8001077a:	0786                	sll	a5,a5,0x1
8001077c:	9abe                	add	s5,s5,a5
8001077e:	000ad783          	lhu	a5,0(s5)
80010782:	00b4d813          	srl	a6,s1,0xb
80010786:	0014f713          	and	a4,s1,1
8001078a:	02f78633          	mul	a2,a5,a5
8001078e:	0792                	sll	a5,a5,0x4
80010790:	0014d693          	srl	a3,s1,0x1
80010794:	0805                	add	a6,a6,1
80010796:	03063633          	mulhu	a2,a2,a6
8001079a:	8f91                	sub	a5,a5,a2
8001079c:	96ba                	add	a3,a3,a4
8001079e:	17fd                	add	a5,a5,-1
800107a0:	c319                	beqz	a4,800107a6 <.L74>
800107a2:	0017d713          	srl	a4,a5,0x1

800107a6 <.L74>:
800107a6:	02f686b3          	mul	a3,a3,a5
800107aa:	8f15                	sub	a4,a4,a3
800107ac:	02e7b733          	mulhu	a4,a5,a4
800107b0:	07be                	sll	a5,a5,0xf
800107b2:	8305                	srl	a4,a4,0x1
800107b4:	97ba                	add	a5,a5,a4
800107b6:	8726                	mv	a4,s1
800107b8:	029786b3          	mul	a3,a5,s1
800107bc:	9736                	add	a4,a4,a3
800107be:	00d736b3          	sltu	a3,a4,a3
800107c2:	8726                	mv	a4,s1
800107c4:	9736                	add	a4,a4,a3
800107c6:	0297b6b3          	mulhu	a3,a5,s1
800107ca:	9736                	add	a4,a4,a3
800107cc:	8f99                	sub	a5,a5,a4
800107ce:	02b7b733          	mulhu	a4,a5,a1
800107d2:	02b787b3          	mul	a5,a5,a1
800107d6:	00a786b3          	add	a3,a5,a0
800107da:	00f6b7b3          	sltu	a5,a3,a5
800107de:	95be                	add	a1,a1,a5
800107e0:	00b707b3          	add	a5,a4,a1
800107e4:	00178413          	add	s0,a5,1
800107e8:	02848733          	mul	a4,s1,s0
800107ec:	8d19                	sub	a0,a0,a4
800107ee:	00a6f463          	bgeu	a3,a0,800107f6 <.L75>
800107f2:	9526                	add	a0,a0,s1
800107f4:	843e                	mv	s0,a5

800107f6 <.L75>:
800107f6:	00956363          	bltu	a0,s1,800107fc <.L76>
800107fa:	0405                	add	s0,s0,1

800107fc <.L76>:
800107fc:	8952                	mv	s2,s4
800107fe:	b335                	j	8001052a <.L49>

80010800 <.L47>:
80010800:	67c1                	lui	a5,0x10
80010802:	8ab6                	mv	s5,a3
80010804:	4a01                	li	s4,0
80010806:	00f6f563          	bgeu	a3,a5,80010810 <.L77>
8001080a:	01069493          	sll	s1,a3,0x10
8001080e:	4a41                	li	s4,16

80010810 <.L77>:
80010810:	010007b7          	lui	a5,0x1000
80010814:	00f4f463          	bgeu	s1,a5,8001081c <.L78>
80010818:	0a21                	add	s4,s4,8
8001081a:	04a2                	sll	s1,s1,0x8

8001081c <.L78>:
8001081c:	100007b7          	lui	a5,0x10000
80010820:	00f4f463          	bgeu	s1,a5,80010828 <.L79>
80010824:	0a11                	add	s4,s4,4
80010826:	0492                	sll	s1,s1,0x4

80010828 <.L79>:
80010828:	400007b7          	lui	a5,0x40000
8001082c:	00f4f463          	bgeu	s1,a5,80010834 <.L80>
80010830:	0a09                	add	s4,s4,2
80010832:	048a                	sll	s1,s1,0x2

80010834 <.L80>:
80010834:	0004c363          	bltz	s1,8001083a <.L81>
80010838:	0a05                	add	s4,s4,1

8001083a <.L81>:
8001083a:	01f91793          	sll	a5,s2,0x1f
8001083e:	8652                	mv	a2,s4
80010840:	00145493          	srl	s1,s0,0x1
80010844:	854e                	mv	a0,s3
80010846:	85d6                	mv	a1,s5
80010848:	8cdd                	or	s1,s1,a5
8001084a:	3959                	jal	800104e0 <__ashldi3>
8001084c:	0165d613          	srl	a2,a1,0x16
80010850:	e0060613          	add	a2,a2,-512 # 7ffffe00 <__NONCACHEABLE_RAM_segment_end__+0x3efffe00>
80010854:	0606                	sll	a2,a2,0x1
80010856:	a4818793          	add	a5,gp,-1464 # 8000d918 <__SEGGER_RTL_Moeller_inverse_lut>
8001085a:	97b2                	add	a5,a5,a2
8001085c:	0007d783          	lhu	a5,0(a5) # 40000000 <__SDRAM_segment_start__>
80010860:	00b5d513          	srl	a0,a1,0xb
80010864:	0015f713          	and	a4,a1,1
80010868:	02f78633          	mul	a2,a5,a5
8001086c:	0792                	sll	a5,a5,0x4
8001086e:	0015d693          	srl	a3,a1,0x1
80010872:	0505                	add	a0,a0,1 # 7f800001 <__NONCACHEABLE_RAM_segment_end__+0x3e800001>
80010874:	02a63633          	mulhu	a2,a2,a0
80010878:	8f91                	sub	a5,a5,a2
8001087a:	00195b13          	srl	s6,s2,0x1
8001087e:	96ba                	add	a3,a3,a4
80010880:	17fd                	add	a5,a5,-1
80010882:	c319                	beqz	a4,80010888 <.L82>
80010884:	0017d713          	srl	a4,a5,0x1

80010888 <.L82>:
80010888:	02f686b3          	mul	a3,a3,a5
8001088c:	8f15                	sub	a4,a4,a3
8001088e:	02e7b733          	mulhu	a4,a5,a4
80010892:	07be                	sll	a5,a5,0xf
80010894:	8305                	srl	a4,a4,0x1
80010896:	97ba                	add	a5,a5,a4
80010898:	872e                	mv	a4,a1
8001089a:	02b786b3          	mul	a3,a5,a1
8001089e:	9736                	add	a4,a4,a3
800108a0:	00d736b3          	sltu	a3,a4,a3
800108a4:	872e                	mv	a4,a1
800108a6:	9736                	add	a4,a4,a3
800108a8:	02b7b6b3          	mulhu	a3,a5,a1
800108ac:	9736                	add	a4,a4,a3
800108ae:	8f99                	sub	a5,a5,a4
800108b0:	0367b733          	mulhu	a4,a5,s6
800108b4:	036787b3          	mul	a5,a5,s6
800108b8:	009786b3          	add	a3,a5,s1
800108bc:	00f6b7b3          	sltu	a5,a3,a5
800108c0:	97da                	add	a5,a5,s6
800108c2:	973e                	add	a4,a4,a5
800108c4:	00170793          	add	a5,a4,1 # 40000001 <__SDRAM_segment_start__+0x1>
800108c8:	02f58633          	mul	a2,a1,a5
800108cc:	8c91                	sub	s1,s1,a2
800108ce:	0096f463          	bgeu	a3,s1,800108d6 <.L83>
800108d2:	94ae                	add	s1,s1,a1
800108d4:	87ba                	mv	a5,a4

800108d6 <.L83>:
800108d6:	00b4e363          	bltu	s1,a1,800108dc <.L84>
800108da:	0785                	add	a5,a5,1

800108dc <.L84>:
800108dc:	477d                	li	a4,31
800108de:	41470733          	sub	a4,a4,s4
800108e2:	00e7d633          	srl	a2,a5,a4
800108e6:	c211                	beqz	a2,800108ea <.L85>
800108e8:	167d                	add	a2,a2,-1

800108ea <.L85>:
800108ea:	02ca87b3          	mul	a5,s5,a2
800108ee:	03360733          	mul	a4,a2,s3
800108f2:	033636b3          	mulhu	a3,a2,s3
800108f6:	40e40733          	sub	a4,s0,a4
800108fa:	00e43433          	sltu	s0,s0,a4
800108fe:	97b6                	add	a5,a5,a3
80010900:	40f907b3          	sub	a5,s2,a5
80010904:	40878433          	sub	s0,a5,s0
80010908:	01546763          	bltu	s0,s5,80010916 <.L86>
8001090c:	008a9463          	bne	s5,s0,80010914 <.L95>
80010910:	01376363          	bltu	a4,s3,80010916 <.L86>

80010914 <.L95>:
80010914:	0605                	add	a2,a2,1

80010916 <.L86>:
80010916:	8432                	mv	s0,a2
80010918:	bd39                	j	80010736 <.L109>

8001091a <.L88>:
8001091a:	4401                	li	s0,0
8001091c:	bd29                	j	80010736 <.L109>

Disassembly of section .text.libc.__umoddi3:

8001091e <__umoddi3>:
8001091e:	1101                	add	sp,sp,-32
80010920:	cc22                	sw	s0,24(sp)
80010922:	ca26                	sw	s1,20(sp)
80010924:	c84a                	sw	s2,16(sp)
80010926:	c64e                	sw	s3,12(sp)
80010928:	c452                	sw	s4,8(sp)
8001092a:	ce06                	sw	ra,28(sp)
8001092c:	c256                	sw	s5,4(sp)
8001092e:	c05a                	sw	s6,0(sp)
80010930:	892a                	mv	s2,a0
80010932:	84ae                	mv	s1,a1
80010934:	8432                	mv	s0,a2
80010936:	89b6                	mv	s3,a3
80010938:	8a36                	mv	s4,a3
8001093a:	2e069c63          	bnez	a3,80010c32 <.L111>
8001093e:	e589                	bnez	a1,80010948 <.L112>
80010940:	02c557b3          	divu	a5,a0,a2

80010944 <.L174>:
80010944:	4701                	li	a4,0
80010946:	a815                	j	8001097a <.L113>

80010948 <.L112>:
80010948:	010007b7          	lui	a5,0x1000
8001094c:	16f67163          	bgeu	a2,a5,80010aae <.L114>
80010950:	4791                	li	a5,4
80010952:	0cc7e063          	bltu	a5,a2,80010a12 <.L116>
80010956:	470d                	li	a4,3
80010958:	04e60d63          	beq	a2,a4,800109b2 <.L118>
8001095c:	0af60363          	beq	a2,a5,80010a02 <.L119>
80010960:	4785                	li	a5,1
80010962:	3ef60363          	beq	a2,a5,80010d48 <.L152>
80010966:	4789                	li	a5,2
80010968:	3ef61363          	bne	a2,a5,80010d4e <.L153>
8001096c:	01f59713          	sll	a4,a1,0x1f
80010970:	00155793          	srl	a5,a0,0x1
80010974:	8fd9                	or	a5,a5,a4
80010976:	0015d713          	srl	a4,a1,0x1

8001097a <.L113>:
8001097a:	02870733          	mul	a4,a4,s0
8001097e:	40f2                	lw	ra,28(sp)
80010980:	4a22                	lw	s4,8(sp)
80010982:	4a92                	lw	s5,4(sp)
80010984:	4b02                	lw	s6,0(sp)
80010986:	02f989b3          	mul	s3,s3,a5
8001098a:	02f40533          	mul	a0,s0,a5
8001098e:	99ba                	add	s3,s3,a4
80010990:	02f43433          	mulhu	s0,s0,a5
80010994:	40a90533          	sub	a0,s2,a0
80010998:	00a935b3          	sltu	a1,s2,a0
8001099c:	4942                	lw	s2,16(sp)
8001099e:	99a2                	add	s3,s3,s0
800109a0:	4462                	lw	s0,24(sp)
800109a2:	413484b3          	sub	s1,s1,s3
800109a6:	40b485b3          	sub	a1,s1,a1
800109aa:	49b2                	lw	s3,12(sp)
800109ac:	44d2                	lw	s1,20(sp)
800109ae:	6105                	add	sp,sp,32
800109b0:	8082                	ret

800109b2 <.L118>:
800109b2:	555557b7          	lui	a5,0x55555
800109b6:	55578793          	add	a5,a5,1365 # 55555555 <__NONCACHEABLE_RAM_segment_end__+0x14555555>
800109ba:	02b7b6b3          	mulhu	a3,a5,a1
800109be:	02a7b633          	mulhu	a2,a5,a0
800109c2:	02a78733          	mul	a4,a5,a0
800109c6:	02b787b3          	mul	a5,a5,a1
800109ca:	97b2                	add	a5,a5,a2
800109cc:	00c7b633          	sltu	a2,a5,a2
800109d0:	9636                	add	a2,a2,a3
800109d2:	00f706b3          	add	a3,a4,a5
800109d6:	00e6b733          	sltu	a4,a3,a4
800109da:	9732                	add	a4,a4,a2
800109dc:	97ba                	add	a5,a5,a4
800109de:	00e7b5b3          	sltu	a1,a5,a4
800109e2:	9736                	add	a4,a4,a3
800109e4:	00d736b3          	sltu	a3,a4,a3
800109e8:	0705                	add	a4,a4,1
800109ea:	97b6                	add	a5,a5,a3
800109ec:	00173713          	seqz	a4,a4
800109f0:	00d7b6b3          	sltu	a3,a5,a3
800109f4:	962e                	add	a2,a2,a1
800109f6:	97ba                	add	a5,a5,a4
800109f8:	96b2                	add	a3,a3,a2
800109fa:	00e7b733          	sltu	a4,a5,a4
800109fe:	9736                	add	a4,a4,a3
80010a00:	bfad                	j	8001097a <.L113>

80010a02 <.L119>:
80010a02:	01e59713          	sll	a4,a1,0x1e
80010a06:	00255793          	srl	a5,a0,0x2
80010a0a:	8fd9                	or	a5,a5,a4
80010a0c:	0025d713          	srl	a4,a1,0x2
80010a10:	b7ad                	j	8001097a <.L113>

80010a12 <.L116>:
80010a12:	67c1                	lui	a5,0x10
80010a14:	02c5d733          	divu	a4,a1,a2
80010a18:	01055693          	srl	a3,a0,0x10
80010a1c:	02f67b63          	bgeu	a2,a5,80010a52 <.L126>
80010a20:	02c707b3          	mul	a5,a4,a2
80010a24:	40f587b3          	sub	a5,a1,a5
80010a28:	07c2                	sll	a5,a5,0x10
80010a2a:	97b6                	add	a5,a5,a3
80010a2c:	02c7d633          	divu	a2,a5,a2
80010a30:	028606b3          	mul	a3,a2,s0
80010a34:	0642                	sll	a2,a2,0x10
80010a36:	8f95                	sub	a5,a5,a3
80010a38:	01079693          	sll	a3,a5,0x10
80010a3c:	01051793          	sll	a5,a0,0x10
80010a40:	83c1                	srl	a5,a5,0x10
80010a42:	97b6                	add	a5,a5,a3
80010a44:	0287d7b3          	divu	a5,a5,s0
80010a48:	97b2                	add	a5,a5,a2
80010a4a:	00c7b633          	sltu	a2,a5,a2
80010a4e:	9732                	add	a4,a4,a2
80010a50:	b72d                	j	8001097a <.L113>

80010a52 <.L126>:
80010a52:	02c707b3          	mul	a5,a4,a2
80010a56:	01855613          	srl	a2,a0,0x18
80010a5a:	0ff6f693          	zext.b	a3,a3
80010a5e:	40f587b3          	sub	a5,a1,a5
80010a62:	07a2                	sll	a5,a5,0x8
80010a64:	963e                	add	a2,a2,a5
80010a66:	028657b3          	divu	a5,a2,s0
80010a6a:	028785b3          	mul	a1,a5,s0
80010a6e:	07a2                	sll	a5,a5,0x8
80010a70:	8e0d                	sub	a2,a2,a1
80010a72:	0622                	sll	a2,a2,0x8
80010a74:	96b2                	add	a3,a3,a2
80010a76:	0286d5b3          	divu	a1,a3,s0
80010a7a:	97ae                	add	a5,a5,a1
80010a7c:	07a2                	sll	a5,a5,0x8
80010a7e:	02858633          	mul	a2,a1,s0
80010a82:	8e91                	sub	a3,a3,a2
80010a84:	00855613          	srl	a2,a0,0x8
80010a88:	0ff67613          	zext.b	a2,a2
80010a8c:	06a2                	sll	a3,a3,0x8
80010a8e:	96b2                	add	a3,a3,a2
80010a90:	0286d633          	divu	a2,a3,s0
80010a94:	97b2                	add	a5,a5,a2
80010a96:	07a2                	sll	a5,a5,0x8
80010a98:	02860533          	mul	a0,a2,s0
80010a9c:	0ff97613          	zext.b	a2,s2
80010aa0:	8e89                	sub	a3,a3,a0
80010aa2:	06a2                	sll	a3,a3,0x8
80010aa4:	96b2                	add	a3,a3,a2
80010aa6:	0286d6b3          	divu	a3,a3,s0
80010aaa:	97b6                	add	a5,a5,a3
80010aac:	b5f9                	j	8001097a <.L113>

80010aae <.L114>:
80010aae:	a4818b13          	add	s6,gp,-1464 # 8000d918 <__SEGGER_RTL_Moeller_inverse_lut>
80010ab2:	0ac5fe63          	bgeu	a1,a2,80010b6e <.L128>
80010ab6:	10000737          	lui	a4,0x10000
80010aba:	87b2                	mv	a5,a2
80010abc:	00e67563          	bgeu	a2,a4,80010ac6 <.L129>
80010ac0:	00461793          	sll	a5,a2,0x4
80010ac4:	4a11                	li	s4,4

80010ac6 <.L129>:
80010ac6:	40000737          	lui	a4,0x40000
80010aca:	00e7f463          	bgeu	a5,a4,80010ad2 <.L130>
80010ace:	0a09                	add	s4,s4,2
80010ad0:	078a                	sll	a5,a5,0x2

80010ad2 <.L130>:
80010ad2:	0007c363          	bltz	a5,80010ad8 <.L131>
80010ad6:	0a05                	add	s4,s4,1

80010ad8 <.L131>:
80010ad8:	8652                	mv	a2,s4
80010ada:	854a                	mv	a0,s2
80010adc:	85a6                	mv	a1,s1
80010ade:	3409                	jal	800104e0 <__ashldi3>
80010ae0:	01441a33          	sll	s4,s0,s4
80010ae4:	016a5793          	srl	a5,s4,0x16
80010ae8:	e0078793          	add	a5,a5,-512 # fe00 <__AHB_SRAM_segment_size__+0x7e00>
80010aec:	0786                	sll	a5,a5,0x1
80010aee:	97da                	add	a5,a5,s6
80010af0:	0007d783          	lhu	a5,0(a5)
80010af4:	00ba5813          	srl	a6,s4,0xb
80010af8:	001a7713          	and	a4,s4,1
80010afc:	02f78633          	mul	a2,a5,a5
80010b00:	0792                	sll	a5,a5,0x4
80010b02:	001a5693          	srl	a3,s4,0x1
80010b06:	0805                	add	a6,a6,1
80010b08:	03063633          	mulhu	a2,a2,a6
80010b0c:	8f91                	sub	a5,a5,a2
80010b0e:	96ba                	add	a3,a3,a4
80010b10:	17fd                	add	a5,a5,-1
80010b12:	c319                	beqz	a4,80010b18 <.L132>
80010b14:	0017d713          	srl	a4,a5,0x1

80010b18 <.L132>:
80010b18:	02f686b3          	mul	a3,a3,a5
80010b1c:	8f15                	sub	a4,a4,a3
80010b1e:	02e7b733          	mulhu	a4,a5,a4
80010b22:	07be                	sll	a5,a5,0xf
80010b24:	8305                	srl	a4,a4,0x1
80010b26:	97ba                	add	a5,a5,a4
80010b28:	8752                	mv	a4,s4
80010b2a:	034786b3          	mul	a3,a5,s4
80010b2e:	9736                	add	a4,a4,a3
80010b30:	00d736b3          	sltu	a3,a4,a3
80010b34:	8752                	mv	a4,s4
80010b36:	9736                	add	a4,a4,a3
80010b38:	0347b6b3          	mulhu	a3,a5,s4
80010b3c:	9736                	add	a4,a4,a3
80010b3e:	8f99                	sub	a5,a5,a4
80010b40:	02b7b733          	mulhu	a4,a5,a1
80010b44:	02b787b3          	mul	a5,a5,a1
80010b48:	00a786b3          	add	a3,a5,a0
80010b4c:	00f6b7b3          	sltu	a5,a3,a5
80010b50:	95be                	add	a1,a1,a5
80010b52:	972e                	add	a4,a4,a1
80010b54:	00170793          	add	a5,a4,1 # 40000001 <__SDRAM_segment_start__+0x1>
80010b58:	02fa0633          	mul	a2,s4,a5
80010b5c:	8d11                	sub	a0,a0,a2
80010b5e:	00a6f463          	bgeu	a3,a0,80010b66 <.L133>
80010b62:	9552                	add	a0,a0,s4
80010b64:	87ba                	mv	a5,a4

80010b66 <.L133>:
80010b66:	dd456fe3          	bltu	a0,s4,80010944 <.L174>

80010b6a <.L160>:
80010b6a:	0785                	add	a5,a5,1
80010b6c:	bbe1                	j	80010944 <.L174>

80010b6e <.L128>:
80010b6e:	02c5dab3          	divu	s5,a1,a2
80010b72:	10000737          	lui	a4,0x10000
80010b76:	87b2                	mv	a5,a2
80010b78:	02ca85b3          	mul	a1,s5,a2
80010b7c:	40b485b3          	sub	a1,s1,a1
80010b80:	00e67563          	bgeu	a2,a4,80010b8a <.L135>
80010b84:	00461793          	sll	a5,a2,0x4
80010b88:	4a11                	li	s4,4

80010b8a <.L135>:
80010b8a:	40000737          	lui	a4,0x40000
80010b8e:	00e7f463          	bgeu	a5,a4,80010b96 <.L136>
80010b92:	0a09                	add	s4,s4,2
80010b94:	078a                	sll	a5,a5,0x2

80010b96 <.L136>:
80010b96:	0007c363          	bltz	a5,80010b9c <.L137>
80010b9a:	0a05                	add	s4,s4,1

80010b9c <.L137>:
80010b9c:	8652                	mv	a2,s4
80010b9e:	854a                	mv	a0,s2
80010ba0:	3281                	jal	800104e0 <__ashldi3>
80010ba2:	01441a33          	sll	s4,s0,s4
80010ba6:	016a5793          	srl	a5,s4,0x16
80010baa:	e0078793          	add	a5,a5,-512
80010bae:	0786                	sll	a5,a5,0x1
80010bb0:	9b3e                	add	s6,s6,a5
80010bb2:	000b5783          	lhu	a5,0(s6)
80010bb6:	00ba5813          	srl	a6,s4,0xb
80010bba:	001a7713          	and	a4,s4,1
80010bbe:	02f78633          	mul	a2,a5,a5
80010bc2:	0792                	sll	a5,a5,0x4
80010bc4:	001a5693          	srl	a3,s4,0x1
80010bc8:	0805                	add	a6,a6,1
80010bca:	03063633          	mulhu	a2,a2,a6
80010bce:	8f91                	sub	a5,a5,a2
80010bd0:	96ba                	add	a3,a3,a4
80010bd2:	17fd                	add	a5,a5,-1
80010bd4:	c319                	beqz	a4,80010bda <.L138>
80010bd6:	0017d713          	srl	a4,a5,0x1

80010bda <.L138>:
80010bda:	02f686b3          	mul	a3,a3,a5
80010bde:	8f15                	sub	a4,a4,a3
80010be0:	02e7b733          	mulhu	a4,a5,a4
80010be4:	07be                	sll	a5,a5,0xf
80010be6:	8305                	srl	a4,a4,0x1
80010be8:	97ba                	add	a5,a5,a4
80010bea:	8752                	mv	a4,s4
80010bec:	034786b3          	mul	a3,a5,s4
80010bf0:	9736                	add	a4,a4,a3
80010bf2:	00d736b3          	sltu	a3,a4,a3
80010bf6:	8752                	mv	a4,s4
80010bf8:	9736                	add	a4,a4,a3
80010bfa:	0347b6b3          	mulhu	a3,a5,s4
80010bfe:	9736                	add	a4,a4,a3
80010c00:	8f99                	sub	a5,a5,a4
80010c02:	02b7b733          	mulhu	a4,a5,a1
80010c06:	02b787b3          	mul	a5,a5,a1
80010c0a:	00a786b3          	add	a3,a5,a0
80010c0e:	00f6b7b3          	sltu	a5,a3,a5
80010c12:	95be                	add	a1,a1,a5
80010c14:	972e                	add	a4,a4,a1
80010c16:	00170793          	add	a5,a4,1 # 40000001 <__SDRAM_segment_start__+0x1>
80010c1a:	02fa0633          	mul	a2,s4,a5
80010c1e:	8d11                	sub	a0,a0,a2
80010c20:	00a6f463          	bgeu	a3,a0,80010c28 <.L139>
80010c24:	9552                	add	a0,a0,s4
80010c26:	87ba                	mv	a5,a4

80010c28 <.L139>:
80010c28:	01456363          	bltu	a0,s4,80010c2e <.L140>
80010c2c:	0785                	add	a5,a5,1

80010c2e <.L140>:
80010c2e:	8756                	mv	a4,s5
80010c30:	b3a9                	j	8001097a <.L113>

80010c32 <.L111>:
80010c32:	67c1                	lui	a5,0x10
80010c34:	4a81                	li	s5,0
80010c36:	00f6f563          	bgeu	a3,a5,80010c40 <.L141>
80010c3a:	01069a13          	sll	s4,a3,0x10
80010c3e:	4ac1                	li	s5,16

80010c40 <.L141>:
80010c40:	010007b7          	lui	a5,0x1000
80010c44:	00fa7463          	bgeu	s4,a5,80010c4c <.L142>
80010c48:	0aa1                	add	s5,s5,8
80010c4a:	0a22                	sll	s4,s4,0x8

80010c4c <.L142>:
80010c4c:	100007b7          	lui	a5,0x10000
80010c50:	00fa7463          	bgeu	s4,a5,80010c58 <.L143>
80010c54:	0a91                	add	s5,s5,4
80010c56:	0a12                	sll	s4,s4,0x4

80010c58 <.L143>:
80010c58:	400007b7          	lui	a5,0x40000
80010c5c:	00fa7463          	bgeu	s4,a5,80010c64 <.L144>
80010c60:	0a89                	add	s5,s5,2
80010c62:	0a0a                	sll	s4,s4,0x2

80010c64 <.L144>:
80010c64:	000a4363          	bltz	s4,80010c6a <.L145>
80010c68:	0a85                	add	s5,s5,1

80010c6a <.L145>:
80010c6a:	01f49793          	sll	a5,s1,0x1f
80010c6e:	8656                	mv	a2,s5
80010c70:	00195a13          	srl	s4,s2,0x1
80010c74:	8522                	mv	a0,s0
80010c76:	85ce                	mv	a1,s3
80010c78:	0147ea33          	or	s4,a5,s4
80010c7c:	3095                	jal	800104e0 <__ashldi3>
80010c7e:	0165d613          	srl	a2,a1,0x16
80010c82:	e0060613          	add	a2,a2,-512
80010c86:	0606                	sll	a2,a2,0x1
80010c88:	a4818793          	add	a5,gp,-1464 # 8000d918 <__SEGGER_RTL_Moeller_inverse_lut>
80010c8c:	97b2                	add	a5,a5,a2
80010c8e:	0007d783          	lhu	a5,0(a5) # 40000000 <__SDRAM_segment_start__>
80010c92:	00b5d513          	srl	a0,a1,0xb
80010c96:	0015f713          	and	a4,a1,1
80010c9a:	02f78633          	mul	a2,a5,a5
80010c9e:	0792                	sll	a5,a5,0x4
80010ca0:	0015d693          	srl	a3,a1,0x1
80010ca4:	0505                	add	a0,a0,1
80010ca6:	02a63633          	mulhu	a2,a2,a0
80010caa:	8f91                	sub	a5,a5,a2
80010cac:	0014db13          	srl	s6,s1,0x1
80010cb0:	96ba                	add	a3,a3,a4
80010cb2:	17fd                	add	a5,a5,-1
80010cb4:	c319                	beqz	a4,80010cba <.L146>
80010cb6:	0017d713          	srl	a4,a5,0x1

80010cba <.L146>:
80010cba:	02f686b3          	mul	a3,a3,a5
80010cbe:	8f15                	sub	a4,a4,a3
80010cc0:	02e7b733          	mulhu	a4,a5,a4
80010cc4:	07be                	sll	a5,a5,0xf
80010cc6:	8305                	srl	a4,a4,0x1
80010cc8:	97ba                	add	a5,a5,a4
80010cca:	872e                	mv	a4,a1
80010ccc:	02b786b3          	mul	a3,a5,a1
80010cd0:	9736                	add	a4,a4,a3
80010cd2:	00d736b3          	sltu	a3,a4,a3
80010cd6:	872e                	mv	a4,a1
80010cd8:	9736                	add	a4,a4,a3
80010cda:	02b7b6b3          	mulhu	a3,a5,a1
80010cde:	9736                	add	a4,a4,a3
80010ce0:	8f99                	sub	a5,a5,a4
80010ce2:	0367b733          	mulhu	a4,a5,s6
80010ce6:	036787b3          	mul	a5,a5,s6
80010cea:	014786b3          	add	a3,a5,s4
80010cee:	00f6b7b3          	sltu	a5,a3,a5
80010cf2:	97da                	add	a5,a5,s6
80010cf4:	973e                	add	a4,a4,a5
80010cf6:	00170793          	add	a5,a4,1
80010cfa:	02f58633          	mul	a2,a1,a5
80010cfe:	40ca0a33          	sub	s4,s4,a2
80010d02:	0146f463          	bgeu	a3,s4,80010d0a <.L147>
80010d06:	9a2e                	add	s4,s4,a1
80010d08:	87ba                	mv	a5,a4

80010d0a <.L147>:
80010d0a:	00ba6363          	bltu	s4,a1,80010d10 <.L148>
80010d0e:	0785                	add	a5,a5,1

80010d10 <.L148>:
80010d10:	477d                	li	a4,31
80010d12:	41570733          	sub	a4,a4,s5
80010d16:	00e7d7b3          	srl	a5,a5,a4
80010d1a:	c391                	beqz	a5,80010d1e <.L149>
80010d1c:	17fd                	add	a5,a5,-1

80010d1e <.L149>:
80010d1e:	0287b633          	mulhu	a2,a5,s0
80010d22:	02f98733          	mul	a4,s3,a5
80010d26:	028786b3          	mul	a3,a5,s0
80010d2a:	9732                	add	a4,a4,a2
80010d2c:	40e48733          	sub	a4,s1,a4
80010d30:	40d906b3          	sub	a3,s2,a3
80010d34:	00d93633          	sltu	a2,s2,a3
80010d38:	8f11                	sub	a4,a4,a2
80010d3a:	c13765e3          	bltu	a4,s3,80010944 <.L174>
80010d3e:	e2e996e3          	bne	s3,a4,80010b6a <.L160>
80010d42:	c086e1e3          	bltu	a3,s0,80010944 <.L174>
80010d46:	b515                	j	80010b6a <.L160>

80010d48 <.L152>:
80010d48:	87aa                	mv	a5,a0
80010d4a:	872e                	mv	a4,a1
80010d4c:	b13d                	j	8001097a <.L113>

80010d4e <.L153>:
80010d4e:	4781                	li	a5,0
80010d50:	bed5                	j	80010944 <.L174>

Disassembly of section .text.libc.abs:

80010d52 <abs>:
80010d52:	41f55793          	sra	a5,a0,0x1f
80010d56:	8d3d                	xor	a0,a0,a5
80010d58:	8d1d                	sub	a0,a0,a5
80010d5a:	8082                	ret

Disassembly of section .text.libc.memcpy:

80010d5c <memcpy>:
80010d5c:	c251                	beqz	a2,80010de0 <.Lmemcpy_done>
80010d5e:	87aa                	mv	a5,a0
80010d60:	00b546b3          	xor	a3,a0,a1
80010d64:	06fa                	sll	a3,a3,0x1e
80010d66:	e2bd                	bnez	a3,80010dcc <.Lmemcpy_byte_copy>
80010d68:	01e51693          	sll	a3,a0,0x1e
80010d6c:	ce81                	beqz	a3,80010d84 <.Lmemcpy_aligned>

80010d6e <.Lmemcpy_word_align>:
80010d6e:	00058683          	lb	a3,0(a1)
80010d72:	00d50023          	sb	a3,0(a0)
80010d76:	0585                	add	a1,a1,1
80010d78:	0505                	add	a0,a0,1
80010d7a:	167d                	add	a2,a2,-1
80010d7c:	c22d                	beqz	a2,80010dde <.Lmemcpy_memcpy_end>
80010d7e:	01e51693          	sll	a3,a0,0x1e
80010d82:	f6f5                	bnez	a3,80010d6e <.Lmemcpy_word_align>

80010d84 <.Lmemcpy_aligned>:
80010d84:	02000693          	li	a3,32
80010d88:	02d66763          	bltu	a2,a3,80010db6 <.Lmemcpy_word_copy>

80010d8c <.Lmemcpy_aligned_block_copy_loop>:
80010d8c:	4198                	lw	a4,0(a1)
80010d8e:	c118                	sw	a4,0(a0)
80010d90:	41d8                	lw	a4,4(a1)
80010d92:	c158                	sw	a4,4(a0)
80010d94:	4598                	lw	a4,8(a1)
80010d96:	c518                	sw	a4,8(a0)
80010d98:	45d8                	lw	a4,12(a1)
80010d9a:	c558                	sw	a4,12(a0)
80010d9c:	4998                	lw	a4,16(a1)
80010d9e:	c918                	sw	a4,16(a0)
80010da0:	49d8                	lw	a4,20(a1)
80010da2:	c958                	sw	a4,20(a0)
80010da4:	4d98                	lw	a4,24(a1)
80010da6:	cd18                	sw	a4,24(a0)
80010da8:	4dd8                	lw	a4,28(a1)
80010daa:	cd58                	sw	a4,28(a0)
80010dac:	9536                	add	a0,a0,a3
80010dae:	95b6                	add	a1,a1,a3
80010db0:	8e15                	sub	a2,a2,a3
80010db2:	fcd67de3          	bgeu	a2,a3,80010d8c <.Lmemcpy_aligned_block_copy_loop>

80010db6 <.Lmemcpy_word_copy>:
80010db6:	c605                	beqz	a2,80010dde <.Lmemcpy_memcpy_end>
80010db8:	4691                	li	a3,4
80010dba:	00d66963          	bltu	a2,a3,80010dcc <.Lmemcpy_byte_copy>

80010dbe <.Lmemcpy_word_copy_loop>:
80010dbe:	4198                	lw	a4,0(a1)
80010dc0:	c118                	sw	a4,0(a0)
80010dc2:	9536                	add	a0,a0,a3
80010dc4:	95b6                	add	a1,a1,a3
80010dc6:	8e15                	sub	a2,a2,a3
80010dc8:	fed67be3          	bgeu	a2,a3,80010dbe <.Lmemcpy_word_copy_loop>

80010dcc <.Lmemcpy_byte_copy>:
80010dcc:	ca09                	beqz	a2,80010dde <.Lmemcpy_memcpy_end>

80010dce <.Lmemcpy_byte_copy_loop>:
80010dce:	00058703          	lb	a4,0(a1)
80010dd2:	00e50023          	sb	a4,0(a0)
80010dd6:	0585                	add	a1,a1,1
80010dd8:	0505                	add	a0,a0,1
80010dda:	167d                	add	a2,a2,-1
80010ddc:	fa6d                	bnez	a2,80010dce <.Lmemcpy_byte_copy_loop>

80010dde <.Lmemcpy_memcpy_end>:
80010dde:	853e                	mv	a0,a5

80010de0 <.Lmemcpy_done>:
80010de0:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_pow10f:

80010de2 <__SEGGER_RTL_pow10f>:
80010de2:	1101                	add	sp,sp,-32
80010de4:	cc22                	sw	s0,24(sp)
80010de6:	c64e                	sw	s3,12(sp)
80010de8:	ce06                	sw	ra,28(sp)
80010dea:	ca26                	sw	s1,20(sp)
80010dec:	c84a                	sw	s2,16(sp)
80010dee:	842a                	mv	s0,a0
80010df0:	4981                	li	s3,0
80010df2:	00055563          	bgez	a0,80010dfc <.L17>
80010df6:	40a00433          	neg	s0,a0
80010dfa:	4985                	li	s3,1

80010dfc <.L17>:
80010dfc:	0801a503          	lw	a0,128(gp) # 8000df50 <.Lmerged_single+0x4>
80010e00:	e4818493          	add	s1,gp,-440 # 8000dd18 <__SEGGER_RTL_aPower2f>

80010e04 <.L18>:
80010e04:	ec19                	bnez	s0,80010e22 <.L20>
80010e06:	00098763          	beqz	s3,80010e14 <.L16>
80010e0a:	85aa                	mv	a1,a0
80010e0c:	0801a503          	lw	a0,128(gp) # 8000df50 <.Lmerged_single+0x4>
80010e10:	440020ef          	jal	80013250 <__divsf3>

80010e14 <.L16>:
80010e14:	40f2                	lw	ra,28(sp)
80010e16:	4462                	lw	s0,24(sp)
80010e18:	44d2                	lw	s1,20(sp)
80010e1a:	4942                	lw	s2,16(sp)
80010e1c:	49b2                	lw	s3,12(sp)
80010e1e:	6105                	add	sp,sp,32
80010e20:	8082                	ret

80010e22 <.L20>:
80010e22:	00147793          	and	a5,s0,1
80010e26:	c781                	beqz	a5,80010e2e <.L19>
80010e28:	408c                	lw	a1,0(s1)
80010e2a:	266020ef          	jal	80013090 <__mulsf3>

80010e2e <.L19>:
80010e2e:	8405                	sra	s0,s0,0x1
80010e30:	0491                	add	s1,s1,4
80010e32:	bfc9                	j	80010e04 <.L18>

Disassembly of section .text.libc.__SEGGER_RTL_prin_flush:

80010e34 <__SEGGER_RTL_prin_flush>:
80010e34:	4950                	lw	a2,20(a0)
80010e36:	ce19                	beqz	a2,80010e54 <.L20>
80010e38:	511c                	lw	a5,32(a0)
80010e3a:	1141                	add	sp,sp,-16
80010e3c:	c422                	sw	s0,8(sp)
80010e3e:	c606                	sw	ra,12(sp)
80010e40:	842a                	mv	s0,a0
80010e42:	c399                	beqz	a5,80010e48 <.L12>
80010e44:	490c                	lw	a1,16(a0)
80010e46:	9782                	jalr	a5

80010e48 <.L12>:
80010e48:	40b2                	lw	ra,12(sp)
80010e4a:	00042a23          	sw	zero,20(s0)
80010e4e:	4422                	lw	s0,8(sp)
80010e50:	0141                	add	sp,sp,16
80010e52:	8082                	ret

80010e54 <.L20>:
80010e54:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_pre_padding:

80010e56 <__SEGGER_RTL_pre_padding>:
80010e56:	0105f793          	and	a5,a1,16
80010e5a:	eb91                	bnez	a5,80010e6e <.L40>
80010e5c:	2005f793          	and	a5,a1,512
80010e60:	02000593          	li	a1,32
80010e64:	c399                	beqz	a5,80010e6a <.L42>
80010e66:	03000593          	li	a1,48

80010e6a <.L42>:
80010e6a:	3230206f          	j	8001398c <__SEGGER_RTL_print_padding>

80010e6e <.L40>:
80010e6e:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_init_prin_l:

80010e70 <__SEGGER_RTL_init_prin_l>:
80010e70:	1141                	add	sp,sp,-16
80010e72:	c226                	sw	s1,4(sp)
80010e74:	02400613          	li	a2,36
80010e78:	84ae                	mv	s1,a1
80010e7a:	4581                	li	a1,0
80010e7c:	c422                	sw	s0,8(sp)
80010e7e:	c606                	sw	ra,12(sp)
80010e80:	842a                	mv	s0,a0
80010e82:	0fb020ef          	jal	8001377c <memset>
80010e86:	40b2                	lw	ra,12(sp)
80010e88:	cc44                	sw	s1,28(s0)
80010e8a:	4422                	lw	s0,8(sp)
80010e8c:	4492                	lw	s1,4(sp)
80010e8e:	0141                	add	sp,sp,16
80010e90:	8082                	ret

Disassembly of section .text.libc.vfprintf:

80010e92 <vfprintf>:
80010e92:	1101                	add	sp,sp,-32
80010e94:	cc22                	sw	s0,24(sp)
80010e96:	ca26                	sw	s1,20(sp)
80010e98:	ce06                	sw	ra,28(sp)
80010e9a:	84ae                	mv	s1,a1
80010e9c:	842a                	mv	s0,a0
80010e9e:	c632                	sw	a2,12(sp)
80010ea0:	05d030ef          	jal	800146fc <__SEGGER_RTL_current_locale>
80010ea4:	85aa                	mv	a1,a0
80010ea6:	8522                	mv	a0,s0
80010ea8:	4462                	lw	s0,24(sp)
80010eaa:	46b2                	lw	a3,12(sp)
80010eac:	40f2                	lw	ra,28(sp)
80010eae:	8626                	mv	a2,s1
80010eb0:	44d2                	lw	s1,20(sp)
80010eb2:	6105                	add	sp,sp,32
80010eb4:	3030206f          	j	800139b6 <vfprintf_l>

Disassembly of section .text.libc.printf:

80010eb8 <printf>:
80010eb8:	7139                	add	sp,sp,-64
80010eba:	da3e                	sw	a5,52(sp)
80010ebc:	d22e                	sw	a1,36(sp)
80010ebe:	85aa                	mv	a1,a0
80010ec0:	84822503          	lw	a0,-1976(tp) # fffff848 <__APB_SRAM_segment_end__+0xbf0d848>
80010ec4:	d432                	sw	a2,40(sp)
80010ec6:	1050                	add	a2,sp,36
80010ec8:	ce06                	sw	ra,28(sp)
80010eca:	d636                	sw	a3,44(sp)
80010ecc:	d83a                	sw	a4,48(sp)
80010ece:	dc42                	sw	a6,56(sp)
80010ed0:	de46                	sw	a7,60(sp)
80010ed2:	c632                	sw	a2,12(sp)
80010ed4:	3f7d                	jal	80010e92 <vfprintf>
80010ed6:	40f2                	lw	ra,28(sp)
80010ed8:	6121                	add	sp,sp,64
80010eda:	8082                	ret

Disassembly of section .segger.init.__SEGGER_init_heap:

80010edc <__SEGGER_init_heap>:
80010edc:	40000537          	lui	a0,0x40000
80010ee0:	00050513          	mv	a0,a0
80010ee4:	400045b7          	lui	a1,0x40004
80010ee8:	00058593          	mv	a1,a1
80010eec:	8d89                	sub	a1,a1,a0
80010eee:	a009                	j	80010ef0 <__SEGGER_RTL_init_heap>

Disassembly of section .text.libc.__SEGGER_RTL_init_heap:

80010ef0 <__SEGGER_RTL_init_heap>:
80010ef0:	479d                	li	a5,7
80010ef2:	00b7f763          	bgeu	a5,a1,80010f00 <.L68>
80010ef6:	84a22023          	sw	a0,-1984(tp) # fffff840 <__APB_SRAM_segment_end__+0xbf0d840>
80010efa:	00052023          	sw	zero,0(a0) # 40000000 <__SDRAM_segment_start__>
80010efe:	c14c                	sw	a1,4(a0)

80010f00 <.L68>:
80010f00:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_toupper:

80010f02 <__SEGGER_RTL_ascii_toupper>:
80010f02:	f9f50713          	add	a4,a0,-97
80010f06:	47e5                	li	a5,25
80010f08:	00e7e363          	bltu	a5,a4,80010f0e <.L5>
80010f0c:	1501                	add	a0,a0,-32

80010f0e <.L5>:
80010f0e:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_towupper:

80010f10 <__SEGGER_RTL_ascii_towupper>:
80010f10:	f9f50713          	add	a4,a0,-97
80010f14:	47e5                	li	a5,25
80010f16:	00e7e363          	bltu	a5,a4,80010f1c <.L12>
80010f1a:	1501                	add	a0,a0,-32

80010f1c <.L12>:
80010f1c:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_mbtowc:

80010f1e <__SEGGER_RTL_ascii_mbtowc>:
80010f1e:	87aa                	mv	a5,a0
80010f20:	4501                	li	a0,0
80010f22:	c195                	beqz	a1,80010f46 <.L55>
80010f24:	c20d                	beqz	a2,80010f46 <.L55>
80010f26:	0005c703          	lbu	a4,0(a1) # 40004000 <__SDRAM_segment_used_end__>
80010f2a:	07f00613          	li	a2,127
80010f2e:	5579                	li	a0,-2
80010f30:	00e66b63          	bltu	a2,a4,80010f46 <.L55>
80010f34:	c391                	beqz	a5,80010f38 <.L57>
80010f36:	c398                	sw	a4,0(a5)

80010f38 <.L57>:
80010f38:	0006a023          	sw	zero,0(a3)
80010f3c:	0006a223          	sw	zero,4(a3)
80010f40:	00e03533          	snez	a0,a4
80010f44:	8082                	ret

80010f46 <.L55>:
80010f46:	8082                	ret

Disassembly of section .text.core_local_mem_to_sys_address:

80010f48 <core_local_mem_to_sys_address>:
#define HPM_CORE0 (0U)
#define HPM_CORE1 (1U)

/* map core local memory(DLM/ILM) to system address */
static inline uint32_t core_local_mem_to_sys_address(uint8_t core_id, uint32_t addr)
{
80010f48:	1101                	add	sp,sp,-32
80010f4a:	87aa                	mv	a5,a0
80010f4c:	c42e                	sw	a1,8(sp)
80010f4e:	00f107a3          	sb	a5,15(sp)
    uint32_t sys_addr;
    if (ADDRESS_IN_ILM(addr)) {
80010f52:	4722                	lw	a4,8(sp)
80010f54:	000407b7          	lui	a5,0x40
80010f58:	00f77863          	bgeu	a4,a5,80010f68 <.L2>
        sys_addr = ILM_TO_SYSTEM(addr);
80010f5c:	4722                	lw	a4,8(sp)
80010f5e:	010007b7          	lui	a5,0x1000
80010f62:	97ba                	add	a5,a5,a4
80010f64:	ce3e                	sw	a5,28(sp)
80010f66:	a01d                	j	80010f8c <.L3>

80010f68 <.L2>:
    } else if (ADDRESS_IN_DLM(addr)) {
80010f68:	4722                	lw	a4,8(sp)
80010f6a:	000807b7          	lui	a5,0x80
80010f6e:	00f76d63          	bltu	a4,a5,80010f88 <.L4>
80010f72:	4722                	lw	a4,8(sp)
80010f74:	000c07b7          	lui	a5,0xc0
80010f78:	00f77863          	bgeu	a4,a5,80010f88 <.L4>
        sys_addr = DLM_TO_SYSTEM(addr);
80010f7c:	4722                	lw	a4,8(sp)
80010f7e:	00fc07b7          	lui	a5,0xfc0
80010f82:	97ba                	add	a5,a5,a4
80010f84:	ce3e                	sw	a5,28(sp)
80010f86:	a019                	j	80010f8c <.L3>

80010f88 <.L4>:
    } else {
        return addr;
80010f88:	47a2                	lw	a5,8(sp)
80010f8a:	a821                	j	80010fa2 <.L5>

80010f8c <.L3>:
    }
    if (core_id == HPM_CORE1) {
80010f8c:	00f14703          	lbu	a4,15(sp)
80010f90:	4785                	li	a5,1
80010f92:	00f71763          	bne	a4,a5,80010fa0 <.L6>
        sys_addr += CORE1_ILM_SYSTEM_BASE - CORE0_ILM_SYSTEM_BASE;
80010f96:	4772                	lw	a4,28(sp)
80010f98:	001807b7          	lui	a5,0x180
80010f9c:	97ba                	add	a5,a5,a4
80010f9e:	ce3e                	sw	a5,28(sp)

80010fa0 <.L6>:
    }

    return sys_addr;
80010fa0:	47f2                	lw	a5,28(sp)

80010fa2 <.L5>:
}
80010fa2:	853e                	mv	a0,a5
80010fa4:	6105                	add	sp,sp,32
80010fa6:	8082                	ret

Disassembly of section .text.rom_sdp_memcpy:

80010fa8 <rom_sdp_memcpy>:
 * @param [in] src Source address for memcpy
 * @param [in] length Size of data for memcpy operation
 * @return API execution status
 */
static inline hpm_stat_t rom_sdp_memcpy(sdp_dma_ctx_t *dma_ctx, void *dst, const void *src, uint32_t length)
{
80010fa8:	1101                	add	sp,sp,-32
80010faa:	ce06                	sw	ra,28(sp)
80010fac:	c62a                	sw	a0,12(sp)
80010fae:	c42e                	sw	a1,8(sp)
80010fb0:	c232                	sw	a2,4(sp)
80010fb2:	c036                	sw	a3,0(sp)
    return ROM_API_TABLE_ROOT->sdp_driver_if->memcpy(dma_ctx, dst, src, length);
80010fb4:	200207b7          	lui	a5,0x20020
80010fb8:	f0078793          	add	a5,a5,-256 # 2001ff00 <__SHARE_RAM_segment_end__+0x1ee9ff00>
80010fbc:	4fdc                	lw	a5,28(a5)
80010fbe:	53dc                	lw	a5,36(a5)
80010fc0:	4682                	lw	a3,0(sp)
80010fc2:	4612                	lw	a2,4(sp)
80010fc4:	45a2                	lw	a1,8(sp)
80010fc6:	4532                	lw	a0,12(sp)
80010fc8:	9782                	jalr	a5
80010fca:	87aa                	mv	a5,a0
}
80010fcc:	853e                	mv	a0,a5
80010fce:	40f2                	lw	ra,28(sp)
80010fd0:	6105                	add	sp,sp,32
80010fd2:	8082                	ret

Disassembly of section .text._clean_up:

80010fd4 <_clean_up>:
#define MAIN_ENTRY main
#endif
extern int MAIN_ENTRY(void);

__attribute__((weak)) void _clean_up(void)
{
80010fd4:	7139                	add	sp,sp,-64

80010fd6 <.LBB18>:
    clear_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
80010fd6:	6785                	lui	a5,0x1
80010fd8:	80078793          	add	a5,a5,-2048 # 800 <__ILM_segment_used_end__+0x3d2>
80010fdc:	3047b073          	csrc	mie,a5
}
80010fe0:	0001                	nop
80010fe2:	da02                	sw	zero,52(sp)
80010fe4:	d802                	sw	zero,48(sp)
80010fe6:	e40007b7          	lui	a5,0xe4000
80010fea:	d63e                	sw	a5,44(sp)
80010fec:	57d2                	lw	a5,52(sp)
80010fee:	d43e                	sw	a5,40(sp)
80010ff0:	57c2                	lw	a5,48(sp)
80010ff2:	d23e                	sw	a5,36(sp)

80010ff4 <.LBB20>:
            (target << HPM_PLIC_THRESHOLD_SHIFT_PER_TARGET));
80010ff4:	57a2                	lw	a5,40(sp)
80010ff6:	00c79713          	sll	a4,a5,0xc
            HPM_PLIC_THRESHOLD_OFFSET +
80010ffa:	57b2                	lw	a5,44(sp)
80010ffc:	973e                	add	a4,a4,a5
80010ffe:	002007b7          	lui	a5,0x200
80011002:	97ba                	add	a5,a5,a4
    volatile uint32_t *threshold_ptr = (volatile uint32_t *)(base +
80011004:	d03e                	sw	a5,32(sp)
    *threshold_ptr = threshold;
80011006:	5782                	lw	a5,32(sp)
80011008:	5712                	lw	a4,36(sp)
8001100a:	c398                	sw	a4,0(a5)
}
8001100c:	0001                	nop

8001100e <.LBE22>:
 * @param[in] threshold Threshold of IRQ can be serviced
 */
ATTR_ALWAYS_INLINE static inline void intc_set_threshold(uint32_t target, uint32_t threshold)
{
    __plic_set_threshold(HPM_PLIC_BASE, target, threshold);
}
8001100e:	0001                	nop

80011010 <.LBB24>:
    /* clean up plic, it will help while debugging */
    disable_irq_from_intc();
    intc_m_set_threshold(0);
    for (uint32_t irq = 0; irq < 128; irq++) {
80011010:	de02                	sw	zero,60(sp)
80011012:	a82d                	j	8001104c <.L2>

80011014 <.L3>:
80011014:	ce02                	sw	zero,28(sp)
80011016:	57f2                	lw	a5,60(sp)
80011018:	cc3e                	sw	a5,24(sp)
8001101a:	e40007b7          	lui	a5,0xe4000
8001101e:	ca3e                	sw	a5,20(sp)
80011020:	47f2                	lw	a5,28(sp)
80011022:	c83e                	sw	a5,16(sp)
80011024:	47e2                	lw	a5,24(sp)
80011026:	c63e                	sw	a5,12(sp)

80011028 <.LBB25>:
                                                          uint32_t target,
                                                          uint32_t irq)
{
    volatile uint32_t *claim_addr = (volatile uint32_t *)(base +
            HPM_PLIC_CLAIM_OFFSET +
            (target << HPM_PLIC_CLAIM_SHIFT_PER_TARGET));
80011028:	47c2                	lw	a5,16(sp)
8001102a:	00c79713          	sll	a4,a5,0xc
            HPM_PLIC_CLAIM_OFFSET +
8001102e:	47d2                	lw	a5,20(sp)
80011030:	973e                	add	a4,a4,a5
80011032:	002007b7          	lui	a5,0x200
80011036:	0791                	add	a5,a5,4 # 200004 <__AXI_SRAM_segment_size__+0x140004>
80011038:	97ba                	add	a5,a5,a4
    volatile uint32_t *claim_addr = (volatile uint32_t *)(base +
8001103a:	c43e                	sw	a5,8(sp)
    *claim_addr = irq;
8001103c:	47a2                	lw	a5,8(sp)
8001103e:	4732                	lw	a4,12(sp)
80011040:	c398                	sw	a4,0(a5)
}
80011042:	0001                	nop

80011044 <.LBE27>:
 *
 */
ATTR_ALWAYS_INLINE static inline void intc_complete_irq(uint32_t target, uint32_t irq)
{
    __plic_complete_irq(HPM_PLIC_BASE, target, irq);
}
80011044:	0001                	nop

80011046 <.LBE25>:
80011046:	57f2                	lw	a5,60(sp)
80011048:	0785                	add	a5,a5,1
8001104a:	de3e                	sw	a5,60(sp)

8001104c <.L2>:
8001104c:	5772                	lw	a4,60(sp)
8001104e:	07f00793          	li	a5,127
80011052:	fce7f1e3          	bgeu	a5,a4,80011014 <.L3>

80011056 <.LBB29>:
        intc_m_complete_irq(irq);
    }
    /* clear any bits left in plic enable register */
    for (uint32_t i = 0; i < 4; i++) {
80011056:	dc02                	sw	zero,56(sp)
80011058:	a821                	j	80011070 <.L4>

8001105a <.L5>:
        *(volatile uint32_t *)(HPM_PLIC_BASE + HPM_PLIC_ENABLE_OFFSET + (i << 2)) = 0;
8001105a:	57e2                	lw	a5,56(sp)
8001105c:	00279713          	sll	a4,a5,0x2
80011060:	e40027b7          	lui	a5,0xe4002
80011064:	97ba                	add	a5,a5,a4
80011066:	0007a023          	sw	zero,0(a5) # e4002000 <__FLASH_segment_end__+0x63802000>
    for (uint32_t i = 0; i < 4; i++) {
8001106a:	57e2                	lw	a5,56(sp)
8001106c:	0785                	add	a5,a5,1
8001106e:	dc3e                	sw	a5,56(sp)

80011070 <.L4>:
80011070:	5762                	lw	a4,56(sp)
80011072:	478d                	li	a5,3
80011074:	fee7f3e3          	bgeu	a5,a4,8001105a <.L5>

80011078 <.LBE29>:
    }
}
80011078:	0001                	nop
8001107a:	0001                	nop
8001107c:	6121                	add	sp,sp,64
8001107e:	8082                	ret

Disassembly of section .text.reset_handler:

80011080 <reset_handler>:
        ;
    }
}

__attribute__((weak)) void reset_handler(void)
{
80011080:	1141                	add	sp,sp,-16
80011082:	c606                	sw	ra,12(sp)
    fencei();
80011084:	0000100f          	fence.i

    /* Call platform specific hardware initialization */
    system_init();
80011088:	e6efd0ef          	jal	8000e6f6 <system_init>

    /* Entry function */
    MAIN_ENTRY();
8001108c:	f17fc0ef          	jal	8000dfa2 <main>
}
80011090:	0001                	nop
80011092:	40b2                	lw	ra,12(sp)
80011094:	0141                	add	sp,sp,16
80011096:	8082                	ret

Disassembly of section .text._init:

80011098 <_init>:
__attribute__((weak)) void *__dso_handle = (void *) &__dso_handle;
#endif

__attribute__((weak)) void _init(void)
{
}
80011098:	0001                	nop
8001109a:	8082                	ret

Disassembly of section .text.mchtmr_isr:

8001109c <mchtmr_isr>:
}
8001109c:	0001                	nop
8001109e:	8082                	ret

Disassembly of section .text.swi_isr:

800110a0 <swi_isr>:
}
800110a0:	0001                	nop
800110a2:	8082                	ret

Disassembly of section .text.exception_handler:

800110a4 <exception_handler>:

__attribute__((weak)) long exception_handler(long cause, long epc)
{
800110a4:	1141                	add	sp,sp,-16
800110a6:	c62a                	sw	a0,12(sp)
800110a8:	c42e                	sw	a1,8(sp)
    switch (cause) {
800110aa:	4732                	lw	a4,12(sp)
800110ac:	47bd                	li	a5,15
800110ae:	00e7ec63          	bltu	a5,a4,800110c6 <.L23>
800110b2:	47b2                	lw	a5,12(sp)
800110b4:	00279713          	sll	a4,a5,0x2
800110b8:	8000d7b7          	lui	a5,0x8000d
800110bc:	6a478793          	add	a5,a5,1700 # 8000d6a4 <.L7>
800110c0:	97ba                	add	a5,a5,a4
800110c2:	439c                	lw	a5,0(a5)
800110c4:	8782                	jr	a5

800110c6 <.L23>:
    case MCAUSE_LOAD_PAGE_FAULT:
        break;
    case MCAUSE_STORE_AMO_PAGE_FAULT:
        break;
    default:
        break;
800110c6:	0001                	nop
    }
    /* Unhandled Trap */
    return epc;
800110c8:	47a2                	lw	a5,8(sp)
}
800110ca:	853e                	mv	a0,a5
800110cc:	0141                	add	sp,sp,16
800110ce:	8082                	ret

Disassembly of section .text.enable_plic_feature:

800110d0 <enable_plic_feature>:
{
800110d0:	1141                	add	sp,sp,-16
    uint32_t plic_feature = 0;
800110d2:	c602                	sw	zero,12(sp)
    plic_feature |= HPM_PLIC_FEATURE_VECTORED_MODE;
800110d4:	47b2                	lw	a5,12(sp)
800110d6:	0027e793          	or	a5,a5,2
800110da:	c63e                	sw	a5,12(sp)
    plic_feature |= HPM_PLIC_FEATURE_PREEMPTIVE_PRIORITY_IRQ;
800110dc:	47b2                	lw	a5,12(sp)
800110de:	0017e793          	or	a5,a5,1
800110e2:	c63e                	sw	a5,12(sp)
800110e4:	e40007b7          	lui	a5,0xe4000
800110e8:	c43e                	sw	a5,8(sp)
800110ea:	47b2                	lw	a5,12(sp)
800110ec:	c23e                	sw	a5,4(sp)

800110ee <.LBB14>:
 * @param[in] feature Specific feature to be set
 *
 */
ATTR_ALWAYS_INLINE static inline void __plic_set_feature(uint32_t base, uint32_t feature)
{
    *(volatile uint32_t *)(base + HPM_PLIC_FEATURE_OFFSET) = feature;
800110ee:	47a2                	lw	a5,8(sp)
800110f0:	4712                	lw	a4,4(sp)
800110f2:	c398                	sw	a4,0(a5)
}
800110f4:	0001                	nop

800110f6 <.LBE14>:
}
800110f6:	0001                	nop
800110f8:	0141                	add	sp,sp,16
800110fa:	8082                	ret

Disassembly of section .text.sysctl_valid_cpu_index:

800110fc <sysctl_valid_cpu_index>:
{
800110fc:	1141                	add	sp,sp,-16
800110fe:	87aa                	mv	a5,a0
80011100:	00f107a3          	sb	a5,15(sp)
    if ((cpu != SYSCTL_CPU_CPU0) && (cpu != SYSCTL_CPU_CPU1)) {
80011104:	00f14783          	lbu	a5,15(sp)
80011108:	cb81                	beqz	a5,80011118 <.L14>
8001110a:	00f14703          	lbu	a4,15(sp)
8001110e:	4785                	li	a5,1
80011110:	00f70463          	beq	a4,a5,80011118 <.L14>
        return false;
80011114:	4781                	li	a5,0
80011116:	a011                	j	8001111a <.L15>

80011118 <.L14>:
    return true;
80011118:	4785                	li	a5,1

8001111a <.L15>:
}
8001111a:	853e                	mv	a0,a5
8001111c:	0141                	add	sp,sp,16
8001111e:	8082                	ret

Disassembly of section .text.sysctl_enable_group_resource:

80011120 <sysctl_enable_group_resource>:
{
80011120:	7179                	add	sp,sp,-48
80011122:	d606                	sw	ra,44(sp)
80011124:	c62a                	sw	a0,12(sp)
80011126:	87ae                	mv	a5,a1
80011128:	8736                	mv	a4,a3
8001112a:	00f105a3          	sb	a5,11(sp)
8001112e:	87b2                	mv	a5,a2
80011130:	00f11423          	sh	a5,8(sp)
80011134:	87ba                	mv	a5,a4
80011136:	00f10523          	sb	a5,10(sp)
    if (resource < sysctl_resource_linkable_start) {
8001113a:	00815703          	lhu	a4,8(sp)
8001113e:	0ff00793          	li	a5,255
80011142:	00e7e463          	bltu	a5,a4,8001114a <.L60>
        return status_invalid_argument;
80011146:	4789                	li	a5,2
80011148:	a8e5                	j	80011240 <.L61>

8001114a <.L60>:
    index = (resource - sysctl_resource_linkable_start) / 32;
8001114a:	00815783          	lhu	a5,8(sp)
8001114e:	f0078793          	add	a5,a5,-256 # e3ffff00 <__FLASH_segment_end__+0x637fff00>
80011152:	41f7d713          	sra	a4,a5,0x1f
80011156:	8b7d                	and	a4,a4,31
80011158:	97ba                	add	a5,a5,a4
8001115a:	8795                	sra	a5,a5,0x5
8001115c:	ce3e                	sw	a5,28(sp)
    offset = (resource - sysctl_resource_linkable_start) % 32;
8001115e:	00815783          	lhu	a5,8(sp)
80011162:	f0078713          	add	a4,a5,-256
80011166:	41f75793          	sra	a5,a4,0x1f
8001116a:	83ed                	srl	a5,a5,0x1b
8001116c:	973e                	add	a4,a4,a5
8001116e:	8b7d                	and	a4,a4,31
80011170:	40f707b3          	sub	a5,a4,a5
80011174:	cc3e                	sw	a5,24(sp)
    switch (group) {
80011176:	00b14783          	lbu	a5,11(sp)
8001117a:	c789                	beqz	a5,80011184 <.L62>
8001117c:	4705                	li	a4,1
8001117e:	04e78f63          	beq	a5,a4,800111dc <.L63>
80011182:	a84d                	j	80011234 <.L74>

80011184 <.L62>:
        ptr->GROUP0[index].VALUE = (ptr->GROUP0[index].VALUE & ~(1UL << offset))
80011184:	4732                	lw	a4,12(sp)
80011186:	47f2                	lw	a5,28(sp)
80011188:	08078793          	add	a5,a5,128
8001118c:	0792                	sll	a5,a5,0x4
8001118e:	97ba                	add	a5,a5,a4
80011190:	4398                	lw	a4,0(a5)
80011192:	47e2                	lw	a5,24(sp)
80011194:	4685                	li	a3,1
80011196:	00f697b3          	sll	a5,a3,a5
8001119a:	fff7c793          	not	a5,a5
8001119e:	8f7d                	and	a4,a4,a5
            | (enable ? (1UL << offset) : 0);
800111a0:	00a14783          	lbu	a5,10(sp)
800111a4:	c791                	beqz	a5,800111b0 <.L65>
800111a6:	47e2                	lw	a5,24(sp)
800111a8:	4685                	li	a3,1
800111aa:	00f697b3          	sll	a5,a3,a5
800111ae:	a011                	j	800111b2 <.L66>

800111b0 <.L65>:
800111b0:	4781                	li	a5,0

800111b2 <.L66>:
800111b2:	8f5d                	or	a4,a4,a5
        ptr->GROUP0[index].VALUE = (ptr->GROUP0[index].VALUE & ~(1UL << offset))
800111b4:	46b2                	lw	a3,12(sp)
800111b6:	47f2                	lw	a5,28(sp)
800111b8:	08078793          	add	a5,a5,128
800111bc:	0792                	sll	a5,a5,0x4
800111be:	97b6                	add	a5,a5,a3
800111c0:	c398                	sw	a4,0(a5)
        if (enable) {
800111c2:	00a14783          	lbu	a5,10(sp)
800111c6:	cbad                	beqz	a5,80011238 <.L75>
            while (sysctl_resource_target_is_busy(ptr, resource)) {
800111c8:	0001                	nop

800111ca <.L68>:
800111ca:	00815783          	lhu	a5,8(sp)
800111ce:	85be                	mv	a1,a5
800111d0:	4532                	lw	a0,12(sp)
800111d2:	da0fd0ef          	jal	8000e772 <sysctl_resource_target_is_busy>
800111d6:	87aa                	mv	a5,a0
800111d8:	fbed                	bnez	a5,800111ca <.L68>
        break;
800111da:	a8b9                	j	80011238 <.L75>

800111dc <.L63>:
        ptr->GROUP1[index].VALUE = (ptr->GROUP1[index].VALUE & ~(1UL << offset))
800111dc:	4732                	lw	a4,12(sp)
800111de:	47f2                	lw	a5,28(sp)
800111e0:	08478793          	add	a5,a5,132
800111e4:	0792                	sll	a5,a5,0x4
800111e6:	97ba                	add	a5,a5,a4
800111e8:	4398                	lw	a4,0(a5)
800111ea:	47e2                	lw	a5,24(sp)
800111ec:	4685                	li	a3,1
800111ee:	00f697b3          	sll	a5,a3,a5
800111f2:	fff7c793          	not	a5,a5
800111f6:	8f7d                	and	a4,a4,a5
            | (enable ? (1UL << offset) : 0);
800111f8:	00a14783          	lbu	a5,10(sp)
800111fc:	c791                	beqz	a5,80011208 <.L70>
800111fe:	47e2                	lw	a5,24(sp)
80011200:	4685                	li	a3,1
80011202:	00f697b3          	sll	a5,a3,a5
80011206:	a011                	j	8001120a <.L71>

80011208 <.L70>:
80011208:	4781                	li	a5,0

8001120a <.L71>:
8001120a:	8f5d                	or	a4,a4,a5
        ptr->GROUP1[index].VALUE = (ptr->GROUP1[index].VALUE & ~(1UL << offset))
8001120c:	46b2                	lw	a3,12(sp)
8001120e:	47f2                	lw	a5,28(sp)
80011210:	08478793          	add	a5,a5,132
80011214:	0792                	sll	a5,a5,0x4
80011216:	97b6                	add	a5,a5,a3
80011218:	c398                	sw	a4,0(a5)
        if (enable) {
8001121a:	00a14783          	lbu	a5,10(sp)
8001121e:	cf99                	beqz	a5,8001123c <.L76>
            while (sysctl_resource_target_is_busy(ptr, resource)) {
80011220:	0001                	nop

80011222 <.L73>:
80011222:	00815783          	lhu	a5,8(sp)
80011226:	85be                	mv	a1,a5
80011228:	4532                	lw	a0,12(sp)
8001122a:	d48fd0ef          	jal	8000e772 <sysctl_resource_target_is_busy>
8001122e:	87aa                	mv	a5,a0
80011230:	fbed                	bnez	a5,80011222 <.L73>
        break;
80011232:	a029                	j	8001123c <.L76>

80011234 <.L74>:
        return status_invalid_argument;
80011234:	4789                	li	a5,2
80011236:	a029                	j	80011240 <.L61>

80011238 <.L75>:
        break;
80011238:	0001                	nop
8001123a:	a011                	j	8001123e <.L69>

8001123c <.L76>:
        break;
8001123c:	0001                	nop

8001123e <.L69>:
    return status_success;
8001123e:	4781                	li	a5,0

80011240 <.L61>:
}
80011240:	853e                	mv	a0,a5
80011242:	50b2                	lw	ra,44(sp)
80011244:	6145                	add	sp,sp,48
80011246:	8082                	ret

Disassembly of section .text.get_frequency_for_source:

80011248 <get_frequency_for_source>:
{
80011248:	7179                	add	sp,sp,-48
8001124a:	d606                	sw	ra,44(sp)
8001124c:	87aa                	mv	a5,a0
8001124e:	00f107a3          	sb	a5,15(sp)
    uint32_t clk_freq = 0UL;
80011252:	ce02                	sw	zero,28(sp)
    uint32_t div = 1;
80011254:	4785                	li	a5,1
80011256:	cc3e                	sw	a5,24(sp)
    switch (source) {
80011258:	00f14783          	lbu	a5,15(sp)
8001125c:	471d                	li	a4,7
8001125e:	0cf76c63          	bltu	a4,a5,80011336 <.L45>
80011262:	00279713          	sll	a4,a5,0x2
80011266:	86018793          	add	a5,gp,-1952 # 8000d730 <.L47>
8001126a:	97ba                	add	a5,a5,a4
8001126c:	439c                	lw	a5,0(a5)
8001126e:	8782                	jr	a5

80011270 <.L54>:
        clk_freq = FREQ_PRESET1_OSC0_CLK0;
80011270:	016e37b7          	lui	a5,0x16e3
80011274:	60078793          	add	a5,a5,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
80011278:	ce3e                	sw	a5,28(sp)
        break;
8001127a:	a0c1                	j	8001133a <.L55>

8001127c <.L53>:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 0U);
8001127c:	4581                	li	a1,0
8001127e:	f4100537          	lui	a0,0xf4100
80011282:	7ae010ef          	jal	80012a30 <pllctl_get_pll_freq_in_hz>
80011286:	ce2a                	sw	a0,28(sp)
        break;
80011288:	a84d                	j	8001133a <.L55>

8001128a <.L52>:
        div = pllctl_get_div(HPM_PLLCTL, 1, 0);
8001128a:	4601                	li	a2,0
8001128c:	4585                	li	a1,1
8001128e:	f4100537          	lui	a0,0xf4100
80011292:	ea8fd0ef          	jal	8000e93a <pllctl_get_div>
80011296:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 1U) / div;
80011298:	4585                	li	a1,1
8001129a:	f4100537          	lui	a0,0xf4100
8001129e:	792010ef          	jal	80012a30 <pllctl_get_pll_freq_in_hz>
800112a2:	872a                	mv	a4,a0
800112a4:	47e2                	lw	a5,24(sp)
800112a6:	02f757b3          	divu	a5,a4,a5
800112aa:	ce3e                	sw	a5,28(sp)
        break;
800112ac:	a079                	j	8001133a <.L55>

800112ae <.L51>:
        div = pllctl_get_div(HPM_PLLCTL, 1, 1);
800112ae:	4605                	li	a2,1
800112b0:	4585                	li	a1,1
800112b2:	f4100537          	lui	a0,0xf4100
800112b6:	e84fd0ef          	jal	8000e93a <pllctl_get_div>
800112ba:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 1U) / div;
800112bc:	4585                	li	a1,1
800112be:	f4100537          	lui	a0,0xf4100
800112c2:	76e010ef          	jal	80012a30 <pllctl_get_pll_freq_in_hz>
800112c6:	872a                	mv	a4,a0
800112c8:	47e2                	lw	a5,24(sp)
800112ca:	02f757b3          	divu	a5,a4,a5
800112ce:	ce3e                	sw	a5,28(sp)
        break;
800112d0:	a0ad                	j	8001133a <.L55>

800112d2 <.L50>:
        div = pllctl_get_div(HPM_PLLCTL, 2, 0);
800112d2:	4601                	li	a2,0
800112d4:	4589                	li	a1,2
800112d6:	f4100537          	lui	a0,0xf4100
800112da:	e60fd0ef          	jal	8000e93a <pllctl_get_div>
800112de:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 2U) / div;
800112e0:	4589                	li	a1,2
800112e2:	f4100537          	lui	a0,0xf4100
800112e6:	74a010ef          	jal	80012a30 <pllctl_get_pll_freq_in_hz>
800112ea:	872a                	mv	a4,a0
800112ec:	47e2                	lw	a5,24(sp)
800112ee:	02f757b3          	divu	a5,a4,a5
800112f2:	ce3e                	sw	a5,28(sp)
        break;
800112f4:	a099                	j	8001133a <.L55>

800112f6 <.L49>:
        div = pllctl_get_div(HPM_PLLCTL, 2, 1);
800112f6:	4605                	li	a2,1
800112f8:	4589                	li	a1,2
800112fa:	f4100537          	lui	a0,0xf4100
800112fe:	e3cfd0ef          	jal	8000e93a <pllctl_get_div>
80011302:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 2U) / div;
80011304:	4589                	li	a1,2
80011306:	f4100537          	lui	a0,0xf4100
8001130a:	726010ef          	jal	80012a30 <pllctl_get_pll_freq_in_hz>
8001130e:	872a                	mv	a4,a0
80011310:	47e2                	lw	a5,24(sp)
80011312:	02f757b3          	divu	a5,a4,a5
80011316:	ce3e                	sw	a5,28(sp)
        break;
80011318:	a00d                	j	8001133a <.L55>

8001131a <.L48>:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 3U);
8001131a:	458d                	li	a1,3
8001131c:	f4100537          	lui	a0,0xf4100
80011320:	710010ef          	jal	80012a30 <pllctl_get_pll_freq_in_hz>
80011324:	ce2a                	sw	a0,28(sp)
        break;
80011326:	a811                	j	8001133a <.L55>

80011328 <.L46>:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 4U);
80011328:	4591                	li	a1,4
8001132a:	f4100537          	lui	a0,0xf4100
8001132e:	702010ef          	jal	80012a30 <pllctl_get_pll_freq_in_hz>
80011332:	ce2a                	sw	a0,28(sp)
        break;
80011334:	a019                	j	8001133a <.L55>

80011336 <.L45>:
        clk_freq = 0UL;
80011336:	ce02                	sw	zero,28(sp)
        break;
80011338:	0001                	nop

8001133a <.L55>:
    return clk_freq;
8001133a:	47f2                	lw	a5,28(sp)
}
8001133c:	853e                	mv	a0,a5
8001133e:	50b2                	lw	ra,44(sp)
80011340:	6145                	add	sp,sp,48
80011342:	8082                	ret

Disassembly of section .text.get_frequency_for_i2s_or_adc:

80011344 <get_frequency_for_i2s_or_adc>:
{
80011344:	7139                	add	sp,sp,-64
80011346:	de06                	sw	ra,60(sp)
80011348:	c62a                	sw	a0,12(sp)
8001134a:	c42e                	sw	a1,8(sp)
    uint32_t clk_freq = 0UL;
8001134c:	d602                	sw	zero,44(sp)
    bool is_mux_valid = false;
8001134e:	020105a3          	sb	zero,43(sp)
    clock_node_t node = clock_node_end;
80011352:	04b00793          	li	a5,75
80011356:	02f10523          	sb	a5,42(sp)
    if (clk_src_type == CLK_SRC_GROUP_ADC) {
8001135a:	4732                	lw	a4,12(sp)
8001135c:	4785                	li	a5,1
8001135e:	04f71563          	bne	a4,a5,800113a8 <.L61>

80011362 <.LBB7>:
        uint32_t adc_index = instance;
80011362:	47a2                	lw	a5,8(sp)
80011364:	ce3e                	sw	a5,28(sp)
        if (adc_index < ADC_INSTANCE_NUM) {
80011366:	4772                	lw	a4,28(sp)
80011368:	478d                	li	a5,3
8001136a:	06e7ef63          	bltu	a5,a4,800113e8 <.L62>

8001136e <.LBB8>:
            uint32_t mux_in_reg = SYSCTL_ADCCLK_MUX_GET(HPM_SYSCTL->ADCCLK[adc_index]);
8001136e:	f4000737          	lui	a4,0xf4000
80011372:	47f2                	lw	a5,28(sp)
80011374:	70078793          	add	a5,a5,1792
80011378:	078a                	sll	a5,a5,0x2
8001137a:	97ba                	add	a5,a5,a4
8001137c:	439c                	lw	a5,0(a5)
8001137e:	83a1                	srl	a5,a5,0x8
80011380:	8b9d                	and	a5,a5,7
80011382:	cc3e                	sw	a5,24(sp)
            if (mux_in_reg < ARRAY_SIZE(s_adc_clk_mux_node)) {
80011384:	4762                	lw	a4,24(sp)
80011386:	478d                	li	a5,3
80011388:	06e7e063          	bltu	a5,a4,800113e8 <.L62>
                node = s_adc_clk_mux_node[mux_in_reg];
8001138c:	8000d7b7          	lui	a5,0x8000d
80011390:	6e478713          	add	a4,a5,1764 # 8000d6e4 <s_adc_clk_mux_node>
80011394:	47e2                	lw	a5,24(sp)
80011396:	97ba                	add	a5,a5,a4
80011398:	0007c783          	lbu	a5,0(a5)
8001139c:	02f10523          	sb	a5,42(sp)
                is_mux_valid = true;
800113a0:	4785                	li	a5,1
800113a2:	02f105a3          	sb	a5,43(sp)
800113a6:	a089                	j	800113e8 <.L62>

800113a8 <.L61>:
        uint32_t i2s_index = instance;
800113a8:	47a2                	lw	a5,8(sp)
800113aa:	d23e                	sw	a5,36(sp)
        if (i2s_index < I2S_INSTANCE_NUM) {
800113ac:	5712                	lw	a4,36(sp)
800113ae:	478d                	li	a5,3
800113b0:	02e7ec63          	bltu	a5,a4,800113e8 <.L62>

800113b4 <.LBB10>:
            uint32_t mux_in_reg = SYSCTL_I2SCLK_MUX_GET(HPM_SYSCTL->I2SCLK[i2s_index]);
800113b4:	f4000737          	lui	a4,0xf4000
800113b8:	5792                	lw	a5,36(sp)
800113ba:	70478793          	add	a5,a5,1796
800113be:	078a                	sll	a5,a5,0x2
800113c0:	97ba                	add	a5,a5,a4
800113c2:	439c                	lw	a5,0(a5)
800113c4:	83a1                	srl	a5,a5,0x8
800113c6:	8b9d                	and	a5,a5,7
800113c8:	d03e                	sw	a5,32(sp)
            if (mux_in_reg < ARRAY_SIZE(s_i2s_clk_mux_node)) {
800113ca:	5702                	lw	a4,32(sp)
800113cc:	478d                	li	a5,3
800113ce:	00e7ed63          	bltu	a5,a4,800113e8 <.L62>
                node = s_i2s_clk_mux_node[mux_in_reg];
800113d2:	81818713          	add	a4,gp,-2024 # 8000d6e8 <s_i2s_clk_mux_node>
800113d6:	5782                	lw	a5,32(sp)
800113d8:	97ba                	add	a5,a5,a4
800113da:	0007c783          	lbu	a5,0(a5)
800113de:	02f10523          	sb	a5,42(sp)
                is_mux_valid = true;
800113e2:	4785                	li	a5,1
800113e4:	02f105a3          	sb	a5,43(sp)

800113e8 <.L62>:
    if (is_mux_valid) {
800113e8:	02b14783          	lbu	a5,43(sp)
800113ec:	c38d                	beqz	a5,8001140e <.L63>
        if (node == clock_node_ahb0) {
800113ee:	02a14703          	lbu	a4,42(sp)
800113f2:	479d                	li	a5,7
800113f4:	00f71763          	bne	a4,a5,80011402 <.L64>
            clk_freq = get_frequency_for_ip_in_common_group(clock_node_ahb0);
800113f8:	451d                	li	a0,7
800113fa:	e84fd0ef          	jal	8000ea7e <get_frequency_for_ip_in_common_group>
800113fe:	d62a                	sw	a0,44(sp)
80011400:	a039                	j	8001140e <.L63>

80011402 <.L64>:
            clk_freq = get_frequency_for_ip_in_common_group(node);
80011402:	02a14783          	lbu	a5,42(sp)
80011406:	853e                	mv	a0,a5
80011408:	e76fd0ef          	jal	8000ea7e <get_frequency_for_ip_in_common_group>
8001140c:	d62a                	sw	a0,44(sp)

8001140e <.L63>:
    return clk_freq;
8001140e:	57b2                	lw	a5,44(sp)
}
80011410:	853e                	mv	a0,a5
80011412:	50f2                	lw	ra,60(sp)
80011414:	6121                	add	sp,sp,64
80011416:	8082                	ret

Disassembly of section .text.get_frequency_for_wdg:

80011418 <get_frequency_for_wdg>:
{
80011418:	7179                	add	sp,sp,-48
8001141a:	d606                	sw	ra,44(sp)
8001141c:	c62a                	sw	a0,12(sp)
    if (WDG_CTRL_CLKSEL_GET(s_wdgs[instance]->CTRL) == 0) {
8001141e:	81c18713          	add	a4,gp,-2020 # 8000d6ec <s_wdgs>
80011422:	47b2                	lw	a5,12(sp)
80011424:	078a                	sll	a5,a5,0x2
80011426:	97ba                	add	a5,a5,a4
80011428:	439c                	lw	a5,0(a5)
8001142a:	4b9c                	lw	a5,16(a5)
8001142c:	8b89                	and	a5,a5,2
8001142e:	e791                	bnez	a5,8001143a <.L67>
        freq_in_hz = get_frequency_for_ip_in_common_group(clock_node_ahb0);
80011430:	451d                	li	a0,7
80011432:	e4cfd0ef          	jal	8000ea7e <get_frequency_for_ip_in_common_group>
80011436:	ce2a                	sw	a0,28(sp)
80011438:	a019                	j	8001143e <.L68>

8001143a <.L67>:
        freq_in_hz = FREQ_32KHz;
8001143a:	67a1                	lui	a5,0x8
8001143c:	ce3e                	sw	a5,28(sp)

8001143e <.L68>:
    return freq_in_hz;
8001143e:	47f2                	lw	a5,28(sp)
}
80011440:	853e                	mv	a0,a5
80011442:	50b2                	lw	ra,44(sp)
80011444:	6145                	add	sp,sp,48
80011446:	8082                	ret

Disassembly of section .text.get_frequency_for_pwdg:

80011448 <get_frequency_for_pwdg>:
{
80011448:	1141                	add	sp,sp,-16
    if (WDG_CTRL_CLKSEL_GET(HPM_PWDG->CTRL) == 0) {
8001144a:	f40e87b7          	lui	a5,0xf40e8
8001144e:	4b9c                	lw	a5,16(a5)
80011450:	8b89                	and	a5,a5,2
80011452:	e799                	bnez	a5,80011460 <.L71>
        freq_in_hz = FREQ_PRESET1_OSC0_CLK0;
80011454:	016e37b7          	lui	a5,0x16e3
80011458:	60078793          	add	a5,a5,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
8001145c:	c63e                	sw	a5,12(sp)
8001145e:	a019                	j	80011464 <.L72>

80011460 <.L71>:
        freq_in_hz = FREQ_32KHz;
80011460:	67a1                	lui	a5,0x8
80011462:	c63e                	sw	a5,12(sp)

80011464 <.L72>:
    return freq_in_hz;
80011464:	47b2                	lw	a5,12(sp)
}
80011466:	853e                	mv	a0,a5
80011468:	0141                	add	sp,sp,16
8001146a:	8082                	ret

Disassembly of section .text.clock_connect_group_to_cpu:

8001146c <clock_connect_group_to_cpu>:
{
8001146c:	1141                	add	sp,sp,-16
8001146e:	c62a                	sw	a0,12(sp)
80011470:	c42e                	sw	a1,8(sp)
    if (cpu < 2U) {
80011472:	4722                	lw	a4,8(sp)
80011474:	4785                	li	a5,1
80011476:	00e7ee63          	bltu	a5,a4,80011492 <.L183>
        HPM_SYSCTL->AFFILIATE[cpu].SET = (1UL << group);
8001147a:	f40006b7          	lui	a3,0xf4000
8001147e:	47b2                	lw	a5,12(sp)
80011480:	4705                	li	a4,1
80011482:	00f71733          	sll	a4,a4,a5
80011486:	47a2                	lw	a5,8(sp)
80011488:	09078793          	add	a5,a5,144 # 8090 <__AHB_SRAM_segment_size__+0x90>
8001148c:	0792                	sll	a5,a5,0x4
8001148e:	97b6                	add	a5,a5,a3
80011490:	c3d8                	sw	a4,4(a5)

80011492 <.L183>:
}
80011492:	0001                	nop
80011494:	0141                	add	sp,sp,16
80011496:	8082                	ret

Disassembly of section .text.l1c_dc_invalidate_all:

80011498 <l1c_dc_invalidate_all>:
{
80011498:	1141                	add	sp,sp,-16
8001149a:	47dd                	li	a5,23
8001149c:	00f107a3          	sb	a5,15(sp)

800114a0 <.LBB68>:
    write_csr(CSR_MCCTLCOMMAND, cmd);
800114a0:	00f14783          	lbu	a5,15(sp)
800114a4:	7cc79073          	csrw	0x7cc,a5
}
800114a8:	0001                	nop

800114aa <.LBE68>:
}
800114aa:	0001                	nop
800114ac:	0141                	add	sp,sp,16
800114ae:	8082                	ret

Disassembly of section .text.init_uart_pins:

800114b0 <init_uart_pins>:
 */

#include "board.h"

void init_uart_pins(UART_Type *ptr)
{
800114b0:	1141                	add	sp,sp,-16
800114b2:	c62a                	sw	a0,12(sp)
    if (ptr == HPM_UART0) {
800114b4:	4732                	lw	a4,12(sp)
800114b6:	f00407b7          	lui	a5,0xf0040
800114ba:	02f71f63          	bne	a4,a5,800114f8 <.L4>
        HPM_IOC->PAD[IOC_PAD_PY07].FUNC_CTL = IOC_PY07_FUNC_CTL_UART0_RXD;
800114be:	f4040737          	lui	a4,0xf4040
800114c2:	6785                	lui	a5,0x1
800114c4:	97ba                	add	a5,a5,a4
800114c6:	4709                	li	a4,2
800114c8:	e2e7ac23          	sw	a4,-456(a5) # e38 <__NOR_CFG_OPTION_segment_size__+0x238>
        HPM_IOC->PAD[IOC_PAD_PY06].FUNC_CTL = IOC_PY06_FUNC_CTL_UART0_TXD;
800114cc:	f4040737          	lui	a4,0xf4040
800114d0:	6785                	lui	a5,0x1
800114d2:	97ba                	add	a5,a5,a4
800114d4:	4709                	li	a4,2
800114d6:	e2e7a823          	sw	a4,-464(a5) # e30 <__NOR_CFG_OPTION_segment_size__+0x230>
        /* PY port IO needs to configure PIOC as well */
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_SOC_PY_07;
800114da:	f40d8737          	lui	a4,0xf40d8
800114de:	6785                	lui	a5,0x1
800114e0:	97ba                	add	a5,a5,a4
800114e2:	470d                	li	a4,3
800114e4:	e2e7ac23          	sw	a4,-456(a5) # e38 <__NOR_CFG_OPTION_segment_size__+0x238>
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_SOC_PY_06;
800114e8:	f40d8737          	lui	a4,0xf40d8
800114ec:	6785                	lui	a5,0x1
800114ee:	97ba                	add	a5,a5,a4
800114f0:	470d                	li	a4,3
800114f2:	e2e7a823          	sw	a4,-464(a5) # e30 <__NOR_CFG_OPTION_segment_size__+0x230>
        HPM_BIOC->PAD[IOC_PAD_PZ11].FUNC_CTL = BIOC_PZ11_FUNC_CTL_SOC_PZ_11;
    } else if (ptr == HPM_PUART) {
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_PUART_RXD;
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_PUART_TXD;
    }
}
800114f6:	a8c5                	j	800115e6 <.L10>

800114f8 <.L4>:
    } else if (ptr == HPM_UART6) {
800114f8:	4732                	lw	a4,12(sp)
800114fa:	f00587b7          	lui	a5,0xf0058
800114fe:	00f71d63          	bne	a4,a5,80011518 <.L6>
        HPM_IOC->PAD[IOC_PAD_PE27].FUNC_CTL = IOC_PE27_FUNC_CTL_UART6_RXD;
80011502:	f40407b7          	lui	a5,0xf4040
80011506:	4709                	li	a4,2
80011508:	4ce7ac23          	sw	a4,1240(a5) # f40404d8 <__AHB_SRAM_segment_end__+0x3d384d8>
        HPM_IOC->PAD[IOC_PAD_PE28].FUNC_CTL = IOC_PE28_FUNC_CTL_UART6_TXD;
8001150c:	f40407b7          	lui	a5,0xf4040
80011510:	4709                	li	a4,2
80011512:	4ee7a023          	sw	a4,1248(a5) # f40404e0 <__AHB_SRAM_segment_end__+0x3d384e0>
}
80011516:	a8c1                	j	800115e6 <.L10>

80011518 <.L6>:
    } else if (ptr == HPM_UART7) {
80011518:	4732                	lw	a4,12(sp)
8001151a:	f005c7b7          	lui	a5,0xf005c
8001151e:	00f71d63          	bne	a4,a5,80011538 <.L7>
        HPM_IOC->PAD[IOC_PAD_PC02].FUNC_CTL = IOC_PC02_FUNC_CTL_UART7_RXD;
80011522:	f40407b7          	lui	a5,0xf4040
80011526:	4709                	li	a4,2
80011528:	20e7a823          	sw	a4,528(a5) # f4040210 <__AHB_SRAM_segment_end__+0x3d38210>
        HPM_IOC->PAD[IOC_PAD_PC03].FUNC_CTL = IOC_PC03_FUNC_CTL_UART7_TXD;
8001152c:	f40407b7          	lui	a5,0xf4040
80011530:	4709                	li	a4,2
80011532:	20e7ac23          	sw	a4,536(a5) # f4040218 <__AHB_SRAM_segment_end__+0x3d38218>
}
80011536:	a845                	j	800115e6 <.L10>

80011538 <.L7>:
    } else if (ptr == HPM_UART13) {
80011538:	4732                	lw	a4,12(sp)
8001153a:	f00747b7          	lui	a5,0xf0074
8001153e:	02f71f63          	bne	a4,a5,8001157c <.L8>
        HPM_IOC->PAD[IOC_PAD_PZ08].FUNC_CTL = IOC_PZ08_FUNC_CTL_UART13_RXD;
80011542:	f4040737          	lui	a4,0xf4040
80011546:	6785                	lui	a5,0x1
80011548:	97ba                	add	a5,a5,a4
8001154a:	4709                	li	a4,2
8001154c:	f4e7a023          	sw	a4,-192(a5) # f40 <__NOR_CFG_OPTION_segment_size__+0x340>
        HPM_IOC->PAD[IOC_PAD_PZ09].FUNC_CTL = IOC_PZ09_FUNC_CTL_UART13_TXD;
80011550:	f4040737          	lui	a4,0xf4040
80011554:	6785                	lui	a5,0x1
80011556:	97ba                	add	a5,a5,a4
80011558:	4709                	li	a4,2
8001155a:	f4e7a423          	sw	a4,-184(a5) # f48 <__NOR_CFG_OPTION_segment_size__+0x348>
        HPM_BIOC->PAD[IOC_PAD_PZ08].FUNC_CTL = BIOC_PZ08_FUNC_CTL_SOC_PZ_08;
8001155e:	f5010737          	lui	a4,0xf5010
80011562:	6785                	lui	a5,0x1
80011564:	97ba                	add	a5,a5,a4
80011566:	470d                	li	a4,3
80011568:	f4e7a023          	sw	a4,-192(a5) # f40 <__NOR_CFG_OPTION_segment_size__+0x340>
        HPM_BIOC->PAD[IOC_PAD_PZ09].FUNC_CTL = BIOC_PZ09_FUNC_CTL_SOC_PZ_09;
8001156c:	f5010737          	lui	a4,0xf5010
80011570:	6785                	lui	a5,0x1
80011572:	97ba                	add	a5,a5,a4
80011574:	470d                	li	a4,3
80011576:	f4e7a423          	sw	a4,-184(a5) # f48 <__NOR_CFG_OPTION_segment_size__+0x348>
}
8001157a:	a0b5                	j	800115e6 <.L10>

8001157c <.L8>:
    } else if (ptr == HPM_UART14) {
8001157c:	4732                	lw	a4,12(sp)
8001157e:	f00787b7          	lui	a5,0xf0078
80011582:	02f71f63          	bne	a4,a5,800115c0 <.L9>
        HPM_IOC->PAD[IOC_PAD_PZ10].FUNC_CTL = IOC_PZ10_FUNC_CTL_UART14_RXD;
80011586:	f4040737          	lui	a4,0xf4040
8001158a:	6785                	lui	a5,0x1
8001158c:	97ba                	add	a5,a5,a4
8001158e:	4709                	li	a4,2
80011590:	f4e7a823          	sw	a4,-176(a5) # f50 <__NOR_CFG_OPTION_segment_size__+0x350>
        HPM_IOC->PAD[IOC_PAD_PZ11].FUNC_CTL = IOC_PZ11_FUNC_CTL_UART14_TXD;
80011594:	f4040737          	lui	a4,0xf4040
80011598:	6785                	lui	a5,0x1
8001159a:	97ba                	add	a5,a5,a4
8001159c:	4709                	li	a4,2
8001159e:	f4e7ac23          	sw	a4,-168(a5) # f58 <__NOR_CFG_OPTION_segment_size__+0x358>
        HPM_BIOC->PAD[IOC_PAD_PZ10].FUNC_CTL = BIOC_PZ10_FUNC_CTL_SOC_PZ_10;
800115a2:	f5010737          	lui	a4,0xf5010
800115a6:	6785                	lui	a5,0x1
800115a8:	97ba                	add	a5,a5,a4
800115aa:	470d                	li	a4,3
800115ac:	f4e7a823          	sw	a4,-176(a5) # f50 <__NOR_CFG_OPTION_segment_size__+0x350>
        HPM_BIOC->PAD[IOC_PAD_PZ11].FUNC_CTL = BIOC_PZ11_FUNC_CTL_SOC_PZ_11;
800115b0:	f5010737          	lui	a4,0xf5010
800115b4:	6785                	lui	a5,0x1
800115b6:	97ba                	add	a5,a5,a4
800115b8:	470d                	li	a4,3
800115ba:	f4e7ac23          	sw	a4,-168(a5) # f58 <__NOR_CFG_OPTION_segment_size__+0x358>
}
800115be:	a025                	j	800115e6 <.L10>

800115c0 <.L9>:
    } else if (ptr == HPM_PUART) {
800115c0:	4732                	lw	a4,12(sp)
800115c2:	f40e47b7          	lui	a5,0xf40e4
800115c6:	02f71063          	bne	a4,a5,800115e6 <.L10>
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_PUART_RXD;
800115ca:	f40d8737          	lui	a4,0xf40d8
800115ce:	6785                	lui	a5,0x1
800115d0:	97ba                	add	a5,a5,a4
800115d2:	4705                	li	a4,1
800115d4:	e2e7ac23          	sw	a4,-456(a5) # e38 <__NOR_CFG_OPTION_segment_size__+0x238>
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_PUART_TXD;
800115d8:	f40d8737          	lui	a4,0xf40d8
800115dc:	6785                	lui	a5,0x1
800115de:	97ba                	add	a5,a5,a4
800115e0:	4705                	li	a4,1
800115e2:	e2e7a823          	sw	a4,-464(a5) # e30 <__NOR_CFG_OPTION_segment_size__+0x230>

800115e6 <.L10>:
}
800115e6:	0001                	nop
800115e8:	0141                	add	sp,sp,16
800115ea:	8082                	ret

Disassembly of section .text.init_femc_pins:

800115ec <init_femc_pins>:
        }
    }
}
void init_femc_pins(void)
{
    HPM_IOC->PAD[IOC_PAD_PC01].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800115ec:	f40407b7          	lui	a5,0xf4040
800115f0:	4731                	li	a4,12
800115f2:	20e7a423          	sw	a4,520(a5) # f4040208 <__AHB_SRAM_segment_end__+0x3d38208>
    HPM_IOC->PAD[IOC_PAD_PC00].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800115f6:	f40407b7          	lui	a5,0xf4040
800115fa:	4731                	li	a4,12
800115fc:	20e7a023          	sw	a4,512(a5) # f4040200 <__AHB_SRAM_segment_end__+0x3d38200>
    HPM_IOC->PAD[IOC_PAD_PB31].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011600:	f40407b7          	lui	a5,0xf4040
80011604:	4731                	li	a4,12
80011606:	1ee7ac23          	sw	a4,504(a5) # f40401f8 <__AHB_SRAM_segment_end__+0x3d381f8>
    HPM_IOC->PAD[IOC_PAD_PB30].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001160a:	f40407b7          	lui	a5,0xf4040
8001160e:	4731                	li	a4,12
80011610:	1ee7a823          	sw	a4,496(a5) # f40401f0 <__AHB_SRAM_segment_end__+0x3d381f0>
    HPM_IOC->PAD[IOC_PAD_PB29].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011614:	f40407b7          	lui	a5,0xf4040
80011618:	4731                	li	a4,12
8001161a:	1ee7a423          	sw	a4,488(a5) # f40401e8 <__AHB_SRAM_segment_end__+0x3d381e8>
    HPM_IOC->PAD[IOC_PAD_PB28].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001161e:	f40407b7          	lui	a5,0xf4040
80011622:	4731                	li	a4,12
80011624:	1ee7a023          	sw	a4,480(a5) # f40401e0 <__AHB_SRAM_segment_end__+0x3d381e0>
    HPM_IOC->PAD[IOC_PAD_PB27].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011628:	f40407b7          	lui	a5,0xf4040
8001162c:	4731                	li	a4,12
8001162e:	1ce7ac23          	sw	a4,472(a5) # f40401d8 <__AHB_SRAM_segment_end__+0x3d381d8>
    HPM_IOC->PAD[IOC_PAD_PB26].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011632:	f40407b7          	lui	a5,0xf4040
80011636:	4731                	li	a4,12
80011638:	1ce7a823          	sw	a4,464(a5) # f40401d0 <__AHB_SRAM_segment_end__+0x3d381d0>
    HPM_IOC->PAD[IOC_PAD_PB25].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001163c:	f40407b7          	lui	a5,0xf4040
80011640:	4731                	li	a4,12
80011642:	1ce7a423          	sw	a4,456(a5) # f40401c8 <__AHB_SRAM_segment_end__+0x3d381c8>
    HPM_IOC->PAD[IOC_PAD_PB24].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011646:	f40407b7          	lui	a5,0xf4040
8001164a:	4731                	li	a4,12
8001164c:	1ce7a023          	sw	a4,448(a5) # f40401c0 <__AHB_SRAM_segment_end__+0x3d381c0>
    HPM_IOC->PAD[IOC_PAD_PB23].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011650:	f40407b7          	lui	a5,0xf4040
80011654:	4731                	li	a4,12
80011656:	1ae7ac23          	sw	a4,440(a5) # f40401b8 <__AHB_SRAM_segment_end__+0x3d381b8>
    HPM_IOC->PAD[IOC_PAD_PB22].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001165a:	f40407b7          	lui	a5,0xf4040
8001165e:	4731                	li	a4,12
80011660:	1ae7a823          	sw	a4,432(a5) # f40401b0 <__AHB_SRAM_segment_end__+0x3d381b0>
    HPM_IOC->PAD[IOC_PAD_PB21].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011664:	f40407b7          	lui	a5,0xf4040
80011668:	4731                	li	a4,12
8001166a:	1ae7a423          	sw	a4,424(a5) # f40401a8 <__AHB_SRAM_segment_end__+0x3d381a8>
    HPM_IOC->PAD[IOC_PAD_PB20].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001166e:	f40407b7          	lui	a5,0xf4040
80011672:	4731                	li	a4,12
80011674:	1ae7a023          	sw	a4,416(a5) # f40401a0 <__AHB_SRAM_segment_end__+0x3d381a0>
    HPM_IOC->PAD[IOC_PAD_PB19].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011678:	f40407b7          	lui	a5,0xf4040
8001167c:	4731                	li	a4,12
8001167e:	18e7ac23          	sw	a4,408(a5) # f4040198 <__AHB_SRAM_segment_end__+0x3d38198>
    HPM_IOC->PAD[IOC_PAD_PB18].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011682:	f40407b7          	lui	a5,0xf4040
80011686:	4731                	li	a4,12
80011688:	18e7a823          	sw	a4,400(a5) # f4040190 <__AHB_SRAM_segment_end__+0x3d38190>

    HPM_IOC->PAD[IOC_PAD_PD13].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001168c:	f40407b7          	lui	a5,0xf4040
80011690:	4731                	li	a4,12
80011692:	36e7a423          	sw	a4,872(a5) # f4040368 <__AHB_SRAM_segment_end__+0x3d38368>
    HPM_IOC->PAD[IOC_PAD_PD12].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011696:	f40407b7          	lui	a5,0xf4040
8001169a:	4731                	li	a4,12
8001169c:	36e7a023          	sw	a4,864(a5) # f4040360 <__AHB_SRAM_segment_end__+0x3d38360>
    HPM_IOC->PAD[IOC_PAD_PD10].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800116a0:	f40407b7          	lui	a5,0xf4040
800116a4:	4731                	li	a4,12
800116a6:	34e7a823          	sw	a4,848(a5) # f4040350 <__AHB_SRAM_segment_end__+0x3d38350>
    HPM_IOC->PAD[IOC_PAD_PD09].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800116aa:	f40407b7          	lui	a5,0xf4040
800116ae:	4731                	li	a4,12
800116b0:	34e7a423          	sw	a4,840(a5) # f4040348 <__AHB_SRAM_segment_end__+0x3d38348>
    HPM_IOC->PAD[IOC_PAD_PD08].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800116b4:	f40407b7          	lui	a5,0xf4040
800116b8:	4731                	li	a4,12
800116ba:	34e7a023          	sw	a4,832(a5) # f4040340 <__AHB_SRAM_segment_end__+0x3d38340>
    HPM_IOC->PAD[IOC_PAD_PD07].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800116be:	f40407b7          	lui	a5,0xf4040
800116c2:	4731                	li	a4,12
800116c4:	32e7ac23          	sw	a4,824(a5) # f4040338 <__AHB_SRAM_segment_end__+0x3d38338>
    HPM_IOC->PAD[IOC_PAD_PD06].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800116c8:	f40407b7          	lui	a5,0xf4040
800116cc:	4731                	li	a4,12
800116ce:	32e7a823          	sw	a4,816(a5) # f4040330 <__AHB_SRAM_segment_end__+0x3d38330>
    HPM_IOC->PAD[IOC_PAD_PD05].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800116d2:	f40407b7          	lui	a5,0xf4040
800116d6:	4731                	li	a4,12
800116d8:	32e7a423          	sw	a4,808(a5) # f4040328 <__AHB_SRAM_segment_end__+0x3d38328>
    HPM_IOC->PAD[IOC_PAD_PD04].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800116dc:	f40407b7          	lui	a5,0xf4040
800116e0:	4731                	li	a4,12
800116e2:	32e7a023          	sw	a4,800(a5) # f4040320 <__AHB_SRAM_segment_end__+0x3d38320>
    HPM_IOC->PAD[IOC_PAD_PD03].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800116e6:	f40407b7          	lui	a5,0xf4040
800116ea:	4731                	li	a4,12
800116ec:	30e7ac23          	sw	a4,792(a5) # f4040318 <__AHB_SRAM_segment_end__+0x3d38318>
    HPM_IOC->PAD[IOC_PAD_PD02].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800116f0:	f40407b7          	lui	a5,0xf4040
800116f4:	4731                	li	a4,12
800116f6:	30e7a823          	sw	a4,784(a5) # f4040310 <__AHB_SRAM_segment_end__+0x3d38310>
    HPM_IOC->PAD[IOC_PAD_PD01].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800116fa:	f40407b7          	lui	a5,0xf4040
800116fe:	4731                	li	a4,12
80011700:	30e7a423          	sw	a4,776(a5) # f4040308 <__AHB_SRAM_segment_end__+0x3d38308>
    HPM_IOC->PAD[IOC_PAD_PD00].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011704:	f40407b7          	lui	a5,0xf4040
80011708:	4731                	li	a4,12
8001170a:	30e7a023          	sw	a4,768(a5) # f4040300 <__AHB_SRAM_segment_end__+0x3d38300>
    HPM_IOC->PAD[IOC_PAD_PC29].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001170e:	f40407b7          	lui	a5,0xf4040
80011712:	4731                	li	a4,12
80011714:	2ee7a423          	sw	a4,744(a5) # f40402e8 <__AHB_SRAM_segment_end__+0x3d382e8>
    HPM_IOC->PAD[IOC_PAD_PC28].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011718:	f40407b7          	lui	a5,0xf4040
8001171c:	4731                	li	a4,12
8001171e:	2ee7a023          	sw	a4,736(a5) # f40402e0 <__AHB_SRAM_segment_end__+0x3d382e0>
    HPM_IOC->PAD[IOC_PAD_PC27].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011722:	f40407b7          	lui	a5,0xf4040
80011726:	4731                	li	a4,12
80011728:	2ce7ac23          	sw	a4,728(a5) # f40402d8 <__AHB_SRAM_segment_end__+0x3d382d8>

    HPM_IOC->PAD[IOC_PAD_PC21].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #WE */
8001172c:	f40407b7          	lui	a5,0xf4040
80011730:	4731                	li	a4,12
80011732:	2ae7a423          	sw	a4,680(a5) # f40402a8 <__AHB_SRAM_segment_end__+0x3d382a8>
    HPM_IOC->PAD[IOC_PAD_PC17].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011736:	f40407b7          	lui	a5,0xf4040
8001173a:	4731                	li	a4,12
8001173c:	28e7a423          	sw	a4,648(a5) # f4040288 <__AHB_SRAM_segment_end__+0x3d38288>
    HPM_IOC->PAD[IOC_PAD_PC15].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011740:	f40407b7          	lui	a5,0xf4040
80011744:	4731                	li	a4,12
80011746:	26e7ac23          	sw	a4,632(a5) # f4040278 <__AHB_SRAM_segment_end__+0x3d38278>
    HPM_IOC->PAD[IOC_PAD_PC12].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001174a:	f40407b7          	lui	a5,0xf4040
8001174e:	4731                	li	a4,12
80011750:	26e7a023          	sw	a4,608(a5) # f4040260 <__AHB_SRAM_segment_end__+0x3d38260>
    HPM_IOC->PAD[IOC_PAD_PC11].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011754:	f40407b7          	lui	a5,0xf4040
80011758:	4731                	li	a4,12
8001175a:	24e7ac23          	sw	a4,600(a5) # f4040258 <__AHB_SRAM_segment_end__+0x3d38258>
    HPM_IOC->PAD[IOC_PAD_PC10].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001175e:	f40407b7          	lui	a5,0xf4040
80011762:	4731                	li	a4,12
80011764:	24e7a823          	sw	a4,592(a5) # f4040250 <__AHB_SRAM_segment_end__+0x3d38250>
    HPM_IOC->PAD[IOC_PAD_PC09].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011768:	f40407b7          	lui	a5,0xf4040
8001176c:	4731                	li	a4,12
8001176e:	24e7a423          	sw	a4,584(a5) # f4040248 <__AHB_SRAM_segment_end__+0x3d38248>
    HPM_IOC->PAD[IOC_PAD_PC08].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011772:	f40407b7          	lui	a5,0xf4040
80011776:	4731                	li	a4,12
80011778:	24e7a023          	sw	a4,576(a5) # f4040240 <__AHB_SRAM_segment_end__+0x3d38240>
    HPM_IOC->PAD[IOC_PAD_PC07].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001177c:	f40407b7          	lui	a5,0xf4040
80011780:	4731                	li	a4,12
80011782:	22e7ac23          	sw	a4,568(a5) # f4040238 <__AHB_SRAM_segment_end__+0x3d38238>
    HPM_IOC->PAD[IOC_PAD_PC06].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011786:	f40407b7          	lui	a5,0xf4040
8001178a:	4731                	li	a4,12
8001178c:	22e7a823          	sw	a4,560(a5) # f4040230 <__AHB_SRAM_segment_end__+0x3d38230>
    HPM_IOC->PAD[IOC_PAD_PC05].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011790:	f40407b7          	lui	a5,0xf4040
80011794:	4731                	li	a4,12
80011796:	22e7a423          	sw	a4,552(a5) # f4040228 <__AHB_SRAM_segment_end__+0x3d38228>
    HPM_IOC->PAD[IOC_PAD_PC04].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001179a:	f40407b7          	lui	a5,0xf4040
8001179e:	4731                	li	a4,12
800117a0:	22e7a023          	sw	a4,544(a5) # f4040220 <__AHB_SRAM_segment_end__+0x3d38220>

    HPM_IOC->PAD[IOC_PAD_PC14].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #ADV */
800117a4:	f40407b7          	lui	a5,0xf4040
800117a8:	4731                	li	a4,12
800117aa:	26e7a823          	sw	a4,624(a5) # f4040270 <__AHB_SRAM_segment_end__+0x3d38270>
    HPM_IOC->PAD[IOC_PAD_PC13].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800117ae:	f40407b7          	lui	a5,0xf4040
800117b2:	4731                	li	a4,12
800117b4:	26e7a423          	sw	a4,616(a5) # f4040268 <__AHB_SRAM_segment_end__+0x3d38268>
    HPM_IOC->PAD[IOC_PAD_PC16].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12) | IOC_PAD_FUNC_CTL_LOOP_BACK_MASK;
800117b8:	f40407b7          	lui	a5,0xf4040
800117bc:	6741                	lui	a4,0x10
800117be:	0731                	add	a4,a4,12 # 1000c <__AHB_SRAM_segment_size__+0x800c>
800117c0:	28e7a023          	sw	a4,640(a5) # f4040280 <__AHB_SRAM_segment_end__+0x3d38280>
    HPM_IOC->PAD[IOC_PAD_PC26].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800117c4:	f40407b7          	lui	a5,0xf4040
800117c8:	4731                	li	a4,12
800117ca:	2ce7a823          	sw	a4,720(a5) # f40402d0 <__AHB_SRAM_segment_end__+0x3d382d0>
    HPM_IOC->PAD[IOC_PAD_PC25].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800117ce:	f40407b7          	lui	a5,0xf4040
800117d2:	4731                	li	a4,12
800117d4:	2ce7a423          	sw	a4,712(a5) # f40402c8 <__AHB_SRAM_segment_end__+0x3d382c8>
    HPM_IOC->PAD[IOC_PAD_PC19].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800117d8:	f40407b7          	lui	a5,0xf4040
800117dc:	4731                	li	a4,12
800117de:	28e7ac23          	sw	a4,664(a5) # f4040298 <__AHB_SRAM_segment_end__+0x3d38298>
    HPM_IOC->PAD[IOC_PAD_PC18].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800117e2:	f40407b7          	lui	a5,0xf4040
800117e6:	4731                	li	a4,12
800117e8:	28e7a823          	sw	a4,656(a5) # f4040290 <__AHB_SRAM_segment_end__+0x3d38290>
    HPM_IOC->PAD[IOC_PAD_PC23].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800117ec:	f40407b7          	lui	a5,0xf4040
800117f0:	4731                	li	a4,12
800117f2:	2ae7ac23          	sw	a4,696(a5) # f40402b8 <__AHB_SRAM_segment_end__+0x3d382b8>
    HPM_IOC->PAD[IOC_PAD_PC24].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
800117f6:	f40407b7          	lui	a5,0xf4040
800117fa:	4731                	li	a4,12
800117fc:	2ce7a023          	sw	a4,704(a5) # f40402c0 <__AHB_SRAM_segment_end__+0x3d382c0>
    HPM_IOC->PAD[IOC_PAD_PC30].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #LB */
80011800:	f40407b7          	lui	a5,0xf4040
80011804:	4731                	li	a4,12
80011806:	2ee7a823          	sw	a4,752(a5) # f40402f0 <__AHB_SRAM_segment_end__+0x3d382f0>
    HPM_IOC->PAD[IOC_PAD_PC31].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #UB */
8001180a:	f40407b7          	lui	a5,0xf4040
8001180e:	4731                	li	a4,12
80011810:	2ee7ac23          	sw	a4,760(a5) # f40402f8 <__AHB_SRAM_segment_end__+0x3d382f8>
    HPM_IOC->PAD[IOC_PAD_PC02].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
80011814:	f40407b7          	lui	a5,0xf4040
80011818:	4731                	li	a4,12
8001181a:	20e7a823          	sw	a4,528(a5) # f4040210 <__AHB_SRAM_segment_end__+0x3d38210>
    HPM_IOC->PAD[IOC_PAD_PC03].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);
8001181e:	f40407b7          	lui	a5,0xf4040
80011822:	4731                	li	a4,12
80011824:	20e7ac23          	sw	a4,536(a5) # f4040218 <__AHB_SRAM_segment_end__+0x3d38218>

    HPM_IOC->PAD[IOC_PAD_PC20].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #CE */
80011828:	f40407b7          	lui	a5,0xf4040
8001182c:	4731                	li	a4,12
8001182e:	2ae7a023          	sw	a4,672(a5) # f40402a0 <__AHB_SRAM_segment_end__+0x3d382a0>
    HPM_IOC->PAD[IOC_PAD_PC22].FUNC_CTL = IOC_PAD_FUNC_CTL_ALT_SELECT_SET(12);    /* SRAM #OE */
80011832:	f40407b7          	lui	a5,0xf4040
80011836:	4731                	li	a4,12
80011838:	2ae7a823          	sw	a4,688(a5) # f40402b0 <__AHB_SRAM_segment_end__+0x3d382b0>
}
8001183c:	0001                	nop
8001183e:	8082                	ret

Disassembly of section .text.init_led_pins_as_gpio:

80011840 <init_led_pins_as_gpio>:
    HPM_IOC->PAD[IOC_PAD_PB19].FUNC_CTL = IOC_PB19_FUNC_CTL_PWM1_P_0;
}

void init_led_pins_as_gpio(void)
{
    HPM_IOC->PAD[IOC_PAD_PB18].FUNC_CTL = IOC_PB18_FUNC_CTL_GPIO_B_18;
80011840:	f40407b7          	lui	a5,0xf4040
80011844:	1807a823          	sw	zero,400(a5) # f4040190 <__AHB_SRAM_segment_end__+0x3d38190>
    HPM_IOC->PAD[IOC_PAD_PB19].FUNC_CTL = IOC_PB19_FUNC_CTL_GPIO_B_19;
80011848:	f40407b7          	lui	a5,0xf4040
8001184c:	1807ac23          	sw	zero,408(a5) # f4040198 <__AHB_SRAM_segment_end__+0x3d38198>
    HPM_IOC->PAD[IOC_PAD_PB20].FUNC_CTL = IOC_PB20_FUNC_CTL_GPIO_B_20;
80011850:	f40407b7          	lui	a5,0xf4040
80011854:	1a07a023          	sw	zero,416(a5) # f40401a0 <__AHB_SRAM_segment_end__+0x3d381a0>
}
80011858:	0001                	nop
8001185a:	8082                	ret

Disassembly of section .text.sysctl_clock_set_preset:

8001185c <sysctl_clock_set_preset>:
{
8001185c:	1141                	add	sp,sp,-16
8001185e:	c62a                	sw	a0,12(sp)
80011860:	87ae                	mv	a5,a1
80011862:	00f105a3          	sb	a5,11(sp)
    ptr->GLOBAL00 = (ptr->GLOBAL00 & ~SYSCTL_GLOBAL00_PRESET_MASK)
80011866:	4732                	lw	a4,12(sp)
80011868:	6789                	lui	a5,0x2
8001186a:	97ba                	add	a5,a5,a4
8001186c:	439c                	lw	a5,0(a5)
8001186e:	ff07f713          	and	a4,a5,-16
                | SYSCTL_GLOBAL00_PRESET_SET(preset);
80011872:	00b14783          	lbu	a5,11(sp)
80011876:	8bbd                	and	a5,a5,15
80011878:	8f5d                	or	a4,a4,a5
    ptr->GLOBAL00 = (ptr->GLOBAL00 & ~SYSCTL_GLOBAL00_PRESET_MASK)
8001187a:	46b2                	lw	a3,12(sp)
8001187c:	6789                	lui	a5,0x2
8001187e:	97b6                	add	a5,a5,a3
80011880:	c398                	sw	a4,0(a5)
}
80011882:	0001                	nop
80011884:	0141                	add	sp,sp,16
80011886:	8082                	ret

Disassembly of section .text.gptmr_enable_irq:

80011888 <gptmr_enable_irq>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] irq_mask irq mask
 */
static inline void gptmr_enable_irq(GPTMR_Type *ptr, uint32_t irq_mask)
{
80011888:	1141                	add	sp,sp,-16
8001188a:	c62a                	sw	a0,12(sp)
8001188c:	c42e                	sw	a1,8(sp)
    ptr->IRQEN |= irq_mask;
8001188e:	47b2                	lw	a5,12(sp)
80011890:	2047a703          	lw	a4,516(a5) # 2204 <__APB_SRAM_segment_size__+0x204>
80011894:	47a2                	lw	a5,8(sp)
80011896:	8f5d                	or	a4,a4,a5
80011898:	47b2                	lw	a5,12(sp)
8001189a:	20e7a223          	sw	a4,516(a5)
}
8001189e:	0001                	nop
800118a0:	0141                	add	sp,sp,16
800118a2:	8082                	ret

Disassembly of section .text.gptmr_check_status:

800118a4 <gptmr_check_status>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] mask channel flag mask
 */
static inline bool gptmr_check_status(GPTMR_Type *ptr, uint32_t mask)
{
800118a4:	1141                	add	sp,sp,-16
800118a6:	c62a                	sw	a0,12(sp)
800118a8:	c42e                	sw	a1,8(sp)
    return (ptr->SR & mask) == mask;
800118aa:	47b2                	lw	a5,12(sp)
800118ac:	2007a703          	lw	a4,512(a5)
800118b0:	47a2                	lw	a5,8(sp)
800118b2:	8ff9                	and	a5,a5,a4
800118b4:	4722                	lw	a4,8(sp)
800118b6:	40f707b3          	sub	a5,a4,a5
800118ba:	0017b793          	seqz	a5,a5
800118be:	0ff7f793          	zext.b	a5,a5
}
800118c2:	853e                	mv	a0,a5
800118c4:	0141                	add	sp,sp,16
800118c6:	8082                	ret

Disassembly of section .text.gptmr_clear_status:

800118c8 <gptmr_clear_status>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] mask channel flag mask
 */
static inline void gptmr_clear_status(GPTMR_Type *ptr, uint32_t mask)
{
800118c8:	1141                	add	sp,sp,-16
800118ca:	c62a                	sw	a0,12(sp)
800118cc:	c42e                	sw	a1,8(sp)
    ptr->SR = mask;
800118ce:	47b2                	lw	a5,12(sp)
800118d0:	4722                	lw	a4,8(sp)
800118d2:	20e7a023          	sw	a4,512(a5)
}
800118d6:	0001                	nop
800118d8:	0141                	add	sp,sp,16
800118da:	8082                	ret

Disassembly of section .text.gptmr_start_counter:

800118dc <gptmr_start_counter>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] ch_index channel index
 */
static inline void gptmr_start_counter(GPTMR_Type *ptr, uint8_t ch_index)
{
800118dc:	1141                	add	sp,sp,-16
800118de:	c62a                	sw	a0,12(sp)
800118e0:	87ae                	mv	a5,a1
800118e2:	00f105a3          	sb	a5,11(sp)
    /* if support opmode, should clear CEN and set CEN */
     if (gptmr_channel_is_opmode(ptr, ch_index) == true) {
        ptr->CHANNEL[ch_index].CR &= ~GPTMR_CHANNEL_CR_CEN_MASK;
     }
#endif
    ptr->CHANNEL[ch_index].CR |= GPTMR_CHANNEL_CR_CEN_MASK;
800118e6:	00b14783          	lbu	a5,11(sp)
800118ea:	4732                	lw	a4,12(sp)
800118ec:	079a                	sll	a5,a5,0x6
800118ee:	97ba                	add	a5,a5,a4
800118f0:	4398                	lw	a4,0(a5)
800118f2:	00b14783          	lbu	a5,11(sp)
800118f6:	40076713          	or	a4,a4,1024
800118fa:	46b2                	lw	a3,12(sp)
800118fc:	079a                	sll	a5,a5,0x6
800118fe:	97b6                	add	a5,a5,a3
80011900:	c398                	sw	a4,0(a5)
}
80011902:	0001                	nop
80011904:	0141                	add	sp,sp,16
80011906:	8082                	ret

Disassembly of section .text.gpio_read_pin:

80011908 <gpio_read_pin>:
 * @param pin Pin index
 *
 * @return Pin status mask
 */
static inline uint8_t gpio_read_pin(GPIO_Type *ptr, uint32_t port, uint8_t pin)
{
80011908:	1141                	add	sp,sp,-16
8001190a:	c62a                	sw	a0,12(sp)
8001190c:	c42e                	sw	a1,8(sp)
8001190e:	87b2                	mv	a5,a2
80011910:	00f103a3          	sb	a5,7(sp)
    return (ptr->DI[port].VALUE & (1 << pin)) >> pin;
80011914:	4732                	lw	a4,12(sp)
80011916:	47a2                	lw	a5,8(sp)
80011918:	0792                	sll	a5,a5,0x4
8001191a:	97ba                	add	a5,a5,a4
8001191c:	439c                	lw	a5,0(a5)
8001191e:	00714703          	lbu	a4,7(sp)
80011922:	4685                	li	a3,1
80011924:	00e69733          	sll	a4,a3,a4
80011928:	8f7d                	and	a4,a4,a5
8001192a:	00714783          	lbu	a5,7(sp)
8001192e:	00f757b3          	srl	a5,a4,a5
80011932:	0ff7f793          	zext.b	a5,a5
}
80011936:	853e                	mv	a0,a5
80011938:	0141                	add	sp,sp,16
8001193a:	8082                	ret

Disassembly of section .text.gpio_write_port:

8001193c <gpio_write_port>:
 * @param ptr GPIO base address
 * @param port Port index
 * @param value Value to be written
 */
static inline void gpio_write_port(GPIO_Type *ptr, uint32_t port, uint32_t value)
{
8001193c:	1141                	add	sp,sp,-16
8001193e:	c62a                	sw	a0,12(sp)
80011940:	c42e                	sw	a1,8(sp)
80011942:	c232                	sw	a2,4(sp)
    ptr->DO[port].VALUE = value;
80011944:	4732                	lw	a4,12(sp)
80011946:	47a2                	lw	a5,8(sp)
80011948:	07c1                	add	a5,a5,16
8001194a:	0792                	sll	a5,a5,0x4
8001194c:	97ba                	add	a5,a5,a4
8001194e:	4712                	lw	a4,4(sp)
80011950:	c398                	sw	a4,0(a5)
}
80011952:	0001                	nop
80011954:	0141                	add	sp,sp,16
80011956:	8082                	ret

Disassembly of section .text.board_init_console:

80011958 <board_init_console>:
{
80011958:	1101                	add	sp,sp,-32
8001195a:	ce06                	sw	ra,28(sp)
    init_uart_pins((UART_Type *) BOARD_CONSOLE_UART_BASE);
8001195c:	f0040537          	lui	a0,0xf0040
80011960:	3e81                	jal	800114b0 <init_uart_pins>
    clock_add_to_group(BOARD_CONSOLE_UART_CLK_NAME, 0);
80011962:	4581                	li	a1,0
80011964:	012207b7          	lui	a5,0x1220
80011968:	01378513          	add	a0,a5,19 # 1220013 <__SHARE_RAM_segment_end__+0xa0013>
8001196c:	b54fd0ef          	jal	8000ecc0 <clock_add_to_group>
    cfg.type = BOARD_CONSOLE_TYPE;
80011970:	c002                	sw	zero,0(sp)
    cfg.base = (uint32_t) BOARD_CONSOLE_UART_BASE;
80011972:	f00407b7          	lui	a5,0xf0040
80011976:	c23e                	sw	a5,4(sp)
    cfg.src_freq_in_hz = clock_get_frequency(BOARD_CONSOLE_UART_CLK_NAME);
80011978:	012207b7          	lui	a5,0x1220
8001197c:	01378513          	add	a0,a5,19 # 1220013 <__SHARE_RAM_segment_end__+0xa0013>
80011980:	82efd0ef          	jal	8000e9ae <clock_get_frequency>
80011984:	87aa                	mv	a5,a0
80011986:	c43e                	sw	a5,8(sp)
    cfg.baudrate = BOARD_CONSOLE_UART_BAUDRATE;
80011988:	67f1                	lui	a5,0x1c
8001198a:	20078793          	add	a5,a5,512 # 1c200 <__FLASH_segment_used_size__+0xa624>
8001198e:	c63e                	sw	a5,12(sp)
    if (status_success != console_init(&cfg)) {
80011990:	878a                	mv	a5,sp
80011992:	853e                	mv	a0,a5
80011994:	24e010ef          	jal	80012be2 <console_init>
80011998:	87aa                	mv	a5,a0
8001199a:	c391                	beqz	a5,8001199e <.L74>

8001199c <.L73>:
        while (1) {
8001199c:	a001                	j	8001199c <.L73>

8001199e <.L74>:
}
8001199e:	0001                	nop
800119a0:	40f2                	lw	ra,28(sp)
800119a2:	6105                	add	sp,sp,32
800119a4:	8082                	ret

Disassembly of section .text.board_turnoff_rgb_led:

800119a6 <board_turnoff_rgb_led>:
{
800119a6:	1101                	add	sp,sp,-32
800119a8:	ce06                	sw	ra,28(sp)
    uint32_t pad_ctl = IOC_PAD_PAD_CTL_PE_SET(1) | IOC_PAD_PAD_CTL_PS_SET(1);
800119aa:	6785                	lui	a5,0x1
800119ac:	81078793          	add	a5,a5,-2032 # 810 <__ILM_segment_used_end__+0x3e2>
800119b0:	c63e                	sw	a5,12(sp)
    HPM_IOC->PAD[IOC_PAD_PB18].FUNC_CTL = IOC_PB18_FUNC_CTL_GPIO_B_18;
800119b2:	f40407b7          	lui	a5,0xf4040
800119b6:	1807a823          	sw	zero,400(a5) # f4040190 <__AHB_SRAM_segment_end__+0x3d38190>
    HPM_IOC->PAD[IOC_PAD_PB19].FUNC_CTL = IOC_PB19_FUNC_CTL_GPIO_B_19;
800119ba:	f40407b7          	lui	a5,0xf4040
800119be:	1807ac23          	sw	zero,408(a5) # f4040198 <__AHB_SRAM_segment_end__+0x3d38198>
    HPM_IOC->PAD[IOC_PAD_PB20].FUNC_CTL = IOC_PB20_FUNC_CTL_GPIO_B_20;
800119c2:	f40407b7          	lui	a5,0xf4040
800119c6:	1a07a023          	sw	zero,416(a5) # f40401a0 <__AHB_SRAM_segment_end__+0x3d381a0>
    HPM_IOC->PAD[IOC_PAD_PB18].PAD_CTL = pad_ctl;
800119ca:	f40407b7          	lui	a5,0xf4040
800119ce:	4732                	lw	a4,12(sp)
800119d0:	18e7aa23          	sw	a4,404(a5) # f4040194 <__AHB_SRAM_segment_end__+0x3d38194>
    HPM_IOC->PAD[IOC_PAD_PB19].PAD_CTL = pad_ctl;
800119d4:	f40407b7          	lui	a5,0xf4040
800119d8:	4732                	lw	a4,12(sp)
800119da:	18e7ae23          	sw	a4,412(a5) # f404019c <__AHB_SRAM_segment_end__+0x3d3819c>
    HPM_IOC->PAD[IOC_PAD_PB20].PAD_CTL = pad_ctl;
800119de:	f40407b7          	lui	a5,0xf4040
800119e2:	4732                	lw	a4,12(sp)
800119e4:	1ae7a223          	sw	a4,420(a5) # f40401a4 <__AHB_SRAM_segment_end__+0x3d381a4>
    port_pin18_status = gpio_read_pin(BOARD_G_GPIO_CTRL, GPIO_DI_GPIOB, 18);
800119e8:	4649                	li	a2,18
800119ea:	4585                	li	a1,1
800119ec:	f0000537          	lui	a0,0xf0000
800119f0:	3f21                	jal	80011908 <gpio_read_pin>
800119f2:	87aa                	mv	a5,a0
800119f4:	00f105a3          	sb	a5,11(sp)
    port_pin19_status = gpio_read_pin(BOARD_G_GPIO_CTRL, GPIO_DI_GPIOB, 19);
800119f8:	464d                	li	a2,19
800119fa:	4585                	li	a1,1
800119fc:	f0000537          	lui	a0,0xf0000
80011a00:	3721                	jal	80011908 <gpio_read_pin>
80011a02:	87aa                	mv	a5,a0
80011a04:	00f10523          	sb	a5,10(sp)
    port_pin20_status = gpio_read_pin(BOARD_G_GPIO_CTRL, GPIO_DI_GPIOB, 20);
80011a08:	4651                	li	a2,20
80011a0a:	4585                	li	a1,1
80011a0c:	f0000537          	lui	a0,0xf0000
80011a10:	3de5                	jal	80011908 <gpio_read_pin>
80011a12:	87aa                	mv	a5,a0
80011a14:	00f104a3          	sb	a5,9(sp)
    invert_led_level = false;
80011a18:	84020223          	sb	zero,-1980(tp) # fffff844 <__APB_SRAM_segment_end__+0xbf0d844>
    if ((port_pin18_status & port_pin19_status & port_pin20_status) == 0) {
80011a1c:	00b14783          	lbu	a5,11(sp)
80011a20:	873e                	mv	a4,a5
80011a22:	00a14783          	lbu	a5,10(sp)
80011a26:	8ff9                	and	a5,a5,a4
80011a28:	0ff7f793          	zext.b	a5,a5
80011a2c:	00914703          	lbu	a4,9(sp)
80011a30:	8ff9                	and	a5,a5,a4
80011a32:	0ff7f793          	zext.b	a5,a5
80011a36:	e78d                	bnez	a5,80011a60 <.L80>
        invert_led_level = true;
80011a38:	4705                	li	a4,1
80011a3a:	84e20223          	sb	a4,-1980(tp) # fffff844 <__APB_SRAM_segment_end__+0xbf0d844>
        pad_ctl = IOC_PAD_PAD_CTL_PE_SET(1) | IOC_PAD_PAD_CTL_PS_SET(0);
80011a3e:	47c1                	li	a5,16
80011a40:	c63e                	sw	a5,12(sp)
        HPM_IOC->PAD[IOC_PAD_PB18].PAD_CTL = pad_ctl;
80011a42:	f40407b7          	lui	a5,0xf4040
80011a46:	4732                	lw	a4,12(sp)
80011a48:	18e7aa23          	sw	a4,404(a5) # f4040194 <__AHB_SRAM_segment_end__+0x3d38194>
        HPM_IOC->PAD[IOC_PAD_PB19].PAD_CTL = pad_ctl;
80011a4c:	f40407b7          	lui	a5,0xf4040
80011a50:	4732                	lw	a4,12(sp)
80011a52:	18e7ae23          	sw	a4,412(a5) # f404019c <__AHB_SRAM_segment_end__+0x3d3819c>
        HPM_IOC->PAD[IOC_PAD_PB20].PAD_CTL = pad_ctl;
80011a56:	f40407b7          	lui	a5,0xf4040
80011a5a:	4732                	lw	a4,12(sp)
80011a5c:	1ae7a223          	sw	a4,420(a5) # f40401a4 <__AHB_SRAM_segment_end__+0x3d381a4>

80011a60 <.L80>:
}
80011a60:	0001                	nop
80011a62:	40f2                	lw	ra,28(sp)
80011a64:	6105                	add	sp,sp,32
80011a66:	8082                	ret

Disassembly of section .text.board_get_led_gpio_off_level:

80011a68 <board_get_led_gpio_off_level>:
    if (invert_led_level) {
80011a68:	84424783          	lbu	a5,-1980(tp) # fffff844 <__APB_SRAM_segment_end__+0xbf0d844>
80011a6c:	c399                	beqz	a5,80011a72 <.L85>
        return BOARD_LED_ON_LEVEL;
80011a6e:	4781                	li	a5,0
80011a70:	a011                	j	80011a74 <.L86>

80011a72 <.L85>:
        return BOARD_LED_OFF_LEVEL;
80011a72:	4785                	li	a5,1

80011a74 <.L86>:
}
80011a74:	853e                	mv	a0,a5
80011a76:	8082                	ret

Disassembly of section .text.board_init:

80011a78 <board_init>:
{
80011a78:	1141                	add	sp,sp,-16
80011a7a:	c606                	sw	ra,12(sp)
    board_turnoff_rgb_led();
80011a7c:	372d                	jal	800119a6 <board_turnoff_rgb_led>
    board_init_clock();
80011a7e:	923fd0ef          	jal	8000f3a0 <board_init_clock>
    board_init_console();
80011a82:	3dd9                	jal	80011958 <board_init_console>
    board_init_pmp();
80011a84:	f04fd0ef          	jal	8000f188 <board_init_pmp>
    board_print_clock_freq();
80011a88:	cb0fd0ef          	jal	8000ef38 <board_print_clock_freq>
    board_print_banner();
80011a8c:	dc8fd0ef          	jal	8000f054 <board_print_banner>
}
80011a90:	0001                	nop
80011a92:	40b2                	lw	ra,12(sp)
80011a94:	0141                	add	sp,sp,16
80011a96:	8082                	ret

Disassembly of section .text.board_init_sdram_pins:

80011a98 <board_init_sdram_pins>:
{
80011a98:	1141                	add	sp,sp,-16
80011a9a:	c606                	sw	ra,12(sp)
    init_femc_pins();
80011a9c:	3e81                	jal	800115ec <init_femc_pins>
}
80011a9e:	0001                	nop
80011aa0:	40b2                	lw	ra,12(sp)
80011aa2:	0141                	add	sp,sp,16
80011aa4:	8082                	ret

Disassembly of section .text.board_init_femc_clock:

80011aa6 <board_init_femc_clock>:
{
80011aa6:	1141                	add	sp,sp,-16
80011aa8:	c606                	sw	ra,12(sp)
    clock_add_to_group(clock_femc, 0);
80011aaa:	4581                	li	a1,0
80011aac:	010407b7          	lui	a5,0x1040
80011ab0:	00878513          	add	a0,a5,8 # 1040008 <_extram_size+0x40008>
80011ab4:	a0cfd0ef          	jal	8000ecc0 <clock_add_to_group>
    clock_set_source_divider(clock_femc, clk_src_pll2_clk0, 2U); /* 166Mhz */
80011ab8:	4609                	li	a2,2
80011aba:	4591                	li	a1,4
80011abc:	010407b7          	lui	a5,0x1040
80011ac0:	00878513          	add	a0,a5,8 # 1040008 <_extram_size+0x40008>
80011ac4:	924fd0ef          	jal	8000ebe8 <clock_set_source_divider>
    return clock_get_frequency(clock_femc);
80011ac8:	010407b7          	lui	a5,0x1040
80011acc:	00878513          	add	a0,a5,8 # 1040008 <_extram_size+0x40008>
80011ad0:	edffc0ef          	jal	8000e9ae <clock_get_frequency>
80011ad4:	87aa                	mv	a5,a0
}
80011ad6:	853e                	mv	a0,a5
80011ad8:	40b2                	lw	ra,12(sp)
80011ada:	0141                	add	sp,sp,16
80011adc:	8082                	ret

Disassembly of section .text.board_init_led_pins:

80011ade <board_init_led_pins>:
{
80011ade:	1141                	add	sp,sp,-16
80011ae0:	c606                	sw	ra,12(sp)
    board_turnoff_rgb_led();
80011ae2:	35d1                	jal	800119a6 <board_turnoff_rgb_led>
    init_led_pins_as_gpio();
80011ae4:	3bb1                	jal	80011840 <init_led_pins_as_gpio>
    gpio_set_pin_output_with_initial(BOARD_R_GPIO_CTRL, BOARD_R_GPIO_INDEX, BOARD_R_GPIO_PIN, board_get_led_gpio_off_level());
80011ae6:	3749                	jal	80011a68 <board_get_led_gpio_off_level>
80011ae8:	87aa                	mv	a5,a0
80011aea:	86be                	mv	a3,a5
80011aec:	464d                	li	a2,19
80011aee:	4585                	li	a1,1
80011af0:	f0000537          	lui	a0,0xf0000
80011af4:	946fe0ef          	jal	8000fc3a <gpio_set_pin_output_with_initial>
    gpio_set_pin_output_with_initial(BOARD_G_GPIO_CTRL, BOARD_G_GPIO_INDEX, BOARD_G_GPIO_PIN, board_get_led_gpio_off_level());
80011af8:	3f85                	jal	80011a68 <board_get_led_gpio_off_level>
80011afa:	87aa                	mv	a5,a0
80011afc:	86be                	mv	a3,a5
80011afe:	4649                	li	a2,18
80011b00:	4585                	li	a1,1
80011b02:	f0000537          	lui	a0,0xf0000
80011b06:	934fe0ef          	jal	8000fc3a <gpio_set_pin_output_with_initial>
    gpio_set_pin_output_with_initial(BOARD_B_GPIO_CTRL, BOARD_B_GPIO_INDEX, BOARD_B_GPIO_PIN, board_get_led_gpio_off_level());
80011b0a:	3fb9                	jal	80011a68 <board_get_led_gpio_off_level>
80011b0c:	87aa                	mv	a5,a0
80011b0e:	86be                	mv	a3,a5
80011b10:	4651                	li	a2,20
80011b12:	4585                	li	a1,1
80011b14:	f0000537          	lui	a0,0xf0000
80011b18:	922fe0ef          	jal	8000fc3a <gpio_set_pin_output_with_initial>
}
80011b1c:	0001                	nop
80011b1e:	40b2                	lw	ra,12(sp)
80011b20:	0141                	add	sp,sp,16
80011b22:	8082                	ret

Disassembly of section .text.board_led_toggle:

80011b24 <board_led_toggle>:
{
80011b24:	1141                	add	sp,sp,-16
80011b26:	c606                	sw	ra,12(sp)
    if (!invert_led_level) {
80011b28:	84424783          	lbu	a5,-1980(tp) # fffff844 <__APB_SRAM_segment_end__+0xbf0d844>
80011b2c:	0017c793          	xor	a5,a5,1
80011b30:	0ff7f793          	zext.b	a5,a5
80011b34:	c785                	beqz	a5,80011b5c <.L137>
        gpio_write_port(BOARD_G_GPIO_CTRL, BOARD_G_GPIO_INDEX, (7 & ~(1 << i)) << BOARD_G_GPIO_PIN);
80011b36:	84524783          	lbu	a5,-1979(tp) # fffff845 <__APB_SRAM_segment_end__+0xbf0d845>
80011b3a:	873e                	mv	a4,a5
80011b3c:	4785                	li	a5,1
80011b3e:	00e797b3          	sll	a5,a5,a4
80011b42:	fff7c793          	not	a5,a5
80011b46:	01279713          	sll	a4,a5,0x12
80011b4a:	001c07b7          	lui	a5,0x1c0
80011b4e:	8ff9                	and	a5,a5,a4
80011b50:	863e                	mv	a2,a5
80011b52:	4585                	li	a1,1
80011b54:	f0000537          	lui	a0,0xf0000
80011b58:	33d5                	jal	8001193c <gpio_write_port>
80011b5a:	a829                	j	80011b74 <.L138>

80011b5c <.L137>:
        gpio_write_port(BOARD_G_GPIO_CTRL, BOARD_G_GPIO_INDEX, ((1 << i)) << BOARD_G_GPIO_PIN);
80011b5c:	84524783          	lbu	a5,-1979(tp) # fffff845 <__APB_SRAM_segment_end__+0xbf0d845>
80011b60:	873e                	mv	a4,a5
80011b62:	4785                	li	a5,1
80011b64:	00e797b3          	sll	a5,a5,a4
80011b68:	07ca                	sll	a5,a5,0x12
80011b6a:	863e                	mv	a2,a5
80011b6c:	4585                	li	a1,1
80011b6e:	f0000537          	lui	a0,0xf0000
80011b72:	33e9                	jal	8001193c <gpio_write_port>

80011b74 <.L138>:
    i++;
80011b74:	84524783          	lbu	a5,-1979(tp) # fffff845 <__APB_SRAM_segment_end__+0xbf0d845>
80011b78:	0785                	add	a5,a5,1 # 1c0001 <__AXI_SRAM_segment_size__+0x100001>
80011b7a:	0ff7f713          	zext.b	a4,a5
80011b7e:	84e202a3          	sb	a4,-1979(tp) # fffff845 <__APB_SRAM_segment_end__+0xbf0d845>
    i = i % 3;
80011b82:	84524703          	lbu	a4,-1979(tp) # fffff845 <__APB_SRAM_segment_end__+0xbf0d845>
80011b86:	478d                	li	a5,3
80011b88:	02f777b3          	remu	a5,a4,a5
80011b8c:	0ff7f713          	zext.b	a4,a5
80011b90:	84e202a3          	sb	a4,-1979(tp) # fffff845 <__APB_SRAM_segment_end__+0xbf0d845>
}
80011b94:	0001                	nop
80011b96:	40b2                	lw	ra,12(sp)
80011b98:	0141                	add	sp,sp,16
80011b9a:	8082                	ret

Disassembly of section .text._init_ext_ram:

80011b9c <_init_ext_ram>:
#ifdef INIT_EXT_RAM_FOR_DATA
/*
 * this function will be called during startup to initialize external memory for data use
 */
void _init_ext_ram(void)
{
80011b9c:	715d                	add	sp,sp,-80
80011b9e:	c686                	sw	ra,76(sp)
    uint32_t femc_clk_in_hz;
    femc_config_t config = {0};
80011ba0:	d402                	sw	zero,40(sp)
80011ba2:	d602                	sw	zero,44(sp)
80011ba4:	d802                	sw	zero,48(sp)
80011ba6:	da02                	sw	zero,52(sp)
80011ba8:	02010c23          	sb	zero,56(sp)
    femc_sdram_config_t sdram_config = {0};
80011bac:	c202                	sw	zero,4(sp)
80011bae:	c402                	sw	zero,8(sp)
80011bb0:	c602                	sw	zero,12(sp)
80011bb2:	c802                	sw	zero,16(sp)
80011bb4:	ca02                	sw	zero,20(sp)
80011bb6:	cc02                	sw	zero,24(sp)
80011bb8:	ce02                	sw	zero,28(sp)
80011bba:	d002                	sw	zero,32(sp)
80011bbc:	d202                	sw	zero,36(sp)

    board_init_sdram_pins();
80011bbe:	3de9                	jal	80011a98 <board_init_sdram_pins>
    femc_clk_in_hz = board_init_femc_clock();
80011bc0:	35dd                	jal	80011aa6 <board_init_femc_clock>
80011bc2:	de2a                	sw	a0,60(sp)
    femc_default_config(HPM_FEMC, &config);
80011bc4:	103c                	add	a5,sp,40
80011bc6:	85be                	mv	a1,a5
80011bc8:	f3050537          	lui	a0,0xf3050
80011bcc:	b49fd0ef          	jal	8000f714 <femc_default_config>
    femc_init(HPM_FEMC, &config);
80011bd0:	103c                	add	a5,sp,40
80011bd2:	85be                	mv	a1,a5
80011bd4:	f3050537          	lui	a0,0xf3050
80011bd8:	bc3fd0ef          	jal	8000f79a <femc_init>

    femc_get_typical_sdram_config(HPM_FEMC, &sdram_config);
80011bdc:	005c                	add	a5,sp,4
80011bde:	85be                	mv	a1,a5
80011be0:	f3050537          	lui	a0,0xf3050
80011be4:	2bf5                	jal	800121e0 <femc_get_typical_sdram_config>

    sdram_config.bank_num = FEMC_SDRAM_BANK_NUM_4;
80011be6:	000109a3          	sb	zero,19(sp)
    sdram_config.prescaler = 0x3;
80011bea:	478d                	li	a5,3
80011bec:	00f10a23          	sb	a5,20(sp)
    sdram_config.burst_len_in_byte = 8;
80011bf0:	47a1                	li	a5,8
80011bf2:	00f10b23          	sb	a5,22(sp)
    sdram_config.auto_refresh_count_in_one_burst = 1;
80011bf6:	4785                	li	a5,1
80011bf8:	02f101a3          	sb	a5,35(sp)
    sdram_config.col_addr_bits = BOARD_SDRAM_COLUMN_ADDR_BITS;
80011bfc:	478d                	li	a5,3
80011bfe:	00f10823          	sb	a5,16(sp)
    sdram_config.cas_latency = FEMC_SDRAM_CAS_LATENCY_3;
80011c02:	478d                	li	a5,3
80011c04:	00f108a3          	sb	a5,17(sp)

    sdram_config.refresh_to_refresh_in_ns = 60;     /* Trc */
80011c08:	03c00793          	li	a5,60
80011c0c:	00f10e23          	sb	a5,28(sp)
    sdram_config.refresh_recover_in_ns = 60;        /* Trc */
80011c10:	03c00793          	li	a5,60
80011c14:	00f10fa3          	sb	a5,31(sp)
    sdram_config.act_to_precharge_in_ns = 42;       /* Tras */
80011c18:	02a00793          	li	a5,42
80011c1c:	00f10c23          	sb	a5,24(sp)
    sdram_config.act_to_rw_in_ns = 18;              /* Trcd */
80011c20:	47c9                	li	a5,18
80011c22:	00f10d23          	sb	a5,26(sp)
    sdram_config.precharge_to_act_in_ns = 18;       /* Trp */
80011c26:	47c9                	li	a5,18
80011c28:	00f10ca3          	sb	a5,25(sp)
    sdram_config.act_to_act_in_ns = 12;             /* Trrd */
80011c2c:	47b1                	li	a5,12
80011c2e:	00f10da3          	sb	a5,27(sp)
    sdram_config.write_recover_in_ns = 12;          /* Twr/Tdpl */
80011c32:	47b1                	li	a5,12
80011c34:	00f10ea3          	sb	a5,29(sp)
    sdram_config.self_refresh_recover_in_ns = 72;   /* Txsr */
80011c38:	04800793          	li	a5,72
80011c3c:	00f10f23          	sb	a5,30(sp)

    sdram_config.cs = BOARD_SDRAM_CS;
80011c40:	00010923          	sb	zero,18(sp)
    sdram_config.base_address = BOARD_SDRAM_ADDRESS;
80011c44:	400007b7          	lui	a5,0x40000
80011c48:	c23e                	sw	a5,4(sp)
    sdram_config.size_in_byte = BOARD_SDRAM_SIZE;
80011c4a:	010007b7          	lui	a5,0x1000
80011c4e:	c43e                	sw	a5,8(sp)
    sdram_config.port_size = BOARD_SDRAM_PORT_SIZE;
80011c50:	4785                	li	a5,1
80011c52:	00f10aa3          	sb	a5,21(sp)
    sdram_config.refresh_count = BOARD_SDRAM_REFRESH_COUNT;
80011c56:	6785                	lui	a5,0x1
80011c58:	c63e                	sw	a5,12(sp)
    sdram_config.refresh_in_ms = BOARD_SDRAM_REFRESH_IN_MS;
80011c5a:	04000793          	li	a5,64
80011c5e:	02f10023          	sb	a5,32(sp)
    sdram_config.delay_cell_disable = true;
80011c62:	4785                	li	a5,1
80011c64:	02f10223          	sb	a5,36(sp)
    sdram_config.delay_cell_value = 0;
80011c68:	020102a3          	sb	zero,37(sp)

    femc_config_sdram(HPM_FEMC, femc_clk_in_hz, &sdram_config);
80011c6c:	005c                	add	a5,sp,4
80011c6e:	863e                	mv	a2,a5
80011c70:	55f2                	lw	a1,60(sp)
80011c72:	f3050537          	lui	a0,0xf3050
80011c76:	25bd                	jal	800122e4 <femc_config_sdram>
}
80011c78:	0001                	nop
80011c7a:	40b6                	lw	ra,76(sp)
80011c7c:	6161                	add	sp,sp,80
80011c7e:	8082                	ret

Disassembly of section .text.uart_modem_config:

80011c80 <uart_modem_config>:
 *
 * @param [in] ptr UART base address
 * @param config Pointer to modem config struct
 */
static inline void uart_modem_config(UART_Type *ptr, uart_modem_config_t *config)
{
80011c80:	1141                	add	sp,sp,-16
80011c82:	c62a                	sw	a0,12(sp)
80011c84:	c42e                	sw	a1,8(sp)
    ptr->MCR = UART_MCR_AFE_SET(config->auto_flow_ctrl_en)
80011c86:	47a2                	lw	a5,8(sp)
80011c88:	0007c783          	lbu	a5,0(a5) # 1000 <__NOR_CFG_OPTION_segment_size__+0x400>
80011c8c:	0796                	sll	a5,a5,0x5
80011c8e:	0207f713          	and	a4,a5,32
        | UART_MCR_LOOP_SET(config->loop_back_en)
80011c92:	47a2                	lw	a5,8(sp)
80011c94:	0017c783          	lbu	a5,1(a5)
80011c98:	0792                	sll	a5,a5,0x4
80011c9a:	8bc1                	and	a5,a5,16
80011c9c:	8f5d                	or	a4,a4,a5
        | UART_MCR_RTS_SET(!config->set_rts_high);
80011c9e:	47a2                	lw	a5,8(sp)
80011ca0:	0027c783          	lbu	a5,2(a5)
80011ca4:	0017c793          	xor	a5,a5,1
80011ca8:	0ff7f793          	zext.b	a5,a5
80011cac:	0786                	sll	a5,a5,0x1
80011cae:	8b89                	and	a5,a5,2
80011cb0:	8f5d                	or	a4,a4,a5
    ptr->MCR = UART_MCR_AFE_SET(config->auto_flow_ctrl_en)
80011cb2:	47b2                	lw	a5,12(sp)
80011cb4:	db98                	sw	a4,48(a5)
}
80011cb6:	0001                	nop
80011cb8:	0141                	add	sp,sp,16
80011cba:	8082                	ret

Disassembly of section .text.uart_calculate_baudrate:

80011cbc <uart_calculate_baudrate>:
{
80011cbc:	7119                	add	sp,sp,-128
80011cbe:	de86                	sw	ra,124(sp)
80011cc0:	dca2                	sw	s0,120(sp)
80011cc2:	daa6                	sw	s1,116(sp)
80011cc4:	d8ca                	sw	s2,112(sp)
80011cc6:	d6ce                	sw	s3,108(sp)
80011cc8:	d4d2                	sw	s4,104(sp)
80011cca:	d2d6                	sw	s5,100(sp)
80011ccc:	d0da                	sw	s6,96(sp)
80011cce:	cede                	sw	s7,92(sp)
80011cd0:	cce2                	sw	s8,88(sp)
80011cd2:	cae6                	sw	s9,84(sp)
80011cd4:	c8ea                	sw	s10,80(sp)
80011cd6:	c6ee                	sw	s11,76(sp)
80011cd8:	ce2a                	sw	a0,28(sp)
80011cda:	cc2e                	sw	a1,24(sp)
80011cdc:	ca32                	sw	a2,20(sp)
80011cde:	c836                	sw	a3,16(sp)
    if ((div_out == NULL) || (!freq) || (!baudrate)
80011ce0:	46d2                	lw	a3,20(sp)
80011ce2:	ca85                	beqz	a3,80011d12 <.L4>
80011ce4:	46f2                	lw	a3,28(sp)
80011ce6:	c695                	beqz	a3,80011d12 <.L4>
80011ce8:	46e2                	lw	a3,24(sp)
80011cea:	c685                	beqz	a3,80011d12 <.L4>
            || (baudrate < HPM_UART_MINIMUM_BAUDRATE)
80011cec:	4662                	lw	a2,24(sp)
80011cee:	0c700693          	li	a3,199
80011cf2:	02c6f063          	bgeu	a3,a2,80011d12 <.L4>
            || (freq / HPM_UART_BAUDRATE_DIV_MIN < baudrate * HPM_UART_OSC_MIN)
80011cf6:	46e2                	lw	a3,24(sp)
80011cf8:	068e                	sll	a3,a3,0x3
80011cfa:	4672                	lw	a2,28(sp)
80011cfc:	00d66b63          	bltu	a2,a3,80011d12 <.L4>
            || (freq / HPM_UART_BAUDRATE_DIV_MAX > (baudrate * HPM_UART_OSC_MAX))) {
80011d00:	4672                	lw	a2,28(sp)
80011d02:	66c1                	lui	a3,0x10
80011d04:	16fd                	add	a3,a3,-1 # ffff <__AHB_SRAM_segment_size__+0x7fff>
80011d06:	02d65633          	divu	a2,a2,a3
80011d0a:	46e2                	lw	a3,24(sp)
80011d0c:	0696                	sll	a3,a3,0x5
80011d0e:	00c6f463          	bgeu	a3,a2,80011d16 <.L5>

80011d12 <.L4>:
        return 0;
80011d12:	4781                	li	a5,0
80011d14:	ac21                	j	80011f2c <.L6>

80011d16 <.L5>:
    tmp = ((uint64_t)freq * HPM_UART_BAUDRATE_SCALE) / baudrate;
80011d16:	46f2                	lw	a3,28(sp)
80011d18:	8736                	mv	a4,a3
80011d1a:	4781                	li	a5,0
80011d1c:	3e800693          	li	a3,1000
80011d20:	02d78633          	mul	a2,a5,a3
80011d24:	4681                	li	a3,0
80011d26:	02d706b3          	mul	a3,a4,a3
80011d2a:	9636                	add	a2,a2,a3
80011d2c:	3e800693          	li	a3,1000
80011d30:	02d705b3          	mul	a1,a4,a3
80011d34:	02d738b3          	mulhu	a7,a4,a3
80011d38:	882e                	mv	a6,a1
80011d3a:	011607b3          	add	a5,a2,a7
80011d3e:	88be                	mv	a7,a5
80011d40:	47e2                	lw	a5,24(sp)
80011d42:	833e                	mv	t1,a5
80011d44:	4381                	li	t2,0
80011d46:	861a                	mv	a2,t1
80011d48:	869e                	mv	a3,t2
80011d4a:	8542                	mv	a0,a6
80011d4c:	85c6                	mv	a1,a7
80011d4e:	fb8fe0ef          	jal	80010506 <__udivdi3>
80011d52:	872a                	mv	a4,a0
80011d54:	87ae                	mv	a5,a1
80011d56:	d83a                	sw	a4,48(sp)
80011d58:	da3e                	sw	a5,52(sp)
    for (osc = HPM_UART_OSC_MIN; osc <= UART_SOC_OVERSAMPLE_MAX; osc += 2) {
80011d5a:	47a1                	li	a5,8
80011d5c:	02f11f23          	sh	a5,62(sp)
80011d60:	aa7d                	j	80011f1e <.L7>

80011d62 <.L18>:
        delta = 0;
80011d62:	02011e23          	sh	zero,60(sp)
        div = (uint16_t)((tmp + osc * (HPM_UART_BAUDRATE_SCALE / 2)) / (osc * HPM_UART_BAUDRATE_SCALE));
80011d66:	03e15703          	lhu	a4,62(sp)
80011d6a:	1f400793          	li	a5,500
80011d6e:	02f707b3          	mul	a5,a4,a5
80011d72:	843e                	mv	s0,a5
80011d74:	4481                	li	s1,0
80011d76:	5642                	lw	a2,48(sp)
80011d78:	56d2                	lw	a3,52(sp)
80011d7a:	00c40733          	add	a4,s0,a2
80011d7e:	85ba                	mv	a1,a4
80011d80:	0085b5b3          	sltu	a1,a1,s0
80011d84:	00d487b3          	add	a5,s1,a3
80011d88:	00f586b3          	add	a3,a1,a5
80011d8c:	87b6                	mv	a5,a3
80011d8e:	853a                	mv	a0,a4
80011d90:	85be                	mv	a1,a5
80011d92:	03e15703          	lhu	a4,62(sp)
80011d96:	3e800793          	li	a5,1000
80011d9a:	02f707b3          	mul	a5,a4,a5
80011d9e:	8d3e                	mv	s10,a5
80011da0:	4d81                	li	s11,0
80011da2:	866a                	mv	a2,s10
80011da4:	86ee                	mv	a3,s11
80011da6:	f60fe0ef          	jal	80010506 <__udivdi3>
80011daa:	872a                	mv	a4,a0
80011dac:	87ae                	mv	a5,a1
80011dae:	02e11723          	sh	a4,46(sp)
        if (div < HPM_UART_BAUDRATE_DIV_MIN) {
80011db2:	02e15783          	lhu	a5,46(sp)
80011db6:	14078c63          	beqz	a5,80011f0e <.L21>
        if ((div * osc * HPM_UART_BAUDRATE_SCALE) > tmp) {
80011dba:	02e15703          	lhu	a4,46(sp)
80011dbe:	03e15783          	lhu	a5,62(sp)
80011dc2:	02f707b3          	mul	a5,a4,a5
80011dc6:	873e                	mv	a4,a5
80011dc8:	3e800793          	li	a5,1000
80011dcc:	02f707b3          	mul	a5,a4,a5
80011dd0:	8b3e                	mv	s6,a5
80011dd2:	4b81                	li	s7,0
80011dd4:	57d2                	lw	a5,52(sp)
80011dd6:	875e                	mv	a4,s7
80011dd8:	00e7ea63          	bltu	a5,a4,80011dec <.L19>
80011ddc:	57d2                	lw	a5,52(sp)
80011dde:	875e                	mv	a4,s7
80011de0:	04e79b63          	bne	a5,a4,80011e36 <.L10>
80011de4:	57c2                	lw	a5,48(sp)
80011de6:	875a                	mv	a4,s6
80011de8:	04e7f763          	bgeu	a5,a4,80011e36 <.L10>

80011dec <.L19>:
            delta = (uint16_t)(((div * osc * HPM_UART_BAUDRATE_SCALE) - tmp) / HPM_UART_BAUDRATE_SCALE);
80011dec:	02e15703          	lhu	a4,46(sp)
80011df0:	03e15783          	lhu	a5,62(sp)
80011df4:	02f707b3          	mul	a5,a4,a5
80011df8:	873e                	mv	a4,a5
80011dfa:	3e800793          	li	a5,1000
80011dfe:	02f707b3          	mul	a5,a4,a5
80011e02:	893e                	mv	s2,a5
80011e04:	4981                	li	s3,0
80011e06:	5642                	lw	a2,48(sp)
80011e08:	56d2                	lw	a3,52(sp)
80011e0a:	40c90733          	sub	a4,s2,a2
80011e0e:	85ba                	mv	a1,a4
80011e10:	00b935b3          	sltu	a1,s2,a1
80011e14:	40d987b3          	sub	a5,s3,a3
80011e18:	40b786b3          	sub	a3,a5,a1
80011e1c:	87b6                	mv	a5,a3
80011e1e:	3e800613          	li	a2,1000
80011e22:	4681                	li	a3,0
80011e24:	853a                	mv	a0,a4
80011e26:	85be                	mv	a1,a5
80011e28:	edefe0ef          	jal	80010506 <__udivdi3>
80011e2c:	872a                	mv	a4,a0
80011e2e:	87ae                	mv	a5,a1
80011e30:	02e11e23          	sh	a4,60(sp)
80011e34:	a8a5                	j	80011eac <.L12>

80011e36 <.L10>:
        } else if (div * osc < tmp) {
80011e36:	02e15703          	lhu	a4,46(sp)
80011e3a:	03e15783          	lhu	a5,62(sp)
80011e3e:	02f707b3          	mul	a5,a4,a5
80011e42:	8c3e                	mv	s8,a5
80011e44:	87fd                	sra	a5,a5,0x1f
80011e46:	8cbe                	mv	s9,a5
80011e48:	57d2                	lw	a5,52(sp)
80011e4a:	8766                	mv	a4,s9
80011e4c:	00f76a63          	bltu	a4,a5,80011e60 <.L20>
80011e50:	57d2                	lw	a5,52(sp)
80011e52:	8766                	mv	a4,s9
80011e54:	04e79c63          	bne	a5,a4,80011eac <.L12>
80011e58:	57c2                	lw	a5,48(sp)
80011e5a:	8762                	mv	a4,s8
80011e5c:	04f77863          	bgeu	a4,a5,80011eac <.L12>

80011e60 <.L20>:
            delta = (uint16_t)((tmp - (div * osc * HPM_UART_BAUDRATE_SCALE)) / HPM_UART_BAUDRATE_SCALE);
80011e60:	02e15703          	lhu	a4,46(sp)
80011e64:	03e15783          	lhu	a5,62(sp)
80011e68:	02f707b3          	mul	a5,a4,a5
80011e6c:	873e                	mv	a4,a5
80011e6e:	3e800793          	li	a5,1000
80011e72:	02f707b3          	mul	a5,a4,a5
80011e76:	8a3e                	mv	s4,a5
80011e78:	4a81                	li	s5,0
80011e7a:	5742                	lw	a4,48(sp)
80011e7c:	57d2                	lw	a5,52(sp)
80011e7e:	41470633          	sub	a2,a4,s4
80011e82:	85b2                	mv	a1,a2
80011e84:	00b735b3          	sltu	a1,a4,a1
80011e88:	415786b3          	sub	a3,a5,s5
80011e8c:	40b687b3          	sub	a5,a3,a1
80011e90:	86be                	mv	a3,a5
80011e92:	8732                	mv	a4,a2
80011e94:	87b6                	mv	a5,a3
80011e96:	3e800613          	li	a2,1000
80011e9a:	4681                	li	a3,0
80011e9c:	853a                	mv	a0,a4
80011e9e:	85be                	mv	a1,a5
80011ea0:	e66fe0ef          	jal	80010506 <__udivdi3>
80011ea4:	872a                	mv	a4,a0
80011ea6:	87ae                	mv	a5,a1
80011ea8:	02e11e23          	sh	a4,60(sp)

80011eac <.L12>:
        if (delta && (((delta * 100 * HPM_UART_BAUDRATE_SCALE) / tmp) > HPM_UART_BAUDRATE_TOLERANCE)) {
80011eac:	03c15783          	lhu	a5,60(sp)
80011eb0:	cb8d                	beqz	a5,80011ee2 <.L14>
80011eb2:	03c15703          	lhu	a4,60(sp)
80011eb6:	67e1                	lui	a5,0x18
80011eb8:	6a078793          	add	a5,a5,1696 # 186a0 <__FLASH_segment_used_size__+0x6ac4>
80011ebc:	02f707b3          	mul	a5,a4,a5
80011ec0:	c43e                	sw	a5,8(sp)
80011ec2:	c602                	sw	zero,12(sp)
80011ec4:	5642                	lw	a2,48(sp)
80011ec6:	56d2                	lw	a3,52(sp)
80011ec8:	4522                	lw	a0,8(sp)
80011eca:	45b2                	lw	a1,12(sp)
80011ecc:	e3afe0ef          	jal	80010506 <__udivdi3>
80011ed0:	872a                	mv	a4,a0
80011ed2:	87ae                	mv	a5,a1
80011ed4:	86be                	mv	a3,a5
80011ed6:	ee95                	bnez	a3,80011f12 <.L22>
80011ed8:	86be                	mv	a3,a5
80011eda:	e681                	bnez	a3,80011ee2 <.L14>
80011edc:	478d                	li	a5,3
80011ede:	02e7ea63          	bltu	a5,a4,80011f12 <.L22>

80011ee2 <.L14>:
            *div_out = div;
80011ee2:	47d2                	lw	a5,20(sp)
80011ee4:	02e15703          	lhu	a4,46(sp)
80011ee8:	00e79023          	sh	a4,0(a5)
            *osc_out = (osc == HPM_UART_OSC_MAX) ? 0 : osc; /* osc == 0 in bitfield, oversample rate is 32 */
80011eec:	03e15703          	lhu	a4,62(sp)
80011ef0:	02000793          	li	a5,32
80011ef4:	00f70763          	beq	a4,a5,80011f02 <.L16>
80011ef8:	03e15783          	lhu	a5,62(sp)
80011efc:	0ff7f793          	zext.b	a5,a5
80011f00:	a011                	j	80011f04 <.L17>

80011f02 <.L16>:
80011f02:	4781                	li	a5,0

80011f04 <.L17>:
80011f04:	4742                	lw	a4,16(sp)
80011f06:	00f70023          	sb	a5,0(a4)
            return true;
80011f0a:	4785                	li	a5,1
80011f0c:	a005                	j	80011f2c <.L6>

80011f0e <.L21>:
            continue;
80011f0e:	0001                	nop
80011f10:	a011                	j	80011f14 <.L9>

80011f12 <.L22>:
            continue;
80011f12:	0001                	nop

80011f14 <.L9>:
    for (osc = HPM_UART_OSC_MIN; osc <= UART_SOC_OVERSAMPLE_MAX; osc += 2) {
80011f14:	03e15783          	lhu	a5,62(sp)
80011f18:	0789                	add	a5,a5,2
80011f1a:	02f11f23          	sh	a5,62(sp)

80011f1e <.L7>:
80011f1e:	03e15703          	lhu	a4,62(sp)
80011f22:	02000793          	li	a5,32
80011f26:	e2e7fee3          	bgeu	a5,a4,80011d62 <.L18>
    return false;
80011f2a:	4781                	li	a5,0

80011f2c <.L6>:
}
80011f2c:	853e                	mv	a0,a5
80011f2e:	50f6                	lw	ra,124(sp)
80011f30:	5466                	lw	s0,120(sp)
80011f32:	54d6                	lw	s1,116(sp)
80011f34:	5946                	lw	s2,112(sp)
80011f36:	59b6                	lw	s3,108(sp)
80011f38:	5a26                	lw	s4,104(sp)
80011f3a:	5a96                	lw	s5,100(sp)
80011f3c:	5b06                	lw	s6,96(sp)
80011f3e:	4bf6                	lw	s7,92(sp)
80011f40:	4c66                	lw	s8,88(sp)
80011f42:	4cd6                	lw	s9,84(sp)
80011f44:	4d46                	lw	s10,80(sp)
80011f46:	4db6                	lw	s11,76(sp)
80011f48:	6109                	add	sp,sp,128
80011f4a:	8082                	ret

Disassembly of section .text.uart_init:

80011f4c <uart_init>:
{
80011f4c:	7179                	add	sp,sp,-48
80011f4e:	d606                	sw	ra,44(sp)
80011f50:	c62a                	sw	a0,12(sp)
80011f52:	c42e                	sw	a1,8(sp)
    ptr->IER = 0;
80011f54:	47b2                	lw	a5,12(sp)
80011f56:	0207a223          	sw	zero,36(a5)
    ptr->LCR |= UART_LCR_DLAB_MASK;
80011f5a:	47b2                	lw	a5,12(sp)
80011f5c:	57dc                	lw	a5,44(a5)
80011f5e:	0807e713          	or	a4,a5,128
80011f62:	47b2                	lw	a5,12(sp)
80011f64:	d7d8                	sw	a4,44(a5)
    if (!uart_calculate_baudrate(config->src_freq_in_hz, config->baudrate, &div, &osc)) {
80011f66:	47a2                	lw	a5,8(sp)
80011f68:	4398                	lw	a4,0(a5)
80011f6a:	47a2                	lw	a5,8(sp)
80011f6c:	43dc                	lw	a5,4(a5)
80011f6e:	01b10693          	add	a3,sp,27
80011f72:	0830                	add	a2,sp,24
80011f74:	85be                	mv	a1,a5
80011f76:	853a                	mv	a0,a4
80011f78:	3391                	jal	80011cbc <uart_calculate_baudrate>
80011f7a:	87aa                	mv	a5,a0
80011f7c:	0017c793          	xor	a5,a5,1
80011f80:	0ff7f793          	zext.b	a5,a5
80011f84:	c781                	beqz	a5,80011f8c <.L24>
        return status_uart_no_suitable_baudrate_parameter_found;
80011f86:	3e900793          	li	a5,1001
80011f8a:	aa1d                	j	800120c0 <.L40>

80011f8c <.L24>:
    ptr->OSCR = (ptr->OSCR & ~UART_OSCR_OSC_MASK)
80011f8c:	47b2                	lw	a5,12(sp)
80011f8e:	4bdc                	lw	a5,20(a5)
80011f90:	fe07f713          	and	a4,a5,-32
        | UART_OSCR_OSC_SET(osc);
80011f94:	01b14783          	lbu	a5,27(sp)
80011f98:	8bfd                	and	a5,a5,31
80011f9a:	8f5d                	or	a4,a4,a5
    ptr->OSCR = (ptr->OSCR & ~UART_OSCR_OSC_MASK)
80011f9c:	47b2                	lw	a5,12(sp)
80011f9e:	cbd8                	sw	a4,20(a5)
    ptr->DLL = UART_DLL_DLL_SET(div >> 0);
80011fa0:	01815783          	lhu	a5,24(sp)
80011fa4:	0ff7f713          	zext.b	a4,a5
80011fa8:	47b2                	lw	a5,12(sp)
80011faa:	d398                	sw	a4,32(a5)
    ptr->DLM = UART_DLM_DLM_SET(div >> 8);
80011fac:	01815783          	lhu	a5,24(sp)
80011fb0:	83a1                	srl	a5,a5,0x8
80011fb2:	07c2                	sll	a5,a5,0x10
80011fb4:	83c1                	srl	a5,a5,0x10
80011fb6:	0ff7f713          	zext.b	a4,a5
80011fba:	47b2                	lw	a5,12(sp)
80011fbc:	d3d8                	sw	a4,36(a5)
    tmp = ptr->LCR & (~UART_LCR_DLAB_MASK);
80011fbe:	47b2                	lw	a5,12(sp)
80011fc0:	57dc                	lw	a5,44(a5)
80011fc2:	f7f7f793          	and	a5,a5,-129
80011fc6:	ce3e                	sw	a5,28(sp)
    tmp &= ~(UART_LCR_SPS_MASK | UART_LCR_EPS_MASK | UART_LCR_PEN_MASK);
80011fc8:	47f2                	lw	a5,28(sp)
80011fca:	fc77f793          	and	a5,a5,-57
80011fce:	ce3e                	sw	a5,28(sp)
    switch (config->parity) {
80011fd0:	47a2                	lw	a5,8(sp)
80011fd2:	00a7c783          	lbu	a5,10(a5)
80011fd6:	4711                	li	a4,4
80011fd8:	02f76d63          	bltu	a4,a5,80012012 <.L26>
80011fdc:	00279713          	sll	a4,a5,0x2
80011fe0:	8b418793          	add	a5,gp,-1868 # 8000d784 <.L28>
80011fe4:	97ba                	add	a5,a5,a4
80011fe6:	439c                	lw	a5,0(a5)
80011fe8:	8782                	jr	a5

80011fea <.L31>:
        tmp |= UART_LCR_PEN_MASK;
80011fea:	47f2                	lw	a5,28(sp)
80011fec:	0087e793          	or	a5,a5,8
80011ff0:	ce3e                	sw	a5,28(sp)
        break;
80011ff2:	a01d                	j	80012018 <.L33>

80011ff4 <.L30>:
        tmp |= UART_LCR_PEN_MASK | UART_LCR_EPS_MASK;
80011ff4:	47f2                	lw	a5,28(sp)
80011ff6:	0187e793          	or	a5,a5,24
80011ffa:	ce3e                	sw	a5,28(sp)
        break;
80011ffc:	a831                	j	80012018 <.L33>

80011ffe <.L29>:
        tmp |= UART_LCR_PEN_MASK | UART_LCR_SPS_MASK;
80011ffe:	47f2                	lw	a5,28(sp)
80012000:	0287e793          	or	a5,a5,40
80012004:	ce3e                	sw	a5,28(sp)
        break;
80012006:	a809                	j	80012018 <.L33>

80012008 <.L27>:
        tmp |= UART_LCR_EPS_MASK | UART_LCR_PEN_MASK
80012008:	47f2                	lw	a5,28(sp)
8001200a:	0387e793          	or	a5,a5,56
8001200e:	ce3e                	sw	a5,28(sp)
        break;
80012010:	a021                	j	80012018 <.L33>

80012012 <.L26>:
        return status_invalid_argument;
80012012:	4789                	li	a5,2
80012014:	a075                	j	800120c0 <.L40>

80012016 <.L41>:
        break;
80012016:	0001                	nop

80012018 <.L33>:
    tmp &= ~(UART_LCR_STB_MASK | UART_LCR_WLS_MASK);
80012018:	47f2                	lw	a5,28(sp)
8001201a:	9be1                	and	a5,a5,-8
8001201c:	ce3e                	sw	a5,28(sp)
    switch (config->num_of_stop_bits) {
8001201e:	47a2                	lw	a5,8(sp)
80012020:	0087c783          	lbu	a5,8(a5)
80012024:	4709                	li	a4,2
80012026:	00e78e63          	beq	a5,a4,80012042 <.L34>
8001202a:	4709                	li	a4,2
8001202c:	02f74663          	blt	a4,a5,80012058 <.L35>
80012030:	c795                	beqz	a5,8001205c <.L42>
80012032:	4705                	li	a4,1
80012034:	02e79263          	bne	a5,a4,80012058 <.L35>
        tmp |= UART_LCR_STB_MASK;
80012038:	47f2                	lw	a5,28(sp)
8001203a:	0047e793          	or	a5,a5,4
8001203e:	ce3e                	sw	a5,28(sp)
        break;
80012040:	a839                	j	8001205e <.L38>

80012042 <.L34>:
        if (config->word_length < word_length_6_bits) {
80012042:	47a2                	lw	a5,8(sp)
80012044:	0097c783          	lbu	a5,9(a5)
80012048:	e399                	bnez	a5,8001204e <.L39>
            return status_invalid_argument;
8001204a:	4789                	li	a5,2
8001204c:	a895                	j	800120c0 <.L40>

8001204e <.L39>:
        tmp |= UART_LCR_STB_MASK;
8001204e:	47f2                	lw	a5,28(sp)
80012050:	0047e793          	or	a5,a5,4
80012054:	ce3e                	sw	a5,28(sp)
        break;
80012056:	a021                	j	8001205e <.L38>

80012058 <.L35>:
        return status_invalid_argument;
80012058:	4789                	li	a5,2
8001205a:	a09d                	j	800120c0 <.L40>

8001205c <.L42>:
        break;
8001205c:	0001                	nop

8001205e <.L38>:
    ptr->LCR = tmp | UART_LCR_WLS_SET(config->word_length);
8001205e:	47a2                	lw	a5,8(sp)
80012060:	0097c783          	lbu	a5,9(a5)
80012064:	0037f713          	and	a4,a5,3
80012068:	47f2                	lw	a5,28(sp)
8001206a:	8f5d                	or	a4,a4,a5
8001206c:	47b2                	lw	a5,12(sp)
8001206e:	d7d8                	sw	a4,44(a5)
    ptr->FCR = UART_FCR_TFIFORST_MASK | UART_FCR_RFIFORST_MASK;
80012070:	47b2                	lw	a5,12(sp)
80012072:	4719                	li	a4,6
80012074:	d798                	sw	a4,40(a5)
    tmp = UART_FCR_FIFOE_SET(config->fifo_enable)
80012076:	47a2                	lw	a5,8(sp)
80012078:	00e7c783          	lbu	a5,14(a5)
8001207c:	873e                	mv	a4,a5
        | UART_FCR_TFIFOT_SET(config->tx_fifo_level)
8001207e:	47a2                	lw	a5,8(sp)
80012080:	00b7c783          	lbu	a5,11(a5)
80012084:	0792                	sll	a5,a5,0x4
80012086:	0307f793          	and	a5,a5,48
8001208a:	8f5d                	or	a4,a4,a5
        | UART_FCR_RFIFOT_SET(config->rx_fifo_level)
8001208c:	47a2                	lw	a5,8(sp)
8001208e:	00c7c783          	lbu	a5,12(a5)
80012092:	079a                	sll	a5,a5,0x6
80012094:	0ff7f793          	zext.b	a5,a5
80012098:	8f5d                	or	a4,a4,a5
        | UART_FCR_DMAE_SET(config->dma_enable);
8001209a:	47a2                	lw	a5,8(sp)
8001209c:	00d7c783          	lbu	a5,13(a5)
800120a0:	078e                	sll	a5,a5,0x3
800120a2:	8ba1                	and	a5,a5,8
    tmp = UART_FCR_FIFOE_SET(config->fifo_enable)
800120a4:	8fd9                	or	a5,a5,a4
800120a6:	ce3e                	sw	a5,28(sp)
    ptr->FCR = tmp;
800120a8:	47b2                	lw	a5,12(sp)
800120aa:	4772                	lw	a4,28(sp)
800120ac:	d798                	sw	a4,40(a5)
    ptr->GPR = tmp;
800120ae:	47b2                	lw	a5,12(sp)
800120b0:	4772                	lw	a4,28(sp)
800120b2:	dfd8                	sw	a4,60(a5)
    uart_modem_config(ptr, &config->modem_config);
800120b4:	47a2                	lw	a5,8(sp)
800120b6:	07bd                	add	a5,a5,15
800120b8:	85be                	mv	a1,a5
800120ba:	4532                	lw	a0,12(sp)
800120bc:	36d1                	jal	80011c80 <uart_modem_config>
    return status_success;
800120be:	4781                	li	a5,0

800120c0 <.L40>:
}
800120c0:	853e                	mv	a0,a5
800120c2:	50b2                	lw	ra,44(sp)
800120c4:	6145                	add	sp,sp,48
800120c6:	8082                	ret

Disassembly of section .text.uart_flush:

800120c8 <uart_flush>:

hpm_stat_t uart_flush(UART_Type *ptr)
{
800120c8:	1101                	add	sp,sp,-32
800120ca:	c62a                	sw	a0,12(sp)
    uint32_t retry = 0;
800120cc:	ce02                	sw	zero,28(sp)

    while (!(ptr->LSR & UART_LSR_TEMT_MASK)) {
800120ce:	a811                	j	800120e2 <.L56>

800120d0 <.L59>:
        if (retry > HPM_UART_DRV_RETRY_COUNT) {
800120d0:	4772                	lw	a4,28(sp)
800120d2:	6785                	lui	a5,0x1
800120d4:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
800120d8:	00e7eb63          	bltu	a5,a4,800120ee <.L62>
            break;
        }
        retry++;
800120dc:	47f2                	lw	a5,28(sp)
800120de:	0785                	add	a5,a5,1
800120e0:	ce3e                	sw	a5,28(sp)

800120e2 <.L56>:
    while (!(ptr->LSR & UART_LSR_TEMT_MASK)) {
800120e2:	47b2                	lw	a5,12(sp)
800120e4:	5bdc                	lw	a5,52(a5)
800120e6:	0407f793          	and	a5,a5,64
800120ea:	d3fd                	beqz	a5,800120d0 <.L59>
800120ec:	a011                	j	800120f0 <.L58>

800120ee <.L62>:
            break;
800120ee:	0001                	nop

800120f0 <.L58>:
    }
    if (retry > HPM_UART_DRV_RETRY_COUNT) {
800120f0:	4772                	lw	a4,28(sp)
800120f2:	6785                	lui	a5,0x1
800120f4:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
800120f8:	00e7f463          	bgeu	a5,a4,80012100 <.L60>
        return status_timeout;
800120fc:	478d                	li	a5,3
800120fe:	a011                	j	80012102 <.L61>

80012100 <.L60>:
    }

    return status_success;
80012100:	4781                	li	a5,0

80012102 <.L61>:
}
80012102:	853e                	mv	a0,a5
80012104:	6105                	add	sp,sp,32
80012106:	8082                	ret

Disassembly of section .text.femc_sw_reset:

80012108 <femc_sw_reset>:
 * Perform software reset
 *
 * @param[in] ptr FEMC base address
 */
static inline void femc_sw_reset(FEMC_Type *ptr)
{
80012108:	1141                	add	sp,sp,-16
8001210a:	c62a                	sw	a0,12(sp)
    ptr->CTRL = FEMC_CTRL_RST_MASK;
8001210c:	47b2                	lw	a5,12(sp)
8001210e:	4705                	li	a4,1
80012110:	c398                	sw	a4,0(a5)
    while ((ptr->CTRL & (uint32_t) FEMC_CTRL_RST_MASK) != 0) {
80012112:	0001                	nop

80012114 <.L5>:
80012114:	47b2                	lw	a5,12(sp)
80012116:	439c                	lw	a5,0(a5)
80012118:	8b85                	and	a5,a5,1
8001211a:	ffed                	bnez	a5,80012114 <.L5>
    }
}
8001211c:	0001                	nop
8001211e:	0001                	nop
80012120:	0141                	add	sp,sp,16
80012122:	8082                	ret

Disassembly of section .text.femc_config_delay_cell:

80012124 <femc_config_delay_cell>:
{
80012124:	1101                	add	sp,sp,-32
80012126:	c62a                	sw	a0,12(sp)
80012128:	87ae                	mv	a5,a1
8001212a:	c232                	sw	a2,4(sp)
8001212c:	00f105a3          	sb	a5,11(sp)
    delay_config = (FEMC_DLYCFG_DLYSEL_SET(delay_cell_value) | FEMC_DLYCFG_DLYEN_SET(delay_cell_en));
80012130:	4792                	lw	a5,4(sp)
80012132:	0786                	sll	a5,a5,0x1
80012134:	03e7f713          	and	a4,a5,62
80012138:	00b14783          	lbu	a5,11(sp)
8001213c:	8fd9                	or	a5,a5,a4
8001213e:	ce3e                	sw	a5,28(sp)
    ptr->DLYCFG &= ~FEMC_DLYCFG_OE_MASK;
80012140:	47b2                	lw	a5,12(sp)
80012142:	1507a703          	lw	a4,336(a5)
80012146:	77f9                	lui	a5,0xffffe
80012148:	17fd                	add	a5,a5,-1 # ffffdfff <__APB_SRAM_segment_end__+0xbf0bfff>
8001214a:	8f7d                	and	a4,a4,a5
8001214c:	47b2                	lw	a5,12(sp)
8001214e:	14e7a823          	sw	a4,336(a5)
    ptr->DLYCFG = delay_config | (delay_config << 8u) | (delay_config << 16u) | (delay_config << 24u);
80012152:	47f2                	lw	a5,28(sp)
80012154:	00879713          	sll	a4,a5,0x8
80012158:	47f2                	lw	a5,28(sp)
8001215a:	8f5d                	or	a4,a4,a5
8001215c:	47f2                	lw	a5,28(sp)
8001215e:	07c2                	sll	a5,a5,0x10
80012160:	8f5d                	or	a4,a4,a5
80012162:	47f2                	lw	a5,28(sp)
80012164:	07e2                	sll	a5,a5,0x18
80012166:	8f5d                	or	a4,a4,a5
80012168:	47b2                	lw	a5,12(sp)
8001216a:	14e7a823          	sw	a4,336(a5)
    ptr->DLYCFG |= FEMC_DLYCFG_OE_MASK;
8001216e:	47b2                	lw	a5,12(sp)
80012170:	1507a703          	lw	a4,336(a5)
80012174:	6789                	lui	a5,0x2
80012176:	8f5d                	or	a4,a4,a5
80012178:	47b2                	lw	a5,12(sp)
8001217a:	14e7a823          	sw	a4,336(a5) # 2150 <__APB_SRAM_segment_size__+0x150>
}
8001217e:	0001                	nop
80012180:	6105                	add	sp,sp,32
80012182:	8082                	ret

Disassembly of section .text.femc_ip_cmd_done:

80012184 <femc_ip_cmd_done>:
{
80012184:	1101                	add	sp,sp,-32
80012186:	c62a                	sw	a0,12(sp)
    uint32_t intr_status = 0;
80012188:	ce02                	sw	zero,28(sp)
    uint32_t retry = 0;
8001218a:	cc02                	sw	zero,24(sp)

8001218c <.L10>:
        if (retry > HPM_FEMC_DRV_RETRY_COUNT) {
8001218c:	4762                	lw	a4,24(sp)
8001218e:	6785                	lui	a5,0x1
80012190:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
80012194:	00e7ec63          	bltu	a5,a4,800121ac <.L14>
        retry++;
80012198:	47e2                	lw	a5,24(sp)
8001219a:	0785                	add	a5,a5,1
8001219c:	cc3e                	sw	a5,24(sp)
        intr_status = ptr->INTR
8001219e:	47b2                	lw	a5,12(sp)
800121a0:	5fdc                	lw	a5,60(a5)
800121a2:	8b8d                	and	a5,a5,3
800121a4:	ce3e                	sw	a5,28(sp)
    } while (intr_status == 0);
800121a6:	47f2                	lw	a5,28(sp)
800121a8:	d3f5                	beqz	a5,8001218c <.L10>
800121aa:	a011                	j	800121ae <.L9>

800121ac <.L14>:
            break;
800121ac:	0001                	nop

800121ae <.L9>:
    if (retry > HPM_FEMC_DRV_RETRY_COUNT) {
800121ae:	4762                	lw	a4,24(sp)
800121b0:	6785                	lui	a5,0x1
800121b2:	38878793          	add	a5,a5,904 # 1388 <__NOR_CFG_OPTION_segment_size__+0x788>
800121b6:	00e7f463          	bgeu	a5,a4,800121be <.L11>
        return status_timeout;
800121ba:	478d                	li	a5,3
800121bc:	a839                	j	800121da <.L12>

800121be <.L11>:
    ptr->INTR |= FEMC_INTR_IPCMDDONE_MASK | FEMC_INTR_IPCMDERR_MASK;
800121be:	47b2                	lw	a5,12(sp)
800121c0:	5fdc                	lw	a5,60(a5)
800121c2:	0037e713          	or	a4,a5,3
800121c6:	47b2                	lw	a5,12(sp)
800121c8:	dfd8                	sw	a4,60(a5)
    if (intr_status & FEMC_INTR_IPCMDERR_MASK) {
800121ca:	47f2                	lw	a5,28(sp)
800121cc:	8b89                	and	a5,a5,2
800121ce:	c789                	beqz	a5,800121d8 <.L13>
        return status_femc_cmd_err;
800121d0:	6789                	lui	a5,0x2
800121d2:	32978793          	add	a5,a5,809 # 2329 <__APB_SRAM_segment_size__+0x329>
800121d6:	a011                	j	800121da <.L12>

800121d8 <.L13>:
    return status_success;
800121d8:	4781                	li	a5,0

800121da <.L12>:
}
800121da:	853e                	mv	a0,a5
800121dc:	6105                	add	sp,sp,32
800121de:	8082                	ret

Disassembly of section .text.femc_get_typical_sdram_config:

800121e0 <femc_get_typical_sdram_config>:
{
800121e0:	1141                	add	sp,sp,-16
800121e2:	c62a                	sw	a0,12(sp)
800121e4:	c42e                	sw	a1,8(sp)
    config->col_addr_bits = FEMC_SDRAM_COLUMN_ADDR_9_BITS;
800121e6:	47a2                	lw	a5,8(sp)
800121e8:	470d                	li	a4,3
800121ea:	00e78623          	sb	a4,12(a5)
    config->cas_latency = FEMC_SDRAM_CAS_LATENCY_3;
800121ee:	47a2                	lw	a5,8(sp)
800121f0:	470d                	li	a4,3
800121f2:	00e786a3          	sb	a4,13(a5)
    config->bank_num = FEMC_SDRAM_BANK_NUM_4;
800121f6:	47a2                	lw	a5,8(sp)
800121f8:	000787a3          	sb	zero,15(a5)
    config->prescaler = HPM_FEMC_DRV_DEFAULT_PRESCALER;
800121fc:	47a2                	lw	a5,8(sp)
800121fe:	470d                	li	a4,3
80012200:	00e78823          	sb	a4,16(a5)
    config->burst_len_in_byte = 8;
80012204:	47a2                	lw	a5,8(sp)
80012206:	4721                	li	a4,8
80012208:	00e78923          	sb	a4,18(a5)
    config->auto_refresh_count_in_one_burst = 1;
8001220c:	47a2                	lw	a5,8(sp)
8001220e:	4705                	li	a4,1
80012210:	00e78fa3          	sb	a4,31(a5)
    config->precharge_to_act_in_ns = 18;
80012214:	47a2                	lw	a5,8(sp)
80012216:	4749                	li	a4,18
80012218:	00e78aa3          	sb	a4,21(a5)
    config->act_to_rw_in_ns = 18;
8001221c:	47a2                	lw	a5,8(sp)
8001221e:	4749                	li	a4,18
80012220:	00e78b23          	sb	a4,22(a5)
    config->refresh_recover_in_ns = 60;
80012224:	47a2                	lw	a5,8(sp)
80012226:	03c00713          	li	a4,60
8001222a:	00e78da3          	sb	a4,27(a5)
    config->write_recover_in_ns = 12;
8001222e:	47a2                	lw	a5,8(sp)
80012230:	4731                	li	a4,12
80012232:	00e78ca3          	sb	a4,25(a5)
    config->cke_off_in_ns = 42;
80012236:	47a2                	lw	a5,8(sp)
80012238:	02a00713          	li	a4,42
8001223c:	00e789a3          	sb	a4,19(a5)
    config->act_to_precharge_in_ns = 42;
80012240:	47a2                	lw	a5,8(sp)
80012242:	02a00713          	li	a4,42
80012246:	00e78a23          	sb	a4,20(a5)
    config->self_refresh_recover_in_ns = 72;
8001224a:	47a2                	lw	a5,8(sp)
8001224c:	04800713          	li	a4,72
80012250:	00e78d23          	sb	a4,26(a5)
    config->refresh_to_refresh_in_ns = 60;
80012254:	47a2                	lw	a5,8(sp)
80012256:	03c00713          	li	a4,60
8001225a:	00e78c23          	sb	a4,24(a5)
    config->act_to_act_in_ns = 12;
8001225e:	47a2                	lw	a5,8(sp)
80012260:	4731                	li	a4,12
80012262:	00e78ba3          	sb	a4,23(a5)
    config->idle_timeout_in_ns = 6;
80012266:	47a2                	lw	a5,8(sp)
80012268:	4719                	li	a4,6
8001226a:	00e78ea3          	sb	a4,29(a5)
    config->cmd_data_width = 4;
8001226e:	47a2                	lw	a5,8(sp)
80012270:	4711                	li	a4,4
80012272:	00e78f23          	sb	a4,30(a5)
    config->auto_refresh_cmd_count = 8;
80012276:	47a2                	lw	a5,8(sp)
80012278:	4721                	li	a4,8
8001227a:	02e78123          	sb	a4,34(a5)
}
8001227e:	0001                	nop
80012280:	0141                	add	sp,sp,16
80012282:	8082                	ret

Disassembly of section .text.femc_convert_burst_len:

80012284 <femc_convert_burst_len>:
{
80012284:	1141                	add	sp,sp,-16
80012286:	87aa                	mv	a5,a0
80012288:	00f107a3          	sb	a5,15(sp)
    if ((burst_len_in_byte == 0)
8001228c:	00f14783          	lbu	a5,15(sp)
80012290:	c791                	beqz	a5,8001229c <.L38>
            || (burst_len_in_byte > FEMC_SDRAM_MAX_BURST_LENGTH_IN_BYTE)) {
80012292:	00f14703          	lbu	a4,15(sp)
80012296:	47a1                	li	a5,8
80012298:	00e7f463          	bgeu	a5,a4,800122a0 <.L39>

8001229c <.L38>:
        return FEMC_SDRAM_MAX_BURST_LENGTH_IN_BYTE + 1;
8001229c:	47a5                	li	a5,9
8001229e:	a081                	j	800122de <.L40>

800122a0 <.L39>:
    switch (burst_len_in_byte) {
800122a0:	00f14783          	lbu	a5,15(sp)
800122a4:	4721                	li	a4,8
800122a6:	02e78463          	beq	a5,a4,800122ce <.L41>
800122aa:	4721                	li	a4,8
800122ac:	02f74863          	blt	a4,a5,800122dc <.L42>
800122b0:	4709                	li	a4,2
800122b2:	00f74563          	blt	a4,a5,800122bc <.L43>
800122b6:	00f04663          	bgtz	a5,800122c2 <.L44>
800122ba:	a00d                	j	800122dc <.L42>

800122bc <.L43>:
800122bc:	4711                	li	a4,4
800122be:	00e79f63          	bne	a5,a4,800122dc <.L42>

800122c2 <.L44>:
        return burst_len_in_byte >> 1;
800122c2:	00f14783          	lbu	a5,15(sp)
800122c6:	8385                	srl	a5,a5,0x1
800122c8:	0ff7f793          	zext.b	a5,a5
800122cc:	a809                	j	800122de <.L40>

800122ce <.L41>:
        return (burst_len_in_byte - 1) >> 1;
800122ce:	00f14783          	lbu	a5,15(sp)
800122d2:	17fd                	add	a5,a5,-1
800122d4:	8785                	sra	a5,a5,0x1
800122d6:	0ff7f793          	zext.b	a5,a5
800122da:	a011                	j	800122de <.L40>

800122dc <.L42>:
        return FEMC_SDRAM_MAX_BURST_LENGTH_IN_BYTE + 1;
800122dc:	47a5                	li	a5,9

800122de <.L40>:
}
800122de:	853e                	mv	a0,a5
800122e0:	0141                	add	sp,sp,16
800122e2:	8082                	ret

Disassembly of section .text.femc_config_sdram:

800122e4 <femc_config_sdram>:

hpm_stat_t femc_config_sdram(FEMC_Type *ptr, uint32_t clk_in_hz, femc_sdram_config_t *config)
{
800122e4:	7139                	add	sp,sp,-64
800122e6:	de06                	sw	ra,60(sp)
800122e8:	dc22                	sw	s0,56(sp)
800122ea:	c62a                	sw	a0,12(sp)
800122ec:	c42e                	sw	a1,8(sp)
800122ee:	c232                	sw	a2,4(sp)
    hpm_stat_t err;
    uint32_t prescaler;
    uint32_t refresh_cycle;
    uint32_t clk_in_khz = clk_in_hz / 1000;
800122f0:	4722                	lw	a4,8(sp)
800122f2:	3e800793          	li	a5,1000
800122f6:	02f757b3          	divu	a5,a4,a5
800122fa:	d03e                	sw	a5,32(sp)
    femc_cmd_t cmd = {0};
800122fc:	c802                	sw	zero,16(sp)
800122fe:	ca02                	sw	zero,20(sp)
    uint8_t size = femc_convert_actual_size_to_memory_size(config->size_in_byte >> 10);
80012300:	4792                	lw	a5,4(sp)
80012302:	43dc                	lw	a5,4(a5)
80012304:	83a9                	srl	a5,a5,0xa
80012306:	853e                	mv	a0,a5
80012308:	db0fd0ef          	jal	8000f8b8 <femc_convert_actual_size_to_memory_size>
8001230c:	87aa                	mv	a5,a0
8001230e:	00f10fa3          	sb	a5,31(sp)
    uint8_t burst_len = femc_convert_burst_len(config->burst_len_in_byte);
80012312:	4792                	lw	a5,4(sp)
80012314:	0127c783          	lbu	a5,18(a5)
80012318:	853e                	mv	a0,a5
8001231a:	37ad                	jal	80012284 <femc_convert_burst_len>
8001231c:	87aa                	mv	a5,a0
8001231e:	00f10f23          	sb	a5,30(sp)

    prescaler = ((config->prescaler == 0) ? FEMC_PRESCALER_MAX : config->prescaler);
80012322:	4792                	lw	a5,4(sp)
80012324:	0107c783          	lbu	a5,16(a5)
80012328:	c789                	beqz	a5,80012332 <.L49>
8001232a:	4792                	lw	a5,4(sp)
8001232c:	0107c783          	lbu	a5,16(a5)
80012330:	a019                	j	80012336 <.L50>

80012332 <.L49>:
80012332:	10000793          	li	a5,256

80012336 <.L50>:
80012336:	d63e                	sw	a5,44(sp)
    refresh_cycle = clk_in_khz * config->refresh_in_ms / config->refresh_count / (prescaler << 4);
80012338:	4792                	lw	a5,4(sp)
8001233a:	01c7c783          	lbu	a5,28(a5)
8001233e:	873e                	mv	a4,a5
80012340:	5782                	lw	a5,32(sp)
80012342:	02f70733          	mul	a4,a4,a5
80012346:	4792                	lw	a5,4(sp)
80012348:	479c                	lw	a5,8(a5)
8001234a:	02f75733          	divu	a4,a4,a5
8001234e:	57b2                	lw	a5,44(sp)
80012350:	0792                	sll	a5,a5,0x4
80012352:	02f757b3          	divu	a5,a4,a5
80012356:	d43e                	sw	a5,40(sp)

    if ((prescaler == 0) || (prescaler > FEMC_PRESCALER_MAX)
80012358:	57b2                	lw	a5,44(sp)
8001235a:	cf89                	beqz	a5,80012374 <.L51>
8001235c:	5732                	lw	a4,44(sp)
8001235e:	10000793          	li	a5,256
80012362:	00e7e963          	bltu	a5,a4,80012374 <.L51>
            || (refresh_cycle == 0) || (refresh_cycle > FEMC_PRESCALER_MAX)) {
80012366:	57a2                	lw	a5,40(sp)
80012368:	c791                	beqz	a5,80012374 <.L51>
8001236a:	5722                	lw	a4,40(sp)
8001236c:	10000793          	li	a5,256
80012370:	00e7f463          	bgeu	a5,a4,80012378 <.L52>

80012374 <.L51>:
        return status_invalid_argument;
80012374:	4789                	li	a5,2
80012376:	ace5                	j	8001266e <.L64>

80012378 <.L52>:
    }

    if (prescaler == FEMC_PRESCALER_MAX) {
80012378:	5732                	lw	a4,44(sp)
8001237a:	10000793          	li	a5,256
8001237e:	00f71363          	bne	a4,a5,80012384 <.L54>
        prescaler = 0;
80012382:	d602                	sw	zero,44(sp)

80012384 <.L54>:
    }

    if (refresh_cycle == FEMC_PRESCALER_MAX) {
80012384:	5722                	lw	a4,40(sp)
80012386:	10000793          	li	a5,256
8001238a:	00f71363          	bne	a4,a5,80012390 <.L55>
        refresh_cycle = 0;
8001238e:	d402                	sw	zero,40(sp)

80012390 <.L55>:
    }

    if (config->cs == 1) {
80012390:	4792                	lw	a5,4(sp)
80012392:	00e7c703          	lbu	a4,14(a5)
80012396:	4785                	li	a5,1
80012398:	00f71a63          	bne	a4,a5,800123ac <.L56>
        ptr->IOCTRL = (ptr->IOCTRL & ~FEMC_IOCTRL_IO_CSX_MASK) | FEMC_IOCTRL_IO_CSX_SET(FEMC_IO_CSX_SDRAM_CS1);
8001239c:	47b2                	lw	a5,12(sp)
8001239e:	43dc                	lw	a5,4(a5)
800123a0:	f0f7f793          	and	a5,a5,-241
800123a4:	0107e713          	or	a4,a5,16
800123a8:	47b2                	lw	a5,12(sp)
800123aa:	c3d8                	sw	a4,4(a5)

800123ac <.L56>:
    }

    ptr->SDRCTRL0 = FEMC_SDRCTRL0_PORTSZ_SET(config->port_size)
800123ac:	4792                	lw	a5,4(sp)
800123ae:	0117c783          	lbu	a5,17(a5)
800123b2:	0037f713          	and	a4,a5,3
                  | FEMC_SDRCTRL0_BURSTLEN_SET(burst_len)
800123b6:	01e14783          	lbu	a5,30(sp)
800123ba:	0792                	sll	a5,a5,0x4
800123bc:	0707f793          	and	a5,a5,112
800123c0:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL0_COL_SET(config->col_addr_bits)
800123c2:	4792                	lw	a5,4(sp)
800123c4:	00c7c783          	lbu	a5,12(a5)
800123c8:	07a2                	sll	a5,a5,0x8
800123ca:	3007f793          	and	a5,a5,768
800123ce:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL0_COL8_SET(config->col_addr_bits == FEMC_SDRAM_COLUMN_ADDR_8_BITS)
800123d0:	4792                	lw	a5,4(sp)
800123d2:	00c7c683          	lbu	a3,12(a5)
800123d6:	4791                	li	a5,4
800123d8:	00f69563          	bne	a3,a5,800123e2 <.L57>
800123dc:	08000793          	li	a5,128
800123e0:	a011                	j	800123e4 <.L58>

800123e2 <.L57>:
800123e2:	4781                	li	a5,0

800123e4 <.L58>:
800123e4:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL0_CAS_SET(config->cas_latency)
800123e6:	4792                	lw	a5,4(sp)
800123e8:	00d7c783          	lbu	a5,13(a5)
800123ec:	00a79693          	sll	a3,a5,0xa
800123f0:	6785                	lui	a5,0x1
800123f2:	c0078793          	add	a5,a5,-1024 # c00 <__NOR_CFG_OPTION_segment_size__>
800123f6:	8ff5                	and	a5,a5,a3
800123f8:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL0_BANK2_SET(config->bank_num);
800123fa:	4792                	lw	a5,4(sp)
800123fc:	00f7c783          	lbu	a5,15(a5)
80012400:	00e79693          	sll	a3,a5,0xe
80012404:	6791                	lui	a5,0x4
80012406:	8ff5                	and	a5,a5,a3
80012408:	8f5d                	or	a4,a4,a5
    ptr->SDRCTRL0 = FEMC_SDRCTRL0_PORTSZ_SET(config->port_size)
8001240a:	47b2                	lw	a5,12(sp)
8001240c:	c3b8                	sw	a4,64(a5)

    ptr->SDRCTRL1 = FEMC_SDRCTRL1_PRE2ACT_SET(ns2cycle(clk_in_hz, config->precharge_to_act_in_ns, FEMC_SDRCTRL1_PRE2ACT_MASK >> FEMC_SDRCTRL1_PRE2ACT_SHIFT))
8001240e:	4792                	lw	a5,4(sp)
80012410:	0157c783          	lbu	a5,21(a5) # 4015 <__DLM_segment_used_size__+0x15>
80012414:	463d                	li	a2,15
80012416:	85be                	mv	a1,a5
80012418:	4522                	lw	a0,8(sp)
8001241a:	cf0fd0ef          	jal	8000f90a <ns2cycle>
8001241e:	87aa                	mv	a5,a0
80012420:	00f7f413          	and	s0,a5,15
                  | FEMC_SDRCTRL1_ACT2RW_SET(ns2cycle(clk_in_hz, config->act_to_rw_in_ns, FEMC_SDRCTRL1_ACT2RW_MASK >> FEMC_SDRCTRL1_ACT2RW_SHIFT))
80012424:	4792                	lw	a5,4(sp)
80012426:	0167c783          	lbu	a5,22(a5)
8001242a:	463d                	li	a2,15
8001242c:	85be                	mv	a1,a5
8001242e:	4522                	lw	a0,8(sp)
80012430:	cdafd0ef          	jal	8000f90a <ns2cycle>
80012434:	87aa                	mv	a5,a0
80012436:	0792                	sll	a5,a5,0x4
80012438:	0f07f793          	and	a5,a5,240
8001243c:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL1_RFRC_SET(ns2cycle(clk_in_hz, config->refresh_recover_in_ns, FEMC_SDRCTRL1_RFRC_MASK >> FEMC_SDRCTRL1_RFRC_SHIFT))
8001243e:	4792                	lw	a5,4(sp)
80012440:	01b7c783          	lbu	a5,27(a5)
80012444:	467d                	li	a2,31
80012446:	85be                	mv	a1,a5
80012448:	4522                	lw	a0,8(sp)
8001244a:	cc0fd0ef          	jal	8000f90a <ns2cycle>
8001244e:	87aa                	mv	a5,a0
80012450:	00879713          	sll	a4,a5,0x8
80012454:	6789                	lui	a5,0x2
80012456:	f0078793          	add	a5,a5,-256 # 1f00 <__NOR_CFG_OPTION_segment_size__+0x1300>
8001245a:	8ff9                	and	a5,a5,a4
8001245c:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL1_WRC_SET(ns2cycle(clk_in_hz, config->write_recover_in_ns, FEMC_SDRCTRL1_WRC_MASK >> FEMC_SDRCTRL1_WRC_SHIFT))
8001245e:	4792                	lw	a5,4(sp)
80012460:	0197c783          	lbu	a5,25(a5)
80012464:	461d                	li	a2,7
80012466:	85be                	mv	a1,a5
80012468:	4522                	lw	a0,8(sp)
8001246a:	ca0fd0ef          	jal	8000f90a <ns2cycle>
8001246e:	87aa                	mv	a5,a0
80012470:	00d79713          	sll	a4,a5,0xd
80012474:	67b9                	lui	a5,0xe
80012476:	8ff9                	and	a5,a5,a4
80012478:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL1_CKEOFF_SET(ns2cycle(clk_in_hz, config->cke_off_in_ns, FEMC_SDRCTRL1_CKEOFF_MASK >> FEMC_SDRCTRL1_CKEOFF_SHIFT))
8001247a:	4792                	lw	a5,4(sp)
8001247c:	0137c783          	lbu	a5,19(a5) # e013 <__AHB_SRAM_segment_size__+0x6013>
80012480:	463d                	li	a2,15
80012482:	85be                	mv	a1,a5
80012484:	4522                	lw	a0,8(sp)
80012486:	c84fd0ef          	jal	8000f90a <ns2cycle>
8001248a:	87aa                	mv	a5,a0
8001248c:	01079713          	sll	a4,a5,0x10
80012490:	000f07b7          	lui	a5,0xf0
80012494:	8ff9                	and	a5,a5,a4
80012496:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL1_ACT2PRE_SET(ns2cycle(clk_in_hz, config->act_to_precharge_in_ns, FEMC_SDRCTRL1_ACT2PRE_MASK >> FEMC_SDRCTRL1_ACT2PRE_SHIFT));
80012498:	4792                	lw	a5,4(sp)
8001249a:	0147c783          	lbu	a5,20(a5) # f0014 <__AXI_SRAM_segment_size__+0x30014>
8001249e:	463d                	li	a2,15
800124a0:	85be                	mv	a1,a5
800124a2:	4522                	lw	a0,8(sp)
800124a4:	c66fd0ef          	jal	8000f90a <ns2cycle>
800124a8:	87aa                	mv	a5,a0
800124aa:	01479713          	sll	a4,a5,0x14
800124ae:	00f007b7          	lui	a5,0xf00
800124b2:	8ff9                	and	a5,a5,a4
800124b4:	00f46733          	or	a4,s0,a5
    ptr->SDRCTRL1 = FEMC_SDRCTRL1_PRE2ACT_SET(ns2cycle(clk_in_hz, config->precharge_to_act_in_ns, FEMC_SDRCTRL1_PRE2ACT_MASK >> FEMC_SDRCTRL1_PRE2ACT_SHIFT))
800124b8:	47b2                	lw	a5,12(sp)
800124ba:	c3f8                	sw	a4,68(a5)

    ptr->SDRCTRL2 = FEMC_SDRCTRL2_SRRC_SET(ns2cycle(clk_in_hz, config->self_refresh_recover_in_ns, FEMC_SDRCTRL2_SRRC_MASK >> FEMC_SDRCTRL2_SRRC_SHIFT))
800124bc:	4792                	lw	a5,4(sp)
800124be:	01a7c783          	lbu	a5,26(a5) # f0001a <__SDRAM_segment_size__+0x30001a>
800124c2:	0ff00613          	li	a2,255
800124c6:	85be                	mv	a1,a5
800124c8:	4522                	lw	a0,8(sp)
800124ca:	c40fd0ef          	jal	8000f90a <ns2cycle>
800124ce:	87aa                	mv	a5,a0
800124d0:	0ff7f413          	zext.b	s0,a5
                  | FEMC_SDRCTRL2_REF2REF_SET(ns2cycle(clk_in_hz, config->refresh_to_refresh_in_ns, FEMC_SDRCTRL2_REF2REF_MASK >> FEMC_SDRCTRL2_REF2REF_SHIFT))
800124d4:	4792                	lw	a5,4(sp)
800124d6:	0187c783          	lbu	a5,24(a5)
800124da:	0ff00613          	li	a2,255
800124de:	85be                	mv	a1,a5
800124e0:	4522                	lw	a0,8(sp)
800124e2:	c28fd0ef          	jal	8000f90a <ns2cycle>
800124e6:	87aa                	mv	a5,a0
800124e8:	00879713          	sll	a4,a5,0x8
800124ec:	67c1                	lui	a5,0x10
800124ee:	f0078793          	add	a5,a5,-256 # ff00 <__AHB_SRAM_segment_size__+0x7f00>
800124f2:	8ff9                	and	a5,a5,a4
800124f4:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL2_ACT2ACT_SET(ns2cycle(clk_in_hz, config->act_to_act_in_ns, FEMC_SDRCTRL2_ACT2ACT_MASK >> FEMC_SDRCTRL2_ACT2ACT_SHIFT))
800124f6:	4792                	lw	a5,4(sp)
800124f8:	0177c783          	lbu	a5,23(a5)
800124fc:	0ff00613          	li	a2,255
80012500:	85be                	mv	a1,a5
80012502:	4522                	lw	a0,8(sp)
80012504:	c06fd0ef          	jal	8000f90a <ns2cycle>
80012508:	87aa                	mv	a5,a0
8001250a:	01079713          	sll	a4,a5,0x10
8001250e:	00ff07b7          	lui	a5,0xff0
80012512:	8ff9                	and	a5,a5,a4
80012514:	8c5d                	or	s0,s0,a5
                  | FEMC_SDRCTRL2_ITO_SET(ns2cycle(clk_in_hz, config->idle_timeout_in_ns, FEMC_SDRCTRL2_ITO_MASK >> FEMC_SDRCTRL2_ITO_SHIFT));
80012516:	4792                	lw	a5,4(sp)
80012518:	01d7c783          	lbu	a5,29(a5) # ff001d <__SDRAM_segment_size__+0x3f001d>
8001251c:	0ff00613          	li	a2,255
80012520:	85be                	mv	a1,a5
80012522:	4522                	lw	a0,8(sp)
80012524:	be6fd0ef          	jal	8000f90a <ns2cycle>
80012528:	87aa                	mv	a5,a0
8001252a:	07e2                	sll	a5,a5,0x18
8001252c:	00f46733          	or	a4,s0,a5
    ptr->SDRCTRL2 = FEMC_SDRCTRL2_SRRC_SET(ns2cycle(clk_in_hz, config->self_refresh_recover_in_ns, FEMC_SDRCTRL2_SRRC_MASK >> FEMC_SDRCTRL2_SRRC_SHIFT))
80012530:	47b2                	lw	a5,12(sp)
80012532:	c7b8                	sw	a4,72(a5)

    ptr->SDRCTRL3 = FEMC_SDRCTRL3_PRESCALE_SET(prescaler)
80012534:	57b2                	lw	a5,44(sp)
80012536:	00879713          	sll	a4,a5,0x8
8001253a:	67c1                	lui	a5,0x10
8001253c:	17fd                	add	a5,a5,-1 # ffff <__AHB_SRAM_segment_size__+0x7fff>
8001253e:	8f7d                	and	a4,a4,a5
                  | FEMC_SDRCTRL3_RT_SET(refresh_cycle)
80012540:	57a2                	lw	a5,40(sp)
80012542:	01079693          	sll	a3,a5,0x10
80012546:	00ff07b7          	lui	a5,0xff0
8001254a:	8ff5                	and	a5,a5,a3
8001254c:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL3_UT_SET(refresh_cycle)
8001254e:	57a2                	lw	a5,40(sp)
80012550:	07e2                	sll	a5,a5,0x18
80012552:	8f5d                	or	a4,a4,a5
                  | FEMC_SDRCTRL3_REBL_SET(config->auto_refresh_count_in_one_burst - 1);
80012554:	4792                	lw	a5,4(sp)
80012556:	01f7c783          	lbu	a5,31(a5) # ff001f <__SDRAM_segment_size__+0x3f001f>
8001255a:	17fd                	add	a5,a5,-1
8001255c:	0786                	sll	a5,a5,0x1
8001255e:	8bb9                	and	a5,a5,14
80012560:	8f5d                	or	a4,a4,a5
    ptr->SDRCTRL3 = FEMC_SDRCTRL3_PRESCALE_SET(prescaler)
80012562:	47b2                	lw	a5,12(sp)
80012564:	c7f8                	sw	a4,76(a5)

    ptr->BR[config->cs] = FEMC_BR_BASE_SET(config->base_address >> FEMC_BR_BASE_SHIFT) | FEMC_BR_SIZE_SET(size) | FEMC_BR_VLD_MASK;
80012566:	4792                	lw	a5,4(sp)
80012568:	4398                	lw	a4,0(a5)
8001256a:	77fd                	lui	a5,0xfffff
8001256c:	8f7d                	and	a4,a4,a5
8001256e:	01f14783          	lbu	a5,31(sp)
80012572:	0786                	sll	a5,a5,0x1
80012574:	03e7f793          	and	a5,a5,62
80012578:	8fd9                	or	a5,a5,a4
8001257a:	4712                	lw	a4,4(sp)
8001257c:	00e74703          	lbu	a4,14(a4)
80012580:	863a                	mv	a2,a4
80012582:	0017e713          	or	a4,a5,1
80012586:	46b2                	lw	a3,12(sp)
80012588:	00460793          	add	a5,a2,4
8001258c:	078a                	sll	a5,a5,0x2
8001258e:	97b6                	add	a5,a5,a3
80012590:	c398                	sw	a4,0(a5)

    /*
     * config delay cell
     */
    femc_config_delay_cell(ptr, !config->delay_cell_disable, config->delay_cell_value);
80012592:	4792                	lw	a5,4(sp)
80012594:	0207c783          	lbu	a5,32(a5) # fffff020 <__APB_SRAM_segment_end__+0xbf0d020>
80012598:	00f037b3          	snez	a5,a5
8001259c:	0ff7f793          	zext.b	a5,a5
800125a0:	0017c793          	xor	a5,a5,1
800125a4:	0ff7f793          	zext.b	a5,a5
800125a8:	8b85                	and	a5,a5,1
800125aa:	0ff7f713          	zext.b	a4,a5
800125ae:	4792                	lw	a5,4(sp)
800125b0:	0217c783          	lbu	a5,33(a5)
800125b4:	863e                	mv	a2,a5
800125b6:	85ba                	mv	a1,a4
800125b8:	4532                	lw	a0,12(sp)
800125ba:	36ad                	jal	80012124 <femc_config_delay_cell>
     *     0b - 4
     *     1b - 1
     *     2b - 2
     *     3b - 3
     */
    ptr->DATSZ = FEMC_DATSZ_DATSZ_SET((config->cmd_data_width & (0x3UL)));
800125bc:	4792                	lw	a5,4(sp)
800125be:	01e7c783          	lbu	a5,30(a5)
800125c2:	0037f713          	and	a4,a5,3
800125c6:	47b2                	lw	a5,12(sp)
800125c8:	08e7aa23          	sw	a4,148(a5)
    ptr->BYTEMSK = 0;
800125cc:	47b2                	lw	a5,12(sp)
800125ce:	0807ac23          	sw	zero,152(a5)

    cmd.opcode = FEMC_CMD_SDRAM_PRECHARGE_ALL;
800125d2:	47bd                	li	a5,15
800125d4:	c83e                	sw	a5,16(sp)
    cmd.data = 0;
800125d6:	ca02                	sw	zero,20(sp)
    err = femc_issue_ip_cmd(ptr, config->base_address, &cmd);
800125d8:	4792                	lw	a5,4(sp)
800125da:	439c                	lw	a5,0(a5)
800125dc:	0818                	add	a4,sp,16
800125de:	863a                	mv	a2,a4
800125e0:	85be                	mv	a1,a5
800125e2:	4532                	lw	a0,12(sp)
800125e4:	8a2fd0ef          	jal	8000f686 <femc_issue_ip_cmd>
800125e8:	cc2a                	sw	a0,24(sp)
    if (status_success != err) {
800125ea:	47e2                	lw	a5,24(sp)
800125ec:	c399                	beqz	a5,800125f2 <.L59>
        return err;
800125ee:	47e2                	lw	a5,24(sp)
800125f0:	a8bd                	j	8001266e <.L64>

800125f2 <.L59>:
    }

    cmd.opcode = FEMC_CMD_SDRAM_AUTO_REFRESH;
800125f2:	47b1                	li	a5,12
800125f4:	c83e                	sw	a5,16(sp)

800125f6 <.LBB2>:
    for (uint8_t i = 0; i < config->auto_refresh_cmd_count; i++) {
800125f6:	020103a3          	sb	zero,39(sp)
800125fa:	a01d                	j	80012620 <.L60>

800125fc <.L62>:
        err = femc_issue_ip_cmd(ptr, config->base_address, &cmd);
800125fc:	4792                	lw	a5,4(sp)
800125fe:	439c                	lw	a5,0(a5)
80012600:	0818                	add	a4,sp,16
80012602:	863a                	mv	a2,a4
80012604:	85be                	mv	a1,a5
80012606:	4532                	lw	a0,12(sp)
80012608:	87efd0ef          	jal	8000f686 <femc_issue_ip_cmd>
8001260c:	cc2a                	sw	a0,24(sp)
        if (status_success != err) {
8001260e:	47e2                	lw	a5,24(sp)
80012610:	c399                	beqz	a5,80012616 <.L61>
            return err;
80012612:	47e2                	lw	a5,24(sp)
80012614:	a8a9                	j	8001266e <.L64>

80012616 <.L61>:
    for (uint8_t i = 0; i < config->auto_refresh_cmd_count; i++) {
80012616:	02714783          	lbu	a5,39(sp)
8001261a:	0785                	add	a5,a5,1
8001261c:	02f103a3          	sb	a5,39(sp)

80012620 <.L60>:
80012620:	4792                	lw	a5,4(sp)
80012622:	0227c783          	lbu	a5,34(a5)
80012626:	02714703          	lbu	a4,39(sp)
8001262a:	fcf769e3          	bltu	a4,a5,800125fc <.L62>

8001262e <.LBE2>:
        }
    }

    cmd.opcode = FEMC_CMD_SDRAM_MODE_SET;
8001262e:	800007b7          	lui	a5,0x80000
80012632:	07a9                	add	a5,a5,10 # 8000000a <__NONCACHEABLE_RAM_segment_end__+0x3f00000a>
80012634:	c83e                	sw	a5,16(sp)
    /* FIXME: the mode register layout definition better to be passed in? */
    cmd.data = (uint32_t)(burst_len | config->cas_latency << 4);
80012636:	01e14703          	lbu	a4,30(sp)
8001263a:	4792                	lw	a5,4(sp)
8001263c:	00d7c783          	lbu	a5,13(a5)
80012640:	0792                	sll	a5,a5,0x4
80012642:	8fd9                	or	a5,a5,a4
80012644:	ca3e                	sw	a5,20(sp)
    err = femc_issue_ip_cmd(ptr, config->base_address, &cmd);
80012646:	4792                	lw	a5,4(sp)
80012648:	439c                	lw	a5,0(a5)
8001264a:	0818                	add	a4,sp,16
8001264c:	863a                	mv	a2,a4
8001264e:	85be                	mv	a1,a5
80012650:	4532                	lw	a0,12(sp)
80012652:	834fd0ef          	jal	8000f686 <femc_issue_ip_cmd>
80012656:	cc2a                	sw	a0,24(sp)
    if (status_success != err) {
80012658:	47e2                	lw	a5,24(sp)
8001265a:	c399                	beqz	a5,80012660 <.L63>
        return err;
8001265c:	47e2                	lw	a5,24(sp)
8001265e:	a801                	j	8001266e <.L64>

80012660 <.L63>:
    }
    ptr->SDRCTRL3 |= FEMC_SDRCTRL3_REN_MASK;
80012660:	47b2                	lw	a5,12(sp)
80012662:	47fc                	lw	a5,76(a5)
80012664:	0017e713          	or	a4,a5,1
80012668:	47b2                	lw	a5,12(sp)
8001266a:	c7f8                	sw	a4,76(a5)

    return status_success;
8001266c:	4781                	li	a5,0

8001266e <.L64>:
}
8001266e:	853e                	mv	a0,a5
80012670:	50f2                	lw	ra,60(sp)
80012672:	5462                	lw	s0,56(sp)
80012674:	6121                	add	sp,sp,64
80012676:	8082                	ret

Disassembly of section .text.write_pmp_cfg:

80012678 <write_pmp_cfg>:
{
80012678:	1141                	add	sp,sp,-16
8001267a:	c62a                	sw	a0,12(sp)
8001267c:	c42e                	sw	a1,8(sp)
    switch (idx) {
8001267e:	4722                	lw	a4,8(sp)
80012680:	478d                	li	a5,3
80012682:	04f70163          	beq	a4,a5,800126c4 <.L11>
80012686:	4722                	lw	a4,8(sp)
80012688:	478d                	li	a5,3
8001268a:	04e7e163          	bltu	a5,a4,800126cc <.L17>
8001268e:	4722                	lw	a4,8(sp)
80012690:	4789                	li	a5,2
80012692:	02f70563          	beq	a4,a5,800126bc <.L13>
80012696:	4722                	lw	a4,8(sp)
80012698:	4789                	li	a5,2
8001269a:	02e7e963          	bltu	a5,a4,800126cc <.L17>
8001269e:	47a2                	lw	a5,8(sp)
800126a0:	c791                	beqz	a5,800126ac <.L14>
800126a2:	4722                	lw	a4,8(sp)
800126a4:	4785                	li	a5,1
800126a6:	00f70763          	beq	a4,a5,800126b4 <.L15>
        break;
800126aa:	a00d                	j	800126cc <.L17>

800126ac <.L14>:
        write_csr(CSR_PMPCFG0, value);
800126ac:	47b2                	lw	a5,12(sp)
800126ae:	3a079073          	csrw	pmpcfg0,a5
        break;
800126b2:	a831                	j	800126ce <.L16>

800126b4 <.L15>:
        write_csr(CSR_PMPCFG1, value);
800126b4:	47b2                	lw	a5,12(sp)
800126b6:	3a179073          	csrw	pmpcfg1,a5
        break;
800126ba:	a811                	j	800126ce <.L16>

800126bc <.L13>:
        write_csr(CSR_PMPCFG2, value);
800126bc:	47b2                	lw	a5,12(sp)
800126be:	3a279073          	csrw	pmpcfg2,a5
        break;
800126c2:	a031                	j	800126ce <.L16>

800126c4 <.L11>:
        write_csr(CSR_PMPCFG3, value);
800126c4:	47b2                	lw	a5,12(sp)
800126c6:	3a379073          	csrw	pmpcfg3,a5
        break;
800126ca:	a011                	j	800126ce <.L16>

800126cc <.L17>:
        break;
800126cc:	0001                	nop

800126ce <.L16>:
}
800126ce:	0001                	nop
800126d0:	0141                	add	sp,sp,16
800126d2:	8082                	ret

Disassembly of section .text.write_pma_cfg:

800126d4 <write_pma_cfg>:
{
800126d4:	1141                	add	sp,sp,-16
800126d6:	c62a                	sw	a0,12(sp)
800126d8:	c42e                	sw	a1,8(sp)
    switch (idx) {
800126da:	4722                	lw	a4,8(sp)
800126dc:	478d                	li	a5,3
800126de:	04f70163          	beq	a4,a5,80012720 <.L81>
800126e2:	4722                	lw	a4,8(sp)
800126e4:	478d                	li	a5,3
800126e6:	04e7e163          	bltu	a5,a4,80012728 <.L87>
800126ea:	4722                	lw	a4,8(sp)
800126ec:	4789                	li	a5,2
800126ee:	02f70563          	beq	a4,a5,80012718 <.L83>
800126f2:	4722                	lw	a4,8(sp)
800126f4:	4789                	li	a5,2
800126f6:	02e7e963          	bltu	a5,a4,80012728 <.L87>
800126fa:	47a2                	lw	a5,8(sp)
800126fc:	c791                	beqz	a5,80012708 <.L84>
800126fe:	4722                	lw	a4,8(sp)
80012700:	4785                	li	a5,1
80012702:	00f70763          	beq	a4,a5,80012710 <.L85>
        break;
80012706:	a00d                	j	80012728 <.L87>

80012708 <.L84>:
        write_csr(CSR_PMACFG0, value);
80012708:	47b2                	lw	a5,12(sp)
8001270a:	bc079073          	csrw	0xbc0,a5
        break;
8001270e:	a831                	j	8001272a <.L86>

80012710 <.L85>:
        write_csr(CSR_PMACFG1, value);
80012710:	47b2                	lw	a5,12(sp)
80012712:	bc179073          	csrw	0xbc1,a5
        break;
80012716:	a811                	j	8001272a <.L86>

80012718 <.L83>:
        write_csr(CSR_PMACFG2, value);
80012718:	47b2                	lw	a5,12(sp)
8001271a:	bc279073          	csrw	0xbc2,a5
        break;
8001271e:	a031                	j	8001272a <.L86>

80012720 <.L81>:
        write_csr(CSR_PMACFG3, value);
80012720:	47b2                	lw	a5,12(sp)
80012722:	bc379073          	csrw	0xbc3,a5
        break;
80012726:	a011                	j	8001272a <.L86>

80012728 <.L87>:
        break;
80012728:	0001                	nop

8001272a <.L86>:
}
8001272a:	0001                	nop
8001272c:	0141                	add	sp,sp,16
8001272e:	8082                	ret

Disassembly of section .text.pllctl_pll_powerdown:

80012730 <pllctl_pll_powerdown>:
{
80012730:	1141                	add	sp,sp,-16
80012732:	c62a                	sw	a0,12(sp)
80012734:	87ae                	mv	a5,a1
80012736:	00f105a3          	sb	a5,11(sp)
    if (pll > (PLLCTL_SOC_PLL_MAX_COUNT - 1)) {
8001273a:	00b14703          	lbu	a4,11(sp)
8001273e:	4791                	li	a5,4
80012740:	00e7f463          	bgeu	a5,a4,80012748 <.L5>
        return status_invalid_argument;
80012744:	4789                	li	a5,2
80012746:	a805                	j	80012776 <.L6>

80012748 <.L5>:
    ptr->PLL[pll].CFG1 = (ptr->PLL[pll].CFG1 &
80012748:	00b14783          	lbu	a5,11(sp)
8001274c:	4732                	lw	a4,12(sp)
8001274e:	0785                	add	a5,a5,1
80012750:	079e                	sll	a5,a5,0x7
80012752:	97ba                	add	a5,a5,a4
80012754:	43d8                	lw	a4,4(a5)
            | PLLCTL_PLL_CFG1_PLLPD_SW_MASK;
80012756:	7a0007b7          	lui	a5,0x7a000
8001275a:	17fd                	add	a5,a5,-1 # 79ffffff <__NONCACHEABLE_RAM_segment_end__+0x38ffffff>
8001275c:	00f776b3          	and	a3,a4,a5
    ptr->PLL[pll].CFG1 = (ptr->PLL[pll].CFG1 &
80012760:	00b14783          	lbu	a5,11(sp)
            | PLLCTL_PLL_CFG1_PLLPD_SW_MASK;
80012764:	02000737          	lui	a4,0x2000
80012768:	8f55                	or	a4,a4,a3
    ptr->PLL[pll].CFG1 = (ptr->PLL[pll].CFG1 &
8001276a:	46b2                	lw	a3,12(sp)
8001276c:	0785                	add	a5,a5,1
8001276e:	079e                	sll	a5,a5,0x7
80012770:	97b6                	add	a5,a5,a3
80012772:	c3d8                	sw	a4,4(a5)
    return status_success;
80012774:	4781                	li	a5,0

80012776 <.L6>:
}
80012776:	853e                	mv	a0,a5
80012778:	0141                	add	sp,sp,16
8001277a:	8082                	ret

Disassembly of section .text.pllctl_pll_is_enabled:

8001277c <pllctl_pll_is_enabled>:
{
8001277c:	1141                	add	sp,sp,-16
8001277e:	c62a                	sw	a0,12(sp)
80012780:	87ae                	mv	a5,a1
80012782:	00f105a3          	sb	a5,11(sp)
    return (ptr->PLL[pll].STATUS & PLLCTL_PLL_STATUS_ENABLE_MASK);
80012786:	00b14783          	lbu	a5,11(sp)
8001278a:	4732                	lw	a4,12(sp)
8001278c:	079e                	sll	a5,a5,0x7
8001278e:	97ba                	add	a5,a5,a4
80012790:	0a07a703          	lw	a4,160(a5)
80012794:	080007b7          	lui	a5,0x8000
80012798:	8ff9                	and	a5,a5,a4
8001279a:	00f037b3          	snez	a5,a5
8001279e:	0ff7f793          	zext.b	a5,a5
}
800127a2:	853e                	mv	a0,a5
800127a4:	0141                	add	sp,sp,16
800127a6:	8082                	ret

Disassembly of section .text.pllctl_pll_is_locked:

800127a8 <pllctl_pll_is_locked>:
 * @param [in] ptr Base address of the PLLCTL peripheral
 * @param [in] pll Index of the PLL to check
 * @return true if PLL is locked, false otherwise
 */
static inline bool pllctl_pll_is_locked(PLLCTL_Type *ptr, uint8_t pll)
{
800127a8:	1141                	add	sp,sp,-16
800127aa:	c62a                	sw	a0,12(sp)
800127ac:	87ae                	mv	a5,a1
800127ae:	00f105a3          	sb	a5,11(sp)
    return ((ptr->PLL[pll].STATUS & PLLCTL_PLL_STATUS_PLL_LOCK_COMB_MASK));
800127b2:	00b14783          	lbu	a5,11(sp)
800127b6:	4732                	lw	a4,12(sp)
800127b8:	079e                	sll	a5,a5,0x7
800127ba:	97ba                	add	a5,a5,a4
800127bc:	0a07a783          	lw	a5,160(a5) # 80000a0 <__SHARE_RAM_segment_end__+0x6e800a0>
800127c0:	8b89                	and	a5,a5,2
800127c2:	00f037b3          	snez	a5,a5
800127c6:	0ff7f793          	zext.b	a5,a5
}
800127ca:	853e                	mv	a0,a5
800127cc:	0141                	add	sp,sp,16
800127ce:	8082                	ret

Disassembly of section .text.pllctl_init_int_pll_with_freq:

800127d0 <pllctl_init_int_pll_with_freq>:
    return status_success;
}

hpm_stat_t pllctl_init_int_pll_with_freq(PLLCTL_Type *ptr, uint8_t pll,
                                    uint32_t freq_in_hz)
{
800127d0:	7179                	add	sp,sp,-48
800127d2:	d606                	sw	ra,44(sp)
800127d4:	c62a                	sw	a0,12(sp)
800127d6:	87ae                	mv	a5,a1
800127d8:	c232                	sw	a2,4(sp)
800127da:	00f105a3          	sb	a5,11(sp)
    if ((ptr == NULL) || (pll >= PLLCTL_SOC_PLL_MAX_COUNT)) {
800127de:	47b2                	lw	a5,12(sp)
800127e0:	c791                	beqz	a5,800127ec <.L33>
800127e2:	00b14703          	lbu	a4,11(sp)
800127e6:	4791                	li	a5,4
800127e8:	00e7f463          	bgeu	a5,a4,800127f0 <.L34>

800127ec <.L33>:
        return status_invalid_argument;
800127ec:	4789                	li	a5,2
800127ee:	ac2d                	j	80012a28 <.L35>

800127f0 <.L34>:
    }
    uint32_t freq, fbdiv, refdiv, postdiv;
    if ((freq_in_hz < PLLCTL_PLL_VCO_FREQ_MIN)
800127f0:	4712                	lw	a4,4(sp)
800127f2:	165a17b7          	lui	a5,0x165a1
800127f6:	bbf78793          	add	a5,a5,-1089 # 165a0bbf <__SHARE_RAM_segment_end__+0x15420bbf>
800127fa:	00e7f963          	bgeu	a5,a4,8001280c <.L36>
            || (freq_in_hz > PLLCTL_PLL_VCO_FREQ_MAX)) {
800127fe:	4712                	lw	a4,4(sp)
80012800:	832157b7          	lui	a5,0x83215
80012804:	60078793          	add	a5,a5,1536 # 83215600 <__FLASH_segment_end__+0x2a15600>
80012808:	00e7f463          	bgeu	a5,a4,80012810 <.L37>

8001280c <.L36>:
        return status_invalid_argument;
8001280c:	4789                	li	a5,2
8001280e:	ac29                	j	80012a28 <.L35>

80012810 <.L37>:
    }

    freq = freq_in_hz;
80012810:	4792                	lw	a5,4(sp)
80012812:	ca3e                	sw	a5,20(sp)
    refdiv = PLLCTL_PLL_CFG0_REFDIV_GET(ptr->PLL[pll].CFG0);
80012814:	00b14783          	lbu	a5,11(sp)
80012818:	4732                	lw	a4,12(sp)
8001281a:	0785                	add	a5,a5,1
8001281c:	079e                	sll	a5,a5,0x7
8001281e:	97ba                	add	a5,a5,a4
80012820:	439c                	lw	a5,0(a5)
80012822:	83e1                	srl	a5,a5,0x18
80012824:	03f7f793          	and	a5,a5,63
80012828:	cc3e                	sw	a5,24(sp)
    postdiv = PLLCTL_PLL_CFG0_POSTDIV1_GET(ptr->PLL[pll].CFG0);
8001282a:	00b14783          	lbu	a5,11(sp)
8001282e:	4732                	lw	a4,12(sp)
80012830:	0785                	add	a5,a5,1
80012832:	079e                	sll	a5,a5,0x7
80012834:	97ba                	add	a5,a5,a4
80012836:	439c                	lw	a5,0(a5)
80012838:	83d1                	srl	a5,a5,0x14
8001283a:	8b9d                	and	a5,a5,7
8001283c:	c83e                	sw	a5,16(sp)
    fbdiv = freq / (PLLCTL_SOC_PLL_REFCLK_FREQ / (refdiv * postdiv));
8001283e:	4762                	lw	a4,24(sp)
80012840:	47c2                	lw	a5,16(sp)
80012842:	02f707b3          	mul	a5,a4,a5
80012846:	016e3737          	lui	a4,0x16e3
8001284a:	60070713          	add	a4,a4,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
8001284e:	02f757b3          	divu	a5,a4,a5
80012852:	4752                	lw	a4,20(sp)
80012854:	02f757b3          	divu	a5,a4,a5
80012858:	ce3e                	sw	a5,28(sp)
    if (fbdiv > PLLCTL_INT_PLL_MAX_FBDIV) {
8001285a:	4772                	lw	a4,28(sp)
8001285c:	6785                	lui	a5,0x1
8001285e:	96078793          	add	a5,a5,-1696 # 960 <__SHARE_RAM_segment_used_size__+0x138>
80012862:	04e7f163          	bgeu	a5,a4,800128a4 <.L38>
        /* current refdiv can't be used for the given frequency */
        refdiv--;
80012866:	47e2                	lw	a5,24(sp)
80012868:	17fd                	add	a5,a5,-1
8001286a:	cc3e                	sw	a5,24(sp)

8001286c <.L42>:
        do {
            fbdiv = freq / (PLLCTL_SOC_PLL_REFCLK_FREQ / (refdiv * postdiv));
8001286c:	4762                	lw	a4,24(sp)
8001286e:	47c2                	lw	a5,16(sp)
80012870:	02f707b3          	mul	a5,a4,a5
80012874:	016e3737          	lui	a4,0x16e3
80012878:	60070713          	add	a4,a4,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
8001287c:	02f757b3          	divu	a5,a4,a5
80012880:	4752                	lw	a4,20(sp)
80012882:	02f757b3          	divu	a5,a4,a5
80012886:	ce3e                	sw	a5,28(sp)
            if (fbdiv > PLLCTL_INT_PLL_MAX_FBDIV) {
80012888:	4772                	lw	a4,28(sp)
8001288a:	6785                	lui	a5,0x1
8001288c:	96078793          	add	a5,a5,-1696 # 960 <__SHARE_RAM_segment_used_size__+0x138>
80012890:	04e7fc63          	bgeu	a5,a4,800128e8 <.L54>
                refdiv--;
80012894:	47e2                	lw	a5,24(sp)
80012896:	17fd                	add	a5,a5,-1
80012898:	cc3e                	sw	a5,24(sp)
            } else {
                break;
            }
        } while (refdiv > PLLCTL_PLL_MIN_REFDIV);
8001289a:	4762                	lw	a4,24(sp)
8001289c:	4785                	li	a5,1
8001289e:	fce7e7e3          	bltu	a5,a4,8001286c <.L42>
800128a2:	a0b1                	j	800128ee <.L43>

800128a4 <.L38>:
    } else if (fbdiv < PLLCTL_INT_PLL_MIN_FBDIV) {
800128a4:	4772                	lw	a4,28(sp)
800128a6:	47bd                	li	a5,15
800128a8:	04e7e363          	bltu	a5,a4,800128ee <.L43>
        /* current refdiv can't be used for the given frequency */
        refdiv++;
800128ac:	47e2                	lw	a5,24(sp)
800128ae:	0785                	add	a5,a5,1
800128b0:	cc3e                	sw	a5,24(sp)

800128b2 <.L46>:
        do {
            fbdiv = freq / (PLLCTL_SOC_PLL_REFCLK_FREQ / (refdiv * postdiv));
800128b2:	4762                	lw	a4,24(sp)
800128b4:	47c2                	lw	a5,16(sp)
800128b6:	02f707b3          	mul	a5,a4,a5
800128ba:	016e3737          	lui	a4,0x16e3
800128be:	60070713          	add	a4,a4,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
800128c2:	02f757b3          	divu	a5,a4,a5
800128c6:	4752                	lw	a4,20(sp)
800128c8:	02f757b3          	divu	a5,a4,a5
800128cc:	ce3e                	sw	a5,28(sp)
            if (fbdiv < PLLCTL_INT_PLL_MIN_FBDIV) {
800128ce:	4772                	lw	a4,28(sp)
800128d0:	47bd                	li	a5,15
800128d2:	00e7ed63          	bltu	a5,a4,800128ec <.L55>
                refdiv++;
800128d6:	47e2                	lw	a5,24(sp)
800128d8:	0785                	add	a5,a5,1
800128da:	cc3e                	sw	a5,24(sp)
            } else {
                break;
            }
        } while (refdiv < PLLCTL_PLL_MAX_REFDIV);
800128dc:	4762                	lw	a4,24(sp)
800128de:	03e00793          	li	a5,62
800128e2:	fce7f8e3          	bgeu	a5,a4,800128b2 <.L46>
800128e6:	a021                	j	800128ee <.L43>

800128e8 <.L54>:
                break;
800128e8:	0001                	nop
800128ea:	a011                	j	800128ee <.L43>

800128ec <.L55>:
                break;
800128ec:	0001                	nop

800128ee <.L43>:
    }

    if ((refdiv > PLLCTL_PLL_MAX_REFDIV)
800128ee:	4762                	lw	a4,24(sp)
800128f0:	03f00793          	li	a5,63
800128f4:	02e7eb63          	bltu	a5,a4,8001292a <.L47>
            || (refdiv < PLLCTL_PLL_MIN_REFDIV)
800128f8:	47e2                	lw	a5,24(sp)
800128fa:	cb85                	beqz	a5,8001292a <.L47>
            || (fbdiv > PLLCTL_INT_PLL_MAX_FBDIV)
800128fc:	4772                	lw	a4,28(sp)
800128fe:	6785                	lui	a5,0x1
80012900:	96078793          	add	a5,a5,-1696 # 960 <__SHARE_RAM_segment_used_size__+0x138>
80012904:	02e7e363          	bltu	a5,a4,8001292a <.L47>
            || (fbdiv < PLLCTL_INT_PLL_MIN_FBDIV)
80012908:	4772                	lw	a4,28(sp)
8001290a:	47bd                	li	a5,15
8001290c:	00e7ff63          	bgeu	a5,a4,8001292a <.L47>
            || (((PLLCTL_SOC_PLL_REFCLK_FREQ / refdiv) < PLLCTL_INT_PLL_MIN_REF))) {
80012910:	016e37b7          	lui	a5,0x16e3
80012914:	60078713          	add	a4,a5,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
80012918:	47e2                	lw	a5,24(sp)
8001291a:	02f75733          	divu	a4,a4,a5
8001291e:	000f47b7          	lui	a5,0xf4
80012922:	23f78793          	add	a5,a5,575 # f423f <__AXI_SRAM_segment_size__+0x3423f>
80012926:	00e7e663          	bltu	a5,a4,80012932 <.L48>

8001292a <.L47>:
        return status_pllctl_out_of_range;
8001292a:	6799                	lui	a5,0x6
8001292c:	9da78793          	add	a5,a5,-1574 # 59da <__DLM_segment_used_size__+0x19da>
80012930:	a8e5                	j	80012a28 <.L35>

80012932 <.L48>:
    }

    if (!(ptr->PLL[pll].CFG0 & PLLCTL_PLL_CFG0_DSMPD_MASK)) {
80012932:	00b14783          	lbu	a5,11(sp)
80012936:	4732                	lw	a4,12(sp)
80012938:	0785                	add	a5,a5,1
8001293a:	079e                	sll	a5,a5,0x7
8001293c:	97ba                	add	a5,a5,a4
8001293e:	439c                	lw	a5,0(a5)
80012940:	8ba1                	and	a5,a5,8
80012942:	e795                	bnez	a5,8001296e <.L49>
        /* it was at frac mode, then it needs to be power down */
        pllctl_pll_powerdown(ptr, pll);
80012944:	00b14783          	lbu	a5,11(sp)
80012948:	85be                	mv	a1,a5
8001294a:	4532                	lw	a0,12(sp)
8001294c:	33d5                	jal	80012730 <pllctl_pll_powerdown>
        ptr->PLL[pll].CFG0 |= PLLCTL_PLL_CFG0_DSMPD_MASK;
8001294e:	00b14783          	lbu	a5,11(sp)
80012952:	4732                	lw	a4,12(sp)
80012954:	0785                	add	a5,a5,1
80012956:	079e                	sll	a5,a5,0x7
80012958:	97ba                	add	a5,a5,a4
8001295a:	4398                	lw	a4,0(a5)
8001295c:	00b14783          	lbu	a5,11(sp)
80012960:	00876713          	or	a4,a4,8
80012964:	46b2                	lw	a3,12(sp)
80012966:	0785                	add	a5,a5,1
80012968:	079e                	sll	a5,a5,0x7
8001296a:	97b6                	add	a5,a5,a3
8001296c:	c398                	sw	a4,0(a5)

8001296e <.L49>:
    }

    if (PLLCTL_PLL_CFG0_REFDIV_GET(ptr->PLL[pll].CFG0) != refdiv) {
8001296e:	00b14783          	lbu	a5,11(sp)
80012972:	4732                	lw	a4,12(sp)
80012974:	0785                	add	a5,a5,1
80012976:	079e                	sll	a5,a5,0x7
80012978:	97ba                	add	a5,a5,a4
8001297a:	439c                	lw	a5,0(a5)
8001297c:	83e1                	srl	a5,a5,0x18
8001297e:	03f7f793          	and	a5,a5,63
80012982:	4762                	lw	a4,24(sp)
80012984:	04f70163          	beq	a4,a5,800129c6 <.L50>
        /* if refdiv is different, it needs to be power down */
        pllctl_pll_powerdown(ptr, pll);
80012988:	00b14783          	lbu	a5,11(sp)
8001298c:	85be                	mv	a1,a5
8001298e:	4532                	lw	a0,12(sp)
80012990:	3345                	jal	80012730 <pllctl_pll_powerdown>
        ptr->PLL[pll].CFG0 = (ptr->PLL[pll].CFG0 & ~PLLCTL_PLL_CFG0_REFDIV_MASK)
80012992:	00b14783          	lbu	a5,11(sp)
80012996:	4732                	lw	a4,12(sp)
80012998:	0785                	add	a5,a5,1
8001299a:	079e                	sll	a5,a5,0x7
8001299c:	97ba                	add	a5,a5,a4
8001299e:	4398                	lw	a4,0(a5)
800129a0:	c10007b7          	lui	a5,0xc1000
800129a4:	17fd                	add	a5,a5,-1 # c0ffffff <__FLASH_segment_end__+0x407fffff>
800129a6:	00f776b3          	and	a3,a4,a5
            | PLLCTL_PLL_CFG0_REFDIV_SET(refdiv);
800129aa:	47e2                	lw	a5,24(sp)
800129ac:	01879713          	sll	a4,a5,0x18
800129b0:	3f0007b7          	lui	a5,0x3f000
800129b4:	8f7d                	and	a4,a4,a5
        ptr->PLL[pll].CFG0 = (ptr->PLL[pll].CFG0 & ~PLLCTL_PLL_CFG0_REFDIV_MASK)
800129b6:	00b14783          	lbu	a5,11(sp)
            | PLLCTL_PLL_CFG0_REFDIV_SET(refdiv);
800129ba:	8f55                	or	a4,a4,a3
        ptr->PLL[pll].CFG0 = (ptr->PLL[pll].CFG0 & ~PLLCTL_PLL_CFG0_REFDIV_MASK)
800129bc:	46b2                	lw	a3,12(sp)
800129be:	0785                	add	a5,a5,1 # 3f000001 <__SHARE_RAM_segment_end__+0x3de80001>
800129c0:	079e                	sll	a5,a5,0x7
800129c2:	97b6                	add	a5,a5,a3
800129c4:	c398                	sw	a4,0(a5)

800129c6 <.L50>:
    }

    ptr->PLL[pll].CFG2 = (ptr->PLL[pll].CFG2 & ~(PLLCTL_PLL_CFG2_FBDIV_INT_MASK)) | PLLCTL_PLL_CFG2_FBDIV_INT_SET(fbdiv);
800129c6:	00b14783          	lbu	a5,11(sp)
800129ca:	4732                	lw	a4,12(sp)
800129cc:	0785                	add	a5,a5,1
800129ce:	079e                	sll	a5,a5,0x7
800129d0:	97ba                	add	a5,a5,a4
800129d2:	4798                	lw	a4,8(a5)
800129d4:	77fd                	lui	a5,0xfffff
800129d6:	00f776b3          	and	a3,a4,a5
800129da:	4772                	lw	a4,28(sp)
800129dc:	6785                	lui	a5,0x1
800129de:	17fd                	add	a5,a5,-1 # fff <__NOR_CFG_OPTION_segment_size__+0x3ff>
800129e0:	8f7d                	and	a4,a4,a5
800129e2:	00b14783          	lbu	a5,11(sp)
800129e6:	8f55                	or	a4,a4,a3
800129e8:	46b2                	lw	a3,12(sp)
800129ea:	0785                	add	a5,a5,1
800129ec:	079e                	sll	a5,a5,0x7
800129ee:	97b6                	add	a5,a5,a3
800129f0:	c798                	sw	a4,8(a5)

    pllctl_pll_poweron(ptr, pll);
800129f2:	00b14783          	lbu	a5,11(sp)
800129f6:	85be                	mv	a1,a5
800129f8:	4532                	lw	a0,12(sp)
800129fa:	c62fd0ef          	jal	8000fe5c <pllctl_pll_poweron>

    while (pllctl_pll_is_enabled(ptr, pll) && !pllctl_pll_is_locked(ptr, pll)) {
800129fe:	a011                	j	80012a02 <.L51>

80012a00 <.L53>:
        NOP();
80012a00:	0001                	nop

80012a02 <.L51>:
    while (pllctl_pll_is_enabled(ptr, pll) && !pllctl_pll_is_locked(ptr, pll)) {
80012a02:	00b14783          	lbu	a5,11(sp)
80012a06:	85be                	mv	a1,a5
80012a08:	4532                	lw	a0,12(sp)
80012a0a:	3b8d                	jal	8001277c <pllctl_pll_is_enabled>
80012a0c:	87aa                	mv	a5,a0
80012a0e:	cf81                	beqz	a5,80012a26 <.L52>
80012a10:	00b14783          	lbu	a5,11(sp)
80012a14:	85be                	mv	a1,a5
80012a16:	4532                	lw	a0,12(sp)
80012a18:	3b41                	jal	800127a8 <pllctl_pll_is_locked>
80012a1a:	87aa                	mv	a5,a0
80012a1c:	0017c793          	xor	a5,a5,1
80012a20:	0ff7f793          	zext.b	a5,a5
80012a24:	fff1                	bnez	a5,80012a00 <.L53>

80012a26 <.L52>:
    }
    return status_success;
80012a26:	4781                	li	a5,0

80012a28 <.L35>:
}
80012a28:	853e                	mv	a0,a5
80012a2a:	50b2                	lw	ra,44(sp)
80012a2c:	6145                	add	sp,sp,48
80012a2e:	8082                	ret

Disassembly of section .text.pllctl_get_pll_freq_in_hz:

80012a30 <pllctl_get_pll_freq_in_hz>:
    }
    return status_success;
}

uint32_t pllctl_get_pll_freq_in_hz(PLLCTL_Type *ptr, uint8_t pll)
{
80012a30:	715d                	add	sp,sp,-80
80012a32:	c686                	sw	ra,76(sp)
80012a34:	c4a2                	sw	s0,72(sp)
80012a36:	c2a6                	sw	s1,68(sp)
80012a38:	c0ca                	sw	s2,64(sp)
80012a3a:	de4e                	sw	s3,60(sp)
80012a3c:	c62a                	sw	a0,12(sp)
80012a3e:	87ae                	mv	a5,a1
80012a40:	00f105a3          	sb	a5,11(sp)
    if ((ptr == NULL) || (pll >= PLLCTL_SOC_PLL_MAX_COUNT)) {
80012a44:	47b2                	lw	a5,12(sp)
80012a46:	c791                	beqz	a5,80012a52 <.L79>
80012a48:	00b14703          	lbu	a4,11(sp)
80012a4c:	4791                	li	a5,4
80012a4e:	00e7f463          	bgeu	a5,a4,80012a56 <.L80>

80012a52 <.L79>:
        return status_invalid_argument;
80012a52:	4789                	li	a5,2
80012a54:	aa1d                	j	80012b8a <.L81>

80012a56 <.L80>:
    }
    uint32_t fbdiv, frac, refdiv, postdiv, refclk, freq;
    if (ptr->PLL[pll].CFG1 & PLLCTL_PLL_CFG1_PLLPD_SW_MASK) {
80012a56:	00b14783          	lbu	a5,11(sp)
80012a5a:	4732                	lw	a4,12(sp)
80012a5c:	0785                	add	a5,a5,1
80012a5e:	079e                	sll	a5,a5,0x7
80012a60:	97ba                	add	a5,a5,a4
80012a62:	43d8                	lw	a4,4(a5)
80012a64:	020007b7          	lui	a5,0x2000
80012a68:	8ff9                	and	a5,a5,a4
80012a6a:	c399                	beqz	a5,80012a70 <.L82>
        /* pll is powered down */
        return 0;
80012a6c:	4781                	li	a5,0
80012a6e:	aa31                	j	80012b8a <.L81>

80012a70 <.L82>:
    }

    refdiv = PLLCTL_PLL_CFG0_REFDIV_GET(ptr->PLL[pll].CFG0);
80012a70:	00b14783          	lbu	a5,11(sp)
80012a74:	4732                	lw	a4,12(sp)
80012a76:	0785                	add	a5,a5,1 # 2000001 <__SHARE_RAM_segment_end__+0xe80001>
80012a78:	079e                	sll	a5,a5,0x7
80012a7a:	97ba                	add	a5,a5,a4
80012a7c:	439c                	lw	a5,0(a5)
80012a7e:	83e1                	srl	a5,a5,0x18
80012a80:	03f7f793          	and	a5,a5,63
80012a84:	d43e                	sw	a5,40(sp)
    postdiv = PLLCTL_PLL_CFG0_POSTDIV1_GET(ptr->PLL[pll].CFG0);
80012a86:	00b14783          	lbu	a5,11(sp)
80012a8a:	4732                	lw	a4,12(sp)
80012a8c:	0785                	add	a5,a5,1
80012a8e:	079e                	sll	a5,a5,0x7
80012a90:	97ba                	add	a5,a5,a4
80012a92:	439c                	lw	a5,0(a5)
80012a94:	83d1                	srl	a5,a5,0x14
80012a96:	8b9d                	and	a5,a5,7
80012a98:	d23e                	sw	a5,36(sp)
    refclk = PLLCTL_SOC_PLL_REFCLK_FREQ / (refdiv * postdiv);
80012a9a:	5722                	lw	a4,40(sp)
80012a9c:	5792                	lw	a5,36(sp)
80012a9e:	02f707b3          	mul	a5,a4,a5
80012aa2:	016e3737          	lui	a4,0x16e3
80012aa6:	60070713          	add	a4,a4,1536 # 16e3600 <__SHARE_RAM_segment_end__+0x563600>
80012aaa:	02f757b3          	divu	a5,a4,a5
80012aae:	d03e                	sw	a5,32(sp)

    if (ptr->PLL[pll].CFG0 & PLLCTL_PLL_CFG0_DSMPD_MASK) {
80012ab0:	00b14783          	lbu	a5,11(sp)
80012ab4:	4732                	lw	a4,12(sp)
80012ab6:	0785                	add	a5,a5,1
80012ab8:	079e                	sll	a5,a5,0x7
80012aba:	97ba                	add	a5,a5,a4
80012abc:	439c                	lw	a5,0(a5)
80012abe:	8ba1                	and	a5,a5,8
80012ac0:	c395                	beqz	a5,80012ae4 <.L83>
        /* pll int mode */
        fbdiv = PLLCTL_PLL_CFG2_FBDIV_INT_GET(ptr->PLL[pll].CFG2);
80012ac2:	00b14783          	lbu	a5,11(sp)
80012ac6:	4732                	lw	a4,12(sp)
80012ac8:	0785                	add	a5,a5,1
80012aca:	079e                	sll	a5,a5,0x7
80012acc:	97ba                	add	a5,a5,a4
80012ace:	4798                	lw	a4,8(a5)
80012ad0:	6785                	lui	a5,0x1
80012ad2:	17fd                	add	a5,a5,-1 # fff <__NOR_CFG_OPTION_segment_size__+0x3ff>
80012ad4:	8ff9                	and	a5,a5,a4
80012ad6:	ce3e                	sw	a5,28(sp)
        freq = refclk * fbdiv;
80012ad8:	5702                	lw	a4,32(sp)
80012ada:	47f2                	lw	a5,28(sp)
80012adc:	02f707b3          	mul	a5,a4,a5
80012ae0:	d63e                	sw	a5,44(sp)
80012ae2:	a05d                	j	80012b88 <.L84>

80012ae4 <.L83>:
    } else {
        /* pll frac mode */
        fbdiv = PLLCTL_PLL_FREQ_FBDIV_FRAC_GET(ptr->PLL[pll].FREQ);
80012ae4:	00b14783          	lbu	a5,11(sp)
80012ae8:	4732                	lw	a4,12(sp)
80012aea:	0785                	add	a5,a5,1
80012aec:	079e                	sll	a5,a5,0x7
80012aee:	97ba                	add	a5,a5,a4
80012af0:	47dc                	lw	a5,12(a5)
80012af2:	0ff7f793          	zext.b	a5,a5
80012af6:	ce3e                	sw	a5,28(sp)
        frac = PLLCTL_PLL_FREQ_FRAC_GET(ptr->PLL[pll].FREQ);
80012af8:	00b14783          	lbu	a5,11(sp)
80012afc:	4732                	lw	a4,12(sp)
80012afe:	0785                	add	a5,a5,1
80012b00:	079e                	sll	a5,a5,0x7
80012b02:	97ba                	add	a5,a5,a4
80012b04:	47dc                	lw	a5,12(a5)
80012b06:	0087d713          	srl	a4,a5,0x8
80012b0a:	010007b7          	lui	a5,0x1000
80012b0e:	17fd                	add	a5,a5,-1 # ffffff <__SDRAM_segment_size__+0x3fffff>
80012b10:	8ff9                	and	a5,a5,a4
80012b12:	cc3e                	sw	a5,24(sp)
        freq = (uint32_t)((refclk * (fbdiv + ((double) frac / (1 << 24)))) + 0.5);
80012b14:	5502                	lw	a0,32(sp)
80012b16:	287000ef          	jal	8001359c <__floatunsidf>
80012b1a:	842a                	mv	s0,a0
80012b1c:	84ae                	mv	s1,a1
80012b1e:	4572                	lw	a0,28(sp)
80012b20:	27d000ef          	jal	8001359c <__floatunsidf>
80012b24:	892a                	mv	s2,a0
80012b26:	89ae                	mv	s3,a1
80012b28:	4562                	lw	a0,24(sp)
80012b2a:	273000ef          	jal	8001359c <__floatunsidf>
80012b2e:	872a                	mv	a4,a0
80012b30:	87ae                	mv	a5,a1
80012b32:	800036b7          	lui	a3,0x80003
80012b36:	0906a603          	lw	a2,144(a3) # 80003090 <.LC1>
80012b3a:	0946a683          	lw	a3,148(a3)
80012b3e:	853a                	mv	a0,a4
80012b40:	85be                	mv	a1,a5
80012b42:	00f000ef          	jal	80013350 <__divdf3>
80012b46:	872a                	mv	a4,a0
80012b48:	87ae                	mv	a5,a1
80012b4a:	863a                	mv	a2,a4
80012b4c:	86be                	mv	a3,a5
80012b4e:	854a                	mv	a0,s2
80012b50:	85ce                	mv	a1,s3
80012b52:	249d                	jal	80012db8 <__adddf3>
80012b54:	872a                	mv	a4,a0
80012b56:	87ae                	mv	a5,a1
80012b58:	863a                	mv	a2,a4
80012b5a:	86be                	mv	a3,a5
80012b5c:	8522                	mv	a0,s0
80012b5e:	85a6                	mv	a1,s1
80012b60:	23c5                	jal	80013140 <__muldf3>
80012b62:	872a                	mv	a4,a0
80012b64:	87ae                	mv	a5,a1
80012b66:	853a                	mv	a0,a4
80012b68:	85be                	mv	a1,a5
80012b6a:	800037b7          	lui	a5,0x80003
80012b6e:	0987a603          	lw	a2,152(a5) # 80003098 <.LC2>
80012b72:	09c7a683          	lw	a3,156(a5)
80012b76:	2489                	jal	80012db8 <__adddf3>
80012b78:	872a                	mv	a4,a0
80012b7a:	87ae                	mv	a5,a1
80012b7c:	853a                	mv	a0,a4
80012b7e:	85be                	mv	a1,a5
80012b80:	eecfd0ef          	jal	8001026c <__fixunsdfsi>
80012b84:	87aa                	mv	a5,a0
80012b86:	d63e                	sw	a5,44(sp)

80012b88 <.L84>:
    }
    return freq;
80012b88:	57b2                	lw	a5,44(sp)

80012b8a <.L81>:
}
80012b8a:	853e                	mv	a0,a5
80012b8c:	40b6                	lw	ra,76(sp)
80012b8e:	4426                	lw	s0,72(sp)
80012b90:	4496                	lw	s1,68(sp)
80012b92:	4906                	lw	s2,64(sp)
80012b94:	59f2                	lw	s3,60(sp)
80012b96:	6161                	add	sp,sp,80
80012b98:	8082                	ret

Disassembly of section .text.pcfg_dcdc_set_voltage:

80012b9a <pcfg_dcdc_set_voltage>:

    return PCFG_DCDC_CURRENT_LEVEL_GET(ptr->DCDC_CURRENT) * PCFG_CURRENT_MEASUREMENT_STEP;
}

hpm_stat_t pcfg_dcdc_set_voltage(PCFG_Type *ptr, uint16_t mv)
{
80012b9a:	1101                	add	sp,sp,-32
80012b9c:	c62a                	sw	a0,12(sp)
80012b9e:	87ae                	mv	a5,a1
80012ba0:	00f11523          	sh	a5,10(sp)
    hpm_stat_t stat = status_success;
80012ba4:	ce02                	sw	zero,28(sp)
    if ((mv < PCFG_SOC_DCDC_MIN_VOLTAGE_IN_MV) || (mv > PCFG_SOC_DCDC_MAX_VOLTAGE_IN_MV)) {
80012ba6:	00a15703          	lhu	a4,10(sp)
80012baa:	25700793          	li	a5,599
80012bae:	00e7f863          	bgeu	a5,a4,80012bbe <.L26>
80012bb2:	00a15703          	lhu	a4,10(sp)
80012bb6:	55f00793          	li	a5,1375
80012bba:	00e7f463          	bgeu	a5,a4,80012bc2 <.L27>

80012bbe <.L26>:
        return status_invalid_argument;
80012bbe:	4789                	li	a5,2
80012bc0:	a831                	j	80012bdc <.L28>

80012bc2 <.L27>:
    }
    ptr->DCDC_MODE = (ptr->DCDC_MODE & ~PCFG_DCDC_MODE_VOLT_MASK) | PCFG_DCDC_MODE_VOLT_SET(mv);
80012bc2:	47b2                	lw	a5,12(sp)
80012bc4:	4b98                	lw	a4,16(a5)
80012bc6:	77fd                	lui	a5,0xfffff
80012bc8:	8f7d                	and	a4,a4,a5
80012bca:	00a15683          	lhu	a3,10(sp)
80012bce:	6785                	lui	a5,0x1
80012bd0:	17fd                	add	a5,a5,-1 # fff <__NOR_CFG_OPTION_segment_size__+0x3ff>
80012bd2:	8ff5                	and	a5,a5,a3
80012bd4:	8f5d                	or	a4,a4,a5
80012bd6:	47b2                	lw	a5,12(sp)
80012bd8:	cb98                	sw	a4,16(a5)
    return stat;
80012bda:	47f2                	lw	a5,28(sp)

80012bdc <.L28>:
}
80012bdc:	853e                	mv	a0,a5
80012bde:	6105                	add	sp,sp,32
80012be0:	8082                	ret

Disassembly of section .text.console_init:

80012be2 <console_init>:
#include "hpm_uart_drv.h"

static UART_Type* g_console_uart = NULL;

hpm_stat_t console_init(console_config_t *cfg)
{
80012be2:	7139                	add	sp,sp,-64
80012be4:	de06                	sw	ra,60(sp)
80012be6:	c62a                	sw	a0,12(sp)
    hpm_stat_t stat = status_fail;
80012be8:	4785                	li	a5,1
80012bea:	d63e                	sw	a5,44(sp)

    if (cfg->type == CONSOLE_TYPE_UART) {
80012bec:	47b2                	lw	a5,12(sp)
80012bee:	439c                	lw	a5,0(a5)
80012bf0:	e7a1                	bnez	a5,80012c38 <.L2>

80012bf2 <.LBB2>:
        uart_config_t config = {0};
80012bf2:	cc02                	sw	zero,24(sp)
80012bf4:	ce02                	sw	zero,28(sp)
80012bf6:	d002                	sw	zero,32(sp)
80012bf8:	d202                	sw	zero,36(sp)
80012bfa:	d402                	sw	zero,40(sp)
        uart_default_config((UART_Type *)cfg->base, &config);
80012bfc:	47b2                	lw	a5,12(sp)
80012bfe:	43dc                	lw	a5,4(a5)
80012c00:	873e                	mv	a4,a5
80012c02:	083c                	add	a5,sp,24
80012c04:	85be                	mv	a1,a5
80012c06:	853a                	mv	a0,a4
80012c08:	97ffc0ef          	jal	8000f586 <uart_default_config>
        config.src_freq_in_hz = cfg->src_freq_in_hz;
80012c0c:	47b2                	lw	a5,12(sp)
80012c0e:	479c                	lw	a5,8(a5)
80012c10:	cc3e                	sw	a5,24(sp)
        config.baudrate = cfg->baudrate;
80012c12:	47b2                	lw	a5,12(sp)
80012c14:	47dc                	lw	a5,12(a5)
80012c16:	ce3e                	sw	a5,28(sp)
        stat = uart_init((UART_Type *)cfg->base, &config);
80012c18:	47b2                	lw	a5,12(sp)
80012c1a:	43dc                	lw	a5,4(a5)
80012c1c:	873e                	mv	a4,a5
80012c1e:	083c                	add	a5,sp,24
80012c20:	85be                	mv	a1,a5
80012c22:	853a                	mv	a0,a4
80012c24:	b28ff0ef          	jal	80011f4c <uart_init>
80012c28:	d62a                	sw	a0,44(sp)
        if (status_success == stat) {
80012c2a:	57b2                	lw	a5,44(sp)
80012c2c:	e791                	bnez	a5,80012c38 <.L2>
            g_console_uart = (UART_Type *)cfg->base;
80012c2e:	47b2                	lw	a5,12(sp)
80012c30:	43dc                	lw	a5,4(a5)
80012c32:	873e                	mv	a4,a5
80012c34:	82e22a23          	sw	a4,-1996(tp) # fffff834 <__APB_SRAM_segment_end__+0xbf0d834>

80012c38 <.L2>:
        }
    }

    return stat;
80012c38:	57b2                	lw	a5,44(sp)
}
80012c3a:	853e                	mv	a0,a5
80012c3c:	50f2                	lw	ra,60(sp)
80012c3e:	6121                	add	sp,sp,64
80012c40:	8082                	ret

Disassembly of section .text.__SEGGER_RTL_X_file_write:

80012c42 <__SEGGER_RTL_X_file_write>:
__attribute__((used)) FILE *stdin  = &__SEGGER_RTL_stdin_file;  /* NOTE: Provide implementation of stdin for RTL. */
__attribute__((used)) FILE *stdout = &__SEGGER_RTL_stdout_file; /* NOTE: Provide implementation of stdout for RTL. */
__attribute__((used)) FILE *stderr = &__SEGGER_RTL_stderr_file; /* NOTE: Provide implementation of stderr for RTL. */

__attribute__((used)) int __SEGGER_RTL_X_file_write(__SEGGER_RTL_FILE *file, const char *data, unsigned int size)
{
80012c42:	7179                	add	sp,sp,-48
80012c44:	d606                	sw	ra,44(sp)
80012c46:	c62a                	sw	a0,12(sp)
80012c48:	c42e                	sw	a1,8(sp)
80012c4a:	c232                	sw	a2,4(sp)
    unsigned int count;
    (void)file;
    for (count = 0; count < size; count++) {
80012c4c:	ce02                	sw	zero,28(sp)
80012c4e:	a099                	j	80012c94 <.L13>

80012c50 <.L17>:
        if (data[count] == '\n') {
80012c50:	4722                	lw	a4,8(sp)
80012c52:	47f2                	lw	a5,28(sp)
80012c54:	97ba                	add	a5,a5,a4
80012c56:	0007c703          	lbu	a4,0(a5)
80012c5a:	47a9                	li	a5,10
80012c5c:	00f71b63          	bne	a4,a5,80012c72 <.L20>
            while (status_success != uart_send_byte(g_console_uart, '\r')) {
80012c60:	0001                	nop

80012c62 <.L15>:
80012c62:	83422783          	lw	a5,-1996(tp) # fffff834 <__APB_SRAM_segment_end__+0xbf0d834>
80012c66:	45b5                	li	a1,13
80012c68:	853e                	mv	a0,a5
80012c6a:	973fc0ef          	jal	8000f5dc <uart_send_byte>
80012c6e:	87aa                	mv	a5,a0
80012c70:	fbed                	bnez	a5,80012c62 <.L15>

80012c72 <.L20>:
            }
        }
        while (status_success != uart_send_byte(g_console_uart, data[count])) {
80012c72:	0001                	nop

80012c74 <.L16>:
80012c74:	83422683          	lw	a3,-1996(tp) # fffff834 <__APB_SRAM_segment_end__+0xbf0d834>
80012c78:	4722                	lw	a4,8(sp)
80012c7a:	47f2                	lw	a5,28(sp)
80012c7c:	97ba                	add	a5,a5,a4
80012c7e:	0007c783          	lbu	a5,0(a5)
80012c82:	85be                	mv	a1,a5
80012c84:	8536                	mv	a0,a3
80012c86:	957fc0ef          	jal	8000f5dc <uart_send_byte>
80012c8a:	87aa                	mv	a5,a0
80012c8c:	f7e5                	bnez	a5,80012c74 <.L16>
    for (count = 0; count < size; count++) {
80012c8e:	47f2                	lw	a5,28(sp)
80012c90:	0785                	add	a5,a5,1
80012c92:	ce3e                	sw	a5,28(sp)

80012c94 <.L13>:
80012c94:	4772                	lw	a4,28(sp)
80012c96:	4792                	lw	a5,4(sp)
80012c98:	faf76ce3          	bltu	a4,a5,80012c50 <.L17>
        }
    }
    while (status_success != uart_flush(g_console_uart)) {
80012c9c:	0001                	nop

80012c9e <.L18>:
80012c9e:	83422783          	lw	a5,-1996(tp) # fffff834 <__APB_SRAM_segment_end__+0xbf0d834>
80012ca2:	853e                	mv	a0,a5
80012ca4:	c24ff0ef          	jal	800120c8 <uart_flush>
80012ca8:	87aa                	mv	a5,a0
80012caa:	fbf5                	bnez	a5,80012c9e <.L18>
    }
    return count;
80012cac:	47f2                	lw	a5,28(sp)

}
80012cae:	853e                	mv	a0,a5
80012cb0:	50b2                	lw	ra,44(sp)
80012cb2:	6145                	add	sp,sp,48
80012cb4:	8082                	ret

Disassembly of section .text.__SEGGER_RTL_X_file_stat:

80012cb6 <__SEGGER_RTL_X_file_stat>:
    }
    return 1;
}

__attribute__((used)) int __SEGGER_RTL_X_file_stat(__SEGGER_RTL_FILE *stream)
{
80012cb6:	1141                	add	sp,sp,-16
80012cb8:	c62a                	sw	a0,12(sp)
    (void) stream;
    return 0;
80012cba:	4781                	li	a5,0
}
80012cbc:	853e                	mv	a0,a5
80012cbe:	0141                	add	sp,sp,16
80012cc0:	8082                	ret

Disassembly of section .text.__SEGGER_RTL_X_file_bufsize:

80012cc2 <__SEGGER_RTL_X_file_bufsize>:

__attribute__((used)) int __SEGGER_RTL_X_file_bufsize(__SEGGER_RTL_FILE *stream)
{
80012cc2:	1141                	add	sp,sp,-16
80012cc4:	c62a                	sw	a0,12(sp)
    (void) stream;
    return 1;
80012cc6:	4785                	li	a5,1
}
80012cc8:	853e                	mv	a0,a5
80012cca:	0141                	add	sp,sp,16
80012ccc:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_puts_no_nl:

80012cce <__SEGGER_RTL_puts_no_nl>:
80012cce:	1101                	add	sp,sp,-32
80012cd0:	cc22                	sw	s0,24(sp)
80012cd2:	84822403          	lw	s0,-1976(tp) # fffff848 <__APB_SRAM_segment_end__+0xbf0d848>
80012cd6:	ce06                	sw	ra,28(sp)
80012cd8:	c62a                	sw	a0,12(sp)
80012cda:	30b000ef          	jal	800137e4 <strlen>
80012cde:	862a                	mv	a2,a0
80012ce0:	8522                	mv	a0,s0
80012ce2:	4462                	lw	s0,24(sp)
80012ce4:	45b2                	lw	a1,12(sp)
80012ce6:	40f2                	lw	ra,28(sp)
80012ce8:	6105                	add	sp,sp,32
80012cea:	bfa1                	j	80012c42 <__SEGGER_RTL_X_file_write>

Disassembly of section .text.libc.signal:

80012cec <signal>:
80012cec:	4795                	li	a5,5
80012cee:	02a7e263          	bltu	a5,a0,80012d12 <.L18>
80012cf2:	81420693          	add	a3,tp,-2028 # fffff814 <__APB_SRAM_segment_end__+0xbf0d814>
80012cf6:	00251793          	sll	a5,a0,0x2
80012cfa:	96be                	add	a3,a3,a5
80012cfc:	4288                	lw	a0,0(a3)
80012cfe:	81420713          	add	a4,tp,-2028 # fffff814 <__APB_SRAM_segment_end__+0xbf0d814>
80012d02:	e509                	bnez	a0,80012d0c <.L17>
80012d04:	8000e537          	lui	a0,0x8000e
80012d08:	03650513          	add	a0,a0,54 # 8000e036 <__SEGGER_RTL_SIGNAL_SIG_DFL>

80012d0c <.L17>:
80012d0c:	973e                	add	a4,a4,a5
80012d0e:	c30c                	sw	a1,0(a4)
80012d10:	8082                	ret

80012d12 <.L18>:
80012d12:	8000f537          	lui	a0,0x8000f
80012d16:	a7250513          	add	a0,a0,-1422 # 8000ea72 <__SEGGER_RTL_SIGNAL_SIG_ERR>
80012d1a:	8082                	ret

Disassembly of section .text.libc.raise:

80012d1c <raise>:
80012d1c:	1141                	add	sp,sp,-16
80012d1e:	c04a                	sw	s2,0(sp)
80012d20:	8000e937          	lui	s2,0x8000e
80012d24:	6a690593          	add	a1,s2,1702 # 8000e6a6 <__SEGGER_RTL_SIGNAL_SIG_IGN>
80012d28:	c226                	sw	s1,4(sp)
80012d2a:	c606                	sw	ra,12(sp)
80012d2c:	c422                	sw	s0,8(sp)
80012d2e:	84aa                	mv	s1,a0
80012d30:	3f75                	jal	80012cec <signal>
80012d32:	8000f7b7          	lui	a5,0x8000f
80012d36:	a7278793          	add	a5,a5,-1422 # 8000ea72 <__SEGGER_RTL_SIGNAL_SIG_ERR>
80012d3a:	02f50d63          	beq	a0,a5,80012d74 <.L24>
80012d3e:	6a690913          	add	s2,s2,1702
80012d42:	842a                	mv	s0,a0
80012d44:	03250163          	beq	a0,s2,80012d66 <.L22>
80012d48:	8000e5b7          	lui	a1,0x8000e
80012d4c:	03658793          	add	a5,a1,54 # 8000e036 <__SEGGER_RTL_SIGNAL_SIG_DFL>
80012d50:	00f51563          	bne	a0,a5,80012d5a <.L23>
80012d54:	4505                	li	a0,1
80012d56:	b26f00ef          	jal	8000307c <exit>

80012d5a <.L23>:
80012d5a:	03658593          	add	a1,a1,54
80012d5e:	8526                	mv	a0,s1
80012d60:	3771                	jal	80012cec <signal>
80012d62:	8526                	mv	a0,s1
80012d64:	9402                	jalr	s0

80012d66 <.L22>:
80012d66:	4501                	li	a0,0

80012d68 <.L20>:
80012d68:	40b2                	lw	ra,12(sp)
80012d6a:	4422                	lw	s0,8(sp)
80012d6c:	4492                	lw	s1,4(sp)
80012d6e:	4902                	lw	s2,0(sp)
80012d70:	0141                	add	sp,sp,16
80012d72:	8082                	ret

80012d74 <.L24>:
80012d74:	557d                	li	a0,-1
80012d76:	bfcd                	j	80012d68 <.L20>

Disassembly of section .text.libc.abort:

80012d78 <abort>:
80012d78:	1141                	add	sp,sp,-16
80012d7a:	c606                	sw	ra,12(sp)

80012d7c <.L27>:
80012d7c:	4501                	li	a0,0
80012d7e:	3f79                	jal	80012d1c <raise>
80012d80:	bff5                	j	80012d7c <.L27>

Disassembly of section .text.libc.__SEGGER_RTL_X_assert:

80012d82 <__SEGGER_RTL_X_assert>:
80012d82:	1101                	add	sp,sp,-32
80012d84:	cc22                	sw	s0,24(sp)
80012d86:	ca26                	sw	s1,20(sp)
80012d88:	842a                	mv	s0,a0
80012d8a:	84ae                	mv	s1,a1
80012d8c:	8532                	mv	a0,a2
80012d8e:	858a                	mv	a1,sp
80012d90:	4629                	li	a2,10
80012d92:	ce06                	sw	ra,28(sp)
80012d94:	9e0fd0ef          	jal	8000ff74 <itoa>
80012d98:	8526                	mv	a0,s1
80012d9a:	3f15                	jal	80012cce <__SEGGER_RTL_puts_no_nl>
80012d9c:	68418513          	add	a0,gp,1668 # 8000e554 <.LC0>
80012da0:	373d                	jal	80012cce <__SEGGER_RTL_puts_no_nl>
80012da2:	850a                	mv	a0,sp
80012da4:	372d                	jal	80012cce <__SEGGER_RTL_puts_no_nl>
80012da6:	68818513          	add	a0,gp,1672 # 8000e558 <.LC1>
80012daa:	3715                	jal	80012cce <__SEGGER_RTL_puts_no_nl>
80012dac:	8522                	mv	a0,s0
80012dae:	3705                	jal	80012cce <__SEGGER_RTL_puts_no_nl>
80012db0:	6a018513          	add	a0,gp,1696 # 8000e570 <.LC2>
80012db4:	3f29                	jal	80012cce <__SEGGER_RTL_puts_no_nl>
80012db6:	37c9                	jal	80012d78 <abort>

Disassembly of section .text.libc.__adddf3:

80012db8 <__adddf3>:
80012db8:	800007b7          	lui	a5,0x80000
80012dbc:	00d5c8b3          	xor	a7,a1,a3
80012dc0:	1008c263          	bltz	a7,80012ec4 <.L__adddf3_subtract>
80012dc4:	00b6e863          	bltu	a3,a1,80012dd4 <.L__adddf3_add_already_ordered>
80012dc8:	8d31                	xor	a0,a0,a2
80012dca:	8e29                	xor	a2,a2,a0
80012dcc:	8d31                	xor	a0,a0,a2
80012dce:	8db5                	xor	a1,a1,a3
80012dd0:	8ead                	xor	a3,a3,a1
80012dd2:	8db5                	xor	a1,a1,a3

80012dd4 <.L__adddf3_add_already_ordered>:
80012dd4:	00159813          	sll	a6,a1,0x1
80012dd8:	01585813          	srl	a6,a6,0x15
80012ddc:	00169893          	sll	a7,a3,0x1
80012de0:	0158d893          	srl	a7,a7,0x15
80012de4:	0c088063          	beqz	a7,80012ea4 <.L__adddf3_add_zero>
80012de8:	00180713          	add	a4,a6,1
80012dec:	0756                	sll	a4,a4,0x15
80012dee:	c759                	beqz	a4,80012e7c <.L__adddf3_done>
80012df0:	41180733          	sub	a4,a6,a7
80012df4:	03500293          	li	t0,53
80012df8:	08e2e263          	bltu	t0,a4,80012e7c <.L__adddf3_done>
80012dfc:	0145d813          	srl	a6,a1,0x14
80012e00:	06ae                	sll	a3,a3,0xb
80012e02:	8edd                	or	a3,a3,a5
80012e04:	82ad                	srl	a3,a3,0xb
80012e06:	05ae                	sll	a1,a1,0xb
80012e08:	8ddd                	or	a1,a1,a5
80012e0a:	85ad                	sra	a1,a1,0xb
80012e0c:	02000293          	li	t0,32
80012e10:	06577763          	bgeu	a4,t0,80012e7e <.L__adddf3_add_shifted_word>
80012e14:	4881                	li	a7,0
80012e16:	cf01                	beqz	a4,80012e2e <.L__adddf3_add_no_shift>
80012e18:	40e002b3          	neg	t0,a4
80012e1c:	005618b3          	sll	a7,a2,t0
80012e20:	00e65633          	srl	a2,a2,a4
80012e24:	005692b3          	sll	t0,a3,t0
80012e28:	9616                	add	a2,a2,t0
80012e2a:	00e6d6b3          	srl	a3,a3,a4

80012e2e <.L__adddf3_add_no_shift>:
80012e2e:	9532                	add	a0,a0,a2
80012e30:	00c532b3          	sltu	t0,a0,a2
80012e34:	95b6                	add	a1,a1,a3
80012e36:	00d5b333          	sltu	t1,a1,a3
80012e3a:	9596                	add	a1,a1,t0
80012e3c:	00031463          	bnez	t1,80012e44 <.L__adddf3_normalization_required>
80012e40:	0255f163          	bgeu	a1,t0,80012e62 <.L__adddf3_already_normalized>

80012e44 <.L__adddf3_normalization_required>:
80012e44:	00280613          	add	a2,a6,2
80012e48:	0656                	sll	a2,a2,0x15
80012e4a:	c235                	beqz	a2,80012eae <.L__adddf3_inf>
80012e4c:	01f51613          	sll	a2,a0,0x1f
80012e50:	011032b3          	snez	t0,a7
80012e54:	005608b3          	add	a7,a2,t0
80012e58:	8105                	srl	a0,a0,0x1
80012e5a:	01f59693          	sll	a3,a1,0x1f
80012e5e:	8d55                	or	a0,a0,a3
80012e60:	8185                	srl	a1,a1,0x1

80012e62 <.L__adddf3_already_normalized>:
80012e62:	0805                	add	a6,a6,1
80012e64:	0852                	sll	a6,a6,0x14

80012e66 <.L__adddf3_perform_rounding>:
80012e66:	0008da63          	bgez	a7,80012e7a <.L__adddf3_add_no_tie>
80012e6a:	0505                	add	a0,a0,1
80012e6c:	00153293          	seqz	t0,a0
80012e70:	9596                	add	a1,a1,t0
80012e72:	0886                	sll	a7,a7,0x1
80012e74:	00089363          	bnez	a7,80012e7a <.L__adddf3_add_no_tie>
80012e78:	9979                	and	a0,a0,-2

80012e7a <.L__adddf3_add_no_tie>:
80012e7a:	95c2                	add	a1,a1,a6

80012e7c <.L__adddf3_done>:
80012e7c:	8082                	ret

80012e7e <.L__adddf3_add_shifted_word>:
80012e7e:	88b2                	mv	a7,a2
80012e80:	1701                	add	a4,a4,-32
80012e82:	cb11                	beqz	a4,80012e96 <.L__adddf3_already_aligned>
80012e84:	40e008b3          	neg	a7,a4
80012e88:	011698b3          	sll	a7,a3,a7
80012e8c:	00e6d6b3          	srl	a3,a3,a4
80012e90:	00c03733          	snez	a4,a2
80012e94:	98ba                	add	a7,a7,a4

80012e96 <.L__adddf3_already_aligned>:
80012e96:	9536                	add	a0,a0,a3
80012e98:	00d532b3          	sltu	t0,a0,a3
80012e9c:	9596                	add	a1,a1,t0
80012e9e:	fc55f2e3          	bgeu	a1,t0,80012e62 <.L__adddf3_already_normalized>
80012ea2:	b74d                	j	80012e44 <.L__adddf3_normalization_required>

80012ea4 <.L__adddf3_add_zero>:
80012ea4:	fc081ce3          	bnez	a6,80012e7c <.L__adddf3_done>
80012ea8:	8dfd                	and	a1,a1,a5
80012eaa:	4501                	li	a0,0
80012eac:	bfc1                	j	80012e7c <.L__adddf3_done>

80012eae <.L__adddf3_inf>:
80012eae:	0805                	add	a6,a6,1
80012eb0:	01481593          	sll	a1,a6,0x14
80012eb4:	4501                	li	a0,0
80012eb6:	b7d9                	j	80012e7c <.L__adddf3_done>

80012eb8 <.L__adddf3_sub_inf_nan>:
80012eb8:	fce892e3          	bne	a7,a4,80012e7c <.L__adddf3_done>
80012ebc:	7ff805b7          	lui	a1,0x7ff80
80012ec0:	4501                	li	a0,0
80012ec2:	bf6d                	j	80012e7c <.L__adddf3_done>

80012ec4 <.L__adddf3_subtract>:
80012ec4:	8ebd                	xor	a3,a3,a5
80012ec6:	00b6ed63          	bltu	a3,a1,80012ee0 <.L__adddf3_sub_already_ordered>
80012eca:	00b69463          	bne	a3,a1,80012ed2 <.L__adddf3_sub_must_exchange>
80012ece:	00a66963          	bltu	a2,a0,80012ee0 <.L__adddf3_sub_already_ordered>

80012ed2 <.L__adddf3_sub_must_exchange>:
80012ed2:	8ebd                	xor	a3,a3,a5
80012ed4:	8d31                	xor	a0,a0,a2
80012ed6:	8e29                	xor	a2,a2,a0
80012ed8:	8d31                	xor	a0,a0,a2
80012eda:	8db5                	xor	a1,a1,a3
80012edc:	8ead                	xor	a3,a3,a1
80012ede:	8db5                	xor	a1,a1,a3

80012ee0 <.L__adddf3_sub_already_ordered>:
80012ee0:	00b58833          	add	a6,a1,a1
80012ee4:	00d688b3          	add	a7,a3,a3
80012ee8:	ffe00737          	lui	a4,0xffe00
80012eec:	fce876e3          	bgeu	a6,a4,80012eb8 <.L__adddf3_sub_inf_nan>
80012ef0:	01585813          	srl	a6,a6,0x15
80012ef4:	0158d893          	srl	a7,a7,0x15
80012ef8:	0a088f63          	beqz	a7,80012fb6 <.L__adddf3_subtracting_zero>
80012efc:	41180733          	sub	a4,a6,a7
80012f00:	03600293          	li	t0,54
80012f04:	f6e2ece3          	bltu	t0,a4,80012e7c <.L__adddf3_done>
80012f08:	83c2                	mv	t2,a6
80012f0a:	0145d813          	srl	a6,a1,0x14
80012f0e:	06ae                	sll	a3,a3,0xb
80012f10:	8edd                	or	a3,a3,a5
80012f12:	82ad                	srl	a3,a3,0xb
80012f14:	05ae                	sll	a1,a1,0xb
80012f16:	8ddd                	or	a1,a1,a5
80012f18:	81ad                	srl	a1,a1,0xb
80012f1a:	4285                	li	t0,1
80012f1c:	0ae2ef63          	bltu	t0,a4,80012fda <.L__adddf3_sub_align_far>
80012f20:	00571a63          	bne	a4,t0,80012f34 <.L__adddf3_sub_already_aligned>
80012f24:	01f61713          	sll	a4,a2,0x1f
80012f28:	8205                	srl	a2,a2,0x1
80012f2a:	01f69893          	sll	a7,a3,0x1f
80012f2e:	01166633          	or	a2,a2,a7
80012f32:	8285                	srl	a3,a3,0x1

80012f34 <.L__adddf3_sub_already_aligned>:
80012f34:	82aa                	mv	t0,a0
80012f36:	8d11                	sub	a0,a0,a2
80012f38:	00a2b2b3          	sltu	t0,t0,a0
80012f3c:	8d95                	sub	a1,a1,a3
80012f3e:	405585b3          	sub	a1,a1,t0
80012f42:	c711                	beqz	a4,80012f4e <.L__adddf3_sub_single_done>
80012f44:	00153293          	seqz	t0,a0
80012f48:	157d                	add	a0,a0,-1
80012f4a:	405585b3          	sub	a1,a1,t0

80012f4e <.L__adddf3_sub_single_done>:
80012f4e:	c9ad                	beqz	a1,80012fc0 <.L__adddf3_high_word_cancelled>
80012f50:	00b59293          	sll	t0,a1,0xb
80012f54:	1202ca63          	bltz	t0,80013088 <.L__adddf3_sub_normalized>

80012f58 <.L__adddf3_first_normalization_step>:
80012f58:	000522b3          	sltz	t0,a0
80012f5c:	952a                	add	a0,a0,a0
80012f5e:	95ae                	add	a1,a1,a1
80012f60:	9596                	add	a1,a1,t0
80012f62:	837d                	srl	a4,a4,0x1f
80012f64:	953a                	add	a0,a0,a4
80012f66:	4705                	li	a4,1

80012f68 <.L__adddf3_try_shift_4>:
80012f68:	0115d293          	srl	t0,a1,0x11
80012f6c:	00029963          	bnez	t0,80012f7e <.L__adddf3_cant_shift_4>
80012f70:	0711                	add	a4,a4,4 # ffe00004 <__APB_SRAM_segment_end__+0xbd0e004>
80012f72:	0592                	sll	a1,a1,0x4
80012f74:	01c55293          	srl	t0,a0,0x1c
80012f78:	0512                	sll	a0,a0,0x4
80012f7a:	9596                	add	a1,a1,t0
80012f7c:	b7f5                	j	80012f68 <.L__adddf3_try_shift_4>

80012f7e <.L__adddf3_cant_shift_4>:
80012f7e:	00b59293          	sll	t0,a1,0xb
80012f82:	0002cc63          	bltz	t0,80012f9a <.L__adddf3_normalized>

80012f86 <.L__adddf3_normalize>:
80012f86:	0705                	add	a4,a4,1
80012f88:	000522b3          	sltz	t0,a0
80012f8c:	952a                	add	a0,a0,a0
80012f8e:	95ae                	add	a1,a1,a1
80012f90:	9596                	add	a1,a1,t0

80012f92 <.L__adddf3_pre_normalize>:
80012f92:	00b59293          	sll	t0,a1,0xb
80012f96:	fe02d8e3          	bgez	t0,80012f86 <.L__adddf3_normalize>

80012f9a <.L__adddf3_normalized>:
80012f9a:	861e                	mv	a2,t2
80012f9c:	00c77863          	bgeu	a4,a2,80012fac <.L__adddf3_signed_zero>
80012fa0:	40e80833          	sub	a6,a6,a4
80012fa4:	187d                	add	a6,a6,-1
80012fa6:	0852                	sll	a6,a6,0x14
80012fa8:	95c2                	add	a1,a1,a6
80012faa:	bdc9                	j	80012e7c <.L__adddf3_done>

80012fac <.L__adddf3_signed_zero>:
80012fac:	00b85593          	srl	a1,a6,0xb
80012fb0:	05fe                	sll	a1,a1,0x1f
80012fb2:	4501                	li	a0,0
80012fb4:	b5e1                	j	80012e7c <.L__adddf3_done>

80012fb6 <.L__adddf3_subtracting_zero>:
80012fb6:	ec0813e3          	bnez	a6,80012e7c <.L__adddf3_done>
80012fba:	4501                	li	a0,0
80012fbc:	4581                	li	a1,0
80012fbe:	bd7d                	j	80012e7c <.L__adddf3_done>

80012fc0 <.L__adddf3_high_word_cancelled>:
80012fc0:	00e56633          	or	a2,a0,a4
80012fc4:	ea060ce3          	beqz	a2,80012e7c <.L__adddf3_done>
80012fc8:	001008b7          	lui	a7,0x100
80012fcc:	f91576e3          	bgeu	a0,a7,80012f58 <.L__adddf3_first_normalization_step>
80012fd0:	85aa                	mv	a1,a0
80012fd2:	853a                	mv	a0,a4
80012fd4:	02000713          	li	a4,32
80012fd8:	bf6d                	j	80012f92 <.L__adddf3_pre_normalize>

80012fda <.L__adddf3_sub_align_far>:
80012fda:	02000293          	li	t0,32
80012fde:	04574863          	blt	a4,t0,8001302e <.L__adddf3_aligned_on_top>
80012fe2:	04570263          	beq	a4,t0,80013026 <.L__adddf3_word_aligned_on_top>
80012fe6:	1701                	add	a4,a4,-32
80012fe8:	40e002b3          	neg	t0,a4
80012fec:	00e65333          	srl	t1,a2,a4
80012ff0:	005618b3          	sll	a7,a2,t0
80012ff4:	00569633          	sll	a2,a3,t0
80012ff8:	961a                	add	a2,a2,t1
80012ffa:	00e6d6b3          	srl	a3,a3,a4
80012ffe:	011038b3          	snez	a7,a7
80013002:	00c8e8b3          	or	a7,a7,a2
80013006:	4601                	li	a2,0
80013008:	82aa                	mv	t0,a0
8001300a:	8d15                	sub	a0,a0,a3
8001300c:	00a2b2b3          	sltu	t0,t0,a0
80013010:	405585b3          	sub	a1,a1,t0
80013014:	41100733          	neg	a4,a7
80013018:	c729                	beqz	a4,80013062 <.L__adddf3_sub_normalize>
8001301a:	00153293          	seqz	t0,a0
8001301e:	157d                	add	a0,a0,-1
80013020:	405585b3          	sub	a1,a1,t0
80013024:	a83d                	j	80013062 <.L__adddf3_sub_normalize>

80013026 <.L__adddf3_word_aligned_on_top>:
80013026:	88b2                	mv	a7,a2
80013028:	8636                	mv	a2,a3
8001302a:	4681                	li	a3,0
8001302c:	a821                	j	80013044 <.L__adddf3_aligned_subtract>

8001302e <.L__adddf3_aligned_on_top>:
8001302e:	40e002b3          	neg	t0,a4
80013032:	00e65333          	srl	t1,a2,a4
80013036:	005618b3          	sll	a7,a2,t0
8001303a:	00569633          	sll	a2,a3,t0
8001303e:	961a                	add	a2,a2,t1
80013040:	00e6d6b3          	srl	a3,a3,a4

80013044 <.L__adddf3_aligned_subtract>:
80013044:	82aa                	mv	t0,a0
80013046:	8d11                	sub	a0,a0,a2
80013048:	00a2b2b3          	sltu	t0,t0,a0
8001304c:	8d95                	sub	a1,a1,a3
8001304e:	405585b3          	sub	a1,a1,t0
80013052:	41100733          	neg	a4,a7
80013056:	c711                	beqz	a4,80013062 <.L__adddf3_sub_normalize>
80013058:	00153293          	seqz	t0,a0
8001305c:	157d                	add	a0,a0,-1
8001305e:	405585b3          	sub	a1,a1,t0

80013062 <.L__adddf3_sub_normalize>:
80013062:	00c59893          	sll	a7,a1,0xc
80013066:	00b59293          	sll	t0,a1,0xb
8001306a:	0002cf63          	bltz	t0,80013088 <.L__adddf3_sub_normalized>
8001306e:	187d                	add	a6,a6,-1
80013070:	000522b3          	sltz	t0,a0
80013074:	952a                	add	a0,a0,a0
80013076:	95ae                	add	a1,a1,a1
80013078:	9596                	add	a1,a1,t0
8001307a:	000722b3          	sltz	t0,a4
8001307e:	973a                	add	a4,a4,a4
80013080:	9516                	add	a0,a0,t0
80013082:	005532b3          	sltu	t0,a0,t0
80013086:	9596                	add	a1,a1,t0

80013088 <.L__adddf3_sub_normalized>:
80013088:	187d                	add	a6,a6,-1
8001308a:	0852                	sll	a6,a6,0x14
8001308c:	88ba                	mv	a7,a4
8001308e:	bbe1                	j	80012e66 <.L__adddf3_perform_rounding>

Disassembly of section .text.libc.__mulsf3:

80013090 <__mulsf3>:
80013090:	80000737          	lui	a4,0x80000
80013094:	0ff00293          	li	t0,255
80013098:	00b547b3          	xor	a5,a0,a1
8001309c:	8ff9                	and	a5,a5,a4
8001309e:	00151613          	sll	a2,a0,0x1
800130a2:	8261                	srl	a2,a2,0x18
800130a4:	00159693          	sll	a3,a1,0x1
800130a8:	82e1                	srl	a3,a3,0x18
800130aa:	ce29                	beqz	a2,80013104 <.L__mulsf3_lhs_zero_or_subnormal>
800130ac:	c6bd                	beqz	a3,8001311a <.L__mulsf3_rhs_zero_or_subnormal>
800130ae:	04560f63          	beq	a2,t0,8001310c <.L__mulsf3_lhs_inf_or_nan>
800130b2:	06568963          	beq	a3,t0,80013124 <.L__mulsf3_rhs_inf_or_nan>
800130b6:	9636                	add	a2,a2,a3
800130b8:	0522                	sll	a0,a0,0x8
800130ba:	8d59                	or	a0,a0,a4
800130bc:	05a2                	sll	a1,a1,0x8
800130be:	8dd9                	or	a1,a1,a4
800130c0:	02b506b3          	mul	a3,a0,a1
800130c4:	02b53533          	mulhu	a0,a0,a1
800130c8:	00d036b3          	snez	a3,a3
800130cc:	8d55                	or	a0,a0,a3
800130ce:	00054463          	bltz	a0,800130d6 <.L__mulsf3_normalized>
800130d2:	0506                	sll	a0,a0,0x1
800130d4:	167d                	add	a2,a2,-1

800130d6 <.L__mulsf3_normalized>:
800130d6:	f8160613          	add	a2,a2,-127
800130da:	04064863          	bltz	a2,8001312a <.L__mulsf3_zero_or_underflow>
800130de:	12fd                	add	t0,t0,-1 # ffffffff <__APB_SRAM_segment_end__+0xbf0dfff>
800130e0:	00565f63          	bge	a2,t0,800130fe <.L__mulsf3_inf>
800130e4:	01851693          	sll	a3,a0,0x18
800130e8:	8121                	srl	a0,a0,0x8
800130ea:	065e                	sll	a2,a2,0x17
800130ec:	9532                	add	a0,a0,a2
800130ee:	0006d663          	bgez	a3,800130fa <.L__mulsf3_apply_sign>
800130f2:	0505                	add	a0,a0,1
800130f4:	0686                	sll	a3,a3,0x1
800130f6:	e291                	bnez	a3,800130fa <.L__mulsf3_apply_sign>
800130f8:	9979                	and	a0,a0,-2

800130fa <.L__mulsf3_apply_sign>:
800130fa:	8d5d                	or	a0,a0,a5
800130fc:	8082                	ret

800130fe <.L__mulsf3_inf>:
800130fe:	7f800537          	lui	a0,0x7f800
80013102:	bfe5                	j	800130fa <.L__mulsf3_apply_sign>

80013104 <.L__mulsf3_lhs_zero_or_subnormal>:
80013104:	00568d63          	beq	a3,t0,8001311e <.L__mulsf3_nan>

80013108 <.L__mulsf3_signed_zero>:
80013108:	853e                	mv	a0,a5
8001310a:	8082                	ret

8001310c <.L__mulsf3_lhs_inf_or_nan>:
8001310c:	0526                	sll	a0,a0,0x9
8001310e:	e901                	bnez	a0,8001311e <.L__mulsf3_nan>
80013110:	fe5697e3          	bne	a3,t0,800130fe <.L__mulsf3_inf>
80013114:	05a6                	sll	a1,a1,0x9
80013116:	e581                	bnez	a1,8001311e <.L__mulsf3_nan>
80013118:	b7dd                	j	800130fe <.L__mulsf3_inf>

8001311a <.L__mulsf3_rhs_zero_or_subnormal>:
8001311a:	fe5617e3          	bne	a2,t0,80013108 <.L__mulsf3_signed_zero>

8001311e <.L__mulsf3_nan>:
8001311e:	7fc00537          	lui	a0,0x7fc00
80013122:	8082                	ret

80013124 <.L__mulsf3_rhs_inf_or_nan>:
80013124:	05a6                	sll	a1,a1,0x9
80013126:	fde5                	bnez	a1,8001311e <.L__mulsf3_nan>
80013128:	bfd9                	j	800130fe <.L__mulsf3_inf>

8001312a <.L__mulsf3_zero_or_underflow>:
8001312a:	0605                	add	a2,a2,1
8001312c:	fe71                	bnez	a2,80013108 <.L__mulsf3_signed_zero>
8001312e:	8521                	sra	a0,a0,0x8
80013130:	00150293          	add	t0,a0,1 # 7fc00001 <__NONCACHEABLE_RAM_segment_end__+0x3ec00001>
80013134:	0509                	add	a0,a0,2
80013136:	fc0299e3          	bnez	t0,80013108 <.L__mulsf3_signed_zero>
8001313a:	00800537          	lui	a0,0x800
8001313e:	bf75                	j	800130fa <.L__mulsf3_apply_sign>

Disassembly of section .text.libc.__muldf3:

80013140 <__muldf3>:
80013140:	800008b7          	lui	a7,0x80000
80013144:	00d5c833          	xor	a6,a1,a3
80013148:	01187eb3          	and	t4,a6,a7
8001314c:	00b58733          	add	a4,a1,a1
80013150:	00d687b3          	add	a5,a3,a3
80013154:	ffe00837          	lui	a6,0xffe00
80013158:	0d077363          	bgeu	a4,a6,8001321e <.L__muldf3_lhs_nan_or_inf>
8001315c:	0d07ff63          	bgeu	a5,a6,8001323a <.L__muldf3_rhs_nan_or_inf>
80013160:	8355                	srl	a4,a4,0x15
80013162:	c76d                	beqz	a4,8001324c <.L__muldf3_signed_zero>
80013164:	83d5                	srl	a5,a5,0x15
80013166:	c3fd                	beqz	a5,8001324c <.L__muldf3_signed_zero>
80013168:	06ae                	sll	a3,a3,0xb
8001316a:	0116e6b3          	or	a3,a3,a7
8001316e:	82ad                	srl	a3,a3,0xb
80013170:	05ae                	sll	a1,a1,0xb
80013172:	0115e5b3          	or	a1,a1,a7
80013176:	01555813          	srl	a6,a0,0x15
8001317a:	052e                	sll	a0,a0,0xb
8001317c:	010582b3          	add	t0,a1,a6
80013180:	00f70333          	add	t1,a4,a5
80013184:	02c50733          	mul	a4,a0,a2
80013188:	02c537b3          	mulhu	a5,a0,a2
8001318c:	02d50833          	mul	a6,a0,a3
80013190:	02d538b3          	mulhu	a7,a0,a3
80013194:	983e                	add	a6,a6,a5
80013196:	00f837b3          	sltu	a5,a6,a5
8001319a:	98be                	add	a7,a7,a5
8001319c:	02c28533          	mul	a0,t0,a2
800131a0:	02c2b5b3          	mulhu	a1,t0,a2
800131a4:	982a                	add	a6,a6,a0
800131a6:	00a83533          	sltu	a0,a6,a0
800131aa:	98ae                	add	a7,a7,a1
800131ac:	00b8b5b3          	sltu	a1,a7,a1
800131b0:	98aa                	add	a7,a7,a0
800131b2:	00a8b533          	sltu	a0,a7,a0
800131b6:	00b50633          	add	a2,a0,a1
800131ba:	02d28533          	mul	a0,t0,a3
800131be:	02d2b5b3          	mulhu	a1,t0,a3
800131c2:	9546                	add	a0,a0,a7
800131c4:	011538b3          	sltu	a7,a0,a7
800131c8:	95c6                	add	a1,a1,a7
800131ca:	95b2                	add	a1,a1,a2
800131cc:	00e03733          	snez	a4,a4
800131d0:	00e86833          	or	a6,a6,a4
800131d4:	871a                	mv	a4,t1
800131d6:	00b59293          	sll	t0,a1,0xb
800131da:	0002cc63          	bltz	t0,800131f2 <.L__muldf3_normalized>
800131de:	000822b3          	sltz	t0,a6
800131e2:	9842                	add	a6,a6,a6
800131e4:	00052333          	sltz	t1,a0
800131e8:	952a                	add	a0,a0,a0
800131ea:	9516                	add	a0,a0,t0
800131ec:	95ae                	add	a1,a1,a1
800131ee:	959a                	add	a1,a1,t1
800131f0:	177d                	add	a4,a4,-1 # 7fffffff <__NONCACHEABLE_RAM_segment_end__+0x3effffff>

800131f2 <.L__muldf3_normalized>:
800131f2:	3ff00793          	li	a5,1023
800131f6:	8f1d                	sub	a4,a4,a5
800131f8:	04074a63          	bltz	a4,8001324c <.L__muldf3_signed_zero>
800131fc:	0786                	sll	a5,a5,0x1
800131fe:	04f75363          	bge	a4,a5,80013244 <.L__muldf3_inf>
80013202:	0752                	sll	a4,a4,0x14
80013204:	95ba                	add	a1,a1,a4
80013206:	00085a63          	bgez	a6,8001321a <.L__muldf3_apply_sign>
8001320a:	0505                	add	a0,a0,1 # 800001 <_flash_size+0x1>
8001320c:	00153613          	seqz	a2,a0
80013210:	95b2                	add	a1,a1,a2
80013212:	0806                	sll	a6,a6,0x1
80013214:	00081363          	bnez	a6,8001321a <.L__muldf3_apply_sign>
80013218:	9979                	and	a0,a0,-2

8001321a <.L__muldf3_apply_sign>:
8001321a:	95f6                	add	a1,a1,t4
8001321c:	8082                	ret

8001321e <.L__muldf3_lhs_nan_or_inf>:
8001321e:	01071a63          	bne	a4,a6,80013232 <.L__muldf3_nan>
80013222:	e901                	bnez	a0,80013232 <.L__muldf3_nan>
80013224:	00f86763          	bltu	a6,a5,80013232 <.L__muldf3_nan>
80013228:	0107e363          	bltu	a5,a6,8001322e <.L__muldf3_rhs_could_be_zero>
8001322c:	e219                	bnez	a2,80013232 <.L__muldf3_nan>

8001322e <.L__muldf3_rhs_could_be_zero>:
8001322e:	83d5                	srl	a5,a5,0x15
80013230:	eb91                	bnez	a5,80013244 <.L__muldf3_inf>

80013232 <.L__muldf3_nan>:
80013232:	7ff805b7          	lui	a1,0x7ff80

80013236 <.L__muldf3_load_zero_lo>:
80013236:	4501                	li	a0,0
80013238:	8082                	ret

8001323a <.L__muldf3_rhs_nan_or_inf>:
8001323a:	ff079ce3          	bne	a5,a6,80013232 <.L__muldf3_nan>
8001323e:	fa75                	bnez	a2,80013232 <.L__muldf3_nan>
80013240:	8355                	srl	a4,a4,0x15
80013242:	db65                	beqz	a4,80013232 <.L__muldf3_nan>

80013244 <.L__muldf3_inf>:
80013244:	7ff005b7          	lui	a1,0x7ff00
80013248:	4501                	li	a0,0
8001324a:	bfc1                	j	8001321a <.L__muldf3_apply_sign>

8001324c <.L__muldf3_signed_zero>:
8001324c:	85f6                	mv	a1,t4
8001324e:	b7e5                	j	80013236 <.L__muldf3_load_zero_lo>

Disassembly of section .text.libc.__divsf3:

80013250 <__divsf3>:
80013250:	0ff00293          	li	t0,255
80013254:	00151713          	sll	a4,a0,0x1
80013258:	8361                	srl	a4,a4,0x18
8001325a:	00159793          	sll	a5,a1,0x1
8001325e:	83e1                	srl	a5,a5,0x18
80013260:	00b54333          	xor	t1,a0,a1
80013264:	01f35313          	srl	t1,t1,0x1f
80013268:	037e                	sll	t1,t1,0x1f
8001326a:	cf4d                	beqz	a4,80013324 <.L__divsf3_lhs_zero_or_subnormal>
8001326c:	cbe9                	beqz	a5,8001333e <.L__divsf3_rhs_zero_or_subnormal>
8001326e:	0c570363          	beq	a4,t0,80013334 <.L__divsf3_lhs_inf_or_nan>
80013272:	0c578b63          	beq	a5,t0,80013348 <.L__divsf3_rhs_inf_or_nan>
80013276:	8f1d                	sub	a4,a4,a5
80013278:	94818293          	add	t0,gp,-1720 # 8000d818 <__SEGGER_RTL_fdiv_reciprocal_table>
8001327c:	00f5d693          	srl	a3,a1,0xf
80013280:	0fc6f693          	and	a3,a3,252
80013284:	9696                	add	a3,a3,t0
80013286:	429c                	lw	a5,0(a3)
80013288:	4187d613          	sra	a2,a5,0x18
8001328c:	00f59693          	sll	a3,a1,0xf
80013290:	82e1                	srl	a3,a3,0x18
80013292:	0016f293          	and	t0,a3,1
80013296:	8285                	srl	a3,a3,0x1
80013298:	fc068693          	add	a3,a3,-64
8001329c:	9696                	add	a3,a3,t0
8001329e:	02d60633          	mul	a2,a2,a3
800132a2:	07a2                	sll	a5,a5,0x8
800132a4:	83a1                	srl	a5,a5,0x8
800132a6:	963e                	add	a2,a2,a5
800132a8:	05a2                	sll	a1,a1,0x8
800132aa:	81a1                	srl	a1,a1,0x8
800132ac:	008007b7          	lui	a5,0x800
800132b0:	8ddd                	or	a1,a1,a5
800132b2:	02c586b3          	mul	a3,a1,a2
800132b6:	0522                	sll	a0,a0,0x8
800132b8:	8121                	srl	a0,a0,0x8
800132ba:	8d5d                	or	a0,a0,a5
800132bc:	02c697b3          	mulh	a5,a3,a2
800132c0:	00b532b3          	sltu	t0,a0,a1
800132c4:	00551533          	sll	a0,a0,t0
800132c8:	40570733          	sub	a4,a4,t0
800132cc:	01465693          	srl	a3,a2,0x14
800132d0:	8a85                	and	a3,a3,1
800132d2:	0016c693          	xor	a3,a3,1
800132d6:	062e                	sll	a2,a2,0xb
800132d8:	8e1d                	sub	a2,a2,a5
800132da:	8e15                	sub	a2,a2,a3
800132dc:	050a                	sll	a0,a0,0x2
800132de:	02a617b3          	mulh	a5,a2,a0
800132e2:	07e70613          	add	a2,a4,126
800132e6:	055a                	sll	a0,a0,0x16
800132e8:	8d0d                	sub	a0,a0,a1
800132ea:	02b786b3          	mul	a3,a5,a1
800132ee:	0fe00293          	li	t0,254
800132f2:	00567f63          	bgeu	a2,t0,80013310 <.L__divsf3_underflow_or_overflow>
800132f6:	40a68533          	sub	a0,a3,a0
800132fa:	000522b3          	sltz	t0,a0
800132fe:	9796                	add	a5,a5,t0
80013300:	0017f513          	and	a0,a5,1
80013304:	8385                	srl	a5,a5,0x1
80013306:	953e                	add	a0,a0,a5
80013308:	065e                	sll	a2,a2,0x17
8001330a:	9532                	add	a0,a0,a2
8001330c:	951a                	add	a0,a0,t1
8001330e:	8082                	ret

80013310 <.L__divsf3_underflow_or_overflow>:
80013310:	851a                	mv	a0,t1
80013312:	00564563          	blt	a2,t0,8001331c <.L__divsf3_done>
80013316:	7f800337          	lui	t1,0x7f800

8001331a <.L__divsf3_apply_sign>:
8001331a:	951a                	add	a0,a0,t1

8001331c <.L__divsf3_done>:
8001331c:	8082                	ret

8001331e <.L__divsf3_inf>:
8001331e:	7f800537          	lui	a0,0x7f800
80013322:	bfe5                	j	8001331a <.L__divsf3_apply_sign>

80013324 <.L__divsf3_lhs_zero_or_subnormal>:
80013324:	c789                	beqz	a5,8001332e <.L__divsf3_nan>
80013326:	02579363          	bne	a5,t0,8001334c <.L__divsf3_signed_zero>
8001332a:	05a6                	sll	a1,a1,0x9
8001332c:	c185                	beqz	a1,8001334c <.L__divsf3_signed_zero>

8001332e <.L__divsf3_nan>:
8001332e:	7fc00537          	lui	a0,0x7fc00
80013332:	8082                	ret

80013334 <.L__divsf3_lhs_inf_or_nan>:
80013334:	0526                	sll	a0,a0,0x9
80013336:	fd65                	bnez	a0,8001332e <.L__divsf3_nan>
80013338:	fe5793e3          	bne	a5,t0,8001331e <.L__divsf3_inf>
8001333c:	bfcd                	j	8001332e <.L__divsf3_nan>

8001333e <.L__divsf3_rhs_zero_or_subnormal>:
8001333e:	fe5710e3          	bne	a4,t0,8001331e <.L__divsf3_inf>
80013342:	0526                	sll	a0,a0,0x9
80013344:	f56d                	bnez	a0,8001332e <.L__divsf3_nan>
80013346:	bfe1                	j	8001331e <.L__divsf3_inf>

80013348 <.L__divsf3_rhs_inf_or_nan>:
80013348:	05a6                	sll	a1,a1,0x9
8001334a:	f1f5                	bnez	a1,8001332e <.L__divsf3_nan>

8001334c <.L__divsf3_signed_zero>:
8001334c:	851a                	mv	a0,t1
8001334e:	8082                	ret

Disassembly of section .text.libc.__divdf3:

80013350 <__divdf3>:
80013350:	00169813          	sll	a6,a3,0x1
80013354:	01585813          	srl	a6,a6,0x15
80013358:	00159893          	sll	a7,a1,0x1
8001335c:	0158d893          	srl	a7,a7,0x15
80013360:	00d5c3b3          	xor	t2,a1,a3
80013364:	01f3d393          	srl	t2,t2,0x1f
80013368:	03fe                	sll	t2,t2,0x1f
8001336a:	7ff00293          	li	t0,2047
8001336e:	16588e63          	beq	a7,t0,800134ea <.L__divdf3_inf_nan_over>
80013372:	18080a63          	beqz	a6,80013506 <.L__divdf3_div_zero>
80013376:	18580263          	beq	a6,t0,800134fa <.L__divdf3_div_inf_nan>
8001337a:	18088263          	beqz	a7,800134fe <.L__divdf3_signed_zero>
8001337e:	410888b3          	sub	a7,a7,a6
80013382:	3ff88893          	add	a7,a7,1023 # 800003ff <__NONCACHEABLE_RAM_segment_end__+0x3f0003ff>
80013386:	05b2                	sll	a1,a1,0xc
80013388:	81b1                	srl	a1,a1,0xc
8001338a:	06b2                	sll	a3,a3,0xc
8001338c:	82b1                	srl	a3,a3,0xc
8001338e:	00100737          	lui	a4,0x100
80013392:	8dd9                	or	a1,a1,a4
80013394:	8ed9                	or	a3,a3,a4
80013396:	00c53733          	sltu	a4,a0,a2
8001339a:	9736                	add	a4,a4,a3
8001339c:	8d99                	sub	a1,a1,a4
8001339e:	8d11                	sub	a0,a0,a2
800133a0:	0005dd63          	bgez	a1,800133ba <.L__divdf3_can_subtract>
800133a4:	00052733          	sltz	a4,a0
800133a8:	95ae                	add	a1,a1,a1
800133aa:	95ba                	add	a1,a1,a4
800133ac:	95b6                	add	a1,a1,a3
800133ae:	952a                	add	a0,a0,a0
800133b0:	9532                	add	a0,a0,a2
800133b2:	00c53733          	sltu	a4,a0,a2
800133b6:	95ba                	add	a1,a1,a4
800133b8:	18fd                	add	a7,a7,-1

800133ba <.L__divdf3_can_subtract>:
800133ba:	1258dd63          	bge	a7,t0,800134f4 <.L__divdf3_signed_inf>
800133be:	15105063          	blez	a7,800134fe <.L__divdf3_signed_zero>
800133c2:	05aa                	sll	a1,a1,0xa
800133c4:	01655713          	srl	a4,a0,0x16
800133c8:	8dd9                	or	a1,a1,a4
800133ca:	052a                	sll	a0,a0,0xa
800133cc:	02d5d833          	divu	a6,a1,a3
800133d0:	02d80e33          	mul	t3,a6,a3
800133d4:	41c585b3          	sub	a1,a1,t3
800133d8:	02c80733          	mul	a4,a6,a2
800133dc:	02c837b3          	mulhu	a5,a6,a2
800133e0:	00e53e33          	sltu	t3,a0,a4
800133e4:	97f2                	add	a5,a5,t3
800133e6:	8d19                	sub	a0,a0,a4
800133e8:	8d9d                	sub	a1,a1,a5
800133ea:	0005d863          	bgez	a1,800133fa <.L__divdf3_qdash_correct_1>
800133ee:	187d                	add	a6,a6,-1 # ffdfffff <__APB_SRAM_segment_end__+0xbd0dfff>
800133f0:	9532                	add	a0,a0,a2
800133f2:	95b6                	add	a1,a1,a3
800133f4:	00c532b3          	sltu	t0,a0,a2
800133f8:	9596                	add	a1,a1,t0

800133fa <.L__divdf3_qdash_correct_1>:
800133fa:	05aa                	sll	a1,a1,0xa
800133fc:	01655293          	srl	t0,a0,0x16
80013400:	9596                	add	a1,a1,t0
80013402:	052a                	sll	a0,a0,0xa
80013404:	02d5d2b3          	divu	t0,a1,a3
80013408:	02d28733          	mul	a4,t0,a3
8001340c:	8d99                	sub	a1,a1,a4
8001340e:	02c28733          	mul	a4,t0,a2
80013412:	02c2b7b3          	mulhu	a5,t0,a2
80013416:	00e53e33          	sltu	t3,a0,a4
8001341a:	97f2                	add	a5,a5,t3
8001341c:	8d19                	sub	a0,a0,a4
8001341e:	8d9d                	sub	a1,a1,a5
80013420:	0005d863          	bgez	a1,80013430 <.L__divdf3_qdash_correct_2>
80013424:	12fd                	add	t0,t0,-1
80013426:	9532                	add	a0,a0,a2
80013428:	95b6                	add	a1,a1,a3
8001342a:	00c53e33          	sltu	t3,a0,a2
8001342e:	95f2                	add	a1,a1,t3

80013430 <.L__divdf3_qdash_correct_2>:
80013430:	082a                	sll	a6,a6,0xa
80013432:	9816                	add	a6,a6,t0
80013434:	05ae                	sll	a1,a1,0xb
80013436:	01555e13          	srl	t3,a0,0x15
8001343a:	95f2                	add	a1,a1,t3
8001343c:	052e                	sll	a0,a0,0xb
8001343e:	02d5d2b3          	divu	t0,a1,a3
80013442:	02d28733          	mul	a4,t0,a3
80013446:	8d99                	sub	a1,a1,a4
80013448:	02c28733          	mul	a4,t0,a2
8001344c:	02c2b7b3          	mulhu	a5,t0,a2
80013450:	00e53e33          	sltu	t3,a0,a4
80013454:	97f2                	add	a5,a5,t3
80013456:	8d19                	sub	a0,a0,a4
80013458:	8d9d                	sub	a1,a1,a5
8001345a:	0005d863          	bgez	a1,8001346a <.L__divdf3_qdash_correct_3>
8001345e:	12fd                	add	t0,t0,-1
80013460:	9532                	add	a0,a0,a2
80013462:	95b6                	add	a1,a1,a3
80013464:	00c53e33          	sltu	t3,a0,a2
80013468:	95f2                	add	a1,a1,t3

8001346a <.L__divdf3_qdash_correct_3>:
8001346a:	05ae                	sll	a1,a1,0xb
8001346c:	01555e13          	srl	t3,a0,0x15
80013470:	95f2                	add	a1,a1,t3
80013472:	052e                	sll	a0,a0,0xb
80013474:	02d5d333          	divu	t1,a1,a3
80013478:	02d30733          	mul	a4,t1,a3
8001347c:	8d99                	sub	a1,a1,a4
8001347e:	02c30733          	mul	a4,t1,a2
80013482:	02c337b3          	mulhu	a5,t1,a2
80013486:	00e53e33          	sltu	t3,a0,a4
8001348a:	97f2                	add	a5,a5,t3
8001348c:	8d19                	sub	a0,a0,a4
8001348e:	8d9d                	sub	a1,a1,a5
80013490:	0005d863          	bgez	a1,800134a0 <.L__divdf3_qdash_correct_4>
80013494:	137d                	add	t1,t1,-1 # 7f7fffff <__NONCACHEABLE_RAM_segment_end__+0x3e7fffff>
80013496:	9532                	add	a0,a0,a2
80013498:	95b6                	add	a1,a1,a3
8001349a:	00c53e33          	sltu	t3,a0,a2
8001349e:	95f2                	add	a1,a1,t3

800134a0 <.L__divdf3_qdash_correct_4>:
800134a0:	02d6                	sll	t0,t0,0x15
800134a2:	032a                	sll	t1,t1,0xa
800134a4:	929a                	add	t0,t0,t1
800134a6:	05ae                	sll	a1,a1,0xb
800134a8:	01555e13          	srl	t3,a0,0x15
800134ac:	95f2                	add	a1,a1,t3
800134ae:	052e                	sll	a0,a0,0xb
800134b0:	02d5d333          	divu	t1,a1,a3
800134b4:	02d30733          	mul	a4,t1,a3
800134b8:	8d99                	sub	a1,a1,a4
800134ba:	02c30733          	mul	a4,t1,a2
800134be:	02c337b3          	mulhu	a5,t1,a2
800134c2:	00e53e33          	sltu	t3,a0,a4
800134c6:	97f2                	add	a5,a5,t3
800134c8:	8d9d                	sub	a1,a1,a5
800134ca:	85fd                	sra	a1,a1,0x1f
800134cc:	932e                	add	t1,t1,a1
800134ce:	08d2                	sll	a7,a7,0x14
800134d0:	011805b3          	add	a1,a6,a7
800134d4:	00135513          	srl	a0,t1,0x1
800134d8:	9516                	add	a0,a0,t0
800134da:	00137313          	and	t1,t1,1
800134de:	951a                	add	a0,a0,t1
800134e0:	00653733          	sltu	a4,a0,t1
800134e4:	95ba                	add	a1,a1,a4
800134e6:	959e                	add	a1,a1,t2
800134e8:	8082                	ret

800134ea <.L__divdf3_inf_nan_over>:
800134ea:	05b2                	sll	a1,a1,0xc
800134ec:	00580f63          	beq	a6,t0,8001350a <.L__divdf3_return_nan>
800134f0:	8dc9                	or	a1,a1,a0
800134f2:	ed81                	bnez	a1,8001350a <.L__divdf3_return_nan>

800134f4 <.L__divdf3_signed_inf>:
800134f4:	7ff005b7          	lui	a1,0x7ff00
800134f8:	a021                	j	80013500 <.L__divdf3_apply_sign>

800134fa <.L__divdf3_div_inf_nan>:
800134fa:	06b2                	sll	a3,a3,0xc
800134fc:	e699                	bnez	a3,8001350a <.L__divdf3_return_nan>

800134fe <.L__divdf3_signed_zero>:
800134fe:	4581                	li	a1,0

80013500 <.L__divdf3_apply_sign>:
80013500:	959e                	add	a1,a1,t2

80013502 <.L__divdf3_clr_low_ret>:
80013502:	4501                	li	a0,0
80013504:	8082                	ret

80013506 <.L__divdf3_div_zero>:
80013506:	fe0897e3          	bnez	a7,800134f4 <.L__divdf3_signed_inf>

8001350a <.L__divdf3_return_nan>:
8001350a:	7ff805b7          	lui	a1,0x7ff80
8001350e:	bfd5                	j	80013502 <.L__divdf3_clr_low_ret>

Disassembly of section .text.libc.__eqsf2:

80013510 <__eqsf2>:
80013510:	ff000637          	lui	a2,0xff000
80013514:	00151693          	sll	a3,a0,0x1
80013518:	02d66063          	bltu	a2,a3,80013538 <.L__eqsf2_one>
8001351c:	00159693          	sll	a3,a1,0x1
80013520:	00d66c63          	bltu	a2,a3,80013538 <.L__eqsf2_one>
80013524:	00b56633          	or	a2,a0,a1
80013528:	0606                	sll	a2,a2,0x1
8001352a:	c609                	beqz	a2,80013534 <.L__eqsf2_zero>
8001352c:	8d0d                	sub	a0,a0,a1
8001352e:	00a03533          	snez	a0,a0
80013532:	8082                	ret

80013534 <.L__eqsf2_zero>:
80013534:	4501                	li	a0,0
80013536:	8082                	ret

80013538 <.L__eqsf2_one>:
80013538:	4505                	li	a0,1
8001353a:	8082                	ret

Disassembly of section .text.libc.__fixunssfdi:

8001353c <__fixunssfdi>:
8001353c:	04054a63          	bltz	a0,80013590 <.L__fixunssfdi_zero_result>
80013540:	00151613          	sll	a2,a0,0x1
80013544:	8261                	srl	a2,a2,0x18
80013546:	f8160613          	add	a2,a2,-127 # feffff81 <__APB_SRAM_segment_end__+0xaf0df81>
8001354a:	04064363          	bltz	a2,80013590 <.L__fixunssfdi_zero_result>
8001354e:	800006b7          	lui	a3,0x80000
80013552:	02000293          	li	t0,32
80013556:	00565b63          	bge	a2,t0,8001356c <.L__fixunssfdi_long_shift>
8001355a:	40c00633          	neg	a2,a2
8001355e:	067d                	add	a2,a2,31
80013560:	0522                	sll	a0,a0,0x8
80013562:	8d55                	or	a0,a0,a3
80013564:	00c55533          	srl	a0,a0,a2
80013568:	4581                	li	a1,0
8001356a:	8082                	ret

8001356c <.L__fixunssfdi_long_shift>:
8001356c:	40c00633          	neg	a2,a2
80013570:	03f60613          	add	a2,a2,63
80013574:	02064163          	bltz	a2,80013596 <.L__fixunssfdi_overflow_result>
80013578:	00851593          	sll	a1,a0,0x8
8001357c:	8dd5                	or	a1,a1,a3
8001357e:	4501                	li	a0,0
80013580:	c619                	beqz	a2,8001358e <.L__fixunssfdi_shift_32>
80013582:	40c006b3          	neg	a3,a2
80013586:	00d59533          	sll	a0,a1,a3
8001358a:	00c5d5b3          	srl	a1,a1,a2

8001358e <.L__fixunssfdi_shift_32>:
8001358e:	8082                	ret

80013590 <.L__fixunssfdi_zero_result>:
80013590:	4501                	li	a0,0
80013592:	4581                	li	a1,0
80013594:	8082                	ret

80013596 <.L__fixunssfdi_overflow_result>:
80013596:	557d                	li	a0,-1
80013598:	55fd                	li	a1,-1
8001359a:	8082                	ret

Disassembly of section .text.libc.__floatunsidf:

8001359c <__floatunsidf>:
8001359c:	c131                	beqz	a0,800135e0 <.L__floatunsidf_zero>
8001359e:	41d00613          	li	a2,1053
800135a2:	01055693          	srl	a3,a0,0x10
800135a6:	e299                	bnez	a3,800135ac <.L1^B9>
800135a8:	0542                	sll	a0,a0,0x10
800135aa:	1641                	add	a2,a2,-16

800135ac <.L1^B9>:
800135ac:	01855693          	srl	a3,a0,0x18
800135b0:	e299                	bnez	a3,800135b6 <.L2^B9>
800135b2:	0522                	sll	a0,a0,0x8
800135b4:	1661                	add	a2,a2,-8

800135b6 <.L2^B9>:
800135b6:	01c55693          	srl	a3,a0,0x1c
800135ba:	e299                	bnez	a3,800135c0 <.L3^B7>
800135bc:	0512                	sll	a0,a0,0x4
800135be:	1671                	add	a2,a2,-4

800135c0 <.L3^B7>:
800135c0:	01e55693          	srl	a3,a0,0x1e
800135c4:	e299                	bnez	a3,800135ca <.L4^B9>
800135c6:	050a                	sll	a0,a0,0x2
800135c8:	1679                	add	a2,a2,-2

800135ca <.L4^B9>:
800135ca:	00054463          	bltz	a0,800135d2 <.L5^B7>
800135ce:	0506                	sll	a0,a0,0x1
800135d0:	167d                	add	a2,a2,-1

800135d2 <.L5^B7>:
800135d2:	0652                	sll	a2,a2,0x14
800135d4:	00b55693          	srl	a3,a0,0xb
800135d8:	0556                	sll	a0,a0,0x15
800135da:	00c685b3          	add	a1,a3,a2
800135de:	8082                	ret

800135e0 <.L__floatunsidf_zero>:
800135e0:	85aa                	mv	a1,a0
800135e2:	8082                	ret

Disassembly of section .text.libc.__trunctfsf2:

800135e4 <__trunctfsf2>:
800135e4:	4110                	lw	a2,0(a0)
800135e6:	4154                	lw	a3,4(a0)
800135e8:	4518                	lw	a4,8(a0)
800135ea:	455c                	lw	a5,12(a0)
800135ec:	1101                	add	sp,sp,-32
800135ee:	850a                	mv	a0,sp
800135f0:	ce06                	sw	ra,28(sp)
800135f2:	c032                	sw	a2,0(sp)
800135f4:	c236                	sw	a3,4(sp)
800135f6:	c43a                	sw	a4,8(sp)
800135f8:	c63e                	sw	a5,12(sp)
800135fa:	dd5fc0ef          	jal	800103ce <__SEGGER_RTL_ldouble_to_double>
800135fe:	d4bfc0ef          	jal	80010348 <__truncdfsf2>
80013602:	40f2                	lw	ra,28(sp)
80013604:	6105                	add	sp,sp,32
80013606:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_float32_signbit:

80013608 <__SEGGER_RTL_float32_signbit>:
80013608:	817d                	srl	a0,a0,0x1f
8001360a:	8082                	ret

Disassembly of section .text.libc.ldexpf:

8001360c <ldexpf>:
8001360c:	01755713          	srl	a4,a0,0x17
80013610:	0ff77713          	zext.b	a4,a4
80013614:	fff70613          	add	a2,a4,-1 # fffff <__AXI_SRAM_segment_size__+0x3ffff>
80013618:	0fd00693          	li	a3,253
8001361c:	87aa                	mv	a5,a0
8001361e:	02c6e863          	bltu	a3,a2,8001364e <.L780>
80013622:	95ba                	add	a1,a1,a4
80013624:	fff58713          	add	a4,a1,-1 # 7ff7ffff <__NONCACHEABLE_RAM_segment_end__+0x3ef7ffff>
80013628:	00e6eb63          	bltu	a3,a4,8001363e <.L781>
8001362c:	80800737          	lui	a4,0x80800
80013630:	177d                	add	a4,a4,-1 # 807fffff <__FLASH_segment_used_end__+0x7eb423>
80013632:	00e577b3          	and	a5,a0,a4
80013636:	05de                	sll	a1,a1,0x17
80013638:	00f5e533          	or	a0,a1,a5
8001363c:	8082                	ret

8001363e <.L781>:
8001363e:	80000537          	lui	a0,0x80000
80013642:	8d7d                	and	a0,a0,a5
80013644:	00b05563          	blez	a1,8001364e <.L780>
80013648:	7f8007b7          	lui	a5,0x7f800
8001364c:	8d5d                	or	a0,a0,a5

8001364e <.L780>:
8001364e:	8082                	ret

Disassembly of section .text.libc.frexpf:

80013650 <frexpf>:
80013650:	01755793          	srl	a5,a0,0x17
80013654:	0ff7f793          	zext.b	a5,a5
80013658:	4701                	li	a4,0
8001365a:	cf99                	beqz	a5,80013678 <.L959>
8001365c:	0ff00613          	li	a2,255
80013660:	00c78c63          	beq	a5,a2,80013678 <.L959>
80013664:	f8278713          	add	a4,a5,-126 # 7f7fff82 <__NONCACHEABLE_RAM_segment_end__+0x3e7fff82>
80013668:	808007b7          	lui	a5,0x80800
8001366c:	17fd                	add	a5,a5,-1 # 807fffff <__FLASH_segment_used_end__+0x7eb423>
8001366e:	00f576b3          	and	a3,a0,a5
80013672:	3f000537          	lui	a0,0x3f000
80013676:	8d55                	or	a0,a0,a3

80013678 <.L959>:
80013678:	c198                	sw	a4,0(a1)
8001367a:	8082                	ret

Disassembly of section .text.libc.fmodf:

8001367c <fmodf>:
8001367c:	01755793          	srl	a5,a0,0x17
80013680:	80000837          	lui	a6,0x80000
80013684:	17fd                	add	a5,a5,-1
80013686:	0fd00713          	li	a4,253
8001368a:	86aa                	mv	a3,a0
8001368c:	862e                	mv	a2,a1
8001368e:	00a87833          	and	a6,a6,a0
80013692:	02f76463          	bltu	a4,a5,800136ba <.L991>
80013696:	0175d793          	srl	a5,a1,0x17
8001369a:	17fd                	add	a5,a5,-1
8001369c:	02f77e63          	bgeu	a4,a5,800136d8 <.L992>
800136a0:	00151713          	sll	a4,a0,0x1

800136a4 <.L993>:
800136a4:	00159793          	sll	a5,a1,0x1
800136a8:	ff000637          	lui	a2,0xff000
800136ac:	0cf66663          	bltu	a2,a5,80013778 <.L1009>
800136b0:	ef01                	bnez	a4,800136c8 <.L995>
800136b2:	eb91                	bnez	a5,800136c6 <.L994>

800136b4 <.L1011>:
800136b4:	0901a503          	lw	a0,144(gp) # 8000df60 <.Lmerged_single+0x14>
800136b8:	8082                	ret

800136ba <.L991>:
800136ba:	00151713          	sll	a4,a0,0x1
800136be:	ff0007b7          	lui	a5,0xff000
800136c2:	fee7f1e3          	bgeu	a5,a4,800136a4 <.L993>

800136c6 <.L994>:
800136c6:	8082                	ret

800136c8 <.L995>:
800136c8:	fec706e3          	beq	a4,a2,800136b4 <.L1011>
800136cc:	fec78de3          	beq	a5,a2,800136c6 <.L994>
800136d0:	d3f5                	beqz	a5,800136b4 <.L1011>
800136d2:	0586                	sll	a1,a1,0x1
800136d4:	0015d613          	srl	a2,a1,0x1

800136d8 <.L992>:
800136d8:	00169793          	sll	a5,a3,0x1
800136dc:	8385                	srl	a5,a5,0x1
800136de:	00f66663          	bltu	a2,a5,800136ea <.L996>
800136e2:	fec792e3          	bne	a5,a2,800136c6 <.L994>

800136e6 <.L1018>:
800136e6:	8542                	mv	a0,a6
800136e8:	8082                	ret

800136ea <.L996>:
800136ea:	0177d713          	srl	a4,a5,0x17
800136ee:	cb0d                	beqz	a4,80013720 <.L1012>
800136f0:	008007b7          	lui	a5,0x800
800136f4:	fff78593          	add	a1,a5,-1 # 7fffff <__FLASH_segment_size__+0x2fff>
800136f8:	8eed                	and	a3,a3,a1
800136fa:	8fd5                	or	a5,a5,a3

800136fc <.L998>:
800136fc:	01765593          	srl	a1,a2,0x17
80013700:	c985                	beqz	a1,80013730 <.L1013>
80013702:	008006b7          	lui	a3,0x800
80013706:	fff68513          	add	a0,a3,-1 # 7fffff <__FLASH_segment_size__+0x2fff>
8001370a:	8e69                	and	a2,a2,a0
8001370c:	8e55                	or	a2,a2,a3

8001370e <.L1002>:
8001370e:	40c786b3          	sub	a3,a5,a2
80013712:	02e5c763          	blt	a1,a4,80013740 <.L1003>
80013716:	0206cc63          	bltz	a3,8001374e <.L1015>
8001371a:	8542                	mv	a0,a6
8001371c:	ea95                	bnez	a3,80013750 <.L1004>
8001371e:	8082                	ret

80013720 <.L1012>:
80013720:	4701                	li	a4,0
80013722:	008006b7          	lui	a3,0x800

80013726 <.L997>:
80013726:	0786                	sll	a5,a5,0x1
80013728:	177d                	add	a4,a4,-1
8001372a:	fed7eee3          	bltu	a5,a3,80013726 <.L997>
8001372e:	b7f9                	j	800136fc <.L998>

80013730 <.L1013>:
80013730:	4581                	li	a1,0
80013732:	008006b7          	lui	a3,0x800

80013736 <.L999>:
80013736:	0606                	sll	a2,a2,0x1
80013738:	15fd                	add	a1,a1,-1
8001373a:	fed66ee3          	bltu	a2,a3,80013736 <.L999>
8001373e:	bfc1                	j	8001370e <.L1002>

80013740 <.L1003>:
80013740:	0006c463          	bltz	a3,80013748 <.L1001>
80013744:	d2cd                	beqz	a3,800136e6 <.L1018>
80013746:	87b6                	mv	a5,a3

80013748 <.L1001>:
80013748:	0786                	sll	a5,a5,0x1
8001374a:	177d                	add	a4,a4,-1
8001374c:	b7c9                	j	8001370e <.L1002>

8001374e <.L1015>:
8001374e:	86be                	mv	a3,a5

80013750 <.L1004>:
80013750:	008007b7          	lui	a5,0x800

80013754 <.L1006>:
80013754:	fff70513          	add	a0,a4,-1
80013758:	00f6ed63          	bltu	a3,a5,80013772 <.L1007>
8001375c:	00e04763          	bgtz	a4,8001376a <.L1008>
80013760:	4785                	li	a5,1
80013762:	8f99                	sub	a5,a5,a4
80013764:	00f6d6b3          	srl	a3,a3,a5
80013768:	4501                	li	a0,0

8001376a <.L1008>:
8001376a:	9836                	add	a6,a6,a3
8001376c:	055e                	sll	a0,a0,0x17
8001376e:	9542                	add	a0,a0,a6
80013770:	8082                	ret

80013772 <.L1007>:
80013772:	0686                	sll	a3,a3,0x1
80013774:	872a                	mv	a4,a0
80013776:	bff9                	j	80013754 <.L1006>

80013778 <.L1009>:
80013778:	852e                	mv	a0,a1
8001377a:	8082                	ret

Disassembly of section .text.libc.memset:

8001377c <memset>:
8001377c:	872a                	mv	a4,a0
8001377e:	c22d                	beqz	a2,800137e0 <.Lmemset_memset_end>

80013780 <.Lmemset_unaligned_byte_set_loop>:
80013780:	01e51693          	sll	a3,a0,0x1e
80013784:	c699                	beqz	a3,80013792 <.Lmemset_fast_set>
80013786:	00b50023          	sb	a1,0(a0) # 3f000000 <__SHARE_RAM_segment_end__+0x3de80000>
8001378a:	0505                	add	a0,a0,1
8001378c:	167d                	add	a2,a2,-1 # feffffff <__APB_SRAM_segment_end__+0xaf0dfff>
8001378e:	fa6d                	bnez	a2,80013780 <.Lmemset_unaligned_byte_set_loop>
80013790:	a881                	j	800137e0 <.Lmemset_memset_end>

80013792 <.Lmemset_fast_set>:
80013792:	0ff5f593          	zext.b	a1,a1
80013796:	00859693          	sll	a3,a1,0x8
8001379a:	8dd5                	or	a1,a1,a3
8001379c:	01059693          	sll	a3,a1,0x10
800137a0:	8dd5                	or	a1,a1,a3
800137a2:	02000693          	li	a3,32
800137a6:	00d66f63          	bltu	a2,a3,800137c4 <.Lmemset_word_set>

800137aa <.Lmemset_fast_set_loop>:
800137aa:	c10c                	sw	a1,0(a0)
800137ac:	c14c                	sw	a1,4(a0)
800137ae:	c50c                	sw	a1,8(a0)
800137b0:	c54c                	sw	a1,12(a0)
800137b2:	c90c                	sw	a1,16(a0)
800137b4:	c94c                	sw	a1,20(a0)
800137b6:	cd0c                	sw	a1,24(a0)
800137b8:	cd4c                	sw	a1,28(a0)
800137ba:	9536                	add	a0,a0,a3
800137bc:	8e15                	sub	a2,a2,a3
800137be:	fed676e3          	bgeu	a2,a3,800137aa <.Lmemset_fast_set_loop>
800137c2:	ce19                	beqz	a2,800137e0 <.Lmemset_memset_end>

800137c4 <.Lmemset_word_set>:
800137c4:	4691                	li	a3,4
800137c6:	00d66863          	bltu	a2,a3,800137d6 <.Lmemset_byte_set_loop>

800137ca <.Lmemset_word_set_loop>:
800137ca:	c10c                	sw	a1,0(a0)
800137cc:	9536                	add	a0,a0,a3
800137ce:	8e15                	sub	a2,a2,a3
800137d0:	fed67de3          	bgeu	a2,a3,800137ca <.Lmemset_word_set_loop>
800137d4:	c611                	beqz	a2,800137e0 <.Lmemset_memset_end>

800137d6 <.Lmemset_byte_set_loop>:
800137d6:	00b50023          	sb	a1,0(a0)
800137da:	0505                	add	a0,a0,1
800137dc:	167d                	add	a2,a2,-1
800137de:	fe65                	bnez	a2,800137d6 <.Lmemset_byte_set_loop>

800137e0 <.Lmemset_memset_end>:
800137e0:	853a                	mv	a0,a4
800137e2:	8082                	ret

Disassembly of section .text.libc.strlen:

800137e4 <strlen>:
800137e4:	85aa                	mv	a1,a0
800137e6:	00357693          	and	a3,a0,3
800137ea:	c29d                	beqz	a3,80013810 <.Lstrlen_aligned>
800137ec:	00054603          	lbu	a2,0(a0)
800137f0:	ce21                	beqz	a2,80013848 <.Lstrlen_done>
800137f2:	0505                	add	a0,a0,1
800137f4:	00357693          	and	a3,a0,3
800137f8:	ce81                	beqz	a3,80013810 <.Lstrlen_aligned>
800137fa:	00054603          	lbu	a2,0(a0)
800137fe:	c629                	beqz	a2,80013848 <.Lstrlen_done>
80013800:	0505                	add	a0,a0,1
80013802:	00357693          	and	a3,a0,3
80013806:	c689                	beqz	a3,80013810 <.Lstrlen_aligned>
80013808:	00054603          	lbu	a2,0(a0)
8001380c:	ce15                	beqz	a2,80013848 <.Lstrlen_done>
8001380e:	0505                	add	a0,a0,1

80013810 <.Lstrlen_aligned>:
80013810:	01010637          	lui	a2,0x1010
80013814:	10160613          	add	a2,a2,257 # 1010101 <_extram_size+0x10101>
80013818:	00761693          	sll	a3,a2,0x7

8001381c <.Lstrlen_wordstrlen>:
8001381c:	4118                	lw	a4,0(a0)
8001381e:	0511                	add	a0,a0,4
80013820:	40c707b3          	sub	a5,a4,a2
80013824:	fff74713          	not	a4,a4
80013828:	8ff9                	and	a5,a5,a4
8001382a:	8ff5                	and	a5,a5,a3
8001382c:	dbe5                	beqz	a5,8001381c <.Lstrlen_wordstrlen>
8001382e:	1571                	add	a0,a0,-4
80013830:	01879713          	sll	a4,a5,0x18
80013834:	eb11                	bnez	a4,80013848 <.Lstrlen_done>
80013836:	0505                	add	a0,a0,1
80013838:	01079713          	sll	a4,a5,0x10
8001383c:	e711                	bnez	a4,80013848 <.Lstrlen_done>
8001383e:	0505                	add	a0,a0,1
80013840:	00879713          	sll	a4,a5,0x8
80013844:	e311                	bnez	a4,80013848 <.Lstrlen_done>
80013846:	0505                	add	a0,a0,1

80013848 <.Lstrlen_done>:
80013848:	8d0d                	sub	a0,a0,a1
8001384a:	8082                	ret

Disassembly of section .text.libc.strnlen:

8001384c <strnlen>:
8001384c:	862a                	mv	a2,a0
8001384e:	852e                	mv	a0,a1
80013850:	c9c9                	beqz	a1,800138e2 <.L528>
80013852:	00064783          	lbu	a5,0(a2)
80013856:	c7c9                	beqz	a5,800138e0 <.L534>
80013858:	00367793          	and	a5,a2,3
8001385c:	00379693          	sll	a3,a5,0x3
80013860:	00f58533          	add	a0,a1,a5
80013864:	ffc67713          	and	a4,a2,-4
80013868:	57fd                	li	a5,-1
8001386a:	00d797b3          	sll	a5,a5,a3
8001386e:	4314                	lw	a3,0(a4)
80013870:	fff7c793          	not	a5,a5
80013874:	feff05b7          	lui	a1,0xfeff0
80013878:	80808837          	lui	a6,0x80808
8001387c:	8fd5                	or	a5,a5,a3
8001387e:	488d                	li	a7,3
80013880:	eff58593          	add	a1,a1,-257 # fefefeff <__APB_SRAM_segment_end__+0xaefdeff>
80013884:	08080813          	add	a6,a6,128 # 80808080 <__FLASH_segment_end__+0x8080>

80013888 <.L530>:
80013888:	00a8ff63          	bgeu	a7,a0,800138a6 <.L529>
8001388c:	00b786b3          	add	a3,a5,a1
80013890:	fff7c313          	not	t1,a5
80013894:	0066f6b3          	and	a3,a3,t1
80013898:	0106f6b3          	and	a3,a3,a6
8001389c:	e689                	bnez	a3,800138a6 <.L529>
8001389e:	0711                	add	a4,a4,4
800138a0:	1571                	add	a0,a0,-4
800138a2:	431c                	lw	a5,0(a4)
800138a4:	b7d5                	j	80013888 <.L530>

800138a6 <.L529>:
800138a6:	0ff7f593          	zext.b	a1,a5
800138aa:	c59d                	beqz	a1,800138d8 <.L531>
800138ac:	0087d593          	srl	a1,a5,0x8
800138b0:	0ff5f593          	zext.b	a1,a1
800138b4:	4685                	li	a3,1
800138b6:	cd89                	beqz	a1,800138d0 <.L532>
800138b8:	0107d593          	srl	a1,a5,0x10
800138bc:	0ff5f593          	zext.b	a1,a1
800138c0:	4689                	li	a3,2
800138c2:	c599                	beqz	a1,800138d0 <.L532>
800138c4:	010005b7          	lui	a1,0x1000
800138c8:	468d                	li	a3,3
800138ca:	00b7e363          	bltu	a5,a1,800138d0 <.L532>
800138ce:	4691                	li	a3,4

800138d0 <.L532>:
800138d0:	85aa                	mv	a1,a0
800138d2:	00a6f363          	bgeu	a3,a0,800138d8 <.L531>
800138d6:	85b6                	mv	a1,a3

800138d8 <.L531>:
800138d8:	8f11                	sub	a4,a4,a2
800138da:	00b70533          	add	a0,a4,a1
800138de:	8082                	ret

800138e0 <.L534>:
800138e0:	4501                	li	a0,0

800138e2 <.L528>:
800138e2:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_stream_write:

800138e4 <__SEGGER_RTL_stream_write>:
800138e4:	5154                	lw	a3,36(a0)
800138e6:	87ae                	mv	a5,a1
800138e8:	853e                	mv	a0,a5
800138ea:	4585                	li	a1,1
800138ec:	ea4fc06f          	j	8000ff90 <fwrite>

Disassembly of section .text.libc.__SEGGER_RTL_putc:

800138f0 <__SEGGER_RTL_putc>:
800138f0:	4918                	lw	a4,16(a0)
800138f2:	1101                	add	sp,sp,-32
800138f4:	0ff5f593          	zext.b	a1,a1
800138f8:	cc22                	sw	s0,24(sp)
800138fa:	ce06                	sw	ra,28(sp)
800138fc:	00b107a3          	sb	a1,15(sp)
80013900:	411c                	lw	a5,0(a0)
80013902:	842a                	mv	s0,a0
80013904:	cb05                	beqz	a4,80013934 <.L24>
80013906:	4154                	lw	a3,4(a0)
80013908:	00d7ff63          	bgeu	a5,a3,80013926 <.L26>
8001390c:	495c                	lw	a5,20(a0)
8001390e:	00178693          	add	a3,a5,1 # 800001 <_flash_size+0x1>
80013912:	973e                	add	a4,a4,a5
80013914:	c954                	sw	a3,20(a0)
80013916:	00b70023          	sb	a1,0(a4)
8001391a:	4958                	lw	a4,20(a0)
8001391c:	4d1c                	lw	a5,24(a0)
8001391e:	00f71463          	bne	a4,a5,80013926 <.L26>
80013922:	d12fd0ef          	jal	80010e34 <__SEGGER_RTL_prin_flush>

80013926 <.L26>:
80013926:	401c                	lw	a5,0(s0)
80013928:	40f2                	lw	ra,28(sp)
8001392a:	0785                	add	a5,a5,1
8001392c:	c01c                	sw	a5,0(s0)
8001392e:	4462                	lw	s0,24(sp)
80013930:	6105                	add	sp,sp,32
80013932:	8082                	ret

80013934 <.L24>:
80013934:	4558                	lw	a4,12(a0)
80013936:	c305                	beqz	a4,80013956 <.L28>
80013938:	4154                	lw	a3,4(a0)
8001393a:	00178613          	add	a2,a5,1
8001393e:	00d61463          	bne	a2,a3,80013946 <.L29>
80013942:	000107a3          	sb	zero,15(sp)

80013946 <.L29>:
80013946:	fed7f0e3          	bgeu	a5,a3,80013926 <.L26>
8001394a:	00f14683          	lbu	a3,15(sp)
8001394e:	973e                	add	a4,a4,a5
80013950:	00d70023          	sb	a3,0(a4)
80013954:	bfc9                	j	80013926 <.L26>

80013956 <.L28>:
80013956:	4518                	lw	a4,8(a0)
80013958:	c305                	beqz	a4,80013978 <.L30>
8001395a:	4154                	lw	a3,4(a0)
8001395c:	00178613          	add	a2,a5,1
80013960:	00d61463          	bne	a2,a3,80013968 <.L31>
80013964:	000107a3          	sb	zero,15(sp)

80013968 <.L31>:
80013968:	fad7ffe3          	bgeu	a5,a3,80013926 <.L26>
8001396c:	078a                	sll	a5,a5,0x2
8001396e:	973e                	add	a4,a4,a5
80013970:	00f14783          	lbu	a5,15(sp)
80013974:	c31c                	sw	a5,0(a4)
80013976:	bf45                	j	80013926 <.L26>

80013978 <.L30>:
80013978:	5118                	lw	a4,32(a0)
8001397a:	d755                	beqz	a4,80013926 <.L26>
8001397c:	4154                	lw	a3,4(a0)
8001397e:	fad7f4e3          	bgeu	a5,a3,80013926 <.L26>
80013982:	4605                	li	a2,1
80013984:	00f10593          	add	a1,sp,15
80013988:	9702                	jalr	a4
8001398a:	bf71                	j	80013926 <.L26>

Disassembly of section .text.libc.__SEGGER_RTL_print_padding:

8001398c <__SEGGER_RTL_print_padding>:
8001398c:	1141                	add	sp,sp,-16
8001398e:	c422                	sw	s0,8(sp)
80013990:	c226                	sw	s1,4(sp)
80013992:	c04a                	sw	s2,0(sp)
80013994:	c606                	sw	ra,12(sp)
80013996:	84aa                	mv	s1,a0
80013998:	892e                	mv	s2,a1
8001399a:	8432                	mv	s0,a2

8001399c <.L37>:
8001399c:	147d                	add	s0,s0,-1
8001399e:	00045863          	bgez	s0,800139ae <.L38>
800139a2:	40b2                	lw	ra,12(sp)
800139a4:	4422                	lw	s0,8(sp)
800139a6:	4492                	lw	s1,4(sp)
800139a8:	4902                	lw	s2,0(sp)
800139aa:	0141                	add	sp,sp,16
800139ac:	8082                	ret

800139ae <.L38>:
800139ae:	85ca                	mv	a1,s2
800139b0:	8526                	mv	a0,s1
800139b2:	3f3d                	jal	800138f0 <__SEGGER_RTL_putc>
800139b4:	b7e5                	j	8001399c <.L37>

Disassembly of section .text.libc.vfprintf_l:

800139b6 <vfprintf_l>:
800139b6:	711d                	add	sp,sp,-96
800139b8:	ce86                	sw	ra,92(sp)
800139ba:	cca2                	sw	s0,88(sp)
800139bc:	caa6                	sw	s1,84(sp)
800139be:	1080                	add	s0,sp,96
800139c0:	c8ca                	sw	s2,80(sp)
800139c2:	c6ce                	sw	s3,76(sp)
800139c4:	8932                	mv	s2,a2
800139c6:	fad42623          	sw	a3,-84(s0)
800139ca:	89aa                	mv	s3,a0
800139cc:	fab42423          	sw	a1,-88(s0)
800139d0:	af2ff0ef          	jal	80012cc2 <__SEGGER_RTL_X_file_bufsize>
800139d4:	fa842583          	lw	a1,-88(s0)
800139d8:	00f50793          	add	a5,a0,15
800139dc:	9bc1                	and	a5,a5,-16
800139de:	40f10133          	sub	sp,sp,a5
800139e2:	84aa                	mv	s1,a0
800139e4:	fb840513          	add	a0,s0,-72
800139e8:	c88fd0ef          	jal	80010e70 <__SEGGER_RTL_init_prin_l>
800139ec:	800007b7          	lui	a5,0x80000
800139f0:	fac42603          	lw	a2,-84(s0)
800139f4:	17fd                	add	a5,a5,-1 # 7fffffff <__NONCACHEABLE_RAM_segment_end__+0x3effffff>
800139f6:	faf42e23          	sw	a5,-68(s0)
800139fa:	800147b7          	lui	a5,0x80014
800139fe:	8e478793          	add	a5,a5,-1820 # 800138e4 <__SEGGER_RTL_stream_write>
80013a02:	85ca                	mv	a1,s2
80013a04:	fb840513          	add	a0,s0,-72
80013a08:	fc242423          	sw	sp,-56(s0)
80013a0c:	fc942823          	sw	s1,-48(s0)
80013a10:	fd342e23          	sw	s3,-36(s0)
80013a14:	fcf42c23          	sw	a5,-40(s0)
80013a18:	2811                	jal	80013a2c <__SEGGER_RTL_vfprintf>
80013a1a:	fa040113          	add	sp,s0,-96
80013a1e:	40f6                	lw	ra,92(sp)
80013a20:	4466                	lw	s0,88(sp)
80013a22:	44d6                	lw	s1,84(sp)
80013a24:	4946                	lw	s2,80(sp)
80013a26:	49b6                	lw	s3,76(sp)
80013a28:	6125                	add	sp,sp,96
80013a2a:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_vfprintf_short_float_long:

80013a2c <__SEGGER_RTL_vfprintf>:
80013a2c:	7175                	add	sp,sp,-144
80013a2e:	eb018793          	add	a5,gp,-336 # 8000dd80 <.L9>
80013a32:	c83e                	sw	a5,16(sp)
80013a34:	dece                	sw	s3,124(sp)
80013a36:	dad6                	sw	s5,116(sp)
80013a38:	ceee                	sw	s11,92(sp)
80013a3a:	c706                	sw	ra,140(sp)
80013a3c:	c522                	sw	s0,136(sp)
80013a3e:	c326                	sw	s1,132(sp)
80013a40:	c14a                	sw	s2,128(sp)
80013a42:	dcd2                	sw	s4,120(sp)
80013a44:	d8da                	sw	s6,112(sp)
80013a46:	d6de                	sw	s7,108(sp)
80013a48:	d4e2                	sw	s8,104(sp)
80013a4a:	d2e6                	sw	s9,100(sp)
80013a4c:	d0ea                	sw	s10,96(sp)
80013a4e:	ef418793          	add	a5,gp,-268 # 8000ddc4 <.L45>
80013a52:	00020db7          	lui	s11,0x20
80013a56:	89aa                	mv	s3,a0
80013a58:	8ab2                	mv	s5,a2
80013a5a:	00052023          	sw	zero,0(a0)
80013a5e:	ca3e                	sw	a5,20(sp)
80013a60:	021d8d93          	add	s11,s11,33 # 20021 <__FLASH_segment_used_size__+0xe445>

80013a64 <.L2>:
80013a64:	00158a13          	add	s4,a1,1 # 1000001 <_extram_size+0x1>
80013a68:	0005c583          	lbu	a1,0(a1)
80013a6c:	e19d                	bnez	a1,80013a92 <.L229>
80013a6e:	00c9a783          	lw	a5,12(s3)
80013a72:	cb91                	beqz	a5,80013a86 <.L230>
80013a74:	0009a703          	lw	a4,0(s3)
80013a78:	0049a683          	lw	a3,4(s3)
80013a7c:	00d77563          	bgeu	a4,a3,80013a86 <.L230>
80013a80:	97ba                	add	a5,a5,a4
80013a82:	00078023          	sb	zero,0(a5)

80013a86 <.L230>:
80013a86:	854e                	mv	a0,s3
80013a88:	bacfd0ef          	jal	80010e34 <__SEGGER_RTL_prin_flush>
80013a8c:	0009a503          	lw	a0,0(s3)
80013a90:	a2f9                	j	80013c5e <.L338>

80013a92 <.L229>:
80013a92:	02500793          	li	a5,37
80013a96:	00f58563          	beq	a1,a5,80013aa0 <.L231>

80013a9a <.L362>:
80013a9a:	854e                	mv	a0,s3
80013a9c:	3d91                	jal	800138f0 <__SEGGER_RTL_putc>
80013a9e:	aab9                	j	80013bfc <.L4>

80013aa0 <.L231>:
80013aa0:	4b81                	li	s7,0
80013aa2:	03000613          	li	a2,48
80013aa6:	05e00593          	li	a1,94
80013aaa:	6505                	lui	a0,0x1
80013aac:	487d                	li	a6,31
80013aae:	48c1                	li	a7,16
80013ab0:	6321                	lui	t1,0x8
80013ab2:	a03d                	j	80013ae0 <.L3>

80013ab4 <.L5>:
80013ab4:	04b78f63          	beq	a5,a1,80013b12 <.L15>

80013ab8 <.L232>:
80013ab8:	8a36                	mv	s4,a3
80013aba:	4b01                	li	s6,0
80013abc:	46a5                	li	a3,9
80013abe:	45a9                	li	a1,10

80013ac0 <.L18>:
80013ac0:	fd078713          	add	a4,a5,-48
80013ac4:	0ff77613          	zext.b	a2,a4
80013ac8:	08c6e363          	bltu	a3,a2,80013b4e <.L20>
80013acc:	02bb0b33          	mul	s6,s6,a1
80013ad0:	0a05                	add	s4,s4,1
80013ad2:	fffa4783          	lbu	a5,-1(s4)
80013ad6:	9b3a                	add	s6,s6,a4
80013ad8:	b7e5                	j	80013ac0 <.L18>

80013ada <.L14>:
80013ada:	040beb93          	or	s7,s7,64

80013ade <.L16>:
80013ade:	8a36                	mv	s4,a3

80013ae0 <.L3>:
80013ae0:	000a4783          	lbu	a5,0(s4)
80013ae4:	001a0693          	add	a3,s4,1
80013ae8:	fcf666e3          	bltu	a2,a5,80013ab4 <.L5>
80013aec:	fcf876e3          	bgeu	a6,a5,80013ab8 <.L232>
80013af0:	fe078713          	add	a4,a5,-32
80013af4:	0ff77713          	zext.b	a4,a4
80013af8:	02e8e963          	bltu	a7,a4,80013b2a <.L7>
80013afc:	4442                	lw	s0,16(sp)
80013afe:	070a                	sll	a4,a4,0x2
80013b00:	9722                	add	a4,a4,s0
80013b02:	4318                	lw	a4,0(a4)
80013b04:	8702                	jr	a4

80013b06 <.L13>:
80013b06:	080beb93          	or	s7,s7,128
80013b0a:	bfd1                	j	80013ade <.L16>

80013b0c <.L12>:
80013b0c:	006bebb3          	or	s7,s7,t1
80013b10:	b7f9                	j	80013ade <.L16>

80013b12 <.L15>:
80013b12:	00abebb3          	or	s7,s7,a0
80013b16:	b7e1                	j	80013ade <.L16>

80013b18 <.L11>:
80013b18:	020beb93          	or	s7,s7,32
80013b1c:	b7c9                	j	80013ade <.L16>

80013b1e <.L10>:
80013b1e:	010beb93          	or	s7,s7,16
80013b22:	bf75                	j	80013ade <.L16>

80013b24 <.L8>:
80013b24:	200beb93          	or	s7,s7,512
80013b28:	bf5d                	j	80013ade <.L16>

80013b2a <.L7>:
80013b2a:	02a00713          	li	a4,42
80013b2e:	f8e795e3          	bne	a5,a4,80013ab8 <.L232>
80013b32:	000aab03          	lw	s6,0(s5)
80013b36:	004a8713          	add	a4,s5,4
80013b3a:	000b5663          	bgez	s6,80013b46 <.L19>
80013b3e:	41600b33          	neg	s6,s6
80013b42:	010beb93          	or	s7,s7,16

80013b46 <.L19>:
80013b46:	0006c783          	lbu	a5,0(a3) # 800000 <_flash_size>
80013b4a:	0a09                	add	s4,s4,2
80013b4c:	8aba                	mv	s5,a4

80013b4e <.L20>:
80013b4e:	000b5363          	bgez	s6,80013b54 <.L22>
80013b52:	4b01                	li	s6,0

80013b54 <.L22>:
80013b54:	02e00713          	li	a4,46
80013b58:	4481                	li	s1,0
80013b5a:	04e79263          	bne	a5,a4,80013b9e <.L23>
80013b5e:	000a4783          	lbu	a5,0(s4)
80013b62:	02a00713          	li	a4,42
80013b66:	02e78263          	beq	a5,a4,80013b8a <.L24>
80013b6a:	0a05                	add	s4,s4,1
80013b6c:	46a5                	li	a3,9
80013b6e:	45a9                	li	a1,10

80013b70 <.L25>:
80013b70:	fd078713          	add	a4,a5,-48
80013b74:	0ff77613          	zext.b	a2,a4
80013b78:	00c6ef63          	bltu	a3,a2,80013b96 <.L26>
80013b7c:	02b484b3          	mul	s1,s1,a1
80013b80:	0a05                	add	s4,s4,1
80013b82:	fffa4783          	lbu	a5,-1(s4)
80013b86:	94ba                	add	s1,s1,a4
80013b88:	b7e5                	j	80013b70 <.L25>

80013b8a <.L24>:
80013b8a:	000aa483          	lw	s1,0(s5)
80013b8e:	001a4783          	lbu	a5,1(s4)
80013b92:	0a91                	add	s5,s5,4
80013b94:	0a09                	add	s4,s4,2

80013b96 <.L26>:
80013b96:	0004c463          	bltz	s1,80013b9e <.L23>
80013b9a:	100beb93          	or	s7,s7,256

80013b9e <.L23>:
80013b9e:	06c00713          	li	a4,108
80013ba2:	06e78263          	beq	a5,a4,80013c06 <.L28>
80013ba6:	02f76c63          	bltu	a4,a5,80013bde <.L29>
80013baa:	06800713          	li	a4,104
80013bae:	06e78a63          	beq	a5,a4,80013c22 <.L30>
80013bb2:	06a00713          	li	a4,106
80013bb6:	04e78563          	beq	a5,a4,80013c00 <.L31>

80013bba <.L32>:
80013bba:	05700713          	li	a4,87
80013bbe:	2af760e3          	bltu	a4,a5,8001465e <.L38>
80013bc2:	04500713          	li	a4,69
80013bc6:	2ce78563          	beq	a5,a4,80013e90 <.L39>
80013bca:	06f76763          	bltu	a4,a5,80013c38 <.L40>
80013bce:	c7c1                	beqz	a5,80013c56 <.L41>
80013bd0:	02500713          	li	a4,37
80013bd4:	02500593          	li	a1,37
80013bd8:	ece781e3          	beq	a5,a4,80013a9a <.L362>
80013bdc:	a005                	j	80013bfc <.L4>

80013bde <.L29>:
80013bde:	07400713          	li	a4,116
80013be2:	00e78663          	beq	a5,a4,80013bee <.L346>
80013be6:	07a00713          	li	a4,122
80013bea:	26e796e3          	bne	a5,a4,80014656 <.L34>

80013bee <.L346>:
80013bee:	000a4783          	lbu	a5,0(s4)
80013bf2:	0a05                	add	s4,s4,1

80013bf4 <.L35>:
80013bf4:	07800713          	li	a4,120
80013bf8:	fcf771e3          	bgeu	a4,a5,80013bba <.L32>

80013bfc <.L4>:
80013bfc:	85d2                	mv	a1,s4
80013bfe:	b59d                	j	80013a64 <.L2>

80013c00 <.L31>:
80013c00:	002beb93          	or	s7,s7,2
80013c04:	b7ed                	j	80013bee <.L346>

80013c06 <.L28>:
80013c06:	000a4783          	lbu	a5,0(s4)
80013c0a:	00e79863          	bne	a5,a4,80013c1a <.L36>
80013c0e:	002beb93          	or	s7,s7,2

80013c12 <.L347>:
80013c12:	001a4783          	lbu	a5,1(s4)
80013c16:	0a09                	add	s4,s4,2
80013c18:	bff1                	j	80013bf4 <.L35>

80013c1a <.L36>:
80013c1a:	0a05                	add	s4,s4,1
80013c1c:	001beb93          	or	s7,s7,1
80013c20:	bfd1                	j	80013bf4 <.L35>

80013c22 <.L30>:
80013c22:	000a4783          	lbu	a5,0(s4)
80013c26:	00e79563          	bne	a5,a4,80013c30 <.L37>
80013c2a:	008beb93          	or	s7,s7,8
80013c2e:	b7d5                	j	80013c12 <.L347>

80013c30 <.L37>:
80013c30:	0a05                	add	s4,s4,1
80013c32:	004beb93          	or	s7,s7,4
80013c36:	bf7d                	j	80013bf4 <.L35>

80013c38 <.L40>:
80013c38:	04600713          	li	a4,70
80013c3c:	2ce78263          	beq	a5,a4,80013f00 <.L57>
80013c40:	04700713          	li	a4,71
80013c44:	fae79ce3          	bne	a5,a4,80013bfc <.L4>
80013c48:	6789                	lui	a5,0x2
80013c4a:	00fbebb3          	or	s7,s7,a5

80013c4e <.L52>:
80013c4e:	6905                	lui	s2,0x1
80013c50:	c0090913          	add	s2,s2,-1024 # c00 <__NOR_CFG_OPTION_segment_size__>
80013c54:	ac65                	j	80013f0c <.L353>

80013c56 <.L41>:
80013c56:	854e                	mv	a0,s3
80013c58:	9dcfd0ef          	jal	80010e34 <__SEGGER_RTL_prin_flush>
80013c5c:	557d                	li	a0,-1

80013c5e <.L338>:
80013c5e:	40ba                	lw	ra,140(sp)
80013c60:	442a                	lw	s0,136(sp)
80013c62:	449a                	lw	s1,132(sp)
80013c64:	490a                	lw	s2,128(sp)
80013c66:	59f6                	lw	s3,124(sp)
80013c68:	5a66                	lw	s4,120(sp)
80013c6a:	5ad6                	lw	s5,116(sp)
80013c6c:	5b46                	lw	s6,112(sp)
80013c6e:	5bb6                	lw	s7,108(sp)
80013c70:	5c26                	lw	s8,104(sp)
80013c72:	5c96                	lw	s9,100(sp)
80013c74:	5d06                	lw	s10,96(sp)
80013c76:	4df6                	lw	s11,92(sp)
80013c78:	6149                	add	sp,sp,144
80013c7a:	8082                	ret

80013c7c <.L55>:
80013c7c:	000aa483          	lw	s1,0(s5)
80013c80:	1b7d                	add	s6,s6,-1
80013c82:	865a                	mv	a2,s6
80013c84:	85de                	mv	a1,s7
80013c86:	854e                	mv	a0,s3
80013c88:	9cefd0ef          	jal	80010e56 <__SEGGER_RTL_pre_padding>
80013c8c:	004a8413          	add	s0,s5,4
80013c90:	0ff4f593          	zext.b	a1,s1
80013c94:	854e                	mv	a0,s3
80013c96:	39a9                	jal	800138f0 <__SEGGER_RTL_putc>
80013c98:	8aa2                	mv	s5,s0

80013c9a <.L371>:
80013c9a:	010bfb93          	and	s7,s7,16
80013c9e:	f40b8fe3          	beqz	s7,80013bfc <.L4>
80013ca2:	865a                	mv	a2,s6
80013ca4:	02000593          	li	a1,32
80013ca8:	854e                	mv	a0,s3
80013caa:	31cd                	jal	8001398c <__SEGGER_RTL_print_padding>
80013cac:	bf81                	j	80013bfc <.L4>

80013cae <.L50>:
80013cae:	008bf693          	and	a3,s7,8
80013cb2:	000aa783          	lw	a5,0(s5)
80013cb6:	0009a703          	lw	a4,0(s3)
80013cba:	0a91                	add	s5,s5,4
80013cbc:	c681                	beqz	a3,80013cc4 <.L62>
80013cbe:	00e78023          	sb	a4,0(a5) # 2000 <__APB_SRAM_segment_size__>
80013cc2:	bf2d                	j	80013bfc <.L4>

80013cc4 <.L62>:
80013cc4:	002bfb93          	and	s7,s7,2
80013cc8:	c398                	sw	a4,0(a5)
80013cca:	f20b89e3          	beqz	s7,80013bfc <.L4>
80013cce:	0007a223          	sw	zero,4(a5)
80013cd2:	b72d                	j	80013bfc <.L4>

80013cd4 <.L47>:
80013cd4:	000aa403          	lw	s0,0(s5)
80013cd8:	895e                	mv	s2,s7
80013cda:	0a91                	add	s5,s5,4

80013cdc <.L65>:
80013cdc:	e019                	bnez	s0,80013ce2 <.L66>
80013cde:	e8018413          	add	s0,gp,-384 # 8000dd50 <.LC0>

80013ce2 <.L66>:
80013ce2:	dff97b93          	and	s7,s2,-513
80013ce6:	10097913          	and	s2,s2,256
80013cea:	02090563          	beqz	s2,80013d14 <.L67>
80013cee:	85a6                	mv	a1,s1
80013cf0:	8522                	mv	a0,s0
80013cf2:	3ea9                	jal	8001384c <strnlen>

80013cf4 <.L348>:
80013cf4:	40ab0b33          	sub	s6,s6,a0
80013cf8:	84aa                	mv	s1,a0
80013cfa:	865a                	mv	a2,s6
80013cfc:	85de                	mv	a1,s7
80013cfe:	854e                	mv	a0,s3
80013d00:	956fd0ef          	jal	80010e56 <__SEGGER_RTL_pre_padding>

80013d04 <.L69>:
80013d04:	d8d9                	beqz	s1,80013c9a <.L371>
80013d06:	00044583          	lbu	a1,0(s0)
80013d0a:	854e                	mv	a0,s3
80013d0c:	0405                	add	s0,s0,1
80013d0e:	36cd                	jal	800138f0 <__SEGGER_RTL_putc>
80013d10:	14fd                	add	s1,s1,-1
80013d12:	bfcd                	j	80013d04 <.L69>

80013d14 <.L67>:
80013d14:	8522                	mv	a0,s0
80013d16:	34f9                	jal	800137e4 <strlen>
80013d18:	bff1                	j	80013cf4 <.L348>

80013d1a <.L48>:
80013d1a:	080bf713          	and	a4,s7,128
80013d1e:	000aa403          	lw	s0,0(s5)
80013d22:	004a8693          	add	a3,s5,4
80013d26:	4581                	li	a1,0
80013d28:	02300c93          	li	s9,35
80013d2c:	e311                	bnez	a4,80013d30 <.L71>
80013d2e:	4c81                	li	s9,0

80013d30 <.L71>:
80013d30:	100beb93          	or	s7,s7,256
80013d34:	8ab6                	mv	s5,a3
80013d36:	44a1                	li	s1,8

80013d38 <.L72>:
80013d38:	100bf713          	and	a4,s7,256
80013d3c:	e311                	bnez	a4,80013d40 <.L203>
80013d3e:	4485                	li	s1,1

80013d40 <.L203>:
80013d40:	05800713          	li	a4,88
80013d44:	04e78ae3          	beq	a5,a4,80014598 <.L204>
80013d48:	f9c78693          	add	a3,a5,-100
80013d4c:	4705                	li	a4,1
80013d4e:	00d71733          	sll	a4,a4,a3
80013d52:	01b776b3          	and	a3,a4,s11
80013d56:	7c069c63          	bnez	a3,8001452e <.L205>
80013d5a:	00c75693          	srl	a3,a4,0xc
80013d5e:	1016f693          	and	a3,a3,257
80013d62:	02069be3          	bnez	a3,80014598 <.L204>
80013d66:	06f00713          	li	a4,111
80013d6a:	4c01                	li	s8,0
80013d6c:	04e791e3          	bne	a5,a4,800145ae <.L206>

80013d70 <.L207>:
80013d70:	00b467b3          	or	a5,s0,a1
80013d74:	02078de3          	beqz	a5,800145ae <.L206>
80013d78:	183c                	add	a5,sp,56
80013d7a:	01878733          	add	a4,a5,s8
80013d7e:	00747793          	and	a5,s0,7
80013d82:	03078793          	add	a5,a5,48
80013d86:	00f70023          	sb	a5,0(a4)
80013d8a:	800d                	srl	s0,s0,0x3
80013d8c:	01d59793          	sll	a5,a1,0x1d
80013d90:	0c05                	add	s8,s8,1
80013d92:	8c5d                	or	s0,s0,a5
80013d94:	818d                	srl	a1,a1,0x3
80013d96:	bfe9                	j	80013d70 <.L207>

80013d98 <.L56>:
80013d98:	6709                	lui	a4,0x2
80013d9a:	00ebebb3          	or	s7,s7,a4

80013d9e <.L44>:
80013d9e:	080bf713          	and	a4,s7,128
80013da2:	4c81                	li	s9,0
80013da4:	cb19                	beqz	a4,80013dba <.L75>
80013da6:	6c8d                	lui	s9,0x3
80013da8:	07800713          	li	a4,120
80013dac:	058c8c93          	add	s9,s9,88 # 3058 <__APB_SRAM_segment_size__+0x1058>
80013db0:	00e79563          	bne	a5,a4,80013dba <.L75>
80013db4:	6c8d                	lui	s9,0x3
80013db6:	078c8c93          	add	s9,s9,120 # 3078 <__APB_SRAM_segment_size__+0x1078>

80013dba <.L75>:
80013dba:	100bf713          	and	a4,s7,256

80013dbe <.L365>:
80013dbe:	c319                	beqz	a4,80013dc4 <.L74>
80013dc0:	dffbfb93          	and	s7,s7,-513

80013dc4 <.L74>:
80013dc4:	011b9613          	sll	a2,s7,0x11
80013dc8:	002bf713          	and	a4,s7,2
80013dcc:	004bf693          	and	a3,s7,4
80013dd0:	08065563          	bgez	a2,80013e5a <.L76>
80013dd4:	cf31                	beqz	a4,80013e30 <.L77>
80013dd6:	007a8713          	add	a4,s5,7
80013dda:	9b61                	and	a4,a4,-8
80013ddc:	4300                	lw	s0,0(a4)
80013dde:	434c                	lw	a1,4(a4)
80013de0:	00870a93          	add	s5,a4,8 # 2008 <__APB_SRAM_segment_size__+0x8>

80013de4 <.L78>:
80013de4:	cea1                	beqz	a3,80013e3c <.L79>
80013de6:	0442                	sll	s0,s0,0x10
80013de8:	8441                	sra	s0,s0,0x10

80013dea <.L351>:
80013dea:	41f45593          	sra	a1,s0,0x1f

80013dee <.L80>:
80013dee:	0405dd63          	bgez	a1,80013e48 <.L82>
80013df2:	00803733          	snez	a4,s0
80013df6:	40b005b3          	neg	a1,a1
80013dfa:	8d99                	sub	a1,a1,a4
80013dfc:	40800433          	neg	s0,s0
80013e00:	02d00c93          	li	s9,45

80013e04 <.L84>:
80013e04:	100bf713          	and	a4,s7,256
80013e08:	db05                	beqz	a4,80013d38 <.L72>
80013e0a:	dffbfb93          	and	s7,s7,-513
80013e0e:	b72d                	j	80013d38 <.L72>

80013e10 <.L49>:
80013e10:	080bf713          	and	a4,s7,128
80013e14:	03000c93          	li	s9,48
80013e18:	f34d                	bnez	a4,80013dba <.L75>
80013e1a:	4c81                	li	s9,0
80013e1c:	bf79                	j	80013dba <.L75>

80013e1e <.L46>:
80013e1e:	100bf713          	and	a4,s7,256
80013e22:	4c81                	li	s9,0
80013e24:	bf69                	j	80013dbe <.L365>

80013e26 <.L51>:
80013e26:	6711                	lui	a4,0x4
80013e28:	00ebebb3          	or	s7,s7,a4
80013e2c:	4c81                	li	s9,0
80013e2e:	bf59                	j	80013dc4 <.L74>

80013e30 <.L77>:
80013e30:	000aa403          	lw	s0,0(s5)
80013e34:	0a91                	add	s5,s5,4
80013e36:	41f45593          	sra	a1,s0,0x1f
80013e3a:	b76d                	j	80013de4 <.L78>

80013e3c <.L79>:
80013e3c:	008bf713          	and	a4,s7,8
80013e40:	d75d                	beqz	a4,80013dee <.L80>
80013e42:	0462                	sll	s0,s0,0x18
80013e44:	8461                	sra	s0,s0,0x18
80013e46:	b755                	j	80013dea <.L351>

80013e48 <.L82>:
80013e48:	020bf713          	and	a4,s7,32
80013e4c:	ef1d                	bnez	a4,80013e8a <.L239>
80013e4e:	040bf713          	and	a4,s7,64
80013e52:	db4d                	beqz	a4,80013e04 <.L84>
80013e54:	02000c93          	li	s9,32
80013e58:	b775                	j	80013e04 <.L84>

80013e5a <.L76>:
80013e5a:	cf09                	beqz	a4,80013e74 <.L85>
80013e5c:	007a8713          	add	a4,s5,7
80013e60:	9b61                	and	a4,a4,-8
80013e62:	4300                	lw	s0,0(a4)
80013e64:	434c                	lw	a1,4(a4)
80013e66:	00870a93          	add	s5,a4,8 # 4008 <__DLM_segment_used_size__+0x8>

80013e6a <.L86>:
80013e6a:	ca91                	beqz	a3,80013e7e <.L87>
80013e6c:	0442                	sll	s0,s0,0x10
80013e6e:	8041                	srl	s0,s0,0x10

80013e70 <.L352>:
80013e70:	4581                	li	a1,0
80013e72:	bf49                	j	80013e04 <.L84>

80013e74 <.L85>:
80013e74:	000aa403          	lw	s0,0(s5)
80013e78:	4581                	li	a1,0
80013e7a:	0a91                	add	s5,s5,4
80013e7c:	b7fd                	j	80013e6a <.L86>

80013e7e <.L87>:
80013e7e:	008bf713          	and	a4,s7,8
80013e82:	d349                	beqz	a4,80013e04 <.L84>
80013e84:	0ff47413          	zext.b	s0,s0
80013e88:	b7e5                	j	80013e70 <.L352>

80013e8a <.L239>:
80013e8a:	02b00c93          	li	s9,43
80013e8e:	bf9d                	j	80013e04 <.L84>

80013e90 <.L39>:
80013e90:	6789                	lui	a5,0x2
80013e92:	00fbebb3          	or	s7,s7,a5

80013e96 <.L54>:
80013e96:	400be913          	or	s2,s7,1024

80013e9a <.L91>:
80013e9a:	00297793          	and	a5,s2,2
80013e9e:	cbb5                	beqz	a5,80013f12 <.L92>
80013ea0:	000aa783          	lw	a5,0(s5)
80013ea4:	1008                	add	a0,sp,32
80013ea6:	004a8413          	add	s0,s5,4
80013eaa:	4398                	lw	a4,0(a5)
80013eac:	8aa2                	mv	s5,s0
80013eae:	d03a                	sw	a4,32(sp)
80013eb0:	43d8                	lw	a4,4(a5)
80013eb2:	d23a                	sw	a4,36(sp)
80013eb4:	4798                	lw	a4,8(a5)
80013eb6:	d43a                	sw	a4,40(sp)
80013eb8:	47dc                	lw	a5,12(a5)
80013eba:	d63e                	sw	a5,44(sp)
80013ebc:	f28ff0ef          	jal	800135e4 <__trunctfsf2>
80013ec0:	8baa                	mv	s7,a0

80013ec2 <.L93>:
80013ec2:	10097793          	and	a5,s2,256
80013ec6:	c3ad                	beqz	a5,80013f28 <.L240>
80013ec8:	e889                	bnez	s1,80013eda <.L94>
80013eca:	6785                	lui	a5,0x1
80013ecc:	c0078793          	add	a5,a5,-1024 # c00 <__NOR_CFG_OPTION_segment_size__>
80013ed0:	00f974b3          	and	s1,s2,a5
80013ed4:	8c9d                	sub	s1,s1,a5
80013ed6:	0014b493          	seqz	s1,s1

80013eda <.L94>:
80013eda:	855e                	mv	a0,s7
80013edc:	d7efc0ef          	jal	8001045a <__SEGGER_RTL_float32_isinf>
80013ee0:	c531                	beqz	a0,80013f2c <.L95>

80013ee2 <.L117>:
80013ee2:	6409                	lui	s0,0x2
80013ee4:	00000593          	li	a1,0
80013ee8:	855e                	mv	a0,s7
80013eea:	00897433          	and	s0,s2,s0
80013eee:	a9efc0ef          	jal	8001018c <__ltsf2>
80013ef2:	3e055963          	bgez	a0,800142e4 <.L341>
80013ef6:	3e040463          	beqz	s0,800142de <.L244>
80013efa:	e8818413          	add	s0,gp,-376 # 8000dd58 <.LC1>
80013efe:	a089                	j	80013f40 <.L122>

80013f00 <.L57>:
80013f00:	6789                	lui	a5,0x2
80013f02:	00fbebb3          	or	s7,s7,a5

80013f06 <.L53>:
80013f06:	6905                	lui	s2,0x1
80013f08:	80090913          	add	s2,s2,-2048 # 800 <__ILM_segment_used_end__+0x3d2>

80013f0c <.L353>:
80013f0c:	012be933          	or	s2,s7,s2
80013f10:	b769                	j	80013e9a <.L91>

80013f12 <.L92>:
80013f12:	007a8793          	add	a5,s5,7
80013f16:	9be1                	and	a5,a5,-8
80013f18:	4388                	lw	a0,0(a5)
80013f1a:	43cc                	lw	a1,4(a5)
80013f1c:	00878a93          	add	s5,a5,8 # 2008 <__APB_SRAM_segment_size__+0x8>
80013f20:	c28fc0ef          	jal	80010348 <__truncdfsf2>
80013f24:	8baa                	mv	s7,a0
80013f26:	bf71                	j	80013ec2 <.L93>

80013f28 <.L240>:
80013f28:	4499                	li	s1,6
80013f2a:	bf45                	j	80013eda <.L94>

80013f2c <.L95>:
80013f2c:	855e                	mv	a0,s7
80013f2e:	d1afc0ef          	jal	80010448 <__SEGGER_RTL_float32_isnan>
80013f32:	cd09                	beqz	a0,80013f4c <.L101>
80013f34:	01291793          	sll	a5,s2,0x12
80013f38:	0007d763          	bgez	a5,80013f46 <.L243>
80013f3c:	ea818413          	add	s0,gp,-344 # 8000dd78 <.LC5>

80013f40 <.L122>:
80013f40:	eff97913          	and	s2,s2,-257
80013f44:	bb61                	j	80013cdc <.L65>

80013f46 <.L243>:
80013f46:	eac18413          	add	s0,gp,-340 # 8000dd7c <.LC6>
80013f4a:	bfdd                	j	80013f40 <.L122>

80013f4c <.L101>:
80013f4c:	855e                	mv	a0,s7
80013f4e:	d1afc0ef          	jal	80010468 <__SEGGER_RTL_float32_isnormal>
80013f52:	e119                	bnez	a0,80013f58 <.L103>
80013f54:	00000b93          	li	s7,0

80013f58 <.L103>:
80013f58:	855e                	mv	a0,s7
80013f5a:	845e                	mv	s0,s7
80013f5c:	eacff0ef          	jal	80013608 <__SEGGER_RTL_float32_signbit>
80013f60:	c519                	beqz	a0,80013f6e <.L104>
80013f62:	80000437          	lui	s0,0x80000
80013f66:	06096913          	or	s2,s2,96
80013f6a:	01744433          	xor	s0,s0,s7

80013f6e <.L104>:
80013f6e:	184c                	add	a1,sp,52
80013f70:	8522                	mv	a0,s0
80013f72:	edeff0ef          	jal	80013650 <frexpf>
80013f76:	5752                	lw	a4,52(sp)
80013f78:	478d                	li	a5,3
80013f7a:	00000593          	li	a1,0
80013f7e:	02e787b3          	mul	a5,a5,a4
80013f82:	4729                	li	a4,10
80013f84:	8522                	mv	a0,s0
80013f86:	8ba2                	mv	s7,s0
80013f88:	02e7c7b3          	div	a5,a5,a4
80013f8c:	da3e                	sw	a5,52(sp)
80013f8e:	d82ff0ef          	jal	80013510 <__eqsf2>
80013f92:	24051063          	bnez	a0,800141d2 <.L105>

80013f96 <.L111>:
80013f96:	6785                	lui	a5,0x1
80013f98:	c0078793          	add	a5,a5,-1024 # c00 <__NOR_CFG_OPTION_segment_size__>
80013f9c:	00f97c33          	and	s8,s2,a5
80013fa0:	40000713          	li	a4,1024
80013fa4:	5552                	lw	a0,52(sp)
80013fa6:	24ec1d63          	bne	s8,a4,80014200 <.L340>

80013faa <.L106>:
80013faa:	02600793          	li	a5,38
80013fae:	30f51f63          	bne	a0,a5,800142cc <.L113>
80013fb2:	08c1a583          	lw	a1,140(gp) # 8000df5c <.Lmerged_single+0x10>
80013fb6:	855e                	mv	a0,s7
80013fb8:	a98ff0ef          	jal	80013250 <__divsf3>

80013fbc <.L354>:
80013fbc:	00000593          	li	a1,0
80013fc0:	8baa                	mv	s7,a0
80013fc2:	842a                	mv	s0,a0
80013fc4:	d4cff0ef          	jal	80013510 <__eqsf2>
80013fc8:	cd39                	beqz	a0,80014026 <.L116>
80013fca:	855e                	mv	a0,s7
80013fcc:	c8efc0ef          	jal	8001045a <__SEGGER_RTL_float32_isinf>
80013fd0:	f00519e3          	bnez	a0,80013ee2 <.L117>
80013fd4:	57d2                	lw	a5,52(sp)
80013fd6:	4701                	li	a4,0

80013fd8 <.L118>:
80013fd8:	c63e                	sw	a5,12(sp)
80013fda:	00178d13          	add	s10,a5,1
80013fde:	0841a583          	lw	a1,132(gp) # 8000df54 <.Lmerged_single+0x8>
80013fe2:	855e                	mv	a0,s7
80013fe4:	cc3a                	sw	a4,24(sp)
80013fe6:	a48fc0ef          	jal	8001022e <__gesf2>
80013fea:	47b2                	lw	a5,12(sp)
80013fec:	4762                	lw	a4,24(sp)
80013fee:	30055763          	bgez	a0,800142fc <.L124>
80013ff2:	c319                	beqz	a4,80013ff8 <.L125>
80013ff4:	845e                	mv	s0,s7
80013ff6:	da3e                	sw	a5,52(sp)

80013ff8 <.L125>:
80013ff8:	0801a703          	lw	a4,128(gp) # 8000df50 <.Lmerged_single+0x4>
80013ffc:	5d52                	lw	s10,52(sp)
80013ffe:	0841ac83          	lw	s9,132(gp) # 8000df54 <.Lmerged_single+0x8>
80014002:	87a2                	mv	a5,s0
80014004:	4681                	li	a3,0
80014006:	c63a                	sw	a4,12(sp)

80014008 <.L126>:
80014008:	45b2                	lw	a1,12(sp)
8001400a:	853e                	mv	a0,a5
8001400c:	ce36                	sw	a3,28(sp)
8001400e:	cc3e                	sw	a5,24(sp)
80014010:	97cfc0ef          	jal	8001018c <__ltsf2>
80014014:	47e2                	lw	a5,24(sp)
80014016:	46f2                	lw	a3,28(sp)
80014018:	fffd0b93          	add	s7,s10,-1
8001401c:	2e054963          	bltz	a0,8001430e <.L127>
80014020:	c299                	beqz	a3,80014026 <.L116>
80014022:	843e                	mv	s0,a5
80014024:	da6a                	sw	s10,52(sp)

80014026 <.L116>:
80014026:	c499                	beqz	s1,80014034 <.L129>
80014028:	6785                	lui	a5,0x1
8001402a:	c0078793          	add	a5,a5,-1024 # c00 <__NOR_CFG_OPTION_segment_size__>
8001402e:	00fc1363          	bne	s8,a5,80014034 <.L129>
80014032:	14fd                	add	s1,s1,-1

80014034 <.L129>:
80014034:	40900533          	neg	a0,s1
80014038:	dabfc0ef          	jal	80010de2 <__SEGGER_RTL_pow10f>
8001403c:	55fd                	li	a1,-1
8001403e:	dceff0ef          	jal	8001360c <ldexpf>
80014042:	85a2                	mv	a1,s0
80014044:	f9bfb0ef          	jal	8000ffde <__addsf3>
80014048:	0841a583          	lw	a1,132(gp) # 8000df54 <.Lmerged_single+0x8>
8001404c:	8baa                	mv	s7,a0
8001404e:	842a                	mv	s0,a0
80014050:	9defc0ef          	jal	8001022e <__gesf2>
80014054:	00054b63          	bltz	a0,8001406a <.L130>
80014058:	57d2                	lw	a5,52(sp)
8001405a:	0841a583          	lw	a1,132(gp) # 8000df54 <.Lmerged_single+0x8>
8001405e:	855e                	mv	a0,s7
80014060:	0785                	add	a5,a5,1
80014062:	da3e                	sw	a5,52(sp)
80014064:	9ecff0ef          	jal	80013250 <__divsf3>
80014068:	842a                	mv	s0,a0

8001406a <.L130>:
8001406a:	c622                	sw	s0,12(sp)
8001406c:	2a049963          	bnez	s1,8001431e <.L132>

80014070 <.L135>:
80014070:	4481                	li	s1,0

80014072 <.L133>:
80014072:	00548793          	add	a5,s1,5
80014076:	7c7d                	lui	s8,0xfffff
80014078:	40fb0b33          	sub	s6,s6,a5
8001407c:	08097793          	and	a5,s2,128
80014080:	7ffc0c13          	add	s8,s8,2047 # fffff7ff <__APB_SRAM_segment_end__+0xbf0d7ff>
80014084:	8fc5                	or	a5,a5,s1
80014086:	01897c33          	and	s8,s2,s8
8001408a:	c391                	beqz	a5,8001408e <.L139>
8001408c:	1b7d                	add	s6,s6,-1

8001408e <.L139>:
8001408e:	01391793          	sll	a5,s2,0x13
80014092:	4d05                	li	s10,1
80014094:	0207dc63          	bgez	a5,800140cc <.L140>
80014098:	5bd2                	lw	s7,52(sp)
8001409a:	470d                	li	a4,3
8001409c:	02ebe733          	rem	a4,s7,a4
800140a0:	c31d                	beqz	a4,800140c6 <.L141>
800140a2:	0709                	add	a4,a4,2
800140a4:	56b5                	li	a3,-19
800140a6:	40e6d733          	sra	a4,a3,a4
800140aa:	8b05                	and	a4,a4,1
800140ac:	2c070663          	beqz	a4,80014378 <.L142>
800140b0:	0841a583          	lw	a1,132(gp) # 8000df54 <.Lmerged_single+0x8>
800140b4:	4532                	lw	a0,12(sp)
800140b6:	1b7d                	add	s6,s6,-1
800140b8:	4d09                	li	s10,2
800140ba:	fd7fe0ef          	jal	80013090 <__mulsf3>
800140be:	fffb8793          	add	a5,s7,-1
800140c2:	842a                	mv	s0,a0
800140c4:	da3e                	sw	a5,52(sp)

800140c6 <.L141>:
800140c6:	0004d363          	bgez	s1,800140cc <.L140>
800140ca:	4481                	li	s1,0

800140cc <.L140>:
800140cc:	06097913          	and	s2,s2,96
800140d0:	00090363          	beqz	s2,800140d6 <.L144>
800140d4:	1b7d                	add	s6,s6,-1

800140d6 <.L144>:
800140d6:	5552                	lw	a0,52(sp)
800140d8:	c7bfc0ef          	jal	80010d52 <abs>
800140dc:	06300793          	li	a5,99
800140e0:	00a7d363          	bge	a5,a0,800140e6 <.L145>
800140e4:	1b7d                	add	s6,s6,-1

800140e6 <.L145>:
800140e6:	8522                	mv	a0,s0
800140e8:	c54ff0ef          	jal	8001353c <__fixunssfdi>
800140ec:	8bae                	mv	s7,a1
800140ee:	8caa                	mv	s9,a0
800140f0:	9aefc0ef          	jal	8001029e <__floatundisf>
800140f4:	85aa                	mv	a1,a0
800140f6:	8522                	mv	a0,s0
800140f8:	edffb0ef          	jal	8000ffd6 <__subsf3>
800140fc:	842a                	mv	s0,a0

800140fe <.L146>:
800140fe:	895a                	mv	s2,s6
80014100:	000b5363          	bgez	s6,80014106 <.L165>
80014104:	4901                	li	s2,0

80014106 <.L165>:
80014106:	210c7793          	and	a5,s8,528
8001410a:	e399                	bnez	a5,80014110 <.L167>

8001410c <.L166>:
8001410c:	2e091d63          	bnez	s2,80014406 <.L168>

80014110 <.L167>:
80014110:	020c7713          	and	a4,s8,32
80014114:	040c7793          	and	a5,s8,64
80014118:	2e070e63          	beqz	a4,80014414 <.L169>
8001411c:	02b00593          	li	a1,43
80014120:	c399                	beqz	a5,80014126 <.L358>
80014122:	02d00593          	li	a1,45

80014126 <.L358>:
80014126:	854e                	mv	a0,s3
80014128:	fc8ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>

8001412c <.L171>:
8001412c:	010c7793          	and	a5,s8,16
80014130:	e399                	bnez	a5,80014136 <.L173>

80014132 <.L172>:
80014132:	2e091663          	bnez	s2,8001441e <.L174>

80014136 <.L173>:
80014136:	80003b37          	lui	s6,0x80003
8001413a:	0a0b0b13          	add	s6,s6,160 # 800030a0 <__SEGGER_RTL_ipow10>

8001413e <.L178>:
8001413e:	1d7d                	add	s10,s10,-1
80014140:	003d1793          	sll	a5,s10,0x3
80014144:	97da                	add	a5,a5,s6
80014146:	4398                	lw	a4,0(a5)
80014148:	43dc                	lw	a5,4(a5)
8001414a:	03000593          	li	a1,48

8001414e <.L175>:
8001414e:	00fbe663          	bltu	s7,a5,8001415a <.L258>
80014152:	2d779d63          	bne	a5,s7,8001442c <.L176>
80014156:	2cecfb63          	bgeu	s9,a4,8001442c <.L176>

8001415a <.L258>:
8001415a:	854e                	mv	a0,s3
8001415c:	f94ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
80014160:	fc0d1fe3          	bnez	s10,8001413e <.L178>
80014164:	6b85                	lui	s7,0x1
80014166:	800b8b93          	add	s7,s7,-2048 # 800 <__ILM_segment_used_end__+0x3d2>
8001416a:	017c7bb3          	and	s7,s8,s7
8001416e:	2e0b9363          	bnez	s7,80014454 <.L179>

80014172 <.L183>:
80014172:	080c7793          	and	a5,s8,128
80014176:	8fc5                	or	a5,a5,s1
80014178:	c3a1                	beqz	a5,800141b8 <.L181>
8001417a:	02e00593          	li	a1,46
8001417e:	854e                	mv	a0,s3
80014180:	f70ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
80014184:	47c1                	li	a5,16
80014186:	8ca6                	mv	s9,s1
80014188:	2c97da63          	bge	a5,s1,8001445c <.L186>
8001418c:	4cc1                	li	s9,16

8001418e <.L187>:
8001418e:	419484b3          	sub	s1,s1,s9
80014192:	8566                	mv	a0,s9
80014194:	000b8563          	beqz	s7,8001419e <.L359>
80014198:	5552                	lw	a0,52(sp)
8001419a:	40ac8533          	sub	a0,s9,a0

8001419e <.L359>:
8001419e:	c45fc0ef          	jal	80010de2 <__SEGGER_RTL_pow10f>
800141a2:	85a2                	mv	a1,s0
800141a4:	eedfe0ef          	jal	80013090 <__mulsf3>
800141a8:	b94ff0ef          	jal	8001353c <__fixunssfdi>
800141ac:	8baa                	mv	s7,a0
800141ae:	842e                	mv	s0,a1

800141b0 <.L193>:
800141b0:	2a0c9a63          	bnez	s9,80014464 <.L194>

800141b4 <.L195>:
800141b4:	2e049563          	bnez	s1,8001449e <.L196>

800141b8 <.L181>:
800141b8:	400c7793          	and	a5,s8,1024
800141bc:	2e079863          	bnez	a5,800144ac <.L184>

800141c0 <.L201>:
800141c0:	a2090ee3          	beqz	s2,80013bfc <.L4>
800141c4:	197d                	add	s2,s2,-1
800141c6:	02000593          	li	a1,32
800141ca:	ae81                	j	8001451a <.L360>

800141cc <.L108>:
800141cc:	57d2                	lw	a5,52(sp)
800141ce:	0785                	add	a5,a5,1
800141d0:	da3e                	sw	a5,52(sp)

800141d2 <.L105>:
800141d2:	5552                	lw	a0,52(sp)
800141d4:	0505                	add	a0,a0,1 # 1001 <__NOR_CFG_OPTION_segment_size__+0x401>
800141d6:	c0dfc0ef          	jal	80010de2 <__SEGGER_RTL_pow10f>
800141da:	85aa                	mv	a1,a0
800141dc:	855e                	mv	a0,s7
800141de:	81efc0ef          	jal	800101fc <__gtsf2>
800141e2:	fea045e3          	bgtz	a0,800141cc <.L108>

800141e6 <.L109>:
800141e6:	5552                	lw	a0,52(sp)
800141e8:	bfbfc0ef          	jal	80010de2 <__SEGGER_RTL_pow10f>
800141ec:	85aa                	mv	a1,a0
800141ee:	855e                	mv	a0,s7
800141f0:	f9dfb0ef          	jal	8001018c <__ltsf2>
800141f4:	da0551e3          	bgez	a0,80013f96 <.L111>
800141f8:	57d2                	lw	a5,52(sp)
800141fa:	17fd                	add	a5,a5,-1
800141fc:	da3e                	sw	a5,52(sp)
800141fe:	b7e5                	j	800141e6 <.L109>

80014200 <.L340>:
80014200:	00fc1763          	bne	s8,a5,8001420e <.L112>
80014204:	da9553e3          	bge	a0,s1,80013faa <.L106>
80014208:	57f1                	li	a5,-4
8001420a:	0cf54163          	blt	a0,a5,800142cc <.L113>

8001420e <.L112>:
8001420e:	08097793          	and	a5,s2,128
80014212:	c63e                	sw	a5,12(sp)
80014214:	40097793          	and	a5,s2,1024
80014218:	c789                	beqz	a5,80014222 <.L147>
8001421a:	47b9                	li	a5,14
8001421c:	16a7da63          	bge	a5,a0,80014390 <.L148>

80014220 <.L153>:
80014220:	4481                	li	s1,0

80014222 <.L147>:
80014222:	57d2                	lw	a5,52(sp)
80014224:	40900533          	neg	a0,s1
80014228:	bff97c13          	and	s8,s2,-1025
8001422c:	ff178713          	add	a4,a5,-15
80014230:	00e55463          	bge	a0,a4,80014238 <.L154>
80014234:	ff078513          	add	a0,a5,-16

80014238 <.L154>:
80014238:	babfc0ef          	jal	80010de2 <__SEGGER_RTL_pow10f>
8001423c:	55fd                	li	a1,-1
8001423e:	bceff0ef          	jal	8001360c <ldexpf>
80014242:	85aa                	mv	a1,a0
80014244:	855e                	mv	a0,s7
80014246:	d99fb0ef          	jal	8000ffde <__addsf3>
8001424a:	8d2a                	mv	s10,a0
8001424c:	842a                	mv	s0,a0
8001424e:	5552                	lw	a0,52(sp)
80014250:	0505                	add	a0,a0,1
80014252:	b91fc0ef          	jal	80010de2 <__SEGGER_RTL_pow10f>
80014256:	85ea                	mv	a1,s10
80014258:	f6ffb0ef          	jal	800101c6 <__lesf2>
8001425c:	00a04563          	bgtz	a0,80014266 <.L156>
80014260:	57d2                	lw	a5,52(sp)
80014262:	0785                	add	a5,a5,1
80014264:	da3e                	sw	a5,52(sp)

80014266 <.L156>:
80014266:	57d2                	lw	a5,52(sp)
80014268:	1807c963          	bltz	a5,800143fa <.L158>
8001426c:	4541                	li	a0,16
8001426e:	16f55863          	bge	a0,a5,800143de <.L159>
80014272:	ff078713          	add	a4,a5,-16
80014276:	8d1d                	sub	a0,a0,a5
80014278:	da3a                	sw	a4,52(sp)
8001427a:	b69fc0ef          	jal	80010de2 <__SEGGER_RTL_pow10f>
8001427e:	85ea                	mv	a1,s10
80014280:	e11fe0ef          	jal	80013090 <__mulsf3>
80014284:	ab8ff0ef          	jal	8001353c <__fixunssfdi>
80014288:	8caa                	mv	s9,a0
8001428a:	8bae                	mv	s7,a1
8001428c:	00000413          	li	s0,0

80014290 <.L160>:
80014290:	800037b7          	lui	a5,0x80003
80014294:	0a078793          	add	a5,a5,160 # 800030a0 <__SEGGER_RTL_ipow10>
80014298:	4d05                	li	s10,1

8001429a <.L161>:
8001429a:	47d8                	lw	a4,12(a5)
8001429c:	07a1                	add	a5,a5,8
8001429e:	00ebe763          	bltu	s7,a4,800142ac <.L257>
800142a2:	17771063          	bne	a4,s7,80014402 <.L162>
800142a6:	4398                	lw	a4,0(a5)
800142a8:	14ecfd63          	bgeu	s9,a4,80014402 <.L162>

800142ac <.L257>:
800142ac:	5752                	lw	a4,52(sp)
800142ae:	009d07b3          	add	a5,s10,s1
800142b2:	97ba                	add	a5,a5,a4
800142b4:	40fb0b33          	sub	s6,s6,a5
800142b8:	47b2                	lw	a5,12(sp)
800142ba:	8fc5                	or	a5,a5,s1
800142bc:	c391                	beqz	a5,800142c0 <.L164>
800142be:	1b7d                	add	s6,s6,-1

800142c0 <.L164>:
800142c0:	06097793          	and	a5,s2,96
800142c4:	e2078de3          	beqz	a5,800140fe <.L146>
800142c8:	1b7d                	add	s6,s6,-1
800142ca:	bd15                	j	800140fe <.L146>

800142cc <.L113>:
800142cc:	40a00533          	neg	a0,a0
800142d0:	b13fc0ef          	jal	80010de2 <__SEGGER_RTL_pow10f>
800142d4:	85aa                	mv	a1,a0
800142d6:	855e                	mv	a0,s7
800142d8:	db9fe0ef          	jal	80013090 <__mulsf3>
800142dc:	b1c5                	j	80013fbc <.L354>

800142de <.L244>:
800142de:	e9018413          	add	s0,gp,-368 # 8000dd60 <.LC2>
800142e2:	b9b9                	j	80013f40 <.L122>

800142e4 <.L341>:
800142e4:	c809                	beqz	s0,800142f6 <.L245>
800142e6:	e9818413          	add	s0,gp,-360 # 8000dd68 <.LC3>

800142ea <.L123>:
800142ea:	02097793          	and	a5,s2,32
800142ee:	c40799e3          	bnez	a5,80013f40 <.L122>
800142f2:	0405                	add	s0,s0,1 # 80000001 <__NONCACHEABLE_RAM_segment_end__+0x3f000001>
800142f4:	b1b1                	j	80013f40 <.L122>

800142f6 <.L245>:
800142f6:	ea018413          	add	s0,gp,-352 # 8000dd70 <.LC4>
800142fa:	bfc5                	j	800142ea <.L123>

800142fc <.L124>:
800142fc:	0841a583          	lw	a1,132(gp) # 8000df54 <.Lmerged_single+0x8>
80014300:	855e                	mv	a0,s7
80014302:	f4ffe0ef          	jal	80013250 <__divsf3>
80014306:	8baa                	mv	s7,a0
80014308:	87ea                	mv	a5,s10
8001430a:	4705                	li	a4,1
8001430c:	b1f1                	j	80013fd8 <.L118>

8001430e <.L127>:
8001430e:	853e                	mv	a0,a5
80014310:	85e6                	mv	a1,s9
80014312:	d7ffe0ef          	jal	80013090 <__mulsf3>
80014316:	87aa                	mv	a5,a0
80014318:	8d5e                	mv	s10,s7
8001431a:	4685                	li	a3,1
8001431c:	b1f5                	j	80014008 <.L126>

8001431e <.L132>:
8001431e:	6785                	lui	a5,0x1
80014320:	88078793          	add	a5,a5,-1920 # 880 <__SHARE_RAM_segment_used_size__+0x58>
80014324:	00f977b3          	and	a5,s2,a5
80014328:	80078793          	add	a5,a5,-2048
8001432c:	d40793e3          	bnez	a5,80014072 <.L133>
80014330:	47c1                	li	a5,16
80014332:	0097d363          	bge	a5,s1,80014338 <.L134>
80014336:	44c1                	li	s1,16

80014338 <.L134>:
80014338:	8526                	mv	a0,s1
8001433a:	aa9fc0ef          	jal	80010de2 <__SEGGER_RTL_pow10f>
8001433e:	85a2                	mv	a1,s0
80014340:	d51fe0ef          	jal	80013090 <__mulsf3>
80014344:	9f8ff0ef          	jal	8001353c <__fixunssfdi>
80014348:	00a5e7b3          	or	a5,a1,a0
8001434c:	8c2a                	mv	s8,a0
8001434e:	8d2e                	mv	s10,a1
80014350:	d20780e3          	beqz	a5,80014070 <.L135>

80014354 <.L357>:
80014354:	4629                	li	a2,10
80014356:	4681                	li	a3,0
80014358:	dc6fc0ef          	jal	8001091e <__umoddi3>
8001435c:	8d4d                	or	a0,a0,a1
8001435e:	d0051ae3          	bnez	a0,80014072 <.L133>
80014362:	8562                	mv	a0,s8
80014364:	85ea                	mv	a1,s10
80014366:	4629                	li	a2,10
80014368:	4681                	li	a3,0
8001436a:	99cfc0ef          	jal	80010506 <__udivdi3>
8001436e:	14fd                	add	s1,s1,-1
80014370:	8c2a                	mv	s8,a0
80014372:	8d2e                	mv	s10,a1
80014374:	f0e5                	bnez	s1,80014354 <.L357>
80014376:	b9ed                	j	80014070 <.L135>

80014378 <.L142>:
80014378:	0881a583          	lw	a1,136(gp) # 8000df58 <.Lmerged_single+0xc>
8001437c:	4532                	lw	a0,12(sp)
8001437e:	1b79                	add	s6,s6,-2
80014380:	4d0d                	li	s10,3
80014382:	d0ffe0ef          	jal	80013090 <__mulsf3>
80014386:	ffeb8793          	add	a5,s7,-2
8001438a:	842a                	mv	s0,a0
8001438c:	da3e                	sw	a5,52(sp)
8001438e:	bb25                	j	800140c6 <.L141>

80014390 <.L148>:
80014390:	0505                	add	a0,a0,1
80014392:	8c89                	sub	s1,s1,a0
80014394:	47c1                	li	a5,16
80014396:	0097d363          	bge	a5,s1,8001439c <.L149>
8001439a:	44c1                	li	s1,16

8001439c <.L149>:
8001439c:	08097793          	and	a5,s2,128
800143a0:	e80791e3          	bnez	a5,80014222 <.L147>
800143a4:	07c1ac03          	lw	s8,124(gp) # 8000df4c <.Lmerged_single>
800143a8:	0841a403          	lw	s0,132(gp) # 8000df54 <.Lmerged_single+0x8>

800143ac <.L150>:
800143ac:	e6048ae3          	beqz	s1,80014220 <.L153>
800143b0:	8526                	mv	a0,s1
800143b2:	a31fc0ef          	jal	80010de2 <__SEGGER_RTL_pow10f>
800143b6:	85aa                	mv	a1,a0
800143b8:	855e                	mv	a0,s7
800143ba:	cd7fe0ef          	jal	80013090 <__mulsf3>
800143be:	85e2                	mv	a1,s8
800143c0:	c1ffb0ef          	jal	8000ffde <__addsf3>
800143c4:	8b6fc0ef          	jal	8001047a <floorf>
800143c8:	85a2                	mv	a1,s0
800143ca:	ab2ff0ef          	jal	8001367c <fmodf>
800143ce:	00000593          	li	a1,0
800143d2:	93eff0ef          	jal	80013510 <__eqsf2>
800143d6:	e40516e3          	bnez	a0,80014222 <.L147>
800143da:	14fd                	add	s1,s1,-1
800143dc:	bfc1                	j	800143ac <.L150>

800143de <.L159>:
800143de:	856a                	mv	a0,s10
800143e0:	da02                	sw	zero,52(sp)
800143e2:	95aff0ef          	jal	8001353c <__fixunssfdi>
800143e6:	8bae                	mv	s7,a1
800143e8:	8caa                	mv	s9,a0
800143ea:	eb5fb0ef          	jal	8001029e <__floatundisf>
800143ee:	85aa                	mv	a1,a0
800143f0:	856a                	mv	a0,s10
800143f2:	be5fb0ef          	jal	8000ffd6 <__subsf3>
800143f6:	842a                	mv	s0,a0
800143f8:	bd61                	j	80014290 <.L160>

800143fa <.L158>:
800143fa:	da02                	sw	zero,52(sp)
800143fc:	4c81                	li	s9,0
800143fe:	4b81                	li	s7,0
80014400:	bd41                	j	80014290 <.L160>

80014402 <.L162>:
80014402:	0d05                	add	s10,s10,1
80014404:	bd59                	j	8001429a <.L161>

80014406 <.L168>:
80014406:	02000593          	li	a1,32
8001440a:	854e                	mv	a0,s3
8001440c:	197d                	add	s2,s2,-1
8001440e:	ce2ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
80014412:	b9ed                	j	8001410c <.L166>

80014414 <.L169>:
80014414:	d0078ce3          	beqz	a5,8001412c <.L171>
80014418:	02000593          	li	a1,32
8001441c:	b329                	j	80014126 <.L358>

8001441e <.L174>:
8001441e:	03000593          	li	a1,48
80014422:	854e                	mv	a0,s3
80014424:	197d                	add	s2,s2,-1
80014426:	ccaff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
8001442a:	b321                	j	80014132 <.L172>

8001442c <.L176>:
8001442c:	40ec86b3          	sub	a3,s9,a4
80014430:	00dcb633          	sltu	a2,s9,a3
80014434:	0585                	add	a1,a1,1
80014436:	40fb8bb3          	sub	s7,s7,a5
8001443a:	0ff5f593          	zext.b	a1,a1
8001443e:	8cb6                	mv	s9,a3
80014440:	40cb8bb3          	sub	s7,s7,a2
80014444:	b329                	j	8001414e <.L175>

80014446 <.L182>:
80014446:	17fd                	add	a5,a5,-1
80014448:	03000593          	li	a1,48
8001444c:	854e                	mv	a0,s3
8001444e:	da3e                	sw	a5,52(sp)
80014450:	ca0ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>

80014454 <.L179>:
80014454:	57d2                	lw	a5,52(sp)
80014456:	fef048e3          	bgtz	a5,80014446 <.L182>
8001445a:	bb21                	j	80014172 <.L183>

8001445c <.L186>:
8001445c:	d204d9e3          	bgez	s1,8001418e <.L187>
80014460:	4c81                	li	s9,0
80014462:	b335                	j	8001418e <.L187>

80014464 <.L194>:
80014464:	1cfd                	add	s9,s9,-1
80014466:	003c9793          	sll	a5,s9,0x3
8001446a:	97da                	add	a5,a5,s6
8001446c:	4398                	lw	a4,0(a5)
8001446e:	43dc                	lw	a5,4(a5)
80014470:	03000593          	li	a1,48

80014474 <.L190>:
80014474:	00f46663          	bltu	s0,a5,80014480 <.L259>
80014478:	00879863          	bne	a5,s0,80014488 <.L191>
8001447c:	00ebf663          	bgeu	s7,a4,80014488 <.L191>

80014480 <.L259>:
80014480:	854e                	mv	a0,s3
80014482:	c6eff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
80014486:	b32d                	j	800141b0 <.L193>

80014488 <.L191>:
80014488:	40eb86b3          	sub	a3,s7,a4
8001448c:	00dbb633          	sltu	a2,s7,a3
80014490:	0585                	add	a1,a1,1
80014492:	8c1d                	sub	s0,s0,a5
80014494:	0ff5f593          	zext.b	a1,a1
80014498:	8bb6                	mv	s7,a3
8001449a:	8c11                	sub	s0,s0,a2
8001449c:	bfe1                	j	80014474 <.L190>

8001449e <.L196>:
8001449e:	03000593          	li	a1,48
800144a2:	854e                	mv	a0,s3
800144a4:	14fd                	add	s1,s1,-1
800144a6:	c4aff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
800144aa:	b329                	j	800141b4 <.L195>

800144ac <.L184>:
800144ac:	012c1793          	sll	a5,s8,0x12
800144b0:	06500593          	li	a1,101
800144b4:	0007d463          	bgez	a5,800144bc <.L197>
800144b8:	04500593          	li	a1,69

800144bc <.L197>:
800144bc:	854e                	mv	a0,s3
800144be:	c32ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
800144c2:	57d2                	lw	a5,52(sp)
800144c4:	0407df63          	bgez	a5,80014522 <.L198>
800144c8:	02d00593          	li	a1,45
800144cc:	854e                	mv	a0,s3
800144ce:	c22ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
800144d2:	57d2                	lw	a5,52(sp)
800144d4:	40f007b3          	neg	a5,a5
800144d8:	da3e                	sw	a5,52(sp)

800144da <.L199>:
800144da:	55d2                	lw	a1,52(sp)
800144dc:	06300793          	li	a5,99
800144e0:	00b7df63          	bge	a5,a1,800144fe <.L200>
800144e4:	06400413          	li	s0,100
800144e8:	0285c5b3          	div	a1,a1,s0
800144ec:	854e                	mv	a0,s3
800144ee:	03058593          	add	a1,a1,48
800144f2:	bfeff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
800144f6:	57d2                	lw	a5,52(sp)
800144f8:	0287e7b3          	rem	a5,a5,s0
800144fc:	da3e                	sw	a5,52(sp)

800144fe <.L200>:
800144fe:	55d2                	lw	a1,52(sp)
80014500:	4429                	li	s0,10
80014502:	854e                	mv	a0,s3
80014504:	0285c5b3          	div	a1,a1,s0
80014508:	03058593          	add	a1,a1,48
8001450c:	be4ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
80014510:	55d2                	lw	a1,52(sp)
80014512:	0285e5b3          	rem	a1,a1,s0
80014516:	03058593          	add	a1,a1,48

8001451a <.L360>:
8001451a:	854e                	mv	a0,s3
8001451c:	bd4ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
80014520:	b145                	j	800141c0 <.L201>

80014522 <.L198>:
80014522:	02b00593          	li	a1,43
80014526:	854e                	mv	a0,s3
80014528:	bc8ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
8001452c:	b77d                	j	800144da <.L199>

8001452e <.L205>:
8001452e:	6d21                	lui	s10,0x8
80014530:	892e                	mv	s2,a1
80014532:	4c01                	li	s8,0
80014534:	01abfd33          	and	s10,s7,s10
80014538:	470d                	li	a4,3
8001453a:	02c00813          	li	a6,44

8001453e <.L208>:
8001453e:	012467b3          	or	a5,s0,s2
80014542:	c7b5                	beqz	a5,800145ae <.L206>
80014544:	000d0d63          	beqz	s10,8001455e <.L214>
80014548:	003c7793          	and	a5,s8,3
8001454c:	00e79963          	bne	a5,a4,8001455e <.L214>
80014550:	030c0793          	add	a5,s8,48
80014554:	1018                	add	a4,sp,32
80014556:	97ba                	add	a5,a5,a4
80014558:	ff078423          	sb	a6,-24(a5)
8001455c:	0c05                	add	s8,s8,1

8001455e <.L214>:
8001455e:	1018                	add	a4,sp,32
80014560:	030c0793          	add	a5,s8,48
80014564:	97ba                	add	a5,a5,a4
80014566:	4629                	li	a2,10
80014568:	4681                	li	a3,0
8001456a:	8522                	mv	a0,s0
8001456c:	85ca                	mv	a1,s2
8001456e:	c63e                	sw	a5,12(sp)
80014570:	baefc0ef          	jal	8001091e <__umoddi3>
80014574:	47b2                	lw	a5,12(sp)
80014576:	03050513          	add	a0,a0,48
8001457a:	85ca                	mv	a1,s2
8001457c:	fea78423          	sb	a0,-24(a5)
80014580:	4629                	li	a2,10
80014582:	8522                	mv	a0,s0
80014584:	4681                	li	a3,0
80014586:	f81fb0ef          	jal	80010506 <__udivdi3>
8001458a:	0c05                	add	s8,s8,1
8001458c:	842a                	mv	s0,a0
8001458e:	892e                	mv	s2,a1
80014590:	02c00813          	li	a6,44
80014594:	470d                	li	a4,3
80014596:	b765                	j	8001453e <.L208>

80014598 <.L204>:
80014598:	6709                	lui	a4,0x2
8001459a:	4c01                	li	s8,0
8001459c:	00ebf733          	and	a4,s7,a4
800145a0:	e6018693          	add	a3,gp,-416 # 8000dd30 <__SEGGER_RTL_hex_lc>
800145a4:	e7018613          	add	a2,gp,-400 # 8000dd40 <__SEGGER_RTL_hex_uc>

800145a8 <.L209>:
800145a8:	00b467b3          	or	a5,s0,a1
800145ac:	e38d                	bnez	a5,800145ce <.L212>

800145ae <.L206>:
800145ae:	418484b3          	sub	s1,s1,s8
800145b2:	0004d363          	bgez	s1,800145b8 <.L216>
800145b6:	4481                	li	s1,0

800145b8 <.L216>:
800145b8:	409b0b33          	sub	s6,s6,s1
800145bc:	0ff00793          	li	a5,255
800145c0:	418b0b33          	sub	s6,s6,s8
800145c4:	0397f863          	bgeu	a5,s9,800145f4 <.L217>
800145c8:	1b7d                	add	s6,s6,-1

800145ca <.L218>:
800145ca:	1b7d                	add	s6,s6,-1
800145cc:	a035                	j	800145f8 <.L219>

800145ce <.L212>:
800145ce:	00f47793          	and	a5,s0,15
800145d2:	cf19                	beqz	a4,800145f0 <.L210>
800145d4:	97b2                	add	a5,a5,a2

800145d6 <.L361>:
800145d6:	0007c783          	lbu	a5,0(a5)
800145da:	1828                	add	a0,sp,56
800145dc:	9562                	add	a0,a0,s8
800145de:	00f50023          	sb	a5,0(a0)
800145e2:	8011                	srl	s0,s0,0x4
800145e4:	01c59793          	sll	a5,a1,0x1c
800145e8:	0c05                	add	s8,s8,1
800145ea:	8c5d                	or	s0,s0,a5
800145ec:	8191                	srl	a1,a1,0x4
800145ee:	bf6d                	j	800145a8 <.L209>

800145f0 <.L210>:
800145f0:	97b6                	add	a5,a5,a3
800145f2:	b7d5                	j	800145d6 <.L361>

800145f4 <.L217>:
800145f4:	fc0c9be3          	bnez	s9,800145ca <.L218>

800145f8 <.L219>:
800145f8:	200bf793          	and	a5,s7,512
800145fc:	e799                	bnez	a5,8001460a <.L220>
800145fe:	865a                	mv	a2,s6
80014600:	85de                	mv	a1,s7
80014602:	854e                	mv	a0,s3
80014604:	853fc0ef          	jal	80010e56 <__SEGGER_RTL_pre_padding>
80014608:	4b01                	li	s6,0

8001460a <.L220>:
8001460a:	0ff00793          	li	a5,255
8001460e:	0197fc63          	bgeu	a5,s9,80014626 <.L221>
80014612:	03000593          	li	a1,48
80014616:	854e                	mv	a0,s3
80014618:	ad8ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>

8001461c <.L222>:
8001461c:	85e6                	mv	a1,s9
8001461e:	854e                	mv	a0,s3
80014620:	ad0ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
80014624:	a019                	j	8001462a <.L223>

80014626 <.L221>:
80014626:	fe0c9be3          	bnez	s9,8001461c <.L222>

8001462a <.L223>:
8001462a:	865a                	mv	a2,s6
8001462c:	85de                	mv	a1,s7
8001462e:	854e                	mv	a0,s3
80014630:	827fc0ef          	jal	80010e56 <__SEGGER_RTL_pre_padding>
80014634:	8626                	mv	a2,s1
80014636:	03000593          	li	a1,48
8001463a:	854e                	mv	a0,s3
8001463c:	b50ff0ef          	jal	8001398c <__SEGGER_RTL_print_padding>

80014640 <.L224>:
80014640:	1c7d                	add	s8,s8,-1
80014642:	e40c4c63          	bltz	s8,80013c9a <.L371>
80014646:	183c                	add	a5,sp,56
80014648:	97e2                	add	a5,a5,s8
8001464a:	0007c583          	lbu	a1,0(a5)
8001464e:	854e                	mv	a0,s3
80014650:	aa0ff0ef          	jal	800138f0 <__SEGGER_RTL_putc>
80014654:	b7f5                	j	80014640 <.L224>

80014656 <.L34>:
80014656:	07800713          	li	a4,120
8001465a:	daf76163          	bltu	a4,a5,80013bfc <.L4>

8001465e <.L38>:
8001465e:	fa878713          	add	a4,a5,-88
80014662:	0ff77713          	zext.b	a4,a4
80014666:	02000693          	li	a3,32
8001466a:	d8e6e963          	bltu	a3,a4,80013bfc <.L4>
8001466e:	46d2                	lw	a3,20(sp)
80014670:	070a                	sll	a4,a4,0x2
80014672:	9736                	add	a4,a4,a3
80014674:	4318                	lw	a4,0(a4)
80014676:	8702                	jr	a4

Disassembly of section .text.libc.__SEGGER_RTL_ascii_isctype:

80014678 <__SEGGER_RTL_ascii_isctype>:
80014678:	07f00793          	li	a5,127
8001467c:	02a7e063          	bltu	a5,a0,8001469c <.L3>
80014680:	ffc18793          	add	a5,gp,-4 # 8000decc <__SEGGER_RTL_ascii_ctype_map>
80014684:	953e                	add	a0,a0,a5
80014686:	8000f7b7          	lui	a5,0x8000f
8001468a:	92c78793          	add	a5,a5,-1748 # 8000e92c <__SEGGER_RTL_ascii_ctype_mask>
8001468e:	95be                	add	a1,a1,a5
80014690:	00054503          	lbu	a0,0(a0)
80014694:	0005c783          	lbu	a5,0(a1)
80014698:	8d7d                	and	a0,a0,a5
8001469a:	8082                	ret

8001469c <.L3>:
8001469c:	4501                	li	a0,0
8001469e:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_tolower:

800146a0 <__SEGGER_RTL_ascii_tolower>:
800146a0:	fbf50713          	add	a4,a0,-65
800146a4:	47e5                	li	a5,25
800146a6:	00e7e463          	bltu	a5,a4,800146ae <.L7>
800146aa:	02050513          	add	a0,a0,32

800146ae <.L7>:
800146ae:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_iswctype:

800146b0 <__SEGGER_RTL_ascii_iswctype>:
800146b0:	07f00793          	li	a5,127
800146b4:	02a7e063          	bltu	a5,a0,800146d4 <.L10>
800146b8:	ffc18793          	add	a5,gp,-4 # 8000decc <__SEGGER_RTL_ascii_ctype_map>
800146bc:	953e                	add	a0,a0,a5
800146be:	8000f7b7          	lui	a5,0x8000f
800146c2:	92c78793          	add	a5,a5,-1748 # 8000e92c <__SEGGER_RTL_ascii_ctype_mask>
800146c6:	95be                	add	a1,a1,a5
800146c8:	00054503          	lbu	a0,0(a0)
800146cc:	0005c783          	lbu	a5,0(a1)
800146d0:	8d7d                	and	a0,a0,a5
800146d2:	8082                	ret

800146d4 <.L10>:
800146d4:	4501                	li	a0,0
800146d6:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_towlower:

800146d8 <__SEGGER_RTL_ascii_towlower>:
800146d8:	fbf50713          	add	a4,a0,-65
800146dc:	47e5                	li	a5,25
800146de:	00e7e463          	bltu	a5,a4,800146e6 <.L14>
800146e2:	02050513          	add	a0,a0,32

800146e6 <.L14>:
800146e6:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_ascii_wctomb:

800146e8 <__SEGGER_RTL_ascii_wctomb>:
800146e8:	07f00793          	li	a5,127
800146ec:	00b7e663          	bltu	a5,a1,800146f8 <.L66>
800146f0:	00b50023          	sb	a1,0(a0)
800146f4:	4505                	li	a0,1
800146f6:	8082                	ret

800146f8 <.L66>:
800146f8:	5579                	li	a0,-2
800146fa:	8082                	ret

Disassembly of section .text.libc.__SEGGER_RTL_current_locale:

800146fc <__SEGGER_RTL_current_locale>:
800146fc:	83c22503          	lw	a0,-1988(tp) # fffff83c <__APB_SRAM_segment_end__+0xbf0d83c>
80014700:	e119                	bnez	a0,80014706 <.L155>
80014702:	80020513          	add	a0,tp,-2048 # fffff800 <__APB_SRAM_segment_end__+0xbf0d800>

80014706 <.L155>:
80014706:	8082                	ret

Disassembly of section .segger.init.__SEGGER_init_zero:

80014bac <__SEGGER_init_zero>:
80014bac:	4008                	lw	a0,0(s0)
80014bae:	404c                	lw	a1,4(s0)
80014bb0:	0421                	add	s0,s0,8
80014bb2:	c591                	beqz	a1,80014bbe <.L__SEGGER_init_zero_Done>

80014bb4 <.L__SEGGER_init_zero_Loop>:
80014bb4:	00050023          	sb	zero,0(a0)
80014bb8:	0505                	add	a0,a0,1
80014bba:	15fd                	add	a1,a1,-1
80014bbc:	fde5                	bnez	a1,80014bb4 <.L__SEGGER_init_zero_Loop>

80014bbe <.L__SEGGER_init_zero_Done>:
80014bbe:	8082                	ret

Disassembly of section .segger.init.__SEGGER_init_copy:

80014bc0 <__SEGGER_init_copy>:
80014bc0:	4008                	lw	a0,0(s0)
80014bc2:	404c                	lw	a1,4(s0)
80014bc4:	4410                	lw	a2,8(s0)
80014bc6:	0431                	add	s0,s0,12
80014bc8:	ca09                	beqz	a2,80014bda <.L__SEGGER_init_copy_Done>

80014bca <.L__SEGGER_init_copy_Loop>:
80014bca:	00058683          	lb	a3,0(a1)
80014bce:	00d50023          	sb	a3,0(a0)
80014bd2:	0505                	add	a0,a0,1
80014bd4:	0585                	add	a1,a1,1
80014bd6:	167d                	add	a2,a2,-1
80014bd8:	fa6d                	bnez	a2,80014bca <.L__SEGGER_init_copy_Loop>

80014bda <.L__SEGGER_init_copy_Done>:
80014bda:	8082                	ret
