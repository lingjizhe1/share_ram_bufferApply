
F:/HPM_MCU/sdk_env-main/hpm_sdk/samples/mytest/share_ramTest/core1/hpm6750evkmini_flash_sdram_xip_debug/output/demo.elf:     file format elf32-littleriscv


Disassembly of section .start:

00000000 <_start>:

_start:
    /* Initialize global pointer */
    .option push
    .option norelax
    la gp, __global_pointer$
   0:	01151197          	auipc	gp,0x1151
   4:	80018193          	add	gp,gp,-2048 # 1150800 <__global_pointer$>
    la tp, __thread_pointer$
   8:	01150217          	auipc	tp,0x1150
   c:	1d020213          	add	tp,tp,464 # 11501d8 <timer_cb>
    .option pop

    /* reset mstatus to 0*/
    csrrw x0, mstatus, x0
  10:	30001073          	csrw	mstatus,zero
    /* Initialize FCSR */
    fscsr zero
#endif

    /* Enable LMM1 clock */
    la t0, 0xF4000800
  14:	f40012b7          	lui	t0,0xf4001
  18:	80028293          	add	t0,t0,-2048 # f4000800 <__share_mem_end__+0xf2e80800>
    lw t1, 0(t0)
  1c:	0002a303          	lw	t1,0(t0)
    ori t1, t1, 0x80
  20:	08036313          	or	t1,t1,128
    sw t1, 0(t0)
  24:	0062a023          	sw	t1,0(t0)
    mv sp, t0
    call _init_ext_ram
#endif

    /* Initialize stack pointer */
    la t0, _stack
  28:	00088297          	auipc	t0,0x88
  2c:	fd828293          	add	t0,t0,-40 # 88000 <_stack>
    mv sp, t0
  30:	8116                	mv	sp,t0

#ifdef CONFIG_NOT_ENABLE_ICACHE
    call l1c_ic_disable
#else
    call l1c_ic_enable
  32:	7c5020ef          	jal	2ff6 <l1c_ic_enable>
#endif
#ifdef CONFIG_NOT_ENABLE_DCACHE
    call l1c_dc_invalidate_all
    call l1c_dc_disable
#else
    call l1c_dc_enable
  36:	78d020ef          	jal	2fc2 <l1c_dc_enable>
    call l1c_dc_invalidate_all
  3a:	7eb020ef          	jal	3024 <l1c_dc_invalidate_all>

    /*
     * Initialize LMA/VMA sections.
     * Relocation for any sections that need to be copied from LMA to VMA.
     */
    call c_startup
  3e:	53b020ef          	jal	2d78 <c_startup>
    la t1, __SEGGER_RTL_init_heap
    jalr t1
#endif

    /* Do global constructors */
    call __libc_init_array
  42:	41d020ef          	jal	2c5e <__libc_init_array>

#ifndef NO_CLEANUP_AT_START
    /* clean up */
    call _clean_up
  46:	487020ef          	jal	2ccc <_clean_up>
    #define HANDLER_TRAP irq_handler_trap
#endif

#if !defined(USE_NONVECTOR_MODE) || (USE_NONVECTOR_MODE == 0)
    /* Initial machine trap-vector Base */
    la t0, __vector_table
  4a:	60000293          	li	t0,1536
    csrw mtvec, t0
  4e:	30529073          	csrw	mtvec,t0

    /* Enable vectored external PLIC interrupt */
    csrsi CSR_MMISC_CTL, 2
  52:	7d016073          	csrs	0x7d0,2
    /* Disable vectored external PLIC interrupt */
    csrci CSR_MMISC_CTL, 2
#endif

    /* System reset handler */
    call reset_handler
  56:	711020ef          	jal	2f66 <reset_handler>

    /* Infinite loop, if returned accidentally */
1:    j 1b
  5a:	a001                	j	5a <_start+0x5a>

0000005c <exit>:

    .weak exit
exit:
1:    j 1b
  5c:	a001                	j	5c <exit>
	...

Disassembly of section .vectors:

00000200 <nmi_handler>:

    .section .isr_vector, "ax"
    .weak nmi_handler
nmi_handler:
1:    j 1b
 200:	a001                	j	200 <nmi_handler>
 202:	0001                	nop

00000204 <default_irq_handler>:
#else

.weak default_irq_handler
.align 2
default_irq_handler:
1:    j 1b
 204:	a001                	j	204 <default_irq_handler>
	...

00000208 <irq_handler_trap>:
#if defined(__ICCRISCV__) && (IRQ_HANDLER_TRAP_AS_ISR == 1)
extern int __vector_table[];
HPM_ATTR_MACHINE_INTERRUPT
#endif
void irq_handler_trap(void)
{
 208:	7175                	add	sp,sp,-144
 20a:	c706                	sw	ra,140(sp)
 20c:	c516                	sw	t0,136(sp)
 20e:	c31a                	sw	t1,132(sp)
 210:	c11e                	sw	t2,128(sp)
 212:	deaa                	sw	a0,124(sp)
 214:	dcae                	sw	a1,120(sp)
 216:	dab2                	sw	a2,116(sp)
 218:	d8b6                	sw	a3,112(sp)
 21a:	d6ba                	sw	a4,108(sp)
 21c:	d4be                	sw	a5,104(sp)
 21e:	d2c2                	sw	a6,100(sp)
 220:	d0c6                	sw	a7,96(sp)
 222:	cef2                	sw	t3,92(sp)
 224:	ccf6                	sw	t4,88(sp)
 226:	cafa                	sw	t5,84(sp)
 228:	c8fe                	sw	t6,80(sp)
    long mcause = read_csr(CSR_MCAUSE);
 22a:	342027f3          	csrr	a5,mcause
 22e:	c4be                	sw	a5,72(sp)
 230:	47a6                	lw	a5,72(sp)
 232:	c2be                	sw	a5,68(sp)
    long mepc = read_csr(CSR_MEPC);
 234:	341027f3          	csrr	a5,mepc
 238:	c0be                	sw	a5,64(sp)
 23a:	4786                	lw	a5,64(sp)
 23c:	c6be                	sw	a5,76(sp)
    long mstatus = read_csr(CSR_MSTATUS);
 23e:	300027f3          	csrr	a5,mstatus
 242:	de3e                	sw	a5,60(sp)
 244:	57f2                	lw	a5,60(sp)
 246:	dc3e                	sw	a5,56(sp)
    int ucode = read_csr(CSR_UCODE);
#endif
#ifdef __riscv_flen
    int fcsr = read_fcsr();
#endif
    int mcctlbeginaddr = read_csr(CSR_MCCTLBEGINADDR);
 248:	7cb027f3          	csrr	a5,0x7cb
 24c:	da3e                	sw	a5,52(sp)
 24e:	57d2                	lw	a5,52(sp)
 250:	d83e                	sw	a5,48(sp)
    int mcctldata = read_csr(CSR_MCCTLDATA);
 252:	7cd027f3          	csrr	a5,0x7cd
 256:	d63e                	sw	a5,44(sp)
 258:	57b2                	lw	a5,44(sp)
 25a:	d43e                	sw	a5,40(sp)
#else
    __asm volatile("" : : : "a7", "a0", "a1", "a2", "a3");
#endif

    /* Do your trap handling */
    if ((mcause & CSR_MCAUSE_INTERRUPT_MASK) && ((mcause & CSR_MCAUSE_EXCEPTION_CODE_MASK) == IRQ_M_TIMER)) {
 25c:	4796                	lw	a5,68(sp)
 25e:	0007dc63          	bgez	a5,276 <irq_handler_trap+0x6e>
 262:	4716                	lw	a4,68(sp)
 264:	6785                	lui	a5,0x1
 266:	17fd                	add	a5,a5,-1 # fff <__adddf3+0x4a5>
 268:	8f7d                	and	a4,a4,a5
 26a:	479d                	li	a5,7
 26c:	00f71563          	bne	a4,a5,276 <irq_handler_trap+0x6e>
        /* Machine timer interrupt */
        mchtmr_isr();
 270:	50f020ef          	jal	2f7e <mchtmr_isr>
 274:	a045                	j	314 <irq_handler_trap+0x10c>
            __plic_complete_irq(HPM_PLIC_BASE, HPM_PLIC_TARGET_M_MODE, irq_index);
        }
    }
#endif

    else if ((mcause & CSR_MCAUSE_INTERRUPT_MASK) && ((mcause & CSR_MCAUSE_EXCEPTION_CODE_MASK) == IRQ_M_SOFT)) {
 276:	4796                	lw	a5,68(sp)
 278:	0607d263          	bgez	a5,2dc <irq_handler_trap+0xd4>
 27c:	4716                	lw	a4,68(sp)
 27e:	6785                	lui	a5,0x1
 280:	17fd                	add	a5,a5,-1 # fff <__adddf3+0x4a5>
 282:	8f7d                	and	a4,a4,a5
 284:	478d                	li	a5,3
 286:	04f71b63          	bne	a4,a5,2dc <irq_handler_trap+0xd4>
 28a:	e64007b7          	lui	a5,0xe6400
 28e:	ca3e                	sw	a5,20(sp)
 290:	c802                	sw	zero,16(sp)
 */
ATTR_ALWAYS_INLINE static inline uint32_t __plic_claim_irq(uint32_t base, uint32_t target)
{
    volatile uint32_t *claim_addr = (volatile uint32_t *)(base +
            HPM_PLIC_CLAIM_OFFSET +
            (target << HPM_PLIC_CLAIM_SHIFT_PER_TARGET));
 292:	47c2                	lw	a5,16(sp)
 294:	00c79713          	sll	a4,a5,0xc
            HPM_PLIC_CLAIM_OFFSET +
 298:	47d2                	lw	a5,20(sp)
 29a:	973e                	add	a4,a4,a5
 29c:	002007b7          	lui	a5,0x200
 2a0:	0791                	add	a5,a5,4 # 200004 <_stack+0x178004>
 2a2:	97ba                	add	a5,a5,a4
    volatile uint32_t *claim_addr = (volatile uint32_t *)(base +
 2a4:	c63e                	sw	a5,12(sp)
    return *claim_addr;
 2a6:	47b2                	lw	a5,12(sp)
 2a8:	439c                	lw	a5,0(a5)
 *
 */
ATTR_ALWAYS_INLINE static inline void intc_m_claim_swi(void)
{
    __plic_claim_irq(HPM_PLICSW_BASE, 0);
}
 2aa:	0001                	nop
        /* Machine SWI interrupt */
        intc_m_claim_swi();
        swi_isr();
 2ac:	4d7020ef          	jal	2f82 <swi_isr>
 2b0:	e64007b7          	lui	a5,0xe6400
 2b4:	d23e                	sw	a5,36(sp)
 2b6:	d002                	sw	zero,32(sp)
 2b8:	4785                	li	a5,1
 2ba:	ce3e                	sw	a5,28(sp)
                                                          uint32_t target,
                                                          uint32_t irq)
{
    volatile uint32_t *claim_addr = (volatile uint32_t *)(base +
            HPM_PLIC_CLAIM_OFFSET +
            (target << HPM_PLIC_CLAIM_SHIFT_PER_TARGET));
 2bc:	5782                	lw	a5,32(sp)
 2be:	00c79713          	sll	a4,a5,0xc
            HPM_PLIC_CLAIM_OFFSET +
 2c2:	5792                	lw	a5,36(sp)
 2c4:	973e                	add	a4,a4,a5
 2c6:	002007b7          	lui	a5,0x200
 2ca:	0791                	add	a5,a5,4 # 200004 <_stack+0x178004>
 2cc:	97ba                	add	a5,a5,a4
    volatile uint32_t *claim_addr = (volatile uint32_t *)(base +
 2ce:	cc3e                	sw	a5,24(sp)
    *claim_addr = irq;
 2d0:	47e2                	lw	a5,24(sp)
 2d2:	4772                	lw	a4,28(sp)
 2d4:	c398                	sw	a4,0(a5)
}
 2d6:	0001                	nop
 *
 */
ATTR_ALWAYS_INLINE static inline void intc_m_complete_swi(void)
{
    __plic_complete_irq(HPM_PLICSW_BASE, HPM_PLIC_TARGET_M_MODE, PLICSWI);
}
 2d8:	0001                	nop
        intc_m_complete_swi();
 2da:	a82d                	j	314 <irq_handler_trap+0x10c>
    } else if (!(mcause & CSR_MCAUSE_INTERRUPT_MASK) && ((mcause & CSR_MCAUSE_EXCEPTION_CODE_MASK) == MCAUSE_ECALL_FROM_MACHINE_MODE)) {
 2dc:	4796                	lw	a5,68(sp)
 2de:	0207c663          	bltz	a5,30a <irq_handler_trap+0x102>
 2e2:	4716                	lw	a4,68(sp)
 2e4:	6785                	lui	a5,0x1
 2e6:	17fd                	add	a5,a5,-1 # fff <__adddf3+0x4a5>
 2e8:	8f7d                	and	a4,a4,a5
 2ea:	47ad                	li	a5,11
 2ec:	00f71f63          	bne	a4,a5,30a <irq_handler_trap+0x102>
        /* Machine Syscal call */
        __asm volatile(
 2f0:	678d                	lui	a5,0x3
 2f2:	f8678793          	add	a5,a5,-122 # 2f86 <syscall_handler>
 2f6:	8736                	mv	a4,a3
 2f8:	86b2                	mv	a3,a2
 2fa:	862e                	mv	a2,a1
 2fc:	85aa                	mv	a1,a0
 2fe:	8546                	mv	a0,a7
 300:	9782                	jalr	a5
        "mv a0, a7\n"
        #endif
        "jalr %0\n"
        : : "r"(syscall_handler) : "a4"
        );
        mepc += 4;
 302:	47b6                	lw	a5,76(sp)
 304:	0791                	add	a5,a5,4
 306:	c6be                	sw	a5,76(sp)
 308:	a031                	j	314 <irq_handler_trap+0x10c>
    } else {
        mepc = exception_handler(mcause, mepc);
 30a:	45b6                	lw	a1,76(sp)
 30c:	4516                	lw	a0,68(sp)
 30e:	48b020ef          	jal	2f98 <exception_handler>
 312:	c6aa                	sw	a0,76(sp)
    }

    /* Restore CSR */
    write_csr(CSR_MSTATUS, mstatus);
 314:	57e2                	lw	a5,56(sp)
 316:	30079073          	csrw	mstatus,a5
    write_csr(CSR_MEPC, mepc);
 31a:	47b6                	lw	a5,76(sp)
 31c:	34179073          	csrw	mepc,a5
    write_csr(CSR_UCODE, ucode);
#endif
#ifdef __riscv_flen
    write_fcsr(fcsr);
#endif
    write_csr(CSR_MCCTLDATA, mcctldata);
 320:	57a2                	lw	a5,40(sp)
 322:	7cd79073          	csrw	0x7cd,a5
    write_csr(CSR_MCCTLBEGINADDR, mcctlbeginaddr);
 326:	57c2                	lw	a5,48(sp)
 328:	7cb79073          	csrw	0x7cb,a5
}
 32c:	0001                	nop
 32e:	40ba                	lw	ra,140(sp)
 330:	42aa                	lw	t0,136(sp)
 332:	431a                	lw	t1,132(sp)
 334:	438a                	lw	t2,128(sp)
 336:	5576                	lw	a0,124(sp)
 338:	55e6                	lw	a1,120(sp)
 33a:	5656                	lw	a2,116(sp)
 33c:	56c6                	lw	a3,112(sp)
 33e:	5736                	lw	a4,108(sp)
 340:	57a6                	lw	a5,104(sp)
 342:	5816                	lw	a6,100(sp)
 344:	5886                	lw	a7,96(sp)
 346:	4e76                	lw	t3,92(sp)
 348:	4ee6                	lw	t4,88(sp)
 34a:	4f56                	lw	t5,84(sp)
 34c:	4fc6                	lw	t6,80(sp)
 34e:	6149                	add	sp,sp,144
 350:	30200073          	mret

00000354 <board_timer_isr>:

#if !defined(NO_BOARD_TIMER_SUPPORT) || !NO_BOARD_TIMER_SUPPORT
static board_timer_cb timer_cb;
SDK_DECLARE_EXT_ISR_M(BOARD_CALLBACK_TIMER_IRQ, board_timer_isr)
void board_timer_isr(void)
{
 354:	1141                	add	sp,sp,-16
 356:	c606                	sw	ra,12(sp)
    if (gptmr_check_status(BOARD_CALLBACK_TIMER, GPTMR_CH_RLD_STAT_MASK(BOARD_CALLBACK_TIMER_CH))) {
 358:	45c1                	li	a1,16
 35a:	f301c537          	lui	a0,0xf301c
 35e:	625020ef          	jal	3182 <gptmr_check_status>
 362:	87aa                	mv	a5,a0
 364:	cb89                	beqz	a5,376 <board_timer_isr+0x22>
        gptmr_clear_status(BOARD_CALLBACK_TIMER, GPTMR_CH_RLD_STAT_MASK(BOARD_CALLBACK_TIMER_CH));
 366:	45c1                	li	a1,16
 368:	f301c537          	lui	a0,0xf301c
 36c:	63b020ef          	jal	31a6 <gptmr_clear_status>
        timer_cb();
 370:	9d81a783          	lw	a5,-1576(gp) # 11501d8 <timer_cb>
 374:	9782                	jalr	a5
    }
}
 376:	0001                	nop
 378:	40b2                	lw	ra,12(sp)
 37a:	0141                	add	sp,sp,16
 37c:	8082                	ret
 37e:	0001                	nop

00000380 <default_isr_67>:
SDK_DECLARE_EXT_ISR_M(BOARD_CALLBACK_TIMER_IRQ, board_timer_isr)
 380:	711d                	add	sp,sp,-96
 382:	c006                	sw	ra,0(sp)
 384:	c216                	sw	t0,4(sp)
 386:	c41a                	sw	t1,8(sp)
 388:	c61e                	sw	t2,12(sp)
 38a:	c826                	sw	s1,16(sp)
 38c:	ca2a                	sw	a0,20(sp)
 38e:	cc2e                	sw	a1,24(sp)
 390:	ce32                	sw	a2,28(sp)
 392:	d036                	sw	a3,32(sp)
 394:	d23a                	sw	a4,36(sp)
 396:	d43e                	sw	a5,40(sp)
 398:	d642                	sw	a6,44(sp)
 39a:	d846                	sw	a7,48(sp)
 39c:	da4a                	sw	s2,52(sp)
 39e:	dc4e                	sw	s3,56(sp)
 3a0:	de52                	sw	s4,60(sp)
 3a2:	c0d6                	sw	s5,64(sp)
 3a4:	c2da                	sw	s6,68(sp)
 3a6:	c4f2                	sw	t3,72(sp)
 3a8:	c6f6                	sw	t4,76(sp)
 3aa:	c8fa                	sw	t5,80(sp)
 3ac:	cafe                	sw	t6,84(sp)
 3ae:	34102973          	csrr	s2,mepc
 3b2:	300029f3          	csrr	s3,mstatus
 3b6:	7cb02af3          	csrr	s5,0x7cb
 3ba:	7cd02b73          	csrr	s6,0x7cd
 3be:	30046073          	csrs	mstatus,8
 3c2:	00000317          	auipc	t1,0x0
 3c6:	f9230313          	add	t1,t1,-110 # 354 <board_timer_isr>
 3ca:	9302                	jalr	t1
 3cc:	30047073          	csrc	mstatus,8
 3d0:	e4200737          	lui	a4,0xe4200
 3d4:	04300693          	li	a3,67
 3d8:	c354                	sw	a3,4(a4)
 3da:	30099073          	csrw	mstatus,s3
 3de:	34191073          	csrw	mepc,s2
 3e2:	7cdb1073          	csrw	0x7cd,s6
 3e6:	7cba9073          	csrw	0x7cb,s5
 3ea:	4082                	lw	ra,0(sp)
 3ec:	4292                	lw	t0,4(sp)
 3ee:	4322                	lw	t1,8(sp)
 3f0:	43b2                	lw	t2,12(sp)
 3f2:	44c2                	lw	s1,16(sp)
 3f4:	4552                	lw	a0,20(sp)
 3f6:	45e2                	lw	a1,24(sp)
 3f8:	4672                	lw	a2,28(sp)
 3fa:	5682                	lw	a3,32(sp)
 3fc:	5712                	lw	a4,36(sp)
 3fe:	57a2                	lw	a5,40(sp)
 400:	5832                	lw	a6,44(sp)
 402:	58c2                	lw	a7,48(sp)
 404:	5952                	lw	s2,52(sp)
 406:	59e2                	lw	s3,56(sp)
 408:	5a72                	lw	s4,60(sp)
 40a:	4a86                	lw	s5,64(sp)
 40c:	4b16                	lw	s6,68(sp)
 40e:	4e26                	lw	t3,72(sp)
 410:	4eb6                	lw	t4,76(sp)
 412:	4f46                	lw	t5,80(sp)
 414:	4fd6                	lw	t6,84(sp)
 416:	6125                	add	sp,sp,96
 418:	0cc0000f          	fence	io,io
 41c:	30200073          	mret
	...

00000600 <__vector_table>:
 600:	0208                	add	a0,sp,256
 602:	0000                	unimp
 604:	0204                	add	s1,sp,256
 606:	0000                	unimp
 608:	0204                	add	s1,sp,256
 60a:	0000                	unimp
 60c:	0204                	add	s1,sp,256
 60e:	0000                	unimp
 610:	0204                	add	s1,sp,256
 612:	0000                	unimp
 614:	0204                	add	s1,sp,256
 616:	0000                	unimp
 618:	0204                	add	s1,sp,256
 61a:	0000                	unimp
 61c:	0204                	add	s1,sp,256
 61e:	0000                	unimp
 620:	0204                	add	s1,sp,256
 622:	0000                	unimp
 624:	0204                	add	s1,sp,256
 626:	0000                	unimp
 628:	0204                	add	s1,sp,256
 62a:	0000                	unimp
 62c:	0204                	add	s1,sp,256
 62e:	0000                	unimp
 630:	0204                	add	s1,sp,256
 632:	0000                	unimp
 634:	0204                	add	s1,sp,256
 636:	0000                	unimp
 638:	0204                	add	s1,sp,256
 63a:	0000                	unimp
 63c:	0204                	add	s1,sp,256
 63e:	0000                	unimp
 640:	0204                	add	s1,sp,256
 642:	0000                	unimp
 644:	0204                	add	s1,sp,256
 646:	0000                	unimp
 648:	0204                	add	s1,sp,256
 64a:	0000                	unimp
 64c:	0204                	add	s1,sp,256
 64e:	0000                	unimp
 650:	0204                	add	s1,sp,256
 652:	0000                	unimp
 654:	0204                	add	s1,sp,256
 656:	0000                	unimp
 658:	0204                	add	s1,sp,256
 65a:	0000                	unimp
 65c:	0204                	add	s1,sp,256
 65e:	0000                	unimp
 660:	0204                	add	s1,sp,256
 662:	0000                	unimp
 664:	0204                	add	s1,sp,256
 666:	0000                	unimp
 668:	0204                	add	s1,sp,256
 66a:	0000                	unimp
 66c:	0204                	add	s1,sp,256
 66e:	0000                	unimp
 670:	0204                	add	s1,sp,256
 672:	0000                	unimp
 674:	0204                	add	s1,sp,256
 676:	0000                	unimp
 678:	0204                	add	s1,sp,256
 67a:	0000                	unimp
 67c:	0204                	add	s1,sp,256
 67e:	0000                	unimp
 680:	0204                	add	s1,sp,256
 682:	0000                	unimp
 684:	0204                	add	s1,sp,256
 686:	0000                	unimp
 688:	0204                	add	s1,sp,256
 68a:	0000                	unimp
 68c:	0204                	add	s1,sp,256
 68e:	0000                	unimp
 690:	0204                	add	s1,sp,256
 692:	0000                	unimp
 694:	0204                	add	s1,sp,256
 696:	0000                	unimp
 698:	0204                	add	s1,sp,256
 69a:	0000                	unimp
 69c:	0204                	add	s1,sp,256
 69e:	0000                	unimp
 6a0:	0204                	add	s1,sp,256
 6a2:	0000                	unimp
 6a4:	0204                	add	s1,sp,256
 6a6:	0000                	unimp
 6a8:	0204                	add	s1,sp,256
 6aa:	0000                	unimp
 6ac:	0204                	add	s1,sp,256
 6ae:	0000                	unimp
 6b0:	0204                	add	s1,sp,256
 6b2:	0000                	unimp
 6b4:	0204                	add	s1,sp,256
 6b6:	0000                	unimp
 6b8:	0204                	add	s1,sp,256
 6ba:	0000                	unimp
 6bc:	0204                	add	s1,sp,256
 6be:	0000                	unimp
 6c0:	0204                	add	s1,sp,256
 6c2:	0000                	unimp
 6c4:	0204                	add	s1,sp,256
 6c6:	0000                	unimp
 6c8:	0204                	add	s1,sp,256
 6ca:	0000                	unimp
 6cc:	0204                	add	s1,sp,256
 6ce:	0000                	unimp
 6d0:	0204                	add	s1,sp,256
 6d2:	0000                	unimp
 6d4:	0204                	add	s1,sp,256
 6d6:	0000                	unimp
 6d8:	0204                	add	s1,sp,256
 6da:	0000                	unimp
 6dc:	0204                	add	s1,sp,256
 6de:	0000                	unimp
 6e0:	0204                	add	s1,sp,256
 6e2:	0000                	unimp
 6e4:	0204                	add	s1,sp,256
 6e6:	0000                	unimp
 6e8:	0204                	add	s1,sp,256
 6ea:	0000                	unimp
 6ec:	0204                	add	s1,sp,256
 6ee:	0000                	unimp
 6f0:	0204                	add	s1,sp,256
 6f2:	0000                	unimp
 6f4:	0204                	add	s1,sp,256
 6f6:	0000                	unimp
 6f8:	0204                	add	s1,sp,256
 6fa:	0000                	unimp
 6fc:	0204                	add	s1,sp,256
 6fe:	0000                	unimp
 700:	0204                	add	s1,sp,256
 702:	0000                	unimp
 704:	0204                	add	s1,sp,256
 706:	0000                	unimp
 708:	0204                	add	s1,sp,256
 70a:	0000                	unimp
 70c:	0380                	add	s0,sp,448
 70e:	0000                	unimp
 710:	0204                	add	s1,sp,256
 712:	0000                	unimp
 714:	0204                	add	s1,sp,256
 716:	0000                	unimp
 718:	0204                	add	s1,sp,256
 71a:	0000                	unimp
 71c:	0204                	add	s1,sp,256
 71e:	0000                	unimp
 720:	0204                	add	s1,sp,256
 722:	0000                	unimp
 724:	0204                	add	s1,sp,256
 726:	0000                	unimp
 728:	0204                	add	s1,sp,256
 72a:	0000                	unimp
 72c:	0204                	add	s1,sp,256
 72e:	0000                	unimp
 730:	0204                	add	s1,sp,256
 732:	0000                	unimp
 734:	0204                	add	s1,sp,256
 736:	0000                	unimp
 738:	0204                	add	s1,sp,256
 73a:	0000                	unimp
 73c:	0204                	add	s1,sp,256
 73e:	0000                	unimp
 740:	0204                	add	s1,sp,256
 742:	0000                	unimp
 744:	0204                	add	s1,sp,256
 746:	0000                	unimp
 748:	0204                	add	s1,sp,256
 74a:	0000                	unimp
 74c:	0204                	add	s1,sp,256
 74e:	0000                	unimp
 750:	0204                	add	s1,sp,256
 752:	0000                	unimp
 754:	0204                	add	s1,sp,256
 756:	0000                	unimp
 758:	0204                	add	s1,sp,256
 75a:	0000                	unimp
 75c:	0204                	add	s1,sp,256
 75e:	0000                	unimp
 760:	0204                	add	s1,sp,256
 762:	0000                	unimp
 764:	0204                	add	s1,sp,256
 766:	0000                	unimp
 768:	0204                	add	s1,sp,256
 76a:	0000                	unimp
 76c:	0204                	add	s1,sp,256
 76e:	0000                	unimp
 770:	0204                	add	s1,sp,256
 772:	0000                	unimp
 774:	0204                	add	s1,sp,256
 776:	0000                	unimp
 778:	0204                	add	s1,sp,256
 77a:	0000                	unimp
 77c:	0204                	add	s1,sp,256
 77e:	0000                	unimp
 780:	0204                	add	s1,sp,256
 782:	0000                	unimp
 784:	0204                	add	s1,sp,256
 786:	0000                	unimp
 788:	0204                	add	s1,sp,256
 78a:	0000                	unimp
 78c:	0204                	add	s1,sp,256
 78e:	0000                	unimp
 790:	0204                	add	s1,sp,256
 792:	0000                	unimp
 794:	0204                	add	s1,sp,256
 796:	0000                	unimp
 798:	0204                	add	s1,sp,256
 79a:	0000                	unimp
 79c:	0204                	add	s1,sp,256
 79e:	0000                	unimp
 7a0:	0204                	add	s1,sp,256
 7a2:	0000                	unimp
 7a4:	0204                	add	s1,sp,256
 7a6:	0000                	unimp
 7a8:	0204                	add	s1,sp,256
 7aa:	0000                	unimp
 7ac:	0204                	add	s1,sp,256
 7ae:	0000                	unimp
 7b0:	0204                	add	s1,sp,256
 7b2:	0000                	unimp
 7b4:	0204                	add	s1,sp,256
 7b6:	0000                	unimp
 7b8:	0204                	add	s1,sp,256
 7ba:	0000                	unimp
 7bc:	0204                	add	s1,sp,256
 7be:	0000                	unimp
 7c0:	0204                	add	s1,sp,256
 7c2:	0000                	unimp
 7c4:	0204                	add	s1,sp,256
 7c6:	0000                	unimp
 7c8:	0204                	add	s1,sp,256
 7ca:	0000                	unimp
 7cc:	0204                	add	s1,sp,256
 7ce:	0000                	unimp
 7d0:	0204                	add	s1,sp,256
 7d2:	0000                	unimp
 7d4:	0204                	add	s1,sp,256
 7d6:	0000                	unimp
 7d8:	0204                	add	s1,sp,256
 7da:	0000                	unimp
 7dc:	0204                	add	s1,sp,256
 7de:	0000                	unimp
 7e0:	0204                	add	s1,sp,256
 7e2:	0000                	unimp
 7e4:	0204                	add	s1,sp,256
 7e6:	0000                	unimp
 7e8:	0204                	add	s1,sp,256
 7ea:	0000                	unimp
 7ec:	0204                	add	s1,sp,256
 7ee:	0000                	unimp
 7f0:	0204                	add	s1,sp,256
 7f2:	0000                	unimp
 7f4:	0204                	add	s1,sp,256
 7f6:	0000                	unimp
 7f8:	0204                	add	s1,sp,256
 7fa:	0000                	unimp
 7fc:	0204                	add	s1,sp,256
	...

Disassembly of section .text:

00000800 <__udivdi3>:
     800:	88aa                	mv	a7,a0
     802:	832e                	mv	t1,a1
     804:	8732                	mv	a4,a2
     806:	882a                	mv	a6,a0
     808:	87ae                	mv	a5,a1
     80a:	20069563          	bnez	a3,a14 <__udivdi3+0x214>
     80e:	65a9                	lui	a1,0xa
     810:	adc58593          	add	a1,a1,-1316 # 9adc <__clz_tab>
     814:	0cc37163          	bgeu	t1,a2,8d6 <__udivdi3+0xd6>
     818:	66c1                	lui	a3,0x10
     81a:	0ad67763          	bgeu	a2,a3,8c8 <__udivdi3+0xc8>
     81e:	10063693          	sltiu	a3,a2,256
     822:	0016b693          	seqz	a3,a3
     826:	068e                	sll	a3,a3,0x3
     828:	00d65533          	srl	a0,a2,a3
     82c:	95aa                	add	a1,a1,a0
     82e:	0005c583          	lbu	a1,0(a1)
     832:	02000513          	li	a0,32
     836:	96ae                	add	a3,a3,a1
     838:	40d505b3          	sub	a1,a0,a3
     83c:	00d50b63          	beq	a0,a3,852 <__udivdi3+0x52>
     840:	00b317b3          	sll	a5,t1,a1
     844:	00d8d6b3          	srl	a3,a7,a3
     848:	00b61733          	sll	a4,a2,a1
     84c:	8fd5                	or	a5,a5,a3
     84e:	00b89833          	sll	a6,a7,a1
     852:	01075593          	srl	a1,a4,0x10
     856:	02b7d333          	divu	t1,a5,a1
     85a:	01071613          	sll	a2,a4,0x10
     85e:	8241                	srl	a2,a2,0x10
     860:	02b7f7b3          	remu	a5,a5,a1
     864:	851a                	mv	a0,t1
     866:	026608b3          	mul	a7,a2,t1
     86a:	01079693          	sll	a3,a5,0x10
     86e:	01085793          	srl	a5,a6,0x10
     872:	8fd5                	or	a5,a5,a3
     874:	0117fc63          	bgeu	a5,a7,88c <__udivdi3+0x8c>
     878:	97ba                	add	a5,a5,a4
     87a:	fff30513          	add	a0,t1,-1
     87e:	00e7e763          	bltu	a5,a4,88c <__udivdi3+0x8c>
     882:	0117f563          	bgeu	a5,a7,88c <__udivdi3+0x8c>
     886:	ffe30513          	add	a0,t1,-2
     88a:	97ba                	add	a5,a5,a4
     88c:	411787b3          	sub	a5,a5,a7
     890:	02b7d8b3          	divu	a7,a5,a1
     894:	0842                	sll	a6,a6,0x10
     896:	01085813          	srl	a6,a6,0x10
     89a:	02b7f7b3          	remu	a5,a5,a1
     89e:	031606b3          	mul	a3,a2,a7
     8a2:	07c2                	sll	a5,a5,0x10
     8a4:	00f86833          	or	a6,a6,a5
     8a8:	87c6                	mv	a5,a7
     8aa:	00d87b63          	bgeu	a6,a3,8c0 <__udivdi3+0xc0>
     8ae:	983a                	add	a6,a6,a4
     8b0:	fff88793          	add	a5,a7,-1
     8b4:	00e86663          	bltu	a6,a4,8c0 <__udivdi3+0xc0>
     8b8:	00d87463          	bgeu	a6,a3,8c0 <__udivdi3+0xc0>
     8bc:	ffe88793          	add	a5,a7,-2
     8c0:	0542                	sll	a0,a0,0x10
     8c2:	8d5d                	or	a0,a0,a5
     8c4:	4581                	li	a1,0
     8c6:	8082                	ret
     8c8:	01000537          	lui	a0,0x1000
     8cc:	46e1                	li	a3,24
     8ce:	f4a67de3          	bgeu	a2,a0,828 <__udivdi3+0x28>
     8d2:	46c1                	li	a3,16
     8d4:	bf91                	j	828 <__udivdi3+0x28>
     8d6:	4681                	li	a3,0
     8d8:	ca09                	beqz	a2,8ea <__udivdi3+0xea>
     8da:	67c1                	lui	a5,0x10
     8dc:	08f67f63          	bgeu	a2,a5,97a <__udivdi3+0x17a>
     8e0:	10063693          	sltiu	a3,a2,256
     8e4:	0016b693          	seqz	a3,a3
     8e8:	068e                	sll	a3,a3,0x3
     8ea:	00d657b3          	srl	a5,a2,a3
     8ee:	95be                	add	a1,a1,a5
     8f0:	0005c783          	lbu	a5,0(a1)
     8f4:	97b6                	add	a5,a5,a3
     8f6:	02000693          	li	a3,32
     8fa:	40f685b3          	sub	a1,a3,a5
     8fe:	08f69563          	bne	a3,a5,988 <__udivdi3+0x188>
     902:	40c307b3          	sub	a5,t1,a2
     906:	4585                	li	a1,1
     908:	01075893          	srl	a7,a4,0x10
     90c:	0317de33          	divu	t3,a5,a7
     910:	01071613          	sll	a2,a4,0x10
     914:	8241                	srl	a2,a2,0x10
     916:	01085693          	srl	a3,a6,0x10
     91a:	0317f7b3          	remu	a5,a5,a7
     91e:	8572                	mv	a0,t3
     920:	03c60333          	mul	t1,a2,t3
     924:	07c2                	sll	a5,a5,0x10
     926:	8fd5                	or	a5,a5,a3
     928:	0067fc63          	bgeu	a5,t1,940 <__udivdi3+0x140>
     92c:	97ba                	add	a5,a5,a4
     92e:	fffe0513          	add	a0,t3,-1
     932:	00e7e763          	bltu	a5,a4,940 <__udivdi3+0x140>
     936:	0067f563          	bgeu	a5,t1,940 <__udivdi3+0x140>
     93a:	ffee0513          	add	a0,t3,-2
     93e:	97ba                	add	a5,a5,a4
     940:	406787b3          	sub	a5,a5,t1
     944:	0317d333          	divu	t1,a5,a7
     948:	0842                	sll	a6,a6,0x10
     94a:	01085813          	srl	a6,a6,0x10
     94e:	0317f7b3          	remu	a5,a5,a7
     952:	026606b3          	mul	a3,a2,t1
     956:	07c2                	sll	a5,a5,0x10
     958:	00f86833          	or	a6,a6,a5
     95c:	879a                	mv	a5,t1
     95e:	00d87b63          	bgeu	a6,a3,974 <__udivdi3+0x174>
     962:	983a                	add	a6,a6,a4
     964:	fff30793          	add	a5,t1,-1
     968:	00e86663          	bltu	a6,a4,974 <__udivdi3+0x174>
     96c:	00d87463          	bgeu	a6,a3,974 <__udivdi3+0x174>
     970:	ffe30793          	add	a5,t1,-2
     974:	0542                	sll	a0,a0,0x10
     976:	8d5d                	or	a0,a0,a5
     978:	8082                	ret
     97a:	010007b7          	lui	a5,0x1000
     97e:	46e1                	li	a3,24
     980:	f6f675e3          	bgeu	a2,a5,8ea <__udivdi3+0xea>
     984:	46c1                	li	a3,16
     986:	b795                	j	8ea <__udivdi3+0xea>
     988:	00b61733          	sll	a4,a2,a1
     98c:	00f356b3          	srl	a3,t1,a5
     990:	01075513          	srl	a0,a4,0x10
     994:	00b31333          	sll	t1,t1,a1
     998:	00f8d7b3          	srl	a5,a7,a5
     99c:	0067e7b3          	or	a5,a5,t1
     9a0:	02a6d333          	divu	t1,a3,a0
     9a4:	01071613          	sll	a2,a4,0x10
     9a8:	8241                	srl	a2,a2,0x10
     9aa:	00b89833          	sll	a6,a7,a1
     9ae:	02a6f6b3          	remu	a3,a3,a0
     9b2:	026608b3          	mul	a7,a2,t1
     9b6:	01069593          	sll	a1,a3,0x10
     9ba:	0107d693          	srl	a3,a5,0x10
     9be:	8ecd                	or	a3,a3,a1
     9c0:	859a                	mv	a1,t1
     9c2:	0116fc63          	bgeu	a3,a7,9da <__udivdi3+0x1da>
     9c6:	96ba                	add	a3,a3,a4
     9c8:	fff30593          	add	a1,t1,-1
     9cc:	00e6e763          	bltu	a3,a4,9da <__udivdi3+0x1da>
     9d0:	0116f563          	bgeu	a3,a7,9da <__udivdi3+0x1da>
     9d4:	ffe30593          	add	a1,t1,-2
     9d8:	96ba                	add	a3,a3,a4
     9da:	411686b3          	sub	a3,a3,a7
     9de:	02a6d8b3          	divu	a7,a3,a0
     9e2:	07c2                	sll	a5,a5,0x10
     9e4:	83c1                	srl	a5,a5,0x10
     9e6:	02a6f6b3          	remu	a3,a3,a0
     9ea:	03160633          	mul	a2,a2,a7
     9ee:	06c2                	sll	a3,a3,0x10
     9f0:	8fd5                	or	a5,a5,a3
     9f2:	86c6                	mv	a3,a7
     9f4:	00c7fc63          	bgeu	a5,a2,a0c <__udivdi3+0x20c>
     9f8:	97ba                	add	a5,a5,a4
     9fa:	fff88693          	add	a3,a7,-1
     9fe:	00e7e763          	bltu	a5,a4,a0c <__udivdi3+0x20c>
     a02:	00c7f563          	bgeu	a5,a2,a0c <__udivdi3+0x20c>
     a06:	ffe88693          	add	a3,a7,-2
     a0a:	97ba                	add	a5,a5,a4
     a0c:	05c2                	sll	a1,a1,0x10
     a0e:	8f91                	sub	a5,a5,a2
     a10:	8dd5                	or	a1,a1,a3
     a12:	bddd                	j	908 <__udivdi3+0x108>
     a14:	14d5e063          	bltu	a1,a3,b54 <__udivdi3+0x354>
     a18:	67c1                	lui	a5,0x10
     a1a:	02f6fe63          	bgeu	a3,a5,a56 <__udivdi3+0x256>
     a1e:	1006b713          	sltiu	a4,a3,256
     a22:	00173713          	seqz	a4,a4
     a26:	070e                	sll	a4,a4,0x3
     a28:	67a9                	lui	a5,0xa
     a2a:	00e6d5b3          	srl	a1,a3,a4
     a2e:	adc78793          	add	a5,a5,-1316 # 9adc <__clz_tab>
     a32:	97ae                	add	a5,a5,a1
     a34:	0007c783          	lbu	a5,0(a5)
     a38:	97ba                	add	a5,a5,a4
     a3a:	02000713          	li	a4,32
     a3e:	40f705b3          	sub	a1,a4,a5
     a42:	02f71163          	bne	a4,a5,a64 <__udivdi3+0x264>
     a46:	4505                	li	a0,1
     a48:	e666efe3          	bltu	a3,t1,8c6 <__udivdi3+0xc6>
     a4c:	00c8b533          	sltu	a0,a7,a2
     a50:	00153513          	seqz	a0,a0
     a54:	8082                	ret
     a56:	010007b7          	lui	a5,0x1000
     a5a:	4761                	li	a4,24
     a5c:	fcf6f6e3          	bgeu	a3,a5,a28 <__udivdi3+0x228>
     a60:	4741                	li	a4,16
     a62:	b7d9                	j	a28 <__udivdi3+0x228>
     a64:	00f65733          	srl	a4,a2,a5
     a68:	00b696b3          	sll	a3,a3,a1
     a6c:	8ed9                	or	a3,a3,a4
     a6e:	00f35733          	srl	a4,t1,a5
     a72:	00b31333          	sll	t1,t1,a1
     a76:	00f8d7b3          	srl	a5,a7,a5
     a7a:	0067e7b3          	or	a5,a5,t1
     a7e:	0106d313          	srl	t1,a3,0x10
     a82:	02675eb3          	divu	t4,a4,t1
     a86:	01069813          	sll	a6,a3,0x10
     a8a:	01085813          	srl	a6,a6,0x10
     a8e:	00b61633          	sll	a2,a2,a1
     a92:	02677733          	remu	a4,a4,t1
     a96:	03d80e33          	mul	t3,a6,t4
     a9a:	01071513          	sll	a0,a4,0x10
     a9e:	0107d713          	srl	a4,a5,0x10
     aa2:	8f49                	or	a4,a4,a0
     aa4:	8576                	mv	a0,t4
     aa6:	01c77c63          	bgeu	a4,t3,abe <__udivdi3+0x2be>
     aaa:	9736                	add	a4,a4,a3
     aac:	fffe8513          	add	a0,t4,-1
     ab0:	00d76763          	bltu	a4,a3,abe <__udivdi3+0x2be>
     ab4:	01c77563          	bgeu	a4,t3,abe <__udivdi3+0x2be>
     ab8:	ffee8513          	add	a0,t4,-2
     abc:	9736                	add	a4,a4,a3
     abe:	41c70733          	sub	a4,a4,t3
     ac2:	02675e33          	divu	t3,a4,t1
     ac6:	07c2                	sll	a5,a5,0x10
     ac8:	83c1                	srl	a5,a5,0x10
     aca:	02677733          	remu	a4,a4,t1
     ace:	03c80833          	mul	a6,a6,t3
     ad2:	0742                	sll	a4,a4,0x10
     ad4:	8fd9                	or	a5,a5,a4
     ad6:	8772                	mv	a4,t3
     ad8:	0107fc63          	bgeu	a5,a6,af0 <__udivdi3+0x2f0>
     adc:	97b6                	add	a5,a5,a3
     ade:	fffe0713          	add	a4,t3,-1
     ae2:	00d7e763          	bltu	a5,a3,af0 <__udivdi3+0x2f0>
     ae6:	0107f563          	bgeu	a5,a6,af0 <__udivdi3+0x2f0>
     aea:	ffee0713          	add	a4,t3,-2
     aee:	97b6                	add	a5,a5,a3
     af0:	0542                	sll	a0,a0,0x10
     af2:	6e41                	lui	t3,0x10
     af4:	8d59                	or	a0,a0,a4
     af6:	fffe0693          	add	a3,t3,-1 # ffff <__fast_load_addr__+0x5a9f>
     afa:	00d57733          	and	a4,a0,a3
     afe:	410787b3          	sub	a5,a5,a6
     b02:	8ef1                	and	a3,a3,a2
     b04:	01055813          	srl	a6,a0,0x10
     b08:	8241                	srl	a2,a2,0x10
     b0a:	02d70333          	mul	t1,a4,a3
     b0e:	02d806b3          	mul	a3,a6,a3
     b12:	02c70733          	mul	a4,a4,a2
     b16:	02c80833          	mul	a6,a6,a2
     b1a:	00d70633          	add	a2,a4,a3
     b1e:	01035713          	srl	a4,t1,0x10
     b22:	9732                	add	a4,a4,a2
     b24:	00d77363          	bgeu	a4,a3,b2a <__udivdi3+0x32a>
     b28:	9872                	add	a6,a6,t3
     b2a:	01075693          	srl	a3,a4,0x10
     b2e:	96c2                	add	a3,a3,a6
     b30:	02d7e063          	bltu	a5,a3,b50 <__udivdi3+0x350>
     b34:	d8d798e3          	bne	a5,a3,8c4 <__udivdi3+0xc4>
     b38:	67c1                	lui	a5,0x10
     b3a:	17fd                	add	a5,a5,-1 # ffff <__fast_load_addr__+0x5a9f>
     b3c:	8f7d                	and	a4,a4,a5
     b3e:	0742                	sll	a4,a4,0x10
     b40:	00f37333          	and	t1,t1,a5
     b44:	00b898b3          	sll	a7,a7,a1
     b48:	971a                	add	a4,a4,t1
     b4a:	4581                	li	a1,0
     b4c:	d6e8fde3          	bgeu	a7,a4,8c6 <__udivdi3+0xc6>
     b50:	157d                	add	a0,a0,-1 # ffffff <_flash_size+0x7fffff>
     b52:	bb8d                	j	8c4 <__udivdi3+0xc4>
     b54:	4581                	li	a1,0
     b56:	4501                	li	a0,0
     b58:	8082                	ret

00000b5a <__adddf3>:
     b5a:	00100837          	lui	a6,0x100
     b5e:	187d                	add	a6,a6,-1 # fffff <_stack+0x77fff>
     b60:	1101                	add	sp,sp,-32
     b62:	00b878b3          	and	a7,a6,a1
     b66:	0145d713          	srl	a4,a1,0x14
     b6a:	01d55793          	srl	a5,a0,0x1d
     b6e:	00d87833          	and	a6,a6,a3
     b72:	ca26                	sw	s1,20(sp)
     b74:	7ff77493          	and	s1,a4,2047
     b78:	00389713          	sll	a4,a7,0x3
     b7c:	0146d893          	srl	a7,a3,0x14
     b80:	080e                	sll	a6,a6,0x3
     b82:	c84a                	sw	s2,16(sp)
     b84:	8fd9                	or	a5,a5,a4
     b86:	7ff8f893          	and	a7,a7,2047
     b8a:	01d65713          	srl	a4,a2,0x1d
     b8e:	ce06                	sw	ra,28(sp)
     b90:	cc22                	sw	s0,24(sp)
     b92:	c64e                	sw	s3,12(sp)
     b94:	01f5d913          	srl	s2,a1,0x1f
     b98:	82fd                	srl	a3,a3,0x1f
     b9a:	01076733          	or	a4,a4,a6
     b9e:	050e                	sll	a0,a0,0x3
     ba0:	060e                	sll	a2,a2,0x3
     ba2:	41148833          	sub	a6,s1,a7
     ba6:	22d91963          	bne	s2,a3,dd8 <__adddf3+0x27e>
     baa:	0f005563          	blez	a6,c94 <__adddf3+0x13a>
     bae:	02089963          	bnez	a7,be0 <__adddf3+0x86>
     bb2:	00c766b3          	or	a3,a4,a2
     bb6:	50068e63          	beqz	a3,10d2 <__adddf3+0x578>
     bba:	fff80593          	add	a1,a6,-1
     bbe:	e991                	bnez	a1,bd2 <__adddf3+0x78>
     bc0:	962a                	add	a2,a2,a0
     bc2:	00a636b3          	sltu	a3,a2,a0
     bc6:	973e                	add	a4,a4,a5
     bc8:	8532                	mv	a0,a2
     bca:	00d707b3          	add	a5,a4,a3
     bce:	4485                	li	s1,1
     bd0:	a8b9                	j	c2e <__adddf3+0xd4>
     bd2:	7ff00693          	li	a3,2047
     bd6:	00d81d63          	bne	a6,a3,bf0 <__adddf3+0x96>
     bda:	7ff00493          	li	s1,2047
     bde:	a24d                	j	d80 <__adddf3+0x226>
     be0:	7ff00693          	li	a3,2047
     be4:	18d48e63          	beq	s1,a3,d80 <__adddf3+0x226>
     be8:	008006b7          	lui	a3,0x800
     bec:	8f55                	or	a4,a4,a3
     bee:	85c2                	mv	a1,a6
     bf0:	03800693          	li	a3,56
     bf4:	08b6cb63          	blt	a3,a1,c8a <__adddf3+0x130>
     bf8:	46fd                	li	a3,31
     bfa:	06b6c163          	blt	a3,a1,c5c <__adddf3+0x102>
     bfe:	02000813          	li	a6,32
     c02:	40b80833          	sub	a6,a6,a1
     c06:	010716b3          	sll	a3,a4,a6
     c0a:	00b658b3          	srl	a7,a2,a1
     c0e:	01061833          	sll	a6,a2,a6
     c12:	0116e6b3          	or	a3,a3,a7
     c16:	01003833          	snez	a6,a6
     c1a:	0106e6b3          	or	a3,a3,a6
     c1e:	00b755b3          	srl	a1,a4,a1
     c22:	9536                	add	a0,a0,a3
     c24:	95be                	add	a1,a1,a5
     c26:	00d536b3          	sltu	a3,a0,a3
     c2a:	00d587b3          	add	a5,a1,a3
     c2e:	00879713          	sll	a4,a5,0x8
     c32:	14075763          	bgez	a4,d80 <__adddf3+0x226>
     c36:	0485                	add	s1,s1,1
     c38:	7ff00713          	li	a4,2047
     c3c:	48e48863          	beq	s1,a4,10cc <__adddf3+0x572>
     c40:	ff800737          	lui	a4,0xff800
     c44:	177d                	add	a4,a4,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
     c46:	8f7d                	and	a4,a4,a5
     c48:	00155793          	srl	a5,a0,0x1
     c4c:	8905                	and	a0,a0,1
     c4e:	8fc9                	or	a5,a5,a0
     c50:	01f71513          	sll	a0,a4,0x1f
     c54:	8d5d                	or	a0,a0,a5
     c56:	00175793          	srl	a5,a4,0x1
     c5a:	a21d                	j	d80 <__adddf3+0x226>
     c5c:	fe058693          	add	a3,a1,-32
     c60:	02000893          	li	a7,32
     c64:	00d756b3          	srl	a3,a4,a3
     c68:	4801                	li	a6,0
     c6a:	01158863          	beq	a1,a7,c7a <__adddf3+0x120>
     c6e:	04000813          	li	a6,64
     c72:	40b80833          	sub	a6,a6,a1
     c76:	01071833          	sll	a6,a4,a6
     c7a:	00c86833          	or	a6,a6,a2
     c7e:	01003833          	snez	a6,a6
     c82:	0106e6b3          	or	a3,a3,a6
     c86:	4581                	li	a1,0
     c88:	bf69                	j	c22 <__adddf3+0xc8>
     c8a:	00c766b3          	or	a3,a4,a2
     c8e:	00d036b3          	snez	a3,a3
     c92:	bfd5                	j	c86 <__adddf3+0x12c>
     c94:	0a080963          	beqz	a6,d46 <__adddf3+0x1ec>
     c98:	409886b3          	sub	a3,a7,s1
     c9c:	ec99                	bnez	s1,cba <__adddf3+0x160>
     c9e:	00a7e5b3          	or	a1,a5,a0
     ca2:	40058d63          	beqz	a1,10bc <__adddf3+0x562>
     ca6:	fff68593          	add	a1,a3,-1 # 7fffff <_stack+0x777fff>
     caa:	d999                	beqz	a1,bc0 <__adddf3+0x66>
     cac:	7ff00813          	li	a6,2047
     cb0:	01069d63          	bne	a3,a6,cca <__adddf3+0x170>
     cb4:	87ba                	mv	a5,a4
     cb6:	8532                	mv	a0,a2
     cb8:	b70d                	j	bda <__adddf3+0x80>
     cba:	7ff00593          	li	a1,2047
     cbe:	feb88be3          	beq	a7,a1,cb4 <__adddf3+0x15a>
     cc2:	008005b7          	lui	a1,0x800
     cc6:	8fcd                	or	a5,a5,a1
     cc8:	85b6                	mv	a1,a3
     cca:	03800693          	li	a3,56
     cce:	06b6c763          	blt	a3,a1,d3c <__adddf3+0x1e2>
     cd2:	46fd                	li	a3,31
     cd4:	02b6cd63          	blt	a3,a1,d0e <__adddf3+0x1b4>
     cd8:	02000813          	li	a6,32
     cdc:	40b80833          	sub	a6,a6,a1
     ce0:	010796b3          	sll	a3,a5,a6
     ce4:	00b55333          	srl	t1,a0,a1
     ce8:	01051833          	sll	a6,a0,a6
     cec:	0066e6b3          	or	a3,a3,t1
     cf0:	01003833          	snez	a6,a6
     cf4:	0106e6b3          	or	a3,a3,a6
     cf8:	00b7d5b3          	srl	a1,a5,a1
     cfc:	9636                	add	a2,a2,a3
     cfe:	95ba                	add	a1,a1,a4
     d00:	00d636b3          	sltu	a3,a2,a3
     d04:	8532                	mv	a0,a2
     d06:	00d587b3          	add	a5,a1,a3
     d0a:	84c6                	mv	s1,a7
     d0c:	b70d                	j	c2e <__adddf3+0xd4>
     d0e:	fe058693          	add	a3,a1,-32 # 7fffe0 <_stack+0x777fe0>
     d12:	02000313          	li	t1,32
     d16:	00d7d6b3          	srl	a3,a5,a3
     d1a:	4801                	li	a6,0
     d1c:	00658863          	beq	a1,t1,d2c <__adddf3+0x1d2>
     d20:	04000813          	li	a6,64
     d24:	40b80833          	sub	a6,a6,a1
     d28:	01079833          	sll	a6,a5,a6
     d2c:	00a86833          	or	a6,a6,a0
     d30:	01003833          	snez	a6,a6
     d34:	0106e6b3          	or	a3,a3,a6
     d38:	4581                	li	a1,0
     d3a:	b7c9                	j	cfc <__adddf3+0x1a2>
     d3c:	00a7e6b3          	or	a3,a5,a0
     d40:	00d036b3          	snez	a3,a3
     d44:	bfd5                	j	d38 <__adddf3+0x1de>
     d46:	00148693          	add	a3,s1,1
     d4a:	7fe6f593          	and	a1,a3,2046
     d4e:	e5a5                	bnez	a1,db6 <__adddf3+0x25c>
     d50:	00a7e6b3          	or	a3,a5,a0
     d54:	e4b1                	bnez	s1,da0 <__adddf3+0x246>
     d56:	36068663          	beqz	a3,10c2 <__adddf3+0x568>
     d5a:	00c766b3          	or	a3,a4,a2
     d5e:	c28d                	beqz	a3,d80 <__adddf3+0x226>
     d60:	962a                	add	a2,a2,a0
     d62:	00a636b3          	sltu	a3,a2,a0
     d66:	973e                	add	a4,a4,a5
     d68:	00d707b3          	add	a5,a4,a3
     d6c:	00879713          	sll	a4,a5,0x8
     d70:	8532                	mv	a0,a2
     d72:	00075763          	bgez	a4,d80 <__adddf3+0x226>
     d76:	ff800737          	lui	a4,0xff800
     d7a:	177d                	add	a4,a4,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
     d7c:	8ff9                	and	a5,a5,a4
     d7e:	4485                	li	s1,1
     d80:	00757713          	and	a4,a0,7
     d84:	34070f63          	beqz	a4,10e2 <__adddf3+0x588>
     d88:	00f57713          	and	a4,a0,15
     d8c:	4691                	li	a3,4
     d8e:	34d70a63          	beq	a4,a3,10e2 <__adddf3+0x588>
     d92:	00450713          	add	a4,a0,4
     d96:	00a736b3          	sltu	a3,a4,a0
     d9a:	97b6                	add	a5,a5,a3
     d9c:	853a                	mv	a0,a4
     d9e:	a691                	j	10e2 <__adddf3+0x588>
     da0:	da91                	beqz	a3,cb4 <__adddf3+0x15a>
     da2:	8e59                	or	a2,a2,a4
     da4:	e2060be3          	beqz	a2,bda <__adddf3+0x80>
     da8:	4901                	li	s2,0
     daa:	004007b7          	lui	a5,0x400
     dae:	4501                	li	a0,0
     db0:	7ff00493          	li	s1,2047
     db4:	a63d                	j	10e2 <__adddf3+0x588>
     db6:	7ff00593          	li	a1,2047
     dba:	30b68763          	beq	a3,a1,10c8 <__adddf3+0x56e>
     dbe:	962a                	add	a2,a2,a0
     dc0:	00a63533          	sltu	a0,a2,a0
     dc4:	973e                	add	a4,a4,a5
     dc6:	972a                	add	a4,a4,a0
     dc8:	01f71513          	sll	a0,a4,0x1f
     dcc:	8205                	srl	a2,a2,0x1
     dce:	8d51                	or	a0,a0,a2
     dd0:	00175793          	srl	a5,a4,0x1
     dd4:	84b6                	mv	s1,a3
     dd6:	b76d                	j	d80 <__adddf3+0x226>
     dd8:	0d005a63          	blez	a6,eac <__adddf3+0x352>
     ddc:	08089463          	bnez	a7,e64 <__adddf3+0x30a>
     de0:	00c766b3          	or	a3,a4,a2
     de4:	2e068763          	beqz	a3,10d2 <__adddf3+0x578>
     de8:	fff80693          	add	a3,a6,-1
     dec:	ee81                	bnez	a3,e04 <__adddf3+0x2aa>
     dee:	40c50633          	sub	a2,a0,a2
     df2:	00c536b3          	sltu	a3,a0,a2
     df6:	40e78733          	sub	a4,a5,a4
     dfa:	8532                	mv	a0,a2
     dfc:	40d707b3          	sub	a5,a4,a3
     e00:	4485                	li	s1,1
     e02:	a0b9                	j	e50 <__adddf3+0x2f6>
     e04:	7ff00593          	li	a1,2047
     e08:	dcb809e3          	beq	a6,a1,bda <__adddf3+0x80>
     e0c:	03800593          	li	a1,56
     e10:	08d5ca63          	blt	a1,a3,ea4 <__adddf3+0x34a>
     e14:	45fd                	li	a1,31
     e16:	06d5c063          	blt	a1,a3,e76 <__adddf3+0x31c>
     e1a:	02000813          	li	a6,32
     e1e:	40d80833          	sub	a6,a6,a3
     e22:	00d658b3          	srl	a7,a2,a3
     e26:	010715b3          	sll	a1,a4,a6
     e2a:	01061833          	sll	a6,a2,a6
     e2e:	0115e5b3          	or	a1,a1,a7
     e32:	01003833          	snez	a6,a6
     e36:	0105e633          	or	a2,a1,a6
     e3a:	00d756b3          	srl	a3,a4,a3
     e3e:	40c50633          	sub	a2,a0,a2
     e42:	00c53733          	sltu	a4,a0,a2
     e46:	40d786b3          	sub	a3,a5,a3
     e4a:	8532                	mv	a0,a2
     e4c:	40e687b3          	sub	a5,a3,a4
     e50:	00879713          	sll	a4,a5,0x8
     e54:	f20756e3          	bgez	a4,d80 <__adddf3+0x226>
     e58:	00800437          	lui	s0,0x800
     e5c:	147d                	add	s0,s0,-1 # 7fffff <_stack+0x777fff>
     e5e:	8c7d                	and	s0,s0,a5
     e60:	89aa                	mv	s3,a0
     e62:	aa45                	j	1012 <__adddf3+0x4b8>
     e64:	7ff00693          	li	a3,2047
     e68:	f0d48ce3          	beq	s1,a3,d80 <__adddf3+0x226>
     e6c:	008006b7          	lui	a3,0x800
     e70:	8f55                	or	a4,a4,a3
     e72:	86c2                	mv	a3,a6
     e74:	bf61                	j	e0c <__adddf3+0x2b2>
     e76:	fe068593          	add	a1,a3,-32 # 7fffe0 <_stack+0x777fe0>
     e7a:	02000893          	li	a7,32
     e7e:	00b755b3          	srl	a1,a4,a1
     e82:	4801                	li	a6,0
     e84:	01168863          	beq	a3,a7,e94 <__adddf3+0x33a>
     e88:	04000813          	li	a6,64
     e8c:	40d80833          	sub	a6,a6,a3
     e90:	01071833          	sll	a6,a4,a6
     e94:	00c86833          	or	a6,a6,a2
     e98:	01003833          	snez	a6,a6
     e9c:	0105e633          	or	a2,a1,a6
     ea0:	4681                	li	a3,0
     ea2:	bf71                	j	e3e <__adddf3+0x2e4>
     ea4:	8e59                	or	a2,a2,a4
     ea6:	00c03633          	snez	a2,a2
     eaa:	bfdd                	j	ea0 <__adddf3+0x346>
     eac:	0c080563          	beqz	a6,f76 <__adddf3+0x41c>
     eb0:	40988833          	sub	a6,a7,s1
     eb4:	e895                	bnez	s1,ee8 <__adddf3+0x38e>
     eb6:	00a7e5b3          	or	a1,a5,a0
     eba:	20058e63          	beqz	a1,10d6 <__adddf3+0x57c>
     ebe:	fff80593          	add	a1,a6,-1
     ec2:	e991                	bnez	a1,ed6 <__adddf3+0x37c>
     ec4:	40a60533          	sub	a0,a2,a0
     ec8:	8f1d                	sub	a4,a4,a5
     eca:	00a63633          	sltu	a2,a2,a0
     ece:	40c707b3          	sub	a5,a4,a2
     ed2:	8936                	mv	s2,a3
     ed4:	b735                	j	e00 <__adddf3+0x2a6>
     ed6:	7ff00313          	li	t1,2047
     eda:	00681f63          	bne	a6,t1,ef8 <__adddf3+0x39e>
     ede:	87ba                	mv	a5,a4
     ee0:	8532                	mv	a0,a2
     ee2:	7ff00493          	li	s1,2047
     ee6:	a07d                	j	f94 <__adddf3+0x43a>
     ee8:	7ff00593          	li	a1,2047
     eec:	feb889e3          	beq	a7,a1,ede <__adddf3+0x384>
     ef0:	008005b7          	lui	a1,0x800
     ef4:	8fcd                	or	a5,a5,a1
     ef6:	85c2                	mv	a1,a6
     ef8:	03800813          	li	a6,56
     efc:	06b84963          	blt	a6,a1,f6e <__adddf3+0x414>
     f00:	487d                	li	a6,31
     f02:	02b84f63          	blt	a6,a1,f40 <__adddf3+0x3e6>
     f06:	02000313          	li	t1,32
     f0a:	40b30333          	sub	t1,t1,a1
     f0e:	00b55e33          	srl	t3,a0,a1
     f12:	00679833          	sll	a6,a5,t1
     f16:	00651333          	sll	t1,a0,t1
     f1a:	01c86833          	or	a6,a6,t3
     f1e:	00603333          	snez	t1,t1
     f22:	00686533          	or	a0,a6,t1
     f26:	00b7d5b3          	srl	a1,a5,a1
     f2a:	40a60533          	sub	a0,a2,a0
     f2e:	40b705b3          	sub	a1,a4,a1
     f32:	00a63633          	sltu	a2,a2,a0
     f36:	40c587b3          	sub	a5,a1,a2
     f3a:	84c6                	mv	s1,a7
     f3c:	8936                	mv	s2,a3
     f3e:	bf09                	j	e50 <__adddf3+0x2f6>
     f40:	fe058813          	add	a6,a1,-32 # 7fffe0 <_stack+0x777fe0>
     f44:	02000e13          	li	t3,32
     f48:	0107d833          	srl	a6,a5,a6
     f4c:	4301                	li	t1,0
     f4e:	01c58863          	beq	a1,t3,f5e <__adddf3+0x404>
     f52:	04000313          	li	t1,64
     f56:	40b30333          	sub	t1,t1,a1
     f5a:	00679333          	sll	t1,a5,t1
     f5e:	00a36333          	or	t1,t1,a0
     f62:	00603333          	snez	t1,t1
     f66:	00686533          	or	a0,a6,t1
     f6a:	4581                	li	a1,0
     f6c:	bf7d                	j	f2a <__adddf3+0x3d0>
     f6e:	8d5d                	or	a0,a0,a5
     f70:	00a03533          	snez	a0,a0
     f74:	bfdd                	j	f6a <__adddf3+0x410>
     f76:	00148593          	add	a1,s1,1
     f7a:	7fe5f593          	and	a1,a1,2046
     f7e:	e5ad                	bnez	a1,fe8 <__adddf3+0x48e>
     f80:	00a7e833          	or	a6,a5,a0
     f84:	00c765b3          	or	a1,a4,a2
     f88:	e4a9                	bnez	s1,fd2 <__adddf3+0x478>
     f8a:	00081763          	bnez	a6,f98 <__adddf3+0x43e>
     f8e:	cdf1                	beqz	a1,106a <__adddf3+0x510>
     f90:	87ba                	mv	a5,a4
     f92:	8532                	mv	a0,a2
     f94:	8936                	mv	s2,a3
     f96:	b3ed                	j	d80 <__adddf3+0x226>
     f98:	de0584e3          	beqz	a1,d80 <__adddf3+0x226>
     f9c:	40c50833          	sub	a6,a0,a2
     fa0:	010538b3          	sltu	a7,a0,a6
     fa4:	40e785b3          	sub	a1,a5,a4
     fa8:	411585b3          	sub	a1,a1,a7
     fac:	00859893          	sll	a7,a1,0x8
     fb0:	0008da63          	bgez	a7,fc4 <__adddf3+0x46a>
     fb4:	40a60533          	sub	a0,a2,a0
     fb8:	8f1d                	sub	a4,a4,a5
     fba:	00a63633          	sltu	a2,a2,a0
     fbe:	40c707b3          	sub	a5,a4,a2
     fc2:	bfc9                	j	f94 <__adddf3+0x43a>
     fc4:	00b86533          	or	a0,a6,a1
     fc8:	10050b63          	beqz	a0,10de <__adddf3+0x584>
     fcc:	87ae                	mv	a5,a1
     fce:	8542                	mv	a0,a6
     fd0:	bb45                	j	d80 <__adddf3+0x226>
     fd2:	00081863          	bnez	a6,fe2 <__adddf3+0x488>
     fd6:	dc0589e3          	beqz	a1,da8 <__adddf3+0x24e>
     fda:	87ba                	mv	a5,a4
     fdc:	8532                	mv	a0,a2
     fde:	8936                	mv	s2,a3
     fe0:	beed                	j	bda <__adddf3+0x80>
     fe2:	be058ce3          	beqz	a1,bda <__adddf3+0x80>
     fe6:	b3c9                	j	da8 <__adddf3+0x24e>
     fe8:	40c505b3          	sub	a1,a0,a2
     fec:	00b53833          	sltu	a6,a0,a1
     ff0:	40e78433          	sub	s0,a5,a4
     ff4:	41040433          	sub	s0,s0,a6
     ff8:	00841813          	sll	a6,s0,0x8
     ffc:	89ae                	mv	s3,a1
     ffe:	06085363          	bgez	a6,1064 <__adddf3+0x50a>
    1002:	40a609b3          	sub	s3,a2,a0
    1006:	40f70433          	sub	s0,a4,a5
    100a:	01363633          	sltu	a2,a2,s3
    100e:	8c11                	sub	s0,s0,a2
    1010:	8936                	mv	s2,a3
    1012:	cc31                	beqz	s0,106e <__adddf3+0x514>
    1014:	8522                	mv	a0,s0
    1016:	1c4010ef          	jal	21da <__clzsi2>
    101a:	ff850693          	add	a3,a0,-8
    101e:	02000793          	li	a5,32
    1022:	8f95                	sub	a5,a5,a3
    1024:	00d41433          	sll	s0,s0,a3
    1028:	00f9d7b3          	srl	a5,s3,a5
    102c:	8fc1                	or	a5,a5,s0
    102e:	00d99433          	sll	s0,s3,a3
    1032:	0696ce63          	blt	a3,s1,10ae <__adddf3+0x554>
    1036:	8e85                	sub	a3,a3,s1
    1038:	00168613          	add	a2,a3,1
    103c:	477d                	li	a4,31
    103e:	04c74563          	blt	a4,a2,1088 <__adddf3+0x52e>
    1042:	02000713          	li	a4,32
    1046:	8f11                	sub	a4,a4,a2
    1048:	00e79533          	sll	a0,a5,a4
    104c:	00c456b3          	srl	a3,s0,a2
    1050:	00e41733          	sll	a4,s0,a4
    1054:	8d55                	or	a0,a0,a3
    1056:	00e03733          	snez	a4,a4
    105a:	8d59                	or	a0,a0,a4
    105c:	00c7d7b3          	srl	a5,a5,a2
    1060:	4481                	li	s1,0
    1062:	bb39                	j	d80 <__adddf3+0x226>
    1064:	8dc1                	or	a1,a1,s0
    1066:	f5d5                	bnez	a1,1012 <__adddf3+0x4b8>
    1068:	4481                	li	s1,0
    106a:	4901                	li	s2,0
    106c:	a085                	j	10cc <__adddf3+0x572>
    106e:	854e                	mv	a0,s3
    1070:	16a010ef          	jal	21da <__clzsi2>
    1074:	01850693          	add	a3,a0,24
    1078:	47fd                	li	a5,31
    107a:	fad7d2e3          	bge	a5,a3,101e <__adddf3+0x4c4>
    107e:	ff850793          	add	a5,a0,-8
    1082:	00f997b3          	sll	a5,s3,a5
    1086:	b775                	j	1032 <__adddf3+0x4d8>
    1088:	1685                	add	a3,a3,-31
    108a:	00d7d533          	srl	a0,a5,a3
    108e:	02000693          	li	a3,32
    1092:	4701                	li	a4,0
    1094:	00d60763          	beq	a2,a3,10a2 <__adddf3+0x548>
    1098:	04000713          	li	a4,64
    109c:	8f11                	sub	a4,a4,a2
    109e:	00e79733          	sll	a4,a5,a4
    10a2:	8f41                	or	a4,a4,s0
    10a4:	00e03733          	snez	a4,a4
    10a8:	8d59                	or	a0,a0,a4
    10aa:	4781                	li	a5,0
    10ac:	bf55                	j	1060 <__adddf3+0x506>
    10ae:	ff800737          	lui	a4,0xff800
    10b2:	177d                	add	a4,a4,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
    10b4:	8c95                	sub	s1,s1,a3
    10b6:	8ff9                	and	a5,a5,a4
    10b8:	8522                	mv	a0,s0
    10ba:	b1d9                	j	d80 <__adddf3+0x226>
    10bc:	87ba                	mv	a5,a4
    10be:	8532                	mv	a0,a2
    10c0:	bb11                	j	dd4 <__adddf3+0x27a>
    10c2:	87ba                	mv	a5,a4
    10c4:	8532                	mv	a0,a2
    10c6:	b96d                	j	d80 <__adddf3+0x226>
    10c8:	7ff00493          	li	s1,2047
    10cc:	4781                	li	a5,0
    10ce:	4501                	li	a0,0
    10d0:	a809                	j	10e2 <__adddf3+0x588>
    10d2:	84c2                	mv	s1,a6
    10d4:	b175                	j	d80 <__adddf3+0x226>
    10d6:	87ba                	mv	a5,a4
    10d8:	8532                	mv	a0,a2
    10da:	84c2                	mv	s1,a6
    10dc:	bd65                	j	f94 <__adddf3+0x43a>
    10de:	4781                	li	a5,0
    10e0:	4901                	li	s2,0
    10e2:	00879713          	sll	a4,a5,0x8
    10e6:	00075b63          	bgez	a4,10fc <__adddf3+0x5a2>
    10ea:	0485                	add	s1,s1,1
    10ec:	7ff00713          	li	a4,2047
    10f0:	04e48b63          	beq	s1,a4,1146 <__adddf3+0x5ec>
    10f4:	ff800737          	lui	a4,0xff800
    10f8:	177d                	add	a4,a4,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
    10fa:	8ff9                	and	a5,a5,a4
    10fc:	01d79693          	sll	a3,a5,0x1d
    1100:	810d                	srl	a0,a0,0x3
    1102:	7ff00713          	li	a4,2047
    1106:	8ec9                	or	a3,a3,a0
    1108:	838d                	srl	a5,a5,0x3
    110a:	00e49963          	bne	s1,a4,111c <__adddf3+0x5c2>
    110e:	8edd                	or	a3,a3,a5
    1110:	4781                	li	a5,0
    1112:	c689                	beqz	a3,111c <__adddf3+0x5c2>
    1114:	000807b7          	lui	a5,0x80
    1118:	4681                	li	a3,0
    111a:	4901                	li	s2,0
    111c:	01449713          	sll	a4,s1,0x14
    1120:	7ff00637          	lui	a2,0x7ff00
    1124:	07b2                	sll	a5,a5,0xc
    1126:	8f71                	and	a4,a4,a2
    1128:	40f2                	lw	ra,28(sp)
    112a:	4462                	lw	s0,24(sp)
    112c:	83b1                	srl	a5,a5,0xc
    112e:	8fd9                	or	a5,a5,a4
    1130:	01f91713          	sll	a4,s2,0x1f
    1134:	00e7e633          	or	a2,a5,a4
    1138:	44d2                	lw	s1,20(sp)
    113a:	4942                	lw	s2,16(sp)
    113c:	49b2                	lw	s3,12(sp)
    113e:	8536                	mv	a0,a3
    1140:	85b2                	mv	a1,a2
    1142:	6105                	add	sp,sp,32
    1144:	8082                	ret
    1146:	4781                	li	a5,0
    1148:	4501                	li	a0,0
    114a:	bf4d                	j	10fc <__adddf3+0x5a2>

0000114c <__divdf3>:
    114c:	7179                	add	sp,sp,-48
    114e:	0145d813          	srl	a6,a1,0x14
    1152:	d226                	sw	s1,36(sp)
    1154:	d04a                	sw	s2,32(sp)
    1156:	ce4e                	sw	s3,28(sp)
    1158:	c85a                	sw	s6,16(sp)
    115a:	c65e                	sw	s7,12(sp)
    115c:	00c59493          	sll	s1,a1,0xc
    1160:	d606                	sw	ra,44(sp)
    1162:	d422                	sw	s0,40(sp)
    1164:	cc52                	sw	s4,24(sp)
    1166:	ca56                	sw	s5,20(sp)
    1168:	7ff87813          	and	a6,a6,2047
    116c:	8b2a                	mv	s6,a0
    116e:	8bb2                	mv	s7,a2
    1170:	8936                	mv	s2,a3
    1172:	80b1                	srl	s1,s1,0xc
    1174:	01f5d993          	srl	s3,a1,0x1f
    1178:	08080063          	beqz	a6,11f8 <__divdf3+0xac>
    117c:	7ff00793          	li	a5,2047
    1180:	0cf80763          	beq	a6,a5,124e <__divdf3+0x102>
    1184:	01d55a13          	srl	s4,a0,0x1d
    1188:	048e                	sll	s1,s1,0x3
    118a:	009a6a33          	or	s4,s4,s1
    118e:	008007b7          	lui	a5,0x800
    1192:	00fa6a33          	or	s4,s4,a5
    1196:	00351413          	sll	s0,a0,0x3
    119a:	c0180a93          	add	s5,a6,-1023
    119e:	4b01                	li	s6,0
    11a0:	01495713          	srl	a4,s2,0x14
    11a4:	00c91493          	sll	s1,s2,0xc
    11a8:	7ff77713          	and	a4,a4,2047
    11ac:	80b1                	srl	s1,s1,0xc
    11ae:	01f95913          	srl	s2,s2,0x1f
    11b2:	c369                	beqz	a4,1274 <__divdf3+0x128>
    11b4:	7ff00793          	li	a5,2047
    11b8:	10f70863          	beq	a4,a5,12c8 <__divdf3+0x17c>
    11bc:	048e                	sll	s1,s1,0x3
    11be:	01dbd793          	srl	a5,s7,0x1d
    11c2:	8fc5                	or	a5,a5,s1
    11c4:	008004b7          	lui	s1,0x800
    11c8:	8cdd                	or	s1,s1,a5
    11ca:	003b9f13          	sll	t5,s7,0x3
    11ce:	c0170713          	add	a4,a4,-1023
    11d2:	4781                	li	a5,0
    11d4:	40ea8833          	sub	a6,s5,a4
    11d8:	002b1713          	sll	a4,s6,0x2
    11dc:	8f5d                	or	a4,a4,a5
    11de:	177d                	add	a4,a4,-1
    11e0:	46b9                	li	a3,14
    11e2:	0129c633          	xor	a2,s3,s2
    11e6:	10e6e363          	bltu	a3,a4,12ec <__divdf3+0x1a0>
    11ea:	66a9                	lui	a3,0xa
    11ec:	070a                	sll	a4,a4,0x2
    11ee:	aa068693          	add	a3,a3,-1376 # 9aa0 <_lseek+0x534>
    11f2:	9736                	add	a4,a4,a3
    11f4:	4318                	lw	a4,0(a4)
    11f6:	8702                	jr	a4
    11f8:	00a4ea33          	or	s4,s1,a0
    11fc:	060a0263          	beqz	s4,1260 <__divdf3+0x114>
    1200:	c88d                	beqz	s1,1232 <__divdf3+0xe6>
    1202:	8526                	mv	a0,s1
    1204:	7d7000ef          	jal	21da <__clzsi2>
    1208:	ff550793          	add	a5,a0,-11
    120c:	4a75                	li	s4,29
    120e:	ff850713          	add	a4,a0,-8
    1212:	40fa0a33          	sub	s4,s4,a5
    1216:	00e494b3          	sll	s1,s1,a4
    121a:	014b5a33          	srl	s4,s6,s4
    121e:	009a6a33          	or	s4,s4,s1
    1222:	00eb14b3          	sll	s1,s6,a4
    1226:	c0d00813          	li	a6,-1011
    122a:	40a80ab3          	sub	s5,a6,a0
    122e:	8426                	mv	s0,s1
    1230:	b7bd                	j	119e <__divdf3+0x52>
    1232:	7a9000ef          	jal	21da <__clzsi2>
    1236:	8a2a                	mv	s4,a0
    1238:	015a0793          	add	a5,s4,21
    123c:	4771                	li	a4,28
    123e:	02050513          	add	a0,a0,32
    1242:	fcf755e3          	bge	a4,a5,120c <__divdf3+0xc0>
    1246:	1a61                	add	s4,s4,-8
    1248:	014b1a33          	sll	s4,s6,s4
    124c:	bfe9                	j	1226 <__divdf3+0xda>
    124e:	00a4ea33          	or	s4,s1,a0
    1252:	000a1b63          	bnez	s4,1268 <__divdf3+0x11c>
    1256:	4401                	li	s0,0
    1258:	7ff00a93          	li	s5,2047
    125c:	4b09                	li	s6,2
    125e:	b789                	j	11a0 <__divdf3+0x54>
    1260:	4401                	li	s0,0
    1262:	4a81                	li	s5,0
    1264:	4b05                	li	s6,1
    1266:	bf2d                	j	11a0 <__divdf3+0x54>
    1268:	842a                	mv	s0,a0
    126a:	8a26                	mv	s4,s1
    126c:	7ff00a93          	li	s5,2047
    1270:	4b0d                	li	s6,3
    1272:	b73d                	j	11a0 <__divdf3+0x54>
    1274:	0174ef33          	or	t5,s1,s7
    1278:	060f0163          	beqz	t5,12da <__divdf3+0x18e>
    127c:	c49d                	beqz	s1,12aa <__divdf3+0x15e>
    127e:	8526                	mv	a0,s1
    1280:	75b000ef          	jal	21da <__clzsi2>
    1284:	ff550713          	add	a4,a0,-11
    1288:	47f5                	li	a5,29
    128a:	ff850693          	add	a3,a0,-8
    128e:	8f99                	sub	a5,a5,a4
    1290:	00d494b3          	sll	s1,s1,a3
    1294:	00fbd7b3          	srl	a5,s7,a5
    1298:	8fc5                	or	a5,a5,s1
    129a:	00db94b3          	sll	s1,s7,a3
    129e:	c0d00713          	li	a4,-1011
    12a2:	8f26                	mv	t5,s1
    12a4:	8f09                	sub	a4,a4,a0
    12a6:	84be                	mv	s1,a5
    12a8:	b72d                	j	11d2 <__divdf3+0x86>
    12aa:	855e                	mv	a0,s7
    12ac:	72f000ef          	jal	21da <__clzsi2>
    12b0:	87aa                	mv	a5,a0
    12b2:	01578713          	add	a4,a5,21 # 800015 <_flash_size+0x15>
    12b6:	46f1                	li	a3,28
    12b8:	02050513          	add	a0,a0,32
    12bc:	fce6d6e3          	bge	a3,a4,1288 <__divdf3+0x13c>
    12c0:	17e1                	add	a5,a5,-8
    12c2:	00fb97b3          	sll	a5,s7,a5
    12c6:	bfe1                	j	129e <__divdf3+0x152>
    12c8:	0174ef33          	or	t5,s1,s7
    12cc:	000f1b63          	bnez	t5,12e2 <__divdf3+0x196>
    12d0:	4481                	li	s1,0
    12d2:	7ff00713          	li	a4,2047
    12d6:	4789                	li	a5,2
    12d8:	bdf5                	j	11d4 <__divdf3+0x88>
    12da:	4481                	li	s1,0
    12dc:	4701                	li	a4,0
    12de:	4785                	li	a5,1
    12e0:	bdd5                	j	11d4 <__divdf3+0x88>
    12e2:	8f5e                	mv	t5,s7
    12e4:	7ff00713          	li	a4,2047
    12e8:	478d                	li	a5,3
    12ea:	b5ed                	j	11d4 <__divdf3+0x88>
    12ec:	0144e663          	bltu	s1,s4,12f8 <__divdf3+0x1ac>
    12f0:	2a9a1a63          	bne	s4,s1,15a4 <__divdf3+0x458>
    12f4:	2be46863          	bltu	s0,t5,15a4 <__divdf3+0x458>
    12f8:	01fa1693          	sll	a3,s4,0x1f
    12fc:	00145793          	srl	a5,s0,0x1
    1300:	01f41713          	sll	a4,s0,0x1f
    1304:	001a5a13          	srl	s4,s4,0x1
    1308:	00f6e433          	or	s0,a3,a5
    130c:	00849893          	sll	a7,s1,0x8
    1310:	018f5593          	srl	a1,t5,0x18
    1314:	0115e5b3          	or	a1,a1,a7
    1318:	0108d893          	srl	a7,a7,0x10
    131c:	031a5eb3          	divu	t4,s4,a7
    1320:	01059313          	sll	t1,a1,0x10
    1324:	01035313          	srl	t1,t1,0x10
    1328:	01045793          	srl	a5,s0,0x10
    132c:	008f1513          	sll	a0,t5,0x8
    1330:	031a7a33          	remu	s4,s4,a7
    1334:	86f6                	mv	a3,t4
    1336:	03d30e33          	mul	t3,t1,t4
    133a:	0a42                	sll	s4,s4,0x10
    133c:	0147e7b3          	or	a5,a5,s4
    1340:	01c7fc63          	bgeu	a5,t3,1358 <__divdf3+0x20c>
    1344:	97ae                	add	a5,a5,a1
    1346:	fffe8693          	add	a3,t4,-1
    134a:	00b7e763          	bltu	a5,a1,1358 <__divdf3+0x20c>
    134e:	01c7f563          	bgeu	a5,t3,1358 <__divdf3+0x20c>
    1352:	ffee8693          	add	a3,t4,-2
    1356:	97ae                	add	a5,a5,a1
    1358:	41c787b3          	sub	a5,a5,t3
    135c:	0317df33          	divu	t5,a5,a7
    1360:	0442                	sll	s0,s0,0x10
    1362:	8041                	srl	s0,s0,0x10
    1364:	0317f7b3          	remu	a5,a5,a7
    1368:	8e7a                	mv	t3,t5
    136a:	03e30eb3          	mul	t4,t1,t5
    136e:	07c2                	sll	a5,a5,0x10
    1370:	8fc1                	or	a5,a5,s0
    1372:	01d7fc63          	bgeu	a5,t4,138a <__divdf3+0x23e>
    1376:	97ae                	add	a5,a5,a1
    1378:	ffff0e13          	add	t3,t5,-1
    137c:	00b7e763          	bltu	a5,a1,138a <__divdf3+0x23e>
    1380:	01d7f563          	bgeu	a5,t4,138a <__divdf3+0x23e>
    1384:	ffef0e13          	add	t3,t5,-2
    1388:	97ae                	add	a5,a5,a1
    138a:	06c2                	sll	a3,a3,0x10
    138c:	6441                	lui	s0,0x10
    138e:	01c6e2b3          	or	t0,a3,t3
    1392:	fff40e13          	add	t3,s0,-1 # ffff <__fast_load_addr__+0x5a9f>
    1396:	01c2f6b3          	and	a3,t0,t3
    139a:	0102df93          	srl	t6,t0,0x10
    139e:	01c57e33          	and	t3,a0,t3
    13a2:	41d787b3          	sub	a5,a5,t4
    13a6:	01055e93          	srl	t4,a0,0x10
    13aa:	02de03b3          	mul	t2,t3,a3
    13ae:	03cf84b3          	mul	s1,t6,t3
    13b2:	02de86b3          	mul	a3,t4,a3
    13b6:	00968f33          	add	t5,a3,s1
    13ba:	0103d693          	srl	a3,t2,0x10
    13be:	96fa                	add	a3,a3,t5
    13c0:	03df8fb3          	mul	t6,t6,t4
    13c4:	0096f363          	bgeu	a3,s1,13ca <__divdf3+0x27e>
    13c8:	9fa2                	add	t6,t6,s0
    13ca:	0106df13          	srl	t5,a3,0x10
    13ce:	9f7e                	add	t5,t5,t6
    13d0:	6fc1                	lui	t6,0x10
    13d2:	1ffd                	add	t6,t6,-1 # ffff <__fast_load_addr__+0x5a9f>
    13d4:	01f6f6b3          	and	a3,a3,t6
    13d8:	06c2                	sll	a3,a3,0x10
    13da:	01f3f3b3          	and	t2,t2,t6
    13de:	969e                	add	a3,a3,t2
    13e0:	01e7e763          	bltu	a5,t5,13ee <__divdf3+0x2a2>
    13e4:	8496                	mv	s1,t0
    13e6:	05e79263          	bne	a5,t5,142a <__divdf3+0x2de>
    13ea:	04d77063          	bgeu	a4,a3,142a <__divdf3+0x2de>
    13ee:	00a70fb3          	add	t6,a4,a0
    13f2:	00efb3b3          	sltu	t2,t6,a4
    13f6:	00b38433          	add	s0,t2,a1
    13fa:	97a2                	add	a5,a5,s0
    13fc:	fff28493          	add	s1,t0,-1
    1400:	877e                	mv	a4,t6
    1402:	00f5e663          	bltu	a1,a5,140e <__divdf3+0x2c2>
    1406:	02f59263          	bne	a1,a5,142a <__divdf3+0x2de>
    140a:	02039063          	bnez	t2,142a <__divdf3+0x2de>
    140e:	01e7e663          	bltu	a5,t5,141a <__divdf3+0x2ce>
    1412:	00ff1c63          	bne	t5,a5,142a <__divdf3+0x2de>
    1416:	00dffa63          	bgeu	t6,a3,142a <__divdf3+0x2de>
    141a:	9faa                	add	t6,t6,a0
    141c:	877e                	mv	a4,t6
    141e:	00afbfb3          	sltu	t6,t6,a0
    1422:	9fae                	add	t6,t6,a1
    1424:	ffe28493          	add	s1,t0,-2
    1428:	97fe                	add	a5,a5,t6
    142a:	40d706b3          	sub	a3,a4,a3
    142e:	41e787b3          	sub	a5,a5,t5
    1432:	00d73733          	sltu	a4,a4,a3
    1436:	8f99                	sub	a5,a5,a4
    1438:	5f7d                	li	t5,-1
    143a:	0ef58963          	beq	a1,a5,152c <__divdf3+0x3e0>
    143e:	0317dfb3          	divu	t6,a5,a7
    1442:	0106d713          	srl	a4,a3,0x10
    1446:	0317f7b3          	remu	a5,a5,a7
    144a:	03f30f33          	mul	t5,t1,t6
    144e:	07c2                	sll	a5,a5,0x10
    1450:	8fd9                	or	a5,a5,a4
    1452:	877e                	mv	a4,t6
    1454:	01e7fc63          	bgeu	a5,t5,146c <__divdf3+0x320>
    1458:	97ae                	add	a5,a5,a1
    145a:	ffff8713          	add	a4,t6,-1
    145e:	00b7e763          	bltu	a5,a1,146c <__divdf3+0x320>
    1462:	01e7f563          	bgeu	a5,t5,146c <__divdf3+0x320>
    1466:	ffef8713          	add	a4,t6,-2
    146a:	97ae                	add	a5,a5,a1
    146c:	41e787b3          	sub	a5,a5,t5
    1470:	0317df33          	divu	t5,a5,a7
    1474:	06c2                	sll	a3,a3,0x10
    1476:	82c1                	srl	a3,a3,0x10
    1478:	0317f7b3          	remu	a5,a5,a7
    147c:	88fa                	mv	a7,t5
    147e:	03e30333          	mul	t1,t1,t5
    1482:	07c2                	sll	a5,a5,0x10
    1484:	8fd5                	or	a5,a5,a3
    1486:	0067fc63          	bgeu	a5,t1,149e <__divdf3+0x352>
    148a:	97ae                	add	a5,a5,a1
    148c:	ffff0893          	add	a7,t5,-1
    1490:	00b7e763          	bltu	a5,a1,149e <__divdf3+0x352>
    1494:	0067f563          	bgeu	a5,t1,149e <__divdf3+0x352>
    1498:	ffef0893          	add	a7,t5,-2
    149c:	97ae                	add	a5,a5,a1
    149e:	01071693          	sll	a3,a4,0x10
    14a2:	0116e6b3          	or	a3,a3,a7
    14a6:	01069713          	sll	a4,a3,0x10
    14aa:	8341                	srl	a4,a4,0x10
    14ac:	406787b3          	sub	a5,a5,t1
    14b0:	0106d313          	srl	t1,a3,0x10
    14b4:	03c70f33          	mul	t5,a4,t3
    14b8:	03c30e33          	mul	t3,t1,t3
    14bc:	026e8333          	mul	t1,t4,t1
    14c0:	02ee8eb3          	mul	t4,t4,a4
    14c4:	010f5713          	srl	a4,t5,0x10
    14c8:	9ef2                	add	t4,t4,t3
    14ca:	9776                	add	a4,a4,t4
    14cc:	01c77463          	bgeu	a4,t3,14d4 <__divdf3+0x388>
    14d0:	68c1                	lui	a7,0x10
    14d2:	9346                	add	t1,t1,a7
    14d4:	01075893          	srl	a7,a4,0x10
    14d8:	989a                	add	a7,a7,t1
    14da:	6341                	lui	t1,0x10
    14dc:	137d                	add	t1,t1,-1 # ffff <__fast_load_addr__+0x5a9f>
    14de:	00677733          	and	a4,a4,t1
    14e2:	0742                	sll	a4,a4,0x10
    14e4:	006f7f33          	and	t5,t5,t1
    14e8:	977a                	add	a4,a4,t5
    14ea:	0117e663          	bltu	a5,a7,14f6 <__divdf3+0x3aa>
    14ee:	19179d63          	bne	a5,a7,1688 <__divdf3+0x53c>
    14f2:	8f36                	mv	t5,a3
    14f4:	cf05                	beqz	a4,152c <__divdf3+0x3e0>
    14f6:	97ae                	add	a5,a5,a1
    14f8:	fff68f13          	add	t5,a3,-1
    14fc:	833e                	mv	t1,a5
    14fe:	02b7e163          	bltu	a5,a1,1520 <__divdf3+0x3d4>
    1502:	0117e663          	bltu	a5,a7,150e <__divdf3+0x3c2>
    1506:	19179063          	bne	a5,a7,1686 <__divdf3+0x53a>
    150a:	00e57d63          	bgeu	a0,a4,1524 <__divdf3+0x3d8>
    150e:	ffe68f13          	add	t5,a3,-2
    1512:	00151693          	sll	a3,a0,0x1
    1516:	00a6b333          	sltu	t1,a3,a0
    151a:	932e                	add	t1,t1,a1
    151c:	933e                	add	t1,t1,a5
    151e:	8536                	mv	a0,a3
    1520:	01131463          	bne	t1,a7,1528 <__divdf3+0x3dc>
    1524:	00a70463          	beq	a4,a0,152c <__divdf3+0x3e0>
    1528:	001f6f13          	or	t5,t5,1
    152c:	3ff80713          	add	a4,a6,1023
    1530:	0ae05763          	blez	a4,15de <__divdf3+0x492>
    1534:	007f7793          	and	a5,t5,7
    1538:	cf81                	beqz	a5,1550 <__divdf3+0x404>
    153a:	00ff7793          	and	a5,t5,15
    153e:	4691                	li	a3,4
    1540:	00d78863          	beq	a5,a3,1550 <__divdf3+0x404>
    1544:	004f0793          	add	a5,t5,4
    1548:	01e7b6b3          	sltu	a3,a5,t5
    154c:	94b6                	add	s1,s1,a3
    154e:	8f3e                	mv	t5,a5
    1550:	00749793          	sll	a5,s1,0x7
    1554:	0007d863          	bgez	a5,1564 <__divdf3+0x418>
    1558:	ff0007b7          	lui	a5,0xff000
    155c:	17fd                	add	a5,a5,-1 # feffffff <__share_mem_end__+0xfde7ffff>
    155e:	8cfd                	and	s1,s1,a5
    1560:	40080713          	add	a4,a6,1024
    1564:	7fe00793          	li	a5,2046
    1568:	04e7ce63          	blt	a5,a4,15c4 <__divdf3+0x478>
    156c:	003f5f13          	srl	t5,t5,0x3
    1570:	01d49793          	sll	a5,s1,0x1d
    1574:	01e7ef33          	or	t5,a5,t5
    1578:	0034d513          	srl	a0,s1,0x3
    157c:	0532                	sll	a0,a0,0xc
    157e:	50b2                	lw	ra,44(sp)
    1580:	5422                	lw	s0,40(sp)
    1582:	8131                	srl	a0,a0,0xc
    1584:	0752                	sll	a4,a4,0x14
    1586:	8f49                	or	a4,a4,a0
    1588:	067e                	sll	a2,a2,0x1f
    158a:	00c767b3          	or	a5,a4,a2
    158e:	5492                	lw	s1,36(sp)
    1590:	5902                	lw	s2,32(sp)
    1592:	49f2                	lw	s3,28(sp)
    1594:	4a62                	lw	s4,24(sp)
    1596:	4ad2                	lw	s5,20(sp)
    1598:	4b42                	lw	s6,16(sp)
    159a:	4bb2                	lw	s7,12(sp)
    159c:	857a                	mv	a0,t5
    159e:	85be                	mv	a1,a5
    15a0:	6145                	add	sp,sp,48
    15a2:	8082                	ret
    15a4:	187d                	add	a6,a6,-1
    15a6:	4701                	li	a4,0
    15a8:	b395                	j	130c <__divdf3+0x1c0>
    15aa:	864e                	mv	a2,s3
    15ac:	84d2                	mv	s1,s4
    15ae:	8f22                	mv	t5,s0
    15b0:	87da                	mv	a5,s6
    15b2:	470d                	li	a4,3
    15b4:	0ae78b63          	beq	a5,a4,166a <__divdf3+0x51e>
    15b8:	4705                	li	a4,1
    15ba:	0ae78f63          	beq	a5,a4,1678 <__divdf3+0x52c>
    15be:	4709                	li	a4,2
    15c0:	f6e796e3          	bne	a5,a4,152c <__divdf3+0x3e0>
    15c4:	4501                	li	a0,0
    15c6:	4f01                	li	t5,0
    15c8:	7ff00713          	li	a4,2047
    15cc:	bf45                	j	157c <__divdf3+0x430>
    15ce:	864a                	mv	a2,s2
    15d0:	b7cd                	j	15b2 <__divdf3+0x466>
    15d2:	000804b7          	lui	s1,0x80
    15d6:	4f01                	li	t5,0
    15d8:	4601                	li	a2,0
    15da:	478d                	li	a5,3
    15dc:	bfd9                	j	15b2 <__divdf3+0x466>
    15de:	4505                	li	a0,1
    15e0:	8d19                	sub	a0,a0,a4
    15e2:	03800793          	li	a5,56
    15e6:	08a7c963          	blt	a5,a0,1678 <__divdf3+0x52c>
    15ea:	47fd                	li	a5,31
    15ec:	04a7cb63          	blt	a5,a0,1642 <__divdf3+0x4f6>
    15f0:	41e80813          	add	a6,a6,1054
    15f4:	010497b3          	sll	a5,s1,a6
    15f8:	00af5733          	srl	a4,t5,a0
    15fc:	010f1833          	sll	a6,t5,a6
    1600:	8fd9                	or	a5,a5,a4
    1602:	01003833          	snez	a6,a6
    1606:	0107e7b3          	or	a5,a5,a6
    160a:	00a4d533          	srl	a0,s1,a0
    160e:	0077f713          	and	a4,a5,7
    1612:	cf01                	beqz	a4,162a <__divdf3+0x4de>
    1614:	00f7f713          	and	a4,a5,15
    1618:	4691                	li	a3,4
    161a:	00d70863          	beq	a4,a3,162a <__divdf3+0x4de>
    161e:	00478713          	add	a4,a5,4
    1622:	00f736b3          	sltu	a3,a4,a5
    1626:	9536                	add	a0,a0,a3
    1628:	87ba                	mv	a5,a4
    162a:	00851713          	sll	a4,a0,0x8
    162e:	04074863          	bltz	a4,167e <__divdf3+0x532>
    1632:	01d51f13          	sll	t5,a0,0x1d
    1636:	838d                	srl	a5,a5,0x3
    1638:	00ff6f33          	or	t5,t5,a5
    163c:	810d                	srl	a0,a0,0x3
    163e:	4701                	li	a4,0
    1640:	bf35                	j	157c <__divdf3+0x430>
    1642:	5785                	li	a5,-31
    1644:	8f99                	sub	a5,a5,a4
    1646:	02000693          	li	a3,32
    164a:	00f4d7b3          	srl	a5,s1,a5
    164e:	4701                	li	a4,0
    1650:	00d50663          	beq	a0,a3,165c <__divdf3+0x510>
    1654:	43e80713          	add	a4,a6,1086
    1658:	00e49733          	sll	a4,s1,a4
    165c:	01e76733          	or	a4,a4,t5
    1660:	00e03733          	snez	a4,a4
    1664:	8fd9                	or	a5,a5,a4
    1666:	4501                	li	a0,0
    1668:	b75d                	j	160e <__divdf3+0x4c2>
    166a:	00080537          	lui	a0,0x80
    166e:	4f01                	li	t5,0
    1670:	7ff00713          	li	a4,2047
    1674:	4601                	li	a2,0
    1676:	b719                	j	157c <__divdf3+0x430>
    1678:	4501                	li	a0,0
    167a:	4f01                	li	t5,0
    167c:	b7c9                	j	163e <__divdf3+0x4f2>
    167e:	4501                	li	a0,0
    1680:	4f01                	li	t5,0
    1682:	4705                	li	a4,1
    1684:	bde5                	j	157c <__divdf3+0x430>
    1686:	86fa                	mv	a3,t5
    1688:	8f36                	mv	t5,a3
    168a:	bd79                	j	1528 <__divdf3+0x3dc>

0000168c <__muldf3>:
    168c:	7179                	add	sp,sp,-48
    168e:	ca56                	sw	s5,20(sp)
    1690:	0145da93          	srl	s5,a1,0x14
    1694:	d422                	sw	s0,40(sp)
    1696:	d226                	sw	s1,36(sp)
    1698:	ce4e                	sw	s3,28(sp)
    169a:	cc52                	sw	s4,24(sp)
    169c:	c85a                	sw	s6,16(sp)
    169e:	00c59493          	sll	s1,a1,0xc
    16a2:	d606                	sw	ra,44(sp)
    16a4:	d04a                	sw	s2,32(sp)
    16a6:	c65e                	sw	s7,12(sp)
    16a8:	7ffafa93          	and	s5,s5,2047
    16ac:	842a                	mv	s0,a0
    16ae:	8b32                	mv	s6,a2
    16b0:	89b6                	mv	s3,a3
    16b2:	80b1                	srl	s1,s1,0xc
    16b4:	01f5da13          	srl	s4,a1,0x1f
    16b8:	1e0a8163          	beqz	s5,189a <__muldf3+0x20e>
    16bc:	7ff00793          	li	a5,2047
    16c0:	22fa8763          	beq	s5,a5,18ee <__muldf3+0x262>
    16c4:	048e                	sll	s1,s1,0x3
    16c6:	01d55793          	srl	a5,a0,0x1d
    16ca:	8fc5                	or	a5,a5,s1
    16cc:	008004b7          	lui	s1,0x800
    16d0:	8cdd                	or	s1,s1,a5
    16d2:	00351913          	sll	s2,a0,0x3
    16d6:	c01a8a93          	add	s5,s5,-1023
    16da:	4b81                	li	s7,0
    16dc:	0149d713          	srl	a4,s3,0x14
    16e0:	00c99413          	sll	s0,s3,0xc
    16e4:	7ff77713          	and	a4,a4,2047
    16e8:	8031                	srl	s0,s0,0xc
    16ea:	01f9d993          	srl	s3,s3,0x1f
    16ee:	22070263          	beqz	a4,1912 <__muldf3+0x286>
    16f2:	7ff00793          	li	a5,2047
    16f6:	26f70763          	beq	a4,a5,1964 <__muldf3+0x2d8>
    16fa:	040e                	sll	s0,s0,0x3
    16fc:	01db5793          	srl	a5,s6,0x1d
    1700:	8fc1                	or	a5,a5,s0
    1702:	00800437          	lui	s0,0x800
    1706:	8c5d                	or	s0,s0,a5
    1708:	c0170693          	add	a3,a4,-1023
    170c:	003b1793          	sll	a5,s6,0x3
    1710:	4701                	li	a4,0
    1712:	9ab6                	add	s5,s5,a3
    1714:	002b9693          	sll	a3,s7,0x2
    1718:	8ed9                	or	a3,a3,a4
    171a:	4629                	li	a2,10
    171c:	001a8513          	add	a0,s5,1
    1720:	30d64563          	blt	a2,a3,1a2a <__muldf3+0x39e>
    1724:	4609                	li	a2,2
    1726:	013a45b3          	xor	a1,s4,s3
    172a:	24d64e63          	blt	a2,a3,1986 <__muldf3+0x2fa>
    172e:	16fd                	add	a3,a3,-1
    1730:	4605                	li	a2,1
    1732:	26d67963          	bgeu	a2,a3,19a4 <__muldf3+0x318>
    1736:	6341                	lui	t1,0x10
    1738:	fff30e13          	add	t3,t1,-1 # ffff <__fast_load_addr__+0x5a9f>
    173c:	01095713          	srl	a4,s2,0x10
    1740:	0107d893          	srl	a7,a5,0x10
    1744:	01c97933          	and	s2,s2,t3
    1748:	01c7ff33          	and	t5,a5,t3
    174c:	03e907b3          	mul	a5,s2,t5
    1750:	03e70eb3          	mul	t4,a4,t5
    1754:	0107d813          	srl	a6,a5,0x10
    1758:	03288633          	mul	a2,a7,s2
    175c:	9676                	add	a2,a2,t4
    175e:	9832                	add	a6,a6,a2
    1760:	031706b3          	mul	a3,a4,a7
    1764:	01d87363          	bgeu	a6,t4,176a <__muldf3+0xde>
    1768:	969a                	add	a3,a3,t1
    176a:	01085293          	srl	t0,a6,0x10
    176e:	01c87833          	and	a6,a6,t3
    1772:	01c7f7b3          	and	a5,a5,t3
    1776:	01045613          	srl	a2,s0,0x10
    177a:	01c47e33          	and	t3,s0,t3
    177e:	0842                	sll	a6,a6,0x10
    1780:	983e                	add	a6,a6,a5
    1782:	03c90eb3          	mul	t4,s2,t3
    1786:	03c707b3          	mul	a5,a4,t3
    178a:	03260933          	mul	s2,a2,s2
    178e:	02c70333          	mul	t1,a4,a2
    1792:	993e                	add	s2,s2,a5
    1794:	010ed713          	srl	a4,t4,0x10
    1798:	974a                	add	a4,a4,s2
    179a:	00f77463          	bgeu	a4,a5,17a2 <__muldf3+0x116>
    179e:	67c1                	lui	a5,0x10
    17a0:	933e                	add	t1,t1,a5
    17a2:	6441                	lui	s0,0x10
    17a4:	01075793          	srl	a5,a4,0x10
    17a8:	fff40f93          	add	t6,s0,-1 # ffff <__fast_load_addr__+0x5a9f>
    17ac:	933e                	add	t1,t1,a5
    17ae:	01f777b3          	and	a5,a4,t6
    17b2:	01fefeb3          	and	t4,t4,t6
    17b6:	07c2                	sll	a5,a5,0x10
    17b8:	01f4ffb3          	and	t6,s1,t6
    17bc:	97f6                	add	a5,a5,t4
    17be:	0104de93          	srl	t4,s1,0x10
    17c2:	03ff03b3          	mul	t2,t5,t6
    17c6:	92be                	add	t0,t0,a5
    17c8:	03ee8f33          	mul	t5,t4,t5
    17cc:	0103d713          	srl	a4,t2,0x10
    17d0:	03d884b3          	mul	s1,a7,t4
    17d4:	03f888b3          	mul	a7,a7,t6
    17d8:	98fa                	add	a7,a7,t5
    17da:	9746                	add	a4,a4,a7
    17dc:	01e77363          	bgeu	a4,t5,17e2 <__muldf3+0x156>
    17e0:	94a2                	add	s1,s1,s0
    17e2:	01075f13          	srl	t5,a4,0x10
    17e6:	9f26                	add	t5,t5,s1
    17e8:	64c1                	lui	s1,0x10
    17ea:	fff48413          	add	s0,s1,-1 # ffff <__fast_load_addr__+0x5a9f>
    17ee:	8f61                	and	a4,a4,s0
    17f0:	0083f3b3          	and	t2,t2,s0
    17f4:	0742                	sll	a4,a4,0x10
    17f6:	007708b3          	add	a7,a4,t2
    17fa:	03fe03b3          	mul	t2,t3,t6
    17fe:	03ce8e33          	mul	t3,t4,t3
    1802:	03d60eb3          	mul	t4,a2,t4
    1806:	03f60633          	mul	a2,a2,t6
    180a:	0103df93          	srl	t6,t2,0x10
    180e:	9672                	add	a2,a2,t3
    1810:	9fb2                	add	t6,t6,a2
    1812:	01cff363          	bgeu	t6,t3,1818 <__muldf3+0x18c>
    1816:	9ea6                	add	t4,t4,s1
    1818:	008ff733          	and	a4,t6,s0
    181c:	0083f3b3          	and	t2,t2,s0
    1820:	0742                	sll	a4,a4,0x10
    1822:	9696                	add	a3,a3,t0
    1824:	971e                	add	a4,a4,t2
    1826:	933a                	add	t1,t1,a4
    1828:	00f6b7b3          	sltu	a5,a3,a5
    182c:	979a                	add	a5,a5,t1
    182e:	00e33633          	sltu	a2,t1,a4
    1832:	98b6                	add	a7,a7,a3
    1834:	0067b333          	sltu	t1,a5,t1
    1838:	00666633          	or	a2,a2,t1
    183c:	00d8b6b3          	sltu	a3,a7,a3
    1840:	01e78333          	add	t1,a5,t5
    1844:	969a                	add	a3,a3,t1
    1846:	00f33733          	sltu	a4,t1,a5
    184a:	010fdf93          	srl	t6,t6,0x10
    184e:	0066b333          	sltu	t1,a3,t1
    1852:	00989793          	sll	a5,a7,0x9
    1856:	967e                	add	a2,a2,t6
    1858:	00676733          	or	a4,a4,t1
    185c:	9732                	add	a4,a4,a2
    185e:	0107e7b3          	or	a5,a5,a6
    1862:	9776                	add	a4,a4,t4
    1864:	00f037b3          	snez	a5,a5
    1868:	0178d893          	srl	a7,a7,0x17
    186c:	0726                	sll	a4,a4,0x9
    186e:	0176d413          	srl	s0,a3,0x17
    1872:	0117e7b3          	or	a5,a5,a7
    1876:	06a6                	sll	a3,a3,0x9
    1878:	8fd5                	or	a5,a5,a3
    187a:	00771693          	sll	a3,a4,0x7
    187e:	8c59                	or	s0,s0,a4
    1880:	0006db63          	bgez	a3,1896 <__muldf3+0x20a>
    1884:	0017d713          	srl	a4,a5,0x1
    1888:	8b85                	and	a5,a5,1
    188a:	8f5d                	or	a4,a4,a5
    188c:	01f41793          	sll	a5,s0,0x1f
    1890:	8fd9                	or	a5,a5,a4
    1892:	8005                	srl	s0,s0,0x1
    1894:	8aaa                	mv	s5,a0
    1896:	8556                	mv	a0,s5
    1898:	aa39                	j	19b6 <__muldf3+0x32a>
    189a:	00a4e933          	or	s2,s1,a0
    189e:	06090163          	beqz	s2,1900 <__muldf3+0x274>
    18a2:	c885                	beqz	s1,18d2 <__muldf3+0x246>
    18a4:	8526                	mv	a0,s1
    18a6:	135000ef          	jal	21da <__clzsi2>
    18aa:	ff550713          	add	a4,a0,-11 # 7fff5 <__fast_load_addr__+0x75a95>
    18ae:	47f5                	li	a5,29
    18b0:	ff850693          	add	a3,a0,-8
    18b4:	8f99                	sub	a5,a5,a4
    18b6:	00d494b3          	sll	s1,s1,a3
    18ba:	00f457b3          	srl	a5,s0,a5
    18be:	8fc5                	or	a5,a5,s1
    18c0:	00d414b3          	sll	s1,s0,a3
    18c4:	c0d00a93          	li	s5,-1011
    18c8:	8926                	mv	s2,s1
    18ca:	40aa8ab3          	sub	s5,s5,a0
    18ce:	84be                	mv	s1,a5
    18d0:	b529                	j	16da <__muldf3+0x4e>
    18d2:	109000ef          	jal	21da <__clzsi2>
    18d6:	87aa                	mv	a5,a0
    18d8:	01578713          	add	a4,a5,21 # 10015 <__fast_load_addr__+0x5ab5>
    18dc:	46f1                	li	a3,28
    18de:	02050513          	add	a0,a0,32
    18e2:	fce6d6e3          	bge	a3,a4,18ae <__muldf3+0x222>
    18e6:	17e1                	add	a5,a5,-8
    18e8:	00f417b3          	sll	a5,s0,a5
    18ec:	bfe1                	j	18c4 <__muldf3+0x238>
    18ee:	00a4e933          	or	s2,s1,a0
    18f2:	00091b63          	bnez	s2,1908 <__muldf3+0x27c>
    18f6:	4481                	li	s1,0
    18f8:	7ff00a93          	li	s5,2047
    18fc:	4b89                	li	s7,2
    18fe:	bbf9                	j	16dc <__muldf3+0x50>
    1900:	4481                	li	s1,0
    1902:	4a81                	li	s5,0
    1904:	4b85                	li	s7,1
    1906:	bbd9                	j	16dc <__muldf3+0x50>
    1908:	892a                	mv	s2,a0
    190a:	7ff00a93          	li	s5,2047
    190e:	4b8d                	li	s7,3
    1910:	b3f1                	j	16dc <__muldf3+0x50>
    1912:	016467b3          	or	a5,s0,s6
    1916:	cfb9                	beqz	a5,1974 <__muldf3+0x2e8>
    1918:	c41d                	beqz	s0,1946 <__muldf3+0x2ba>
    191a:	8522                	mv	a0,s0
    191c:	0bf000ef          	jal	21da <__clzsi2>
    1920:	ff550693          	add	a3,a0,-11
    1924:	4775                	li	a4,29
    1926:	ff850793          	add	a5,a0,-8
    192a:	8f15                	sub	a4,a4,a3
    192c:	00f41433          	sll	s0,s0,a5
    1930:	00eb5733          	srl	a4,s6,a4
    1934:	8f41                	or	a4,a4,s0
    1936:	00fb1433          	sll	s0,s6,a5
    193a:	c0d00693          	li	a3,-1011
    193e:	87a2                	mv	a5,s0
    1940:	8e89                	sub	a3,a3,a0
    1942:	843a                	mv	s0,a4
    1944:	b3f1                	j	1710 <__muldf3+0x84>
    1946:	855a                	mv	a0,s6
    1948:	093000ef          	jal	21da <__clzsi2>
    194c:	87aa                	mv	a5,a0
    194e:	01578693          	add	a3,a5,21
    1952:	4771                	li	a4,28
    1954:	02050513          	add	a0,a0,32
    1958:	fcd756e3          	bge	a4,a3,1924 <__muldf3+0x298>
    195c:	17e1                	add	a5,a5,-8
    195e:	00fb1733          	sll	a4,s6,a5
    1962:	bfe1                	j	193a <__muldf3+0x2ae>
    1964:	016467b3          	or	a5,s0,s6
    1968:	eb91                	bnez	a5,197c <__muldf3+0x2f0>
    196a:	4401                	li	s0,0
    196c:	7ff00693          	li	a3,2047
    1970:	4709                	li	a4,2
    1972:	b345                	j	1712 <__muldf3+0x86>
    1974:	4401                	li	s0,0
    1976:	4681                	li	a3,0
    1978:	4705                	li	a4,1
    197a:	bb61                	j	1712 <__muldf3+0x86>
    197c:	87da                	mv	a5,s6
    197e:	7ff00693          	li	a3,2047
    1982:	470d                	li	a4,3
    1984:	b379                	j	1712 <__muldf3+0x86>
    1986:	4605                	li	a2,1
    1988:	00d61633          	sll	a2,a2,a3
    198c:	53067693          	and	a3,a2,1328
    1990:	e6c5                	bnez	a3,1a38 <__muldf3+0x3ac>
    1992:	24067813          	and	a6,a2,576
    1996:	12081f63          	bnez	a6,1ad4 <__muldf3+0x448>
    199a:	08867613          	and	a2,a2,136
    199e:	d8060ce3          	beqz	a2,1736 <__muldf3+0xaa>
    19a2:	85ce                	mv	a1,s3
    19a4:	4689                	li	a3,2
    19a6:	12d70263          	beq	a4,a3,1aca <__muldf3+0x43e>
    19aa:	468d                	li	a3,3
    19ac:	12d70a63          	beq	a4,a3,1ae0 <__muldf3+0x454>
    19b0:	4685                	li	a3,1
    19b2:	12d70b63          	beq	a4,a3,1ae8 <__muldf3+0x45c>
    19b6:	3ff50613          	add	a2,a0,1023
    19ba:	08c05363          	blez	a2,1a40 <__muldf3+0x3b4>
    19be:	0077f713          	and	a4,a5,7
    19c2:	cf01                	beqz	a4,19da <__muldf3+0x34e>
    19c4:	00f7f713          	and	a4,a5,15
    19c8:	4691                	li	a3,4
    19ca:	00d70863          	beq	a4,a3,19da <__muldf3+0x34e>
    19ce:	00478713          	add	a4,a5,4
    19d2:	00f736b3          	sltu	a3,a4,a5
    19d6:	9436                	add	s0,s0,a3
    19d8:	87ba                	mv	a5,a4
    19da:	00741713          	sll	a4,s0,0x7
    19de:	00075863          	bgez	a4,19ee <__muldf3+0x362>
    19e2:	ff000737          	lui	a4,0xff000
    19e6:	177d                	add	a4,a4,-1 # feffffff <__share_mem_end__+0xfde7ffff>
    19e8:	8c79                	and	s0,s0,a4
    19ea:	40050613          	add	a2,a0,1024
    19ee:	7fe00713          	li	a4,2046
    19f2:	0cc74c63          	blt	a4,a2,1aca <__muldf3+0x43e>
    19f6:	838d                	srl	a5,a5,0x3
    19f8:	01d41693          	sll	a3,s0,0x1d
    19fc:	8edd                	or	a3,a3,a5
    19fe:	00345713          	srl	a4,s0,0x3
    1a02:	0732                	sll	a4,a4,0xc
    1a04:	50b2                	lw	ra,44(sp)
    1a06:	5422                	lw	s0,40(sp)
    1a08:	0652                	sll	a2,a2,0x14
    1a0a:	8331                	srl	a4,a4,0xc
    1a0c:	05fe                	sll	a1,a1,0x1f
    1a0e:	8e59                	or	a2,a2,a4
    1a10:	00b667b3          	or	a5,a2,a1
    1a14:	5492                	lw	s1,36(sp)
    1a16:	5902                	lw	s2,32(sp)
    1a18:	49f2                	lw	s3,28(sp)
    1a1a:	4a62                	lw	s4,24(sp)
    1a1c:	4ad2                	lw	s5,20(sp)
    1a1e:	4b42                	lw	s6,16(sp)
    1a20:	4bb2                	lw	s7,12(sp)
    1a22:	8536                	mv	a0,a3
    1a24:	85be                	mv	a1,a5
    1a26:	6145                	add	sp,sp,48
    1a28:	8082                	ret
    1a2a:	463d                	li	a2,15
    1a2c:	0ac68a63          	beq	a3,a2,1ae0 <__muldf3+0x454>
    1a30:	462d                	li	a2,11
    1a32:	85d2                	mv	a1,s4
    1a34:	f6c687e3          	beq	a3,a2,19a2 <__muldf3+0x316>
    1a38:	8426                	mv	s0,s1
    1a3a:	87ca                	mv	a5,s2
    1a3c:	875e                	mv	a4,s7
    1a3e:	b79d                	j	19a4 <__muldf3+0x318>
    1a40:	4705                	li	a4,1
    1a42:	8f11                	sub	a4,a4,a2
    1a44:	03800693          	li	a3,56
    1a48:	0ae6c063          	blt	a3,a4,1ae8 <__muldf3+0x45c>
    1a4c:	46fd                	li	a3,31
    1a4e:	04e6ca63          	blt	a3,a4,1aa2 <__muldf3+0x416>
    1a52:	41e50513          	add	a0,a0,1054
    1a56:	00e7d633          	srl	a2,a5,a4
    1a5a:	00a416b3          	sll	a3,s0,a0
    1a5e:	00a79533          	sll	a0,a5,a0
    1a62:	8ed1                	or	a3,a3,a2
    1a64:	00a03533          	snez	a0,a0
    1a68:	00a6e7b3          	or	a5,a3,a0
    1a6c:	00e45733          	srl	a4,s0,a4
    1a70:	0077f693          	and	a3,a5,7
    1a74:	ce81                	beqz	a3,1a8c <__muldf3+0x400>
    1a76:	00f7f693          	and	a3,a5,15
    1a7a:	4611                	li	a2,4
    1a7c:	00c68863          	beq	a3,a2,1a8c <__muldf3+0x400>
    1a80:	00478693          	add	a3,a5,4
    1a84:	00f6b633          	sltu	a2,a3,a5
    1a88:	9732                	add	a4,a4,a2
    1a8a:	87b6                	mv	a5,a3
    1a8c:	00871693          	sll	a3,a4,0x8
    1a90:	0406cf63          	bltz	a3,1aee <__muldf3+0x462>
    1a94:	01d71693          	sll	a3,a4,0x1d
    1a98:	838d                	srl	a5,a5,0x3
    1a9a:	8edd                	or	a3,a3,a5
    1a9c:	830d                	srl	a4,a4,0x3
    1a9e:	4601                	li	a2,0
    1aa0:	b78d                	j	1a02 <__muldf3+0x376>
    1aa2:	5685                	li	a3,-31
    1aa4:	8e91                	sub	a3,a3,a2
    1aa6:	02000813          	li	a6,32
    1aaa:	00d456b3          	srl	a3,s0,a3
    1aae:	4601                	li	a2,0
    1ab0:	01070663          	beq	a4,a6,1abc <__muldf3+0x430>
    1ab4:	43e50613          	add	a2,a0,1086
    1ab8:	00c41633          	sll	a2,s0,a2
    1abc:	8e5d                	or	a2,a2,a5
    1abe:	00c03633          	snez	a2,a2
    1ac2:	00c6e7b3          	or	a5,a3,a2
    1ac6:	4701                	li	a4,0
    1ac8:	b765                	j	1a70 <__muldf3+0x3e4>
    1aca:	4701                	li	a4,0
    1acc:	4681                	li	a3,0
    1ace:	7ff00613          	li	a2,2047
    1ad2:	bf05                	j	1a02 <__muldf3+0x376>
    1ad4:	00080737          	lui	a4,0x80
    1ad8:	7ff00613          	li	a2,2047
    1adc:	4581                	li	a1,0
    1ade:	b715                	j	1a02 <__muldf3+0x376>
    1ae0:	00080737          	lui	a4,0x80
    1ae4:	4681                	li	a3,0
    1ae6:	bfcd                	j	1ad8 <__muldf3+0x44c>
    1ae8:	4701                	li	a4,0
    1aea:	4681                	li	a3,0
    1aec:	bf4d                	j	1a9e <__muldf3+0x412>
    1aee:	4701                	li	a4,0
    1af0:	4681                	li	a3,0
    1af2:	4605                	li	a2,1
    1af4:	b739                	j	1a02 <__muldf3+0x376>

00001af6 <__subdf3>:
    1af6:	00100837          	lui	a6,0x100
    1afa:	187d                	add	a6,a6,-1 # fffff <_stack+0x77fff>
    1afc:	1101                	add	sp,sp,-32
    1afe:	00b878b3          	and	a7,a6,a1
    1b02:	0145d713          	srl	a4,a1,0x14
    1b06:	01d55793          	srl	a5,a0,0x1d
    1b0a:	00d87833          	and	a6,a6,a3
    1b0e:	c84a                	sw	s2,16(sp)
    1b10:	7ff77913          	and	s2,a4,2047
    1b14:	00389713          	sll	a4,a7,0x3
    1b18:	0146d893          	srl	a7,a3,0x14
    1b1c:	ca26                	sw	s1,20(sp)
    1b1e:	8fd9                	or	a5,a5,a4
    1b20:	01f5d493          	srl	s1,a1,0x1f
    1b24:	01d65713          	srl	a4,a2,0x1d
    1b28:	080e                	sll	a6,a6,0x3
    1b2a:	ce06                	sw	ra,28(sp)
    1b2c:	cc22                	sw	s0,24(sp)
    1b2e:	c64e                	sw	s3,12(sp)
    1b30:	7ff8f893          	and	a7,a7,2047
    1b34:	7ff00593          	li	a1,2047
    1b38:	050e                	sll	a0,a0,0x3
    1b3a:	82fd                	srl	a3,a3,0x1f
    1b3c:	01076733          	or	a4,a4,a6
    1b40:	060e                	sll	a2,a2,0x3
    1b42:	00b89563          	bne	a7,a1,1b4c <__subdf3+0x56>
    1b46:	00c765b3          	or	a1,a4,a2
    1b4a:	e199                	bnez	a1,1b50 <__subdf3+0x5a>
    1b4c:	0016c693          	xor	a3,a3,1
    1b50:	41190833          	sub	a6,s2,a7
    1b54:	22969b63          	bne	a3,s1,1d8a <__subdf3+0x294>
    1b58:	0f005563          	blez	a6,1c42 <__subdf3+0x14c>
    1b5c:	02089963          	bnez	a7,1b8e <__subdf3+0x98>
    1b60:	00c766b3          	or	a3,a4,a2
    1b64:	52068263          	beqz	a3,2088 <__subdf3+0x592>
    1b68:	fff80593          	add	a1,a6,-1
    1b6c:	e991                	bnez	a1,1b80 <__subdf3+0x8a>
    1b6e:	962a                	add	a2,a2,a0
    1b70:	00a636b3          	sltu	a3,a2,a0
    1b74:	973e                	add	a4,a4,a5
    1b76:	8532                	mv	a0,a2
    1b78:	00d707b3          	add	a5,a4,a3
    1b7c:	4905                	li	s2,1
    1b7e:	a8b9                	j	1bdc <__subdf3+0xe6>
    1b80:	7ff00693          	li	a3,2047
    1b84:	00d81d63          	bne	a6,a3,1b9e <__subdf3+0xa8>
    1b88:	7ff00913          	li	s2,2047
    1b8c:	a25d                	j	1d32 <__subdf3+0x23c>
    1b8e:	7ff00693          	li	a3,2047
    1b92:	1ad90063          	beq	s2,a3,1d32 <__subdf3+0x23c>
    1b96:	008006b7          	lui	a3,0x800
    1b9a:	8f55                	or	a4,a4,a3
    1b9c:	85c2                	mv	a1,a6
    1b9e:	03800693          	li	a3,56
    1ba2:	08b6cb63          	blt	a3,a1,1c38 <__subdf3+0x142>
    1ba6:	46fd                	li	a3,31
    1ba8:	06b6c163          	blt	a3,a1,1c0a <__subdf3+0x114>
    1bac:	02000813          	li	a6,32
    1bb0:	40b80833          	sub	a6,a6,a1
    1bb4:	010716b3          	sll	a3,a4,a6
    1bb8:	00b658b3          	srl	a7,a2,a1
    1bbc:	01061833          	sll	a6,a2,a6
    1bc0:	0116e6b3          	or	a3,a3,a7
    1bc4:	01003833          	snez	a6,a6
    1bc8:	0106e6b3          	or	a3,a3,a6
    1bcc:	00b755b3          	srl	a1,a4,a1
    1bd0:	9536                	add	a0,a0,a3
    1bd2:	95be                	add	a1,a1,a5
    1bd4:	00d536b3          	sltu	a3,a0,a3
    1bd8:	00d587b3          	add	a5,a1,a3
    1bdc:	00879713          	sll	a4,a5,0x8
    1be0:	14075963          	bgez	a4,1d32 <__subdf3+0x23c>
    1be4:	0905                	add	s2,s2,1
    1be6:	7ff00713          	li	a4,2047
    1bea:	48e90c63          	beq	s2,a4,2082 <__subdf3+0x58c>
    1bee:	ff800737          	lui	a4,0xff800
    1bf2:	177d                	add	a4,a4,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
    1bf4:	8f7d                	and	a4,a4,a5
    1bf6:	00155793          	srl	a5,a0,0x1
    1bfa:	8905                	and	a0,a0,1
    1bfc:	8fc9                	or	a5,a5,a0
    1bfe:	01f71513          	sll	a0,a4,0x1f
    1c02:	8d5d                	or	a0,a0,a5
    1c04:	00175793          	srl	a5,a4,0x1
    1c08:	a22d                	j	1d32 <__subdf3+0x23c>
    1c0a:	fe058693          	add	a3,a1,-32
    1c0e:	02000893          	li	a7,32
    1c12:	00d756b3          	srl	a3,a4,a3
    1c16:	4801                	li	a6,0
    1c18:	01158863          	beq	a1,a7,1c28 <__subdf3+0x132>
    1c1c:	04000813          	li	a6,64
    1c20:	40b80833          	sub	a6,a6,a1
    1c24:	01071833          	sll	a6,a4,a6
    1c28:	00c86833          	or	a6,a6,a2
    1c2c:	01003833          	snez	a6,a6
    1c30:	0106e6b3          	or	a3,a3,a6
    1c34:	4581                	li	a1,0
    1c36:	bf69                	j	1bd0 <__subdf3+0xda>
    1c38:	00c766b3          	or	a3,a4,a2
    1c3c:	00d036b3          	snez	a3,a3
    1c40:	bfd5                	j	1c34 <__subdf3+0x13e>
    1c42:	0a080a63          	beqz	a6,1cf6 <__subdf3+0x200>
    1c46:	412886b3          	sub	a3,a7,s2
    1c4a:	02091063          	bnez	s2,1c6a <__subdf3+0x174>
    1c4e:	00a7e5b3          	or	a1,a5,a0
    1c52:	42058063          	beqz	a1,2072 <__subdf3+0x57c>
    1c56:	fff68593          	add	a1,a3,-1 # 7fffff <_stack+0x777fff>
    1c5a:	d991                	beqz	a1,1b6e <__subdf3+0x78>
    1c5c:	7ff00813          	li	a6,2047
    1c60:	01069d63          	bne	a3,a6,1c7a <__subdf3+0x184>
    1c64:	87ba                	mv	a5,a4
    1c66:	8532                	mv	a0,a2
    1c68:	b705                	j	1b88 <__subdf3+0x92>
    1c6a:	7ff00593          	li	a1,2047
    1c6e:	feb88be3          	beq	a7,a1,1c64 <__subdf3+0x16e>
    1c72:	008005b7          	lui	a1,0x800
    1c76:	8fcd                	or	a5,a5,a1
    1c78:	85b6                	mv	a1,a3
    1c7a:	03800693          	li	a3,56
    1c7e:	06b6c763          	blt	a3,a1,1cec <__subdf3+0x1f6>
    1c82:	46fd                	li	a3,31
    1c84:	02b6cd63          	blt	a3,a1,1cbe <__subdf3+0x1c8>
    1c88:	02000813          	li	a6,32
    1c8c:	40b80833          	sub	a6,a6,a1
    1c90:	010796b3          	sll	a3,a5,a6
    1c94:	00b55333          	srl	t1,a0,a1
    1c98:	01051833          	sll	a6,a0,a6
    1c9c:	0066e6b3          	or	a3,a3,t1
    1ca0:	01003833          	snez	a6,a6
    1ca4:	0106e6b3          	or	a3,a3,a6
    1ca8:	00b7d5b3          	srl	a1,a5,a1
    1cac:	9636                	add	a2,a2,a3
    1cae:	95ba                	add	a1,a1,a4
    1cb0:	00d636b3          	sltu	a3,a2,a3
    1cb4:	8532                	mv	a0,a2
    1cb6:	00d587b3          	add	a5,a1,a3
    1cba:	8946                	mv	s2,a7
    1cbc:	b705                	j	1bdc <__subdf3+0xe6>
    1cbe:	fe058693          	add	a3,a1,-32 # 7fffe0 <_stack+0x777fe0>
    1cc2:	02000313          	li	t1,32
    1cc6:	00d7d6b3          	srl	a3,a5,a3
    1cca:	4801                	li	a6,0
    1ccc:	00658863          	beq	a1,t1,1cdc <__subdf3+0x1e6>
    1cd0:	04000813          	li	a6,64
    1cd4:	40b80833          	sub	a6,a6,a1
    1cd8:	01079833          	sll	a6,a5,a6
    1cdc:	00a86833          	or	a6,a6,a0
    1ce0:	01003833          	snez	a6,a6
    1ce4:	0106e6b3          	or	a3,a3,a6
    1ce8:	4581                	li	a1,0
    1cea:	b7c9                	j	1cac <__subdf3+0x1b6>
    1cec:	00a7e6b3          	or	a3,a5,a0
    1cf0:	00d036b3          	snez	a3,a3
    1cf4:	bfd5                	j	1ce8 <__subdf3+0x1f2>
    1cf6:	00190693          	add	a3,s2,1
    1cfa:	7fe6f593          	and	a1,a3,2046
    1cfe:	e5ad                	bnez	a1,1d68 <__subdf3+0x272>
    1d00:	00a7e6b3          	or	a3,a5,a0
    1d04:	04091763          	bnez	s2,1d52 <__subdf3+0x25c>
    1d08:	36068863          	beqz	a3,2078 <__subdf3+0x582>
    1d0c:	00c766b3          	or	a3,a4,a2
    1d10:	c28d                	beqz	a3,1d32 <__subdf3+0x23c>
    1d12:	962a                	add	a2,a2,a0
    1d14:	00a636b3          	sltu	a3,a2,a0
    1d18:	973e                	add	a4,a4,a5
    1d1a:	00d707b3          	add	a5,a4,a3
    1d1e:	00879713          	sll	a4,a5,0x8
    1d22:	8532                	mv	a0,a2
    1d24:	00075763          	bgez	a4,1d32 <__subdf3+0x23c>
    1d28:	ff800737          	lui	a4,0xff800
    1d2c:	177d                	add	a4,a4,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
    1d2e:	8ff9                	and	a5,a5,a4
    1d30:	4905                	li	s2,1
    1d32:	00757713          	and	a4,a0,7
    1d36:	36070163          	beqz	a4,2098 <__subdf3+0x5a2>
    1d3a:	00f57713          	and	a4,a0,15
    1d3e:	4691                	li	a3,4
    1d40:	34d70c63          	beq	a4,a3,2098 <__subdf3+0x5a2>
    1d44:	00450713          	add	a4,a0,4
    1d48:	00a736b3          	sltu	a3,a4,a0
    1d4c:	97b6                	add	a5,a5,a3
    1d4e:	853a                	mv	a0,a4
    1d50:	a6a1                	j	2098 <__subdf3+0x5a2>
    1d52:	da89                	beqz	a3,1c64 <__subdf3+0x16e>
    1d54:	8e59                	or	a2,a2,a4
    1d56:	e20609e3          	beqz	a2,1b88 <__subdf3+0x92>
    1d5a:	4481                	li	s1,0
    1d5c:	004007b7          	lui	a5,0x400
    1d60:	4501                	li	a0,0
    1d62:	7ff00913          	li	s2,2047
    1d66:	ae0d                	j	2098 <__subdf3+0x5a2>
    1d68:	7ff00593          	li	a1,2047
    1d6c:	30b68963          	beq	a3,a1,207e <__subdf3+0x588>
    1d70:	962a                	add	a2,a2,a0
    1d72:	00a63533          	sltu	a0,a2,a0
    1d76:	973e                	add	a4,a4,a5
    1d78:	972a                	add	a4,a4,a0
    1d7a:	01f71513          	sll	a0,a4,0x1f
    1d7e:	8205                	srl	a2,a2,0x1
    1d80:	8d51                	or	a0,a0,a2
    1d82:	00175793          	srl	a5,a4,0x1
    1d86:	8936                	mv	s2,a3
    1d88:	b76d                	j	1d32 <__subdf3+0x23c>
    1d8a:	0d005a63          	blez	a6,1e5e <__subdf3+0x368>
    1d8e:	08089463          	bnez	a7,1e16 <__subdf3+0x320>
    1d92:	00c766b3          	or	a3,a4,a2
    1d96:	2e068963          	beqz	a3,2088 <__subdf3+0x592>
    1d9a:	fff80693          	add	a3,a6,-1
    1d9e:	ee81                	bnez	a3,1db6 <__subdf3+0x2c0>
    1da0:	40c50633          	sub	a2,a0,a2
    1da4:	00c536b3          	sltu	a3,a0,a2
    1da8:	40e78733          	sub	a4,a5,a4
    1dac:	8532                	mv	a0,a2
    1dae:	40d707b3          	sub	a5,a4,a3
    1db2:	4905                	li	s2,1
    1db4:	a0b9                	j	1e02 <__subdf3+0x30c>
    1db6:	7ff00593          	li	a1,2047
    1dba:	dcb807e3          	beq	a6,a1,1b88 <__subdf3+0x92>
    1dbe:	03800593          	li	a1,56
    1dc2:	08d5ca63          	blt	a1,a3,1e56 <__subdf3+0x360>
    1dc6:	45fd                	li	a1,31
    1dc8:	06d5c063          	blt	a1,a3,1e28 <__subdf3+0x332>
    1dcc:	02000813          	li	a6,32
    1dd0:	40d80833          	sub	a6,a6,a3
    1dd4:	00d658b3          	srl	a7,a2,a3
    1dd8:	010715b3          	sll	a1,a4,a6
    1ddc:	01061833          	sll	a6,a2,a6
    1de0:	0115e5b3          	or	a1,a1,a7
    1de4:	01003833          	snez	a6,a6
    1de8:	0105e633          	or	a2,a1,a6
    1dec:	00d756b3          	srl	a3,a4,a3
    1df0:	40c50633          	sub	a2,a0,a2
    1df4:	00c53733          	sltu	a4,a0,a2
    1df8:	40d786b3          	sub	a3,a5,a3
    1dfc:	8532                	mv	a0,a2
    1dfe:	40e687b3          	sub	a5,a3,a4
    1e02:	00879713          	sll	a4,a5,0x8
    1e06:	f20756e3          	bgez	a4,1d32 <__subdf3+0x23c>
    1e0a:	00800437          	lui	s0,0x800
    1e0e:	147d                	add	s0,s0,-1 # 7fffff <_stack+0x777fff>
    1e10:	8c7d                	and	s0,s0,a5
    1e12:	89aa                	mv	s3,a0
    1e14:	aa55                	j	1fc8 <__subdf3+0x4d2>
    1e16:	7ff00693          	li	a3,2047
    1e1a:	f0d90ce3          	beq	s2,a3,1d32 <__subdf3+0x23c>
    1e1e:	008006b7          	lui	a3,0x800
    1e22:	8f55                	or	a4,a4,a3
    1e24:	86c2                	mv	a3,a6
    1e26:	bf61                	j	1dbe <__subdf3+0x2c8>
    1e28:	fe068593          	add	a1,a3,-32 # 7fffe0 <_stack+0x777fe0>
    1e2c:	02000893          	li	a7,32
    1e30:	00b755b3          	srl	a1,a4,a1
    1e34:	4801                	li	a6,0
    1e36:	01168863          	beq	a3,a7,1e46 <__subdf3+0x350>
    1e3a:	04000813          	li	a6,64
    1e3e:	40d80833          	sub	a6,a6,a3
    1e42:	01071833          	sll	a6,a4,a6
    1e46:	00c86833          	or	a6,a6,a2
    1e4a:	01003833          	snez	a6,a6
    1e4e:	0105e633          	or	a2,a1,a6
    1e52:	4681                	li	a3,0
    1e54:	bf71                	j	1df0 <__subdf3+0x2fa>
    1e56:	8e59                	or	a2,a2,a4
    1e58:	00c03633          	snez	a2,a2
    1e5c:	bfdd                	j	1e52 <__subdf3+0x35c>
    1e5e:	0c080663          	beqz	a6,1f2a <__subdf3+0x434>
    1e62:	41288833          	sub	a6,a7,s2
    1e66:	02091b63          	bnez	s2,1e9c <__subdf3+0x3a6>
    1e6a:	00a7e5b3          	or	a1,a5,a0
    1e6e:	20058f63          	beqz	a1,208c <__subdf3+0x596>
    1e72:	fff80593          	add	a1,a6,-1
    1e76:	e991                	bnez	a1,1e8a <__subdf3+0x394>
    1e78:	40a60533          	sub	a0,a2,a0
    1e7c:	8f1d                	sub	a4,a4,a5
    1e7e:	00a63633          	sltu	a2,a2,a0
    1e82:	40c707b3          	sub	a5,a4,a2
    1e86:	84b6                	mv	s1,a3
    1e88:	b72d                	j	1db2 <__subdf3+0x2bc>
    1e8a:	7ff00313          	li	t1,2047
    1e8e:	00681f63          	bne	a6,t1,1eac <__subdf3+0x3b6>
    1e92:	87ba                	mv	a5,a4
    1e94:	8532                	mv	a0,a2
    1e96:	7ff00913          	li	s2,2047
    1e9a:	a845                	j	1f4a <__subdf3+0x454>
    1e9c:	7ff00593          	li	a1,2047
    1ea0:	feb889e3          	beq	a7,a1,1e92 <__subdf3+0x39c>
    1ea4:	008005b7          	lui	a1,0x800
    1ea8:	8fcd                	or	a5,a5,a1
    1eaa:	85c2                	mv	a1,a6
    1eac:	03800813          	li	a6,56
    1eb0:	06b84963          	blt	a6,a1,1f22 <__subdf3+0x42c>
    1eb4:	487d                	li	a6,31
    1eb6:	02b84f63          	blt	a6,a1,1ef4 <__subdf3+0x3fe>
    1eba:	02000313          	li	t1,32
    1ebe:	40b30333          	sub	t1,t1,a1
    1ec2:	00b55e33          	srl	t3,a0,a1
    1ec6:	00679833          	sll	a6,a5,t1
    1eca:	00651333          	sll	t1,a0,t1
    1ece:	01c86833          	or	a6,a6,t3
    1ed2:	00603333          	snez	t1,t1
    1ed6:	00686533          	or	a0,a6,t1
    1eda:	00b7d5b3          	srl	a1,a5,a1
    1ede:	40a60533          	sub	a0,a2,a0
    1ee2:	40b705b3          	sub	a1,a4,a1
    1ee6:	00a63633          	sltu	a2,a2,a0
    1eea:	40c587b3          	sub	a5,a1,a2
    1eee:	8946                	mv	s2,a7
    1ef0:	84b6                	mv	s1,a3
    1ef2:	bf01                	j	1e02 <__subdf3+0x30c>
    1ef4:	fe058813          	add	a6,a1,-32 # 7fffe0 <_stack+0x777fe0>
    1ef8:	02000e13          	li	t3,32
    1efc:	0107d833          	srl	a6,a5,a6
    1f00:	4301                	li	t1,0
    1f02:	01c58863          	beq	a1,t3,1f12 <__subdf3+0x41c>
    1f06:	04000313          	li	t1,64
    1f0a:	40b30333          	sub	t1,t1,a1
    1f0e:	00679333          	sll	t1,a5,t1
    1f12:	00a36333          	or	t1,t1,a0
    1f16:	00603333          	snez	t1,t1
    1f1a:	00686533          	or	a0,a6,t1
    1f1e:	4581                	li	a1,0
    1f20:	bf7d                	j	1ede <__subdf3+0x3e8>
    1f22:	8d5d                	or	a0,a0,a5
    1f24:	00a03533          	snez	a0,a0
    1f28:	bfdd                	j	1f1e <__subdf3+0x428>
    1f2a:	00190593          	add	a1,s2,1
    1f2e:	7fe5f593          	and	a1,a1,2046
    1f32:	e5b5                	bnez	a1,1f9e <__subdf3+0x4a8>
    1f34:	00c765b3          	or	a1,a4,a2
    1f38:	00a7e833          	or	a6,a5,a0
    1f3c:	04091663          	bnez	s2,1f88 <__subdf3+0x492>
    1f40:	00081763          	bnez	a6,1f4e <__subdf3+0x458>
    1f44:	cdf1                	beqz	a1,2020 <__subdf3+0x52a>
    1f46:	87ba                	mv	a5,a4
    1f48:	8532                	mv	a0,a2
    1f4a:	84b6                	mv	s1,a3
    1f4c:	b3dd                	j	1d32 <__subdf3+0x23c>
    1f4e:	de0582e3          	beqz	a1,1d32 <__subdf3+0x23c>
    1f52:	40c50833          	sub	a6,a0,a2
    1f56:	010538b3          	sltu	a7,a0,a6
    1f5a:	40e785b3          	sub	a1,a5,a4
    1f5e:	411585b3          	sub	a1,a1,a7
    1f62:	00859893          	sll	a7,a1,0x8
    1f66:	0008da63          	bgez	a7,1f7a <__subdf3+0x484>
    1f6a:	40a60533          	sub	a0,a2,a0
    1f6e:	8f1d                	sub	a4,a4,a5
    1f70:	00a63633          	sltu	a2,a2,a0
    1f74:	40c707b3          	sub	a5,a4,a2
    1f78:	bfc9                	j	1f4a <__subdf3+0x454>
    1f7a:	00b86533          	or	a0,a6,a1
    1f7e:	10050b63          	beqz	a0,2094 <__subdf3+0x59e>
    1f82:	87ae                	mv	a5,a1
    1f84:	8542                	mv	a0,a6
    1f86:	b375                	j	1d32 <__subdf3+0x23c>
    1f88:	00081863          	bnez	a6,1f98 <__subdf3+0x4a2>
    1f8c:	dc0587e3          	beqz	a1,1d5a <__subdf3+0x264>
    1f90:	87ba                	mv	a5,a4
    1f92:	8532                	mv	a0,a2
    1f94:	84b6                	mv	s1,a3
    1f96:	becd                	j	1b88 <__subdf3+0x92>
    1f98:	be0588e3          	beqz	a1,1b88 <__subdf3+0x92>
    1f9c:	bb7d                	j	1d5a <__subdf3+0x264>
    1f9e:	40c505b3          	sub	a1,a0,a2
    1fa2:	00b53833          	sltu	a6,a0,a1
    1fa6:	40e78433          	sub	s0,a5,a4
    1faa:	41040433          	sub	s0,s0,a6
    1fae:	00841813          	sll	a6,s0,0x8
    1fb2:	89ae                	mv	s3,a1
    1fb4:	06085363          	bgez	a6,201a <__subdf3+0x524>
    1fb8:	40a609b3          	sub	s3,a2,a0
    1fbc:	40f70433          	sub	s0,a4,a5
    1fc0:	01363633          	sltu	a2,a2,s3
    1fc4:	8c11                	sub	s0,s0,a2
    1fc6:	84b6                	mv	s1,a3
    1fc8:	cc31                	beqz	s0,2024 <__subdf3+0x52e>
    1fca:	8522                	mv	a0,s0
    1fcc:	2439                	jal	21da <__clzsi2>
    1fce:	ff850693          	add	a3,a0,-8
    1fd2:	02000793          	li	a5,32
    1fd6:	8f95                	sub	a5,a5,a3
    1fd8:	00d41433          	sll	s0,s0,a3
    1fdc:	00f9d7b3          	srl	a5,s3,a5
    1fe0:	8fc1                	or	a5,a5,s0
    1fe2:	00d99433          	sll	s0,s3,a3
    1fe6:	0726ce63          	blt	a3,s2,2062 <__subdf3+0x56c>
    1fea:	412686b3          	sub	a3,a3,s2
    1fee:	00168613          	add	a2,a3,1
    1ff2:	477d                	li	a4,31
    1ff4:	04c74463          	blt	a4,a2,203c <__subdf3+0x546>
    1ff8:	02000713          	li	a4,32
    1ffc:	8f11                	sub	a4,a4,a2
    1ffe:	00e79533          	sll	a0,a5,a4
    2002:	00c456b3          	srl	a3,s0,a2
    2006:	00e41733          	sll	a4,s0,a4
    200a:	8d55                	or	a0,a0,a3
    200c:	00e03733          	snez	a4,a4
    2010:	8d59                	or	a0,a0,a4
    2012:	00c7d7b3          	srl	a5,a5,a2
    2016:	4901                	li	s2,0
    2018:	bb29                	j	1d32 <__subdf3+0x23c>
    201a:	8dc1                	or	a1,a1,s0
    201c:	f5d5                	bnez	a1,1fc8 <__subdf3+0x4d2>
    201e:	4901                	li	s2,0
    2020:	4481                	li	s1,0
    2022:	a085                	j	2082 <__subdf3+0x58c>
    2024:	854e                	mv	a0,s3
    2026:	2a55                	jal	21da <__clzsi2>
    2028:	01850693          	add	a3,a0,24
    202c:	47fd                	li	a5,31
    202e:	fad7d2e3          	bge	a5,a3,1fd2 <__subdf3+0x4dc>
    2032:	ff850793          	add	a5,a0,-8
    2036:	00f997b3          	sll	a5,s3,a5
    203a:	b775                	j	1fe6 <__subdf3+0x4f0>
    203c:	1685                	add	a3,a3,-31
    203e:	00d7d533          	srl	a0,a5,a3
    2042:	02000693          	li	a3,32
    2046:	4701                	li	a4,0
    2048:	00d60763          	beq	a2,a3,2056 <__subdf3+0x560>
    204c:	04000713          	li	a4,64
    2050:	8f11                	sub	a4,a4,a2
    2052:	00e79733          	sll	a4,a5,a4
    2056:	8f41                	or	a4,a4,s0
    2058:	00e03733          	snez	a4,a4
    205c:	8d59                	or	a0,a0,a4
    205e:	4781                	li	a5,0
    2060:	bf5d                	j	2016 <__subdf3+0x520>
    2062:	ff800737          	lui	a4,0xff800
    2066:	177d                	add	a4,a4,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
    2068:	40d90933          	sub	s2,s2,a3
    206c:	8ff9                	and	a5,a5,a4
    206e:	8522                	mv	a0,s0
    2070:	b1c9                	j	1d32 <__subdf3+0x23c>
    2072:	87ba                	mv	a5,a4
    2074:	8532                	mv	a0,a2
    2076:	bb01                	j	1d86 <__subdf3+0x290>
    2078:	87ba                	mv	a5,a4
    207a:	8532                	mv	a0,a2
    207c:	b95d                	j	1d32 <__subdf3+0x23c>
    207e:	7ff00913          	li	s2,2047
    2082:	4781                	li	a5,0
    2084:	4501                	li	a0,0
    2086:	a809                	j	2098 <__subdf3+0x5a2>
    2088:	8942                	mv	s2,a6
    208a:	b165                	j	1d32 <__subdf3+0x23c>
    208c:	87ba                	mv	a5,a4
    208e:	8532                	mv	a0,a2
    2090:	8942                	mv	s2,a6
    2092:	bd65                	j	1f4a <__subdf3+0x454>
    2094:	4781                	li	a5,0
    2096:	4481                	li	s1,0
    2098:	00879713          	sll	a4,a5,0x8
    209c:	00075b63          	bgez	a4,20b2 <__subdf3+0x5bc>
    20a0:	0905                	add	s2,s2,1
    20a2:	7ff00713          	li	a4,2047
    20a6:	04e90b63          	beq	s2,a4,20fc <__subdf3+0x606>
    20aa:	ff800737          	lui	a4,0xff800
    20ae:	177d                	add	a4,a4,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
    20b0:	8ff9                	and	a5,a5,a4
    20b2:	01d79693          	sll	a3,a5,0x1d
    20b6:	810d                	srl	a0,a0,0x3
    20b8:	7ff00713          	li	a4,2047
    20bc:	8ec9                	or	a3,a3,a0
    20be:	838d                	srl	a5,a5,0x3
    20c0:	00e91963          	bne	s2,a4,20d2 <__subdf3+0x5dc>
    20c4:	8edd                	or	a3,a3,a5
    20c6:	4781                	li	a5,0
    20c8:	c689                	beqz	a3,20d2 <__subdf3+0x5dc>
    20ca:	000807b7          	lui	a5,0x80
    20ce:	4681                	li	a3,0
    20d0:	4481                	li	s1,0
    20d2:	01491713          	sll	a4,s2,0x14
    20d6:	7ff00637          	lui	a2,0x7ff00
    20da:	07b2                	sll	a5,a5,0xc
    20dc:	8f71                	and	a4,a4,a2
    20de:	40f2                	lw	ra,28(sp)
    20e0:	4462                	lw	s0,24(sp)
    20e2:	83b1                	srl	a5,a5,0xc
    20e4:	8fd9                	or	a5,a5,a4
    20e6:	01f49713          	sll	a4,s1,0x1f
    20ea:	00e7e633          	or	a2,a5,a4
    20ee:	44d2                	lw	s1,20(sp)
    20f0:	4942                	lw	s2,16(sp)
    20f2:	49b2                	lw	s3,12(sp)
    20f4:	8536                	mv	a0,a3
    20f6:	85b2                	mv	a1,a2
    20f8:	6105                	add	sp,sp,32
    20fa:	8082                	ret
    20fc:	4781                	li	a5,0
    20fe:	4501                	li	a0,0
    2100:	bf4d                	j	20b2 <__subdf3+0x5bc>

00002102 <__fixunsdfsi>:
    2102:	0145d713          	srl	a4,a1,0x14
    2106:	00100837          	lui	a6,0x100
    210a:	fff80793          	add	a5,a6,-1 # fffff <_stack+0x77fff>
    210e:	7ff77713          	and	a4,a4,2047
    2112:	3fe00613          	li	a2,1022
    2116:	8fed                	and	a5,a5,a1
    2118:	86aa                	mv	a3,a0
    211a:	81fd                	srl	a1,a1,0x1f
    211c:	04e65363          	bge	a2,a4,2162 <__fixunsdfsi+0x60>
    2120:	0015c613          	xor	a2,a1,1
    2124:	41e60613          	add	a2,a2,1054 # 7ff0041e <__share_mem_end__+0x7ed8041e>
    2128:	fff58513          	add	a0,a1,-1
    212c:	02c75c63          	bge	a4,a2,2164 <__fixunsdfsi+0x62>
    2130:	4501                	li	a0,0
    2132:	e98d                	bnez	a1,2164 <__fixunsdfsi+0x62>
    2134:	43300613          	li	a2,1075
    2138:	8e19                	sub	a2,a2,a4
    213a:	45fd                	li	a1,31
    213c:	0107e7b3          	or	a5,a5,a6
    2140:	00c5ca63          	blt	a1,a2,2154 <__fixunsdfsi+0x52>
    2144:	bed70713          	add	a4,a4,-1043
    2148:	00e797b3          	sll	a5,a5,a4
    214c:	00c6d533          	srl	a0,a3,a2
    2150:	8d5d                	or	a0,a0,a5
    2152:	8082                	ret
    2154:	41300693          	li	a3,1043
    2158:	40e68733          	sub	a4,a3,a4
    215c:	00e7d533          	srl	a0,a5,a4
    2160:	8082                	ret
    2162:	4501                	li	a0,0
    2164:	8082                	ret

00002166 <__floatunsidf>:
    2166:	1141                	add	sp,sp,-16
    2168:	c422                	sw	s0,8(sp)
    216a:	c606                	sw	ra,12(sp)
    216c:	842a                	mv	s0,a0
    216e:	cd1d                	beqz	a0,21ac <__floatunsidf+0x46>
    2170:	20ad                	jal	21da <__clzsi2>
    2172:	41e00713          	li	a4,1054
    2176:	47a9                	li	a5,10
    2178:	8f09                	sub	a4,a4,a0
    217a:	02a7c463          	blt	a5,a0,21a2 <__floatunsidf+0x3c>
    217e:	47ad                	li	a5,11
    2180:	8f89                	sub	a5,a5,a0
    2182:	0555                	add	a0,a0,21
    2184:	00f457b3          	srl	a5,s0,a5
    2188:	00a41433          	sll	s0,s0,a0
    218c:	40b2                	lw	ra,12(sp)
    218e:	8522                	mv	a0,s0
    2190:	07b2                	sll	a5,a5,0xc
    2192:	4422                	lw	s0,8(sp)
    2194:	0752                	sll	a4,a4,0x14
    2196:	83b1                	srl	a5,a5,0xc
    2198:	00f766b3          	or	a3,a4,a5
    219c:	85b6                	mv	a1,a3
    219e:	0141                	add	sp,sp,16
    21a0:	8082                	ret
    21a2:	1555                	add	a0,a0,-11
    21a4:	00a417b3          	sll	a5,s0,a0
    21a8:	4401                	li	s0,0
    21aa:	b7cd                	j	218c <__floatunsidf+0x26>
    21ac:	4781                	li	a5,0
    21ae:	4701                	li	a4,0
    21b0:	bff1                	j	218c <__floatunsidf+0x26>

000021b2 <__ashldi3>:
    21b2:	ca19                	beqz	a2,21c8 <__ashldi3+0x16>
    21b4:	02000793          	li	a5,32
    21b8:	8f91                	sub	a5,a5,a2
    21ba:	00f04863          	bgtz	a5,21ca <__ashldi3+0x18>
    21be:	1601                	add	a2,a2,-32
    21c0:	00c515b3          	sll	a1,a0,a2
    21c4:	4701                	li	a4,0
    21c6:	853a                	mv	a0,a4
    21c8:	8082                	ret
    21ca:	00c51733          	sll	a4,a0,a2
    21ce:	00c595b3          	sll	a1,a1,a2
    21d2:	00f55533          	srl	a0,a0,a5
    21d6:	8dc9                	or	a1,a1,a0
    21d8:	b7fd                	j	21c6 <__ashldi3+0x14>

000021da <__clzsi2>:
    21da:	67c1                	lui	a5,0x10
    21dc:	02f57563          	bgeu	a0,a5,2206 <__clzsi2+0x2c>
    21e0:	10053793          	sltiu	a5,a0,256
    21e4:	0017b793          	seqz	a5,a5
    21e8:	078e                	sll	a5,a5,0x3
    21ea:	6729                	lui	a4,0xa
    21ec:	02000693          	li	a3,32
    21f0:	8e9d                	sub	a3,a3,a5
    21f2:	00f55533          	srl	a0,a0,a5
    21f6:	adc70793          	add	a5,a4,-1316 # 9adc <__clz_tab>
    21fa:	97aa                	add	a5,a5,a0
    21fc:	0007c503          	lbu	a0,0(a5) # 10000 <__fast_load_addr__+0x5aa0>
    2200:	40a68533          	sub	a0,a3,a0
    2204:	8082                	ret
    2206:	01000737          	lui	a4,0x1000
    220a:	47e1                	li	a5,24
    220c:	fce57fe3          	bgeu	a0,a4,21ea <__clzsi2+0x10>
    2210:	47c1                	li	a5,16
    2212:	bfe1                	j	21ea <__clzsi2+0x10>

00002214 <memcpy>:
    2214:	832a                	mv	t1,a0
    2216:	ca09                	beqz	a2,2228 <memcpy+0x14>
    2218:	00058383          	lb	t2,0(a1)
    221c:	00730023          	sb	t2,0(t1)
    2220:	167d                	add	a2,a2,-1
    2222:	0305                	add	t1,t1,1
    2224:	0585                	add	a1,a1,1
    2226:	fa6d                	bnez	a2,2218 <memcpy+0x4>
    2228:	8082                	ret

0000222a <memset>:
    222a:	832a                	mv	t1,a0
    222c:	c611                	beqz	a2,2238 <memset+0xe>
    222e:	00b30023          	sb	a1,0(t1)
    2232:	167d                	add	a2,a2,-1
    2234:	0305                	add	t1,t1,1
    2236:	fe65                	bnez	a2,222e <memset+0x4>
    2238:	8082                	ret

0000223a <memmove>:
    223a:	c215                	beqz	a2,225e <memmove+0x24>
    223c:	832a                	mv	t1,a0
    223e:	4685                	li	a3,1
    2240:	00b56763          	bltu	a0,a1,224e <memmove+0x14>
    2244:	56fd                	li	a3,-1
    2246:	fff60713          	add	a4,a2,-1
    224a:	933a                	add	t1,t1,a4
    224c:	95ba                	add	a1,a1,a4
    224e:	00058383          	lb	t2,0(a1)
    2252:	00730023          	sb	t2,0(t1)
    2256:	167d                	add	a2,a2,-1
    2258:	9336                	add	t1,t1,a3
    225a:	95b6                	add	a1,a1,a3
    225c:	fa6d                	bnez	a2,224e <memmove+0x14>
    225e:	8082                	ret

00002260 <__eqdf2>:
    2260:	0145d713          	srl	a4,a1,0x14
    2264:	001007b7          	lui	a5,0x100
    2268:	17fd                	add	a5,a5,-1 # fffff <_stack+0x77fff>
    226a:	0146d813          	srl	a6,a3,0x14
    226e:	832a                	mv	t1,a0
    2270:	8eaa                	mv	t4,a0
    2272:	7ff77713          	and	a4,a4,2047
    2276:	7ff00513          	li	a0,2047
    227a:	00b7f8b3          	and	a7,a5,a1
    227e:	8f32                	mv	t5,a2
    2280:	8ff5                	and	a5,a5,a3
    2282:	81fd                	srl	a1,a1,0x1f
    2284:	7ff87813          	and	a6,a6,2047
    2288:	82fd                	srl	a3,a3,0x1f
    228a:	00a71a63          	bne	a4,a0,229e <__eqdf2+0x3e>
    228e:	0068ee33          	or	t3,a7,t1
    2292:	4505                	li	a0,1
    2294:	000e1463          	bnez	t3,229c <__eqdf2+0x3c>
    2298:	00e80563          	beq	a6,a4,22a2 <__eqdf2+0x42>
    229c:	8082                	ret
    229e:	00a81563          	bne	a6,a0,22a8 <__eqdf2+0x48>
    22a2:	8e5d                	or	a2,a2,a5
    22a4:	4505                	li	a0,1
    22a6:	fa7d                	bnez	a2,229c <__eqdf2+0x3c>
    22a8:	4505                	li	a0,1
    22aa:	ff0719e3          	bne	a4,a6,229c <__eqdf2+0x3c>
    22ae:	fef897e3          	bne	a7,a5,229c <__eqdf2+0x3c>
    22b2:	ffee95e3          	bne	t4,t5,229c <__eqdf2+0x3c>
    22b6:	00d58863          	beq	a1,a3,22c6 <__eqdf2+0x66>
    22ba:	f36d                	bnez	a4,229c <__eqdf2+0x3c>
    22bc:	0068e8b3          	or	a7,a7,t1
    22c0:	01103533          	snez	a0,a7
    22c4:	8082                	ret
    22c6:	4501                	li	a0,0
    22c8:	8082                	ret

000022ca <__gedf2>:
    22ca:	0146d793          	srl	a5,a3,0x14
    22ce:	0145d893          	srl	a7,a1,0x14
    22d2:	00100737          	lui	a4,0x100
    22d6:	177d                	add	a4,a4,-1 # fffff <_stack+0x77fff>
    22d8:	882a                	mv	a6,a0
    22da:	8e2a                	mv	t3,a0
    22dc:	7ff8f893          	and	a7,a7,2047
    22e0:	7ff7f513          	and	a0,a5,2047
    22e4:	7ff00793          	li	a5,2047
    22e8:	00b77333          	and	t1,a4,a1
    22ec:	8eb2                	mv	t4,a2
    22ee:	8f75                	and	a4,a4,a3
    22f0:	81fd                	srl	a1,a1,0x1f
    22f2:	82fd                	srl	a3,a3,0x1f
    22f4:	00f89563          	bne	a7,a5,22fe <__gedf2+0x34>
    22f8:	010367b3          	or	a5,t1,a6
    22fc:	eba9                	bnez	a5,234e <__gedf2+0x84>
    22fe:	7ff00793          	li	a5,2047
    2302:	00f51563          	bne	a0,a5,230c <__gedf2+0x42>
    2306:	00c767b3          	or	a5,a4,a2
    230a:	e3b1                	bnez	a5,234e <__gedf2+0x84>
    230c:	4781                	li	a5,0
    230e:	00089663          	bnez	a7,231a <__gedf2+0x50>
    2312:	01036833          	or	a6,t1,a6
    2316:	00183793          	seqz	a5,a6
    231a:	ed05                	bnez	a0,2352 <__gedf2+0x88>
    231c:	8e59                	or	a2,a2,a4
    231e:	c791                	beqz	a5,232a <__gedf2+0x60>
    2320:	ca01                	beqz	a2,2330 <__gedf2+0x66>
    2322:	4505                	li	a0,1
    2324:	e691                	bnez	a3,2330 <__gedf2+0x66>
    2326:	557d                	li	a0,-1
    2328:	8082                	ret
    232a:	e60d                	bnez	a2,2354 <__gedf2+0x8a>
    232c:	557d                	li	a0,-1
    232e:	c98d                	beqz	a1,2360 <__gedf2+0x96>
    2330:	8082                	ret
    2332:	fea8c8e3          	blt	a7,a0,2322 <__gedf2+0x58>
    2336:	fe676be3          	bltu	a4,t1,232c <__gedf2+0x62>
    233a:	00e31763          	bne	t1,a4,2348 <__gedf2+0x7e>
    233e:	ffcee7e3          	bltu	t4,t3,232c <__gedf2+0x62>
    2342:	4501                	li	a0,0
    2344:	ffde76e3          	bgeu	t3,t4,2330 <__gedf2+0x66>
    2348:	4505                	li	a0,1
    234a:	f1fd                	bnez	a1,2330 <__gedf2+0x66>
    234c:	bfe9                	j	2326 <__gedf2+0x5c>
    234e:	5579                	li	a0,-2
    2350:	8082                	ret
    2352:	fbe1                	bnez	a5,2322 <__gedf2+0x58>
    2354:	fcb69ce3          	bne	a3,a1,232c <__gedf2+0x62>
    2358:	fd155de3          	bge	a0,a7,2332 <__gedf2+0x68>
    235c:	557d                	li	a0,-1
    235e:	fae9                	bnez	a3,2330 <__gedf2+0x66>
    2360:	4505                	li	a0,1
    2362:	8082                	ret

00002364 <__ledf2>:
    2364:	0146d793          	srl	a5,a3,0x14
    2368:	0145d893          	srl	a7,a1,0x14
    236c:	00100737          	lui	a4,0x100
    2370:	177d                	add	a4,a4,-1 # fffff <_stack+0x77fff>
    2372:	882a                	mv	a6,a0
    2374:	8e2a                	mv	t3,a0
    2376:	7ff8f893          	and	a7,a7,2047
    237a:	7ff7f513          	and	a0,a5,2047
    237e:	7ff00793          	li	a5,2047
    2382:	00b77333          	and	t1,a4,a1
    2386:	8eb2                	mv	t4,a2
    2388:	8f75                	and	a4,a4,a3
    238a:	81fd                	srl	a1,a1,0x1f
    238c:	82fd                	srl	a3,a3,0x1f
    238e:	00f89563          	bne	a7,a5,2398 <__ledf2+0x34>
    2392:	010367b3          	or	a5,t1,a6
    2396:	eba9                	bnez	a5,23e8 <__ledf2+0x84>
    2398:	7ff00793          	li	a5,2047
    239c:	00f51563          	bne	a0,a5,23a6 <__ledf2+0x42>
    23a0:	00c767b3          	or	a5,a4,a2
    23a4:	e3b1                	bnez	a5,23e8 <__ledf2+0x84>
    23a6:	4781                	li	a5,0
    23a8:	00089663          	bnez	a7,23b4 <__ledf2+0x50>
    23ac:	01036833          	or	a6,t1,a6
    23b0:	00183793          	seqz	a5,a6
    23b4:	ed05                	bnez	a0,23ec <__ledf2+0x88>
    23b6:	8e59                	or	a2,a2,a4
    23b8:	c791                	beqz	a5,23c4 <__ledf2+0x60>
    23ba:	ca01                	beqz	a2,23ca <__ledf2+0x66>
    23bc:	4505                	li	a0,1
    23be:	e691                	bnez	a3,23ca <__ledf2+0x66>
    23c0:	557d                	li	a0,-1
    23c2:	8082                	ret
    23c4:	e60d                	bnez	a2,23ee <__ledf2+0x8a>
    23c6:	557d                	li	a0,-1
    23c8:	c98d                	beqz	a1,23fa <__ledf2+0x96>
    23ca:	8082                	ret
    23cc:	fea8c8e3          	blt	a7,a0,23bc <__ledf2+0x58>
    23d0:	fe676be3          	bltu	a4,t1,23c6 <__ledf2+0x62>
    23d4:	00e31763          	bne	t1,a4,23e2 <__ledf2+0x7e>
    23d8:	ffcee7e3          	bltu	t4,t3,23c6 <__ledf2+0x62>
    23dc:	4501                	li	a0,0
    23de:	ffde76e3          	bgeu	t3,t4,23ca <__ledf2+0x66>
    23e2:	4505                	li	a0,1
    23e4:	f1fd                	bnez	a1,23ca <__ledf2+0x66>
    23e6:	bfe9                	j	23c0 <__ledf2+0x5c>
    23e8:	4509                	li	a0,2
    23ea:	8082                	ret
    23ec:	fbe1                	bnez	a5,23bc <__ledf2+0x58>
    23ee:	fcb69ce3          	bne	a3,a1,23c6 <__ledf2+0x62>
    23f2:	fd155de3          	bge	a0,a7,23cc <__ledf2+0x68>
    23f6:	557d                	li	a0,-1
    23f8:	fae9                	bnez	a3,23ca <__ledf2+0x66>
    23fa:	4505                	li	a0,1
    23fc:	8082                	ret

000023fe <__unorddf2>:
    23fe:	001007b7          	lui	a5,0x100
    2402:	17fd                	add	a5,a5,-1 # fffff <_stack+0x77fff>
    2404:	00b7f733          	and	a4,a5,a1
    2408:	81d1                	srl	a1,a1,0x14
    240a:	fff5c593          	not	a1,a1
    240e:	8ff5                	and	a5,a5,a3
    2410:	01559813          	sll	a6,a1,0x15
    2414:	82d1                	srl	a3,a3,0x14
    2416:	7ff6f693          	and	a3,a3,2047
    241a:	00081563          	bnez	a6,2424 <__unorddf2+0x26>
    241e:	8f49                	or	a4,a4,a0
    2420:	4505                	li	a0,1
    2422:	eb09                	bnez	a4,2434 <__unorddf2+0x36>
    2424:	7ff00713          	li	a4,2047
    2428:	4501                	li	a0,0
    242a:	00e69563          	bne	a3,a4,2434 <__unorddf2+0x36>
    242e:	8fd1                	or	a5,a5,a2
    2430:	00f03533          	snez	a0,a5
    2434:	8082                	ret

00002436 <__fixdfsi>:
    2436:	0145d713          	srl	a4,a1,0x14
    243a:	001006b7          	lui	a3,0x100
    243e:	fff68793          	add	a5,a3,-1 # fffff <_stack+0x77fff>
    2442:	7ff77713          	and	a4,a4,2047
    2446:	3fe00613          	li	a2,1022
    244a:	8fed                	and	a5,a5,a1
    244c:	81fd                	srl	a1,a1,0x1f
    244e:	04e65463          	bge	a2,a4,2496 <__fixdfsi+0x60>
    2452:	41d00613          	li	a2,1053
    2456:	00e65763          	bge	a2,a4,2464 <__fixdfsi+0x2e>
    245a:	80000537          	lui	a0,0x80000
    245e:	157d                	add	a0,a0,-1 # 7fffffff <__share_mem_end__+0x7ee7ffff>
    2460:	952e                	add	a0,a0,a1
    2462:	8082                	ret
    2464:	8fd5                	or	a5,a5,a3
    2466:	43300693          	li	a3,1075
    246a:	8e99                	sub	a3,a3,a4
    246c:	467d                	li	a2,31
    246e:	00d64d63          	blt	a2,a3,2488 <__fixdfsi+0x52>
    2472:	bed70713          	add	a4,a4,-1043
    2476:	00e797b3          	sll	a5,a5,a4
    247a:	00d55533          	srl	a0,a0,a3
    247e:	8d5d                	or	a0,a0,a5
    2480:	cd81                	beqz	a1,2498 <__fixdfsi+0x62>
    2482:	40a00533          	neg	a0,a0
    2486:	8082                	ret
    2488:	41300693          	li	a3,1043
    248c:	40e68733          	sub	a4,a3,a4
    2490:	00e7d533          	srl	a0,a5,a4
    2494:	b7f5                	j	2480 <__fixdfsi+0x4a>
    2496:	4501                	li	a0,0
    2498:	8082                	ret

0000249a <__floatsidf>:
    249a:	1141                	add	sp,sp,-16
    249c:	c606                	sw	ra,12(sp)
    249e:	c422                	sw	s0,8(sp)
    24a0:	c226                	sw	s1,4(sp)
    24a2:	cd21                	beqz	a0,24fa <__floatsidf+0x60>
    24a4:	41f55793          	sra	a5,a0,0x1f
    24a8:	00a7c433          	xor	s0,a5,a0
    24ac:	8c1d                	sub	s0,s0,a5
    24ae:	01f55493          	srl	s1,a0,0x1f
    24b2:	8522                	mv	a0,s0
    24b4:	331d                	jal	21da <__clzsi2>
    24b6:	41e00713          	li	a4,1054
    24ba:	47a9                	li	a5,10
    24bc:	8f09                	sub	a4,a4,a0
    24be:	02a7c863          	blt	a5,a0,24ee <__floatsidf+0x54>
    24c2:	47ad                	li	a5,11
    24c4:	8f89                	sub	a5,a5,a0
    24c6:	0555                	add	a0,a0,21
    24c8:	00f457b3          	srl	a5,s0,a5
    24cc:	00a41433          	sll	s0,s0,a0
    24d0:	8526                	mv	a0,s1
    24d2:	07b2                	sll	a5,a5,0xc
    24d4:	83b1                	srl	a5,a5,0xc
    24d6:	0752                	sll	a4,a4,0x14
    24d8:	057e                	sll	a0,a0,0x1f
    24da:	8f5d                	or	a4,a4,a5
    24dc:	40b2                	lw	ra,12(sp)
    24de:	00a767b3          	or	a5,a4,a0
    24e2:	8522                	mv	a0,s0
    24e4:	4422                	lw	s0,8(sp)
    24e6:	4492                	lw	s1,4(sp)
    24e8:	85be                	mv	a1,a5
    24ea:	0141                	add	sp,sp,16
    24ec:	8082                	ret
    24ee:	1555                	add	a0,a0,-11
    24f0:	00a417b3          	sll	a5,s0,a0
    24f4:	8526                	mv	a0,s1
    24f6:	4401                	li	s0,0
    24f8:	bfe9                	j	24d2 <__floatsidf+0x38>
    24fa:	4701                	li	a4,0
    24fc:	4781                	li	a5,0
    24fe:	bfe5                	j	24f6 <__floatsidf+0x5c>

00002500 <__fixdfdi>:
    2500:	00100737          	lui	a4,0x100
    2504:	0145d613          	srl	a2,a1,0x14
    2508:	fff70793          	add	a5,a4,-1 # fffff <_stack+0x77fff>
    250c:	7ff67613          	and	a2,a2,2047
    2510:	3fe00693          	li	a3,1022
    2514:	8fed                	and	a5,a5,a1
    2516:	06c6de63          	bge	a3,a2,2592 <__fixdfdi+0x92>
    251a:	1141                	add	sp,sp,-16
    251c:	c422                	sw	s0,8(sp)
    251e:	c606                	sw	ra,12(sp)
    2520:	43d00693          	li	a3,1085
    2524:	01f5d413          	srl	s0,a1,0x1f
    2528:	00c6dc63          	bge	a3,a2,2540 <__fixdfdi+0x40>
    252c:	800005b7          	lui	a1,0x80000
    2530:	15fd                	add	a1,a1,-1 # 7fffffff <__share_mem_end__+0x7ee7ffff>
    2532:	fff40513          	add	a0,s0,-1
    2536:	95a2                	add	a1,a1,s0
    2538:	40b2                	lw	ra,12(sp)
    253a:	4422                	lw	s0,8(sp)
    253c:	0141                	add	sp,sp,16
    253e:	8082                	ret
    2540:	00e7e5b3          	or	a1,a5,a4
    2544:	43200793          	li	a5,1074
    2548:	00c7de63          	bge	a5,a2,2564 <__fixdfdi+0x64>
    254c:	bcd60613          	add	a2,a2,-1075
    2550:	318d                	jal	21b2 <__ashldi3>
    2552:	d07d                	beqz	s0,2538 <__fixdfdi+0x38>
    2554:	00a037b3          	snez	a5,a0
    2558:	40b005b3          	neg	a1,a1
    255c:	8d9d                	sub	a1,a1,a5
    255e:	40a00533          	neg	a0,a0
    2562:	bfd9                	j	2538 <__fixdfdi+0x38>
    2564:	43300793          	li	a5,1075
    2568:	8f91                	sub	a5,a5,a2
    256a:	477d                	li	a4,31
    256c:	00f74c63          	blt	a4,a5,2584 <__fixdfdi+0x84>
    2570:	bed60613          	add	a2,a2,-1043
    2574:	00c59633          	sll	a2,a1,a2
    2578:	00f55533          	srl	a0,a0,a5
    257c:	8d51                	or	a0,a0,a2
    257e:	00f5d5b3          	srl	a1,a1,a5
    2582:	bfc1                	j	2552 <__fixdfdi+0x52>
    2584:	41300513          	li	a0,1043
    2588:	8d11                	sub	a0,a0,a2
    258a:	00a5d533          	srl	a0,a1,a0
    258e:	4581                	li	a1,0
    2590:	b7c9                	j	2552 <__fixdfdi+0x52>
    2592:	4501                	li	a0,0
    2594:	4581                	li	a1,0
    2596:	8082                	ret

00002598 <__floatdidf>:
    2598:	1101                	add	sp,sp,-32
    259a:	ce06                	sw	ra,28(sp)
    259c:	cc22                	sw	s0,24(sp)
    259e:	ca26                	sw	s1,20(sp)
    25a0:	c84a                	sw	s2,16(sp)
    25a2:	c64e                	sw	s3,12(sp)
    25a4:	c452                	sw	s4,8(sp)
    25a6:	c256                	sw	s5,4(sp)
    25a8:	c05a                	sw	s6,0(sp)
    25aa:	00b567b3          	or	a5,a0,a1
    25ae:	14078263          	beqz	a5,26f2 <__floatdidf+0x15a>
    25b2:	842a                	mv	s0,a0
    25b4:	89ae                	mv	s3,a1
    25b6:	01f5d913          	srl	s2,a1,0x1f
    25ba:	0005da63          	bgez	a1,25ce <__floatdidf+0x36>
    25be:	00a037b3          	snez	a5,a0
    25c2:	40b009b3          	neg	s3,a1
    25c6:	40f989b3          	sub	s3,s3,a5
    25ca:	40a00433          	neg	s0,a0
    25ce:	84ce                	mv	s1,s3
    25d0:	06098763          	beqz	s3,263e <__floatdidf+0xa6>
    25d4:	854e                	mv	a0,s3
    25d6:	3111                	jal	21da <__clzsi2>
    25d8:	8a2a                	mv	s4,a0
    25da:	43e00793          	li	a5,1086
    25de:	41478ab3          	sub	s5,a5,s4
    25e2:	43300793          	li	a5,1075
    25e6:	0757c763          	blt	a5,s5,2654 <__floatdidf+0xbc>
    25ea:	47ad                	li	a5,11
    25ec:	10fa0863          	beq	s4,a5,26fc <__floatdidf+0x164>
    25f0:	02a00793          	li	a5,42
    25f4:	0547ca63          	blt	a5,s4,2648 <__floatdidf+0xb0>
    25f8:	02b00493          	li	s1,43
    25fc:	ff5a0793          	add	a5,s4,-11
    2600:	414484b3          	sub	s1,s1,s4
    2604:	009454b3          	srl	s1,s0,s1
    2608:	00f999b3          	sll	s3,s3,a5
    260c:	0134e4b3          	or	s1,s1,s3
    2610:	00f41433          	sll	s0,s0,a5
    2614:	00c49593          	sll	a1,s1,0xc
    2618:	40f2                	lw	ra,28(sp)
    261a:	014a9793          	sll	a5,s5,0x14
    261e:	81b1                	srl	a1,a1,0xc
    2620:	8522                	mv	a0,s0
    2622:	4462                	lw	s0,24(sp)
    2624:	8fcd                	or	a5,a5,a1
    2626:	097e                	sll	s2,s2,0x1f
    2628:	0127e733          	or	a4,a5,s2
    262c:	44d2                	lw	s1,20(sp)
    262e:	4942                	lw	s2,16(sp)
    2630:	49b2                	lw	s3,12(sp)
    2632:	4a22                	lw	s4,8(sp)
    2634:	4a92                	lw	s5,4(sp)
    2636:	4b02                	lw	s6,0(sp)
    2638:	85ba                	mv	a1,a4
    263a:	6105                	add	sp,sp,32
    263c:	8082                	ret
    263e:	8522                	mv	a0,s0
    2640:	3e69                	jal	21da <__clzsi2>
    2642:	02050a13          	add	s4,a0,32
    2646:	bf51                	j	25da <__floatdidf+0x42>
    2648:	fd5a0593          	add	a1,s4,-43
    264c:	00b414b3          	sll	s1,s0,a1
    2650:	4401                	li	s0,0
    2652:	b7c9                	j	2614 <__floatdidf+0x7c>
    2654:	43600793          	li	a5,1078
    2658:	0357d663          	bge	a5,s5,2684 <__floatdidf+0xec>
    265c:	4621                	li	a2,8
    265e:	41460633          	sub	a2,a2,s4
    2662:	8522                	mv	a0,s0
    2664:	85ce                	mv	a1,s3
    2666:	2b85                	jal	2bd6 <__lshrdi3>
    2668:	8b2a                	mv	s6,a0
    266a:	84ae                	mv	s1,a1
    266c:	8522                	mv	a0,s0
    266e:	85ce                	mv	a1,s3
    2670:	038a0613          	add	a2,s4,56
    2674:	3e3d                	jal	21b2 <__ashldi3>
    2676:	00b56433          	or	s0,a0,a1
    267a:	00803433          	snez	s0,s0
    267e:	01646433          	or	s0,s0,s6
    2682:	89a6                	mv	s3,s1
    2684:	47a1                	li	a5,8
    2686:	0347d063          	bge	a5,s4,26a6 <__floatdidf+0x10e>
    268a:	02800713          	li	a4,40
    268e:	ff8a0793          	add	a5,s4,-8
    2692:	41470733          	sub	a4,a4,s4
    2696:	00e45733          	srl	a4,s0,a4
    269a:	00f999b3          	sll	s3,s3,a5
    269e:	013769b3          	or	s3,a4,s3
    26a2:	00f41433          	sll	s0,s0,a5
    26a6:	ff8005b7          	lui	a1,0xff800
    26aa:	15fd                	add	a1,a1,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
    26ac:	00747793          	and	a5,s0,7
    26b0:	00b9f5b3          	and	a1,s3,a1
    26b4:	cf81                	beqz	a5,26cc <__floatdidf+0x134>
    26b6:	00f47793          	and	a5,s0,15
    26ba:	4711                	li	a4,4
    26bc:	00e78863          	beq	a5,a4,26cc <__floatdidf+0x134>
    26c0:	00440793          	add	a5,s0,4
    26c4:	0087b733          	sltu	a4,a5,s0
    26c8:	95ba                	add	a1,a1,a4
    26ca:	843e                	mv	s0,a5
    26cc:	00859793          	sll	a5,a1,0x8
    26d0:	0007da63          	bgez	a5,26e4 <__floatdidf+0x14c>
    26d4:	ff8007b7          	lui	a5,0xff800
    26d8:	17fd                	add	a5,a5,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
    26da:	8dfd                	and	a1,a1,a5
    26dc:	43f00793          	li	a5,1087
    26e0:	41478ab3          	sub	s5,a5,s4
    26e4:	800d                	srl	s0,s0,0x3
    26e6:	01d59793          	sll	a5,a1,0x1d
    26ea:	8c5d                	or	s0,s0,a5
    26ec:	0035d493          	srl	s1,a1,0x3
    26f0:	b715                	j	2614 <__floatdidf+0x7c>
    26f2:	4481                	li	s1,0
    26f4:	4401                	li	s0,0
    26f6:	4a81                	li	s5,0
    26f8:	4901                	li	s2,0
    26fa:	bf29                	j	2614 <__floatdidf+0x7c>
    26fc:	43300a93          	li	s5,1075
    2700:	bf11                	j	2614 <__floatdidf+0x7c>

00002702 <__extenddftf2>:
    2702:	01465713          	srl	a4,a2,0x14
    2706:	00c61793          	sll	a5,a2,0xc
    270a:	7ff77713          	and	a4,a4,2047
    270e:	7179                	add	sp,sp,-48
    2710:	83b1                	srl	a5,a5,0xc
    2712:	00170693          	add	a3,a4,1
    2716:	d422                	sw	s0,40(sp)
    2718:	d226                	sw	s1,36(sp)
    271a:	d04a                	sw	s2,32(sp)
    271c:	d606                	sw	ra,44(sp)
    271e:	c82e                	sw	a1,16(sp)
    2720:	ca3e                	sw	a5,20(sp)
    2722:	ce02                	sw	zero,28(sp)
    2724:	cc02                	sw	zero,24(sp)
    2726:	7fe6f693          	and	a3,a3,2046
    272a:	892a                	mv	s2,a0
    272c:	842e                	mv	s0,a1
    272e:	01f65493          	srl	s1,a2,0x1f
    2732:	cab9                	beqz	a3,2788 <__extenddftf2+0x86>
    2734:	6691                	lui	a3,0x4
    2736:	c0068693          	add	a3,a3,-1024 # 3c00 <uart_calculate_baudrate+0x182>
    273a:	9736                	add	a4,a4,a3
    273c:	0047d693          	srl	a3,a5,0x4
    2740:	ce36                	sw	a3,28(sp)
    2742:	07f2                	sll	a5,a5,0x1c
    2744:	0045d693          	srl	a3,a1,0x4
    2748:	8fd5                	or	a5,a5,a3
    274a:	01c59413          	sll	s0,a1,0x1c
    274e:	cc3e                	sw	a5,24(sp)
    2750:	ca22                	sw	s0,20(sp)
    2752:	c802                	sw	zero,16(sp)
    2754:	47f2                	lw	a5,28(sp)
    2756:	04be                	sll	s1,s1,0xf
    2758:	8cd9                	or	s1,s1,a4
    275a:	00911723          	sh	s1,14(sp)
    275e:	00f11623          	sh	a5,12(sp)
    2762:	45c2                	lw	a1,16(sp)
    2764:	4652                	lw	a2,20(sp)
    2766:	46e2                	lw	a3,24(sp)
    2768:	47b2                	lw	a5,12(sp)
    276a:	50b2                	lw	ra,44(sp)
    276c:	5422                	lw	s0,40(sp)
    276e:	00b92023          	sw	a1,0(s2)
    2772:	00c92223          	sw	a2,4(s2)
    2776:	00d92423          	sw	a3,8(s2)
    277a:	00f92623          	sw	a5,12(s2)
    277e:	5492                	lw	s1,36(sp)
    2780:	854a                	mv	a0,s2
    2782:	5902                	lw	s2,32(sp)
    2784:	6145                	add	sp,sp,48
    2786:	8082                	ret
    2788:	00b7e533          	or	a0,a5,a1
    278c:	ef5d                	bnez	a4,284a <__extenddftf2+0x148>
    278e:	d179                	beqz	a0,2754 <__extenddftf2+0x52>
    2790:	c7a1                	beqz	a5,27d8 <__extenddftf2+0xd6>
    2792:	853e                	mv	a0,a5
    2794:	3499                	jal	21da <__clzsi2>
    2796:	03150693          	add	a3,a0,49
    279a:	4056d793          	sra	a5,a3,0x5
    279e:	8afd                	and	a3,a3,31
    27a0:	c2a1                	beqz	a3,27e0 <__extenddftf2+0xde>
    27a2:	5671                	li	a2,-4
    27a4:	02c78633          	mul	a2,a5,a2
    27a8:	02000813          	li	a6,32
    27ac:	01010313          	add	t1,sp,16
    27b0:	40d80833          	sub	a6,a6,a3
    27b4:	00c60713          	add	a4,a2,12
    27b8:	971a                	add	a4,a4,t1
    27ba:	40c00633          	neg	a2,a2
    27be:	06e31763          	bne	t1,a4,282c <__extenddftf2+0x12a>
    27c2:	fff78713          	add	a4,a5,-1
    27c6:	078a                	sll	a5,a5,0x2
    27c8:	02078793          	add	a5,a5,32
    27cc:	978a                	add	a5,a5,sp
    27ce:	00d416b3          	sll	a3,s0,a3
    27d2:	fed7a823          	sw	a3,-16(a5)
    27d6:	a025                	j	27fe <__extenddftf2+0xfc>
    27d8:	3409                	jal	21da <__clzsi2>
    27da:	02050513          	add	a0,a0,32
    27de:	bf65                	j	2796 <__extenddftf2+0x94>
    27e0:	5671                	li	a2,-4
    27e2:	02c78633          	mul	a2,a5,a2
    27e6:	0878                	add	a4,sp,28
    27e8:	468d                	li	a3,3
    27ea:	00c705b3          	add	a1,a4,a2
    27ee:	418c                	lw	a1,0(a1)
    27f0:	16fd                	add	a3,a3,-1
    27f2:	1771                	add	a4,a4,-4
    27f4:	c34c                	sw	a1,4(a4)
    27f6:	fef6dae3          	bge	a3,a5,27ea <__extenddftf2+0xe8>
    27fa:	fff78713          	add	a4,a5,-1
    27fe:	00170793          	add	a5,a4,1
    2802:	078a                	sll	a5,a5,0x2
    2804:	46a1                	li	a3,8
    2806:	0818                	add	a4,sp,16
    2808:	00d7e863          	bltu	a5,a3,2818 <__extenddftf2+0x116>
    280c:	00072023          	sw	zero,0(a4)
    2810:	00072223          	sw	zero,4(a4)
    2814:	17e1                	add	a5,a5,-8
    2816:	0838                	add	a4,sp,24
    2818:	4691                	li	a3,4
    281a:	00d7e463          	bltu	a5,a3,2822 <__extenddftf2+0x120>
    281e:	00072023          	sw	zero,0(a4)
    2822:	6711                	lui	a4,0x4
    2824:	c0c70713          	add	a4,a4,-1012 # 3c0c <uart_calculate_baudrate+0x18e>
    2828:	8f09                	sub	a4,a4,a0
    282a:	b72d                	j	2754 <__extenddftf2+0x52>
    282c:	430c                	lw	a1,0(a4)
    282e:	ffc72883          	lw	a7,-4(a4)
    2832:	00c70e33          	add	t3,a4,a2
    2836:	00d595b3          	sll	a1,a1,a3
    283a:	0108d8b3          	srl	a7,a7,a6
    283e:	0115e5b3          	or	a1,a1,a7
    2842:	00be2023          	sw	a1,0(t3)
    2846:	1771                	add	a4,a4,-4
    2848:	bf9d                	j	27be <__extenddftf2+0xbc>
    284a:	cd19                	beqz	a0,2868 <__extenddftf2+0x166>
    284c:	01c79713          	sll	a4,a5,0x1c
    2850:	0045d693          	srl	a3,a1,0x4
    2854:	8f55                	or	a4,a4,a3
    2856:	cc3a                	sw	a4,24(sp)
    2858:	8391                	srl	a5,a5,0x4
    285a:	6721                	lui	a4,0x8
    285c:	01c59413          	sll	s0,a1,0x1c
    2860:	8fd9                	or	a5,a5,a4
    2862:	ca22                	sw	s0,20(sp)
    2864:	c802                	sw	zero,16(sp)
    2866:	ce3e                	sw	a5,28(sp)
    2868:	6721                	lui	a4,0x8
    286a:	177d                	add	a4,a4,-1 # 7fff <__swhatbuf_r+0x13>
    286c:	b5e5                	j	2754 <__extenddftf2+0x52>

0000286e <__truncdfsf2>:
    286e:	0145d613          	srl	a2,a1,0x14
    2872:	7ff67613          	and	a2,a2,2047
    2876:	00c59793          	sll	a5,a1,0xc
    287a:	00160713          	add	a4,a2,1
    287e:	83a5                	srl	a5,a5,0x9
    2880:	01d55693          	srl	a3,a0,0x1d
    2884:	7fe77713          	and	a4,a4,2046
    2888:	8edd                	or	a3,a3,a5
    288a:	81fd                	srl	a1,a1,0x1f
    288c:	00351793          	sll	a5,a0,0x3
    2890:	c349                	beqz	a4,2912 <__truncdfsf2+0xa4>
    2892:	c8060713          	add	a4,a2,-896
    2896:	0fe00813          	li	a6,254
    289a:	08e84863          	blt	a6,a4,292a <__truncdfsf2+0xbc>
    289e:	06e04263          	bgtz	a4,2902 <__truncdfsf2+0x94>
    28a2:	5525                	li	a0,-23
    28a4:	0ca74563          	blt	a4,a0,296e <__truncdfsf2+0x100>
    28a8:	00800537          	lui	a0,0x800
    28ac:	8ec9                	or	a3,a3,a0
    28ae:	4579                	li	a0,30
    28b0:	8d19                	sub	a0,a0,a4
    28b2:	487d                	li	a6,31
    28b4:	02a84363          	blt	a6,a0,28da <__truncdfsf2+0x6c>
    28b8:	c8260613          	add	a2,a2,-894
    28bc:	00a7d533          	srl	a0,a5,a0
    28c0:	00c797b3          	sll	a5,a5,a2
    28c4:	00f037b3          	snez	a5,a5
    28c8:	00c696b3          	sll	a3,a3,a2
    28cc:	8fd5                	or	a5,a5,a3
    28ce:	8fc9                	or	a5,a5,a0
    28d0:	4701                	li	a4,0
    28d2:	0077f693          	and	a3,a5,7
    28d6:	cea9                	beqz	a3,2930 <__truncdfsf2+0xc2>
    28d8:	a869                	j	2972 <__truncdfsf2+0x104>
    28da:	5879                	li	a6,-2
    28dc:	40e80833          	sub	a6,a6,a4
    28e0:	02000893          	li	a7,32
    28e4:	0106d833          	srl	a6,a3,a6
    28e8:	4701                	li	a4,0
    28ea:	01150663          	beq	a0,a7,28f6 <__truncdfsf2+0x88>
    28ee:	ca260613          	add	a2,a2,-862
    28f2:	00c69733          	sll	a4,a3,a2
    28f6:	8f5d                	or	a4,a4,a5
    28f8:	00e03733          	snez	a4,a4
    28fc:	00e867b3          	or	a5,a6,a4
    2900:	bfc1                	j	28d0 <__truncdfsf2+0x62>
    2902:	051a                	sll	a0,a0,0x6
    2904:	00a03533          	snez	a0,a0
    2908:	068e                	sll	a3,a3,0x3
    290a:	83f5                	srl	a5,a5,0x1d
    290c:	8ec9                	or	a3,a3,a0
    290e:	8fd5                	or	a5,a5,a3
    2910:	b7c9                	j	28d2 <__truncdfsf2+0x64>
    2912:	8fd5                	or	a5,a5,a3
    2914:	e601                	bnez	a2,291c <__truncdfsf2+0xae>
    2916:	00f037b3          	snez	a5,a5
    291a:	bf5d                	j	28d0 <__truncdfsf2+0x62>
    291c:	0ff00713          	li	a4,255
    2920:	cb81                	beqz	a5,2930 <__truncdfsf2+0xc2>
    2922:	068e                	sll	a3,a3,0x3
    2924:	020007b7          	lui	a5,0x2000
    2928:	b7dd                	j	290e <__truncdfsf2+0xa0>
    292a:	4781                	li	a5,0
    292c:	0ff00713          	li	a4,255
    2930:	00579693          	sll	a3,a5,0x5
    2934:	0006db63          	bgez	a3,294a <__truncdfsf2+0xdc>
    2938:	0705                	add	a4,a4,1
    293a:	0ff00693          	li	a3,255
    293e:	04d70163          	beq	a4,a3,2980 <__truncdfsf2+0x112>
    2942:	fc0006b7          	lui	a3,0xfc000
    2946:	16fd                	add	a3,a3,-1 # fbffffff <__share_mem_end__+0xfae7ffff>
    2948:	8ff5                	and	a5,a5,a3
    294a:	0ff00693          	li	a3,255
    294e:	838d                	srl	a5,a5,0x3
    2950:	00d71663          	bne	a4,a3,295c <__truncdfsf2+0xee>
    2954:	c781                	beqz	a5,295c <__truncdfsf2+0xee>
    2956:	004007b7          	lui	a5,0x400
    295a:	4581                	li	a1,0
    295c:	7f8006b7          	lui	a3,0x7f800
    2960:	075e                	sll	a4,a4,0x17
    2962:	8f75                	and	a4,a4,a3
    2964:	8f5d                	or	a4,a4,a5
    2966:	01f59513          	sll	a0,a1,0x1f
    296a:	8d59                	or	a0,a0,a4
    296c:	8082                	ret
    296e:	4785                	li	a5,1
    2970:	4701                	li	a4,0
    2972:	00f7f693          	and	a3,a5,15
    2976:	4611                	li	a2,4
    2978:	fac68ce3          	beq	a3,a2,2930 <__truncdfsf2+0xc2>
    297c:	0791                	add	a5,a5,4 # 400004 <_stack+0x378004>
    297e:	bf4d                	j	2930 <__truncdfsf2+0xc2>
    2980:	4781                	li	a5,0
    2982:	b7e1                	j	294a <__truncdfsf2+0xdc>

00002984 <__trunctfdf2>:
    2984:	454c                	lw	a1,12(a0)
    2986:	451c                	lw	a5,8(a0)
    2988:	4158                	lw	a4,4(a0)
    298a:	1101                	add	sp,sp,-32
    298c:	4110                	lw	a2,0(a0)
    298e:	c43e                	sw	a5,8(sp)
    2990:	cc3e                	sw	a5,24(sp)
    2992:	01059793          	sll	a5,a1,0x10
    2996:	83c1                	srl	a5,a5,0x10
    2998:	00159693          	sll	a3,a1,0x1
    299c:	c23a                	sw	a4,4(sp)
    299e:	ca3a                	sw	a4,20(sp)
    29a0:	0818                	add	a4,sp,16
    29a2:	c62e                	sw	a1,12(sp)
    29a4:	ce3e                	sw	a5,28(sp)
    29a6:	c032                	sw	a2,0(sp)
    29a8:	c832                	sw	a2,16(sp)
    29aa:	82c5                	srl	a3,a3,0x11
    29ac:	81fd                	srl	a1,a1,0x1f
    29ae:	00410313          	add	t1,sp,4
    29b2:	87ba                	mv	a5,a4
    29b4:	883a                	mv	a6,a4
    29b6:	47c8                	lw	a0,12(a5)
    29b8:	0087a883          	lw	a7,8(a5)
    29bc:	17f1                	add	a5,a5,-4
    29be:	050e                	sll	a0,a0,0x3
    29c0:	01d8d893          	srl	a7,a7,0x1d
    29c4:	01156533          	or	a0,a0,a7
    29c8:	cb88                	sw	a0,16(a5)
    29ca:	fe6796e3          	bne	a5,t1,29b6 <__trunctfdf2+0x32>
    29ce:	00168793          	add	a5,a3,1 # 7f800001 <__share_mem_end__+0x7e680001>
    29d2:	060e                	sll	a2,a2,0x3
    29d4:	01179513          	sll	a0,a5,0x11
    29d8:	c832                	sw	a2,16(sp)
    29da:	8149                	srl	a0,a0,0x12
    29dc:	14050b63          	beqz	a0,2b32 <__trunctfdf2+0x1ae>
    29e0:	77f1                	lui	a5,0xffffc
    29e2:	40078793          	add	a5,a5,1024 # ffffc400 <__share_mem_end__+0xfee7c400>
    29e6:	96be                	add	a3,a3,a5
    29e8:	7fe00793          	li	a5,2046
    29ec:	18d7c163          	blt	a5,a3,2b6e <__trunctfdf2+0x1ea>
    29f0:	04d05563          	blez	a3,2a3a <__trunctfdf2+0xb6>
    29f4:	4562                	lw	a0,24(sp)
    29f6:	47f2                	lw	a5,28(sp)
    29f8:	4752                	lw	a4,20(sp)
    29fa:	01c55813          	srl	a6,a0,0x1c
    29fe:	0792                	sll	a5,a5,0x4
    2a00:	0107e7b3          	or	a5,a5,a6
    2a04:	ca3e                	sw	a5,20(sp)
    2a06:	00471793          	sll	a5,a4,0x4
    2a0a:	8fd1                	or	a5,a5,a2
    2a0c:	8371                	srl	a4,a4,0x1c
    2a0e:	0512                	sll	a0,a0,0x4
    2a10:	00f037b3          	snez	a5,a5
    2a14:	8f49                	or	a4,a4,a0
    2a16:	8fd9                	or	a5,a5,a4
    2a18:	4752                	lw	a4,20(sp)
    2a1a:	0077f613          	and	a2,a5,7
    2a1e:	14060c63          	beqz	a2,2b76 <__trunctfdf2+0x1f2>
    2a22:	00f7f613          	and	a2,a5,15
    2a26:	4511                	li	a0,4
    2a28:	14a60763          	beq	a2,a0,2b76 <__trunctfdf2+0x1f2>
    2a2c:	00478613          	add	a2,a5,4
    2a30:	00f63533          	sltu	a0,a2,a5
    2a34:	972a                	add	a4,a4,a0
    2a36:	87b2                	mv	a5,a2
    2a38:	aa3d                	j	2b76 <__trunctfdf2+0x1f2>
    2a3a:	fcc00793          	li	a5,-52
    2a3e:	00f6d663          	bge	a3,a5,2a4a <__trunctfdf2+0xc6>
    2a42:	ca02                	sw	zero,20(sp)
    2a44:	4785                	li	a5,1
    2a46:	4681                	li	a3,0
    2a48:	bfc1                	j	2a18 <__trunctfdf2+0x94>
    2a4a:	47f2                	lw	a5,28(sp)
    2a4c:	00080eb7          	lui	t4,0x80
    2a50:	88ba                	mv	a7,a4
    2a52:	00feeeb3          	or	t4,t4,a5
    2a56:	03d00793          	li	a5,61
    2a5a:	40d786b3          	sub	a3,a5,a3
    2a5e:	4056d613          	sra	a2,a3,0x5
    2a62:	ce76                	sw	t4,28(sp)
    2a64:	8afd                	and	a3,a3,31
    2a66:	4501                	li	a0,0
    2a68:	4781                	li	a5,0
    2a6a:	0008a303          	lw	t1,0(a7) # 10000 <__fast_load_addr__+0x5aa0>
    2a6e:	0505                	add	a0,a0,1 # 800001 <_flash_size+0x1>
    2a70:	0891                	add	a7,a7,4
    2a72:	0067e7b3          	or	a5,a5,t1
    2a76:	fea61ae3          	bne	a2,a0,2a6a <__trunctfdf2+0xe6>
    2a7a:	450d                	li	a0,3
    2a7c:	8d11                	sub	a0,a0,a2
    2a7e:	00261893          	sll	a7,a2,0x2
    2a82:	ee99                	bnez	a3,2aa0 <__trunctfdf2+0x11c>
    2a84:	01170333          	add	t1,a4,a7
    2a88:	00032303          	lw	t1,0(t1)
    2a8c:	0685                	add	a3,a3,1
    2a8e:	00672023          	sw	t1,0(a4)
    2a92:	0711                	add	a4,a4,4
    2a94:	fed558e3          	bge	a0,a3,2a84 <__trunctfdf2+0x100>
    2a98:	4711                	li	a4,4
    2a9a:	40c70633          	sub	a2,a4,a2
    2a9e:	a081                	j	2ade <__trunctfdf2+0x15a>
    2aa0:	02088313          	add	t1,a7,32
    2aa4:	930a                	add	t1,t1,sp
    2aa6:	ff032303          	lw	t1,-16(t1)
    2aaa:	02000e13          	li	t3,32
    2aae:	40de0e33          	sub	t3,t3,a3
    2ab2:	01c31333          	sll	t1,t1,t3
    2ab6:	9746                	add	a4,a4,a7
    2ab8:	0067e7b3          	or	a5,a5,t1
    2abc:	411008b3          	neg	a7,a7
    2ac0:	4f01                	li	t5,0
    2ac2:	04af4763          	blt	t5,a0,2b10 <__trunctfdf2+0x18c>
    2ac6:	4711                	li	a4,4
    2ac8:	050a                	sll	a0,a0,0x2
    2aca:	40c70633          	sub	a2,a4,a2
    2ace:	02050713          	add	a4,a0,32
    2ad2:	00270533          	add	a0,a4,sp
    2ad6:	00ded733          	srl	a4,t4,a3
    2ada:	fee52823          	sw	a4,-16(a0)
    2ade:	4711                	li	a4,4
    2ae0:	8f11                	sub	a4,a4,a2
    2ae2:	060a                	sll	a2,a2,0x2
    2ae4:	00c806b3          	add	a3,a6,a2
    2ae8:	070a                	sll	a4,a4,0x2
    2aea:	4621                	li	a2,8
    2aec:	00c76863          	bltu	a4,a2,2afc <__trunctfdf2+0x178>
    2af0:	0006a023          	sw	zero,0(a3)
    2af4:	0006a223          	sw	zero,4(a3)
    2af8:	1761                	add	a4,a4,-8
    2afa:	06a1                	add	a3,a3,8
    2afc:	4611                	li	a2,4
    2afe:	00c76463          	bltu	a4,a2,2b06 <__trunctfdf2+0x182>
    2b02:	0006a023          	sw	zero,0(a3)
    2b06:	4742                	lw	a4,16(sp)
    2b08:	00f037b3          	snez	a5,a5
    2b0c:	8fd9                	or	a5,a5,a4
    2b0e:	bf25                	j	2a46 <__trunctfdf2+0xc2>
    2b10:	00072303          	lw	t1,0(a4)
    2b14:	00472f83          	lw	t6,4(a4)
    2b18:	011702b3          	add	t0,a4,a7
    2b1c:	00d35333          	srl	t1,t1,a3
    2b20:	01cf9fb3          	sll	t6,t6,t3
    2b24:	01f36333          	or	t1,t1,t6
    2b28:	0062a023          	sw	t1,0(t0)
    2b2c:	0f05                	add	t5,t5,1
    2b2e:	0711                	add	a4,a4,4
    2b30:	bf49                	j	2ac2 <__trunctfdf2+0x13e>
    2b32:	4552                	lw	a0,20(sp)
    2b34:	4762                	lw	a4,24(sp)
    2b36:	4872                	lw	a6,28(sp)
    2b38:	00a767b3          	or	a5,a4,a0
    2b3c:	0107e7b3          	or	a5,a5,a6
    2b40:	8fd1                	or	a5,a5,a2
    2b42:	e689                	bnez	a3,2b4c <__trunctfdf2+0x1c8>
    2b44:	00f037b3          	snez	a5,a5
    2b48:	4701                	li	a4,0
    2b4a:	bdc1                	j	2a1a <__trunctfdf2+0x96>
    2b4c:	c3c1                	beqz	a5,2bcc <__trunctfdf2+0x248>
    2b4e:	00471793          	sll	a5,a4,0x4
    2b52:	8171                	srl	a0,a0,0x1c
    2b54:	8371                	srl	a4,a4,0x1c
    2b56:	0812                	sll	a6,a6,0x4
    2b58:	004006b7          	lui	a3,0x400
    2b5c:	8d5d                	or	a0,a0,a5
    2b5e:	01076733          	or	a4,a4,a6
    2b62:	8f55                	or	a4,a4,a3
    2b64:	ff857793          	and	a5,a0,-8
    2b68:	7ff00693          	li	a3,2047
    2b6c:	b57d                	j	2a1a <__trunctfdf2+0x96>
    2b6e:	4701                	li	a4,0
    2b70:	4781                	li	a5,0
    2b72:	7ff00693          	li	a3,2047
    2b76:	00871613          	sll	a2,a4,0x8
    2b7a:	00065b63          	bgez	a2,2b90 <__trunctfdf2+0x20c>
    2b7e:	0685                	add	a3,a3,1 # 400001 <_stack+0x378001>
    2b80:	7ff00613          	li	a2,2047
    2b84:	04c68663          	beq	a3,a2,2bd0 <__trunctfdf2+0x24c>
    2b88:	ff800637          	lui	a2,0xff800
    2b8c:	167d                	add	a2,a2,-1 # ff7fffff <__share_mem_end__+0xfe67ffff>
    2b8e:	8f71                	and	a4,a4,a2
    2b90:	01d71613          	sll	a2,a4,0x1d
    2b94:	838d                	srl	a5,a5,0x3
    2b96:	8fd1                	or	a5,a5,a2
    2b98:	7ff00613          	li	a2,2047
    2b9c:	830d                	srl	a4,a4,0x3
    2b9e:	00c69963          	bne	a3,a2,2bb0 <__trunctfdf2+0x22c>
    2ba2:	8fd9                	or	a5,a5,a4
    2ba4:	4701                	li	a4,0
    2ba6:	c789                	beqz	a5,2bb0 <__trunctfdf2+0x22c>
    2ba8:	00080737          	lui	a4,0x80
    2bac:	4781                	li	a5,0
    2bae:	4581                	li	a1,0
    2bb0:	06d2                	sll	a3,a3,0x14
    2bb2:	7ff00637          	lui	a2,0x7ff00
    2bb6:	0732                	sll	a4,a4,0xc
    2bb8:	8331                	srl	a4,a4,0xc
    2bba:	8ef1                	and	a3,a3,a2
    2bbc:	05fe                	sll	a1,a1,0x1f
    2bbe:	8ed9                	or	a3,a3,a4
    2bc0:	00b6e733          	or	a4,a3,a1
    2bc4:	853e                	mv	a0,a5
    2bc6:	85ba                	mv	a1,a4
    2bc8:	6105                	add	sp,sp,32
    2bca:	8082                	ret
    2bcc:	4701                	li	a4,0
    2bce:	b755                	j	2b72 <__trunctfdf2+0x1ee>
    2bd0:	4701                	li	a4,0
    2bd2:	4781                	li	a5,0
    2bd4:	bf75                	j	2b90 <__trunctfdf2+0x20c>

00002bd6 <__lshrdi3>:
    2bd6:	ca19                	beqz	a2,2bec <__lshrdi3+0x16>
    2bd8:	02000793          	li	a5,32
    2bdc:	8f91                	sub	a5,a5,a2
    2bde:	00f04863          	bgtz	a5,2bee <__lshrdi3+0x18>
    2be2:	1601                	add	a2,a2,-32 # 7fefffe0 <__share_mem_end__+0x7ed7ffe0>
    2be4:	00c5d533          	srl	a0,a1,a2
    2be8:	4701                	li	a4,0
    2bea:	85ba                	mv	a1,a4
    2bec:	8082                	ret
    2bee:	00c5d733          	srl	a4,a1,a2
    2bf2:	00c55533          	srl	a0,a0,a2
    2bf6:	00f595b3          	sll	a1,a1,a5
    2bfa:	8d4d                	or	a0,a0,a1
    2bfc:	b7fd                	j	2bea <__lshrdi3+0x14>

00002bfe <main>:
    return 0;
}
#else

int main(void)
{
    2bfe:	1101                	add	sp,sp,-32
    2c00:	ce06                	sw	ra,28(sp)
    long long int i = 0;
    2c02:	4781                	li	a5,0
    2c04:	4801                	li	a6,0
    2c06:	c43e                	sw	a5,8(sp)
    2c08:	c642                	sw	a6,12(sp)
    board_init_core1();
    2c0a:	2bf5                	jal	3206 <board_init_core1>
    
    while(1){
        if(g_shared_memory.core0_flag == 0)
    2c0c:	0117c7b7          	lui	a5,0x117c
    2c10:	00078793          	mv	a5,a5
    2c14:	439c                	lw	a5,0(a5)
    2c16:	fbfd                	bnez	a5,2c0c <main+0xe>
        {
            
            g_shared_memory.core1_flag = 1;
    2c18:	0117c7b7          	lui	a5,0x117c
    2c1c:	00078793          	mv	a5,a5
    2c20:	4705                	li	a4,1
    2c22:	c3d8                	sw	a4,4(a5)
            g_shared_memory.data_buffer[0] = 0;
    2c24:	0117c7b7          	lui	a5,0x117c
    2c28:	00078793          	mv	a5,a5
    2c2c:	0007a423          	sw	zero,8(a5) # 117c008 <g_shared_memory+0x8>
            i++;
    2c30:	4622                	lw	a2,8(sp)
    2c32:	46b2                	lw	a3,12(sp)
    2c34:	4505                	li	a0,1
    2c36:	4581                	li	a1,0
    2c38:	00a60733          	add	a4,a2,a0
    2c3c:	883a                	mv	a6,a4
    2c3e:	00c83833          	sltu	a6,a6,a2
    2c42:	00b687b3          	add	a5,a3,a1
    2c46:	00f806b3          	add	a3,a6,a5
    2c4a:	87b6                	mv	a5,a3
    2c4c:	c43a                	sw	a4,8(sp)
    2c4e:	c63e                	sw	a5,12(sp)
            g_shared_memory.core1_flag = 0;
    2c50:	0117c7b7          	lui	a5,0x117c
    2c54:	00078793          	mv	a5,a5
    2c58:	0007a223          	sw	zero,4(a5) # 117c004 <g_shared_memory+0x4>
        if(g_shared_memory.core0_flag == 0)
    2c5c:	bf45                	j	2c0c <main+0xe>

00002c5e <__libc_init_array>:
 * to prevent been instrumented for coverage analysis when GCOV=1 is applied.
 */
/* Iterate over all the init routines.  */
void __libc_init_array(void) __attribute__((no_profile_instrument_function));
void __libc_init_array(void)
{
    2c5e:	1101                	add	sp,sp,-32
    2c60:	ce06                	sw	ra,28(sp)
    uint32_t count;
    uint32_t i;

    count = __preinit_array_end - __preinit_array_start;
    2c62:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2c66:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2c6a:	40f707b3          	sub	a5,a4,a5
    2c6e:	8789                	sra	a5,a5,0x2
    2c70:	c43e                	sw	a5,8(sp)
    for (i = 0; i < count; i++) {
    2c72:	c602                	sw	zero,12(sp)
    2c74:	a819                	j	2c8a <__libc_init_array+0x2c>
        __preinit_array_start[i]();
    2c76:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2c7a:	47b2                	lw	a5,12(sp)
    2c7c:	078a                	sll	a5,a5,0x2
    2c7e:	97ba                	add	a5,a5,a4
    2c80:	439c                	lw	a5,0(a5)
    2c82:	9782                	jalr	a5
    for (i = 0; i < count; i++) {
    2c84:	47b2                	lw	a5,12(sp)
    2c86:	0785                	add	a5,a5,1
    2c88:	c63e                	sw	a5,12(sp)
    2c8a:	4732                	lw	a4,12(sp)
    2c8c:	47a2                	lw	a5,8(sp)
    2c8e:	fef764e3          	bltu	a4,a5,2c76 <__libc_init_array+0x18>
    }

    count = __init_array_end - __init_array_start;
    2c92:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2c96:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2c9a:	40f707b3          	sub	a5,a4,a5
    2c9e:	8789                	sra	a5,a5,0x2
    2ca0:	c43e                	sw	a5,8(sp)
    for (i = 0; i < count; i++) {
    2ca2:	c602                	sw	zero,12(sp)
    2ca4:	a819                	j	2cba <__libc_init_array+0x5c>
        __init_array_start[i]();
    2ca6:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2caa:	47b2                	lw	a5,12(sp)
    2cac:	078a                	sll	a5,a5,0x2
    2cae:	97ba                	add	a5,a5,a4
    2cb0:	439c                	lw	a5,0(a5)
    2cb2:	9782                	jalr	a5
    for (i = 0; i < count; i++) {
    2cb4:	47b2                	lw	a5,12(sp)
    2cb6:	0785                	add	a5,a5,1
    2cb8:	c63e                	sw	a5,12(sp)
    2cba:	4732                	lw	a4,12(sp)
    2cbc:	47a2                	lw	a5,8(sp)
    2cbe:	fef764e3          	bltu	a4,a5,2ca6 <__libc_init_array+0x48>
    }
}
    2cc2:	0001                	nop
    2cc4:	0001                	nop
    2cc6:	40f2                	lw	ra,28(sp)
    2cc8:	6105                	add	sp,sp,32
    2cca:	8082                	ret

00002ccc <_clean_up>:
#define MAIN_ENTRY main
#endif
extern int MAIN_ENTRY(void);

__attribute__((weak)) void _clean_up(void)
{
    2ccc:	7139                	add	sp,sp,-64
    clear_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
    2cce:	6785                	lui	a5,0x1
    2cd0:	80078793          	add	a5,a5,-2048 # 800 <__udivdi3>
    2cd4:	3047b073          	csrc	mie,a5
}
    2cd8:	0001                	nop
    2cda:	da02                	sw	zero,52(sp)
    2cdc:	d802                	sw	zero,48(sp)
    2cde:	e40007b7          	lui	a5,0xe4000
    2ce2:	d63e                	sw	a5,44(sp)
    2ce4:	57d2                	lw	a5,52(sp)
    2ce6:	d43e                	sw	a5,40(sp)
    2ce8:	57c2                	lw	a5,48(sp)
    2cea:	d23e                	sw	a5,36(sp)
            (target << HPM_PLIC_THRESHOLD_SHIFT_PER_TARGET));
    2cec:	57a2                	lw	a5,40(sp)
    2cee:	00c79713          	sll	a4,a5,0xc
            HPM_PLIC_THRESHOLD_OFFSET +
    2cf2:	57b2                	lw	a5,44(sp)
    2cf4:	973e                	add	a4,a4,a5
    2cf6:	002007b7          	lui	a5,0x200
    2cfa:	97ba                	add	a5,a5,a4
    volatile uint32_t *threshold_ptr = (volatile uint32_t *)(base +
    2cfc:	d03e                	sw	a5,32(sp)
    *threshold_ptr = threshold;
    2cfe:	5782                	lw	a5,32(sp)
    2d00:	5712                	lw	a4,36(sp)
    2d02:	c398                	sw	a4,0(a5)
}
    2d04:	0001                	nop
 * @param[in] threshold Threshold of IRQ can be serviced
 */
ATTR_ALWAYS_INLINE static inline void intc_set_threshold(uint32_t target, uint32_t threshold)
{
    __plic_set_threshold(HPM_PLIC_BASE, target, threshold);
}
    2d06:	0001                	nop
    /* clean up plic, it will help while debugging */
    disable_irq_from_intc();
    intc_m_set_threshold(0);
    for (uint32_t irq = 0; irq < 128; irq++) {
    2d08:	de02                	sw	zero,60(sp)
    2d0a:	a82d                	j	2d44 <_clean_up+0x78>
    2d0c:	ce02                	sw	zero,28(sp)
    2d0e:	57f2                	lw	a5,60(sp)
    2d10:	cc3e                	sw	a5,24(sp)
    2d12:	e40007b7          	lui	a5,0xe4000
    2d16:	ca3e                	sw	a5,20(sp)
    2d18:	47f2                	lw	a5,28(sp)
    2d1a:	c83e                	sw	a5,16(sp)
    2d1c:	47e2                	lw	a5,24(sp)
    2d1e:	c63e                	sw	a5,12(sp)
            (target << HPM_PLIC_CLAIM_SHIFT_PER_TARGET));
    2d20:	47c2                	lw	a5,16(sp)
    2d22:	00c79713          	sll	a4,a5,0xc
            HPM_PLIC_CLAIM_OFFSET +
    2d26:	47d2                	lw	a5,20(sp)
    2d28:	973e                	add	a4,a4,a5
    2d2a:	002007b7          	lui	a5,0x200
    2d2e:	0791                	add	a5,a5,4 # 200004 <_stack+0x178004>
    2d30:	97ba                	add	a5,a5,a4
    volatile uint32_t *claim_addr = (volatile uint32_t *)(base +
    2d32:	c43e                	sw	a5,8(sp)
    *claim_addr = irq;
    2d34:	47a2                	lw	a5,8(sp)
    2d36:	4732                	lw	a4,12(sp)
    2d38:	c398                	sw	a4,0(a5)
}
    2d3a:	0001                	nop
 *
 */
ATTR_ALWAYS_INLINE static inline void intc_complete_irq(uint32_t target, uint32_t irq)
{
    __plic_complete_irq(HPM_PLIC_BASE, target, irq);
}
    2d3c:	0001                	nop
    2d3e:	57f2                	lw	a5,60(sp)
    2d40:	0785                	add	a5,a5,1
    2d42:	de3e                	sw	a5,60(sp)
    2d44:	5772                	lw	a4,60(sp)
    2d46:	07f00793          	li	a5,127
    2d4a:	fce7f1e3          	bgeu	a5,a4,2d0c <_clean_up+0x40>
        intc_m_complete_irq(irq);
    }
    /* clear any bits left in plic enable register */
    for (uint32_t i = 0; i < 4; i++) {
    2d4e:	dc02                	sw	zero,56(sp)
    2d50:	a821                	j	2d68 <_clean_up+0x9c>
        *(volatile uint32_t *)(HPM_PLIC_BASE + HPM_PLIC_ENABLE_OFFSET + (i << 2)) = 0;
    2d52:	57e2                	lw	a5,56(sp)
    2d54:	00279713          	sll	a4,a5,0x2
    2d58:	e40027b7          	lui	a5,0xe4002
    2d5c:	97ba                	add	a5,a5,a4
    2d5e:	0007a023          	sw	zero,0(a5) # e4002000 <__share_mem_end__+0xe2e82000>
    for (uint32_t i = 0; i < 4; i++) {
    2d62:	57e2                	lw	a5,56(sp)
    2d64:	0785                	add	a5,a5,1
    2d66:	dc3e                	sw	a5,56(sp)
    2d68:	5762                	lw	a4,56(sp)
    2d6a:	478d                	li	a5,3
    2d6c:	fee7f3e3          	bgeu	a5,a4,2d52 <_clean_up+0x86>
    }
}
    2d70:	0001                	nop
    2d72:	0001                	nop
    2d74:	6121                	add	sp,sp,64
    2d76:	8082                	ret

00002d78 <c_startup>:

__attribute__((weak)) void c_startup(void)
{
    2d78:	1141                	add	sp,sp,-16
        *(__vector_ram_start__ + i) = *(__vector_load_addr__ + i);
    }
#endif

    /* bss section */
    size = __bss_end__ - __bss_start__;
    2d7a:	9f818713          	add	a4,gp,-1544 # 11501f8 <__bss_end__>
    2d7e:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2d82:	40f707b3          	sub	a5,a4,a5
    2d86:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2d88:	c602                	sw	zero,12(sp)
    2d8a:	a811                	j	2d9e <c_startup+0x26>
        *(__bss_start__ + i) = 0;
    2d8c:	4732                	lw	a4,12(sp)
    2d8e:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2d92:	97ba                	add	a5,a5,a4
    2d94:	00078023          	sb	zero,0(a5)
    for (i = 0; i < size; i++) {
    2d98:	47b2                	lw	a5,12(sp)
    2d9a:	0785                	add	a5,a5,1
    2d9c:	c63e                	sw	a5,12(sp)
    2d9e:	4732                	lw	a4,12(sp)
    2da0:	47a2                	lw	a5,8(sp)
    2da2:	fef765e3          	bltu	a4,a5,2d8c <c_startup+0x14>
    }

    /* noncacheable bss section */
    size = __noncacheable_bss_end__ - __noncacheable_bss_start__;
    2da6:	011407b7          	lui	a5,0x1140
    2daa:	00078713          	mv	a4,a5
    2dae:	011407b7          	lui	a5,0x1140
    2db2:	00078793          	mv	a5,a5
    2db6:	40f707b3          	sub	a5,a4,a5
    2dba:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2dbc:	c602                	sw	zero,12(sp)
    2dbe:	a821                	j	2dd6 <c_startup+0x5e>
        *(__noncacheable_bss_start__ + i) = 0;
    2dc0:	4732                	lw	a4,12(sp)
    2dc2:	011407b7          	lui	a5,0x1140
    2dc6:	00078793          	mv	a5,a5
    2dca:	97ba                	add	a5,a5,a4
    2dcc:	00078023          	sb	zero,0(a5) # 1140000 <__noncacheable_bss_end__>
    for (i = 0; i < size; i++) {
    2dd0:	47b2                	lw	a5,12(sp)
    2dd2:	0785                	add	a5,a5,1
    2dd4:	c63e                	sw	a5,12(sp)
    2dd6:	4732                	lw	a4,12(sp)
    2dd8:	47a2                	lw	a5,8(sp)
    2dda:	fef763e3          	bltu	a4,a5,2dc0 <c_startup+0x48>
    }

    /* fast_ram bss section */
    size = __fast_ram_bss_end__ - __fast_ram_bss_start__;
    2dde:	000807b7          	lui	a5,0x80
    2de2:	00078713          	mv	a4,a5
    2de6:	000807b7          	lui	a5,0x80
    2dea:	00078793          	mv	a5,a5
    2dee:	40f707b3          	sub	a5,a4,a5
    2df2:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2df4:	c602                	sw	zero,12(sp)
    2df6:	a821                	j	2e0e <c_startup+0x96>
        *(__fast_ram_bss_start__ + i) = 0;
    2df8:	4732                	lw	a4,12(sp)
    2dfa:	000807b7          	lui	a5,0x80
    2dfe:	00078793          	mv	a5,a5
    2e02:	97ba                	add	a5,a5,a4
    2e04:	00078023          	sb	zero,0(a5) # 80000 <__fast_ram_bss_end__>
    for (i = 0; i < size; i++) {
    2e08:	47b2                	lw	a5,12(sp)
    2e0a:	0785                	add	a5,a5,1
    2e0c:	c63e                	sw	a5,12(sp)
    2e0e:	4732                	lw	a4,12(sp)
    2e10:	47a2                	lw	a5,8(sp)
    2e12:	fef763e3          	bltu	a4,a5,2df8 <c_startup+0x80>
    }

    /* data section LMA: etext */
    size = __data_end__ - __data_start__;
    2e16:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2e1a:	011507b7          	lui	a5,0x1150
    2e1e:	00078793          	mv	a5,a5
    2e22:	40f707b3          	sub	a5,a4,a5
    2e26:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2e28:	c602                	sw	zero,12(sp)
    2e2a:	a01d                	j	2e50 <c_startup+0xd8>
        *(__data_start__ + i) = *(__data_load_addr__ + i);
    2e2c:	4732                	lw	a4,12(sp)
    2e2e:	67a9                	lui	a5,0xa
    2e30:	38878793          	add	a5,a5,904 # a388 <__data_load_addr__>
    2e34:	973e                	add	a4,a4,a5
    2e36:	46b2                	lw	a3,12(sp)
    2e38:	011507b7          	lui	a5,0x1150
    2e3c:	00078793          	mv	a5,a5
    2e40:	97b6                	add	a5,a5,a3
    2e42:	00074703          	lbu	a4,0(a4) # 80000 <__fast_ram_bss_end__>
    2e46:	00e78023          	sb	a4,0(a5) # 1150000 <impure_data>
    for (i = 0; i < size; i++) {
    2e4a:	47b2                	lw	a5,12(sp)
    2e4c:	0785                	add	a5,a5,1
    2e4e:	c63e                	sw	a5,12(sp)
    2e50:	4732                	lw	a4,12(sp)
    2e52:	47a2                	lw	a5,8(sp)
    2e54:	fcf76ce3          	bltu	a4,a5,2e2c <c_startup+0xb4>
    }

    /* ramfunc section LMA: etext + data length */
    size = __ramfunc_end__ - __ramfunc_start__;
    2e58:	67a9                	lui	a5,0xa
    2e5a:	38878713          	add	a4,a5,904 # a388 <__data_load_addr__>
    2e5e:	67a9                	lui	a5,0xa
    2e60:	38878793          	add	a5,a5,904 # a388 <__data_load_addr__>
    2e64:	40f707b3          	sub	a5,a4,a5
    2e68:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2e6a:	c602                	sw	zero,12(sp)
    2e6c:	a015                	j	2e90 <c_startup+0x118>
        *(__ramfunc_start__ + i) = *(__fast_load_addr__ + i);
    2e6e:	4732                	lw	a4,12(sp)
    2e70:	67a9                	lui	a5,0xa
    2e72:	56078793          	add	a5,a5,1376 # a560 <__fast_load_addr__>
    2e76:	973e                	add	a4,a4,a5
    2e78:	46b2                	lw	a3,12(sp)
    2e7a:	67a9                	lui	a5,0xa
    2e7c:	38878793          	add	a5,a5,904 # a388 <__data_load_addr__>
    2e80:	97b6                	add	a5,a5,a3
    2e82:	00074703          	lbu	a4,0(a4)
    2e86:	00e78023          	sb	a4,0(a5)
    for (i = 0; i < size; i++) {
    2e8a:	47b2                	lw	a5,12(sp)
    2e8c:	0785                	add	a5,a5,1
    2e8e:	c63e                	sw	a5,12(sp)
    2e90:	4732                	lw	a4,12(sp)
    2e92:	47a2                	lw	a5,8(sp)
    2e94:	fcf76de3          	bltu	a4,a5,2e6e <c_startup+0xf6>
    }

    /* tdata section LMA: etext + data length + ramfunc length */
    size = __tdata_end__ - __tdata_start__;
    2e98:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2e9c:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2ea0:	40f707b3          	sub	a5,a4,a5
    2ea4:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2ea6:	c602                	sw	zero,12(sp)
    2ea8:	a00d                	j	2eca <c_startup+0x152>
        *(__tdata_start__ + i) = *(__tdata_load_addr__ + i);
    2eaa:	4732                	lw	a4,12(sp)
    2eac:	67a9                	lui	a5,0xa
    2eae:	56078793          	add	a5,a5,1376 # a560 <__fast_load_addr__>
    2eb2:	973e                	add	a4,a4,a5
    2eb4:	46b2                	lw	a3,12(sp)
    2eb6:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2eba:	97b6                	add	a5,a5,a3
    2ebc:	00074703          	lbu	a4,0(a4)
    2ec0:	00e78023          	sb	a4,0(a5)
    for (i = 0; i < size; i++) {
    2ec4:	47b2                	lw	a5,12(sp)
    2ec6:	0785                	add	a5,a5,1
    2ec8:	c63e                	sw	a5,12(sp)
    2eca:	4732                	lw	a4,12(sp)
    2ecc:	47a2                	lw	a5,8(sp)
    2ece:	fcf76ee3          	bltu	a4,a5,2eaa <c_startup+0x132>
    }

    /* noncacheable init section LMA: etext + data length + ramfunc legnth + tdata length*/
    size = __noncacheable_init_end__ - __noncacheable_init_start__;
    2ed2:	011407b7          	lui	a5,0x1140
    2ed6:	00078713          	mv	a4,a5
    2eda:	011407b7          	lui	a5,0x1140
    2ede:	00078793          	mv	a5,a5
    2ee2:	40f707b3          	sub	a5,a4,a5
    2ee6:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2ee8:	c602                	sw	zero,12(sp)
    2eea:	a01d                	j	2f10 <c_startup+0x198>
        *(__noncacheable_init_start__ + i) = *(__noncacheable_init_load_addr__ + i);
    2eec:	4732                	lw	a4,12(sp)
    2eee:	67a9                	lui	a5,0xa
    2ef0:	56078793          	add	a5,a5,1376 # a560 <__fast_load_addr__>
    2ef4:	973e                	add	a4,a4,a5
    2ef6:	46b2                	lw	a3,12(sp)
    2ef8:	011407b7          	lui	a5,0x1140
    2efc:	00078793          	mv	a5,a5
    2f00:	97b6                	add	a5,a5,a3
    2f02:	00074703          	lbu	a4,0(a4)
    2f06:	00e78023          	sb	a4,0(a5) # 1140000 <__noncacheable_bss_end__>
    for (i = 0; i < size; i++) {
    2f0a:	47b2                	lw	a5,12(sp)
    2f0c:	0785                	add	a5,a5,1
    2f0e:	c63e                	sw	a5,12(sp)
    2f10:	4732                	lw	a4,12(sp)
    2f12:	47a2                	lw	a5,8(sp)
    2f14:	fcf76ce3          	bltu	a4,a5,2eec <c_startup+0x174>
    }

    /* fast_ram init section LMA: etext + data length + ramfunc legnth + tdata length*/
    size = __fast_ram_init_end__ - __fast_ram_init_start__;
    2f18:	000807b7          	lui	a5,0x80
    2f1c:	00078713          	mv	a4,a5
    2f20:	000807b7          	lui	a5,0x80
    2f24:	00078793          	mv	a5,a5
    2f28:	40f707b3          	sub	a5,a4,a5
    2f2c:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2f2e:	c602                	sw	zero,12(sp)
    2f30:	a01d                	j	2f56 <c_startup+0x1de>
        *(__fast_ram_init_start__ + i) = *(__fast_ram_init_load_addr__ + i);
    2f32:	4732                	lw	a4,12(sp)
    2f34:	67a9                	lui	a5,0xa
    2f36:	56078793          	add	a5,a5,1376 # a560 <__fast_load_addr__>
    2f3a:	973e                	add	a4,a4,a5
    2f3c:	46b2                	lw	a3,12(sp)
    2f3e:	000807b7          	lui	a5,0x80
    2f42:	00078793          	mv	a5,a5
    2f46:	97b6                	add	a5,a5,a3
    2f48:	00074703          	lbu	a4,0(a4)
    2f4c:	00e78023          	sb	a4,0(a5) # 80000 <__fast_ram_bss_end__>
    for (i = 0; i < size; i++) {
    2f50:	47b2                	lw	a5,12(sp)
    2f52:	0785                	add	a5,a5,1
    2f54:	c63e                	sw	a5,12(sp)
    2f56:	4732                	lw	a4,12(sp)
    2f58:	47a2                	lw	a5,8(sp)
    2f5a:	fcf76ce3          	bltu	a4,a5,2f32 <c_startup+0x1ba>
    }
}
    2f5e:	0001                	nop
    2f60:	0001                	nop
    2f62:	0141                	add	sp,sp,16
    2f64:	8082                	ret

00002f66 <reset_handler>:
        ;
    }
}

__attribute__((weak)) void reset_handler(void)
{
    2f66:	1141                	add	sp,sp,-16
    2f68:	c606                	sw	ra,12(sp)
    fencei();
    2f6a:	0000100f          	fence.i

    /* Call platform specific hardware initialization */
    system_init();
    2f6e:	2b29                	jal	3488 <system_init>

    /* Entry function */
    MAIN_ENTRY();
    2f70:	3179                	jal	2bfe <main>
}
    2f72:	0001                	nop
    2f74:	40b2                	lw	ra,12(sp)
    2f76:	0141                	add	sp,sp,16
    2f78:	8082                	ret

00002f7a <_init>:
__attribute__((weak)) void *__dso_handle = (void *) &__dso_handle;
#endif

__attribute__((weak)) void _init(void)
{
}
    2f7a:	0001                	nop
    2f7c:	8082                	ret

00002f7e <mchtmr_isr>:
}
    2f7e:	0001                	nop
    2f80:	8082                	ret

00002f82 <swi_isr>:
}
    2f82:	0001                	nop
    2f84:	8082                	ret

00002f86 <syscall_handler>:
{
    2f86:	1101                	add	sp,sp,-32
    2f88:	ce2a                	sw	a0,28(sp)
    2f8a:	cc2e                	sw	a1,24(sp)
    2f8c:	ca32                	sw	a2,20(sp)
    2f8e:	c836                	sw	a3,16(sp)
    2f90:	c63a                	sw	a4,12(sp)
}
    2f92:	0001                	nop
    2f94:	6105                	add	sp,sp,32
    2f96:	8082                	ret

00002f98 <exception_handler>:
{
    2f98:	1141                	add	sp,sp,-16
    2f9a:	c62a                	sw	a0,12(sp)
    2f9c:	c42e                	sw	a1,8(sp)
    switch (cause) {
    2f9e:	4732                	lw	a4,12(sp)
    2fa0:	47bd                	li	a5,15
    2fa2:	00e7eb63          	bltu	a5,a4,2fb8 <exception_handler+0x20>
    2fa6:	47b2                	lw	a5,12(sp)
    2fa8:	00279713          	sll	a4,a5,0x2
    2fac:	67a9                	lui	a5,0xa
    2fae:	bdc78793          	add	a5,a5,-1060 # 9bdc <__clz_tab+0x100>
    2fb2:	97ba                	add	a5,a5,a4
    2fb4:	439c                	lw	a5,0(a5)
    2fb6:	8782                	jr	a5
        break;
    2fb8:	0001                	nop
    return epc;
    2fba:	47a2                	lw	a5,8(sp)
}
    2fbc:	853e                	mv	a0,a5
    2fbe:	0141                	add	sp,sp,16
    2fc0:	8082                	ret

00002fc2 <l1c_dc_enable>:
    }
#endif
}

void l1c_dc_enable(void)
{
    2fc2:	1101                	add	sp,sp,-32
    2fc4:	ce06                	sw	ra,28(sp)
#endif

/* get cache control register value */
ATTR_ALWAYS_INLINE static inline uint32_t l1c_get_control(void)
{
    return read_csr(CSR_MCACHE_CTL);
    2fc6:	7ca027f3          	csrr	a5,0x7ca
    2fca:	c63e                	sw	a5,12(sp)
    2fcc:	47b2                	lw	a5,12(sp)
    2fce:	0001                	nop
}

ATTR_ALWAYS_INLINE static inline bool l1c_dc_is_enabled(void)
{
    return l1c_get_control() & HPM_MCACHE_CTL_DC_EN_MASK;
    2fd0:	8b89                	and	a5,a5,2
    2fd2:	00f037b3          	snez	a5,a5
    2fd6:	0ff7f793          	zext.b	a5,a5
    if (!l1c_dc_is_enabled()) {
    2fda:	0017c793          	xor	a5,a5,1
    2fde:	0ff7f793          	zext.b	a5,a5
    2fe2:	c791                	beqz	a5,2fee <l1c_dc_enable+0x2c>
#ifdef L1C_DC_DISABLE_WRITEAROUND_ON_ENABLE
        l1c_dc_disable_writearound();
#else
        l1c_dc_enable_writearound();
    2fe4:	28a1                	jal	303c <l1c_dc_enable_writearound>
#endif
        set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DPREF_EN_MASK | HPM_MCACHE_CTL_DC_EN_MASK);
    2fe6:	40200793          	li	a5,1026
    2fea:	7ca7a073          	csrs	0x7ca,a5
    }
}
    2fee:	0001                	nop
    2ff0:	40f2                	lw	ra,28(sp)
    2ff2:	6105                	add	sp,sp,32
    2ff4:	8082                	ret

00002ff6 <l1c_ic_enable>:
        clear_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DC_EN_MASK);
    }
}

void l1c_ic_enable(void)
{
    2ff6:	1141                	add	sp,sp,-16
    return read_csr(CSR_MCACHE_CTL);
    2ff8:	7ca027f3          	csrr	a5,0x7ca
    2ffc:	c63e                	sw	a5,12(sp)
    2ffe:	47b2                	lw	a5,12(sp)
    3000:	0001                	nop
}

ATTR_ALWAYS_INLINE static inline bool l1c_ic_is_enabled(void)
{
    return l1c_get_control() & HPM_MCACHE_CTL_IC_EN_MASK;
    3002:	8b85                	and	a5,a5,1
    3004:	00f037b3          	snez	a5,a5
    3008:	0ff7f793          	zext.b	a5,a5
    if (!l1c_ic_is_enabled()) {
    300c:	0017c793          	xor	a5,a5,1
    3010:	0ff7f793          	zext.b	a5,a5
    3014:	c789                	beqz	a5,301e <l1c_ic_enable+0x28>
        set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_IPREF_EN_MASK
    3016:	30100793          	li	a5,769
    301a:	7ca7a073          	csrs	0x7ca,a5
                              | HPM_MCACHE_CTL_CCTL_SUEN_MASK
                              | HPM_MCACHE_CTL_IC_EN_MASK);
    }
}
    301e:	0001                	nop
    3020:	0141                	add	sp,sp,16
    3022:	8082                	ret

00003024 <l1c_dc_invalidate_all>:
{
    __asm("fence.i");
}

void l1c_dc_invalidate_all(void)
{
    3024:	1141                	add	sp,sp,-16
    3026:	47dd                	li	a5,23
    3028:	00f107a3          	sb	a5,15(sp)
}

/* send command */
ATTR_ALWAYS_INLINE static inline void l1c_cctl_cmd(uint8_t cmd)
{
    write_csr(CSR_MCCTLCOMMAND, cmd);
    302c:	00f14783          	lbu	a5,15(sp)
    3030:	7cc79073          	csrw	0x7cc,a5
}
    3034:	0001                	nop
    l1c_cctl_cmd(HPM_L1C_CCTL_CMD_L1D_INVAL_ALL);
}
    3036:	0001                	nop
    3038:	0141                	add	sp,sp,16
    303a:	8082                	ret

0000303c <l1c_dc_enable_writearound>:
    l1c_op(HPM_L1C_CCTL_CMD_L1I_VA_UNLOCK, address, size);
}

void l1c_dc_enable_writearound(void)
{
    set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DC_WAROUND_MASK);
    303c:	6799                	lui	a5,0x6
    303e:	7ca7a073          	csrs	0x7ca,a5
}
    3042:	0001                	nop
    3044:	8082                	ret

00003046 <init_uart_pins>:
 */

#include "board.h"

void init_uart_pins(UART_Type *ptr)
{
    3046:	1141                	add	sp,sp,-16
    3048:	c62a                	sw	a0,12(sp)
    if (ptr == HPM_UART0) {
    304a:	4732                	lw	a4,12(sp)
    304c:	f00407b7          	lui	a5,0xf0040
    3050:	02f71f63          	bne	a4,a5,308e <init_uart_pins+0x48>
        HPM_IOC->PAD[IOC_PAD_PY07].FUNC_CTL = IOC_PY07_FUNC_CTL_UART0_RXD;
    3054:	f4040737          	lui	a4,0xf4040
    3058:	6785                	lui	a5,0x1
    305a:	97ba                	add	a5,a5,a4
    305c:	4709                	li	a4,2
    305e:	e2e7ac23          	sw	a4,-456(a5) # e38 <__adddf3+0x2de>
        HPM_IOC->PAD[IOC_PAD_PY06].FUNC_CTL = IOC_PY06_FUNC_CTL_UART0_TXD;
    3062:	f4040737          	lui	a4,0xf4040
    3066:	6785                	lui	a5,0x1
    3068:	97ba                	add	a5,a5,a4
    306a:	4709                	li	a4,2
    306c:	e2e7a823          	sw	a4,-464(a5) # e30 <__adddf3+0x2d6>
        /* PY port IO needs to configure PIOC as well */
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_SOC_PY_07;
    3070:	f40d8737          	lui	a4,0xf40d8
    3074:	6785                	lui	a5,0x1
    3076:	97ba                	add	a5,a5,a4
    3078:	470d                	li	a4,3
    307a:	e2e7ac23          	sw	a4,-456(a5) # e38 <__adddf3+0x2de>
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_SOC_PY_06;
    307e:	f40d8737          	lui	a4,0xf40d8
    3082:	6785                	lui	a5,0x1
    3084:	97ba                	add	a5,a5,a4
    3086:	470d                	li	a4,3
    3088:	e2e7a823          	sw	a4,-464(a5) # e30 <__adddf3+0x2d6>
        HPM_BIOC->PAD[IOC_PAD_PZ11].FUNC_CTL = BIOC_PZ11_FUNC_CTL_SOC_PZ_11;
    } else if (ptr == HPM_PUART) {
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_PUART_RXD;
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_PUART_TXD;
    }
}
    308c:	a8c5                	j	317c <init_uart_pins+0x136>
    } else if (ptr == HPM_UART6) {
    308e:	4732                	lw	a4,12(sp)
    3090:	f00587b7          	lui	a5,0xf0058
    3094:	00f71d63          	bne	a4,a5,30ae <init_uart_pins+0x68>
        HPM_IOC->PAD[IOC_PAD_PE27].FUNC_CTL = IOC_PE27_FUNC_CTL_UART6_RXD;
    3098:	f40407b7          	lui	a5,0xf4040
    309c:	4709                	li	a4,2
    309e:	4ce7ac23          	sw	a4,1240(a5) # f40404d8 <__share_mem_end__+0xf2ec04d8>
        HPM_IOC->PAD[IOC_PAD_PE28].FUNC_CTL = IOC_PE28_FUNC_CTL_UART6_TXD;
    30a2:	f40407b7          	lui	a5,0xf4040
    30a6:	4709                	li	a4,2
    30a8:	4ee7a023          	sw	a4,1248(a5) # f40404e0 <__share_mem_end__+0xf2ec04e0>
}
    30ac:	a8c1                	j	317c <init_uart_pins+0x136>
    } else if (ptr == HPM_UART7) {
    30ae:	4732                	lw	a4,12(sp)
    30b0:	f005c7b7          	lui	a5,0xf005c
    30b4:	00f71d63          	bne	a4,a5,30ce <init_uart_pins+0x88>
        HPM_IOC->PAD[IOC_PAD_PC02].FUNC_CTL = IOC_PC02_FUNC_CTL_UART7_RXD;
    30b8:	f40407b7          	lui	a5,0xf4040
    30bc:	4709                	li	a4,2
    30be:	20e7a823          	sw	a4,528(a5) # f4040210 <__share_mem_end__+0xf2ec0210>
        HPM_IOC->PAD[IOC_PAD_PC03].FUNC_CTL = IOC_PC03_FUNC_CTL_UART7_TXD;
    30c2:	f40407b7          	lui	a5,0xf4040
    30c6:	4709                	li	a4,2
    30c8:	20e7ac23          	sw	a4,536(a5) # f4040218 <__share_mem_end__+0xf2ec0218>
}
    30cc:	a845                	j	317c <init_uart_pins+0x136>
    } else if (ptr == HPM_UART13) {
    30ce:	4732                	lw	a4,12(sp)
    30d0:	f00747b7          	lui	a5,0xf0074
    30d4:	02f71f63          	bne	a4,a5,3112 <init_uart_pins+0xcc>
        HPM_IOC->PAD[IOC_PAD_PZ08].FUNC_CTL = IOC_PZ08_FUNC_CTL_UART13_RXD;
    30d8:	f4040737          	lui	a4,0xf4040
    30dc:	6785                	lui	a5,0x1
    30de:	97ba                	add	a5,a5,a4
    30e0:	4709                	li	a4,2
    30e2:	f4e7a023          	sw	a4,-192(a5) # f40 <__adddf3+0x3e6>
        HPM_IOC->PAD[IOC_PAD_PZ09].FUNC_CTL = IOC_PZ09_FUNC_CTL_UART13_TXD;
    30e6:	f4040737          	lui	a4,0xf4040
    30ea:	6785                	lui	a5,0x1
    30ec:	97ba                	add	a5,a5,a4
    30ee:	4709                	li	a4,2
    30f0:	f4e7a423          	sw	a4,-184(a5) # f48 <__adddf3+0x3ee>
        HPM_BIOC->PAD[IOC_PAD_PZ08].FUNC_CTL = BIOC_PZ08_FUNC_CTL_SOC_PZ_08;
    30f4:	f5010737          	lui	a4,0xf5010
    30f8:	6785                	lui	a5,0x1
    30fa:	97ba                	add	a5,a5,a4
    30fc:	470d                	li	a4,3
    30fe:	f4e7a023          	sw	a4,-192(a5) # f40 <__adddf3+0x3e6>
        HPM_BIOC->PAD[IOC_PAD_PZ09].FUNC_CTL = BIOC_PZ09_FUNC_CTL_SOC_PZ_09;
    3102:	f5010737          	lui	a4,0xf5010
    3106:	6785                	lui	a5,0x1
    3108:	97ba                	add	a5,a5,a4
    310a:	470d                	li	a4,3
    310c:	f4e7a423          	sw	a4,-184(a5) # f48 <__adddf3+0x3ee>
}
    3110:	a0b5                	j	317c <init_uart_pins+0x136>
    } else if (ptr == HPM_UART14) {
    3112:	4732                	lw	a4,12(sp)
    3114:	f00787b7          	lui	a5,0xf0078
    3118:	02f71f63          	bne	a4,a5,3156 <init_uart_pins+0x110>
        HPM_IOC->PAD[IOC_PAD_PZ10].FUNC_CTL = IOC_PZ10_FUNC_CTL_UART14_RXD;
    311c:	f4040737          	lui	a4,0xf4040
    3120:	6785                	lui	a5,0x1
    3122:	97ba                	add	a5,a5,a4
    3124:	4709                	li	a4,2
    3126:	f4e7a823          	sw	a4,-176(a5) # f50 <__adddf3+0x3f6>
        HPM_IOC->PAD[IOC_PAD_PZ11].FUNC_CTL = IOC_PZ11_FUNC_CTL_UART14_TXD;
    312a:	f4040737          	lui	a4,0xf4040
    312e:	6785                	lui	a5,0x1
    3130:	97ba                	add	a5,a5,a4
    3132:	4709                	li	a4,2
    3134:	f4e7ac23          	sw	a4,-168(a5) # f58 <__adddf3+0x3fe>
        HPM_BIOC->PAD[IOC_PAD_PZ10].FUNC_CTL = BIOC_PZ10_FUNC_CTL_SOC_PZ_10;
    3138:	f5010737          	lui	a4,0xf5010
    313c:	6785                	lui	a5,0x1
    313e:	97ba                	add	a5,a5,a4
    3140:	470d                	li	a4,3
    3142:	f4e7a823          	sw	a4,-176(a5) # f50 <__adddf3+0x3f6>
        HPM_BIOC->PAD[IOC_PAD_PZ11].FUNC_CTL = BIOC_PZ11_FUNC_CTL_SOC_PZ_11;
    3146:	f5010737          	lui	a4,0xf5010
    314a:	6785                	lui	a5,0x1
    314c:	97ba                	add	a5,a5,a4
    314e:	470d                	li	a4,3
    3150:	f4e7ac23          	sw	a4,-168(a5) # f58 <__adddf3+0x3fe>
}
    3154:	a025                	j	317c <init_uart_pins+0x136>
    } else if (ptr == HPM_PUART) {
    3156:	4732                	lw	a4,12(sp)
    3158:	f40e47b7          	lui	a5,0xf40e4
    315c:	02f71063          	bne	a4,a5,317c <init_uart_pins+0x136>
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_PUART_RXD;
    3160:	f40d8737          	lui	a4,0xf40d8
    3164:	6785                	lui	a5,0x1
    3166:	97ba                	add	a5,a5,a4
    3168:	4705                	li	a4,1
    316a:	e2e7ac23          	sw	a4,-456(a5) # e38 <__adddf3+0x2de>
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_PUART_TXD;
    316e:	f40d8737          	lui	a4,0xf40d8
    3172:	6785                	lui	a5,0x1
    3174:	97ba                	add	a5,a5,a4
    3176:	4705                	li	a4,1
    3178:	e2e7a823          	sw	a4,-464(a5) # e30 <__adddf3+0x2d6>
}
    317c:	0001                	nop
    317e:	0141                	add	sp,sp,16
    3180:	8082                	ret

00003182 <gptmr_check_status>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] mask channel flag mask
 */
static inline bool gptmr_check_status(GPTMR_Type *ptr, uint32_t mask)
{
    3182:	1141                	add	sp,sp,-16
    3184:	c62a                	sw	a0,12(sp)
    3186:	c42e                	sw	a1,8(sp)
    return (ptr->SR & mask) == mask;
    3188:	47b2                	lw	a5,12(sp)
    318a:	2007a703          	lw	a4,512(a5)
    318e:	47a2                	lw	a5,8(sp)
    3190:	8ff9                	and	a5,a5,a4
    3192:	4722                	lw	a4,8(sp)
    3194:	40f707b3          	sub	a5,a4,a5
    3198:	0017b793          	seqz	a5,a5
    319c:	0ff7f793          	zext.b	a5,a5
}
    31a0:	853e                	mv	a0,a5
    31a2:	0141                	add	sp,sp,16
    31a4:	8082                	ret

000031a6 <gptmr_clear_status>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] mask channel flag mask
 */
static inline void gptmr_clear_status(GPTMR_Type *ptr, uint32_t mask)
{
    31a6:	1141                	add	sp,sp,-16
    31a8:	c62a                	sw	a0,12(sp)
    31aa:	c42e                	sw	a1,8(sp)
    ptr->SR = mask;
    31ac:	47b2                	lw	a5,12(sp)
    31ae:	4722                	lw	a4,8(sp)
    31b0:	20e7a023          	sw	a4,512(a5)
}
    31b4:	0001                	nop
    31b6:	0141                	add	sp,sp,16
    31b8:	8082                	ret

000031ba <board_init_console>:
{
    31ba:	1101                	add	sp,sp,-32
    31bc:	ce06                	sw	ra,28(sp)
    init_uart_pins((UART_Type *) BOARD_CONSOLE_UART_BASE);
    31be:	f0074537          	lui	a0,0xf0074
    31c2:	3551                	jal	3046 <init_uart_pins>
    clock_add_to_group(BOARD_CONSOLE_UART_CLK_NAME, 0);
    31c4:	4581                	li	a1,0
    31c6:	012f07b7          	lui	a5,0x12f0
    31ca:	02078513          	add	a0,a5,32 # 12f0020 <__share_mem_end__+0x170020>
    31ce:	7b8000ef          	jal	3986 <clock_add_to_group>
    cfg.type = BOARD_CONSOLE_TYPE;
    31d2:	c002                	sw	zero,0(sp)
    cfg.base = (uint32_t) BOARD_CONSOLE_UART_BASE;
    31d4:	f00747b7          	lui	a5,0xf0074
    31d8:	c23e                	sw	a5,4(sp)
    cfg.src_freq_in_hz = clock_get_frequency(BOARD_CONSOLE_UART_CLK_NAME);
    31da:	012f07b7          	lui	a5,0x12f0
    31de:	02078513          	add	a0,a5,32 # 12f0020 <__share_mem_end__+0x170020>
    31e2:	2159                	jal	3668 <clock_get_frequency>
    31e4:	87aa                	mv	a5,a0
    31e6:	c43e                	sw	a5,8(sp)
    cfg.baudrate = BOARD_CONSOLE_UART_BAUDRATE;
    31e8:	67f1                	lui	a5,0x1c
    31ea:	20078793          	add	a5,a5,512 # 1c200 <__fast_load_addr__+0x11ca0>
    31ee:	c63e                	sw	a5,12(sp)
    if (status_success != console_init(&cfg)) {
    31f0:	878a                	mv	a5,sp
    31f2:	853e                	mv	a0,a5
    31f4:	2f2010ef          	jal	44e6 <console_init>
    31f8:	87aa                	mv	a5,a0
    31fa:	c391                	beqz	a5,31fe <board_init_console+0x44>
        while (1) {
    31fc:	a001                	j	31fc <board_init_console+0x42>
}
    31fe:	0001                	nop
    3200:	40f2                	lw	ra,28(sp)
    3202:	6105                	add	sp,sp,32
    3204:	8082                	ret

00003206 <board_init_core1>:
{
    3206:	1141                	add	sp,sp,-16
    3208:	c606                	sw	ra,12(sp)
    clock_update_core_clock();
    320a:	7ae000ef          	jal	39b8 <clock_update_core_clock>
    board_init_console();
    320e:	3775                	jal	31ba <board_init_console>
    board_init_pmp();
    3210:	2029                	jal	321a <board_init_pmp>
}
    3212:	0001                	nop
    3214:	40b2                	lw	ra,12(sp)
    3216:	0141                	add	sp,sp,16
    3218:	8082                	ret

0000321a <board_init_pmp>:
        clock_add_to_group(clock_usb0, 0);
    }
}

void board_init_pmp(void)
{
    321a:	712d                	add	sp,sp,-288
    321c:	10112e23          	sw	ra,284(sp)
    uint32_t start_addr;
    uint32_t end_addr;
    uint32_t length;
    pmp_entry_t pmp_entry[16];
    uint8_t index = 0;
    3220:	100107a3          	sb	zero,271(sp)

    /* Init noncachable memory */
    extern uint32_t __noncacheable_start__[];
    extern uint32_t __noncacheable_end__[];
    start_addr = (uint32_t) __noncacheable_start__;
    3224:	011407b7          	lui	a5,0x1140
    3228:	00078793          	mv	a5,a5
    322c:	10f12423          	sw	a5,264(sp)
    end_addr = (uint32_t) __noncacheable_end__;
    3230:	011507b7          	lui	a5,0x1150
    3234:	00078793          	mv	a5,a5
    3238:	10f12223          	sw	a5,260(sp)
    length = end_addr - start_addr;
    323c:	10412703          	lw	a4,260(sp)
    3240:	10812783          	lw	a5,264(sp)
    3244:	40f707b3          	sub	a5,a4,a5
    3248:	10f12023          	sw	a5,256(sp)
    if (length > 0) {
    324c:	10012783          	lw	a5,256(sp)
    3250:	c3f5                	beqz	a5,3334 <board_init_pmp+0x11a>
        /* Ensure the address and the length are power of 2 aligned */
        assert((length & (length - 1U)) == 0U);
    3252:	10012783          	lw	a5,256(sp)
    3256:	fff78713          	add	a4,a5,-1 # 114ffff <__noncacheable_bss_end__+0xffff>
    325a:	10012783          	lw	a5,256(sp)
    325e:	8ff9                	and	a5,a5,a4
    3260:	cf91                	beqz	a5,327c <board_init_pmp+0x62>
    3262:	67a9                	lui	a5,0xa
    3264:	9dc78693          	add	a3,a5,-1572 # 99dc <_lseek+0x470>
    3268:	67a9                	lui	a5,0xa
    326a:	c1c78613          	add	a2,a5,-996 # 9c1c <__func__.0>
    326e:	26400593          	li	a1,612
    3272:	67a9                	lui	a5,0xa
    3274:	9fc78513          	add	a0,a5,-1540 # 99fc <_lseek+0x490>
    3278:	37c010ef          	jal	45f4 <__assert_func>
        assert((start_addr & (length - 1U)) == 0U);
    327c:	10012783          	lw	a5,256(sp)
    3280:	fff78713          	add	a4,a5,-1
    3284:	10812783          	lw	a5,264(sp)
    3288:	8ff9                	and	a5,a5,a4
    328a:	cf91                	beqz	a5,32a6 <board_init_pmp+0x8c>
    328c:	67a9                	lui	a5,0xa
    328e:	a3c78693          	add	a3,a5,-1476 # 9a3c <_lseek+0x4d0>
    3292:	67a9                	lui	a5,0xa
    3294:	c1c78613          	add	a2,a5,-996 # 9c1c <__func__.0>
    3298:	26500593          	li	a1,613
    329c:	67a9                	lui	a5,0xa
    329e:	9fc78513          	add	a0,a5,-1540 # 99fc <_lseek+0x490>
    32a2:	352010ef          	jal	45f4 <__assert_func>
        pmp_entry[index].pmp_addr = PMP_NAPOT_ADDR(start_addr, length);
    32a6:	10812783          	lw	a5,264(sp)
    32aa:	0027d713          	srl	a4,a5,0x2
    32ae:	10012783          	lw	a5,256(sp)
    32b2:	17fd                	add	a5,a5,-1
    32b4:	838d                	srl	a5,a5,0x3
    32b6:	00f766b3          	or	a3,a4,a5
    32ba:	10012783          	lw	a5,256(sp)
    32be:	838d                	srl	a5,a5,0x3
    32c0:	fff7c713          	not	a4,a5
    32c4:	10f14783          	lbu	a5,271(sp)
    32c8:	8f75                	and	a4,a4,a3
    32ca:	0792                	sll	a5,a5,0x4
    32cc:	11078793          	add	a5,a5,272
    32d0:	978a                	add	a5,a5,sp
    32d2:	eee7aa23          	sw	a4,-268(a5)
        pmp_entry[index].pmp_cfg.val = PMP_CFG(READ_EN, WRITE_EN, EXECUTE_EN, ADDR_MATCH_NAPOT, REG_UNLOCK);
    32d6:	10f14783          	lbu	a5,271(sp)
    32da:	0792                	sll	a5,a5,0x4
    32dc:	11078793          	add	a5,a5,272
    32e0:	978a                	add	a5,a5,sp
    32e2:	477d                	li	a4,31
    32e4:	eee78823          	sb	a4,-272(a5)
        pmp_entry[index].pma_addr = PMA_NAPOT_ADDR(start_addr, length);
    32e8:	10812783          	lw	a5,264(sp)
    32ec:	0027d713          	srl	a4,a5,0x2
    32f0:	10012783          	lw	a5,256(sp)
    32f4:	17fd                	add	a5,a5,-1
    32f6:	838d                	srl	a5,a5,0x3
    32f8:	00f766b3          	or	a3,a4,a5
    32fc:	10012783          	lw	a5,256(sp)
    3300:	838d                	srl	a5,a5,0x3
    3302:	fff7c713          	not	a4,a5
    3306:	10f14783          	lbu	a5,271(sp)
    330a:	8f75                	and	a4,a4,a3
    330c:	0792                	sll	a5,a5,0x4
    330e:	11078793          	add	a5,a5,272
    3312:	978a                	add	a5,a5,sp
    3314:	eee7ae23          	sw	a4,-260(a5)
        pmp_entry[index].pma_cfg.val = PMA_CFG(ADDR_MATCH_NAPOT, MEM_TYPE_MEM_NON_CACHE_BUF, AMO_EN);
    3318:	10f14783          	lbu	a5,271(sp)
    331c:	0792                	sll	a5,a5,0x4
    331e:	11078793          	add	a5,a5,272
    3322:	978a                	add	a5,a5,sp
    3324:	473d                	li	a4,15
    3326:	eee78c23          	sb	a4,-264(a5)
        index++;
    332a:	10f14783          	lbu	a5,271(sp)
    332e:	0785                	add	a5,a5,1
    3330:	10f107a3          	sb	a5,271(sp)
    }

    /* Init share memory */
    extern uint32_t __share_mem_start__[];
    extern uint32_t __share_mem_end__[];
    start_addr = (uint32_t)__share_mem_start__;
    3334:	0117c7b7          	lui	a5,0x117c
    3338:	00078793          	mv	a5,a5
    333c:	10f12423          	sw	a5,264(sp)
    end_addr = (uint32_t)__share_mem_end__;
    3340:	011807b7          	lui	a5,0x1180
    3344:	00078793          	mv	a5,a5
    3348:	10f12223          	sw	a5,260(sp)
    length = end_addr - start_addr;
    334c:	10412703          	lw	a4,260(sp)
    3350:	10812783          	lw	a5,264(sp)
    3354:	40f707b3          	sub	a5,a4,a5
    3358:	10f12023          	sw	a5,256(sp)
    if (length > 0) {
    335c:	10012783          	lw	a5,256(sp)
    3360:	c3f5                	beqz	a5,3444 <board_init_pmp+0x22a>
        /* Ensure the address and the length are power of 2 aligned */
        assert((length & (length - 1U)) == 0U);
    3362:	10012783          	lw	a5,256(sp)
    3366:	fff78713          	add	a4,a5,-1 # 117ffff <g_shared_memory2+0x3beb>
    336a:	10012783          	lw	a5,256(sp)
    336e:	8ff9                	and	a5,a5,a4
    3370:	cf91                	beqz	a5,338c <board_init_pmp+0x172>
    3372:	67a9                	lui	a5,0xa
    3374:	9dc78693          	add	a3,a5,-1572 # 99dc <_lseek+0x470>
    3378:	67a9                	lui	a5,0xa
    337a:	c1c78613          	add	a2,a5,-996 # 9c1c <__func__.0>
    337e:	27500593          	li	a1,629
    3382:	67a9                	lui	a5,0xa
    3384:	9fc78513          	add	a0,a5,-1540 # 99fc <_lseek+0x490>
    3388:	26c010ef          	jal	45f4 <__assert_func>
        assert((start_addr & (length - 1U)) == 0U);
    338c:	10012783          	lw	a5,256(sp)
    3390:	fff78713          	add	a4,a5,-1
    3394:	10812783          	lw	a5,264(sp)
    3398:	8ff9                	and	a5,a5,a4
    339a:	cf91                	beqz	a5,33b6 <board_init_pmp+0x19c>
    339c:	67a9                	lui	a5,0xa
    339e:	a3c78693          	add	a3,a5,-1476 # 9a3c <_lseek+0x4d0>
    33a2:	67a9                	lui	a5,0xa
    33a4:	c1c78613          	add	a2,a5,-996 # 9c1c <__func__.0>
    33a8:	27600593          	li	a1,630
    33ac:	67a9                	lui	a5,0xa
    33ae:	9fc78513          	add	a0,a5,-1540 # 99fc <_lseek+0x490>
    33b2:	242010ef          	jal	45f4 <__assert_func>
        pmp_entry[index].pmp_addr = PMP_NAPOT_ADDR(start_addr, length);
    33b6:	10812783          	lw	a5,264(sp)
    33ba:	0027d713          	srl	a4,a5,0x2
    33be:	10012783          	lw	a5,256(sp)
    33c2:	17fd                	add	a5,a5,-1
    33c4:	838d                	srl	a5,a5,0x3
    33c6:	00f766b3          	or	a3,a4,a5
    33ca:	10012783          	lw	a5,256(sp)
    33ce:	838d                	srl	a5,a5,0x3
    33d0:	fff7c713          	not	a4,a5
    33d4:	10f14783          	lbu	a5,271(sp)
    33d8:	8f75                	and	a4,a4,a3
    33da:	0792                	sll	a5,a5,0x4
    33dc:	11078793          	add	a5,a5,272
    33e0:	978a                	add	a5,a5,sp
    33e2:	eee7aa23          	sw	a4,-268(a5)
        pmp_entry[index].pmp_cfg.val = PMP_CFG(READ_EN, WRITE_EN, EXECUTE_EN, ADDR_MATCH_NAPOT, REG_UNLOCK);
    33e6:	10f14783          	lbu	a5,271(sp)
    33ea:	0792                	sll	a5,a5,0x4
    33ec:	11078793          	add	a5,a5,272
    33f0:	978a                	add	a5,a5,sp
    33f2:	477d                	li	a4,31
    33f4:	eee78823          	sb	a4,-272(a5)
        pmp_entry[index].pma_addr = PMA_NAPOT_ADDR(start_addr, length);
    33f8:	10812783          	lw	a5,264(sp)
    33fc:	0027d713          	srl	a4,a5,0x2
    3400:	10012783          	lw	a5,256(sp)
    3404:	17fd                	add	a5,a5,-1
    3406:	838d                	srl	a5,a5,0x3
    3408:	00f766b3          	or	a3,a4,a5
    340c:	10012783          	lw	a5,256(sp)
    3410:	838d                	srl	a5,a5,0x3
    3412:	fff7c713          	not	a4,a5
    3416:	10f14783          	lbu	a5,271(sp)
    341a:	8f75                	and	a4,a4,a3
    341c:	0792                	sll	a5,a5,0x4
    341e:	11078793          	add	a5,a5,272
    3422:	978a                	add	a5,a5,sp
    3424:	eee7ae23          	sw	a4,-260(a5)
        pmp_entry[index].pma_cfg.val = PMA_CFG(ADDR_MATCH_NAPOT, MEM_TYPE_MEM_NON_CACHE_BUF, AMO_EN);
    3428:	10f14783          	lbu	a5,271(sp)
    342c:	0792                	sll	a5,a5,0x4
    342e:	11078793          	add	a5,a5,272
    3432:	978a                	add	a5,a5,sp
    3434:	473d                	li	a4,15
    3436:	eee78c23          	sb	a4,-264(a5)
        index++;
    343a:	10f14783          	lbu	a5,271(sp)
    343e:	0785                	add	a5,a5,1
    3440:	10f107a3          	sb	a5,271(sp)
    }

    pmp_config(&pmp_entry[0], index);
    3444:	10f14703          	lbu	a4,271(sp)
    3448:	878a                	mv	a5,sp
    344a:	85ba                	mv	a1,a4
    344c:	853e                	mv	a0,a5
    344e:	5ff000ef          	jal	424c <pmp_config>
}
    3452:	0001                	nop
    3454:	11c12083          	lw	ra,284(sp)
    3458:	6115                	add	sp,sp,288
    345a:	8082                	ret

0000345c <enable_plic_feature>:
#ifndef CONFIG_DISABLE_GLOBAL_IRQ_ON_STARTUP
#define CONFIG_DISABLE_GLOBAL_IRQ_ON_STARTUP 0
#endif

void enable_plic_feature(void)
{
    345c:	1141                	add	sp,sp,-16
    uint32_t plic_feature = 0;
    345e:	c602                	sw	zero,12(sp)
#if !defined(USE_NONVECTOR_MODE) || (USE_NONVECTOR_MODE == 0)
    /* enabled vector mode and preemptive priority interrupt */
    plic_feature |= HPM_PLIC_FEATURE_VECTORED_MODE;
    3460:	47b2                	lw	a5,12(sp)
    3462:	0027e793          	or	a5,a5,2
    3466:	c63e                	sw	a5,12(sp)
#endif
#if !defined(DISABLE_IRQ_PREEMPTIVE) || (DISABLE_IRQ_PREEMPTIVE == 0)
    /* enabled preemptive priority interrupt */
    plic_feature |= HPM_PLIC_FEATURE_PREEMPTIVE_PRIORITY_IRQ;
    3468:	47b2                	lw	a5,12(sp)
    346a:	0017e793          	or	a5,a5,1
    346e:	c63e                	sw	a5,12(sp)
    3470:	e40007b7          	lui	a5,0xe4000
    3474:	c43e                	sw	a5,8(sp)
    3476:	47b2                	lw	a5,12(sp)
    3478:	c23e                	sw	a5,4(sp)
    *(volatile uint32_t *)(base + HPM_PLIC_FEATURE_OFFSET) = feature;
    347a:	47a2                	lw	a5,8(sp)
    347c:	4712                	lw	a4,4(sp)
    347e:	c398                	sw	a4,0(a5)
}
    3480:	0001                	nop
#endif
    __plic_set_feature(HPM_PLIC_BASE, plic_feature);
}
    3482:	0001                	nop
    3484:	0141                	add	sp,sp,16
    3486:	8082                	ret

00003488 <system_init>:

__attribute__((weak)) void system_init(void)
{
    3488:	7179                	add	sp,sp,-48
    348a:	d606                	sw	ra,44(sp)
    348c:	47a1                	li	a5,8
    348e:	c83e                	sw	a5,16(sp)
    return read_clear_csr(CSR_MSTATUS, mask);
    3490:	c602                	sw	zero,12(sp)
    3492:	47c2                	lw	a5,16(sp)
    3494:	3007b7f3          	csrrc	a5,mstatus,a5
    3498:	c63e                	sw	a5,12(sp)
    349a:	47b2                	lw	a5,12(sp)
    349c:	0001                	nop
    clear_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
    349e:	6785                	lui	a5,0x1
    34a0:	80078793          	add	a5,a5,-2048 # 800 <__udivdi3>
    34a4:	3047b073          	csrc	mie,a5
}
    34a8:	0001                	nop
    disable_global_irq(CSR_MSTATUS_MIE_MASK);
    disable_irq_from_intc();
    enable_plic_feature();
    34aa:	3f4d                	jal	345c <enable_plic_feature>
    set_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
    34ac:	6785                	lui	a5,0x1
    34ae:	80078793          	add	a5,a5,-2048 # 800 <__udivdi3>
    34b2:	3047a073          	csrs	mie,a5
}
    34b6:	0001                	nop
    34b8:	47a1                	li	a5,8
    34ba:	ca3e                	sw	a5,20(sp)
    set_csr(CSR_MSTATUS, mask);
    34bc:	47d2                	lw	a5,20(sp)
    34be:	3007a073          	csrs	mstatus,a5
}
    34c2:	0001                	nop
#if !CONFIG_DISABLE_GLOBAL_IRQ_ON_STARTUP
    enable_global_irq(CSR_MSTATUS_MIE_MASK);
#endif

#ifndef CONFIG_NOT_ENALBE_ACCESS_TO_CYCLE_CSR
    uint32_t mcounteren = read_csr(CSR_MCOUNTEREN);
    34c4:	306027f3          	csrr	a5,mcounteren
    34c8:	ce3e                	sw	a5,28(sp)
    34ca:	47f2                	lw	a5,28(sp)
    34cc:	cc3e                	sw	a5,24(sp)
    write_csr(CSR_MCOUNTEREN, mcounteren | 1); /* Enable MCYCLE */
    34ce:	47e2                	lw	a5,24(sp)
    34d0:	0017e793          	or	a5,a5,1
    34d4:	30679073          	csrw	mcounteren,a5
#endif

#if defined(CONFIG_ENABLE_BPOR_RETENTION) && CONFIG_ENABLE_BPOR_RETENTION
    bpor_enable_reg_value_retention(HPM_BPOR);
#endif
}
    34d8:	0001                	nop
    34da:	50b2                	lw	ra,44(sp)
    34dc:	6145                	add	sp,sp,48
    34de:	8082                	ret

000034e0 <sysctl_resource_target_is_busy>:
    34e0:	1141                	add	sp,sp,-16
    34e2:	c62a                	sw	a0,12(sp)
    34e4:	c42e                	sw	a1,8(sp)
    34e6:	4732                	lw	a4,12(sp)
    34e8:	47a2                	lw	a5,8(sp)
    34ea:	078a                	sll	a5,a5,0x2
    34ec:	97ba                	add	a5,a5,a4
    34ee:	4398                	lw	a4,0(a5)
    34f0:	400007b7          	lui	a5,0x40000
    34f4:	8ff9                	and	a5,a5,a4
    34f6:	00f037b3          	snez	a5,a5
    34fa:	0ff7f793          	zext.b	a5,a5
    34fe:	853e                	mv	a0,a5
    3500:	0141                	add	sp,sp,16
    3502:	8082                	ret

00003504 <sysctl_enable_group_resource>:
{
    3504:	7179                	add	sp,sp,-48
    3506:	d606                	sw	ra,44(sp)
    3508:	c62a                	sw	a0,12(sp)
    350a:	87ae                	mv	a5,a1
    350c:	c232                	sw	a2,4(sp)
    350e:	8736                	mv	a4,a3
    3510:	00f105a3          	sb	a5,11(sp)
    3514:	87ba                	mv	a5,a4
    3516:	00f10523          	sb	a5,10(sp)
    if (resource < sysctl_resource_linkable_start) {
    351a:	4712                	lw	a4,4(sp)
    351c:	0ff00793          	li	a5,255
    3520:	00e7e463          	bltu	a5,a4,3528 <sysctl_enable_group_resource+0x24>
        return status_invalid_argument;
    3524:	4789                	li	a5,2
    3526:	a8c1                	j	35f6 <sysctl_enable_group_resource+0xf2>
    index = (resource - sysctl_resource_linkable_start) / 32;
    3528:	4792                	lw	a5,4(sp)
    352a:	f0078793          	add	a5,a5,-256 # 3fffff00 <__share_mem_end__+0x3ee7ff00>
    352e:	8395                	srl	a5,a5,0x5
    3530:	ce3e                	sw	a5,28(sp)
    offset = (resource - sysctl_resource_linkable_start) % 32;
    3532:	4792                	lw	a5,4(sp)
    3534:	8bfd                	and	a5,a5,31
    3536:	cc3e                	sw	a5,24(sp)
    switch (group) {
    3538:	00b14783          	lbu	a5,11(sp)
    353c:	c789                	beqz	a5,3546 <sysctl_enable_group_resource+0x42>
    353e:	4705                	li	a4,1
    3540:	04e78c63          	beq	a5,a4,3598 <sysctl_enable_group_resource+0x94>
    3544:	a05d                	j	35ea <sysctl_enable_group_resource+0xe6>
        ptr->GROUP0[index].VALUE = (ptr->GROUP0[index].VALUE & ~(1UL << offset))
    3546:	4732                	lw	a4,12(sp)
    3548:	47f2                	lw	a5,28(sp)
    354a:	08078793          	add	a5,a5,128
    354e:	0792                	sll	a5,a5,0x4
    3550:	97ba                	add	a5,a5,a4
    3552:	4398                	lw	a4,0(a5)
    3554:	47e2                	lw	a5,24(sp)
    3556:	4685                	li	a3,1
    3558:	00f697b3          	sll	a5,a3,a5
    355c:	fff7c793          	not	a5,a5
    3560:	8f7d                	and	a4,a4,a5
            | (enable ? (1UL << offset) : 0);
    3562:	00a14783          	lbu	a5,10(sp)
    3566:	c791                	beqz	a5,3572 <sysctl_enable_group_resource+0x6e>
    3568:	47e2                	lw	a5,24(sp)
    356a:	4685                	li	a3,1
    356c:	00f697b3          	sll	a5,a3,a5
    3570:	a011                	j	3574 <sysctl_enable_group_resource+0x70>
    3572:	4781                	li	a5,0
    3574:	8f5d                	or	a4,a4,a5
        ptr->GROUP0[index].VALUE = (ptr->GROUP0[index].VALUE & ~(1UL << offset))
    3576:	46b2                	lw	a3,12(sp)
    3578:	47f2                	lw	a5,28(sp)
    357a:	08078793          	add	a5,a5,128
    357e:	0792                	sll	a5,a5,0x4
    3580:	97b6                	add	a5,a5,a3
    3582:	c398                	sw	a4,0(a5)
        if (enable) {
    3584:	00a14783          	lbu	a5,10(sp)
    3588:	c3bd                	beqz	a5,35ee <sysctl_enable_group_resource+0xea>
            while (sysctl_resource_target_is_busy(ptr, resource)) {
    358a:	0001                	nop
    358c:	4592                	lw	a1,4(sp)
    358e:	4532                	lw	a0,12(sp)
    3590:	3f81                	jal	34e0 <sysctl_resource_target_is_busy>
    3592:	87aa                	mv	a5,a0
    3594:	ffe5                	bnez	a5,358c <sysctl_enable_group_resource+0x88>
        break;
    3596:	a8a1                	j	35ee <sysctl_enable_group_resource+0xea>
        ptr->GROUP1[index].VALUE = (ptr->GROUP1[index].VALUE & ~(1UL << offset))
    3598:	4732                	lw	a4,12(sp)
    359a:	47f2                	lw	a5,28(sp)
    359c:	08478793          	add	a5,a5,132
    35a0:	0792                	sll	a5,a5,0x4
    35a2:	97ba                	add	a5,a5,a4
    35a4:	4398                	lw	a4,0(a5)
    35a6:	47e2                	lw	a5,24(sp)
    35a8:	4685                	li	a3,1
    35aa:	00f697b3          	sll	a5,a3,a5
    35ae:	fff7c793          	not	a5,a5
    35b2:	8f7d                	and	a4,a4,a5
            | (enable ? (1UL << offset) : 0);
    35b4:	00a14783          	lbu	a5,10(sp)
    35b8:	c791                	beqz	a5,35c4 <sysctl_enable_group_resource+0xc0>
    35ba:	47e2                	lw	a5,24(sp)
    35bc:	4685                	li	a3,1
    35be:	00f697b3          	sll	a5,a3,a5
    35c2:	a011                	j	35c6 <sysctl_enable_group_resource+0xc2>
    35c4:	4781                	li	a5,0
    35c6:	8f5d                	or	a4,a4,a5
        ptr->GROUP1[index].VALUE = (ptr->GROUP1[index].VALUE & ~(1UL << offset))
    35c8:	46b2                	lw	a3,12(sp)
    35ca:	47f2                	lw	a5,28(sp)
    35cc:	08478793          	add	a5,a5,132
    35d0:	0792                	sll	a5,a5,0x4
    35d2:	97b6                	add	a5,a5,a3
    35d4:	c398                	sw	a4,0(a5)
        if (enable) {
    35d6:	00a14783          	lbu	a5,10(sp)
    35da:	cf81                	beqz	a5,35f2 <sysctl_enable_group_resource+0xee>
            while (sysctl_resource_target_is_busy(ptr, resource)) {
    35dc:	0001                	nop
    35de:	4592                	lw	a1,4(sp)
    35e0:	4532                	lw	a0,12(sp)
    35e2:	3dfd                	jal	34e0 <sysctl_resource_target_is_busy>
    35e4:	87aa                	mv	a5,a0
    35e6:	ffe5                	bnez	a5,35de <sysctl_enable_group_resource+0xda>
        break;
    35e8:	a029                	j	35f2 <sysctl_enable_group_resource+0xee>
        return status_invalid_argument;
    35ea:	4789                	li	a5,2
    35ec:	a029                	j	35f6 <sysctl_enable_group_resource+0xf2>
        break;
    35ee:	0001                	nop
    35f0:	a011                	j	35f4 <sysctl_enable_group_resource+0xf0>
        break;
    35f2:	0001                	nop
    return status_success;
    35f4:	4781                	li	a5,0
}
    35f6:	853e                	mv	a0,a5
    35f8:	50b2                	lw	ra,44(sp)
    35fa:	6145                	add	sp,sp,48
    35fc:	8082                	ret

000035fe <pllctl_get_div>:
 * @param [in] pll Index of the PLL to query
 * @param [in] div_index Divider index (0: DIV0, 1: DIV1)
 * @return Current divider value (1-based) or error status
 */
static inline hpm_stat_t pllctl_get_div(PLLCTL_Type *ptr, uint8_t pll, uint8_t div_index)
{
    35fe:	1141                	add	sp,sp,-16
    3600:	c62a                	sw	a0,12(sp)
    3602:	87ae                	mv	a5,a1
    3604:	8732                	mv	a4,a2
    3606:	00f105a3          	sb	a5,11(sp)
    360a:	87ba                	mv	a5,a4
    360c:	00f10523          	sb	a5,10(sp)
    if ((pll > (PLLCTL_SOC_PLL_MAX_COUNT - 1))
    3610:	00b14703          	lbu	a4,11(sp)
    3614:	4791                	li	a5,4
    3616:	00e7ec63          	bltu	a5,a4,362e <pllctl_get_div+0x30>
            || !(PLLCTL_SOC_PLL_HAS_DIV0(pll))) {
    361a:	00b14703          	lbu	a4,11(sp)
    361e:	4785                	li	a5,1
    3620:	00f70963          	beq	a4,a5,3632 <pllctl_get_div+0x34>
    3624:	00b14703          	lbu	a4,11(sp)
    3628:	4789                	li	a5,2
    362a:	00f70463          	beq	a4,a5,3632 <pllctl_get_div+0x34>
        return status_invalid_argument;
    362e:	4789                	li	a5,2
    3630:	a80d                	j	3662 <pllctl_get_div+0x64>
    }
    if (div_index) {
    3632:	00a14783          	lbu	a5,10(sp)
    3636:	cf81                	beqz	a5,364e <pllctl_get_div+0x50>
        return PLLCTL_PLL_DIV0_DIV_GET(ptr->PLL[pll].DIV1) + 1;
    3638:	00b14783          	lbu	a5,11(sp)
    363c:	4732                	lw	a4,12(sp)
    363e:	079e                	sll	a5,a5,0x7
    3640:	97ba                	add	a5,a5,a4
    3642:	0c47a783          	lw	a5,196(a5)
    3646:	0ff7f793          	zext.b	a5,a5
    364a:	0785                	add	a5,a5,1
    364c:	a819                	j	3662 <pllctl_get_div+0x64>
    } else {
        return PLLCTL_PLL_DIV0_DIV_GET(ptr->PLL[pll].DIV0) + 1;
    364e:	00b14783          	lbu	a5,11(sp)
    3652:	4732                	lw	a4,12(sp)
    3654:	079e                	sll	a5,a5,0x7
    3656:	97ba                	add	a5,a5,a4
    3658:	0c07a783          	lw	a5,192(a5)
    365c:	0ff7f793          	zext.b	a5,a5
    3660:	0785                	add	a5,a5,1
    }
}
    3662:	853e                	mv	a0,a5
    3664:	0141                	add	sp,sp,16
    3666:	8082                	ret

00003668 <clock_get_frequency>:

/***********************************************************************************************************************
 * Codes
 **********************************************************************************************************************/
uint32_t clock_get_frequency(clock_name_t clock_name)
{
    3668:	7179                	add	sp,sp,-48
    366a:	d606                	sw	ra,44(sp)
    366c:	c62a                	sw	a0,12(sp)
    uint32_t clk_freq = 0UL;
    366e:	ce02                	sw	zero,28(sp)
    uint32_t clk_src_type = GET_CLK_SRC_GROUP_FROM_NAME(clock_name);
    3670:	47b2                	lw	a5,12(sp)
    3672:	83a1                	srl	a5,a5,0x8
    3674:	0ff7f793          	zext.b	a5,a5
    3678:	cc3e                	sw	a5,24(sp)
    uint32_t node_or_instance = GET_CLK_NODE_FROM_NAME(clock_name);
    367a:	47b2                	lw	a5,12(sp)
    367c:	0ff7f793          	zext.b	a5,a5
    3680:	ca3e                	sw	a5,20(sp)
    switch (clk_src_type) {
    3682:	4762                	lw	a4,24(sp)
    3684:	47b1                	li	a5,12
    3686:	08e7e263          	bltu	a5,a4,370a <clock_get_frequency+0xa2>
    368a:	47e2                	lw	a5,24(sp)
    368c:	00279713          	sll	a4,a5,0x2
    3690:	67a9                	lui	a5,0xa
    3692:	c5c78793          	add	a5,a5,-932 # 9c5c <s_wdgs+0x10>
    3696:	97ba                	add	a5,a5,a4
    3698:	439c                	lw	a5,0(a5)
    369a:	8782                	jr	a5
    case CLK_SRC_GROUP_COMMON:
        clk_freq = get_frequency_for_ip_in_common_group((clock_node_t) node_or_instance);
    369c:	4552                	lw	a0,20(sp)
    369e:	22b5                	jal	380a <get_frequency_for_ip_in_common_group>
    36a0:	ce2a                	sw	a0,28(sp)
        break;
    36a2:	a0b5                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_ADC:
        clk_freq = get_frequency_for_i2s_or_adc(CLK_SRC_GROUP_ADC, node_or_instance);
    36a4:	45d2                	lw	a1,20(sp)
    36a6:	4505                	li	a0,1
    36a8:	22d9                	jal	386e <get_frequency_for_i2s_or_adc>
    36aa:	ce2a                	sw	a0,28(sp)
        break;
    36ac:	a08d                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_I2S:
        clk_freq = get_frequency_for_i2s_or_adc(CLK_SRC_GROUP_I2S, node_or_instance);
    36ae:	45d2                	lw	a1,20(sp)
    36b0:	4509                	li	a0,2
    36b2:	2a75                	jal	386e <get_frequency_for_i2s_or_adc>
    36b4:	ce2a                	sw	a0,28(sp)
        break;
    36b6:	a8a1                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_WDG:
        clk_freq = get_frequency_for_wdg(node_or_instance);
    36b8:	4552                	lw	a0,20(sp)
    36ba:	2ca5                	jal	3932 <get_frequency_for_wdg>
    36bc:	ce2a                	sw	a0,28(sp)
        break;
    36be:	a881                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_PWDG:
        clk_freq = get_frequency_for_pwdg();
    36c0:	244d                	jal	3962 <get_frequency_for_pwdg>
    36c2:	ce2a                	sw	a0,28(sp)
        break;
    36c4:	a0a9                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_PMIC:
        clk_freq = FREQ_PRESET1_OSC0_CLK0;
    36c6:	016e37b7          	lui	a5,0x16e3
    36ca:	60078793          	add	a5,a5,1536 # 16e3600 <__share_mem_end__+0x563600>
    36ce:	ce3e                	sw	a5,28(sp)
        break;
    36d0:	a83d                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_AHB:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_ahb0);
    36d2:	451d                	li	a0,7
    36d4:	2a1d                	jal	380a <get_frequency_for_ip_in_common_group>
    36d6:	ce2a                	sw	a0,28(sp)
        break;
    36d8:	a81d                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_AXI0:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi0);
    36da:	4511                	li	a0,4
    36dc:	223d                	jal	380a <get_frequency_for_ip_in_common_group>
    36de:	ce2a                	sw	a0,28(sp)
        break;
    36e0:	a03d                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_AXI1:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi1);
    36e2:	4515                	li	a0,5
    36e4:	221d                	jal	380a <get_frequency_for_ip_in_common_group>
    36e6:	ce2a                	sw	a0,28(sp)
        break;
    36e8:	a01d                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_AXI2:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi2);
    36ea:	4519                	li	a0,6
    36ec:	2a39                	jal	380a <get_frequency_for_ip_in_common_group>
    36ee:	ce2a                	sw	a0,28(sp)
        break;
    36f0:	a839                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_CPU0:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_cpu0);
    36f2:	4501                	li	a0,0
    36f4:	2a19                	jal	380a <get_frequency_for_ip_in_common_group>
    36f6:	ce2a                	sw	a0,28(sp)
        break;
    36f8:	a819                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_CPU1:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_cpu1);
    36fa:	4509                	li	a0,2
    36fc:	2239                	jal	380a <get_frequency_for_ip_in_common_group>
    36fe:	ce2a                	sw	a0,28(sp)
        break;
    3700:	a039                	j	370e <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_SRC:
        clk_freq = get_frequency_for_source((clock_source_t) node_or_instance);
    3702:	4552                	lw	a0,20(sp)
    3704:	2811                	jal	3718 <get_frequency_for_source>
    3706:	ce2a                	sw	a0,28(sp)
        break;
    3708:	a019                	j	370e <clock_get_frequency+0xa6>
    default:
        clk_freq = 0UL;
    370a:	ce02                	sw	zero,28(sp)
        break;
    370c:	0001                	nop
    }
    return clk_freq;
    370e:	47f2                	lw	a5,28(sp)
}
    3710:	853e                	mv	a0,a5
    3712:	50b2                	lw	ra,44(sp)
    3714:	6145                	add	sp,sp,48
    3716:	8082                	ret

00003718 <get_frequency_for_source>:

uint32_t get_frequency_for_source(clock_source_t source)
{
    3718:	7179                	add	sp,sp,-48
    371a:	d606                	sw	ra,44(sp)
    371c:	c62a                	sw	a0,12(sp)
    uint32_t clk_freq = 0UL;
    371e:	ce02                	sw	zero,28(sp)
    uint32_t div = 1;
    3720:	4785                	li	a5,1
    3722:	cc3e                	sw	a5,24(sp)
    switch (source) {
    3724:	4732                	lw	a4,12(sp)
    3726:	479d                	li	a5,7
    3728:	0ce7ea63          	bltu	a5,a4,37fc <get_frequency_for_source+0xe4>
    372c:	47b2                	lw	a5,12(sp)
    372e:	00279713          	sll	a4,a5,0x2
    3732:	67a9                	lui	a5,0xa
    3734:	c9078793          	add	a5,a5,-880 # 9c90 <s_wdgs+0x44>
    3738:	97ba                	add	a5,a5,a4
    373a:	439c                	lw	a5,0(a5)
    373c:	8782                	jr	a5
    case clock_source_osc0_clk0:
        clk_freq = FREQ_PRESET1_OSC0_CLK0;
    373e:	016e37b7          	lui	a5,0x16e3
    3742:	60078793          	add	a5,a5,1536 # 16e3600 <__share_mem_end__+0x563600>
    3746:	ce3e                	sw	a5,28(sp)
        break;
    3748:	a865                	j	3800 <get_frequency_for_source+0xe8>
    case clock_source_pll0_clk0:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 0U);
    374a:	4581                	li	a1,0
    374c:	f4100537          	lui	a0,0xf4100
    3750:	3cb000ef          	jal	431a <pllctl_get_pll_freq_in_hz>
    3754:	ce2a                	sw	a0,28(sp)
        break;
    3756:	a06d                	j	3800 <get_frequency_for_source+0xe8>
    case clock_source_pll1_clk0:
        div = pllctl_get_div(HPM_PLLCTL, 1, 0);
    3758:	4601                	li	a2,0
    375a:	4585                	li	a1,1
    375c:	f4100537          	lui	a0,0xf4100
    3760:	3d79                	jal	35fe <pllctl_get_div>
    3762:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 1U) / div;
    3764:	4585                	li	a1,1
    3766:	f4100537          	lui	a0,0xf4100
    376a:	3b1000ef          	jal	431a <pllctl_get_pll_freq_in_hz>
    376e:	872a                	mv	a4,a0
    3770:	47e2                	lw	a5,24(sp)
    3772:	02f757b3          	divu	a5,a4,a5
    3776:	ce3e                	sw	a5,28(sp)
        break;
    3778:	a061                	j	3800 <get_frequency_for_source+0xe8>
    case clock_source_pll1_clk1:
        div = pllctl_get_div(HPM_PLLCTL, 1, 1);
    377a:	4605                	li	a2,1
    377c:	4585                	li	a1,1
    377e:	f4100537          	lui	a0,0xf4100
    3782:	3db5                	jal	35fe <pllctl_get_div>
    3784:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 1U) / div;
    3786:	4585                	li	a1,1
    3788:	f4100537          	lui	a0,0xf4100
    378c:	38f000ef          	jal	431a <pllctl_get_pll_freq_in_hz>
    3790:	872a                	mv	a4,a0
    3792:	47e2                	lw	a5,24(sp)
    3794:	02f757b3          	divu	a5,a4,a5
    3798:	ce3e                	sw	a5,28(sp)
        break;
    379a:	a09d                	j	3800 <get_frequency_for_source+0xe8>
    case clock_source_pll2_clk0:
        div = pllctl_get_div(HPM_PLLCTL, 2, 0);
    379c:	4601                	li	a2,0
    379e:	4589                	li	a1,2
    37a0:	f4100537          	lui	a0,0xf4100
    37a4:	3da9                	jal	35fe <pllctl_get_div>
    37a6:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 2U) / div;
    37a8:	4589                	li	a1,2
    37aa:	f4100537          	lui	a0,0xf4100
    37ae:	36d000ef          	jal	431a <pllctl_get_pll_freq_in_hz>
    37b2:	872a                	mv	a4,a0
    37b4:	47e2                	lw	a5,24(sp)
    37b6:	02f757b3          	divu	a5,a4,a5
    37ba:	ce3e                	sw	a5,28(sp)
        break;
    37bc:	a091                	j	3800 <get_frequency_for_source+0xe8>
    case clock_source_pll2_clk1:
        div = pllctl_get_div(HPM_PLLCTL, 2, 1);
    37be:	4605                	li	a2,1
    37c0:	4589                	li	a1,2
    37c2:	f4100537          	lui	a0,0xf4100
    37c6:	3d25                	jal	35fe <pllctl_get_div>
    37c8:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 2U) / div;
    37ca:	4589                	li	a1,2
    37cc:	f4100537          	lui	a0,0xf4100
    37d0:	34b000ef          	jal	431a <pllctl_get_pll_freq_in_hz>
    37d4:	872a                	mv	a4,a0
    37d6:	47e2                	lw	a5,24(sp)
    37d8:	02f757b3          	divu	a5,a4,a5
    37dc:	ce3e                	sw	a5,28(sp)
        break;
    37de:	a00d                	j	3800 <get_frequency_for_source+0xe8>
    case clock_source_pll3_clk0:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 3U);
    37e0:	458d                	li	a1,3
    37e2:	f4100537          	lui	a0,0xf4100
    37e6:	335000ef          	jal	431a <pllctl_get_pll_freq_in_hz>
    37ea:	ce2a                	sw	a0,28(sp)
        break;
    37ec:	a811                	j	3800 <get_frequency_for_source+0xe8>
    case clock_source_pll4_clk0:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 4U);
    37ee:	4591                	li	a1,4
    37f0:	f4100537          	lui	a0,0xf4100
    37f4:	327000ef          	jal	431a <pllctl_get_pll_freq_in_hz>
    37f8:	ce2a                	sw	a0,28(sp)
        break;
    37fa:	a019                	j	3800 <get_frequency_for_source+0xe8>
    default:
        clk_freq = 0UL;
    37fc:	ce02                	sw	zero,28(sp)
        break;
    37fe:	0001                	nop
    }

    return clk_freq;
    3800:	47f2                	lw	a5,28(sp)
}
    3802:	853e                	mv	a0,a5
    3804:	50b2                	lw	ra,44(sp)
    3806:	6145                	add	sp,sp,48
    3808:	8082                	ret

0000380a <get_frequency_for_ip_in_common_group>:

static uint32_t get_frequency_for_ip_in_common_group(clock_node_t node)
{
    380a:	7139                	add	sp,sp,-64
    380c:	de06                	sw	ra,60(sp)
    380e:	c62a                	sw	a0,12(sp)
    uint32_t clk_freq = 0UL;
    3810:	d602                	sw	zero,44(sp)
    uint32_t node_or_instance = GET_CLK_NODE_FROM_NAME(node);
    3812:	47b2                	lw	a5,12(sp)
    3814:	0ff7f793          	zext.b	a5,a5
    3818:	d43e                	sw	a5,40(sp)

    if (node_or_instance < clock_node_end) {
    381a:	5722                	lw	a4,40(sp)
    381c:	04a00793          	li	a5,74
    3820:	04e7e263          	bltu	a5,a4,3864 <get_frequency_for_ip_in_common_group+0x5a>
        uint32_t clk_node = (uint32_t) node_or_instance;
    3824:	57a2                	lw	a5,40(sp)
    3826:	d23e                	sw	a5,36(sp)

        uint32_t clk_div = 1UL + SYSCTL_CLOCK_DIV_GET(HPM_SYSCTL->CLOCK[clk_node]);
    3828:	f4000737          	lui	a4,0xf4000
    382c:	5792                	lw	a5,36(sp)
    382e:	60078793          	add	a5,a5,1536
    3832:	078a                	sll	a5,a5,0x2
    3834:	97ba                	add	a5,a5,a4
    3836:	439c                	lw	a5,0(a5)
    3838:	0ff7f793          	zext.b	a5,a5
    383c:	0785                	add	a5,a5,1
    383e:	d03e                	sw	a5,32(sp)
        clock_source_t clk_mux = (clock_source_t) SYSCTL_CLOCK_MUX_GET(HPM_SYSCTL->CLOCK[clk_node]);
    3840:	f4000737          	lui	a4,0xf4000
    3844:	5792                	lw	a5,36(sp)
    3846:	60078793          	add	a5,a5,1536
    384a:	078a                	sll	a5,a5,0x2
    384c:	97ba                	add	a5,a5,a4
    384e:	439c                	lw	a5,0(a5)
    3850:	83a1                	srl	a5,a5,0x8
    3852:	8bbd                	and	a5,a5,15
    3854:	ce3e                	sw	a5,28(sp)
        clk_freq = get_frequency_for_source(clk_mux) / clk_div;
    3856:	4572                	lw	a0,28(sp)
    3858:	35c1                	jal	3718 <get_frequency_for_source>
    385a:	872a                	mv	a4,a0
    385c:	5782                	lw	a5,32(sp)
    385e:	02f757b3          	divu	a5,a4,a5
    3862:	d63e                	sw	a5,44(sp)
    }
    return clk_freq;
    3864:	57b2                	lw	a5,44(sp)
}
    3866:	853e                	mv	a0,a5
    3868:	50f2                	lw	ra,60(sp)
    386a:	6121                	add	sp,sp,64
    386c:	8082                	ret

0000386e <get_frequency_for_i2s_or_adc>:

static uint32_t get_frequency_for_i2s_or_adc(uint32_t clk_src_type, uint32_t instance)
{
    386e:	7139                	add	sp,sp,-64
    3870:	de06                	sw	ra,60(sp)
    3872:	c62a                	sw	a0,12(sp)
    3874:	c42e                	sw	a1,8(sp)
    uint32_t clk_freq = 0UL;
    3876:	d602                	sw	zero,44(sp)
    bool is_mux_valid = false;
    3878:	020105a3          	sb	zero,43(sp)
    clock_node_t node = clock_node_end;
    387c:	04b00793          	li	a5,75
    3880:	d23e                	sw	a5,36(sp)
    if (clk_src_type == CLK_SRC_GROUP_ADC) {
    3882:	4732                	lw	a4,12(sp)
    3884:	4785                	li	a5,1
    3886:	04f71363          	bne	a4,a5,38cc <get_frequency_for_i2s_or_adc+0x5e>
        uint32_t adc_index = instance;
    388a:	47a2                	lw	a5,8(sp)
    388c:	cc3e                	sw	a5,24(sp)
        if (adc_index < ADC_INSTANCE_NUM) {
    388e:	4762                	lw	a4,24(sp)
    3890:	478d                	li	a5,3
    3892:	06e7ed63          	bltu	a5,a4,390c <get_frequency_for_i2s_or_adc+0x9e>
            uint32_t mux_in_reg = SYSCTL_ADCCLK_MUX_GET(HPM_SYSCTL->ADCCLK[adc_index]);
    3896:	f4000737          	lui	a4,0xf4000
    389a:	47e2                	lw	a5,24(sp)
    389c:	70078793          	add	a5,a5,1792
    38a0:	078a                	sll	a5,a5,0x2
    38a2:	97ba                	add	a5,a5,a4
    38a4:	439c                	lw	a5,0(a5)
    38a6:	83a1                	srl	a5,a5,0x8
    38a8:	8b9d                	and	a5,a5,7
    38aa:	ca3e                	sw	a5,20(sp)
            if (mux_in_reg < ARRAY_SIZE(s_adc_clk_mux_node)) {
    38ac:	4752                	lw	a4,20(sp)
    38ae:	478d                	li	a5,3
    38b0:	04e7ee63          	bltu	a5,a4,390c <get_frequency_for_i2s_or_adc+0x9e>
                node = s_adc_clk_mux_node[mux_in_reg];
    38b4:	67a9                	lui	a5,0xa
    38b6:	c2c78713          	add	a4,a5,-980 # 9c2c <s_adc_clk_mux_node>
    38ba:	47d2                	lw	a5,20(sp)
    38bc:	078a                	sll	a5,a5,0x2
    38be:	97ba                	add	a5,a5,a4
    38c0:	439c                	lw	a5,0(a5)
    38c2:	d23e                	sw	a5,36(sp)
                is_mux_valid = true;
    38c4:	4785                	li	a5,1
    38c6:	02f105a3          	sb	a5,43(sp)
    38ca:	a089                	j	390c <get_frequency_for_i2s_or_adc+0x9e>
            }
        }
    } else {
        uint32_t i2s_index = instance;
    38cc:	47a2                	lw	a5,8(sp)
    38ce:	d03e                	sw	a5,32(sp)
        if (i2s_index < I2S_INSTANCE_NUM) {
    38d0:	5702                	lw	a4,32(sp)
    38d2:	478d                	li	a5,3
    38d4:	02e7ec63          	bltu	a5,a4,390c <get_frequency_for_i2s_or_adc+0x9e>
            uint32_t mux_in_reg = SYSCTL_I2SCLK_MUX_GET(HPM_SYSCTL->I2SCLK[i2s_index]);
    38d8:	f4000737          	lui	a4,0xf4000
    38dc:	5782                	lw	a5,32(sp)
    38de:	70478793          	add	a5,a5,1796
    38e2:	078a                	sll	a5,a5,0x2
    38e4:	97ba                	add	a5,a5,a4
    38e6:	439c                	lw	a5,0(a5)
    38e8:	83a1                	srl	a5,a5,0x8
    38ea:	8b9d                	and	a5,a5,7
    38ec:	ce3e                	sw	a5,28(sp)
            if (mux_in_reg < ARRAY_SIZE(s_i2s_clk_mux_node)) {
    38ee:	4772                	lw	a4,28(sp)
    38f0:	478d                	li	a5,3
    38f2:	00e7ed63          	bltu	a5,a4,390c <get_frequency_for_i2s_or_adc+0x9e>
                node = s_i2s_clk_mux_node[mux_in_reg];
    38f6:	67a9                	lui	a5,0xa
    38f8:	c3c78713          	add	a4,a5,-964 # 9c3c <s_i2s_clk_mux_node>
    38fc:	47f2                	lw	a5,28(sp)
    38fe:	078a                	sll	a5,a5,0x2
    3900:	97ba                	add	a5,a5,a4
    3902:	439c                	lw	a5,0(a5)
    3904:	d23e                	sw	a5,36(sp)
                is_mux_valid = true;
    3906:	4785                	li	a5,1
    3908:	02f105a3          	sb	a5,43(sp)
            }
        }
    }

    if (is_mux_valid) {
    390c:	02b14783          	lbu	a5,43(sp)
    3910:	cf81                	beqz	a5,3928 <get_frequency_for_i2s_or_adc+0xba>
        if (node == clock_node_ahb0) {
    3912:	5712                	lw	a4,36(sp)
    3914:	479d                	li	a5,7
    3916:	00f71663          	bne	a4,a5,3922 <get_frequency_for_i2s_or_adc+0xb4>
            clk_freq = get_frequency_for_ip_in_common_group(clock_node_ahb0);
    391a:	451d                	li	a0,7
    391c:	35fd                	jal	380a <get_frequency_for_ip_in_common_group>
    391e:	d62a                	sw	a0,44(sp)
    3920:	a021                	j	3928 <get_frequency_for_i2s_or_adc+0xba>
        } else {
            clk_freq = get_frequency_for_ip_in_common_group(node);
    3922:	5512                	lw	a0,36(sp)
    3924:	35dd                	jal	380a <get_frequency_for_ip_in_common_group>
    3926:	d62a                	sw	a0,44(sp)
        }
    }
    return clk_freq;
    3928:	57b2                	lw	a5,44(sp)
}
    392a:	853e                	mv	a0,a5
    392c:	50f2                	lw	ra,60(sp)
    392e:	6121                	add	sp,sp,64
    3930:	8082                	ret

00003932 <get_frequency_for_wdg>:

static uint32_t get_frequency_for_wdg(uint32_t instance)
{
    3932:	7179                	add	sp,sp,-48
    3934:	d606                	sw	ra,44(sp)
    3936:	c62a                	sw	a0,12(sp)
    uint32_t freq_in_hz;
    /* EXT clock is chosen */
    if (WDG_CTRL_CLKSEL_GET(s_wdgs[instance]->CTRL) == 0) {
    3938:	67a9                	lui	a5,0xa
    393a:	c4c78713          	add	a4,a5,-948 # 9c4c <s_wdgs>
    393e:	47b2                	lw	a5,12(sp)
    3940:	078a                	sll	a5,a5,0x2
    3942:	97ba                	add	a5,a5,a4
    3944:	439c                	lw	a5,0(a5)
    3946:	4b9c                	lw	a5,16(a5)
    3948:	8b89                	and	a5,a5,2
    394a:	e789                	bnez	a5,3954 <get_frequency_for_wdg+0x22>
        freq_in_hz = get_frequency_for_ip_in_common_group(clock_node_ahb0);
    394c:	451d                	li	a0,7
    394e:	3d75                	jal	380a <get_frequency_for_ip_in_common_group>
    3950:	ce2a                	sw	a0,28(sp)
    3952:	a019                	j	3958 <get_frequency_for_wdg+0x26>
    }
        /* PCLK is chosen */
    else {
        freq_in_hz = FREQ_32KHz;
    3954:	67a1                	lui	a5,0x8
    3956:	ce3e                	sw	a5,28(sp)
    }

    return freq_in_hz;
    3958:	47f2                	lw	a5,28(sp)
}
    395a:	853e                	mv	a0,a5
    395c:	50b2                	lw	ra,44(sp)
    395e:	6145                	add	sp,sp,48
    3960:	8082                	ret

00003962 <get_frequency_for_pwdg>:

static uint32_t get_frequency_for_pwdg(void)
{
    3962:	1141                	add	sp,sp,-16
    uint32_t freq_in_hz;
    if (WDG_CTRL_CLKSEL_GET(HPM_PWDG->CTRL) == 0) {
    3964:	f40e87b7          	lui	a5,0xf40e8
    3968:	4b9c                	lw	a5,16(a5)
    396a:	8b89                	and	a5,a5,2
    396c:	e799                	bnez	a5,397a <get_frequency_for_pwdg+0x18>
        freq_in_hz = FREQ_PRESET1_OSC0_CLK0;
    396e:	016e37b7          	lui	a5,0x16e3
    3972:	60078793          	add	a5,a5,1536 # 16e3600 <__share_mem_end__+0x563600>
    3976:	c63e                	sw	a5,12(sp)
    3978:	a019                	j	397e <get_frequency_for_pwdg+0x1c>
    } else {
        freq_in_hz = FREQ_32KHz;
    397a:	67a1                	lui	a5,0x8
    397c:	c63e                	sw	a5,12(sp)
    }

    return freq_in_hz;
    397e:	47b2                	lw	a5,12(sp)
}
    3980:	853e                	mv	a0,a5
    3982:	0141                	add	sp,sp,16
    3984:	8082                	ret

00003986 <clock_add_to_group>:
{
    switch_ip_clock(clock_name, CLOCK_OFF);
}

void clock_add_to_group(clock_name_t clock_name, uint32_t group)
{
    3986:	7179                	add	sp,sp,-48
    3988:	d606                	sw	ra,44(sp)
    398a:	c62a                	sw	a0,12(sp)
    398c:	c42e                	sw	a1,8(sp)
    uint32_t resource = GET_CLK_RESOURCE_FROM_NAME(clock_name);
    398e:	47b2                	lw	a5,12(sp)
    3990:	83c1                	srl	a5,a5,0x10
    3992:	ce3e                	sw	a5,28(sp)

    if (resource < sysctl_resource_end) {
    3994:	4772                	lw	a4,28(sp)
    3996:	15d00793          	li	a5,349
    399a:	00e7eb63          	bltu	a5,a4,39b0 <clock_add_to_group+0x2a>
        sysctl_enable_group_resource(HPM_SYSCTL, group, resource, true);
    399e:	47a2                	lw	a5,8(sp)
    39a0:	0ff7f793          	zext.b	a5,a5
    39a4:	4685                	li	a3,1
    39a6:	4672                	lw	a2,28(sp)
    39a8:	85be                	mv	a1,a5
    39aa:	f4000537          	lui	a0,0xf4000
    39ae:	3e99                	jal	3504 <sysctl_enable_group_resource>
    }
}
    39b0:	0001                	nop
    39b2:	50b2                	lw	ra,44(sp)
    39b4:	6145                	add	sp,sp,48
    39b6:	8082                	ret

000039b8 <clock_update_core_clock>:
    while (hpm_csr_get_core_cycle() < expected_ticks) {
    }
}

void clock_update_core_clock(void)
{
    39b8:	1101                	add	sp,sp,-32
    39ba:	ce06                	sw	ra,28(sp)
    uint32_t hart_id = read_csr(CSR_MHARTID);
    39bc:	f14027f3          	csrr	a5,mhartid
    39c0:	c63e                	sw	a5,12(sp)
    39c2:	47b2                	lw	a5,12(sp)
    39c4:	c43e                	sw	a5,8(sp)
    clock_name_t cpu_clk_name = (hart_id == 1U) ? clock_cpu1 : clock_cpu0;
    39c6:	4722                	lw	a4,8(sp)
    39c8:	4785                	li	a5,1
    39ca:	00f71663          	bne	a4,a5,39d6 <clock_update_core_clock+0x1e>
    39ce:	000807b7          	lui	a5,0x80
    39d2:	0789                	add	a5,a5,2 # 80002 <__fast_ram_bss_end__+0x2>
    39d4:	a011                	j	39d8 <clock_update_core_clock+0x20>
    39d6:	4781                	li	a5,0
    39d8:	c23e                	sw	a5,4(sp)
    hpm_core_clock = clock_get_frequency(cpu_clk_name);
    39da:	4512                	lw	a0,4(sp)
    39dc:	3171                	jal	3668 <clock_get_frequency>
    39de:	872a                	mv	a4,a0
    39e0:	9ce1ae23          	sw	a4,-1572(gp) # 11501dc <hpm_core_clock>
    39e4:	0001                	nop
    39e6:	40f2                	lw	ra,28(sp)
    39e8:	6105                	add	sp,sp,32
    39ea:	8082                	ret

000039ec <uart_modem_config>:
#if defined(HPM_IP_FEATURE_UART_DISABLE_DMA_TIMEOUT) && (HPM_IP_FEATURE_UART_DISABLE_DMA_TIMEOUT == 1)
                | UART_FCRR_TMOUT_RXDMA_DIS_MASK /**< disable RX timeout trigger dma */
#endif
                | UART_FCRR_TFIFORST_SET(ctrl->reset_tx_fifo)
                | UART_FCRR_RFIFORST_SET(ctrl->reset_rx_fifo)
                | UART_FCRR_FIFOE_SET(ctrl->fifo_enable);
    39ec:	1141                	add	sp,sp,-16
    39ee:	c62a                	sw	a0,12(sp)
    39f0:	c42e                	sw	a1,8(sp)
#else
    39f2:	47a2                	lw	a5,8(sp)
    39f4:	0007c783          	lbu	a5,0(a5)
    39f8:	0796                	sll	a5,a5,0x5
    39fa:	0207f713          	and	a4,a5,32
    ptr->FCR =  UART_FCR_TFIFOT_SET(ctrl->tx_fifo_level)
    39fe:	47a2                	lw	a5,8(sp)
    3a00:	0017c783          	lbu	a5,1(a5)
    3a04:	0792                	sll	a5,a5,0x4
    3a06:	8bc1                	and	a5,a5,16
    3a08:	8f5d                	or	a4,a4,a5
                | UART_FCR_RFIFOT_SET(ctrl->rx_fifo_level)
    3a0a:	47a2                	lw	a5,8(sp)
    3a0c:	0027c783          	lbu	a5,2(a5)
    3a10:	0017c793          	xor	a5,a5,1
    3a14:	0ff7f793          	zext.b	a5,a5
    3a18:	0786                	sll	a5,a5,0x1
    3a1a:	8b89                	and	a5,a5,2
    3a1c:	8f5d                	or	a4,a4,a5
#else
    3a1e:	47b2                	lw	a5,12(sp)
    3a20:	db98                	sw	a4,48(a5)
                | UART_FCR_TFIFORST_SET(ctrl->reset_tx_fifo)
    3a22:	0001                	nop
    3a24:	0141                	add	sp,sp,16
    3a26:	8082                	ret

00003a28 <uart_default_config>:
{
    3a28:	1141                	add	sp,sp,-16
    3a2a:	c62a                	sw	a0,12(sp)
    3a2c:	c42e                	sw	a1,8(sp)
    config->baudrate = 115200;
    3a2e:	47a2                	lw	a5,8(sp)
    3a30:	6771                	lui	a4,0x1c
    3a32:	20070713          	add	a4,a4,512 # 1c200 <__fast_load_addr__+0x11ca0>
    3a36:	c3d8                	sw	a4,4(a5)
    config->word_length = word_length_8_bits;
    3a38:	47a2                	lw	a5,8(sp)
    3a3a:	470d                	li	a4,3
    3a3c:	00e784a3          	sb	a4,9(a5)
    config->parity = parity_none;
    3a40:	47a2                	lw	a5,8(sp)
    3a42:	00078523          	sb	zero,10(a5)
    config->num_of_stop_bits = stop_bits_1;
    3a46:	47a2                	lw	a5,8(sp)
    3a48:	00078423          	sb	zero,8(a5)
    config->fifo_enable = true;
    3a4c:	47a2                	lw	a5,8(sp)
    3a4e:	4705                	li	a4,1
    3a50:	00e78723          	sb	a4,14(a5)
    config->rx_fifo_level = uart_rx_fifo_trg_not_empty;
    3a54:	47a2                	lw	a5,8(sp)
    3a56:	00078623          	sb	zero,12(a5)
    config->tx_fifo_level = uart_tx_fifo_trg_not_full;
    3a5a:	47a2                	lw	a5,8(sp)
    3a5c:	000785a3          	sb	zero,11(a5)
    config->dma_enable = false;
    3a60:	47a2                	lw	a5,8(sp)
    3a62:	000786a3          	sb	zero,13(a5)
    config->modem_config.auto_flow_ctrl_en = false;
    3a66:	47a2                	lw	a5,8(sp)
    3a68:	000787a3          	sb	zero,15(a5)
    config->modem_config.loop_back_en = false;
    3a6c:	47a2                	lw	a5,8(sp)
    3a6e:	00078823          	sb	zero,16(a5)
    config->modem_config.set_rts_high = false;
    3a72:	47a2                	lw	a5,8(sp)
    3a74:	000788a3          	sb	zero,17(a5)
}
    3a78:	0001                	nop
    3a7a:	0141                	add	sp,sp,16
    3a7c:	8082                	ret

00003a7e <uart_calculate_baudrate>:
{
    3a7e:	7119                	add	sp,sp,-128
    3a80:	de86                	sw	ra,124(sp)
    3a82:	dca2                	sw	s0,120(sp)
    3a84:	daa6                	sw	s1,116(sp)
    3a86:	d8ca                	sw	s2,112(sp)
    3a88:	d6ce                	sw	s3,108(sp)
    3a8a:	d4d2                	sw	s4,104(sp)
    3a8c:	d2d6                	sw	s5,100(sp)
    3a8e:	d0da                	sw	s6,96(sp)
    3a90:	cede                	sw	s7,92(sp)
    3a92:	cce2                	sw	s8,88(sp)
    3a94:	cae6                	sw	s9,84(sp)
    3a96:	c8ea                	sw	s10,80(sp)
    3a98:	c6ee                	sw	s11,76(sp)
    3a9a:	ce2a                	sw	a0,28(sp)
    3a9c:	cc2e                	sw	a1,24(sp)
    3a9e:	ca32                	sw	a2,20(sp)
    3aa0:	c836                	sw	a3,16(sp)
    if ((div_out == NULL) || (!freq) || (!baudrate)
    3aa2:	46d2                	lw	a3,20(sp)
    3aa4:	ca85                	beqz	a3,3ad4 <uart_calculate_baudrate+0x56>
    3aa6:	46f2                	lw	a3,28(sp)
    3aa8:	c695                	beqz	a3,3ad4 <uart_calculate_baudrate+0x56>
    3aaa:	46e2                	lw	a3,24(sp)
    3aac:	c685                	beqz	a3,3ad4 <uart_calculate_baudrate+0x56>
            || (baudrate < HPM_UART_MINIMUM_BAUDRATE)
    3aae:	4662                	lw	a2,24(sp)
    3ab0:	0c700693          	li	a3,199
    3ab4:	02c6f063          	bgeu	a3,a2,3ad4 <uart_calculate_baudrate+0x56>
            || (freq / HPM_UART_BAUDRATE_DIV_MIN < baudrate * HPM_UART_OSC_MIN)
    3ab8:	46e2                	lw	a3,24(sp)
    3aba:	068e                	sll	a3,a3,0x3
    3abc:	4672                	lw	a2,28(sp)
    3abe:	00d66b63          	bltu	a2,a3,3ad4 <uart_calculate_baudrate+0x56>
            || (freq / HPM_UART_BAUDRATE_DIV_MAX > (baudrate * HPM_UART_OSC_MAX))) {
    3ac2:	4672                	lw	a2,28(sp)
    3ac4:	66c1                	lui	a3,0x10
    3ac6:	16fd                	add	a3,a3,-1 # ffff <__fast_load_addr__+0x5a9f>
    3ac8:	02d65633          	divu	a2,a2,a3
    3acc:	46e2                	lw	a3,24(sp)
    3ace:	0696                	sll	a3,a3,0x5
    3ad0:	00c6f463          	bgeu	a3,a2,3ad8 <uart_calculate_baudrate+0x5a>
        return 0;
    3ad4:	4781                	li	a5,0
    3ad6:	ac21                	j	3cee <uart_calculate_baudrate+0x270>
    tmp = ((uint64_t)freq * HPM_UART_BAUDRATE_SCALE) / baudrate;
    3ad8:	46f2                	lw	a3,28(sp)
    3ada:	8736                	mv	a4,a3
    3adc:	4781                	li	a5,0
    3ade:	3e800693          	li	a3,1000
    3ae2:	02d78633          	mul	a2,a5,a3
    3ae6:	4681                	li	a3,0
    3ae8:	02d706b3          	mul	a3,a4,a3
    3aec:	9636                	add	a2,a2,a3
    3aee:	3e800693          	li	a3,1000
    3af2:	02d705b3          	mul	a1,a4,a3
    3af6:	02d738b3          	mulhu	a7,a4,a3
    3afa:	882e                	mv	a6,a1
    3afc:	011607b3          	add	a5,a2,a7
    3b00:	88be                	mv	a7,a5
    3b02:	47e2                	lw	a5,24(sp)
    3b04:	833e                	mv	t1,a5
    3b06:	4381                	li	t2,0
    3b08:	861a                	mv	a2,t1
    3b0a:	869e                	mv	a3,t2
    3b0c:	8542                	mv	a0,a6
    3b0e:	85c6                	mv	a1,a7
    3b10:	cf1fc0ef          	jal	800 <__udivdi3>
    3b14:	872a                	mv	a4,a0
    3b16:	87ae                	mv	a5,a1
    3b18:	d83a                	sw	a4,48(sp)
    3b1a:	da3e                	sw	a5,52(sp)
    for (osc = HPM_UART_OSC_MIN; osc <= UART_SOC_OVERSAMPLE_MAX; osc += 2) {
    3b1c:	47a1                	li	a5,8
    3b1e:	02f11f23          	sh	a5,62(sp)
    3b22:	aa7d                	j	3ce0 <uart_calculate_baudrate+0x262>
        delta = 0;
    3b24:	02011e23          	sh	zero,60(sp)
        div = (uint16_t)((tmp + osc * (HPM_UART_BAUDRATE_SCALE / 2)) / (osc * HPM_UART_BAUDRATE_SCALE));
    3b28:	03e15703          	lhu	a4,62(sp)
    3b2c:	1f400793          	li	a5,500
    3b30:	02f707b3          	mul	a5,a4,a5
    3b34:	843e                	mv	s0,a5
    3b36:	4481                	li	s1,0
    3b38:	5642                	lw	a2,48(sp)
    3b3a:	56d2                	lw	a3,52(sp)
    3b3c:	00c40733          	add	a4,s0,a2
    3b40:	85ba                	mv	a1,a4
    3b42:	0085b5b3          	sltu	a1,a1,s0
    3b46:	00d487b3          	add	a5,s1,a3
    3b4a:	00f586b3          	add	a3,a1,a5
    3b4e:	87b6                	mv	a5,a3
    3b50:	853a                	mv	a0,a4
    3b52:	85be                	mv	a1,a5
    3b54:	03e15703          	lhu	a4,62(sp)
    3b58:	3e800793          	li	a5,1000
    3b5c:	02f707b3          	mul	a5,a4,a5
    3b60:	8d3e                	mv	s10,a5
    3b62:	4d81                	li	s11,0
    3b64:	866a                	mv	a2,s10
    3b66:	86ee                	mv	a3,s11
    3b68:	c99fc0ef          	jal	800 <__udivdi3>
    3b6c:	872a                	mv	a4,a0
    3b6e:	87ae                	mv	a5,a1
    3b70:	02e11723          	sh	a4,46(sp)
        if (div < HPM_UART_BAUDRATE_DIV_MIN) {
    3b74:	02e15783          	lhu	a5,46(sp)
    3b78:	14078c63          	beqz	a5,3cd0 <uart_calculate_baudrate+0x252>
        if ((div * osc * HPM_UART_BAUDRATE_SCALE) > tmp) {
    3b7c:	02e15703          	lhu	a4,46(sp)
    3b80:	03e15783          	lhu	a5,62(sp)
    3b84:	02f707b3          	mul	a5,a4,a5
    3b88:	873e                	mv	a4,a5
    3b8a:	3e800793          	li	a5,1000
    3b8e:	02f707b3          	mul	a5,a4,a5
    3b92:	8b3e                	mv	s6,a5
    3b94:	4b81                	li	s7,0
    3b96:	57d2                	lw	a5,52(sp)
    3b98:	875e                	mv	a4,s7
    3b9a:	00e7ea63          	bltu	a5,a4,3bae <uart_calculate_baudrate+0x130>
    3b9e:	57d2                	lw	a5,52(sp)
    3ba0:	875e                	mv	a4,s7
    3ba2:	04e79b63          	bne	a5,a4,3bf8 <uart_calculate_baudrate+0x17a>
    3ba6:	57c2                	lw	a5,48(sp)
    3ba8:	875a                	mv	a4,s6
    3baa:	04e7f763          	bgeu	a5,a4,3bf8 <uart_calculate_baudrate+0x17a>
            delta = (uint16_t)(((div * osc * HPM_UART_BAUDRATE_SCALE) - tmp) / HPM_UART_BAUDRATE_SCALE);
    3bae:	02e15703          	lhu	a4,46(sp)
    3bb2:	03e15783          	lhu	a5,62(sp)
    3bb6:	02f707b3          	mul	a5,a4,a5
    3bba:	873e                	mv	a4,a5
    3bbc:	3e800793          	li	a5,1000
    3bc0:	02f707b3          	mul	a5,a4,a5
    3bc4:	893e                	mv	s2,a5
    3bc6:	4981                	li	s3,0
    3bc8:	5642                	lw	a2,48(sp)
    3bca:	56d2                	lw	a3,52(sp)
    3bcc:	40c90733          	sub	a4,s2,a2
    3bd0:	85ba                	mv	a1,a4
    3bd2:	00b935b3          	sltu	a1,s2,a1
    3bd6:	40d987b3          	sub	a5,s3,a3
    3bda:	40b786b3          	sub	a3,a5,a1
    3bde:	87b6                	mv	a5,a3
    3be0:	3e800613          	li	a2,1000
    3be4:	4681                	li	a3,0
    3be6:	853a                	mv	a0,a4
    3be8:	85be                	mv	a1,a5
    3bea:	c17fc0ef          	jal	800 <__udivdi3>
    3bee:	872a                	mv	a4,a0
    3bf0:	87ae                	mv	a5,a1
    3bf2:	02e11e23          	sh	a4,60(sp)
    3bf6:	a8a5                	j	3c6e <uart_calculate_baudrate+0x1f0>
        } else if (div * osc < tmp) {
    3bf8:	02e15703          	lhu	a4,46(sp)
    3bfc:	03e15783          	lhu	a5,62(sp)
    3c00:	02f707b3          	mul	a5,a4,a5
    3c04:	8c3e                	mv	s8,a5
    3c06:	87fd                	sra	a5,a5,0x1f
    3c08:	8cbe                	mv	s9,a5
    3c0a:	57d2                	lw	a5,52(sp)
    3c0c:	8766                	mv	a4,s9
    3c0e:	00f76a63          	bltu	a4,a5,3c22 <uart_calculate_baudrate+0x1a4>
    3c12:	57d2                	lw	a5,52(sp)
    3c14:	8766                	mv	a4,s9
    3c16:	04e79c63          	bne	a5,a4,3c6e <uart_calculate_baudrate+0x1f0>
    3c1a:	57c2                	lw	a5,48(sp)
    3c1c:	8762                	mv	a4,s8
    3c1e:	04f77863          	bgeu	a4,a5,3c6e <uart_calculate_baudrate+0x1f0>
            delta = (uint16_t)((tmp - (div * osc * HPM_UART_BAUDRATE_SCALE)) / HPM_UART_BAUDRATE_SCALE);
    3c22:	02e15703          	lhu	a4,46(sp)
    3c26:	03e15783          	lhu	a5,62(sp)
    3c2a:	02f707b3          	mul	a5,a4,a5
    3c2e:	873e                	mv	a4,a5
    3c30:	3e800793          	li	a5,1000
    3c34:	02f707b3          	mul	a5,a4,a5
    3c38:	8a3e                	mv	s4,a5
    3c3a:	4a81                	li	s5,0
    3c3c:	5742                	lw	a4,48(sp)
    3c3e:	57d2                	lw	a5,52(sp)
    3c40:	41470633          	sub	a2,a4,s4
    3c44:	85b2                	mv	a1,a2
    3c46:	00b735b3          	sltu	a1,a4,a1
    3c4a:	415786b3          	sub	a3,a5,s5
    3c4e:	40b687b3          	sub	a5,a3,a1
    3c52:	86be                	mv	a3,a5
    3c54:	8732                	mv	a4,a2
    3c56:	87b6                	mv	a5,a3
    3c58:	3e800613          	li	a2,1000
    3c5c:	4681                	li	a3,0
    3c5e:	853a                	mv	a0,a4
    3c60:	85be                	mv	a1,a5
    3c62:	b9ffc0ef          	jal	800 <__udivdi3>
    3c66:	872a                	mv	a4,a0
    3c68:	87ae                	mv	a5,a1
    3c6a:	02e11e23          	sh	a4,60(sp)
        if (delta && (((delta * 100 * HPM_UART_BAUDRATE_SCALE) / tmp) > HPM_UART_BAUDRATE_TOLERANCE)) {
    3c6e:	03c15783          	lhu	a5,60(sp)
    3c72:	cb8d                	beqz	a5,3ca4 <uart_calculate_baudrate+0x226>
    3c74:	03c15703          	lhu	a4,60(sp)
    3c78:	67e1                	lui	a5,0x18
    3c7a:	6a078793          	add	a5,a5,1696 # 186a0 <__fast_load_addr__+0xe140>
    3c7e:	02f707b3          	mul	a5,a4,a5
    3c82:	c43e                	sw	a5,8(sp)
    3c84:	c602                	sw	zero,12(sp)
    3c86:	5642                	lw	a2,48(sp)
    3c88:	56d2                	lw	a3,52(sp)
    3c8a:	4522                	lw	a0,8(sp)
    3c8c:	45b2                	lw	a1,12(sp)
    3c8e:	b73fc0ef          	jal	800 <__udivdi3>
    3c92:	872a                	mv	a4,a0
    3c94:	87ae                	mv	a5,a1
    3c96:	86be                	mv	a3,a5
    3c98:	ee95                	bnez	a3,3cd4 <uart_calculate_baudrate+0x256>
    3c9a:	86be                	mv	a3,a5
    3c9c:	e681                	bnez	a3,3ca4 <uart_calculate_baudrate+0x226>
    3c9e:	478d                	li	a5,3
    3ca0:	02e7ea63          	bltu	a5,a4,3cd4 <uart_calculate_baudrate+0x256>
            *div_out = div;
    3ca4:	47d2                	lw	a5,20(sp)
    3ca6:	02e15703          	lhu	a4,46(sp)
    3caa:	00e79023          	sh	a4,0(a5)
            *osc_out = (osc == HPM_UART_OSC_MAX) ? 0 : osc; /* osc == 0 in bitfield, oversample rate is 32 */
    3cae:	03e15703          	lhu	a4,62(sp)
    3cb2:	02000793          	li	a5,32
    3cb6:	00f70763          	beq	a4,a5,3cc4 <uart_calculate_baudrate+0x246>
    3cba:	03e15783          	lhu	a5,62(sp)
    3cbe:	0ff7f793          	zext.b	a5,a5
    3cc2:	a011                	j	3cc6 <uart_calculate_baudrate+0x248>
    3cc4:	4781                	li	a5,0
    3cc6:	4742                	lw	a4,16(sp)
    3cc8:	00f70023          	sb	a5,0(a4)
            return true;
    3ccc:	4785                	li	a5,1
    3cce:	a005                	j	3cee <uart_calculate_baudrate+0x270>
            continue;
    3cd0:	0001                	nop
    3cd2:	a011                	j	3cd6 <uart_calculate_baudrate+0x258>
            continue;
    3cd4:	0001                	nop
    for (osc = HPM_UART_OSC_MIN; osc <= UART_SOC_OVERSAMPLE_MAX; osc += 2) {
    3cd6:	03e15783          	lhu	a5,62(sp)
    3cda:	0789                	add	a5,a5,2
    3cdc:	02f11f23          	sh	a5,62(sp)
    3ce0:	03e15703          	lhu	a4,62(sp)
    3ce4:	02000793          	li	a5,32
    3ce8:	e2e7fee3          	bgeu	a5,a4,3b24 <uart_calculate_baudrate+0xa6>
    return false;
    3cec:	4781                	li	a5,0
}
    3cee:	853e                	mv	a0,a5
    3cf0:	50f6                	lw	ra,124(sp)
    3cf2:	5466                	lw	s0,120(sp)
    3cf4:	54d6                	lw	s1,116(sp)
    3cf6:	5946                	lw	s2,112(sp)
    3cf8:	59b6                	lw	s3,108(sp)
    3cfa:	5a26                	lw	s4,104(sp)
    3cfc:	5a96                	lw	s5,100(sp)
    3cfe:	5b06                	lw	s6,96(sp)
    3d00:	4bf6                	lw	s7,92(sp)
    3d02:	4c66                	lw	s8,88(sp)
    3d04:	4cd6                	lw	s9,84(sp)
    3d06:	4d46                	lw	s10,80(sp)
    3d08:	4db6                	lw	s11,76(sp)
    3d0a:	6109                	add	sp,sp,128
    3d0c:	8082                	ret

00003d0e <uart_init>:
{
    3d0e:	7179                	add	sp,sp,-48
    3d10:	d606                	sw	ra,44(sp)
    3d12:	c62a                	sw	a0,12(sp)
    3d14:	c42e                	sw	a1,8(sp)
    ptr->IER = 0;
    3d16:	47b2                	lw	a5,12(sp)
    3d18:	0207a223          	sw	zero,36(a5)
    ptr->LCR |= UART_LCR_DLAB_MASK;
    3d1c:	47b2                	lw	a5,12(sp)
    3d1e:	57dc                	lw	a5,44(a5)
    3d20:	0807e713          	or	a4,a5,128
    3d24:	47b2                	lw	a5,12(sp)
    3d26:	d7d8                	sw	a4,44(a5)
    if (!uart_calculate_baudrate(config->src_freq_in_hz, config->baudrate, &div, &osc)) {
    3d28:	47a2                	lw	a5,8(sp)
    3d2a:	4398                	lw	a4,0(a5)
    3d2c:	47a2                	lw	a5,8(sp)
    3d2e:	43dc                	lw	a5,4(a5)
    3d30:	01b10693          	add	a3,sp,27
    3d34:	0830                	add	a2,sp,24
    3d36:	85be                	mv	a1,a5
    3d38:	853a                	mv	a0,a4
    3d3a:	3391                	jal	3a7e <uart_calculate_baudrate>
    3d3c:	87aa                	mv	a5,a0
    3d3e:	0017c793          	xor	a5,a5,1
    3d42:	0ff7f793          	zext.b	a5,a5
    3d46:	c781                	beqz	a5,3d4e <uart_init+0x40>
        return status_uart_no_suitable_baudrate_parameter_found;
    3d48:	3e900793          	li	a5,1001
    3d4c:	aa25                	j	3e84 <uart_init+0x176>
    ptr->OSCR = (ptr->OSCR & ~UART_OSCR_OSC_MASK)
    3d4e:	47b2                	lw	a5,12(sp)
    3d50:	4bdc                	lw	a5,20(a5)
    3d52:	fe07f713          	and	a4,a5,-32
        | UART_OSCR_OSC_SET(osc);
    3d56:	01b14783          	lbu	a5,27(sp)
    3d5a:	8bfd                	and	a5,a5,31
    3d5c:	8f5d                	or	a4,a4,a5
    ptr->OSCR = (ptr->OSCR & ~UART_OSCR_OSC_MASK)
    3d5e:	47b2                	lw	a5,12(sp)
    3d60:	cbd8                	sw	a4,20(a5)
    ptr->DLL = UART_DLL_DLL_SET(div >> 0);
    3d62:	01815783          	lhu	a5,24(sp)
    3d66:	0ff7f713          	zext.b	a4,a5
    3d6a:	47b2                	lw	a5,12(sp)
    3d6c:	d398                	sw	a4,32(a5)
    ptr->DLM = UART_DLM_DLM_SET(div >> 8);
    3d6e:	01815783          	lhu	a5,24(sp)
    3d72:	83a1                	srl	a5,a5,0x8
    3d74:	07c2                	sll	a5,a5,0x10
    3d76:	83c1                	srl	a5,a5,0x10
    3d78:	0ff7f713          	zext.b	a4,a5
    3d7c:	47b2                	lw	a5,12(sp)
    3d7e:	d3d8                	sw	a4,36(a5)
    tmp = ptr->LCR & (~UART_LCR_DLAB_MASK);
    3d80:	47b2                	lw	a5,12(sp)
    3d82:	57dc                	lw	a5,44(a5)
    3d84:	f7f7f793          	and	a5,a5,-129
    3d88:	ce3e                	sw	a5,28(sp)
    tmp &= ~(UART_LCR_SPS_MASK | UART_LCR_EPS_MASK | UART_LCR_PEN_MASK);
    3d8a:	47f2                	lw	a5,28(sp)
    3d8c:	fc77f793          	and	a5,a5,-57
    3d90:	ce3e                	sw	a5,28(sp)
    switch (config->parity) {
    3d92:	47a2                	lw	a5,8(sp)
    3d94:	00a7c783          	lbu	a5,10(a5)
    3d98:	4711                	li	a4,4
    3d9a:	02f76e63          	bltu	a4,a5,3dd6 <uart_init+0xc8>
    3d9e:	00279713          	sll	a4,a5,0x2
    3da2:	67a9                	lui	a5,0xa
    3da4:	cb078793          	add	a5,a5,-848 # 9cb0 <s_wdgs+0x64>
    3da8:	97ba                	add	a5,a5,a4
    3daa:	439c                	lw	a5,0(a5)
    3dac:	8782                	jr	a5
        tmp |= UART_LCR_PEN_MASK;
    3dae:	47f2                	lw	a5,28(sp)
    3db0:	0087e793          	or	a5,a5,8
    3db4:	ce3e                	sw	a5,28(sp)
        break;
    3db6:	a01d                	j	3ddc <uart_init+0xce>
        tmp |= UART_LCR_PEN_MASK | UART_LCR_EPS_MASK;
    3db8:	47f2                	lw	a5,28(sp)
    3dba:	0187e793          	or	a5,a5,24
    3dbe:	ce3e                	sw	a5,28(sp)
        break;
    3dc0:	a831                	j	3ddc <uart_init+0xce>
        tmp |= UART_LCR_PEN_MASK | UART_LCR_SPS_MASK;
    3dc2:	47f2                	lw	a5,28(sp)
    3dc4:	0287e793          	or	a5,a5,40
    3dc8:	ce3e                	sw	a5,28(sp)
        break;
    3dca:	a809                	j	3ddc <uart_init+0xce>
        tmp |= UART_LCR_EPS_MASK | UART_LCR_PEN_MASK
    3dcc:	47f2                	lw	a5,28(sp)
    3dce:	0387e793          	or	a5,a5,56
    3dd2:	ce3e                	sw	a5,28(sp)
        break;
    3dd4:	a021                	j	3ddc <uart_init+0xce>
        return status_invalid_argument;
    3dd6:	4789                	li	a5,2
    3dd8:	a075                	j	3e84 <uart_init+0x176>
        break;
    3dda:	0001                	nop
    tmp &= ~(UART_LCR_STB_MASK | UART_LCR_WLS_MASK);
    3ddc:	47f2                	lw	a5,28(sp)
    3dde:	9be1                	and	a5,a5,-8
    3de0:	ce3e                	sw	a5,28(sp)
    switch (config->num_of_stop_bits) {
    3de2:	47a2                	lw	a5,8(sp)
    3de4:	0087c783          	lbu	a5,8(a5)
    3de8:	4709                	li	a4,2
    3dea:	00e78e63          	beq	a5,a4,3e06 <uart_init+0xf8>
    3dee:	4709                	li	a4,2
    3df0:	02f74663          	blt	a4,a5,3e1c <uart_init+0x10e>
    3df4:	c795                	beqz	a5,3e20 <uart_init+0x112>
    3df6:	4705                	li	a4,1
    3df8:	02e79263          	bne	a5,a4,3e1c <uart_init+0x10e>
        tmp |= UART_LCR_STB_MASK;
    3dfc:	47f2                	lw	a5,28(sp)
    3dfe:	0047e793          	or	a5,a5,4
    3e02:	ce3e                	sw	a5,28(sp)
        break;
    3e04:	a839                	j	3e22 <uart_init+0x114>
        if (config->word_length < word_length_6_bits) {
    3e06:	47a2                	lw	a5,8(sp)
    3e08:	0097c783          	lbu	a5,9(a5)
    3e0c:	e399                	bnez	a5,3e12 <uart_init+0x104>
            return status_invalid_argument;
    3e0e:	4789                	li	a5,2
    3e10:	a895                	j	3e84 <uart_init+0x176>
        tmp |= UART_LCR_STB_MASK;
    3e12:	47f2                	lw	a5,28(sp)
    3e14:	0047e793          	or	a5,a5,4
    3e18:	ce3e                	sw	a5,28(sp)
        break;
    3e1a:	a021                	j	3e22 <uart_init+0x114>
        return status_invalid_argument;
    3e1c:	4789                	li	a5,2
    3e1e:	a09d                	j	3e84 <uart_init+0x176>
        break;
    3e20:	0001                	nop
    ptr->LCR = tmp | UART_LCR_WLS_SET(config->word_length);
    3e22:	47a2                	lw	a5,8(sp)
    3e24:	0097c783          	lbu	a5,9(a5)
    3e28:	0037f713          	and	a4,a5,3
    3e2c:	47f2                	lw	a5,28(sp)
    3e2e:	8f5d                	or	a4,a4,a5
    3e30:	47b2                	lw	a5,12(sp)
    3e32:	d7d8                	sw	a4,44(a5)
    ptr->FCR = UART_FCR_TFIFORST_MASK | UART_FCR_RFIFORST_MASK;
    3e34:	47b2                	lw	a5,12(sp)
    3e36:	4719                	li	a4,6
    3e38:	d798                	sw	a4,40(a5)
    tmp = UART_FCR_FIFOE_SET(config->fifo_enable)
    3e3a:	47a2                	lw	a5,8(sp)
    3e3c:	00e7c783          	lbu	a5,14(a5)
    3e40:	873e                	mv	a4,a5
        | UART_FCR_TFIFOT_SET(config->tx_fifo_level)
    3e42:	47a2                	lw	a5,8(sp)
    3e44:	00b7c783          	lbu	a5,11(a5)
    3e48:	0792                	sll	a5,a5,0x4
    3e4a:	0307f793          	and	a5,a5,48
    3e4e:	8f5d                	or	a4,a4,a5
        | UART_FCR_RFIFOT_SET(config->rx_fifo_level)
    3e50:	47a2                	lw	a5,8(sp)
    3e52:	00c7c783          	lbu	a5,12(a5)
    3e56:	079a                	sll	a5,a5,0x6
    3e58:	0ff7f793          	zext.b	a5,a5
    3e5c:	8f5d                	or	a4,a4,a5
        | UART_FCR_DMAE_SET(config->dma_enable);
    3e5e:	47a2                	lw	a5,8(sp)
    3e60:	00d7c783          	lbu	a5,13(a5)
    3e64:	078e                	sll	a5,a5,0x3
    3e66:	8ba1                	and	a5,a5,8
    tmp = UART_FCR_FIFOE_SET(config->fifo_enable)
    3e68:	8fd9                	or	a5,a5,a4
    3e6a:	ce3e                	sw	a5,28(sp)
    ptr->FCR = tmp;
    3e6c:	47b2                	lw	a5,12(sp)
    3e6e:	4772                	lw	a4,28(sp)
    3e70:	d798                	sw	a4,40(a5)
    ptr->GPR = tmp;
    3e72:	47b2                	lw	a5,12(sp)
    3e74:	4772                	lw	a4,28(sp)
    3e76:	dfd8                	sw	a4,60(a5)
    uart_modem_config(ptr, &config->modem_config);
    3e78:	47a2                	lw	a5,8(sp)
    3e7a:	07bd                	add	a5,a5,15
    3e7c:	85be                	mv	a1,a5
    3e7e:	4532                	lw	a0,12(sp)
    3e80:	36b5                	jal	39ec <uart_modem_config>
    return status_success;
    3e82:	4781                	li	a5,0
}
    3e84:	853e                	mv	a0,a5
    3e86:	50b2                	lw	ra,44(sp)
    3e88:	6145                	add	sp,sp,48
    3e8a:	8082                	ret

00003e8c <uart_send_byte>:
{
    3e8c:	1101                	add	sp,sp,-32
    3e8e:	c62a                	sw	a0,12(sp)
    3e90:	87ae                	mv	a5,a1
    3e92:	00f105a3          	sb	a5,11(sp)
    uint32_t retry = 0;
    3e96:	ce02                	sw	zero,28(sp)
    while (!(ptr->LSR & UART_LSR_THRE_MASK)) {
    3e98:	a811                	j	3eac <uart_send_byte+0x20>
        if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3e9a:	4772                	lw	a4,28(sp)
    3e9c:	6785                	lui	a5,0x1
    3e9e:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3ea2:	00e7eb63          	bltu	a5,a4,3eb8 <uart_send_byte+0x2c>
        retry++;
    3ea6:	47f2                	lw	a5,28(sp)
    3ea8:	0785                	add	a5,a5,1
    3eaa:	ce3e                	sw	a5,28(sp)
    while (!(ptr->LSR & UART_LSR_THRE_MASK)) {
    3eac:	47b2                	lw	a5,12(sp)
    3eae:	5bdc                	lw	a5,52(a5)
    3eb0:	0207f793          	and	a5,a5,32
    3eb4:	d3fd                	beqz	a5,3e9a <uart_send_byte+0xe>
    3eb6:	a011                	j	3eba <uart_send_byte+0x2e>
            break;
    3eb8:	0001                	nop
    if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3eba:	4772                	lw	a4,28(sp)
    3ebc:	6785                	lui	a5,0x1
    3ebe:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3ec2:	00e7f463          	bgeu	a5,a4,3eca <uart_send_byte+0x3e>
        return status_timeout;
    3ec6:	478d                	li	a5,3
    3ec8:	a031                	j	3ed4 <uart_send_byte+0x48>
    ptr->THR = UART_THR_THR_SET(c);
    3eca:	00b14703          	lbu	a4,11(sp)
    3ece:	47b2                	lw	a5,12(sp)
    3ed0:	d398                	sw	a4,32(a5)
    return status_success;
    3ed2:	4781                	li	a5,0
}
    3ed4:	853e                	mv	a0,a5
    3ed6:	6105                	add	sp,sp,32
    3ed8:	8082                	ret

00003eda <uart_flush>:
{
    3eda:	1101                	add	sp,sp,-32
    3edc:	c62a                	sw	a0,12(sp)
    uint32_t retry = 0;
    3ede:	ce02                	sw	zero,28(sp)
    while (!(ptr->LSR & UART_LSR_TEMT_MASK)) {
    3ee0:	a811                	j	3ef4 <uart_flush+0x1a>
        if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3ee2:	4772                	lw	a4,28(sp)
    3ee4:	6785                	lui	a5,0x1
    3ee6:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3eea:	00e7eb63          	bltu	a5,a4,3f00 <uart_flush+0x26>
        retry++;
    3eee:	47f2                	lw	a5,28(sp)
    3ef0:	0785                	add	a5,a5,1
    3ef2:	ce3e                	sw	a5,28(sp)
    while (!(ptr->LSR & UART_LSR_TEMT_MASK)) {
    3ef4:	47b2                	lw	a5,12(sp)
    3ef6:	5bdc                	lw	a5,52(a5)
    3ef8:	0407f793          	and	a5,a5,64
    3efc:	d3fd                	beqz	a5,3ee2 <uart_flush+0x8>
    3efe:	a011                	j	3f02 <uart_flush+0x28>
            break;
    3f00:	0001                	nop
    if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3f02:	4772                	lw	a4,28(sp)
    3f04:	6785                	lui	a5,0x1
    3f06:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3f0a:	00e7f463          	bgeu	a5,a4,3f12 <uart_flush+0x38>
        return status_timeout;
    3f0e:	478d                	li	a5,3
    3f10:	a011                	j	3f14 <uart_flush+0x3a>
    return status_success;
    3f12:	4781                	li	a5,0
}
    3f14:	853e                	mv	a0,a5
    3f16:	6105                	add	sp,sp,32
    3f18:	8082                	ret

00003f1a <uart_receive_byte>:
{
    3f1a:	1101                	add	sp,sp,-32
    3f1c:	c62a                	sw	a0,12(sp)
    3f1e:	c42e                	sw	a1,8(sp)
    uint32_t retry = 0;
    3f20:	ce02                	sw	zero,28(sp)
    while (!(ptr->LSR & UART_LSR_DR_MASK)) {
    3f22:	a811                	j	3f36 <uart_receive_byte+0x1c>
        if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3f24:	4772                	lw	a4,28(sp)
    3f26:	6785                	lui	a5,0x1
    3f28:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3f2c:	00e7ea63          	bltu	a5,a4,3f40 <uart_receive_byte+0x26>
        retry++;
    3f30:	47f2                	lw	a5,28(sp)
    3f32:	0785                	add	a5,a5,1
    3f34:	ce3e                	sw	a5,28(sp)
    while (!(ptr->LSR & UART_LSR_DR_MASK)) {
    3f36:	47b2                	lw	a5,12(sp)
    3f38:	5bdc                	lw	a5,52(a5)
    3f3a:	8b85                	and	a5,a5,1
    3f3c:	d7e5                	beqz	a5,3f24 <uart_receive_byte+0xa>
    3f3e:	a011                	j	3f42 <uart_receive_byte+0x28>
            break;
    3f40:	0001                	nop
    if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3f42:	4772                	lw	a4,28(sp)
    3f44:	6785                	lui	a5,0x1
    3f46:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3f4a:	00e7f463          	bgeu	a5,a4,3f52 <uart_receive_byte+0x38>
        return status_timeout;
    3f4e:	478d                	li	a5,3
    3f50:	a809                	j	3f62 <uart_receive_byte+0x48>
    *byte = ptr->RBR & UART_RBR_RBR_MASK;
    3f52:	47b2                	lw	a5,12(sp)
    3f54:	539c                	lw	a5,32(a5)
    3f56:	0ff7f713          	zext.b	a4,a5
    3f5a:	47a2                	lw	a5,8(sp)
    3f5c:	00e78023          	sb	a4,0(a5)
    return status_success;
    3f60:	4781                	li	a5,0
}
    3f62:	853e                	mv	a0,a5
    3f64:	6105                	add	sp,sp,32
    3f66:	8082                	ret

00003f68 <read_pmp_cfg>:

#define PMP_ENTRY_MAX 16
#define PMA_ENTRY_MAX 16

uint32_t read_pmp_cfg(uint32_t idx)
{
    3f68:	7179                	add	sp,sp,-48
    3f6a:	c62a                	sw	a0,12(sp)
    uint32_t pmp_cfg = 0;
    3f6c:	d602                	sw	zero,44(sp)
    switch (idx) {
    3f6e:	4732                	lw	a4,12(sp)
    3f70:	478d                	li	a5,3
    3f72:	04f70763          	beq	a4,a5,3fc0 <read_pmp_cfg+0x58>
    3f76:	4732                	lw	a4,12(sp)
    3f78:	478d                	li	a5,3
    3f7a:	04e7e963          	bltu	a5,a4,3fcc <read_pmp_cfg+0x64>
    3f7e:	4732                	lw	a4,12(sp)
    3f80:	4789                	li	a5,2
    3f82:	02f70963          	beq	a4,a5,3fb4 <read_pmp_cfg+0x4c>
    3f86:	4732                	lw	a4,12(sp)
    3f88:	4789                	li	a5,2
    3f8a:	04e7e163          	bltu	a5,a4,3fcc <read_pmp_cfg+0x64>
    3f8e:	47b2                	lw	a5,12(sp)
    3f90:	c791                	beqz	a5,3f9c <read_pmp_cfg+0x34>
    3f92:	4732                	lw	a4,12(sp)
    3f94:	4785                	li	a5,1
    3f96:	00f70963          	beq	a4,a5,3fa8 <read_pmp_cfg+0x40>
    case 3:
        pmp_cfg = read_csr(CSR_PMPCFG3);
        break;
    default:
        /* Do nothing */
        break;
    3f9a:	a80d                	j	3fcc <read_pmp_cfg+0x64>
        pmp_cfg = read_csr(CSR_PMPCFG0);
    3f9c:	3a0027f3          	csrr	a5,pmpcfg0
    3fa0:	ce3e                	sw	a5,28(sp)
    3fa2:	47f2                	lw	a5,28(sp)
    3fa4:	d63e                	sw	a5,44(sp)
        break;
    3fa6:	a025                	j	3fce <read_pmp_cfg+0x66>
        pmp_cfg = read_csr(CSR_PMPCFG1);
    3fa8:	3a1027f3          	csrr	a5,pmpcfg1
    3fac:	d03e                	sw	a5,32(sp)
    3fae:	5782                	lw	a5,32(sp)
    3fb0:	d63e                	sw	a5,44(sp)
        break;
    3fb2:	a831                	j	3fce <read_pmp_cfg+0x66>
        pmp_cfg = read_csr(CSR_PMPCFG2);
    3fb4:	3a2027f3          	csrr	a5,pmpcfg2
    3fb8:	d23e                	sw	a5,36(sp)
    3fba:	5792                	lw	a5,36(sp)
    3fbc:	d63e                	sw	a5,44(sp)
        break;
    3fbe:	a801                	j	3fce <read_pmp_cfg+0x66>
        pmp_cfg = read_csr(CSR_PMPCFG3);
    3fc0:	3a3027f3          	csrr	a5,pmpcfg3
    3fc4:	d43e                	sw	a5,40(sp)
    3fc6:	57a2                	lw	a5,40(sp)
    3fc8:	d63e                	sw	a5,44(sp)
        break;
    3fca:	a011                	j	3fce <read_pmp_cfg+0x66>
        break;
    3fcc:	0001                	nop
    }
    return pmp_cfg;
    3fce:	57b2                	lw	a5,44(sp)
}
    3fd0:	853e                	mv	a0,a5
    3fd2:	6145                	add	sp,sp,48
    3fd4:	8082                	ret

00003fd6 <write_pmp_cfg>:

void write_pmp_cfg(uint32_t value, uint32_t idx)
{
    3fd6:	1141                	add	sp,sp,-16
    3fd8:	c62a                	sw	a0,12(sp)
    3fda:	c42e                	sw	a1,8(sp)
    switch (idx) {
    3fdc:	4722                	lw	a4,8(sp)
    3fde:	478d                	li	a5,3
    3fe0:	04f70163          	beq	a4,a5,4022 <HEAP_SIZE+0x22>
    3fe4:	4722                	lw	a4,8(sp)
    3fe6:	478d                	li	a5,3
    3fe8:	04e7e163          	bltu	a5,a4,402a <HEAP_SIZE+0x2a>
    3fec:	4722                	lw	a4,8(sp)
    3fee:	4789                	li	a5,2
    3ff0:	02f70563          	beq	a4,a5,401a <HEAP_SIZE+0x1a>
    3ff4:	4722                	lw	a4,8(sp)
    3ff6:	4789                	li	a5,2
    3ff8:	02e7e963          	bltu	a5,a4,402a <HEAP_SIZE+0x2a>
    3ffc:	47a2                	lw	a5,8(sp)
    3ffe:	c791                	beqz	a5,400a <HEAP_SIZE+0xa>
    4000:	4722                	lw	a4,8(sp)
    4002:	4785                	li	a5,1
    4004:	00f70763          	beq	a4,a5,4012 <HEAP_SIZE+0x12>
    case 3:
        write_csr(CSR_PMPCFG3, value);
        break;
    default:
        /* Do nothing */
        break;
    4008:	a00d                	j	402a <HEAP_SIZE+0x2a>
        write_csr(CSR_PMPCFG0, value);
    400a:	47b2                	lw	a5,12(sp)
    400c:	3a079073          	csrw	pmpcfg0,a5
        break;
    4010:	a831                	j	402c <HEAP_SIZE+0x2c>
        write_csr(CSR_PMPCFG1, value);
    4012:	47b2                	lw	a5,12(sp)
    4014:	3a179073          	csrw	pmpcfg1,a5
        break;
    4018:	a811                	j	402c <HEAP_SIZE+0x2c>
        write_csr(CSR_PMPCFG2, value);
    401a:	47b2                	lw	a5,12(sp)
    401c:	3a279073          	csrw	pmpcfg2,a5
        break;
    4020:	a031                	j	402c <HEAP_SIZE+0x2c>
        write_csr(CSR_PMPCFG3, value);
    4022:	47b2                	lw	a5,12(sp)
    4024:	3a379073          	csrw	pmpcfg3,a5
        break;
    4028:	a011                	j	402c <HEAP_SIZE+0x2c>
        break;
    402a:	0001                	nop
    }
}
    402c:	0001                	nop
    402e:	0141                	add	sp,sp,16
    4030:	8082                	ret

00004032 <write_pmp_addr>:

void write_pmp_addr(uint32_t value, uint32_t idx)
{
    4032:	1141                	add	sp,sp,-16
    4034:	c62a                	sw	a0,12(sp)
    4036:	c42e                	sw	a1,8(sp)
    switch (idx) {
    4038:	4722                	lw	a4,8(sp)
    403a:	47bd                	li	a5,15
    403c:	08e7eb63          	bltu	a5,a4,40d2 <write_pmp_addr+0xa0>
    4040:	47a2                	lw	a5,8(sp)
    4042:	00279713          	sll	a4,a5,0x2
    4046:	67a9                	lui	a5,0xa
    4048:	cc478793          	add	a5,a5,-828 # 9cc4 <s_wdgs+0x78>
    404c:	97ba                	add	a5,a5,a4
    404e:	439c                	lw	a5,0(a5)
    4050:	8782                	jr	a5
    case 0:
        write_csr(CSR_PMPADDR0, value);
    4052:	47b2                	lw	a5,12(sp)
    4054:	3b079073          	csrw	pmpaddr0,a5
        break;
    4058:	a8b5                	j	40d4 <write_pmp_addr+0xa2>
    case 1:
        write_csr(CSR_PMPADDR1, value);
    405a:	47b2                	lw	a5,12(sp)
    405c:	3b179073          	csrw	pmpaddr1,a5
        break;
    4060:	a895                	j	40d4 <write_pmp_addr+0xa2>
    case 2:
        write_csr(CSR_PMPADDR2, value);
    4062:	47b2                	lw	a5,12(sp)
    4064:	3b279073          	csrw	pmpaddr2,a5
        break;
    4068:	a0b5                	j	40d4 <write_pmp_addr+0xa2>
    case 3:
        write_csr(CSR_PMPADDR3, value);
    406a:	47b2                	lw	a5,12(sp)
    406c:	3b379073          	csrw	pmpaddr3,a5
        break;
    4070:	a095                	j	40d4 <write_pmp_addr+0xa2>
    case 4:
        write_csr(CSR_PMPADDR4, value);
    4072:	47b2                	lw	a5,12(sp)
    4074:	3b479073          	csrw	pmpaddr4,a5
        break;
    4078:	a8b1                	j	40d4 <write_pmp_addr+0xa2>
    case 5:
        write_csr(CSR_PMPADDR5, value);
    407a:	47b2                	lw	a5,12(sp)
    407c:	3b579073          	csrw	pmpaddr5,a5
        break;
    4080:	a891                	j	40d4 <write_pmp_addr+0xa2>
    case 6:
        write_csr(CSR_PMPADDR6, value);
    4082:	47b2                	lw	a5,12(sp)
    4084:	3b679073          	csrw	pmpaddr6,a5
        break;
    4088:	a0b1                	j	40d4 <write_pmp_addr+0xa2>
    case 7:
        write_csr(CSR_PMPADDR7, value);
    408a:	47b2                	lw	a5,12(sp)
    408c:	3b779073          	csrw	pmpaddr7,a5
        break;
    4090:	a091                	j	40d4 <write_pmp_addr+0xa2>
    case 8:
        write_csr(CSR_PMPADDR8, value);
    4092:	47b2                	lw	a5,12(sp)
    4094:	3b879073          	csrw	pmpaddr8,a5
        break;
    4098:	a835                	j	40d4 <write_pmp_addr+0xa2>
    case 9:
        write_csr(CSR_PMPADDR9, value);
    409a:	47b2                	lw	a5,12(sp)
    409c:	3b979073          	csrw	pmpaddr9,a5
        break;
    40a0:	a815                	j	40d4 <write_pmp_addr+0xa2>
    case 10:
        write_csr(CSR_PMPADDR10, value);
    40a2:	47b2                	lw	a5,12(sp)
    40a4:	3ba79073          	csrw	pmpaddr10,a5
        break;
    40a8:	a035                	j	40d4 <write_pmp_addr+0xa2>
    case 11:
        write_csr(CSR_PMPADDR11, value);
    40aa:	47b2                	lw	a5,12(sp)
    40ac:	3bb79073          	csrw	pmpaddr11,a5
        break;
    40b0:	a015                	j	40d4 <write_pmp_addr+0xa2>
    case 12:
        write_csr(CSR_PMPADDR12, value);
    40b2:	47b2                	lw	a5,12(sp)
    40b4:	3bc79073          	csrw	pmpaddr12,a5
        break;
    40b8:	a831                	j	40d4 <write_pmp_addr+0xa2>
    case 13:
        write_csr(CSR_PMPADDR13, value);
    40ba:	47b2                	lw	a5,12(sp)
    40bc:	3bd79073          	csrw	pmpaddr13,a5
        break;
    40c0:	a811                	j	40d4 <write_pmp_addr+0xa2>
    case 14:
        write_csr(CSR_PMPADDR14, value);
    40c2:	47b2                	lw	a5,12(sp)
    40c4:	3be79073          	csrw	pmpaddr14,a5
        break;
    40c8:	a031                	j	40d4 <write_pmp_addr+0xa2>
    case 15:
        write_csr(CSR_PMPADDR15, value);
    40ca:	47b2                	lw	a5,12(sp)
    40cc:	3bf79073          	csrw	pmpaddr15,a5
        break;
    40d0:	a011                	j	40d4 <write_pmp_addr+0xa2>
    default:
        /* Do nothing */
        break;
    40d2:	0001                	nop
    }
}
    40d4:	0001                	nop
    40d6:	0141                	add	sp,sp,16
    40d8:	8082                	ret

000040da <read_pma_cfg>:
    return status_success;
}

#if (!defined(PMP_SUPPORT_PMA)) || (defined(PMP_SUPPORT_PMA) && (PMP_SUPPORT_PMA == 1))
uint32_t read_pma_cfg(uint32_t idx)
{
    40da:	7179                	add	sp,sp,-48
    40dc:	c62a                	sw	a0,12(sp)
    uint32_t pma_cfg = 0;
    40de:	d602                	sw	zero,44(sp)
    switch (idx) {
    40e0:	4732                	lw	a4,12(sp)
    40e2:	478d                	li	a5,3
    40e4:	04f70763          	beq	a4,a5,4132 <read_pma_cfg+0x58>
    40e8:	4732                	lw	a4,12(sp)
    40ea:	478d                	li	a5,3
    40ec:	04e7e963          	bltu	a5,a4,413e <read_pma_cfg+0x64>
    40f0:	4732                	lw	a4,12(sp)
    40f2:	4789                	li	a5,2
    40f4:	02f70963          	beq	a4,a5,4126 <read_pma_cfg+0x4c>
    40f8:	4732                	lw	a4,12(sp)
    40fa:	4789                	li	a5,2
    40fc:	04e7e163          	bltu	a5,a4,413e <read_pma_cfg+0x64>
    4100:	47b2                	lw	a5,12(sp)
    4102:	c791                	beqz	a5,410e <read_pma_cfg+0x34>
    4104:	4732                	lw	a4,12(sp)
    4106:	4785                	li	a5,1
    4108:	00f70963          	beq	a4,a5,411a <read_pma_cfg+0x40>
    case 3:
        pma_cfg = read_csr(CSR_PMACFG3);
        break;
    default:
        /* Do nothing */
        break;
    410c:	a80d                	j	413e <read_pma_cfg+0x64>
        pma_cfg = read_csr(CSR_PMACFG0);
    410e:	bc0027f3          	csrr	a5,0xbc0
    4112:	ce3e                	sw	a5,28(sp)
    4114:	47f2                	lw	a5,28(sp)
    4116:	d63e                	sw	a5,44(sp)
        break;
    4118:	a025                	j	4140 <read_pma_cfg+0x66>
        pma_cfg = read_csr(CSR_PMACFG1);
    411a:	bc1027f3          	csrr	a5,0xbc1
    411e:	d03e                	sw	a5,32(sp)
    4120:	5782                	lw	a5,32(sp)
    4122:	d63e                	sw	a5,44(sp)
        break;
    4124:	a831                	j	4140 <read_pma_cfg+0x66>
        pma_cfg = read_csr(CSR_PMACFG2);
    4126:	bc2027f3          	csrr	a5,0xbc2
    412a:	d23e                	sw	a5,36(sp)
    412c:	5792                	lw	a5,36(sp)
    412e:	d63e                	sw	a5,44(sp)
        break;
    4130:	a801                	j	4140 <read_pma_cfg+0x66>
        pma_cfg = read_csr(CSR_PMACFG3);
    4132:	bc3027f3          	csrr	a5,0xbc3
    4136:	d43e                	sw	a5,40(sp)
    4138:	57a2                	lw	a5,40(sp)
    413a:	d63e                	sw	a5,44(sp)
        break;
    413c:	a011                	j	4140 <read_pma_cfg+0x66>
        break;
    413e:	0001                	nop
    }
    return pma_cfg;
    4140:	57b2                	lw	a5,44(sp)
}
    4142:	853e                	mv	a0,a5
    4144:	6145                	add	sp,sp,48
    4146:	8082                	ret

00004148 <write_pma_cfg>:

void write_pma_cfg(uint32_t value, uint32_t idx)
{
    4148:	1141                	add	sp,sp,-16
    414a:	c62a                	sw	a0,12(sp)
    414c:	c42e                	sw	a1,8(sp)
    switch (idx) {
    414e:	4722                	lw	a4,8(sp)
    4150:	478d                	li	a5,3
    4152:	04f70163          	beq	a4,a5,4194 <write_pma_cfg+0x4c>
    4156:	4722                	lw	a4,8(sp)
    4158:	478d                	li	a5,3
    415a:	04e7e163          	bltu	a5,a4,419c <write_pma_cfg+0x54>
    415e:	4722                	lw	a4,8(sp)
    4160:	4789                	li	a5,2
    4162:	02f70563          	beq	a4,a5,418c <write_pma_cfg+0x44>
    4166:	4722                	lw	a4,8(sp)
    4168:	4789                	li	a5,2
    416a:	02e7e963          	bltu	a5,a4,419c <write_pma_cfg+0x54>
    416e:	47a2                	lw	a5,8(sp)
    4170:	c791                	beqz	a5,417c <write_pma_cfg+0x34>
    4172:	4722                	lw	a4,8(sp)
    4174:	4785                	li	a5,1
    4176:	00f70763          	beq	a4,a5,4184 <write_pma_cfg+0x3c>
    case 3:
        write_csr(CSR_PMACFG3, value);
        break;
    default:
        /* Do nothing */
        break;
    417a:	a00d                	j	419c <write_pma_cfg+0x54>
        write_csr(CSR_PMACFG0, value);
    417c:	47b2                	lw	a5,12(sp)
    417e:	bc079073          	csrw	0xbc0,a5
        break;
    4182:	a831                	j	419e <write_pma_cfg+0x56>
        write_csr(CSR_PMACFG1, value);
    4184:	47b2                	lw	a5,12(sp)
    4186:	bc179073          	csrw	0xbc1,a5
        break;
    418a:	a811                	j	419e <write_pma_cfg+0x56>
        write_csr(CSR_PMACFG2, value);
    418c:	47b2                	lw	a5,12(sp)
    418e:	bc279073          	csrw	0xbc2,a5
        break;
    4192:	a031                	j	419e <write_pma_cfg+0x56>
        write_csr(CSR_PMACFG3, value);
    4194:	47b2                	lw	a5,12(sp)
    4196:	bc379073          	csrw	0xbc3,a5
        break;
    419a:	a011                	j	419e <write_pma_cfg+0x56>
        break;
    419c:	0001                	nop
    }
}
    419e:	0001                	nop
    41a0:	0141                	add	sp,sp,16
    41a2:	8082                	ret

000041a4 <write_pma_addr>:
void write_pma_addr(uint32_t value, uint32_t idx)
{
    41a4:	1141                	add	sp,sp,-16
    41a6:	c62a                	sw	a0,12(sp)
    41a8:	c42e                	sw	a1,8(sp)
    switch (idx) {
    41aa:	4722                	lw	a4,8(sp)
    41ac:	47bd                	li	a5,15
    41ae:	08e7eb63          	bltu	a5,a4,4244 <write_pma_addr+0xa0>
    41b2:	47a2                	lw	a5,8(sp)
    41b4:	00279713          	sll	a4,a5,0x2
    41b8:	67a9                	lui	a5,0xa
    41ba:	d0478793          	add	a5,a5,-764 # 9d04 <s_wdgs+0xb8>
    41be:	97ba                	add	a5,a5,a4
    41c0:	439c                	lw	a5,0(a5)
    41c2:	8782                	jr	a5
    case 0:
        write_csr(CSR_PMAADDR0, value);
    41c4:	47b2                	lw	a5,12(sp)
    41c6:	bd079073          	csrw	0xbd0,a5
        break;
    41ca:	a8b5                	j	4246 <write_pma_addr+0xa2>
    case 1:
        write_csr(CSR_PMAADDR1, value);
    41cc:	47b2                	lw	a5,12(sp)
    41ce:	bd179073          	csrw	0xbd1,a5
        break;
    41d2:	a895                	j	4246 <write_pma_addr+0xa2>
    case 2:
        write_csr(CSR_PMAADDR2, value);
    41d4:	47b2                	lw	a5,12(sp)
    41d6:	bd279073          	csrw	0xbd2,a5
        break;
    41da:	a0b5                	j	4246 <write_pma_addr+0xa2>
    case 3:
        write_csr(CSR_PMAADDR3, value);
    41dc:	47b2                	lw	a5,12(sp)
    41de:	bd379073          	csrw	0xbd3,a5
        break;
    41e2:	a095                	j	4246 <write_pma_addr+0xa2>
    case 4:
        write_csr(CSR_PMAADDR4, value);
    41e4:	47b2                	lw	a5,12(sp)
    41e6:	bd479073          	csrw	0xbd4,a5
        break;
    41ea:	a8b1                	j	4246 <write_pma_addr+0xa2>
    case 5:
        write_csr(CSR_PMAADDR5, value);
    41ec:	47b2                	lw	a5,12(sp)
    41ee:	bd579073          	csrw	0xbd5,a5
        break;
    41f2:	a891                	j	4246 <write_pma_addr+0xa2>
    case 6:
        write_csr(CSR_PMAADDR6, value);
    41f4:	47b2                	lw	a5,12(sp)
    41f6:	bd679073          	csrw	0xbd6,a5
        break;
    41fa:	a0b1                	j	4246 <write_pma_addr+0xa2>
    case 7:
        write_csr(CSR_PMAADDR7, value);
    41fc:	47b2                	lw	a5,12(sp)
    41fe:	bd779073          	csrw	0xbd7,a5
        break;
    4202:	a091                	j	4246 <write_pma_addr+0xa2>
    case 8:
        write_csr(CSR_PMAADDR8, value);
    4204:	47b2                	lw	a5,12(sp)
    4206:	bd879073          	csrw	0xbd8,a5
        break;
    420a:	a835                	j	4246 <write_pma_addr+0xa2>
    case 9:
        write_csr(CSR_PMAADDR9, value);
    420c:	47b2                	lw	a5,12(sp)
    420e:	bd979073          	csrw	0xbd9,a5
        break;
    4212:	a815                	j	4246 <write_pma_addr+0xa2>
    case 10:
        write_csr(CSR_PMAADDR10, value);
    4214:	47b2                	lw	a5,12(sp)
    4216:	bda79073          	csrw	0xbda,a5
        break;
    421a:	a035                	j	4246 <write_pma_addr+0xa2>
    case 11:
        write_csr(CSR_PMAADDR11, value);
    421c:	47b2                	lw	a5,12(sp)
    421e:	bdb79073          	csrw	0xbdb,a5
        break;
    4222:	a015                	j	4246 <write_pma_addr+0xa2>
    case 12:
        write_csr(CSR_PMAADDR12, value);
    4224:	47b2                	lw	a5,12(sp)
    4226:	bdc79073          	csrw	0xbdc,a5
        break;
    422a:	a831                	j	4246 <write_pma_addr+0xa2>
    case 13:
        write_csr(CSR_PMAADDR13, value);
    422c:	47b2                	lw	a5,12(sp)
    422e:	bdd79073          	csrw	0xbdd,a5
        break;
    4232:	a811                	j	4246 <write_pma_addr+0xa2>
    case 14:
        write_csr(CSR_PMAADDR14, value);
    4234:	47b2                	lw	a5,12(sp)
    4236:	bde79073          	csrw	0xbde,a5
        break;
    423a:	a031                	j	4246 <write_pma_addr+0xa2>
    case 15:
        write_csr(CSR_PMAADDR15, value);
    423c:	47b2                	lw	a5,12(sp)
    423e:	bdf79073          	csrw	0xbdf,a5
        break;
    4242:	a011                	j	4246 <write_pma_addr+0xa2>
    default:
        /* Do nothing */
        break;
    4244:	0001                	nop
    }
}
    4246:	0001                	nop
    4248:	0141                	add	sp,sp,16
    424a:	8082                	ret

0000424c <pmp_config>:

    return status;
}

hpm_stat_t pmp_config(const pmp_entry_t *entry, uint32_t num_of_entries)
{
    424c:	7139                	add	sp,sp,-64
    424e:	de06                	sw	ra,60(sp)
    4250:	c62a                	sw	a0,12(sp)
    4252:	c42e                	sw	a1,8(sp)
    hpm_stat_t status = status_invalid_argument;
    4254:	4789                	li	a5,2
    4256:	d63e                	sw	a5,44(sp)
    do {
        HPM_BREAK_IF((entry == NULL) || (num_of_entries < 1U) || (num_of_entries > 15U));
    4258:	47b2                	lw	a5,12(sp)
    425a:	cbdd                	beqz	a5,4310 <pmp_config+0xc4>
    425c:	47a2                	lw	a5,8(sp)
    425e:	cbcd                	beqz	a5,4310 <pmp_config+0xc4>
    4260:	4722                	lw	a4,8(sp)
    4262:	47bd                	li	a5,15
    4264:	0ae7e663          	bltu	a5,a4,4310 <pmp_config+0xc4>

        for (uint32_t i = 0; i < num_of_entries; i++) {
    4268:	d402                	sw	zero,40(sp)
    426a:	a861                	j	4302 <pmp_config+0xb6>
            uint32_t idx = i / 4;
    426c:	57a2                	lw	a5,40(sp)
    426e:	8389                	srl	a5,a5,0x2
    4270:	d23e                	sw	a5,36(sp)
            uint32_t offset = (i * 8) & 0x1F;
    4272:	57a2                	lw	a5,40(sp)
    4274:	078e                	sll	a5,a5,0x3
    4276:	8be1                	and	a5,a5,24
    4278:	d03e                	sw	a5,32(sp)
            uint32_t pmp_cfg = read_pmp_cfg(idx);
    427a:	5512                	lw	a0,36(sp)
    427c:	31f5                	jal	3f68 <read_pmp_cfg>
    427e:	ce2a                	sw	a0,28(sp)
            pmp_cfg &= ~(0xFFUL << offset);
    4280:	5782                	lw	a5,32(sp)
    4282:	0ff00713          	li	a4,255
    4286:	00f717b3          	sll	a5,a4,a5
    428a:	fff7c793          	not	a5,a5
    428e:	4772                	lw	a4,28(sp)
    4290:	8ff9                	and	a5,a5,a4
    4292:	ce3e                	sw	a5,28(sp)
            pmp_cfg |= ((uint32_t)entry->pmp_cfg.val) << offset;
    4294:	47b2                	lw	a5,12(sp)
    4296:	0007c783          	lbu	a5,0(a5)
    429a:	873e                	mv	a4,a5
    429c:	5782                	lw	a5,32(sp)
    429e:	00f717b3          	sll	a5,a4,a5
    42a2:	4772                	lw	a4,28(sp)
    42a4:	8fd9                	or	a5,a5,a4
    42a6:	ce3e                	sw	a5,28(sp)
            write_pmp_addr(entry->pmp_addr, i);
    42a8:	47b2                	lw	a5,12(sp)
    42aa:	43dc                	lw	a5,4(a5)
    42ac:	55a2                	lw	a1,40(sp)
    42ae:	853e                	mv	a0,a5
    42b0:	3349                	jal	4032 <write_pmp_addr>
            write_pmp_cfg(pmp_cfg, idx);
    42b2:	5592                	lw	a1,36(sp)
    42b4:	4572                	lw	a0,28(sp)
    42b6:	3305                	jal	3fd6 <write_pmp_cfg>
#if (!defined(PMP_SUPPORT_PMA)) || (defined(PMP_SUPPORT_PMA) && (PMP_SUPPORT_PMA == 1))
            uint32_t pma_cfg = read_pma_cfg(idx);
    42b8:	5512                	lw	a0,36(sp)
    42ba:	3505                	jal	40da <read_pma_cfg>
    42bc:	cc2a                	sw	a0,24(sp)
            pma_cfg &= ~(0xFFUL << offset);
    42be:	5782                	lw	a5,32(sp)
    42c0:	0ff00713          	li	a4,255
    42c4:	00f717b3          	sll	a5,a4,a5
    42c8:	fff7c793          	not	a5,a5
    42cc:	4762                	lw	a4,24(sp)
    42ce:	8ff9                	and	a5,a5,a4
    42d0:	cc3e                	sw	a5,24(sp)
            pma_cfg |= ((uint32_t)entry->pma_cfg.val) << offset;
    42d2:	47b2                	lw	a5,12(sp)
    42d4:	0087c783          	lbu	a5,8(a5)
    42d8:	873e                	mv	a4,a5
    42da:	5782                	lw	a5,32(sp)
    42dc:	00f717b3          	sll	a5,a4,a5
    42e0:	4762                	lw	a4,24(sp)
    42e2:	8fd9                	or	a5,a5,a4
    42e4:	cc3e                	sw	a5,24(sp)
            write_pma_cfg(pma_cfg, idx);
    42e6:	5592                	lw	a1,36(sp)
    42e8:	4562                	lw	a0,24(sp)
    42ea:	3db9                	jal	4148 <write_pma_cfg>
            write_pma_addr(entry->pma_addr, i);
    42ec:	47b2                	lw	a5,12(sp)
    42ee:	47dc                	lw	a5,12(a5)
    42f0:	55a2                	lw	a1,40(sp)
    42f2:	853e                	mv	a0,a5
    42f4:	3d45                	jal	41a4 <write_pma_addr>
#endif
            ++entry;
    42f6:	47b2                	lw	a5,12(sp)
    42f8:	07c1                	add	a5,a5,16
    42fa:	c63e                	sw	a5,12(sp)
        for (uint32_t i = 0; i < num_of_entries; i++) {
    42fc:	57a2                	lw	a5,40(sp)
    42fe:	0785                	add	a5,a5,1
    4300:	d43e                	sw	a5,40(sp)
    4302:	5722                	lw	a4,40(sp)
    4304:	47a2                	lw	a5,8(sp)
    4306:	f6f763e3          	bltu	a4,a5,426c <pmp_config+0x20>
        }
        fencei();
    430a:	0000100f          	fence.i

        status = status_success;
    430e:	d602                	sw	zero,44(sp)

    } while (false);

    return status;
    4310:	57b2                	lw	a5,44(sp)
}
    4312:	853e                	mv	a0,a5
    4314:	50f2                	lw	ra,60(sp)
    4316:	6121                	add	sp,sp,64
    4318:	8082                	ret

0000431a <pllctl_get_pll_freq_in_hz>:
    }
    return status_success;
}

uint32_t pllctl_get_pll_freq_in_hz(PLLCTL_Type *ptr, uint8_t pll)
{
    431a:	715d                	add	sp,sp,-80
    431c:	c686                	sw	ra,76(sp)
    431e:	c4a2                	sw	s0,72(sp)
    4320:	c2a6                	sw	s1,68(sp)
    4322:	c0ca                	sw	s2,64(sp)
    4324:	de4e                	sw	s3,60(sp)
    4326:	c62a                	sw	a0,12(sp)
    4328:	87ae                	mv	a5,a1
    432a:	00f105a3          	sb	a5,11(sp)
    if ((ptr == NULL) || (pll >= PLLCTL_SOC_PLL_MAX_COUNT)) {
    432e:	47b2                	lw	a5,12(sp)
    4330:	c791                	beqz	a5,433c <pllctl_get_pll_freq_in_hz+0x22>
    4332:	00b14703          	lbu	a4,11(sp)
    4336:	4791                	li	a5,4
    4338:	00e7f463          	bgeu	a5,a4,4340 <pllctl_get_pll_freq_in_hz+0x26>
        return status_invalid_argument;
    433c:	4789                	li	a5,2
    433e:	aa25                	j	4476 <pllctl_get_pll_freq_in_hz+0x15c>
    }
    uint32_t fbdiv, frac, refdiv, postdiv, refclk, freq;
    if (ptr->PLL[pll].CFG1 & PLLCTL_PLL_CFG1_PLLPD_SW_MASK) {
    4340:	00b14783          	lbu	a5,11(sp)
    4344:	4732                	lw	a4,12(sp)
    4346:	0785                	add	a5,a5,1
    4348:	079e                	sll	a5,a5,0x7
    434a:	97ba                	add	a5,a5,a4
    434c:	43d8                	lw	a4,4(a5)
    434e:	020007b7          	lui	a5,0x2000
    4352:	8ff9                	and	a5,a5,a4
    4354:	c399                	beqz	a5,435a <pllctl_get_pll_freq_in_hz+0x40>
        /* pll is powered down */
        return 0;
    4356:	4781                	li	a5,0
    4358:	aa39                	j	4476 <pllctl_get_pll_freq_in_hz+0x15c>
    }

    refdiv = PLLCTL_PLL_CFG0_REFDIV_GET(ptr->PLL[pll].CFG0);
    435a:	00b14783          	lbu	a5,11(sp)
    435e:	4732                	lw	a4,12(sp)
    4360:	0785                	add	a5,a5,1 # 2000001 <__share_mem_end__+0xe80001>
    4362:	079e                	sll	a5,a5,0x7
    4364:	97ba                	add	a5,a5,a4
    4366:	439c                	lw	a5,0(a5)
    4368:	83e1                	srl	a5,a5,0x18
    436a:	03f7f793          	and	a5,a5,63
    436e:	d43e                	sw	a5,40(sp)
    postdiv = PLLCTL_PLL_CFG0_POSTDIV1_GET(ptr->PLL[pll].CFG0);
    4370:	00b14783          	lbu	a5,11(sp)
    4374:	4732                	lw	a4,12(sp)
    4376:	0785                	add	a5,a5,1
    4378:	079e                	sll	a5,a5,0x7
    437a:	97ba                	add	a5,a5,a4
    437c:	439c                	lw	a5,0(a5)
    437e:	83d1                	srl	a5,a5,0x14
    4380:	8b9d                	and	a5,a5,7
    4382:	d23e                	sw	a5,36(sp)
    refclk = PLLCTL_SOC_PLL_REFCLK_FREQ / (refdiv * postdiv);
    4384:	5722                	lw	a4,40(sp)
    4386:	5792                	lw	a5,36(sp)
    4388:	02f707b3          	mul	a5,a4,a5
    438c:	016e3737          	lui	a4,0x16e3
    4390:	60070713          	add	a4,a4,1536 # 16e3600 <__share_mem_end__+0x563600>
    4394:	02f757b3          	divu	a5,a4,a5
    4398:	d03e                	sw	a5,32(sp)

    if (ptr->PLL[pll].CFG0 & PLLCTL_PLL_CFG0_DSMPD_MASK) {
    439a:	00b14783          	lbu	a5,11(sp)
    439e:	4732                	lw	a4,12(sp)
    43a0:	0785                	add	a5,a5,1
    43a2:	079e                	sll	a5,a5,0x7
    43a4:	97ba                	add	a5,a5,a4
    43a6:	439c                	lw	a5,0(a5)
    43a8:	8ba1                	and	a5,a5,8
    43aa:	c395                	beqz	a5,43ce <pllctl_get_pll_freq_in_hz+0xb4>
        /* pll int mode */
        fbdiv = PLLCTL_PLL_CFG2_FBDIV_INT_GET(ptr->PLL[pll].CFG2);
    43ac:	00b14783          	lbu	a5,11(sp)
    43b0:	4732                	lw	a4,12(sp)
    43b2:	0785                	add	a5,a5,1
    43b4:	079e                	sll	a5,a5,0x7
    43b6:	97ba                	add	a5,a5,a4
    43b8:	4798                	lw	a4,8(a5)
    43ba:	6785                	lui	a5,0x1
    43bc:	17fd                	add	a5,a5,-1 # fff <__adddf3+0x4a5>
    43be:	8ff9                	and	a5,a5,a4
    43c0:	ce3e                	sw	a5,28(sp)
        freq = refclk * fbdiv;
    43c2:	5702                	lw	a4,32(sp)
    43c4:	47f2                	lw	a5,28(sp)
    43c6:	02f707b3          	mul	a5,a4,a5
    43ca:	d63e                	sw	a5,44(sp)
    43cc:	a065                	j	4474 <pllctl_get_pll_freq_in_hz+0x15a>
    } else {
        /* pll frac mode */
        fbdiv = PLLCTL_PLL_FREQ_FBDIV_FRAC_GET(ptr->PLL[pll].FREQ);
    43ce:	00b14783          	lbu	a5,11(sp)
    43d2:	4732                	lw	a4,12(sp)
    43d4:	0785                	add	a5,a5,1
    43d6:	079e                	sll	a5,a5,0x7
    43d8:	97ba                	add	a5,a5,a4
    43da:	47dc                	lw	a5,12(a5)
    43dc:	0ff7f793          	zext.b	a5,a5
    43e0:	ce3e                	sw	a5,28(sp)
        frac = PLLCTL_PLL_FREQ_FRAC_GET(ptr->PLL[pll].FREQ);
    43e2:	00b14783          	lbu	a5,11(sp)
    43e6:	4732                	lw	a4,12(sp)
    43e8:	0785                	add	a5,a5,1
    43ea:	079e                	sll	a5,a5,0x7
    43ec:	97ba                	add	a5,a5,a4
    43ee:	47dc                	lw	a5,12(a5)
    43f0:	0087d713          	srl	a4,a5,0x8
    43f4:	010007b7          	lui	a5,0x1000
    43f8:	17fd                	add	a5,a5,-1 # ffffff <_flash_size+0x7fffff>
    43fa:	8ff9                	and	a5,a5,a4
    43fc:	cc3e                	sw	a5,24(sp)
        freq = (uint32_t)((refclk * (fbdiv + ((double) frac / (1 << 24)))) + 0.5);
    43fe:	5502                	lw	a0,32(sp)
    4400:	d67fd0ef          	jal	2166 <__floatunsidf>
    4404:	842a                	mv	s0,a0
    4406:	84ae                	mv	s1,a1
    4408:	4572                	lw	a0,28(sp)
    440a:	d5dfd0ef          	jal	2166 <__floatunsidf>
    440e:	892a                	mv	s2,a0
    4410:	89ae                	mv	s3,a1
    4412:	4562                	lw	a0,24(sp)
    4414:	d53fd0ef          	jal	2166 <__floatunsidf>
    4418:	872a                	mv	a4,a0
    441a:	87ae                	mv	a5,a1
    441c:	66a9                	lui	a3,0xa
    441e:	a906a603          	lw	a2,-1392(a3) # 9a90 <_lseek+0x524>
    4422:	a946a683          	lw	a3,-1388(a3)
    4426:	853a                	mv	a0,a4
    4428:	85be                	mv	a1,a5
    442a:	d23fc0ef          	jal	114c <__divdf3>
    442e:	872a                	mv	a4,a0
    4430:	87ae                	mv	a5,a1
    4432:	863a                	mv	a2,a4
    4434:	86be                	mv	a3,a5
    4436:	854a                	mv	a0,s2
    4438:	85ce                	mv	a1,s3
    443a:	f20fc0ef          	jal	b5a <__adddf3>
    443e:	872a                	mv	a4,a0
    4440:	87ae                	mv	a5,a1
    4442:	863a                	mv	a2,a4
    4444:	86be                	mv	a3,a5
    4446:	8522                	mv	a0,s0
    4448:	85a6                	mv	a1,s1
    444a:	a42fd0ef          	jal	168c <__muldf3>
    444e:	872a                	mv	a4,a0
    4450:	87ae                	mv	a5,a1
    4452:	853a                	mv	a0,a4
    4454:	85be                	mv	a1,a5
    4456:	67a9                	lui	a5,0xa
    4458:	a987a603          	lw	a2,-1384(a5) # 9a98 <_lseek+0x52c>
    445c:	a9c7a683          	lw	a3,-1380(a5)
    4460:	efafc0ef          	jal	b5a <__adddf3>
    4464:	872a                	mv	a4,a0
    4466:	87ae                	mv	a5,a1
    4468:	853a                	mv	a0,a4
    446a:	85be                	mv	a1,a5
    446c:	c97fd0ef          	jal	2102 <__fixunsdfsi>
    4470:	87aa                	mv	a5,a0
    4472:	d63e                	sw	a5,44(sp)
    }
    return freq;
    4474:	57b2                	lw	a5,44(sp)
}
    4476:	853e                	mv	a0,a5
    4478:	40b6                	lw	ra,76(sp)
    447a:	4426                	lw	s0,72(sp)
    447c:	4496                	lw	s1,68(sp)
    447e:	4906                	lw	s2,64(sp)
    4480:	59f2                	lw	s3,60(sp)
    4482:	6161                	add	sp,sp,80
    4484:	8082                	ret

00004486 <_sbrk>:
#include <stdio.h>
#include <errno.h>
#include "hpm_common.h"

void *_sbrk(int incr)
{
    4486:	7179                	add	sp,sp,-48
    4488:	d606                	sw	ra,44(sp)
    448a:	c62a                	sw	a0,12(sp)
    extern char __heap_start__, __heap_end__;
    static char *heap_end;
    char *prev_heap_end;
    void *ret;

    if (heap_end == NULL)
    448c:	9e01a783          	lw	a5,-1568(gp) # 11501e0 <heap_end.0>
    4490:	e799                	bnez	a5,449e <_sbrk+0x18>
    {
        heap_end = &__heap_start__;
    4492:	00080737          	lui	a4,0x80
    4496:	00070713          	mv	a4,a4
    449a:	9ee1a023          	sw	a4,-1568(gp) # 11501e0 <heap_end.0>
    }

    prev_heap_end = heap_end;
    449e:	9e01a783          	lw	a5,-1568(gp) # 11501e0 <heap_end.0>
    44a2:	cc3e                	sw	a5,24(sp)

    if ((unsigned int)heap_end + (unsigned int)incr > (unsigned int)(&__heap_end__))
    44a4:	9e01a783          	lw	a5,-1568(gp) # 11501e0 <heap_end.0>
    44a8:	873e                	mv	a4,a5
    44aa:	47b2                	lw	a5,12(sp)
    44ac:	973e                	add	a4,a4,a5
    44ae:	000847b7          	lui	a5,0x84
    44b2:	00078793          	mv	a5,a5
    44b6:	00e7f963          	bgeu	a5,a4,44c8 <_sbrk+0x42>
    {
        errno = ENOMEM;
    44ba:	2a85                	jal	462a <__errno>
    44bc:	872a                	mv	a4,a0
    44be:	47b1                	li	a5,12
    44c0:	c31c                	sw	a5,0(a4)

        ret = (void *)-1;
    44c2:	57fd                	li	a5,-1
    44c4:	ce3e                	sw	a5,28(sp)
    44c6:	a819                	j	44dc <_sbrk+0x56>
    }
    else
    {
        heap_end = (char *)((unsigned int)heap_end + (unsigned int)incr);
    44c8:	9e01a783          	lw	a5,-1568(gp) # 11501e0 <heap_end.0>
    44cc:	873e                	mv	a4,a5
    44ce:	47b2                	lw	a5,12(sp)
    44d0:	97ba                	add	a5,a5,a4
    44d2:	873e                	mv	a4,a5
    44d4:	9ee1a023          	sw	a4,-1568(gp) # 11501e0 <heap_end.0>

        ret = (void *)prev_heap_end;
    44d8:	47e2                	lw	a5,24(sp)
    44da:	ce3e                	sw	a5,28(sp)
    }

    return ret;
    44dc:	47f2                	lw	a5,28(sp)
}
    44de:	853e                	mv	a0,a5
    44e0:	50b2                	lw	ra,44(sp)
    44e2:	6145                	add	sp,sp,48
    44e4:	8082                	ret

000044e6 <console_init>:
#include "hpm_uart_drv.h"

static UART_Type* g_console_uart = NULL;

hpm_stat_t console_init(console_config_t *cfg)
{
    44e6:	7139                	add	sp,sp,-64
    44e8:	de06                	sw	ra,60(sp)
    44ea:	c62a                	sw	a0,12(sp)
    hpm_stat_t stat = status_fail;
    44ec:	4785                	li	a5,1
    44ee:	d63e                	sw	a5,44(sp)

    if (cfg->type == CONSOLE_TYPE_UART) {
    44f0:	47b2                	lw	a5,12(sp)
    44f2:	439c                	lw	a5,0(a5)
    44f4:	e7a1                	bnez	a5,453c <console_init+0x56>
        uart_config_t config = {0};
    44f6:	cc02                	sw	zero,24(sp)
    44f8:	ce02                	sw	zero,28(sp)
    44fa:	d002                	sw	zero,32(sp)
    44fc:	d202                	sw	zero,36(sp)
    44fe:	d402                	sw	zero,40(sp)
        uart_default_config((UART_Type *)cfg->base, &config);
    4500:	47b2                	lw	a5,12(sp)
    4502:	43dc                	lw	a5,4(a5)
    4504:	873e                	mv	a4,a5
    4506:	083c                	add	a5,sp,24
    4508:	85be                	mv	a1,a5
    450a:	853a                	mv	a0,a4
    450c:	d1cff0ef          	jal	3a28 <uart_default_config>
        config.src_freq_in_hz = cfg->src_freq_in_hz;
    4510:	47b2                	lw	a5,12(sp)
    4512:	479c                	lw	a5,8(a5)
    4514:	cc3e                	sw	a5,24(sp)
        config.baudrate = cfg->baudrate;
    4516:	47b2                	lw	a5,12(sp)
    4518:	47dc                	lw	a5,12(a5)
    451a:	ce3e                	sw	a5,28(sp)
        stat = uart_init((UART_Type *)cfg->base, &config);
    451c:	47b2                	lw	a5,12(sp)
    451e:	43dc                	lw	a5,4(a5)
    4520:	873e                	mv	a4,a5
    4522:	083c                	add	a5,sp,24
    4524:	85be                	mv	a1,a5
    4526:	853a                	mv	a0,a4
    4528:	fe6ff0ef          	jal	3d0e <uart_init>
    452c:	d62a                	sw	a0,44(sp)
        if (status_success == stat) {
    452e:	57b2                	lw	a5,44(sp)
    4530:	e791                	bnez	a5,453c <console_init+0x56>
            g_console_uart = (UART_Type *)cfg->base;
    4532:	47b2                	lw	a5,12(sp)
    4534:	43dc                	lw	a5,4(a5)
    4536:	873e                	mv	a4,a5
    4538:	9ee1a223          	sw	a4,-1564(gp) # 11501e4 <g_console_uart>
        }
    }

    return stat;
    453c:	57b2                	lw	a5,44(sp)
}
    453e:	853e                	mv	a0,a5
    4540:	50f2                	lw	ra,60(sp)
    4542:	6121                	add	sp,sp,64
    4544:	8082                	ret

00004546 <_write>:
}

#endif

int _write(int file, char *data, int size)
{
    4546:	7179                	add	sp,sp,-48
    4548:	d606                	sw	ra,44(sp)
    454a:	c62a                	sw	a0,12(sp)
    454c:	c42e                	sw	a1,8(sp)
    454e:	c232                	sw	a2,4(sp)
    int count;
    (void)file;
    for (count = 0; count < size; count++) {
    4550:	ce02                	sw	zero,28(sp)
    4552:	a099                	j	4598 <_write+0x52>
        if (data[count] == '\n') {
    4554:	47f2                	lw	a5,28(sp)
    4556:	4722                	lw	a4,8(sp)
    4558:	97ba                	add	a5,a5,a4
    455a:	0007c703          	lbu	a4,0(a5) # 84000 <__heap_end__>
    455e:	47a9                	li	a5,10
    4560:	00f71b63          	bne	a4,a5,4576 <_write+0x30>
            while (status_success != uart_send_byte(g_console_uart, '\r')) {
    4564:	0001                	nop
    4566:	9e41a783          	lw	a5,-1564(gp) # 11501e4 <g_console_uart>
    456a:	45b5                	li	a1,13
    456c:	853e                	mv	a0,a5
    456e:	91fff0ef          	jal	3e8c <uart_send_byte>
    4572:	87aa                	mv	a5,a0
    4574:	fbed                	bnez	a5,4566 <_write+0x20>
            }
        }
        while (status_success != uart_send_byte(g_console_uart, data[count])) {
    4576:	0001                	nop
    4578:	9e41a683          	lw	a3,-1564(gp) # 11501e4 <g_console_uart>
    457c:	47f2                	lw	a5,28(sp)
    457e:	4722                	lw	a4,8(sp)
    4580:	97ba                	add	a5,a5,a4
    4582:	0007c783          	lbu	a5,0(a5)
    4586:	85be                	mv	a1,a5
    4588:	8536                	mv	a0,a3
    458a:	903ff0ef          	jal	3e8c <uart_send_byte>
    458e:	87aa                	mv	a5,a0
    4590:	f7e5                	bnez	a5,4578 <_write+0x32>
    for (count = 0; count < size; count++) {
    4592:	47f2                	lw	a5,28(sp)
    4594:	0785                	add	a5,a5,1
    4596:	ce3e                	sw	a5,28(sp)
    4598:	4772                	lw	a4,28(sp)
    459a:	4792                	lw	a5,4(sp)
    459c:	faf74ce3          	blt	a4,a5,4554 <_write+0xe>
        }
    }
    while (status_success != uart_flush(g_console_uart)) {
    45a0:	0001                	nop
    45a2:	9e41a783          	lw	a5,-1564(gp) # 11501e4 <g_console_uart>
    45a6:	853e                	mv	a0,a5
    45a8:	933ff0ef          	jal	3eda <uart_flush>
    45ac:	87aa                	mv	a5,a0
    45ae:	fbf5                	bnez	a5,45a2 <_write+0x5c>
    }
    return count;
    45b0:	47f2                	lw	a5,28(sp)
}
    45b2:	853e                	mv	a0,a5
    45b4:	50b2                	lw	ra,44(sp)
    45b6:	6145                	add	sp,sp,48
    45b8:	8082                	ret

000045ba <_read>:

int _read(int file, char *s, int size)
{
    45ba:	1101                	add	sp,sp,-32
    45bc:	ce06                	sw	ra,28(sp)
    45be:	c62a                	sw	a0,12(sp)
    45c0:	c42e                	sw	a1,8(sp)
    45c2:	c232                	sw	a2,4(sp)
    (void)file;
    (void) size;
    while (status_success != uart_receive_byte(g_console_uart, (uint8_t *)s)) {
    45c4:	0001                	nop
    45c6:	9e41a783          	lw	a5,-1564(gp) # 11501e4 <g_console_uart>
    45ca:	45a2                	lw	a1,8(sp)
    45cc:	853e                	mv	a0,a5
    45ce:	94dff0ef          	jal	3f1a <uart_receive_byte>
    45d2:	87aa                	mv	a5,a0
    45d4:	fbed                	bnez	a5,45c6 <_read+0xc>
    }
    return 1;
    45d6:	4785                	li	a5,1
}
    45d8:	853e                	mv	a0,a5
    45da:	40f2                	lw	ra,28(sp)
    45dc:	6105                	add	sp,sp,32
    45de:	8082                	ret

000045e0 <_fstat>:

#endif

#ifndef __ICCRISCV__
int _fstat(int file, struct stat *s)
{
    45e0:	1141                	add	sp,sp,-16
    45e2:	c62a                	sw	a0,12(sp)
    45e4:	c42e                	sw	a1,8(sp)
    (void) file;
    s->st_mode = S_IFCHR;
    45e6:	47a2                	lw	a5,8(sp)
    45e8:	6709                	lui	a4,0x2
    45ea:	c3d8                	sw	a4,4(a5)
    return 0;
    45ec:	4781                	li	a5,0
}
    45ee:	853e                	mv	a0,a5
    45f0:	0141                	add	sp,sp,16
    45f2:	8082                	ret

000045f4 <__assert_func>:
    45f4:	9cc1a783          	lw	a5,-1588(gp) # 11501cc <_impure_ptr>
    45f8:	1141                	add	sp,sp,-16
    45fa:	8832                	mv	a6,a2
    45fc:	c606                	sw	ra,12(sp)
    45fe:	88aa                	mv	a7,a0
    4600:	872e                	mv	a4,a1
    4602:	47c8                	lw	a0,12(a5)
    4604:	8636                	mv	a2,a3
    4606:	00080c63          	beqz	a6,461e <__assert_func+0x2a>
    460a:	67a9                	lui	a5,0xa
    460c:	d4478793          	add	a5,a5,-700 # 9d44 <s_wdgs+0xf8>
    4610:	65a9                	lui	a1,0xa
    4612:	86c6                	mv	a3,a7
    4614:	d5458593          	add	a1,a1,-684 # 9d54 <s_wdgs+0x108>
    4618:	2821                	jal	4630 <fiprintf>
    461a:	156020ef          	jal	6770 <abort>
    461e:	6829                	lui	a6,0xa
    4620:	d5080793          	add	a5,a6,-688 # 9d50 <s_wdgs+0x104>
    4624:	d5080813          	add	a6,a6,-688
    4628:	b7e5                	j	4610 <__assert_func+0x1c>

0000462a <__errno>:
    462a:	9cc1a503          	lw	a0,-1588(gp) # 11501cc <_impure_ptr>
    462e:	8082                	ret

00004630 <fiprintf>:
    4630:	7139                	add	sp,sp,-64
    4632:	da3e                	sw	a5,52(sp)
    4634:	d432                	sw	a2,40(sp)
    4636:	862e                	mv	a2,a1
    4638:	85aa                	mv	a1,a0
    463a:	9cc1a503          	lw	a0,-1588(gp) # 11501cc <_impure_ptr>
    463e:	d636                	sw	a3,44(sp)
    4640:	1034                	add	a3,sp,40
    4642:	ce06                	sw	ra,28(sp)
    4644:	d83a                	sw	a4,48(sp)
    4646:	dc42                	sw	a6,56(sp)
    4648:	de46                	sw	a7,60(sp)
    464a:	c636                	sw	a3,12(sp)
    464c:	215000ef          	jal	5060 <_vfiprintf_r>
    4650:	40f2                	lw	ra,28(sp)
    4652:	6121                	add	sp,sp,64
    4654:	8082                	ret

00004656 <__cvt>:
    4656:	7179                	add	sp,sp,-48
    4658:	d422                	sw	s0,40(sp)
    465a:	d226                	sw	s1,36(sp)
    465c:	cc52                	sw	s4,24(sp)
    465e:	ca56                	sw	s5,20(sp)
    4660:	c85a                	sw	s6,16(sp)
    4662:	d606                	sw	ra,44(sp)
    4664:	d04a                	sw	s2,32(sp)
    4666:	ce4e                	sw	s3,28(sp)
    4668:	8a3a                	mv	s4,a4
    466a:	8aae                	mv	s5,a1
    466c:	8432                	mv	s0,a2
    466e:	84b6                	mv	s1,a3
    4670:	8b42                	mv	s6,a6
    4672:	4701                	li	a4,0
    4674:	00065863          	bgez	a2,4684 <__cvt+0x2e>
    4678:	80000737          	lui	a4,0x80000
    467c:	00c74433          	xor	s0,a4,a2
    4680:	02d00713          	li	a4,45
    4684:	00e78023          	sb	a4,0(a5)
    4688:	fdf8f913          	and	s2,a7,-33
    468c:	04600793          	li	a5,70
    4690:	468d                	li	a3,3
    4692:	00f90863          	beq	s2,a5,46a2 <__cvt+0x4c>
    4696:	04500793          	li	a5,69
    469a:	4689                	li	a3,2
    469c:	00f91363          	bne	s2,a5,46a2 <__cvt+0x4c>
    46a0:	0485                	add	s1,s1,1
    46a2:	87da                	mv	a5,s6
    46a4:	00c10893          	add	a7,sp,12
    46a8:	00810813          	add	a6,sp,8
    46ac:	8726                	mv	a4,s1
    46ae:	85d6                	mv	a1,s5
    46b0:	8622                	mv	a2,s0
    46b2:	1fe020ef          	jal	68b0 <_dtoa_r>
    46b6:	04700793          	li	a5,71
    46ba:	89aa                	mv	s3,a0
    46bc:	04f91563          	bne	s2,a5,4706 <__cvt+0xb0>
    46c0:	001a7a13          	and	s4,s4,1
    46c4:	020a0163          	beqz	s4,46e6 <__cvt+0x90>
    46c8:	00950a33          	add	s4,a0,s1
    46cc:	4601                	li	a2,0
    46ce:	4681                	li	a3,0
    46d0:	8556                	mv	a0,s5
    46d2:	85a2                	mv	a1,s0
    46d4:	b8dfd0ef          	jal	2260 <__eqdf2>
    46d8:	e111                	bnez	a0,46dc <__cvt+0x86>
    46da:	c652                	sw	s4,12(sp)
    46dc:	03000713          	li	a4,48
    46e0:	47b2                	lw	a5,12(sp)
    46e2:	0547ed63          	bltu	a5,s4,473c <__cvt+0xe6>
    46e6:	47b2                	lw	a5,12(sp)
    46e8:	5742                	lw	a4,48(sp)
    46ea:	50b2                	lw	ra,44(sp)
    46ec:	5422                	lw	s0,40(sp)
    46ee:	413787b3          	sub	a5,a5,s3
    46f2:	c31c                	sw	a5,0(a4)
    46f4:	5492                	lw	s1,36(sp)
    46f6:	5902                	lw	s2,32(sp)
    46f8:	4a62                	lw	s4,24(sp)
    46fa:	4ad2                	lw	s5,20(sp)
    46fc:	4b42                	lw	s6,16(sp)
    46fe:	854e                	mv	a0,s3
    4700:	49f2                	lw	s3,28(sp)
    4702:	6145                	add	sp,sp,48
    4704:	8082                	ret
    4706:	04600793          	li	a5,70
    470a:	00950a33          	add	s4,a0,s1
    470e:	faf91fe3          	bne	s2,a5,46cc <__cvt+0x76>
    4712:	00054703          	lbu	a4,0(a0) # f4000000 <__share_mem_end__+0xf2e80000>
    4716:	03000793          	li	a5,48
    471a:	00f71d63          	bne	a4,a5,4734 <__cvt+0xde>
    471e:	4601                	li	a2,0
    4720:	4681                	li	a3,0
    4722:	8556                	mv	a0,s5
    4724:	85a2                	mv	a1,s0
    4726:	b3bfd0ef          	jal	2260 <__eqdf2>
    472a:	c509                	beqz	a0,4734 <__cvt+0xde>
    472c:	4785                	li	a5,1
    472e:	8f85                	sub	a5,a5,s1
    4730:	00fb2023          	sw	a5,0(s6)
    4734:	000b2783          	lw	a5,0(s6)
    4738:	9a3e                	add	s4,s4,a5
    473a:	bf49                	j	46cc <__cvt+0x76>
    473c:	00178693          	add	a3,a5,1
    4740:	c636                	sw	a3,12(sp)
    4742:	00e78023          	sb	a4,0(a5)
    4746:	bf69                	j	46e0 <__cvt+0x8a>

00004748 <__exponent>:
    4748:	00c50023          	sb	a2,0(a0)
    474c:	02b00793          	li	a5,43
    4750:	0005d663          	bgez	a1,475c <__exponent+0x14>
    4754:	40b005b3          	neg	a1,a1
    4758:	02d00793          	li	a5,45
    475c:	00f500a3          	sb	a5,1(a0)
    4760:	47a5                	li	a5,9
    4762:	06b7d463          	bge	a5,a1,47ca <__exponent+0x82>
    4766:	1141                	add	sp,sp,-16
    4768:	00f10713          	add	a4,sp,15
    476c:	883a                	mv	a6,a4
    476e:	4629                	li	a2,10
    4770:	06300893          	li	a7,99
    4774:	02c5e7b3          	rem	a5,a1,a2
    4778:	86ba                	mv	a3,a4
    477a:	177d                	add	a4,a4,-1 # 7fffffff <__share_mem_end__+0x7ee7ffff>
    477c:	03078793          	add	a5,a5,48
    4780:	fef68fa3          	sb	a5,-1(a3)
    4784:	87ae                	mv	a5,a1
    4786:	02c5c5b3          	div	a1,a1,a2
    478a:	fef8c5e3          	blt	a7,a5,4774 <__exponent+0x2c>
    478e:	00250793          	add	a5,a0,2
    4792:	ffe68893          	add	a7,a3,-2
    4796:	03058593          	add	a1,a1,48
    479a:	feb70fa3          	sb	a1,-1(a4)
    479e:	863e                	mv	a2,a5
    47a0:	8746                	mv	a4,a7
    47a2:	01076d63          	bltu	a4,a6,47bc <__exponent+0x74>
    47a6:	4701                	li	a4,0
    47a8:	01186563          	bltu	a6,a7,47b2 <__exponent+0x6a>
    47ac:	01110713          	add	a4,sp,17
    47b0:	8f15                	sub	a4,a4,a3
    47b2:	97ba                	add	a5,a5,a4
    47b4:	40a78533          	sub	a0,a5,a0
    47b8:	0141                	add	sp,sp,16
    47ba:	8082                	ret
    47bc:	00074583          	lbu	a1,0(a4)
    47c0:	0705                	add	a4,a4,1
    47c2:	0605                	add	a2,a2,1
    47c4:	feb60fa3          	sb	a1,-1(a2)
    47c8:	bfe9                	j	47a2 <__exponent+0x5a>
    47ca:	03000793          	li	a5,48
    47ce:	00f50123          	sb	a5,2(a0)
    47d2:	03058593          	add	a1,a1,48
    47d6:	00450793          	add	a5,a0,4
    47da:	00b501a3          	sb	a1,3(a0)
    47de:	40a78533          	sub	a0,a5,a0
    47e2:	8082                	ret

000047e4 <_printf_float>:
    47e4:	7119                	add	sp,sp,-128
    47e6:	de86                	sw	ra,124(sp)
    47e8:	dca2                	sw	s0,120(sp)
    47ea:	d8ca                	sw	s2,112(sp)
    47ec:	842e                	mv	s0,a1
    47ee:	893a                	mv	s2,a4
    47f0:	d4d2                	sw	s4,104(sp)
    47f2:	d2d6                	sw	s5,100(sp)
    47f4:	d0da                	sw	s6,96(sp)
    47f6:	cede                	sw	s7,92(sp)
    47f8:	cce2                	sw	s8,88(sp)
    47fa:	cae6                	sw	s9,84(sp)
    47fc:	8a32                	mv	s4,a2
    47fe:	8ab6                	mv	s5,a3
    4800:	daa6                	sw	s1,116(sp)
    4802:	d6ce                	sw	s3,108(sp)
    4804:	c8ea                	sw	s10,80(sp)
    4806:	c6ee                	sw	s11,76(sp)
    4808:	ce2a                	sw	a0,28(sp)
    480a:	7dc030ef          	jal	7fe6 <_localeconv_r>
    480e:	00052c83          	lw	s9,0(a0)
    4812:	8566                	mv	a0,s9
    4814:	793000ef          	jal	57a6 <strlen>
    4818:	00042b83          	lw	s7,0(s0)
    481c:	dc02                	sw	zero,56(sp)
    481e:	01844b03          	lbu	s6,24(s0)
    4822:	100bf713          	and	a4,s7,256
    4826:	00092783          	lw	a5,0(s2)
    482a:	8c2a                	mv	s8,a0
    482c:	c371                	beqz	a4,48f0 <_printf_float+0x10c>
    482e:	00478713          	add	a4,a5,4
    4832:	00e92023          	sw	a4,0(s2)
    4836:	439c                	lw	a5,0(a5)
    4838:	1008                	add	a0,sp,32
    483a:	4398                	lw	a4,0(a5)
    483c:	d03a                	sw	a4,32(sp)
    483e:	43d8                	lw	a4,4(a5)
    4840:	d23a                	sw	a4,36(sp)
    4842:	4798                	lw	a4,8(a5)
    4844:	d43a                	sw	a4,40(sp)
    4846:	47dc                	lw	a5,12(a5)
    4848:	d63e                	sw	a5,44(sp)
    484a:	93afe0ef          	jal	2984 <__trunctfdf2>
    484e:	8daa                	mv	s11,a0
    4850:	8d2e                	mv	s10,a1
    4852:	6729                	lui	a4,0xa
    4854:	2d072903          	lw	s2,720(a4) # a2d0 <_global_impure_ptr+0x8>
    4858:	2d472983          	lw	s3,724(a4)
    485c:	001d1793          	sll	a5,s10,0x1
    4860:	0017d493          	srl	s1,a5,0x1
    4864:	05b42423          	sw	s11,72(s0)
    4868:	05a42623          	sw	s10,76(s0)
    486c:	864a                	mv	a2,s2
    486e:	86ce                	mv	a3,s3
    4870:	856e                	mv	a0,s11
    4872:	85a6                	mv	a1,s1
    4874:	b8bfd0ef          	jal	23fe <__unorddf2>
    4878:	e559                	bnez	a0,4906 <_printf_float+0x122>
    487a:	864a                	mv	a2,s2
    487c:	86ce                	mv	a3,s3
    487e:	856e                	mv	a0,s11
    4880:	85a6                	mv	a1,s1
    4882:	ae3fd0ef          	jal	2364 <__ledf2>
    4886:	08a05063          	blez	a0,4906 <_printf_float+0x122>
    488a:	4601                	li	a2,0
    488c:	4681                	li	a3,0
    488e:	856e                	mv	a0,s11
    4890:	85ea                	mv	a1,s10
    4892:	ad3fd0ef          	jal	2364 <__ledf2>
    4896:	00055663          	bgez	a0,48a2 <_printf_float+0xbe>
    489a:	02d00793          	li	a5,45
    489e:	04f401a3          	sb	a5,67(s0)
    48a2:	04700793          	li	a5,71
    48a6:	0967e563          	bltu	a5,s6,4930 <_printf_float+0x14c>
    48aa:	6929                	lui	s2,0xa
    48ac:	d8490913          	add	s2,s2,-636 # 9d84 <s_wdgs+0x138>
    48b0:	478d                	li	a5,3
    48b2:	ffbbfb93          	and	s7,s7,-5
    48b6:	c81c                	sw	a5,16(s0)
    48b8:	01742023          	sw	s7,0(s0)
    48bc:	4981                	li	s3,0
    48be:	4572                	lw	a0,28(sp)
    48c0:	8756                	mv	a4,s5
    48c2:	86d2                	mv	a3,s4
    48c4:	1870                	add	a2,sp,60
    48c6:	85a2                	mv	a1,s0
    48c8:	26e9                	jal	4c92 <_printf_common>
    48ca:	5bfd                	li	s7,-1
    48cc:	17751663          	bne	a0,s7,4a38 <_printf_float+0x254>
    48d0:	557d                	li	a0,-1
    48d2:	50f6                	lw	ra,124(sp)
    48d4:	5466                	lw	s0,120(sp)
    48d6:	54d6                	lw	s1,116(sp)
    48d8:	5946                	lw	s2,112(sp)
    48da:	59b6                	lw	s3,108(sp)
    48dc:	5a26                	lw	s4,104(sp)
    48de:	5a96                	lw	s5,100(sp)
    48e0:	5b06                	lw	s6,96(sp)
    48e2:	4bf6                	lw	s7,92(sp)
    48e4:	4c66                	lw	s8,88(sp)
    48e6:	4cd6                	lw	s9,84(sp)
    48e8:	4d46                	lw	s10,80(sp)
    48ea:	4db6                	lw	s11,76(sp)
    48ec:	6109                	add	sp,sp,128
    48ee:	8082                	ret
    48f0:	079d                	add	a5,a5,7
    48f2:	9be1                	and	a5,a5,-8
    48f4:	00878713          	add	a4,a5,8
    48f8:	0007ad83          	lw	s11,0(a5)
    48fc:	0047ad03          	lw	s10,4(a5)
    4900:	00e92023          	sw	a4,0(s2)
    4904:	b7b9                	j	4852 <_printf_float+0x6e>
    4906:	866e                	mv	a2,s11
    4908:	86ea                	mv	a3,s10
    490a:	856e                	mv	a0,s11
    490c:	85ea                	mv	a1,s10
    490e:	af1fd0ef          	jal	23fe <__unorddf2>
    4912:	c51d                	beqz	a0,4940 <_printf_float+0x15c>
    4914:	000d5663          	bgez	s10,4920 <_printf_float+0x13c>
    4918:	02d00793          	li	a5,45
    491c:	04f401a3          	sb	a5,67(s0)
    4920:	04700793          	li	a5,71
    4924:	0167ea63          	bltu	a5,s6,4938 <_printf_float+0x154>
    4928:	6929                	lui	s2,0xa
    492a:	d8c90913          	add	s2,s2,-628 # 9d8c <s_wdgs+0x140>
    492e:	b749                	j	48b0 <_printf_float+0xcc>
    4930:	6929                	lui	s2,0xa
    4932:	d8890913          	add	s2,s2,-632 # 9d88 <s_wdgs+0x13c>
    4936:	bfad                	j	48b0 <_printf_float+0xcc>
    4938:	6929                	lui	s2,0xa
    493a:	d9090913          	add	s2,s2,-624 # 9d90 <s_wdgs+0x144>
    493e:	bf8d                	j	48b0 <_printf_float+0xcc>
    4940:	405c                	lw	a5,4(s0)
    4942:	577d                	li	a4,-1
    4944:	0dfb7993          	and	s3,s6,223
    4948:	06e79f63          	bne	a5,a4,49c6 <_printf_float+0x1e2>
    494c:	4799                	li	a5,6
    494e:	c05c                	sw	a5,4(s0)
    4950:	400be713          	or	a4,s7,1024
    4954:	c018                	sw	a4,0(s0)
    4956:	183c                	add	a5,sp,56
    4958:	c03e                	sw	a5,0(sp)
    495a:	c202                	sw	zero,4(sp)
    495c:	4054                	lw	a3,4(s0)
    495e:	4572                	lw	a0,28(sp)
    4960:	03310793          	add	a5,sp,51
    4964:	85ee                	mv	a1,s11
    4966:	88da                	mv	a7,s6
    4968:	03410813          	add	a6,sp,52
    496c:	866a                	mv	a2,s10
    496e:	31e5                	jal	4656 <__cvt>
    4970:	04700793          	li	a5,71
    4974:	55d2                	lw	a1,52(sp)
    4976:	892a                	mv	s2,a0
    4978:	04f99e63          	bne	s3,a5,49d4 <_printf_float+0x1f0>
    497c:	57f5                	li	a5,-3
    497e:	00f5c563          	blt	a1,a5,4988 <_printf_float+0x1a4>
    4982:	405c                	lw	a5,4(s0)
    4984:	08b7d763          	bge	a5,a1,4a12 <_printf_float+0x22e>
    4988:	1b79                	add	s6,s6,-2
    498a:	0ffb7b13          	zext.b	s6,s6
    498e:	15fd                	add	a1,a1,-1
    4990:	865a                	mv	a2,s6
    4992:	05040513          	add	a0,s0,80
    4996:	da2e                	sw	a1,52(sp)
    4998:	3b45                	jal	4748 <__exponent>
    499a:	5762                	lw	a4,56(sp)
    499c:	4685                	li	a3,1
    499e:	89aa                	mv	s3,a0
    49a0:	00a707b3          	add	a5,a4,a0
    49a4:	c81c                	sw	a5,16(s0)
    49a6:	00e6c563          	blt	a3,a4,49b0 <_printf_float+0x1cc>
    49aa:	4018                	lw	a4,0(s0)
    49ac:	8b05                	and	a4,a4,1
    49ae:	c319                	beqz	a4,49b4 <_printf_float+0x1d0>
    49b0:	0785                	add	a5,a5,1
    49b2:	c81c                	sw	a5,16(s0)
    49b4:	03314783          	lbu	a5,51(sp)
    49b8:	f00783e3          	beqz	a5,48be <_printf_float+0xda>
    49bc:	02d00793          	li	a5,45
    49c0:	04f401a3          	sb	a5,67(s0)
    49c4:	bded                	j	48be <_printf_float+0xda>
    49c6:	04700713          	li	a4,71
    49ca:	f8e993e3          	bne	s3,a4,4950 <_printf_float+0x16c>
    49ce:	f3c9                	bnez	a5,4950 <_printf_float+0x16c>
    49d0:	4785                	li	a5,1
    49d2:	bfb5                	j	494e <_printf_float+0x16a>
    49d4:	06500793          	li	a5,101
    49d8:	fb67fbe3          	bgeu	a5,s6,498e <_printf_float+0x1aa>
    49dc:	06600793          	li	a5,102
    49e0:	02fb1b63          	bne	s6,a5,4a16 <_printf_float+0x232>
    49e4:	405c                	lw	a5,4(s0)
    49e6:	00b05b63          	blez	a1,49fc <_printf_float+0x218>
    49ea:	c80c                	sw	a1,16(s0)
    49ec:	e781                	bnez	a5,49f4 <_printf_float+0x210>
    49ee:	4018                	lw	a4,0(s0)
    49f0:	8b05                	and	a4,a4,1
    49f2:	cf09                	beqz	a4,4a0c <_printf_float+0x228>
    49f4:	0785                	add	a5,a5,1
    49f6:	97ae                	add	a5,a5,a1
    49f8:	c81c                	sw	a5,16(s0)
    49fa:	a809                	j	4a0c <_printf_float+0x228>
    49fc:	e789                	bnez	a5,4a06 <_printf_float+0x222>
    49fe:	4018                	lw	a4,0(s0)
    4a00:	4685                	li	a3,1
    4a02:	8b05                	and	a4,a4,1
    4a04:	c319                	beqz	a4,4a0a <_printf_float+0x226>
    4a06:	00278693          	add	a3,a5,2
    4a0a:	c814                	sw	a3,16(s0)
    4a0c:	cc2c                	sw	a1,88(s0)
    4a0e:	4981                	li	s3,0
    4a10:	b755                	j	49b4 <_printf_float+0x1d0>
    4a12:	06700b13          	li	s6,103
    4a16:	57e2                	lw	a5,56(sp)
    4a18:	00f5c963          	blt	a1,a5,4a2a <_printf_float+0x246>
    4a1c:	401c                	lw	a5,0(s0)
    4a1e:	c80c                	sw	a1,16(s0)
    4a20:	8b85                	and	a5,a5,1
    4a22:	d7ed                	beqz	a5,4a0c <_printf_float+0x228>
    4a24:	00158793          	add	a5,a1,1
    4a28:	bfc1                	j	49f8 <_printf_float+0x214>
    4a2a:	4705                	li	a4,1
    4a2c:	00b04463          	bgtz	a1,4a34 <_printf_float+0x250>
    4a30:	4709                	li	a4,2
    4a32:	8f0d                	sub	a4,a4,a1
    4a34:	97ba                	add	a5,a5,a4
    4a36:	b7c9                	j	49f8 <_printf_float+0x214>
    4a38:	401c                	lw	a5,0(s0)
    4a3a:	4007f713          	and	a4,a5,1024
    4a3e:	e315                	bnez	a4,4a62 <_printf_float+0x27e>
    4a40:	4814                	lw	a3,16(s0)
    4a42:	4572                	lw	a0,28(sp)
    4a44:	864a                	mv	a2,s2
    4a46:	85d2                	mv	a1,s4
    4a48:	9a82                	jalr	s5
    4a4a:	e97503e3          	beq	a0,s7,48d0 <_printf_float+0xec>
    4a4e:	401c                	lw	a5,0(s0)
    4a50:	8b89                	and	a5,a5,2
    4a52:	22079b63          	bnez	a5,4c88 <_printf_float+0x4a4>
    4a56:	57f2                	lw	a5,60(sp)
    4a58:	4448                	lw	a0,12(s0)
    4a5a:	e6f55ce3          	bge	a0,a5,48d2 <_printf_float+0xee>
    4a5e:	853e                	mv	a0,a5
    4a60:	bd8d                	j	48d2 <_printf_float+0xee>
    4a62:	06500713          	li	a4,101
    4a66:	19677a63          	bgeu	a4,s6,4bfa <_printf_float+0x416>
    4a6a:	4428                	lw	a0,72(s0)
    4a6c:	446c                	lw	a1,76(s0)
    4a6e:	4601                	li	a2,0
    4a70:	4681                	li	a3,0
    4a72:	feefd0ef          	jal	2260 <__eqdf2>
    4a76:	e929                	bnez	a0,4ac8 <_printf_float+0x2e4>
    4a78:	4572                	lw	a0,28(sp)
    4a7a:	6629                	lui	a2,0xa
    4a7c:	4685                	li	a3,1
    4a7e:	d9460613          	add	a2,a2,-620 # 9d94 <s_wdgs+0x148>
    4a82:	85d2                	mv	a1,s4
    4a84:	9a82                	jalr	s5
    4a86:	e57505e3          	beq	a0,s7,48d0 <_printf_float+0xec>
    4a8a:	5962                	lw	s2,56(sp)
    4a8c:	57d2                	lw	a5,52(sp)
    4a8e:	0127c563          	blt	a5,s2,4a98 <_printf_float+0x2b4>
    4a92:	401c                	lw	a5,0(s0)
    4a94:	8b85                	and	a5,a5,1
    4a96:	dfc5                	beqz	a5,4a4e <_printf_float+0x26a>
    4a98:	4572                	lw	a0,28(sp)
    4a9a:	86e2                	mv	a3,s8
    4a9c:	8666                	mv	a2,s9
    4a9e:	85d2                	mv	a1,s4
    4aa0:	9a82                	jalr	s5
    4aa2:	57fd                	li	a5,-1
    4aa4:	e2f506e3          	beq	a0,a5,48d0 <_printf_float+0xec>
    4aa8:	4981                	li	s3,0
    4aaa:	197d                	add	s2,s2,-1
    4aac:	01a40b13          	add	s6,s0,26
    4ab0:	5bfd                	li	s7,-1
    4ab2:	f929dee3          	bge	s3,s2,4a4e <_printf_float+0x26a>
    4ab6:	4572                	lw	a0,28(sp)
    4ab8:	4685                	li	a3,1
    4aba:	865a                	mv	a2,s6
    4abc:	85d2                	mv	a1,s4
    4abe:	9a82                	jalr	s5
    4ac0:	e17508e3          	beq	a0,s7,48d0 <_printf_float+0xec>
    4ac4:	0985                	add	s3,s3,1
    4ac6:	b7f5                	j	4ab2 <_printf_float+0x2ce>
    4ac8:	57d2                	lw	a5,52(sp)
    4aca:	06f04663          	bgtz	a5,4b36 <_printf_float+0x352>
    4ace:	4572                	lw	a0,28(sp)
    4ad0:	6629                	lui	a2,0xa
    4ad2:	4685                	li	a3,1
    4ad4:	d9460613          	add	a2,a2,-620 # 9d94 <s_wdgs+0x148>
    4ad8:	85d2                	mv	a1,s4
    4ada:	9a82                	jalr	s5
    4adc:	df750ae3          	beq	a0,s7,48d0 <_printf_float+0xec>
    4ae0:	5b62                	lw	s6,56(sp)
    4ae2:	57d2                	lw	a5,52(sp)
    4ae4:	00fb67b3          	or	a5,s6,a5
    4ae8:	e781                	bnez	a5,4af0 <_printf_float+0x30c>
    4aea:	401c                	lw	a5,0(s0)
    4aec:	8b85                	and	a5,a5,1
    4aee:	d3a5                	beqz	a5,4a4e <_printf_float+0x26a>
    4af0:	4572                	lw	a0,28(sp)
    4af2:	86e2                	mv	a3,s8
    4af4:	8666                	mv	a2,s9
    4af6:	85d2                	mv	a1,s4
    4af8:	9a82                	jalr	s5
    4afa:	57fd                	li	a5,-1
    4afc:	dcf50ae3          	beq	a0,a5,48d0 <_printf_float+0xec>
    4b00:	4981                	li	s3,0
    4b02:	01a40b93          	add	s7,s0,26
    4b06:	5c7d                	li	s8,-1
    4b08:	57d2                	lw	a5,52(sp)
    4b0a:	40f007b3          	neg	a5,a5
    4b0e:	00f9cb63          	blt	s3,a5,4b24 <_printf_float+0x340>
    4b12:	86da                	mv	a3,s6
    4b14:	864a                	mv	a2,s2
    4b16:	4572                	lw	a0,28(sp)
    4b18:	85d2                	mv	a1,s4
    4b1a:	9a82                	jalr	s5
    4b1c:	57fd                	li	a5,-1
    4b1e:	f2f518e3          	bne	a0,a5,4a4e <_printf_float+0x26a>
    4b22:	b37d                	j	48d0 <_printf_float+0xec>
    4b24:	4572                	lw	a0,28(sp)
    4b26:	4685                	li	a3,1
    4b28:	865e                	mv	a2,s7
    4b2a:	85d2                	mv	a1,s4
    4b2c:	9a82                	jalr	s5
    4b2e:	db8501e3          	beq	a0,s8,48d0 <_printf_float+0xec>
    4b32:	0985                	add	s3,s3,1
    4b34:	bfd1                	j	4b08 <_printf_float+0x324>
    4b36:	5b62                	lw	s6,56(sp)
    4b38:	05842983          	lw	s3,88(s0)
    4b3c:	013b5363          	bge	s6,s3,4b42 <_printf_float+0x35e>
    4b40:	89da                	mv	s3,s6
    4b42:	07304763          	bgtz	s3,4bb0 <_printf_float+0x3cc>
    4b46:	4d81                	li	s11,0
    4b48:	01a40d13          	add	s10,s0,26
    4b4c:	54fd                	li	s1,-1
    4b4e:	05842b83          	lw	s7,88(s0)
    4b52:	87ce                	mv	a5,s3
    4b54:	0009d363          	bgez	s3,4b5a <_printf_float+0x376>
    4b58:	4781                	li	a5,0
    4b5a:	40fb87b3          	sub	a5,s7,a5
    4b5e:	06fdc263          	blt	s11,a5,4bc2 <_printf_float+0x3de>
    4b62:	57d2                	lw	a5,52(sp)
    4b64:	0767c863          	blt	a5,s6,4bd4 <_printf_float+0x3f0>
    4b68:	401c                	lw	a5,0(s0)
    4b6a:	8b85                	and	a5,a5,1
    4b6c:	e7a5                	bnez	a5,4bd4 <_printf_float+0x3f0>
    4b6e:	59d2                	lw	s3,52(sp)
    4b70:	417b07b3          	sub	a5,s6,s7
    4b74:	413b09b3          	sub	s3,s6,s3
    4b78:	0137d363          	bge	a5,s3,4b7e <_printf_float+0x39a>
    4b7c:	89be                	mv	s3,a5
    4b7e:	07304463          	bgtz	s3,4be6 <_printf_float+0x402>
    4b82:	4901                	li	s2,0
    4b84:	01a40b93          	add	s7,s0,26
    4b88:	5c7d                	li	s8,-1
    4b8a:	57d2                	lw	a5,52(sp)
    4b8c:	874e                	mv	a4,s3
    4b8e:	40fb07b3          	sub	a5,s6,a5
    4b92:	0009d363          	bgez	s3,4b98 <_printf_float+0x3b4>
    4b96:	4701                	li	a4,0
    4b98:	8f99                	sub	a5,a5,a4
    4b9a:	eaf95ae3          	bge	s2,a5,4a4e <_printf_float+0x26a>
    4b9e:	4572                	lw	a0,28(sp)
    4ba0:	4685                	li	a3,1
    4ba2:	865e                	mv	a2,s7
    4ba4:	85d2                	mv	a1,s4
    4ba6:	9a82                	jalr	s5
    4ba8:	d38504e3          	beq	a0,s8,48d0 <_printf_float+0xec>
    4bac:	0905                	add	s2,s2,1
    4bae:	bff1                	j	4b8a <_printf_float+0x3a6>
    4bb0:	4572                	lw	a0,28(sp)
    4bb2:	86ce                	mv	a3,s3
    4bb4:	864a                	mv	a2,s2
    4bb6:	85d2                	mv	a1,s4
    4bb8:	9a82                	jalr	s5
    4bba:	57fd                	li	a5,-1
    4bbc:	f8f515e3          	bne	a0,a5,4b46 <_printf_float+0x362>
    4bc0:	bb01                	j	48d0 <_printf_float+0xec>
    4bc2:	4572                	lw	a0,28(sp)
    4bc4:	4685                	li	a3,1
    4bc6:	866a                	mv	a2,s10
    4bc8:	85d2                	mv	a1,s4
    4bca:	9a82                	jalr	s5
    4bcc:	d09502e3          	beq	a0,s1,48d0 <_printf_float+0xec>
    4bd0:	0d85                	add	s11,s11,1
    4bd2:	bfb5                	j	4b4e <_printf_float+0x36a>
    4bd4:	4572                	lw	a0,28(sp)
    4bd6:	86e2                	mv	a3,s8
    4bd8:	8666                	mv	a2,s9
    4bda:	85d2                	mv	a1,s4
    4bdc:	9a82                	jalr	s5
    4bde:	57fd                	li	a5,-1
    4be0:	f8f517e3          	bne	a0,a5,4b6e <_printf_float+0x38a>
    4be4:	b1f5                	j	48d0 <_printf_float+0xec>
    4be6:	4572                	lw	a0,28(sp)
    4be8:	86ce                	mv	a3,s3
    4bea:	01790633          	add	a2,s2,s7
    4bee:	85d2                	mv	a1,s4
    4bf0:	9a82                	jalr	s5
    4bf2:	57fd                	li	a5,-1
    4bf4:	f8f517e3          	bne	a0,a5,4b82 <_printf_float+0x39e>
    4bf8:	b9e1                	j	48d0 <_printf_float+0xec>
    4bfa:	5b62                	lw	s6,56(sp)
    4bfc:	4705                	li	a4,1
    4bfe:	4685                	li	a3,1
    4c00:	864a                	mv	a2,s2
    4c02:	01674463          	blt	a4,s6,4c0a <_printf_float+0x426>
    4c06:	8b85                	and	a5,a5,1
    4c08:	cb8d                	beqz	a5,4c3a <_printf_float+0x456>
    4c0a:	4572                	lw	a0,28(sp)
    4c0c:	85d2                	mv	a1,s4
    4c0e:	5bfd                	li	s7,-1
    4c10:	9a82                	jalr	s5
    4c12:	cb750fe3          	beq	a0,s7,48d0 <_printf_float+0xec>
    4c16:	4572                	lw	a0,28(sp)
    4c18:	86e2                	mv	a3,s8
    4c1a:	8666                	mv	a2,s9
    4c1c:	85d2                	mv	a1,s4
    4c1e:	9a82                	jalr	s5
    4c20:	cb7508e3          	beq	a0,s7,48d0 <_printf_float+0xec>
    4c24:	4428                	lw	a0,72(s0)
    4c26:	446c                	lw	a1,76(s0)
    4c28:	4601                	li	a2,0
    4c2a:	4681                	li	a3,0
    4c2c:	1b7d                	add	s6,s6,-1
    4c2e:	e32fd0ef          	jal	2260 <__eqdf2>
    4c32:	c905                	beqz	a0,4c62 <_printf_float+0x47e>
    4c34:	86da                	mv	a3,s6
    4c36:	00190613          	add	a2,s2,1
    4c3a:	4572                	lw	a0,28(sp)
    4c3c:	85d2                	mv	a1,s4
    4c3e:	9a82                	jalr	s5
    4c40:	01751d63          	bne	a0,s7,4c5a <_printf_float+0x476>
    4c44:	b171                	j	48d0 <_printf_float+0xec>
    4c46:	4572                	lw	a0,28(sp)
    4c48:	4685                	li	a3,1
    4c4a:	865e                	mv	a2,s7
    4c4c:	85d2                	mv	a1,s4
    4c4e:	9a82                	jalr	s5
    4c50:	c98500e3          	beq	a0,s8,48d0 <_printf_float+0xec>
    4c54:	0905                	add	s2,s2,1
    4c56:	ff6948e3          	blt	s2,s6,4c46 <_printf_float+0x462>
    4c5a:	86ce                	mv	a3,s3
    4c5c:	05040613          	add	a2,s0,80
    4c60:	bd5d                	j	4b16 <_printf_float+0x332>
    4c62:	4901                	li	s2,0
    4c64:	01a40b93          	add	s7,s0,26
    4c68:	5c7d                	li	s8,-1
    4c6a:	b7f5                	j	4c56 <_printf_float+0x472>
    4c6c:	4572                	lw	a0,28(sp)
    4c6e:	4685                	li	a3,1
    4c70:	864e                	mv	a2,s3
    4c72:	85d2                	mv	a1,s4
    4c74:	9a82                	jalr	s5
    4c76:	c5650de3          	beq	a0,s6,48d0 <_printf_float+0xec>
    4c7a:	0905                	add	s2,s2,1
    4c7c:	445c                	lw	a5,12(s0)
    4c7e:	5772                	lw	a4,60(sp)
    4c80:	8f99                	sub	a5,a5,a4
    4c82:	fef945e3          	blt	s2,a5,4c6c <_printf_float+0x488>
    4c86:	bbc1                	j	4a56 <_printf_float+0x272>
    4c88:	4901                	li	s2,0
    4c8a:	01940993          	add	s3,s0,25
    4c8e:	5b7d                	li	s6,-1
    4c90:	b7f5                	j	4c7c <_printf_float+0x498>

00004c92 <_printf_common>:
    4c92:	7179                	add	sp,sp,-48
    4c94:	ca56                	sw	s5,20(sp)
    4c96:	499c                	lw	a5,16(a1)
    4c98:	8aba                	mv	s5,a4
    4c9a:	4598                	lw	a4,8(a1)
    4c9c:	d422                	sw	s0,40(sp)
    4c9e:	d04a                	sw	s2,32(sp)
    4ca0:	ce4e                	sw	s3,28(sp)
    4ca2:	cc52                	sw	s4,24(sp)
    4ca4:	d606                	sw	ra,44(sp)
    4ca6:	d226                	sw	s1,36(sp)
    4ca8:	c85a                	sw	s6,16(sp)
    4caa:	c65e                	sw	s7,12(sp)
    4cac:	89aa                	mv	s3,a0
    4cae:	842e                	mv	s0,a1
    4cb0:	8932                	mv	s2,a2
    4cb2:	8a36                	mv	s4,a3
    4cb4:	00e7d363          	bge	a5,a4,4cba <_printf_common+0x28>
    4cb8:	87ba                	mv	a5,a4
    4cba:	00f92023          	sw	a5,0(s2)
    4cbe:	04344703          	lbu	a4,67(s0)
    4cc2:	c701                	beqz	a4,4cca <_printf_common+0x38>
    4cc4:	0785                	add	a5,a5,1
    4cc6:	00f92023          	sw	a5,0(s2)
    4cca:	401c                	lw	a5,0(s0)
    4ccc:	0207f793          	and	a5,a5,32
    4cd0:	c791                	beqz	a5,4cdc <_printf_common+0x4a>
    4cd2:	00092783          	lw	a5,0(s2)
    4cd6:	0789                	add	a5,a5,2
    4cd8:	00f92023          	sw	a5,0(s2)
    4cdc:	4004                	lw	s1,0(s0)
    4cde:	8899                	and	s1,s1,6
    4ce0:	e891                	bnez	s1,4cf4 <_printf_common+0x62>
    4ce2:	01940b13          	add	s6,s0,25
    4ce6:	5bfd                	li	s7,-1
    4ce8:	445c                	lw	a5,12(s0)
    4cea:	00092703          	lw	a4,0(s2)
    4cee:	8f99                	sub	a5,a5,a4
    4cf0:	04f4cc63          	blt	s1,a5,4d48 <_printf_common+0xb6>
    4cf4:	04344783          	lbu	a5,67(s0)
    4cf8:	00f036b3          	snez	a3,a5
    4cfc:	401c                	lw	a5,0(s0)
    4cfe:	0207f793          	and	a5,a5,32
    4d02:	eba5                	bnez	a5,4d72 <_printf_common+0xe0>
    4d04:	04340613          	add	a2,s0,67
    4d08:	85d2                	mv	a1,s4
    4d0a:	854e                	mv	a0,s3
    4d0c:	9a82                	jalr	s5
    4d0e:	57fd                	li	a5,-1
    4d10:	04f50363          	beq	a0,a5,4d56 <_printf_common+0xc4>
    4d14:	401c                	lw	a5,0(s0)
    4d16:	4711                	li	a4,4
    4d18:	4481                	li	s1,0
    4d1a:	8b99                	and	a5,a5,6
    4d1c:	00e79963          	bne	a5,a4,4d2e <_printf_common+0x9c>
    4d20:	4444                	lw	s1,12(s0)
    4d22:	00092783          	lw	a5,0(s2)
    4d26:	8c9d                	sub	s1,s1,a5
    4d28:	0004d363          	bgez	s1,4d2e <_printf_common+0x9c>
    4d2c:	4481                	li	s1,0
    4d2e:	441c                	lw	a5,8(s0)
    4d30:	4818                	lw	a4,16(s0)
    4d32:	00f75463          	bge	a4,a5,4d3a <_printf_common+0xa8>
    4d36:	8f99                	sub	a5,a5,a4
    4d38:	94be                	add	s1,s1,a5
    4d3a:	4901                	li	s2,0
    4d3c:	0469                	add	s0,s0,26
    4d3e:	5b7d                	li	s6,-1
    4d40:	05249863          	bne	s1,s2,4d90 <_printf_common+0xfe>
    4d44:	4501                	li	a0,0
    4d46:	a809                	j	4d58 <_printf_common+0xc6>
    4d48:	4685                	li	a3,1
    4d4a:	865a                	mv	a2,s6
    4d4c:	85d2                	mv	a1,s4
    4d4e:	854e                	mv	a0,s3
    4d50:	9a82                	jalr	s5
    4d52:	01751e63          	bne	a0,s7,4d6e <_printf_common+0xdc>
    4d56:	557d                	li	a0,-1
    4d58:	50b2                	lw	ra,44(sp)
    4d5a:	5422                	lw	s0,40(sp)
    4d5c:	5492                	lw	s1,36(sp)
    4d5e:	5902                	lw	s2,32(sp)
    4d60:	49f2                	lw	s3,28(sp)
    4d62:	4a62                	lw	s4,24(sp)
    4d64:	4ad2                	lw	s5,20(sp)
    4d66:	4b42                	lw	s6,16(sp)
    4d68:	4bb2                	lw	s7,12(sp)
    4d6a:	6145                	add	sp,sp,48
    4d6c:	8082                	ret
    4d6e:	0485                	add	s1,s1,1
    4d70:	bfa5                	j	4ce8 <_printf_common+0x56>
    4d72:	00d40733          	add	a4,s0,a3
    4d76:	03000613          	li	a2,48
    4d7a:	04c701a3          	sb	a2,67(a4)
    4d7e:	04544703          	lbu	a4,69(s0)
    4d82:	00168793          	add	a5,a3,1
    4d86:	97a2                	add	a5,a5,s0
    4d88:	0689                	add	a3,a3,2
    4d8a:	04e781a3          	sb	a4,67(a5)
    4d8e:	bf9d                	j	4d04 <_printf_common+0x72>
    4d90:	4685                	li	a3,1
    4d92:	8622                	mv	a2,s0
    4d94:	85d2                	mv	a1,s4
    4d96:	854e                	mv	a0,s3
    4d98:	9a82                	jalr	s5
    4d9a:	fb650ee3          	beq	a0,s6,4d56 <_printf_common+0xc4>
    4d9e:	0905                	add	s2,s2,1
    4da0:	b745                	j	4d40 <_printf_common+0xae>

00004da2 <_printf_i>:
    4da2:	7179                	add	sp,sp,-48
    4da4:	d422                	sw	s0,40(sp)
    4da6:	d04a                	sw	s2,32(sp)
    4da8:	ce4e                	sw	s3,28(sp)
    4daa:	cc52                	sw	s4,24(sp)
    4dac:	d606                	sw	ra,44(sp)
    4dae:	d226                	sw	s1,36(sp)
    4db0:	ca56                	sw	s5,20(sp)
    4db2:	c85a                	sw	s6,16(sp)
    4db4:	8a36                	mv	s4,a3
    4db6:	0185c683          	lbu	a3,24(a1)
    4dba:	07800793          	li	a5,120
    4dbe:	892a                	mv	s2,a0
    4dc0:	842e                	mv	s0,a1
    4dc2:	89b2                	mv	s3,a2
    4dc4:	00d7ee63          	bltu	a5,a3,4de0 <_printf_i+0x3e>
    4dc8:	06200793          	li	a5,98
    4dcc:	04358613          	add	a2,a1,67
    4dd0:	00d7ed63          	bltu	a5,a3,4dea <_printf_i+0x48>
    4dd4:	1a068763          	beqz	a3,4f82 <_printf_i+0x1e0>
    4dd8:	05800793          	li	a5,88
    4ddc:	16f68463          	beq	a3,a5,4f44 <_printf_i+0x1a2>
    4de0:	04240493          	add	s1,s0,66
    4de4:	04d40123          	sb	a3,66(s0)
    4de8:	a805                	j	4e18 <_printf_i+0x76>
    4dea:	f9d68793          	add	a5,a3,-99
    4dee:	0ff7f793          	zext.b	a5,a5
    4df2:	45d5                	li	a1,21
    4df4:	fef5e6e3          	bltu	a1,a5,4de0 <_printf_i+0x3e>
    4df8:	65a9                	lui	a1,0xa
    4dfa:	078a                	sll	a5,a5,0x2
    4dfc:	f2458593          	add	a1,a1,-220 # 9f24 <s_wdgs+0x2d8>
    4e00:	97ae                	add	a5,a5,a1
    4e02:	439c                	lw	a5,0(a5)
    4e04:	8782                	jr	a5
    4e06:	431c                	lw	a5,0(a4)
    4e08:	04240493          	add	s1,s0,66
    4e0c:	00478693          	add	a3,a5,4
    4e10:	439c                	lw	a5,0(a5)
    4e12:	c314                	sw	a3,0(a4)
    4e14:	04f40123          	sb	a5,66(s0)
    4e18:	4785                	li	a5,1
    4e1a:	a271                	j	4fa6 <_printf_i+0x204>
    4e1c:	401c                	lw	a5,0(s0)
    4e1e:	4308                	lw	a0,0(a4)
    4e20:	0807f693          	and	a3,a5,128
    4e24:	00450593          	add	a1,a0,4
    4e28:	c285                	beqz	a3,4e48 <_printf_i+0xa6>
    4e2a:	411c                	lw	a5,0(a0)
    4e2c:	c30c                	sw	a1,0(a4)
    4e2e:	6829                	lui	a6,0xa
    4e30:	0007d863          	bgez	a5,4e40 <_printf_i+0x9e>
    4e34:	02d00713          	li	a4,45
    4e38:	40f007b3          	neg	a5,a5
    4e3c:	04e401a3          	sb	a4,67(s0)
    4e40:	d9880813          	add	a6,a6,-616 # 9d98 <s_wdgs+0x14c>
    4e44:	4729                	li	a4,10
    4e46:	a089                	j	4e88 <_printf_i+0xe6>
    4e48:	0407f693          	and	a3,a5,64
    4e4c:	411c                	lw	a5,0(a0)
    4e4e:	c30c                	sw	a1,0(a4)
    4e50:	def9                	beqz	a3,4e2e <_printf_i+0x8c>
    4e52:	07c2                	sll	a5,a5,0x10
    4e54:	87c1                	sra	a5,a5,0x10
    4e56:	bfe1                	j	4e2e <_printf_i+0x8c>
    4e58:	4008                	lw	a0,0(s0)
    4e5a:	430c                	lw	a1,0(a4)
    4e5c:	08057813          	and	a6,a0,128
    4e60:	419c                	lw	a5,0(a1)
    4e62:	0591                	add	a1,a1,4
    4e64:	00081763          	bnez	a6,4e72 <_printf_i+0xd0>
    4e68:	04057513          	and	a0,a0,64
    4e6c:	c119                	beqz	a0,4e72 <_printf_i+0xd0>
    4e6e:	07c2                	sll	a5,a5,0x10
    4e70:	83c1                	srl	a5,a5,0x10
    4e72:	c30c                	sw	a1,0(a4)
    4e74:	6829                	lui	a6,0xa
    4e76:	06f00713          	li	a4,111
    4e7a:	d9880813          	add	a6,a6,-616 # 9d98 <s_wdgs+0x14c>
    4e7e:	0ce69c63          	bne	a3,a4,4f56 <_printf_i+0x1b4>
    4e82:	4721                	li	a4,8
    4e84:	040401a3          	sb	zero,67(s0)
    4e88:	4054                	lw	a3,4(s0)
    4e8a:	c414                	sw	a3,8(s0)
    4e8c:	0006c863          	bltz	a3,4e9c <_printf_i+0xfa>
    4e90:	400c                	lw	a1,0(s0)
    4e92:	8edd                	or	a3,a3,a5
    4e94:	84b2                	mv	s1,a2
    4e96:	99ed                	and	a1,a1,-5
    4e98:	c00c                	sw	a1,0(s0)
    4e9a:	ce99                	beqz	a3,4eb8 <_printf_i+0x116>
    4e9c:	84b2                	mv	s1,a2
    4e9e:	02e7f6b3          	remu	a3,a5,a4
    4ea2:	14fd                	add	s1,s1,-1
    4ea4:	96c2                	add	a3,a3,a6
    4ea6:	0006c683          	lbu	a3,0(a3)
    4eaa:	00d48023          	sb	a3,0(s1)
    4eae:	86be                	mv	a3,a5
    4eb0:	02e7d7b3          	divu	a5,a5,a4
    4eb4:	fee6f5e3          	bgeu	a3,a4,4e9e <_printf_i+0xfc>
    4eb8:	47a1                	li	a5,8
    4eba:	00f71e63          	bne	a4,a5,4ed6 <_printf_i+0x134>
    4ebe:	401c                	lw	a5,0(s0)
    4ec0:	8b85                	and	a5,a5,1
    4ec2:	cb91                	beqz	a5,4ed6 <_printf_i+0x134>
    4ec4:	4058                	lw	a4,4(s0)
    4ec6:	481c                	lw	a5,16(s0)
    4ec8:	00e7c763          	blt	a5,a4,4ed6 <_printf_i+0x134>
    4ecc:	03000793          	li	a5,48
    4ed0:	fef48fa3          	sb	a5,-1(s1)
    4ed4:	14fd                	add	s1,s1,-1
    4ed6:	8e05                	sub	a2,a2,s1
    4ed8:	c810                	sw	a2,16(s0)
    4eda:	8752                	mv	a4,s4
    4edc:	86ce                	mv	a3,s3
    4ede:	0070                	add	a2,sp,12
    4ee0:	85a2                	mv	a1,s0
    4ee2:	854a                	mv	a0,s2
    4ee4:	337d                	jal	4c92 <_printf_common>
    4ee6:	5afd                	li	s5,-1
    4ee8:	0d551363          	bne	a0,s5,4fae <_printf_i+0x20c>
    4eec:	557d                	li	a0,-1
    4eee:	50b2                	lw	ra,44(sp)
    4ef0:	5422                	lw	s0,40(sp)
    4ef2:	5492                	lw	s1,36(sp)
    4ef4:	5902                	lw	s2,32(sp)
    4ef6:	49f2                	lw	s3,28(sp)
    4ef8:	4a62                	lw	s4,24(sp)
    4efa:	4ad2                	lw	s5,20(sp)
    4efc:	4b42                	lw	s6,16(sp)
    4efe:	6145                	add	sp,sp,48
    4f00:	8082                	ret
    4f02:	401c                	lw	a5,0(s0)
    4f04:	0207e793          	or	a5,a5,32
    4f08:	c01c                	sw	a5,0(s0)
    4f0a:	6829                	lui	a6,0xa
    4f0c:	07800693          	li	a3,120
    4f10:	dac80813          	add	a6,a6,-596 # 9dac <s_wdgs+0x160>
    4f14:	04d402a3          	sb	a3,69(s0)
    4f18:	4014                	lw	a3,0(s0)
    4f1a:	430c                	lw	a1,0(a4)
    4f1c:	0806f513          	and	a0,a3,128
    4f20:	419c                	lw	a5,0(a1)
    4f22:	0591                	add	a1,a1,4
    4f24:	e511                	bnez	a0,4f30 <_printf_i+0x18e>
    4f26:	0406f513          	and	a0,a3,64
    4f2a:	c119                	beqz	a0,4f30 <_printf_i+0x18e>
    4f2c:	07c2                	sll	a5,a5,0x10
    4f2e:	83c1                	srl	a5,a5,0x10
    4f30:	c30c                	sw	a1,0(a4)
    4f32:	0016f713          	and	a4,a3,1
    4f36:	c701                	beqz	a4,4f3e <_printf_i+0x19c>
    4f38:	0206e693          	or	a3,a3,32
    4f3c:	c014                	sw	a3,0(s0)
    4f3e:	c799                	beqz	a5,4f4c <_printf_i+0x1aa>
    4f40:	4741                	li	a4,16
    4f42:	b789                	j	4e84 <_printf_i+0xe2>
    4f44:	6829                	lui	a6,0xa
    4f46:	d9880813          	add	a6,a6,-616 # 9d98 <s_wdgs+0x14c>
    4f4a:	b7e9                	j	4f14 <_printf_i+0x172>
    4f4c:	4018                	lw	a4,0(s0)
    4f4e:	fdf77713          	and	a4,a4,-33
    4f52:	c018                	sw	a4,0(s0)
    4f54:	b7f5                	j	4f40 <_printf_i+0x19e>
    4f56:	4729                	li	a4,10
    4f58:	b735                	j	4e84 <_printf_i+0xe2>
    4f5a:	4014                	lw	a3,0(s0)
    4f5c:	431c                	lw	a5,0(a4)
    4f5e:	484c                	lw	a1,20(s0)
    4f60:	0806f813          	and	a6,a3,128
    4f64:	00478513          	add	a0,a5,4
    4f68:	00080663          	beqz	a6,4f74 <_printf_i+0x1d2>
    4f6c:	c308                	sw	a0,0(a4)
    4f6e:	439c                	lw	a5,0(a5)
    4f70:	c38c                	sw	a1,0(a5)
    4f72:	a801                	j	4f82 <_printf_i+0x1e0>
    4f74:	c308                	sw	a0,0(a4)
    4f76:	0406f693          	and	a3,a3,64
    4f7a:	439c                	lw	a5,0(a5)
    4f7c:	daf5                	beqz	a3,4f70 <_printf_i+0x1ce>
    4f7e:	00b79023          	sh	a1,0(a5)
    4f82:	00042823          	sw	zero,16(s0)
    4f86:	84b2                	mv	s1,a2
    4f88:	bf89                	j	4eda <_printf_i+0x138>
    4f8a:	431c                	lw	a5,0(a4)
    4f8c:	4050                	lw	a2,4(s0)
    4f8e:	4581                	li	a1,0
    4f90:	00478693          	add	a3,a5,4
    4f94:	c314                	sw	a3,0(a4)
    4f96:	4384                	lw	s1,0(a5)
    4f98:	8526                	mv	a0,s1
    4f9a:	198030ef          	jal	8132 <memchr>
    4f9e:	c119                	beqz	a0,4fa4 <_printf_i+0x202>
    4fa0:	8d05                	sub	a0,a0,s1
    4fa2:	c048                	sw	a0,4(s0)
    4fa4:	405c                	lw	a5,4(s0)
    4fa6:	c81c                	sw	a5,16(s0)
    4fa8:	040401a3          	sb	zero,67(s0)
    4fac:	b73d                	j	4eda <_printf_i+0x138>
    4fae:	4814                	lw	a3,16(s0)
    4fb0:	8626                	mv	a2,s1
    4fb2:	85ce                	mv	a1,s3
    4fb4:	854a                	mv	a0,s2
    4fb6:	9a02                	jalr	s4
    4fb8:	f3550ae3          	beq	a0,s5,4eec <_printf_i+0x14a>
    4fbc:	401c                	lw	a5,0(s0)
    4fbe:	8b89                	and	a5,a5,2
    4fc0:	e78d                	bnez	a5,4fea <_printf_i+0x248>
    4fc2:	47b2                	lw	a5,12(sp)
    4fc4:	4448                	lw	a0,12(s0)
    4fc6:	f2f554e3          	bge	a0,a5,4eee <_printf_i+0x14c>
    4fca:	853e                	mv	a0,a5
    4fcc:	b70d                	j	4eee <_printf_i+0x14c>
    4fce:	4685                	li	a3,1
    4fd0:	8656                	mv	a2,s5
    4fd2:	85ce                	mv	a1,s3
    4fd4:	854a                	mv	a0,s2
    4fd6:	9a02                	jalr	s4
    4fd8:	f1650ae3          	beq	a0,s6,4eec <_printf_i+0x14a>
    4fdc:	0485                	add	s1,s1,1
    4fde:	445c                	lw	a5,12(s0)
    4fe0:	4732                	lw	a4,12(sp)
    4fe2:	8f99                	sub	a5,a5,a4
    4fe4:	fef4c5e3          	blt	s1,a5,4fce <_printf_i+0x22c>
    4fe8:	bfe9                	j	4fc2 <_printf_i+0x220>
    4fea:	4481                	li	s1,0
    4fec:	01940a93          	add	s5,s0,25
    4ff0:	5b7d                	li	s6,-1
    4ff2:	b7f5                	j	4fde <_printf_i+0x23c>

00004ff4 <__sfputc_r>:
    4ff4:	461c                	lw	a5,8(a2)
    4ff6:	17fd                	add	a5,a5,-1
    4ff8:	c61c                	sw	a5,8(a2)
    4ffa:	0007da63          	bgez	a5,500e <__sfputc_r+0x1a>
    4ffe:	4e18                	lw	a4,24(a2)
    5000:	00e7c563          	blt	a5,a4,500a <__sfputc_r+0x16>
    5004:	47a9                	li	a5,10
    5006:	00f59463          	bne	a1,a5,500e <__sfputc_r+0x1a>
    500a:	5ac0106f          	j	65b6 <__swbuf_r>
    500e:	421c                	lw	a5,0(a2)
    5010:	852e                	mv	a0,a1
    5012:	00178713          	add	a4,a5,1
    5016:	c218                	sw	a4,0(a2)
    5018:	00b78023          	sb	a1,0(a5)
    501c:	8082                	ret

0000501e <__sfputs_r>:
    501e:	1101                	add	sp,sp,-32
    5020:	cc22                	sw	s0,24(sp)
    5022:	ca26                	sw	s1,20(sp)
    5024:	c84a                	sw	s2,16(sp)
    5026:	c64e                	sw	s3,12(sp)
    5028:	c452                	sw	s4,8(sp)
    502a:	ce06                	sw	ra,28(sp)
    502c:	892a                	mv	s2,a0
    502e:	89ae                	mv	s3,a1
    5030:	8432                	mv	s0,a2
    5032:	00d604b3          	add	s1,a2,a3
    5036:	5a7d                	li	s4,-1
    5038:	00941463          	bne	s0,s1,5040 <__sfputs_r+0x22>
    503c:	4501                	li	a0,0
    503e:	a809                	j	5050 <__sfputs_r+0x32>
    5040:	00044583          	lbu	a1,0(s0)
    5044:	864e                	mv	a2,s3
    5046:	854a                	mv	a0,s2
    5048:	3775                	jal	4ff4 <__sfputc_r>
    504a:	0405                	add	s0,s0,1
    504c:	ff4516e3          	bne	a0,s4,5038 <__sfputs_r+0x1a>
    5050:	40f2                	lw	ra,28(sp)
    5052:	4462                	lw	s0,24(sp)
    5054:	44d2                	lw	s1,20(sp)
    5056:	4942                	lw	s2,16(sp)
    5058:	49b2                	lw	s3,12(sp)
    505a:	4a22                	lw	s4,8(sp)
    505c:	6105                	add	sp,sp,32
    505e:	8082                	ret

00005060 <_vfiprintf_r>:
    5060:	7171                	add	sp,sp,-176
    5062:	d522                	sw	s0,168(sp)
    5064:	d326                	sw	s1,164(sp)
    5066:	d14a                	sw	s2,160(sp)
    5068:	cf4e                	sw	s3,156(sp)
    506a:	d706                	sw	ra,172(sp)
    506c:	cd52                	sw	s4,152(sp)
    506e:	cb56                	sw	s5,148(sp)
    5070:	c95a                	sw	s6,144(sp)
    5072:	c75e                	sw	s7,140(sp)
    5074:	c562                	sw	s8,136(sp)
    5076:	c366                	sw	s9,132(sp)
    5078:	c16a                	sw	s10,128(sp)
    507a:	deee                	sw	s11,124(sp)
    507c:	89aa                	mv	s3,a0
    507e:	84ae                	mv	s1,a1
    5080:	8932                	mv	s2,a2
    5082:	8436                	mv	s0,a3
    5084:	c509                	beqz	a0,508e <_vfiprintf_r+0x2e>
    5086:	4d1c                	lw	a5,24(a0)
    5088:	e399                	bnez	a5,508e <_vfiprintf_r+0x2e>
    508a:	662020ef          	jal	76ec <__sinit>
    508e:	67a9                	lui	a5,0xa
    5090:	19c78793          	add	a5,a5,412 # a19c <__sf_fake_stdin>
    5094:	0ef49263          	bne	s1,a5,5178 <_vfiprintf_r+0x118>
    5098:	0049a483          	lw	s1,4(s3)
    509c:	00c4d783          	lhu	a5,12(s1)
    50a0:	8ba1                	and	a5,a5,8
    50a2:	0e078b63          	beqz	a5,5198 <_vfiprintf_r+0x138>
    50a6:	489c                	lw	a5,16(s1)
    50a8:	0e078863          	beqz	a5,5198 <_vfiprintf_r+0x138>
    50ac:	02000793          	li	a5,32
    50b0:	02f104a3          	sb	a5,41(sp)
    50b4:	6a91                	lui	s5,0x4
    50b6:	03000793          	li	a5,48
    50ba:	d202                	sw	zero,36(sp)
    50bc:	02f10523          	sb	a5,42(sp)
    50c0:	c622                	sw	s0,12(sp)
    50c2:	02500c93          	li	s9,37
    50c6:	6b29                	lui	s6,0xa
    50c8:	6ba9                	lui	s7,0xa
    50ca:	6d29                	lui	s10,0xa
    50cc:	6c15                	lui	s8,0x5
    50ce:	7e4a8a93          	add	s5,s5,2020 # 47e4 <_printf_float>
    50d2:	844a                	mv	s0,s2
    50d4:	00044783          	lbu	a5,0(s0)
    50d8:	c399                	beqz	a5,50de <_vfiprintf_r+0x7e>
    50da:	0f979563          	bne	a5,s9,51c4 <_vfiprintf_r+0x164>
    50de:	41240db3          	sub	s11,s0,s2
    50e2:	01240d63          	beq	s0,s2,50fc <_vfiprintf_r+0x9c>
    50e6:	86ee                	mv	a3,s11
    50e8:	864a                	mv	a2,s2
    50ea:	85a6                	mv	a1,s1
    50ec:	854e                	mv	a0,s3
    50ee:	3f05                	jal	501e <__sfputs_r>
    50f0:	57fd                	li	a5,-1
    50f2:	1ef50163          	beq	a0,a5,52d4 <_vfiprintf_r+0x274>
    50f6:	5792                	lw	a5,36(sp)
    50f8:	97ee                	add	a5,a5,s11
    50fa:	d23e                	sw	a5,36(sp)
    50fc:	00044783          	lbu	a5,0(s0)
    5100:	1c078a63          	beqz	a5,52d4 <_vfiprintf_r+0x274>
    5104:	57fd                	li	a5,-1
    5106:	00140913          	add	s2,s0,1
    510a:	c802                	sw	zero,16(sp)
    510c:	ce02                	sw	zero,28(sp)
    510e:	ca3e                	sw	a5,20(sp)
    5110:	cc02                	sw	zero,24(sp)
    5112:	040109a3          	sb	zero,83(sp)
    5116:	d482                	sw	zero,104(sp)
    5118:	4d85                	li	s11,1
    511a:	00094583          	lbu	a1,0(s2)
    511e:	4615                	li	a2,5
    5120:	dc0b0513          	add	a0,s6,-576 # 9dc0 <s_wdgs+0x174>
    5124:	00e030ef          	jal	8132 <memchr>
    5128:	47c2                	lw	a5,16(sp)
    512a:	00190413          	add	s0,s2,1
    512e:	ed49                	bnez	a0,51c8 <_vfiprintf_r+0x168>
    5130:	0107f713          	and	a4,a5,16
    5134:	c709                	beqz	a4,513e <_vfiprintf_r+0xde>
    5136:	02000713          	li	a4,32
    513a:	04e109a3          	sb	a4,83(sp)
    513e:	0087f713          	and	a4,a5,8
    5142:	c709                	beqz	a4,514c <_vfiprintf_r+0xec>
    5144:	02b00713          	li	a4,43
    5148:	04e109a3          	sb	a4,83(sp)
    514c:	00094683          	lbu	a3,0(s2)
    5150:	02a00713          	li	a4,42
    5154:	08e68363          	beq	a3,a4,51da <_vfiprintf_r+0x17a>
    5158:	47f2                	lw	a5,28(sp)
    515a:	844a                	mv	s0,s2
    515c:	4681                	li	a3,0
    515e:	4625                	li	a2,9
    5160:	4529                	li	a0,10
    5162:	00044703          	lbu	a4,0(s0)
    5166:	00140593          	add	a1,s0,1
    516a:	fd070713          	add	a4,a4,-48
    516e:	0ae67c63          	bgeu	a2,a4,5226 <_vfiprintf_r+0x1c6>
    5172:	cea5                	beqz	a3,51ea <_vfiprintf_r+0x18a>
    5174:	ce3e                	sw	a5,28(sp)
    5176:	a895                	j	51ea <_vfiprintf_r+0x18a>
    5178:	67a9                	lui	a5,0xa
    517a:	17c78793          	add	a5,a5,380 # a17c <__sf_fake_stdout>
    517e:	00f49563          	bne	s1,a5,5188 <_vfiprintf_r+0x128>
    5182:	0089a483          	lw	s1,8(s3)
    5186:	bf19                	j	509c <_vfiprintf_r+0x3c>
    5188:	67a9                	lui	a5,0xa
    518a:	15c78793          	add	a5,a5,348 # a15c <__sf_fake_stderr>
    518e:	f0f497e3          	bne	s1,a5,509c <_vfiprintf_r+0x3c>
    5192:	00c9a483          	lw	s1,12(s3)
    5196:	b719                	j	509c <_vfiprintf_r+0x3c>
    5198:	85a6                	mv	a1,s1
    519a:	854e                	mv	a0,s3
    519c:	4da010ef          	jal	6676 <__swsetup_r>
    51a0:	f00506e3          	beqz	a0,50ac <_vfiprintf_r+0x4c>
    51a4:	557d                	li	a0,-1
    51a6:	50ba                	lw	ra,172(sp)
    51a8:	542a                	lw	s0,168(sp)
    51aa:	549a                	lw	s1,164(sp)
    51ac:	590a                	lw	s2,160(sp)
    51ae:	49fa                	lw	s3,156(sp)
    51b0:	4a6a                	lw	s4,152(sp)
    51b2:	4ada                	lw	s5,148(sp)
    51b4:	4b4a                	lw	s6,144(sp)
    51b6:	4bba                	lw	s7,140(sp)
    51b8:	4c2a                	lw	s8,136(sp)
    51ba:	4c9a                	lw	s9,132(sp)
    51bc:	4d0a                	lw	s10,128(sp)
    51be:	5df6                	lw	s11,124(sp)
    51c0:	614d                	add	sp,sp,176
    51c2:	8082                	ret
    51c4:	0405                	add	s0,s0,1
    51c6:	b739                	j	50d4 <_vfiprintf_r+0x74>
    51c8:	dc0b0713          	add	a4,s6,-576
    51cc:	8d19                	sub	a0,a0,a4
    51ce:	00ad9533          	sll	a0,s11,a0
    51d2:	8fc9                	or	a5,a5,a0
    51d4:	c83e                	sw	a5,16(sp)
    51d6:	8922                	mv	s2,s0
    51d8:	b789                	j	511a <_vfiprintf_r+0xba>
    51da:	4732                	lw	a4,12(sp)
    51dc:	00470693          	add	a3,a4,4
    51e0:	4318                	lw	a4,0(a4)
    51e2:	c636                	sw	a3,12(sp)
    51e4:	02074a63          	bltz	a4,5218 <_vfiprintf_r+0x1b8>
    51e8:	ce3a                	sw	a4,28(sp)
    51ea:	00044703          	lbu	a4,0(s0)
    51ee:	02e00793          	li	a5,46
    51f2:	04f71f63          	bne	a4,a5,5250 <_vfiprintf_r+0x1f0>
    51f6:	00144703          	lbu	a4,1(s0)
    51fa:	02a00793          	li	a5,42
    51fe:	02f71a63          	bne	a4,a5,5232 <_vfiprintf_r+0x1d2>
    5202:	47b2                	lw	a5,12(sp)
    5204:	0409                	add	s0,s0,2
    5206:	00478713          	add	a4,a5,4
    520a:	439c                	lw	a5,0(a5)
    520c:	c63a                	sw	a4,12(sp)
    520e:	0007d363          	bgez	a5,5214 <_vfiprintf_r+0x1b4>
    5212:	57fd                	li	a5,-1
    5214:	ca3e                	sw	a5,20(sp)
    5216:	a82d                	j	5250 <_vfiprintf_r+0x1f0>
    5218:	40e00733          	neg	a4,a4
    521c:	0027e793          	or	a5,a5,2
    5220:	ce3a                	sw	a4,28(sp)
    5222:	c83e                	sw	a5,16(sp)
    5224:	b7d9                	j	51ea <_vfiprintf_r+0x18a>
    5226:	02a787b3          	mul	a5,a5,a0
    522a:	842e                	mv	s0,a1
    522c:	4685                	li	a3,1
    522e:	97ba                	add	a5,a5,a4
    5230:	bf0d                	j	5162 <_vfiprintf_r+0x102>
    5232:	0405                	add	s0,s0,1
    5234:	ca02                	sw	zero,20(sp)
    5236:	4681                	li	a3,0
    5238:	4781                	li	a5,0
    523a:	4625                	li	a2,9
    523c:	4529                	li	a0,10
    523e:	00044703          	lbu	a4,0(s0)
    5242:	00140593          	add	a1,s0,1
    5246:	fd070713          	add	a4,a4,-48
    524a:	04e67f63          	bgeu	a2,a4,52a8 <_vfiprintf_r+0x248>
    524e:	f2f9                	bnez	a3,5214 <_vfiprintf_r+0x1b4>
    5250:	00044583          	lbu	a1,0(s0)
    5254:	460d                	li	a2,3
    5256:	dc8b8513          	add	a0,s7,-568 # 9dc8 <s_wdgs+0x17c>
    525a:	6d9020ef          	jal	8132 <memchr>
    525e:	cd01                	beqz	a0,5276 <_vfiprintf_r+0x216>
    5260:	dc8b8793          	add	a5,s7,-568
    5264:	8d1d                	sub	a0,a0,a5
    5266:	47c2                	lw	a5,16(sp)
    5268:	04000713          	li	a4,64
    526c:	00a71733          	sll	a4,a4,a0
    5270:	8fd9                	or	a5,a5,a4
    5272:	0405                	add	s0,s0,1
    5274:	c83e                	sw	a5,16(sp)
    5276:	00044583          	lbu	a1,0(s0)
    527a:	4619                	li	a2,6
    527c:	dccd0513          	add	a0,s10,-564 # 9dcc <s_wdgs+0x180>
    5280:	00140913          	add	s2,s0,1
    5284:	02b10423          	sb	a1,40(sp)
    5288:	6ab020ef          	jal	8132 <memchr>
    528c:	cd21                	beqz	a0,52e4 <_vfiprintf_r+0x284>
    528e:	020a9763          	bnez	s5,52bc <_vfiprintf_r+0x25c>
    5292:	4742                	lw	a4,16(sp)
    5294:	47b2                	lw	a5,12(sp)
    5296:	10077713          	and	a4,a4,256
    529a:	cf09                	beqz	a4,52b4 <_vfiprintf_r+0x254>
    529c:	0791                	add	a5,a5,4
    529e:	c63e                	sw	a5,12(sp)
    52a0:	5792                	lw	a5,36(sp)
    52a2:	97d2                	add	a5,a5,s4
    52a4:	d23e                	sw	a5,36(sp)
    52a6:	b535                	j	50d2 <_vfiprintf_r+0x72>
    52a8:	02a787b3          	mul	a5,a5,a0
    52ac:	842e                	mv	s0,a1
    52ae:	4685                	li	a3,1
    52b0:	97ba                	add	a5,a5,a4
    52b2:	b771                	j	523e <_vfiprintf_r+0x1de>
    52b4:	079d                	add	a5,a5,7
    52b6:	9be1                	and	a5,a5,-8
    52b8:	07a1                	add	a5,a5,8
    52ba:	b7d5                	j	529e <_vfiprintf_r+0x23e>
    52bc:	0078                	add	a4,sp,12
    52be:	01ec0693          	add	a3,s8,30 # 501e <__sfputs_r>
    52c2:	8626                	mv	a2,s1
    52c4:	080c                	add	a1,sp,16
    52c6:	854e                	mv	a0,s3
    52c8:	d1cff0ef          	jal	47e4 <_printf_float>
    52cc:	57fd                	li	a5,-1
    52ce:	8a2a                	mv	s4,a0
    52d0:	fcf518e3          	bne	a0,a5,52a0 <_vfiprintf_r+0x240>
    52d4:	00c4d783          	lhu	a5,12(s1)
    52d8:	0407f793          	and	a5,a5,64
    52dc:	ec0794e3          	bnez	a5,51a4 <_vfiprintf_r+0x144>
    52e0:	5512                	lw	a0,36(sp)
    52e2:	b5d1                	j	51a6 <_vfiprintf_r+0x146>
    52e4:	0078                	add	a4,sp,12
    52e6:	01ec0693          	add	a3,s8,30
    52ea:	8626                	mv	a2,s1
    52ec:	080c                	add	a1,sp,16
    52ee:	854e                	mv	a0,s3
    52f0:	ab3ff0ef          	jal	4da2 <_printf_i>
    52f4:	bfe1                	j	52cc <_vfiprintf_r+0x26c>

000052f6 <_scanf_float>:
    52f6:	459c                	lw	a5,8(a1)
    52f8:	711d                	add	sp,sp,-96
    52fa:	cca2                	sw	s0,88(sp)
    52fc:	c6ce                	sw	s3,76(sp)
    52fe:	c2d6                	sw	s5,68(sp)
    5300:	c0da                	sw	s6,64(sp)
    5302:	89b2                	mv	s3,a2
    5304:	ce86                	sw	ra,92(sp)
    5306:	caa6                	sw	s1,84(sp)
    5308:	c8ca                	sw	s2,80(sp)
    530a:	c4d2                	sw	s4,72(sp)
    530c:	de5e                	sw	s7,60(sp)
    530e:	dc62                	sw	s8,56(sp)
    5310:	da66                	sw	s9,52(sp)
    5312:	d86a                	sw	s10,48(sp)
    5314:	d66e                	sw	s11,44(sp)
    5316:	c42a                	sw	a0,8(sp)
    5318:	fff78613          	add	a2,a5,-1
    531c:	15c00713          	li	a4,348
    5320:	842e                	mv	s0,a1
    5322:	8b36                	mv	s6,a3
    5324:	4a81                	li	s5,0
    5326:	00c77763          	bgeu	a4,a2,5334 <_scanf_float+0x3e>
    532a:	ea378a93          	add	s5,a5,-349
    532e:	15d00793          	li	a5,349
    5332:	c59c                	sw	a5,8(a1)
    5334:	401c                	lw	a5,0(s0)
    5336:	01c40b93          	add	s7,s0,28
    533a:	6629                	lui	a2,0xa
    533c:	7807e793          	or	a5,a5,1920
    5340:	6829                	lui	a6,0xa
    5342:	68a9                	lui	a7,0xa
    5344:	c01c                	sw	a5,0(s0)
    5346:	84de                	mv	s1,s7
    5348:	4901                	li	s2,0
    534a:	4d81                	li	s11,0
    534c:	4d01                	li	s10,0
    534e:	4c81                	li	s9,0
    5350:	4a01                	li	s4,0
    5352:	4c01                	li	s8,0
    5354:	04e00313          	li	t1,78
    5358:	06e00e13          	li	t3,110
    535c:	f7c60613          	add	a2,a2,-132 # 9f7c <s_wdgs+0x330>
    5360:	f7c80813          	add	a6,a6,-132 # 9f7c <s_wdgs+0x330>
    5364:	fb488893          	add	a7,a7,-76 # 9fb4 <s_wdgs+0x368>
    5368:	440c                	lw	a1,8(s0)
    536a:	c195                	beqz	a1,538e <_scanf_float+0x98>
    536c:	0009a783          	lw	a5,0(s3)
    5370:	0007c783          	lbu	a5,0(a5)
    5374:	08f36263          	bltu	t1,a5,53f8 <_scanf_float+0x102>
    5378:	04000713          	li	a4,64
    537c:	06f76063          	bltu	a4,a5,53dc <_scanf_float+0xe6>
    5380:	fd578713          	add	a4,a5,-43
    5384:	0ff77713          	zext.b	a4,a4
    5388:	4539                	li	a0,14
    538a:	06e57363          	bgeu	a0,a4,53f0 <_scanf_float+0xfa>
    538e:	000a0663          	beqz	s4,539a <_scanf_float+0xa4>
    5392:	401c                	lw	a5,0(s0)
    5394:	eff7f793          	and	a5,a5,-257
    5398:	c01c                	sw	a5,0(s0)
    539a:	1dfd                	add	s11,s11,-1
    539c:	4785                	li	a5,1
    539e:	21b7e563          	bltu	a5,s11,55a8 <_scanf_float+0x2b2>
    53a2:	1e9be763          	bltu	s7,s1,5590 <_scanf_float+0x29a>
    53a6:	4505                	li	a0,1
    53a8:	40f6                	lw	ra,92(sp)
    53aa:	4466                	lw	s0,88(sp)
    53ac:	44d6                	lw	s1,84(sp)
    53ae:	4946                	lw	s2,80(sp)
    53b0:	49b6                	lw	s3,76(sp)
    53b2:	4a26                	lw	s4,72(sp)
    53b4:	4a96                	lw	s5,68(sp)
    53b6:	4b06                	lw	s6,64(sp)
    53b8:	5bf2                	lw	s7,60(sp)
    53ba:	5c62                	lw	s8,56(sp)
    53bc:	5cd2                	lw	s9,52(sp)
    53be:	5d42                	lw	s10,48(sp)
    53c0:	5db2                	lw	s11,44(sp)
    53c2:	6125                	add	sp,sp,96
    53c4:	8082                	ret
    53c6:	f9f78713          	add	a4,a5,-97
    53ca:	0ff77713          	zext.b	a4,a4
    53ce:	45b5                	li	a1,13
    53d0:	fae5efe3          	bltu	a1,a4,538e <_scanf_float+0x98>
    53d4:	070a                	sll	a4,a4,0x2
    53d6:	9732                	add	a4,a4,a2
    53d8:	4318                	lw	a4,0(a4)
    53da:	8702                	jr	a4
    53dc:	fbf78713          	add	a4,a5,-65
    53e0:	0ff77713          	zext.b	a4,a4
    53e4:	45b5                	li	a1,13
    53e6:	fae5e4e3          	bltu	a1,a4,538e <_scanf_float+0x98>
    53ea:	070a                	sll	a4,a4,0x2
    53ec:	9742                	add	a4,a4,a6
    53ee:	b7ed                	j	53d8 <_scanf_float+0xe2>
    53f0:	070a                	sll	a4,a4,0x2
    53f2:	9746                	add	a4,a4,a7
    53f4:	4318                	lw	a4,0(a4)
    53f6:	8702                	jr	a4
    53f8:	02fe6363          	bltu	t3,a5,541e <_scanf_float+0x128>
    53fc:	06000713          	li	a4,96
    5400:	fcf763e3          	bltu	a4,a5,53c6 <_scanf_float+0xd0>
    5404:	05400713          	li	a4,84
    5408:	10e78463          	beq	a5,a4,5510 <_scanf_float+0x21a>
    540c:	05900713          	li	a4,89
    5410:	f6e79fe3          	bne	a5,a4,538e <_scanf_float+0x98>
    5414:	471d                	li	a4,7
    5416:	f6e91ce3          	bne	s2,a4,538e <_scanf_float+0x98>
    541a:	4921                	li	s2,8
    541c:	a08d                	j	547e <_scanf_float+0x188>
    541e:	07400713          	li	a4,116
    5422:	0ee78763          	beq	a5,a4,5510 <_scanf_float+0x21a>
    5426:	07900713          	li	a4,121
    542a:	b7dd                	j	5410 <_scanf_float+0x11a>
    542c:	4018                	lw	a4,0(s0)
    542e:	10077513          	and	a0,a4,256
    5432:	cd0d                	beqz	a0,546c <_scanf_float+0x176>
    5434:	f7f77713          	and	a4,a4,-129
    5438:	c018                	sw	a4,0(s0)
    543a:	0a05                	add	s4,s4,1
    543c:	000a8563          	beqz	s5,5446 <_scanf_float+0x150>
    5440:	0585                	add	a1,a1,1
    5442:	1afd                	add	s5,s5,-1
    5444:	c40c                	sw	a1,8(s0)
    5446:	441c                	lw	a5,8(s0)
    5448:	17fd                	add	a5,a5,-1
    544a:	c41c                	sw	a5,8(s0)
    544c:	481c                	lw	a5,16(s0)
    544e:	0785                	add	a5,a5,1
    5450:	c81c                	sw	a5,16(s0)
    5452:	0049a783          	lw	a5,4(s3)
    5456:	17fd                	add	a5,a5,-1
    5458:	00f9a223          	sw	a5,4(s3)
    545c:	10f05563          	blez	a5,5566 <_scanf_float+0x270>
    5460:	0009a783          	lw	a5,0(s3)
    5464:	0785                	add	a5,a5,1
    5466:	00f9a023          	sw	a5,0(s3)
    546a:	bdfd                	j	5368 <_scanf_float+0x72>
    546c:	012d8733          	add	a4,s11,s2
    5470:	ff19                	bnez	a4,538e <_scanf_float+0x98>
    5472:	4018                	lw	a4,0(s0)
    5474:	4901                	li	s2,0
    5476:	4d81                	li	s11,0
    5478:	e7f77713          	and	a4,a4,-385
    547c:	c018                	sw	a4,0(s0)
    547e:	00f48023          	sb	a5,0(s1)
    5482:	0485                	add	s1,s1,1
    5484:	b7c9                	j	5446 <_scanf_float+0x150>
    5486:	4018                	lw	a4,0(s0)
    5488:	08077593          	and	a1,a4,128
    548c:	d189                	beqz	a1,538e <_scanf_float+0x98>
    548e:	f7f77713          	and	a4,a4,-129
    5492:	c018                	sw	a4,0(s0)
    5494:	b7ed                	j	547e <_scanf_float+0x188>
    5496:	020d9063          	bnez	s11,54b6 <_scanf_float+0x1c0>
    549a:	020a1163          	bnez	s4,54bc <_scanf_float+0x1c6>
    549e:	4018                	lw	a4,0(s0)
    54a0:	70000593          	li	a1,1792
    54a4:	70077513          	and	a0,a4,1792
    54a8:	00b51a63          	bne	a0,a1,54bc <_scanf_float+0x1c6>
    54ac:	87f77713          	and	a4,a4,-1921
    54b0:	c018                	sw	a4,0(s0)
    54b2:	4d85                	li	s11,1
    54b4:	b7e9                	j	547e <_scanf_float+0x188>
    54b6:	4709                	li	a4,2
    54b8:	0aed8563          	beq	s11,a4,5562 <_scanf_float+0x26c>
    54bc:	4705                	li	a4,1
    54be:	00e90563          	beq	s2,a4,54c8 <_scanf_float+0x1d2>
    54c2:	4711                	li	a4,4
    54c4:	ece915e3          	bne	s2,a4,538e <_scanf_float+0x98>
    54c8:	0905                	add	s2,s2,1
    54ca:	0ff97913          	zext.b	s2,s2
    54ce:	bf45                	j	547e <_scanf_float+0x188>
    54d0:	4705                	li	a4,1
    54d2:	eaed9ee3          	bne	s11,a4,538e <_scanf_float+0x98>
    54d6:	4d89                	li	s11,2
    54d8:	b75d                	j	547e <_scanf_float+0x188>
    54da:	02091063          	bnez	s2,54fa <_scanf_float+0x204>
    54de:	ea0a1ae3          	bnez	s4,5392 <_scanf_float+0x9c>
    54e2:	4018                	lw	a4,0(s0)
    54e4:	70000593          	li	a1,1792
    54e8:	70077513          	and	a0,a4,1792
    54ec:	26b51663          	bne	a0,a1,5758 <_scanf_float+0x462>
    54f0:	87f77713          	and	a4,a4,-1921
    54f4:	c018                	sw	a4,0(s0)
    54f6:	4905                	li	s2,1
    54f8:	b759                	j	547e <_scanf_float+0x188>
    54fa:	ffd90713          	add	a4,s2,-3
    54fe:	0fd77713          	and	a4,a4,253
    5502:	d379                	beqz	a4,54c8 <_scanf_float+0x1d2>
    5504:	b569                	j	538e <_scanf_float+0x98>
    5506:	4709                	li	a4,2
    5508:	e8e913e3          	bne	s2,a4,538e <_scanf_float+0x98>
    550c:	490d                	li	s2,3
    550e:	bf85                	j	547e <_scanf_float+0x188>
    5510:	4719                	li	a4,6
    5512:	e6e91ee3          	bne	s2,a4,538e <_scanf_float+0x98>
    5516:	491d                	li	s2,7
    5518:	b79d                	j	547e <_scanf_float+0x188>
    551a:	4018                	lw	a4,0(s0)
    551c:	20077593          	and	a1,a4,512
    5520:	e60587e3          	beqz	a1,538e <_scanf_float+0x98>
    5524:	d7f77713          	and	a4,a4,-641
    5528:	c018                	sw	a4,0(s0)
    552a:	8c52                	mv	s8,s4
    552c:	bf89                	j	547e <_scanf_float+0x188>
    552e:	4018                	lw	a4,0(s0)
    5530:	40000593          	li	a1,1024
    5534:	50077513          	and	a0,a4,1280
    5538:	00b50863          	beq	a0,a1,5548 <_scanf_float+0x252>
    553c:	40077593          	and	a1,a4,1024
    5540:	e40587e3          	beqz	a1,538e <_scanf_float+0x98>
    5544:	200a0a63          	beqz	s4,5758 <_scanf_float+0x462>
    5548:	20077593          	and	a1,a4,512
    554c:	e581                	bnez	a1,5554 <_scanf_float+0x25e>
    554e:	418a0cb3          	sub	s9,s4,s8
    5552:	8d26                	mv	s10,s1
    5554:	87f77713          	and	a4,a4,-1921
    5558:	18076713          	or	a4,a4,384
    555c:	c018                	sw	a4,0(s0)
    555e:	4a01                	li	s4,0
    5560:	bf39                	j	547e <_scanf_float+0x188>
    5562:	4d8d                	li	s11,3
    5564:	bf29                	j	547e <_scanf_float+0x188>
    5566:	18042783          	lw	a5,384(s0)
    556a:	4522                	lw	a0,8(sp)
    556c:	85ce                	mv	a1,s3
    556e:	9782                	jalr	a5
    5570:	67a9                	lui	a5,0xa
    5572:	f7c78613          	add	a2,a5,-132 # 9f7c <s_wdgs+0x330>
    5576:	67a9                	lui	a5,0xa
    5578:	f7c78813          	add	a6,a5,-132 # 9f7c <s_wdgs+0x330>
    557c:	67a9                	lui	a5,0xa
    557e:	04e00313          	li	t1,78
    5582:	06e00e13          	li	t3,110
    5586:	fb478893          	add	a7,a5,-76 # 9fb4 <s_wdgs+0x368>
    558a:	dc050fe3          	beqz	a0,5368 <_scanf_float+0x72>
    558e:	b501                	j	538e <_scanf_float+0x98>
    5590:	17c42783          	lw	a5,380(s0)
    5594:	4522                	lw	a0,8(sp)
    5596:	fff4c583          	lbu	a1,-1(s1)
    559a:	864e                	mv	a2,s3
    559c:	14fd                	add	s1,s1,-1
    559e:	9782                	jalr	a5
    55a0:	481c                	lw	a5,16(s0)
    55a2:	17fd                	add	a5,a5,-1
    55a4:	c81c                	sw	a5,16(s0)
    55a6:	bbf5                	j	53a2 <_scanf_float+0xac>
    55a8:	fff90793          	add	a5,s2,-1
    55ac:	4719                	li	a4,6
    55ae:	02f76663          	bltu	a4,a5,55da <_scanf_float+0x2e4>
    55b2:	4789                	li	a5,2
    55b4:	8da6                	mv	s11,s1
    55b6:	0927f063          	bgeu	a5,s2,5636 <_scanf_float+0x340>
    55ba:	40990733          	sub	a4,s2,s1
    55be:	0ff77713          	zext.b	a4,a4
    55c2:	4a8d                	li	s5,3
    55c4:	00ed87b3          	add	a5,s11,a4
    55c8:	0ff7f793          	zext.b	a5,a5
    55cc:	03579c63          	bne	a5,s5,5604 <_scanf_float+0x30e>
    55d0:	1975                	add	s2,s2,-3
    55d2:	0ff97913          	zext.b	s2,s2
    55d6:	412484b3          	sub	s1,s1,s2
    55da:	401c                	lw	a5,0(s0)
    55dc:	1007f713          	and	a4,a5,256
    55e0:	cf59                	beqz	a4,567e <_scanf_float+0x388>
    55e2:	4007f793          	and	a5,a5,1024
    55e6:	cbb9                	beqz	a5,563c <_scanf_float+0x346>
    55e8:	da9bffe3          	bgeu	s7,s1,53a6 <_scanf_float+0xb0>
    55ec:	17c42783          	lw	a5,380(s0)
    55f0:	4522                	lw	a0,8(sp)
    55f2:	fff4c583          	lbu	a1,-1(s1)
    55f6:	864e                	mv	a2,s3
    55f8:	14fd                	add	s1,s1,-1
    55fa:	9782                	jalr	a5
    55fc:	481c                	lw	a5,16(s0)
    55fe:	17fd                	add	a5,a5,-1
    5600:	c81c                	sw	a5,16(s0)
    5602:	b7dd                	j	55e8 <_scanf_float+0x2f2>
    5604:	17c42783          	lw	a5,380(s0)
    5608:	4522                	lw	a0,8(sp)
    560a:	fffdc583          	lbu	a1,-1(s11)
    560e:	864e                	mv	a2,s3
    5610:	c63a                	sw	a4,12(sp)
    5612:	9782                	jalr	a5
    5614:	481c                	lw	a5,16(s0)
    5616:	1dfd                	add	s11,s11,-1
    5618:	4732                	lw	a4,12(sp)
    561a:	17fd                	add	a5,a5,-1
    561c:	c81c                	sw	a5,16(s0)
    561e:	b75d                	j	55c4 <_scanf_float+0x2ce>
    5620:	17c42783          	lw	a5,380(s0)
    5624:	4522                	lw	a0,8(sp)
    5626:	fff4c583          	lbu	a1,-1(s1)
    562a:	864e                	mv	a2,s3
    562c:	14fd                	add	s1,s1,-1
    562e:	9782                	jalr	a5
    5630:	481c                	lw	a5,16(s0)
    5632:	17fd                	add	a5,a5,-1
    5634:	c81c                	sw	a5,16(s0)
    5636:	fe9be5e3          	bltu	s7,s1,5620 <_scanf_float+0x32a>
    563a:	b3b5                	j	53a6 <_scanf_float+0xb0>
    563c:	481c                	lw	a5,16(s0)
    563e:	fff4c583          	lbu	a1,-1(s1)
    5642:	fff48913          	add	s2,s1,-1
    5646:	17fd                	add	a5,a5,-1
    5648:	c81c                	sw	a5,16(s0)
    564a:	06500793          	li	a5,101
    564e:	02f58263          	beq	a1,a5,5672 <_scanf_float+0x37c>
    5652:	04500793          	li	a5,69
    5656:	00f58e63          	beq	a1,a5,5672 <_scanf_float+0x37c>
    565a:	17c42783          	lw	a5,380(s0)
    565e:	4522                	lw	a0,8(sp)
    5660:	864e                	mv	a2,s3
    5662:	ffe48913          	add	s2,s1,-2
    5666:	9782                	jalr	a5
    5668:	481c                	lw	a5,16(s0)
    566a:	ffe4c583          	lbu	a1,-2(s1)
    566e:	17fd                	add	a5,a5,-1
    5670:	c81c                	sw	a5,16(s0)
    5672:	17c42783          	lw	a5,380(s0)
    5676:	4522                	lw	a0,8(sp)
    5678:	864e                	mv	a2,s3
    567a:	84ca                	mv	s1,s2
    567c:	9782                	jalr	a5
    567e:	401c                	lw	a5,0(s0)
    5680:	8bc1                	and	a5,a5,16
    5682:	c399                	beqz	a5,5688 <_scanf_float+0x392>
    5684:	4501                	li	a0,0
    5686:	b30d                	j	53a8 <_scanf_float+0xb2>
    5688:	00048023          	sb	zero,0(s1)
    568c:	401c                	lw	a5,0(s0)
    568e:	40000713          	li	a4,1024
    5692:	6007f793          	and	a5,a5,1536
    5696:	02e79e63          	bne	a5,a4,56d2 <_scanf_float+0x3dc>
    569a:	414c0633          	sub	a2,s8,s4
    569e:	054c1663          	bne	s8,s4,56ea <_scanf_float+0x3f4>
    56a2:	4522                	lw	a0,8(sp)
    56a4:	4601                	li	a2,0
    56a6:	85de                	mv	a1,s7
    56a8:	5cd000ef          	jal	6474 <_strtod_r>
    56ac:	4018                	lw	a4,0(s0)
    56ae:	000b2783          	lw	a5,0(s6)
    56b2:	892a                	mv	s2,a0
    56b4:	00277693          	and	a3,a4,2
    56b8:	84ae                	mv	s1,a1
    56ba:	c6a1                	beqz	a3,5702 <_scanf_float+0x40c>
    56bc:	00478713          	add	a4,a5,4
    56c0:	00eb2023          	sw	a4,0(s6)
    56c4:	4394                	lw	a3,0(a5)
    56c6:	c288                	sw	a0,0(a3)
    56c8:	c2cc                	sw	a1,4(a3)
    56ca:	445c                	lw	a5,12(s0)
    56cc:	0785                	add	a5,a5,1
    56ce:	c45c                	sw	a5,12(s0)
    56d0:	bf55                	j	5684 <_scanf_float+0x38e>
    56d2:	fc0c88e3          	beqz	s9,56a2 <_scanf_float+0x3ac>
    56d6:	4522                	lw	a0,8(sp)
    56d8:	4601                	li	a2,0
    56da:	46a9                	li	a3,10
    56dc:	001d0593          	add	a1,s10,1
    56e0:	6d5000ef          	jal	65b4 <_strtol_r>
    56e4:	41950633          	sub	a2,a0,s9
    56e8:	84ea                	mv	s1,s10
    56ea:	16f40793          	add	a5,s0,367
    56ee:	00f4e463          	bltu	s1,a5,56f6 <_scanf_float+0x400>
    56f2:	16e40493          	add	s1,s0,366
    56f6:	65a9                	lui	a1,0xa
    56f8:	dd458593          	add	a1,a1,-556 # 9dd4 <s_wdgs+0x188>
    56fc:	8526                	mv	a0,s1
    56fe:	209d                	jal	5764 <siprintf>
    5700:	b74d                	j	56a2 <_scanf_float+0x3ac>
    5702:	00478693          	add	a3,a5,4
    5706:	00db2023          	sw	a3,0(s6)
    570a:	8b11                	and	a4,a4,4
    570c:	0007a983          	lw	s3,0(a5)
    5710:	c31d                	beqz	a4,5736 <_scanf_float+0x440>
    5712:	85aa                	mv	a1,a0
    5714:	8626                	mv	a2,s1
    5716:	0808                	add	a0,sp,16
    5718:	febfc0ef          	jal	2702 <__extenddftf2>
    571c:	4642                	lw	a2,16(sp)
    571e:	46d2                	lw	a3,20(sp)
    5720:	4762                	lw	a4,24(sp)
    5722:	47f2                	lw	a5,28(sp)
    5724:	00c9a023          	sw	a2,0(s3)
    5728:	00d9a223          	sw	a3,4(s3)
    572c:	00e9a423          	sw	a4,8(s3)
    5730:	00f9a623          	sw	a5,12(s3)
    5734:	bf59                	j	56ca <_scanf_float+0x3d4>
    5736:	862a                	mv	a2,a0
    5738:	86ae                	mv	a3,a1
    573a:	cc5fc0ef          	jal	23fe <__unorddf2>
    573e:	c901                	beqz	a0,574e <_scanf_float+0x458>
    5740:	6529                	lui	a0,0xa
    5742:	d5050513          	add	a0,a0,-688 # 9d50 <s_wdgs+0x104>
    5746:	2819                	jal	575c <nanf>
    5748:	00a9a023          	sw	a0,0(s3)
    574c:	bfbd                	j	56ca <_scanf_float+0x3d4>
    574e:	854a                	mv	a0,s2
    5750:	85a6                	mv	a1,s1
    5752:	91cfd0ef          	jal	286e <__truncdfsf2>
    5756:	bfcd                	j	5748 <_scanf_float+0x452>
    5758:	4a01                	li	s4,0
    575a:	b181                	j	539a <_scanf_float+0xa4>

0000575c <nanf>:
    575c:	67a9                	lui	a5,0xa
    575e:	3587a503          	lw	a0,856(a5) # a358 <_global_impure_ptr+0x90>
    5762:	8082                	ret

00005764 <siprintf>:
    5764:	7135                	add	sp,sp,-160
    5766:	cb3e                	sw	a5,148(sp)
    5768:	800007b7          	lui	a5,0x80000
    576c:	17fd                	add	a5,a5,-1 # 7fffffff <__share_mem_end__+0x7ee7ffff>
    576e:	ce3e                	sw	a5,28(sp)
    5770:	c83e                	sw	a5,16(sp)
    5772:	77c1                	lui	a5,0xffff0
    5774:	20878793          	add	a5,a5,520 # ffff0208 <__share_mem_end__+0xfee70208>
    5778:	ca3e                	sw	a5,20(sp)
    577a:	c42a                	sw	a0,8(sp)
    577c:	cc2a                	sw	a0,24(sp)
    577e:	9cc1a503          	lw	a0,-1588(gp) # 11501cc <_impure_ptr>
    5782:	c532                	sw	a2,136(sp)
    5784:	c736                	sw	a3,140(sp)
    5786:	862e                	mv	a2,a1
    5788:	0134                	add	a3,sp,136
    578a:	002c                	add	a1,sp,8
    578c:	de86                	sw	ra,124(sp)
    578e:	c93a                	sw	a4,144(sp)
    5790:	cd42                	sw	a6,152(sp)
    5792:	cf46                	sw	a7,156(sp)
    5794:	c236                	sw	a3,4(sp)
    5796:	7e2030ef          	jal	8f78 <_svfiprintf_r>
    579a:	47a2                	lw	a5,8(sp)
    579c:	00078023          	sb	zero,0(a5)
    57a0:	50f6                	lw	ra,124(sp)
    57a2:	610d                	add	sp,sp,160
    57a4:	8082                	ret

000057a6 <strlen>:
    57a6:	87aa                	mv	a5,a0
    57a8:	0007c703          	lbu	a4,0(a5)
    57ac:	0785                	add	a5,a5,1
    57ae:	ff6d                	bnez	a4,57a8 <strlen+0x2>
    57b0:	40a78533          	sub	a0,a5,a0
    57b4:	157d                	add	a0,a0,-1
    57b6:	8082                	ret

000057b8 <sulp>:
    57b8:	1141                	add	sp,sp,-16
    57ba:	872a                	mv	a4,a0
    57bc:	c422                	sw	s0,8(sp)
    57be:	842e                	mv	s0,a1
    57c0:	853a                	mv	a0,a4
    57c2:	85a2                	mv	a1,s0
    57c4:	c226                	sw	s1,4(sp)
    57c6:	c606                	sw	ra,12(sp)
    57c8:	84b2                	mv	s1,a2
    57ca:	1c2030ef          	jal	898c <__ulp>
    57ce:	872a                	mv	a4,a0
    57d0:	87ae                	mv	a5,a1
    57d2:	c485                	beqz	s1,57fa <sulp+0x42>
    57d4:	8051                	srl	s0,s0,0x14
    57d6:	7ff47413          	and	s0,s0,2047
    57da:	06b00693          	li	a3,107
    57de:	8e81                	sub	a3,a3,s0
    57e0:	00d05d63          	blez	a3,57fa <sulp+0x42>
    57e4:	06d2                	sll	a3,a3,0x14
    57e6:	3ff007b7          	lui	a5,0x3ff00
    57ea:	4701                	li	a4,0
    57ec:	97b6                	add	a5,a5,a3
    57ee:	863a                	mv	a2,a4
    57f0:	86be                	mv	a3,a5
    57f2:	e9bfb0ef          	jal	168c <__muldf3>
    57f6:	872a                	mv	a4,a0
    57f8:	87ae                	mv	a5,a1
    57fa:	40b2                	lw	ra,12(sp)
    57fc:	4422                	lw	s0,8(sp)
    57fe:	4492                	lw	s1,4(sp)
    5800:	853a                	mv	a0,a4
    5802:	85be                	mv	a1,a5
    5804:	0141                	add	sp,sp,16
    5806:	8082                	ret

00005808 <_strtod_l>:
    5808:	7171                	add	sp,sp,-176
    580a:	67a9                	lui	a5,0xa
    580c:	c95a                	sw	s6,144(sp)
    580e:	8b2e                	mv	s6,a1
    5810:	1bc7a583          	lw	a1,444(a5) # a1bc <_C_numeric_locale>
    5814:	c42a                	sw	a0,8(sp)
    5816:	d522                	sw	s0,168(sp)
    5818:	852e                	mv	a0,a1
    581a:	d326                	sw	s1,164(sp)
    581c:	cf4e                	sw	s3,156(sp)
    581e:	c836                	sw	a3,16(sp)
    5820:	c62e                	sw	a1,12(sp)
    5822:	d706                	sw	ra,172(sp)
    5824:	d14a                	sw	s2,160(sp)
    5826:	cd52                	sw	s4,152(sp)
    5828:	cb56                	sw	s5,148(sp)
    582a:	c75e                	sw	s7,140(sp)
    582c:	c562                	sw	s8,136(sp)
    582e:	c366                	sw	s9,132(sp)
    5830:	c16a                	sw	s10,128(sp)
    5832:	deee                	sw	s11,124(sp)
    5834:	d232                	sw	a2,36(sp)
    5836:	d082                	sw	zero,96(sp)
    5838:	37bd                	jal	57a6 <strlen>
    583a:	4842                	lw	a6,16(sp)
    583c:	45b2                	lw	a1,12(sp)
    583e:	89aa                	mv	s3,a0
    5840:	4481                	li	s1,0
    5842:	4401                	li	s0,0
    5844:	875a                	mv	a4,s6
    5846:	02b00693          	li	a3,43
    584a:	ceba                	sw	a4,92(sp)
    584c:	00074783          	lbu	a5,0(a4)
    5850:	0cd78563          	beq	a5,a3,591a <_strtod_l+0x112>
    5854:	08f6e263          	bltu	a3,a5,58d8 <_strtod_l+0xd0>
    5858:	4635                	li	a2,13
    585a:	06f66963          	bltu	a2,a5,58cc <_strtod_l+0xc4>
    585e:	4621                	li	a2,8
    5860:	06f66a63          	bltu	a2,a5,58d4 <_strtod_l+0xcc>
    5864:	c7d1                	beqz	a5,58f0 <_strtod_l+0xe8>
    5866:	c602                	sw	zero,12(sp)
    5868:	4af6                	lw	s5,92(sp)
    586a:	03000793          	li	a5,48
    586e:	4d01                	li	s10,0
    5870:	000ac703          	lbu	a4,0(s5)
    5874:	12f71463          	bne	a4,a5,599c <_strtod_l+0x194>
    5878:	001ac783          	lbu	a5,1(s5)
    587c:	05800693          	li	a3,88
    5880:	03000713          	li	a4,48
    5884:	0df7f793          	and	a5,a5,223
    5888:	10d79063          	bne	a5,a3,5988 <_strtod_l+0x180>
    588c:	47b2                	lw	a5,12(sp)
    588e:	4522                	lw	a0,8(sp)
    5890:	6629                	lui	a2,0xa
    5892:	1098                	add	a4,sp,96
    5894:	10d4                	add	a3,sp,100
    5896:	01860613          	add	a2,a2,24 # a018 <fpi.1>
    589a:	08ec                	add	a1,sp,92
    589c:	0b0020ef          	jal	794c <__gethex>
    58a0:	00757993          	and	s3,a0,7
    58a4:	8a2a                	mv	s4,a0
    58a6:	00098863          	beqz	s3,58b6 <_strtod_l+0xae>
    58aa:	4799                	li	a5,6
    58ac:	06f99963          	bne	s3,a5,591e <_strtod_l+0x116>
    58b0:	0a85                	add	s5,s5,1
    58b2:	ced6                	sw	s5,92(sp)
    58b4:	c602                	sw	zero,12(sp)
    58b6:	5792                	lw	a5,36(sp)
    58b8:	c781                	beqz	a5,58c0 <_strtod_l+0xb8>
    58ba:	47f6                	lw	a5,92(sp)
    58bc:	5712                	lw	a4,36(sp)
    58be:	c31c                	sw	a5,0(a4)
    58c0:	47b2                	lw	a5,12(sp)
    58c2:	cb9d                	beqz	a5,58f8 <_strtod_l+0xf0>
    58c4:	800007b7          	lui	a5,0x80000
    58c8:	8c3d                	xor	s0,s0,a5
    58ca:	a03d                	j	58f8 <_strtod_l+0xf0>
    58cc:	02000613          	li	a2,32
    58d0:	f8c79be3          	bne	a5,a2,5866 <_strtod_l+0x5e>
    58d4:	0705                	add	a4,a4,1
    58d6:	bf95                	j	584a <_strtod_l+0x42>
    58d8:	02d00693          	li	a3,45
    58dc:	f8d795e3          	bne	a5,a3,5866 <_strtod_l+0x5e>
    58e0:	4785                	li	a5,1
    58e2:	c63e                	sw	a5,12(sp)
    58e4:	00170793          	add	a5,a4,1
    58e8:	cebe                	sw	a5,92(sp)
    58ea:	00174783          	lbu	a5,1(a4)
    58ee:	ffad                	bnez	a5,5868 <_strtod_l+0x60>
    58f0:	5792                	lw	a5,36(sp)
    58f2:	ceda                	sw	s6,92(sp)
    58f4:	c602                	sw	zero,12(sp)
    58f6:	f3f1                	bnez	a5,58ba <_strtod_l+0xb2>
    58f8:	50ba                	lw	ra,172(sp)
    58fa:	85a2                	mv	a1,s0
    58fc:	542a                	lw	s0,168(sp)
    58fe:	590a                	lw	s2,160(sp)
    5900:	49fa                	lw	s3,156(sp)
    5902:	4a6a                	lw	s4,152(sp)
    5904:	4ada                	lw	s5,148(sp)
    5906:	4b4a                	lw	s6,144(sp)
    5908:	4bba                	lw	s7,140(sp)
    590a:	4c2a                	lw	s8,136(sp)
    590c:	4c9a                	lw	s9,132(sp)
    590e:	4d0a                	lw	s10,128(sp)
    5910:	5df6                	lw	s11,124(sp)
    5912:	8526                	mv	a0,s1
    5914:	549a                	lw	s1,164(sp)
    5916:	614d                	add	sp,sp,176
    5918:	8082                	ret
    591a:	c602                	sw	zero,12(sp)
    591c:	b7e1                	j	58e4 <_strtod_l+0xdc>
    591e:	5606                	lw	a2,96(sp)
    5920:	ca11                	beqz	a2,5934 <_strtod_l+0x12c>
    5922:	03500593          	li	a1,53
    5926:	10a8                	add	a0,sp,104
    5928:	2ac030ef          	jal	8bd4 <__copybits>
    592c:	5586                	lw	a1,96(sp)
    592e:	4522                	lw	a0,8(sp)
    5930:	0c7020ef          	jal	81f6 <_Bfree>
    5934:	19fd                	add	s3,s3,-1
    5936:	4711                	li	a4,4
    5938:	5796                	lw	a5,100(sp)
    593a:	01376c63          	bltu	a4,s3,5952 <_strtod_l+0x14a>
    593e:	6729                	lui	a4,0xa
    5940:	ff070713          	add	a4,a4,-16 # 9ff0 <s_wdgs+0x3a4>
    5944:	098a                	sll	s3,s3,0x2
    5946:	99ba                	add	s3,s3,a4
    5948:	0009a703          	lw	a4,0(s3)
    594c:	8702                	jr	a4
    594e:	54a6                	lw	s1,104(sp)
    5950:	5436                	lw	s0,108(sp)
    5952:	008a7a13          	and	s4,s4,8
    5956:	f60a00e3          	beqz	s4,58b6 <_strtod_l+0xae>
    595a:	800007b7          	lui	a5,0x80000
    595e:	8c5d                	or	s0,s0,a5
    5960:	bf99                	j	58b6 <_strtod_l+0xae>
    5962:	5436                	lw	s0,108(sp)
    5964:	fff00737          	lui	a4,0xfff00
    5968:	177d                	add	a4,a4,-1 # ffefffff <__share_mem_end__+0xfed7ffff>
    596a:	43378793          	add	a5,a5,1075 # 80000433 <__share_mem_end__+0x7ee80433>
    596e:	8c79                	and	s0,s0,a4
    5970:	07d2                	sll	a5,a5,0x14
    5972:	54a6                	lw	s1,104(sp)
    5974:	8c5d                	or	s0,s0,a5
    5976:	bff1                	j	5952 <_strtod_l+0x14a>
    5978:	7ff00437          	lui	s0,0x7ff00
    597c:	bfd9                	j	5952 <_strtod_l+0x14a>
    597e:	80000437          	lui	s0,0x80000
    5982:	147d                	add	s0,s0,-1 # 7fffffff <__share_mem_end__+0x7ee7ffff>
    5984:	54fd                	li	s1,-1
    5986:	b7f1                	j	5952 <_strtod_l+0x14a>
    5988:	47f6                	lw	a5,92(sp)
    598a:	00178693          	add	a3,a5,1
    598e:	ceb6                	sw	a3,92(sp)
    5990:	0017c783          	lbu	a5,1(a5)
    5994:	fee78ae3          	beq	a5,a4,5988 <_strtod_l+0x180>
    5998:	df99                	beqz	a5,58b6 <_strtod_l+0xae>
    599a:	4d05                	li	s10,1
    599c:	4cf6                	lw	s9,92(sp)
    599e:	4b81                	li	s7,0
    59a0:	4a81                	li	s5,0
    59a2:	4c01                	li	s8,0
    59a4:	4625                	li	a2,9
    59a6:	4821                	li	a6,8
    59a8:	46a9                	li	a3,10
    59aa:	4576                	lw	a0,92(sp)
    59ac:	00054a03          	lbu	s4,0(a0)
    59b0:	fd0a0713          	add	a4,s4,-48
    59b4:	0ff77793          	zext.b	a5,a4
    59b8:	04f67c63          	bgeu	a2,a5,5a10 <_strtod_l+0x208>
    59bc:	864e                	mv	a2,s3
    59be:	1b7030ef          	jal	9374 <strncmp>
    59c2:	c52d                	beqz	a0,5a2c <_strtod_l+0x224>
    59c4:	87d2                	mv	a5,s4
    59c6:	8de2                	mv	s11,s8
    59c8:	4701                	li	a4,0
    59ca:	4a01                	li	s4,0
    59cc:	4501                	li	a0,0
    59ce:	06500693          	li	a3,101
    59d2:	00d78763          	beq	a5,a3,59e0 <_strtod_l+0x1d8>
    59d6:	04500693          	li	a3,69
    59da:	4981                	li	s3,0
    59dc:	18d79363          	bne	a5,a3,5b62 <_strtod_l+0x35a>
    59e0:	000d9763          	bnez	s11,59ee <_strtod_l+0x1e6>
    59e4:	01a767b3          	or	a5,a4,s10
    59e8:	f00784e3          	beqz	a5,58f0 <_strtod_l+0xe8>
    59ec:	4d81                	li	s11,0
    59ee:	4b76                	lw	s6,92(sp)
    59f0:	02b00693          	li	a3,43
    59f4:	001b0793          	add	a5,s6,1
    59f8:	cebe                	sw	a5,92(sp)
    59fa:	001b4783          	lbu	a5,1(s6)
    59fe:	0ed78b63          	beq	a5,a3,5af4 <_strtod_l+0x2ec>
    5a02:	02d00693          	li	a3,45
    5a06:	4801                	li	a6,0
    5a08:	0ed79c63          	bne	a5,a3,5b00 <_strtod_l+0x2f8>
    5a0c:	4805                	li	a6,1
    5a0e:	a0e5                	j	5af6 <_strtod_l+0x2ee>
    5a10:	01884a63          	blt	a6,s8,5a24 <_strtod_l+0x21c>
    5a14:	02da8ab3          	mul	s5,s5,a3
    5a18:	9aba                	add	s5,s5,a4
    5a1a:	00150793          	add	a5,a0,1
    5a1e:	0c05                	add	s8,s8,1
    5a20:	cebe                	sw	a5,92(sp)
    5a22:	b761                	j	59aa <_strtod_l+0x1a2>
    5a24:	02db8bb3          	mul	s7,s7,a3
    5a28:	9bba                	add	s7,s7,a4
    5a2a:	bfc5                	j	5a1a <_strtod_l+0x212>
    5a2c:	47f6                	lw	a5,92(sp)
    5a2e:	4701                	li	a4,0
    5a30:	01378533          	add	a0,a5,s3
    5a34:	ceaa                	sw	a0,92(sp)
    5a36:	00054783          	lbu	a5,0(a0)
    5a3a:	080c0563          	beqz	s8,5ac4 <_strtod_l+0x2bc>
    5a3e:	4a01                	li	s4,0
    5a40:	8de2                	mv	s11,s8
    5a42:	fd078693          	add	a3,a5,-48
    5a46:	4625                	li	a2,9
    5a48:	02d67663          	bgeu	a2,a3,5a74 <_strtod_l+0x26c>
    5a4c:	4505                	li	a0,1
    5a4e:	b741                	j	59ce <_strtod_l+0x1c6>
    5a50:	47f6                	lw	a5,92(sp)
    5a52:	0705                	add	a4,a4,1
    5a54:	00178613          	add	a2,a5,1
    5a58:	ceb2                	sw	a2,92(sp)
    5a5a:	0017c783          	lbu	a5,1(a5)
    5a5e:	fed789e3          	beq	a5,a3,5a50 <_strtod_l+0x248>
    5a62:	fcf78693          	add	a3,a5,-49
    5a66:	4621                	li	a2,8
    5a68:	1ed669e3          	bltu	a2,a3,645a <_strtod_l+0xc52>
    5a6c:	4cf6                	lw	s9,92(sp)
    5a6e:	8a3a                	mv	s4,a4
    5a70:	4d81                	li	s11,0
    5a72:	4701                	li	a4,0
    5a74:	fd078793          	add	a5,a5,-48
    5a78:	00170693          	add	a3,a4,1
    5a7c:	cf85                	beqz	a5,5ab4 <_strtod_l+0x2ac>
    5a7e:	9a36                	add	s4,s4,a3
    5a80:	85ee                	mv	a1,s11
    5a82:	48a1                	li	a7,8
    5a84:	4341                	li	t1,16
    5a86:	4529                	li	a0,10
    5a88:	00158613          	add	a2,a1,1
    5a8c:	41b60833          	sub	a6,a2,s11
    5a90:	02d84d63          	blt	a6,a3,5aca <_strtod_l+0x2c2>
    5a94:	00075363          	bgez	a4,5a9a <_strtod_l+0x292>
    5a98:	4701                	li	a4,0
    5a9a:	00ed8633          	add	a2,s11,a4
    5a9e:	0d85                	add	s11,s11,1
    5aa0:	9dba                	add	s11,s11,a4
    5aa2:	4721                	li	a4,8
    5aa4:	02c74e63          	blt	a4,a2,5ae0 <_strtod_l+0x2d8>
    5aa8:	4729                	li	a4,10
    5aaa:	02ea8733          	mul	a4,s5,a4
    5aae:	4681                	li	a3,0
    5ab0:	00e78ab3          	add	s5,a5,a4
    5ab4:	47f6                	lw	a5,92(sp)
    5ab6:	00178713          	add	a4,a5,1
    5aba:	ceba                	sw	a4,92(sp)
    5abc:	0017c783          	lbu	a5,1(a5)
    5ac0:	8736                	mv	a4,a3
    5ac2:	b741                	j	5a42 <_strtod_l+0x23a>
    5ac4:	03000693          	li	a3,48
    5ac8:	bf59                	j	5a5e <_strtod_l+0x256>
    5aca:	00b8c663          	blt	a7,a1,5ad6 <_strtod_l+0x2ce>
    5ace:	02aa8ab3          	mul	s5,s5,a0
    5ad2:	85b2                	mv	a1,a2
    5ad4:	bf55                	j	5a88 <_strtod_l+0x280>
    5ad6:	fec34ee3          	blt	t1,a2,5ad2 <_strtod_l+0x2ca>
    5ada:	02ab8bb3          	mul	s7,s7,a0
    5ade:	bfd5                	j	5ad2 <_strtod_l+0x2ca>
    5ae0:	473d                	li	a4,15
    5ae2:	4681                	li	a3,0
    5ae4:	fcc748e3          	blt	a4,a2,5ab4 <_strtod_l+0x2ac>
    5ae8:	4729                	li	a4,10
    5aea:	02eb8733          	mul	a4,s7,a4
    5aee:	00e78bb3          	add	s7,a5,a4
    5af2:	b7c9                	j	5ab4 <_strtod_l+0x2ac>
    5af4:	4801                	li	a6,0
    5af6:	002b0793          	add	a5,s6,2
    5afa:	cebe                	sw	a5,92(sp)
    5afc:	002b4783          	lbu	a5,2(s6)
    5b00:	fd078693          	add	a3,a5,-48
    5b04:	4625                	li	a2,9
    5b06:	0ed66063          	bltu	a2,a3,5be6 <_strtod_l+0x3de>
    5b0a:	03000693          	li	a3,48
    5b0e:	0ad78f63          	beq	a5,a3,5bcc <_strtod_l+0x3c4>
    5b12:	fcf78693          	add	a3,a5,-49
    5b16:	4621                	li	a2,8
    5b18:	4981                	li	s3,0
    5b1a:	04d66463          	bltu	a2,a3,5b62 <_strtod_l+0x35a>
    5b1e:	48f6                	lw	a7,92(sp)
    5b20:	fd078693          	add	a3,a5,-48
    5b24:	4325                	li	t1,9
    5b26:	4e29                	li	t3,10
    5b28:	47f6                	lw	a5,92(sp)
    5b2a:	00178613          	add	a2,a5,1
    5b2e:	ceb2                	sw	a2,92(sp)
    5b30:	0017c783          	lbu	a5,1(a5)
    5b34:	fd078593          	add	a1,a5,-48
    5b38:	0ff5f593          	zext.b	a1,a1
    5b3c:	08b37f63          	bgeu	t1,a1,5bda <_strtod_l+0x3d2>
    5b40:	6995                	lui	s3,0x5
    5b42:	41160633          	sub	a2,a2,a7
    5b46:	e1f98993          	add	s3,s3,-481 # 4e1f <_printf_i+0x7d>
    5b4a:	48a1                	li	a7,8
    5b4c:	85ce                	mv	a1,s3
    5b4e:	00c8c663          	blt	a7,a2,5b5a <_strtod_l+0x352>
    5b52:	89b6                	mv	s3,a3
    5b54:	00d5d363          	bge	a1,a3,5b5a <_strtod_l+0x352>
    5b58:	89ae                	mv	s3,a1
    5b5a:	00080463          	beqz	a6,5b62 <_strtod_l+0x35a>
    5b5e:	413009b3          	neg	s3,s3
    5b62:	0c0d9963          	bnez	s11,5c34 <_strtod_l+0x42c>
    5b66:	00ed6733          	or	a4,s10,a4
    5b6a:	d40716e3          	bnez	a4,58b6 <_strtod_l+0xae>
    5b6e:	d80511e3          	bnez	a0,58f0 <_strtod_l+0xe8>
    5b72:	06900713          	li	a4,105
    5b76:	06e78e63          	beq	a5,a4,5bf2 <_strtod_l+0x3ea>
    5b7a:	06f74963          	blt	a4,a5,5bec <_strtod_l+0x3e4>
    5b7e:	04900713          	li	a4,73
    5b82:	06e78863          	beq	a5,a4,5bf2 <_strtod_l+0x3ea>
    5b86:	04e00713          	li	a4,78
    5b8a:	d6e793e3          	bne	a5,a4,58f0 <_strtod_l+0xe8>
    5b8e:	65a9                	lui	a1,0xa
    5b90:	de858593          	add	a1,a1,-536 # 9de8 <s_wdgs+0x19c>
    5b94:	08e8                	add	a0,sp,92
    5b96:	2ac020ef          	jal	7e42 <__match>
    5b9a:	d4050be3          	beqz	a0,58f0 <_strtod_l+0xe8>
    5b9e:	47f6                	lw	a5,92(sp)
    5ba0:	0007c703          	lbu	a4,0(a5)
    5ba4:	02800793          	li	a5,40
    5ba8:	06f71e63          	bne	a4,a5,5c24 <_strtod_l+0x41c>
    5bac:	65a9                	lui	a1,0xa
    5bae:	10b0                	add	a2,sp,104
    5bb0:	00458593          	add	a1,a1,4 # a004 <fpinan.0>
    5bb4:	08e8                	add	a0,sp,92
    5bb6:	2bc020ef          	jal	7e72 <__hexnan>
    5bba:	4795                	li	a5,5
    5bbc:	06f51463          	bne	a0,a5,5c24 <_strtod_l+0x41c>
    5bc0:	57b6                	lw	a5,108(sp)
    5bc2:	7ff00437          	lui	s0,0x7ff00
    5bc6:	54a6                	lw	s1,104(sp)
    5bc8:	8c5d                	or	s0,s0,a5
    5bca:	b1f5                	j	58b6 <_strtod_l+0xae>
    5bcc:	47f6                	lw	a5,92(sp)
    5bce:	00178613          	add	a2,a5,1
    5bd2:	ceb2                	sw	a2,92(sp)
    5bd4:	0017c783          	lbu	a5,1(a5)
    5bd8:	bf1d                	j	5b0e <_strtod_l+0x306>
    5bda:	03c686b3          	mul	a3,a3,t3
    5bde:	96be                	add	a3,a3,a5
    5be0:	fd068693          	add	a3,a3,-48
    5be4:	b791                	j	5b28 <_strtod_l+0x320>
    5be6:	ceda                	sw	s6,92(sp)
    5be8:	4981                	li	s3,0
    5bea:	bfa5                	j	5b62 <_strtod_l+0x35a>
    5bec:	06e00713          	li	a4,110
    5bf0:	bf69                	j	5b8a <_strtod_l+0x382>
    5bf2:	65a9                	lui	a1,0xa
    5bf4:	ddc58593          	add	a1,a1,-548 # 9ddc <s_wdgs+0x190>
    5bf8:	08e8                	add	a0,sp,92
    5bfa:	248020ef          	jal	7e42 <__match>
    5bfe:	ce0509e3          	beqz	a0,58f0 <_strtod_l+0xe8>
    5c02:	47f6                	lw	a5,92(sp)
    5c04:	65a9                	lui	a1,0xa
    5c06:	de058593          	add	a1,a1,-544 # 9de0 <s_wdgs+0x194>
    5c0a:	17fd                	add	a5,a5,-1
    5c0c:	08e8                	add	a0,sp,92
    5c0e:	cebe                	sw	a5,92(sp)
    5c10:	232020ef          	jal	7e42 <__match>
    5c14:	e501                	bnez	a0,5c1c <_strtod_l+0x414>
    5c16:	47f6                	lw	a5,92(sp)
    5c18:	0785                	add	a5,a5,1
    5c1a:	cebe                	sw	a5,92(sp)
    5c1c:	7ff00437          	lui	s0,0x7ff00
    5c20:	4481                	li	s1,0
    5c22:	b951                	j	58b6 <_strtod_l+0xae>
    5c24:	6529                	lui	a0,0xa
    5c26:	d5050513          	add	a0,a0,-688 # 9d50 <s_wdgs+0x104>
    5c2a:	684030ef          	jal	92ae <nan>
    5c2e:	84aa                	mv	s1,a0
    5c30:	842e                	mv	s0,a1
    5c32:	b151                	j	58b6 <_strtod_l+0xae>
    5c34:	41498b33          	sub	s6,s3,s4
    5c38:	000c1363          	bnez	s8,5c3e <_strtod_l+0x436>
    5c3c:	8c6e                	mv	s8,s11
    5c3e:	47c1                	li	a5,16
    5c40:	8d6e                	mv	s10,s11
    5c42:	01b7d363          	bge	a5,s11,5c48 <_strtod_l+0x440>
    5c46:	4d41                	li	s10,16
    5c48:	8556                	mv	a0,s5
    5c4a:	d1cfc0ef          	jal	2166 <__floatunsidf>
    5c4e:	47a5                	li	a5,9
    5c50:	84aa                	mv	s1,a0
    5c52:	842e                	mv	s0,a1
    5c54:	03b7c763          	blt	a5,s11,5c82 <_strtod_l+0x47a>
    5c58:	c40b0fe3          	beqz	s6,58b6 <_strtod_l+0xae>
    5c5c:	11605b63          	blez	s6,5d72 <_strtod_l+0x56a>
    5c60:	47d9                	li	a5,22
    5c62:	0d67ca63          	blt	a5,s6,5d36 <_strtod_l+0x52e>
    5c66:	67a9                	lui	a5,0xa
    5c68:	0b0e                	sll	s6,s6,0x3
    5c6a:	20078793          	add	a5,a5,512 # a200 <__mprec_tens>
    5c6e:	9b3e                	add	s6,s6,a5
    5c70:	000b2503          	lw	a0,0(s6)
    5c74:	004b2583          	lw	a1,4(s6)
    5c78:	8626                	mv	a2,s1
    5c7a:	86a2                	mv	a3,s0
    5c7c:	a11fb0ef          	jal	168c <__muldf3>
    5c80:	b77d                	j	5c2e <_strtod_l+0x426>
    5c82:	ff7d0793          	add	a5,s10,-9
    5c86:	6729                	lui	a4,0xa
    5c88:	20070713          	add	a4,a4,512 # a200 <__mprec_tens>
    5c8c:	078e                	sll	a5,a5,0x3
    5c8e:	97ba                	add	a5,a5,a4
    5c90:	4390                	lw	a2,0(a5)
    5c92:	43d4                	lw	a3,4(a5)
    5c94:	9f9fb0ef          	jal	168c <__muldf3>
    5c98:	84aa                	mv	s1,a0
    5c9a:	855e                	mv	a0,s7
    5c9c:	842e                	mv	s0,a1
    5c9e:	cc8fc0ef          	jal	2166 <__floatunsidf>
    5ca2:	862a                	mv	a2,a0
    5ca4:	86ae                	mv	a3,a1
    5ca6:	8526                	mv	a0,s1
    5ca8:	85a2                	mv	a1,s0
    5caa:	eb1fa0ef          	jal	b5a <__adddf3>
    5cae:	47bd                	li	a5,15
    5cb0:	84aa                	mv	s1,a0
    5cb2:	842e                	mv	s0,a1
    5cb4:	fbb7d2e3          	bge	a5,s11,5c58 <_strtod_l+0x450>
    5cb8:	41ad8d33          	sub	s10,s11,s10
    5cbc:	9d5a                	add	s10,s10,s6
    5cbe:	17a05563          	blez	s10,5e28 <_strtod_l+0x620>
    5cc2:	00fd7793          	and	a5,s10,15
    5cc6:	cf91                	beqz	a5,5ce2 <_strtod_l+0x4da>
    5cc8:	6729                	lui	a4,0xa
    5cca:	20070713          	add	a4,a4,512 # a200 <__mprec_tens>
    5cce:	078e                	sll	a5,a5,0x3
    5cd0:	97ba                	add	a5,a5,a4
    5cd2:	4388                	lw	a0,0(a5)
    5cd4:	43cc                	lw	a1,4(a5)
    5cd6:	8626                	mv	a2,s1
    5cd8:	86a2                	mv	a3,s0
    5cda:	9b3fb0ef          	jal	168c <__muldf3>
    5cde:	84aa                	mv	s1,a0
    5ce0:	842e                	mv	s0,a1
    5ce2:	ff0d7d13          	and	s10,s10,-16
    5ce6:	100d0763          	beqz	s10,5df4 <_strtod_l+0x5ec>
    5cea:	13400793          	li	a5,308
    5cee:	0ba7d563          	bge	a5,s10,5d98 <_strtod_l+0x590>
    5cf2:	4a81                	li	s5,0
    5cf4:	4981                	li	s3,0
    5cf6:	4901                	li	s2,0
    5cf8:	4a01                	li	s4,0
    5cfa:	4722                	lw	a4,8(sp)
    5cfc:	02200793          	li	a5,34
    5d00:	7ff00437          	lui	s0,0x7ff00
    5d04:	c31c                	sw	a5,0(a4)
    5d06:	4481                	li	s1,0
    5d08:	ba0907e3          	beqz	s2,58b6 <_strtod_l+0xae>
    5d0c:	5586                	lw	a1,96(sp)
    5d0e:	4522                	lw	a0,8(sp)
    5d10:	4e6020ef          	jal	81f6 <_Bfree>
    5d14:	4522                	lw	a0,8(sp)
    5d16:	85d2                	mv	a1,s4
    5d18:	4de020ef          	jal	81f6 <_Bfree>
    5d1c:	4522                	lw	a0,8(sp)
    5d1e:	85ce                	mv	a1,s3
    5d20:	4d6020ef          	jal	81f6 <_Bfree>
    5d24:	4522                	lw	a0,8(sp)
    5d26:	85ca                	mv	a1,s2
    5d28:	4ce020ef          	jal	81f6 <_Bfree>
    5d2c:	4522                	lw	a0,8(sp)
    5d2e:	85d6                	mv	a1,s5
    5d30:	4c6020ef          	jal	81f6 <_Bfree>
    5d34:	b649                	j	58b6 <_strtod_l+0xae>
    5d36:	02500793          	li	a5,37
    5d3a:	41b787b3          	sub	a5,a5,s11
    5d3e:	f767cde3          	blt	a5,s6,5cb8 <_strtod_l+0x4b0>
    5d42:	493d                	li	s2,15
    5d44:	41b90933          	sub	s2,s2,s11
    5d48:	69a9                	lui	s3,0xa
    5d4a:	00391793          	sll	a5,s2,0x3
    5d4e:	20098993          	add	s3,s3,512 # a200 <__mprec_tens>
    5d52:	97ce                	add	a5,a5,s3
    5d54:	4388                	lw	a0,0(a5)
    5d56:	43cc                	lw	a1,4(a5)
    5d58:	412b0933          	sub	s2,s6,s2
    5d5c:	8626                	mv	a2,s1
    5d5e:	86a2                	mv	a3,s0
    5d60:	090e                	sll	s2,s2,0x3
    5d62:	92bfb0ef          	jal	168c <__muldf3>
    5d66:	994e                	add	s2,s2,s3
    5d68:	00092603          	lw	a2,0(s2)
    5d6c:	00492683          	lw	a3,4(s2)
    5d70:	b731                	j	5c7c <_strtod_l+0x474>
    5d72:	57a9                	li	a5,-22
    5d74:	f4fb42e3          	blt	s6,a5,5cb8 <_strtod_l+0x4b0>
    5d78:	413a09b3          	sub	s3,s4,s3
    5d7c:	67a9                	lui	a5,0xa
    5d7e:	20078793          	add	a5,a5,512 # a200 <__mprec_tens>
    5d82:	098e                	sll	s3,s3,0x3
    5d84:	99be                	add	s3,s3,a5
    5d86:	0009a603          	lw	a2,0(s3)
    5d8a:	0049a683          	lw	a3,4(s3)
    5d8e:	8526                	mv	a0,s1
    5d90:	85a2                	mv	a1,s0
    5d92:	bbafb0ef          	jal	114c <__divdf3>
    5d96:	bd61                	j	5c2e <_strtod_l+0x426>
    5d98:	6729                	lui	a4,0xa
    5d9a:	1d870e13          	add	t3,a4,472 # a1d8 <__mprec_bigtens>
    5d9e:	1d870b93          	add	s7,a4,472
    5da2:	404d5d13          	sra	s10,s10,0x4
    5da6:	87a6                	mv	a5,s1
    5da8:	85a2                	mv	a1,s0
    5daa:	4681                	li	a3,0
    5dac:	4901                	li	s2,0
    5dae:	4705                	li	a4,1
    5db0:	05a74463          	blt	a4,s10,5df8 <_strtod_l+0x5f0>
    5db4:	c299                	beqz	a3,5dba <_strtod_l+0x5b2>
    5db6:	84be                	mv	s1,a5
    5db8:	842e                	mv	s0,a1
    5dba:	00391793          	sll	a5,s2,0x3
    5dbe:	00fb8733          	add	a4,s7,a5
    5dc2:	4308                	lw	a0,0(a4)
    5dc4:	434c                	lw	a1,4(a4)
    5dc6:	fcb007b7          	lui	a5,0xfcb00
    5dca:	97a2                	add	a5,a5,s0
    5dcc:	8626                	mv	a2,s1
    5dce:	86be                	mv	a3,a5
    5dd0:	8bdfb0ef          	jal	168c <__muldf3>
    5dd4:	7ff007b7          	lui	a5,0x7ff00
    5dd8:	8fed                	and	a5,a5,a1
    5dda:	7ca00737          	lui	a4,0x7ca00
    5dde:	84aa                	mv	s1,a0
    5de0:	f0f769e3          	bltu	a4,a5,5cf2 <_strtod_l+0x4ea>
    5de4:	7c900737          	lui	a4,0x7c900
    5de8:	02f77c63          	bgeu	a4,a5,5e20 <_strtod_l+0x618>
    5dec:	7ff00437          	lui	s0,0x7ff00
    5df0:	147d                	add	s0,s0,-1 # 7fefffff <__share_mem_end__+0x7ed7ffff>
    5df2:	54fd                	li	s1,-1
    5df4:	4b81                	li	s7,0
    5df6:	a8dd                	j	5eec <_strtod_l+0x6e4>
    5df8:	001d7613          	and	a2,s10,1
    5dfc:	ce09                	beqz	a2,5e16 <_strtod_l+0x60e>
    5dfe:	004e2683          	lw	a3,4(t3)
    5e02:	000e2603          	lw	a2,0(t3)
    5e06:	853e                	mv	a0,a5
    5e08:	c872                	sw	t3,16(sp)
    5e0a:	883fb0ef          	jal	168c <__muldf3>
    5e0e:	4e42                	lw	t3,16(sp)
    5e10:	87aa                	mv	a5,a0
    5e12:	4685                	li	a3,1
    5e14:	4705                	li	a4,1
    5e16:	0905                	add	s2,s2,1
    5e18:	401d5d13          	sra	s10,s10,0x1
    5e1c:	0e21                	add	t3,t3,8
    5e1e:	bf49                	j	5db0 <_strtod_l+0x5a8>
    5e20:	03500437          	lui	s0,0x3500
    5e24:	942e                	add	s0,s0,a1
    5e26:	b7f9                	j	5df4 <_strtod_l+0x5ec>
    5e28:	fc0d06e3          	beqz	s10,5df4 <_strtod_l+0x5ec>
    5e2c:	41a00d33          	neg	s10,s10
    5e30:	00fd7793          	and	a5,s10,15
    5e34:	cf91                	beqz	a5,5e50 <_strtod_l+0x648>
    5e36:	6729                	lui	a4,0xa
    5e38:	20070713          	add	a4,a4,512 # a200 <__mprec_tens>
    5e3c:	078e                	sll	a5,a5,0x3
    5e3e:	97ba                	add	a5,a5,a4
    5e40:	4390                	lw	a2,0(a5)
    5e42:	43d4                	lw	a3,4(a5)
    5e44:	8526                	mv	a0,s1
    5e46:	85a2                	mv	a1,s0
    5e48:	b04fb0ef          	jal	114c <__divdf3>
    5e4c:	84aa                	mv	s1,a0
    5e4e:	842e                	mv	s0,a1
    5e50:	404d5d13          	sra	s10,s10,0x4
    5e54:	fa0d00e3          	beqz	s10,5df4 <_strtod_l+0x5ec>
    5e58:	47fd                	li	a5,31
    5e5a:	01a7dd63          	bge	a5,s10,5e74 <_strtod_l+0x66c>
    5e5e:	4a81                	li	s5,0
    5e60:	4981                	li	s3,0
    5e62:	4901                	li	s2,0
    5e64:	4a01                	li	s4,0
    5e66:	4722                	lw	a4,8(sp)
    5e68:	02200793          	li	a5,34
    5e6c:	4481                	li	s1,0
    5e6e:	4401                	li	s0,0
    5e70:	c31c                	sw	a5,0(a4)
    5e72:	bd59                	j	5d08 <_strtod_l+0x500>
    5e74:	010d7b93          	and	s7,s10,16
    5e78:	000b8463          	beqz	s7,5e80 <_strtod_l+0x678>
    5e7c:	06a00b93          	li	s7,106
    5e80:	6729                	lui	a4,0xa
    5e82:	87a6                	mv	a5,s1
    5e84:	85a2                	mv	a1,s0
    5e86:	03070913          	add	s2,a4,48 # a030 <tinytens>
    5e8a:	4681                	li	a3,0
    5e8c:	001d7613          	and	a2,s10,1
    5e90:	ca11                	beqz	a2,5ea4 <_strtod_l+0x69c>
    5e92:	00492683          	lw	a3,4(s2)
    5e96:	00092603          	lw	a2,0(s2)
    5e9a:	853e                	mv	a0,a5
    5e9c:	ff0fb0ef          	jal	168c <__muldf3>
    5ea0:	87aa                	mv	a5,a0
    5ea2:	4685                	li	a3,1
    5ea4:	401d5d13          	sra	s10,s10,0x1
    5ea8:	0921                	add	s2,s2,8
    5eaa:	fe0d11e3          	bnez	s10,5e8c <_strtod_l+0x684>
    5eae:	c299                	beqz	a3,5eb4 <_strtod_l+0x6ac>
    5eb0:	84be                	mv	s1,a5
    5eb2:	842e                	mv	s0,a1
    5eb4:	020b8563          	beqz	s7,5ede <_strtod_l+0x6d6>
    5eb8:	01445713          	srl	a4,s0,0x14
    5ebc:	7ff77713          	and	a4,a4,2047
    5ec0:	06b00793          	li	a5,107
    5ec4:	8f99                	sub	a5,a5,a4
    5ec6:	00f05c63          	blez	a5,5ede <_strtod_l+0x6d6>
    5eca:	46fd                	li	a3,31
    5ecc:	0cf6dc63          	bge	a3,a5,5fa4 <_strtod_l+0x79c>
    5ed0:	03400693          	li	a3,52
    5ed4:	4481                	li	s1,0
    5ed6:	0af6de63          	bge	a3,a5,5f92 <_strtod_l+0x78a>
    5eda:	03700437          	lui	s0,0x3700
    5ede:	4601                	li	a2,0
    5ee0:	4681                	li	a3,0
    5ee2:	8526                	mv	a0,s1
    5ee4:	85a2                	mv	a1,s0
    5ee6:	b7afc0ef          	jal	2260 <__eqdf2>
    5eea:	d935                	beqz	a0,5e5e <_strtod_l+0x656>
    5eec:	4522                	lw	a0,8(sp)
    5eee:	8756                	mv	a4,s5
    5ef0:	86ee                	mv	a3,s11
    5ef2:	8662                	mv	a2,s8
    5ef4:	85e6                	mv	a1,s9
    5ef6:	416020ef          	jal	830c <__s2b>
    5efa:	892a                	mv	s2,a0
    5efc:	de050be3          	beqz	a0,5cf2 <_strtod_l+0x4ea>
    5f00:	41fb5793          	sra	a5,s6,0x1f
    5f04:	413a0a33          	sub	s4,s4,s3
    5f08:	00fa7a33          	and	s4,s4,a5
    5f0c:	ce52                	sw	s4,28(sp)
    5f0e:	cc5a                	sw	s6,24(sp)
    5f10:	000b5363          	bgez	s6,5f16 <_strtod_l+0x70e>
    5f14:	cc02                	sw	zero,24(sp)
    5f16:	00c90793          	add	a5,s2,12
    5f1a:	c0be                	sw	a5,64(sp)
    5f1c:	67a9                	lui	a5,0xa
    5f1e:	2ec7a803          	lw	a6,748(a5) # a2ec <_global_impure_ptr+0x24>
    5f22:	2e87a783          	lw	a5,744(a5)
    5f26:	4a81                	li	s5,0
    5f28:	d642                	sw	a6,44(sp)
    5f2a:	d43e                	sw	a5,40(sp)
    5f2c:	67a9                	lui	a5,0xa
    5f2e:	2dc7a803          	lw	a6,732(a5) # a2dc <_global_impure_ptr+0x14>
    5f32:	2d87a783          	lw	a5,728(a5)
    5f36:	4981                	li	s3,0
    5f38:	da42                	sw	a6,52(sp)
    5f3a:	d83e                	sw	a5,48(sp)
    5f3c:	67a9                	lui	a5,0xa
    5f3e:	2f47a803          	lw	a6,756(a5) # a2f4 <_global_impure_ptr+0x2c>
    5f42:	2f07a783          	lw	a5,752(a5)
    5f46:	de42                	sw	a6,60(sp)
    5f48:	dc3e                	sw	a5,56(sp)
    5f4a:	00492583          	lw	a1,4(s2)
    5f4e:	4522                	lw	a0,8(sp)
    5f50:	1fc020ef          	jal	814c <_Balloc>
    5f54:	8a2a                	mv	s4,a0
    5f56:	da0502e3          	beqz	a0,5cfa <_strtod_l+0x4f2>
    5f5a:	01092603          	lw	a2,16(s2)
    5f5e:	4586                	lw	a1,64(sp)
    5f60:	0531                	add	a0,a0,12
    5f62:	0609                	add	a2,a2,2
    5f64:	060a                	sll	a2,a2,0x2
    5f66:	aaefc0ef          	jal	2214 <memcpy>
    5f6a:	4522                	lw	a0,8(sp)
    5f6c:	10b8                	add	a4,sp,104
    5f6e:	10d4                	add	a3,sp,100
    5f70:	8622                	mv	a2,s0
    5f72:	85a6                	mv	a1,s1
    5f74:	c826                	sw	s1,16(sp)
    5f76:	ca22                	sw	s0,20(sp)
    5f78:	30f020ef          	jal	8a86 <__d2b>
    5f7c:	d0aa                	sw	a0,96(sp)
    5f7e:	d6050ee3          	beqz	a0,5cfa <_strtod_l+0x4f2>
    5f82:	4522                	lw	a0,8(sp)
    5f84:	4585                	li	a1,1
    5f86:	4f4020ef          	jal	847a <__i2b>
    5f8a:	89aa                	mv	s3,a0
    5f8c:	e10d                	bnez	a0,5fae <_strtod_l+0x7a6>
    5f8e:	4981                	li	s3,0
    5f90:	b3ad                	j	5cfa <_strtod_l+0x4f2>
    5f92:	04b00793          	li	a5,75
    5f96:	40e78733          	sub	a4,a5,a4
    5f9a:	57fd                	li	a5,-1
    5f9c:	00e797b3          	sll	a5,a5,a4
    5fa0:	8c7d                	and	s0,s0,a5
    5fa2:	bf35                	j	5ede <_strtod_l+0x6d6>
    5fa4:	577d                	li	a4,-1
    5fa6:	00f717b3          	sll	a5,a4,a5
    5faa:	8cfd                	and	s1,s1,a5
    5fac:	bf0d                	j	5ede <_strtod_l+0x6d6>
    5fae:	5796                	lw	a5,100(sp)
    5fb0:	1607ca63          	bltz	a5,6124 <_strtod_l+0x91c>
    5fb4:	4772                	lw	a4,28(sp)
    5fb6:	4c62                	lw	s8,24(sp)
    5fb8:	00e78d33          	add	s10,a5,a4
    5fbc:	56a6                	lw	a3,104(sp)
    5fbe:	417787b3          	sub	a5,a5,s7
    5fc2:	03600713          	li	a4,54
    5fc6:	97b6                	add	a5,a5,a3
    5fc8:	8f15                	sub	a4,a4,a3
    5fca:	17fd                	add	a5,a5,-1
    5fcc:	c0200693          	li	a3,-1022
    5fd0:	16d7d963          	bge	a5,a3,6142 <_strtod_l+0x93a>
    5fd4:	8e9d                	sub	a3,a3,a5
    5fd6:	467d                	li	a2,31
    5fd8:	8f15                	sub	a4,a4,a3
    5fda:	14d64a63          	blt	a2,a3,612e <_strtod_l+0x926>
    5fde:	4d85                	li	s11,1
    5fe0:	00dd97b3          	sll	a5,s11,a3
    5fe4:	d03e                	sw	a5,32(sp)
    5fe6:	4c81                	li	s9,0
    5fe8:	9c3a                	add	s8,s8,a4
    5fea:	00ed0db3          	add	s11,s10,a4
    5fee:	9c5e                	add	s8,s8,s7
    5ff0:	87ea                	mv	a5,s10
    5ff2:	01add363          	bge	s11,s10,5ff8 <_strtod_l+0x7f0>
    5ff6:	87ee                	mv	a5,s11
    5ff8:	00fc5363          	bge	s8,a5,5ffe <_strtod_l+0x7f6>
    5ffc:	87e2                	mv	a5,s8
    5ffe:	00f05863          	blez	a5,600e <_strtod_l+0x806>
    6002:	40fd8db3          	sub	s11,s11,a5
    6006:	40fc0c33          	sub	s8,s8,a5
    600a:	40fd0d33          	sub	s10,s10,a5
    600e:	47f2                	lw	a5,28(sp)
    6010:	02f05763          	blez	a5,603e <_strtod_l+0x836>
    6014:	4522                	lw	a0,8(sp)
    6016:	85ce                	mv	a1,s3
    6018:	863e                	mv	a2,a5
    601a:	60c020ef          	jal	8626 <__pow5mult>
    601e:	89aa                	mv	s3,a0
    6020:	d53d                	beqz	a0,5f8e <_strtod_l+0x786>
    6022:	85aa                	mv	a1,a0
    6024:	5606                	lw	a2,96(sp)
    6026:	4522                	lw	a0,8(sp)
    6028:	486020ef          	jal	84ae <__multiply>
    602c:	c2aa                	sw	a0,68(sp)
    602e:	cc0506e3          	beqz	a0,5cfa <_strtod_l+0x4f2>
    6032:	5586                	lw	a1,96(sp)
    6034:	4522                	lw	a0,8(sp)
    6036:	1c0020ef          	jal	81f6 <_Bfree>
    603a:	4796                	lw	a5,68(sp)
    603c:	d0be                	sw	a5,96(sp)
    603e:	11b04463          	bgtz	s11,6146 <_strtod_l+0x93e>
    6042:	01605a63          	blez	s6,6056 <_strtod_l+0x84e>
    6046:	4662                	lw	a2,24(sp)
    6048:	4522                	lw	a0,8(sp)
    604a:	85d2                	mv	a1,s4
    604c:	5da020ef          	jal	8626 <__pow5mult>
    6050:	8a2a                	mv	s4,a0
    6052:	ca0503e3          	beqz	a0,5cf8 <_strtod_l+0x4f0>
    6056:	01805a63          	blez	s8,606a <_strtod_l+0x862>
    605a:	4522                	lw	a0,8(sp)
    605c:	85d2                	mv	a1,s4
    605e:	8662                	mv	a2,s8
    6060:	69a020ef          	jal	86fa <__lshift>
    6064:	8a2a                	mv	s4,a0
    6066:	c80509e3          	beqz	a0,5cf8 <_strtod_l+0x4f0>
    606a:	01a05a63          	blez	s10,607e <_strtod_l+0x876>
    606e:	4522                	lw	a0,8(sp)
    6070:	85ce                	mv	a1,s3
    6072:	866a                	mv	a2,s10
    6074:	686020ef          	jal	86fa <__lshift>
    6078:	89aa                	mv	s3,a0
    607a:	c80500e3          	beqz	a0,5cfa <_strtod_l+0x4f2>
    607e:	5586                	lw	a1,96(sp)
    6080:	4522                	lw	a0,8(sp)
    6082:	8652                	mv	a2,s4
    6084:	7a6020ef          	jal	882a <__mdiff>
    6088:	8aaa                	mv	s5,a0
    608a:	c60508e3          	beqz	a0,5cfa <_strtod_l+0x4f2>
    608e:	00c52c03          	lw	s8,12(a0)
    6092:	85ce                	mv	a1,s3
    6094:	00052623          	sw	zero,12(a0)
    6098:	75c020ef          	jal	87f4 <__mcmp>
    609c:	0a055e63          	bgez	a0,6158 <_strtod_l+0x950>
    60a0:	009c6c33          	or	s8,s8,s1
    60a4:	100c1663          	bnez	s8,61b0 <_strtod_l+0x9a8>
    60a8:	00c41793          	sll	a5,s0,0xc
    60ac:	10079263          	bnez	a5,61b0 <_strtod_l+0x9a8>
    60b0:	7ff007b7          	lui	a5,0x7ff00
    60b4:	8fe1                	and	a5,a5,s0
    60b6:	06b00737          	lui	a4,0x6b00
    60ba:	0ef77b63          	bgeu	a4,a5,61b0 <_strtod_l+0x9a8>
    60be:	014aa783          	lw	a5,20(s5)
    60c2:	e791                	bnez	a5,60ce <_strtod_l+0x8c6>
    60c4:	010aa703          	lw	a4,16(s5)
    60c8:	4785                	li	a5,1
    60ca:	0ee7d363          	bge	a5,a4,61b0 <_strtod_l+0x9a8>
    60ce:	4522                	lw	a0,8(sp)
    60d0:	85d6                	mv	a1,s5
    60d2:	4605                	li	a2,1
    60d4:	626020ef          	jal	86fa <__lshift>
    60d8:	85ce                	mv	a1,s3
    60da:	8aaa                	mv	s5,a0
    60dc:	718020ef          	jal	87f4 <__mcmp>
    60e0:	0ca05863          	blez	a0,61b0 <_strtod_l+0x9a8>
    60e4:	7ff007b7          	lui	a5,0x7ff00
    60e8:	8fe1                	and	a5,a5,s0
    60ea:	0e0b8e63          	beqz	s7,61e6 <_strtod_l+0x9de>
    60ee:	06b00737          	lui	a4,0x6b00
    60f2:	0ef76a63          	bltu	a4,a5,61e6 <_strtod_l+0x9de>
    60f6:	03700737          	lui	a4,0x3700
    60fa:	d6f776e3          	bgeu	a4,a5,5e66 <_strtod_l+0x65e>
    60fe:	67a9                	lui	a5,0xa
    6100:	3107a603          	lw	a2,784(a5) # a310 <_global_impure_ptr+0x48>
    6104:	3147a683          	lw	a3,788(a5)
    6108:	8526                	mv	a0,s1
    610a:	85a2                	mv	a1,s0
    610c:	d80fb0ef          	jal	168c <__muldf3>
    6110:	842e                	mv	s0,a1
    6112:	8dc9                	or	a1,a1,a0
    6114:	84aa                	mv	s1,a0
    6116:	be059be3          	bnez	a1,5d0c <_strtod_l+0x504>
    611a:	4722                	lw	a4,8(sp)
    611c:	02200793          	li	a5,34
    6120:	c31c                	sw	a5,0(a4)
    6122:	b6ed                	j	5d0c <_strtod_l+0x504>
    6124:	4762                	lw	a4,24(sp)
    6126:	4d72                	lw	s10,28(sp)
    6128:	40f70c33          	sub	s8,a4,a5
    612c:	bd41                	j	5fbc <_strtod_l+0x7b4>
    612e:	be200693          	li	a3,-1054
    6132:	40f687b3          	sub	a5,a3,a5
    6136:	4c85                	li	s9,1
    6138:	00fc9cb3          	sll	s9,s9,a5
    613c:	4785                	li	a5,1
    613e:	d03e                	sw	a5,32(sp)
    6140:	b565                	j	5fe8 <_strtod_l+0x7e0>
    6142:	4c81                	li	s9,0
    6144:	bfe5                	j	613c <_strtod_l+0x934>
    6146:	5586                	lw	a1,96(sp)
    6148:	4522                	lw	a0,8(sp)
    614a:	866e                	mv	a2,s11
    614c:	5ae020ef          	jal	86fa <__lshift>
    6150:	d0aa                	sw	a0,96(sp)
    6152:	ee0518e3          	bnez	a0,6042 <_strtod_l+0x83a>
    6156:	b655                	j	5cfa <_strtod_l+0x4f2>
    6158:	e571                	bnez	a0,6224 <_strtod_l+0xa1c>
    615a:	00100737          	lui	a4,0x100
    615e:	177d                	add	a4,a4,-1 # fffff <_stack+0x77fff>
    6160:	00e477b3          	and	a5,s0,a4
    6164:	040c0963          	beqz	s8,61b6 <_strtod_l+0x9ae>
    6168:	04e79963          	bne	a5,a4,61ba <_strtod_l+0x9b2>
    616c:	577d                	li	a4,-1
    616e:	020b8063          	beqz	s7,618e <_strtod_l+0x986>
    6172:	7ff007b7          	lui	a5,0x7ff00
    6176:	8fe1                	and	a5,a5,s0
    6178:	06a006b7          	lui	a3,0x6a00
    617c:	00f6e963          	bltu	a3,a5,618e <_strtod_l+0x986>
    6180:	83d1                	srl	a5,a5,0x14
    6182:	06b00693          	li	a3,107
    6186:	40f687b3          	sub	a5,a3,a5
    618a:	00f71733          	sll	a4,a4,a5
    618e:	02e49663          	bne	s1,a4,61ba <_strtod_l+0x9b2>
    6192:	7ff007b7          	lui	a5,0x7ff00
    6196:	17fd                	add	a5,a5,-1 # 7fefffff <__share_mem_end__+0x7ed7ffff>
    6198:	00f41563          	bne	s0,a5,61a2 <_strtod_l+0x99a>
    619c:	57fd                	li	a5,-1
    619e:	b4f48ee3          	beq	s1,a5,5cfa <_strtod_l+0x4f2>
    61a2:	7ff007b7          	lui	a5,0x7ff00
    61a6:	8fe1                	and	a5,a5,s0
    61a8:	00100437          	lui	s0,0x100
    61ac:	943e                	add	s0,s0,a5
    61ae:	4481                	li	s1,0
    61b0:	f40b97e3          	bnez	s7,60fe <_strtod_l+0x8f6>
    61b4:	bea1                	j	5d0c <_strtod_l+0x504>
    61b6:	8fc5                	or	a5,a5,s1
    61b8:	d795                	beqz	a5,60e4 <_strtod_l+0x8dc>
    61ba:	020c8f63          	beqz	s9,61f8 <_strtod_l+0x9f0>
    61be:	008cfcb3          	and	s9,s9,s0
    61c2:	fe0c87e3          	beqz	s9,61b0 <_strtod_l+0x9a8>
    61c6:	865e                	mv	a2,s7
    61c8:	8526                	mv	a0,s1
    61ca:	85a2                	mv	a1,s0
    61cc:	020c0c63          	beqz	s8,6204 <_strtod_l+0x9fc>
    61d0:	de8ff0ef          	jal	57b8 <sulp>
    61d4:	862a                	mv	a2,a0
    61d6:	86ae                	mv	a3,a1
    61d8:	4542                	lw	a0,16(sp)
    61da:	45d2                	lw	a1,20(sp)
    61dc:	97ffa0ef          	jal	b5a <__adddf3>
    61e0:	84aa                	mv	s1,a0
    61e2:	842e                	mv	s0,a1
    61e4:	b7f1                	j	61b0 <_strtod_l+0x9a8>
    61e6:	fff00737          	lui	a4,0xfff00
    61ea:	00100437          	lui	s0,0x100
    61ee:	97ba                	add	a5,a5,a4
    61f0:	147d                	add	s0,s0,-1 # fffff <_stack+0x77fff>
    61f2:	8c5d                	or	s0,s0,a5
    61f4:	54fd                	li	s1,-1
    61f6:	bf6d                	j	61b0 <_strtod_l+0x9a8>
    61f8:	5782                	lw	a5,32(sp)
    61fa:	0097fdb3          	and	s11,a5,s1
    61fe:	fa0d89e3          	beqz	s11,61b0 <_strtod_l+0x9a8>
    6202:	b7d1                	j	61c6 <_strtod_l+0x9be>
    6204:	db4ff0ef          	jal	57b8 <sulp>
    6208:	862a                	mv	a2,a0
    620a:	86ae                	mv	a3,a1
    620c:	4542                	lw	a0,16(sp)
    620e:	45d2                	lw	a1,20(sp)
    6210:	8e7fb0ef          	jal	1af6 <__subdf3>
    6214:	4601                	li	a2,0
    6216:	4681                	li	a3,0
    6218:	84aa                	mv	s1,a0
    621a:	842e                	mv	s0,a1
    621c:	844fc0ef          	jal	2260 <__eqdf2>
    6220:	f941                	bnez	a0,61b0 <_strtod_l+0x9a8>
    6222:	b191                	j	5e66 <_strtod_l+0x65e>
    6224:	85ce                	mv	a1,s3
    6226:	8556                	mv	a0,s5
    6228:	13b020ef          	jal	8b62 <__ratio>
    622c:	5622                	lw	a2,40(sp)
    622e:	56b2                	lw	a3,44(sp)
    6230:	8d2a                	mv	s10,a0
    6232:	8cae                	mv	s9,a1
    6234:	930fc0ef          	jal	2364 <__ledf2>
    6238:	0ea04963          	bgtz	a0,632a <_strtod_l+0xb22>
    623c:	100c1863          	bnez	s8,634c <_strtod_l+0xb44>
    6240:	e8e1                	bnez	s1,6310 <_strtod_l+0xb08>
    6242:	00c41793          	sll	a5,s0,0xc
    6246:	ebf1                	bnez	a5,631a <_strtod_l+0xb12>
    6248:	67a9                	lui	a5,0xa
    624a:	2e07a603          	lw	a2,736(a5) # a2e0 <_global_impure_ptr+0x18>
    624e:	2e47a683          	lw	a3,740(a5)
    6252:	856a                	mv	a0,s10
    6254:	85e6                	mv	a1,s9
    6256:	90efc0ef          	jal	2364 <__ledf2>
    625a:	0c054463          	bltz	a0,6322 <_strtod_l+0xb1a>
    625e:	67a9                	lui	a5,0xa
    6260:	2d87a603          	lw	a2,728(a5) # a2d8 <_global_impure_ptr+0x10>
    6264:	2dc7a683          	lw	a3,732(a5)
    6268:	856a                	mv	a0,s10
    626a:	85e6                	mv	a1,s9
    626c:	c20fb0ef          	jal	168c <__muldf3>
    6270:	87aa                	mv	a5,a0
    6272:	8dae                	mv	s11,a1
    6274:	80000d37          	lui	s10,0x80000
    6278:	873e                	mv	a4,a5
    627a:	01bd4d33          	xor	s10,s10,s11
    627e:	7ff008b7          	lui	a7,0x7ff00
    6282:	01147cb3          	and	s9,s0,a7
    6286:	7fe006b7          	lui	a3,0x7fe00
    628a:	833a                	mv	t1,a4
    628c:	886a                	mv	a6,s10
    628e:	12dc9b63          	bne	s9,a3,63c4 <_strtod_l+0xbbc>
    6292:	fcb00837          	lui	a6,0xfcb00
    6296:	9822                	add	a6,a6,s0
    6298:	85c2                	mv	a1,a6
    629a:	8526                	mv	a0,s1
    629c:	c4be                	sw	a5,72(sp)
    629e:	d042                	sw	a6,32(sp)
    62a0:	c6ba                	sw	a4,76(sp)
    62a2:	c2a6                	sw	s1,68(sp)
    62a4:	6e8020ef          	jal	898c <__ulp>
    62a8:	4736                	lw	a4,76(sp)
    62aa:	86ea                	mv	a3,s10
    62ac:	863a                	mv	a2,a4
    62ae:	bdefb0ef          	jal	168c <__muldf3>
    62b2:	4316                	lw	t1,68(sp)
    62b4:	5802                	lw	a6,32(sp)
    62b6:	861a                	mv	a2,t1
    62b8:	86c2                	mv	a3,a6
    62ba:	8a1fa0ef          	jal	b5a <__adddf3>
    62be:	7ff008b7          	lui	a7,0x7ff00
    62c2:	00b8f8b3          	and	a7,a7,a1
    62c6:	7ca00737          	lui	a4,0x7ca00
    62ca:	47a6                	lw	a5,72(sp)
    62cc:	84aa                	mv	s1,a0
    62ce:	08e8e663          	bltu	a7,a4,635a <_strtod_l+0xb52>
    62d2:	4752                	lw	a4,20(sp)
    62d4:	7ff007b7          	lui	a5,0x7ff00
    62d8:	17fd                	add	a5,a5,-1 # 7fefffff <__share_mem_end__+0x7ed7ffff>
    62da:	00e79663          	bne	a5,a4,62e6 <_strtod_l+0xade>
    62de:	4742                	lw	a4,16(sp)
    62e0:	57fd                	li	a5,-1
    62e2:	a0e78ce3          	beq	a5,a4,5cfa <_strtod_l+0x4f2>
    62e6:	7ff00437          	lui	s0,0x7ff00
    62ea:	147d                	add	s0,s0,-1 # 7fefffff <__share_mem_end__+0x7ed7ffff>
    62ec:	54fd                	li	s1,-1
    62ee:	5586                	lw	a1,96(sp)
    62f0:	4522                	lw	a0,8(sp)
    62f2:	705010ef          	jal	81f6 <_Bfree>
    62f6:	4522                	lw	a0,8(sp)
    62f8:	85d2                	mv	a1,s4
    62fa:	6fd010ef          	jal	81f6 <_Bfree>
    62fe:	4522                	lw	a0,8(sp)
    6300:	85ce                	mv	a1,s3
    6302:	6f5010ef          	jal	81f6 <_Bfree>
    6306:	4522                	lw	a0,8(sp)
    6308:	85d6                	mv	a1,s5
    630a:	6ed010ef          	jal	81f6 <_Bfree>
    630e:	b935                	j	5f4a <_strtod_l+0x742>
    6310:	4785                	li	a5,1
    6312:	00f49463          	bne	s1,a5,631a <_strtod_l+0xb12>
    6316:	b40408e3          	beqz	s0,5e66 <_strtod_l+0x65e>
    631a:	4701                	li	a4,0
    631c:	bff00d37          	lui	s10,0xbff00
    6320:	a80d                	j	6352 <_strtod_l+0xb4a>
    6322:	4781                	li	a5,0
    6324:	3fe00db7          	lui	s11,0x3fe00
    6328:	b7b1                	j	6274 <_strtod_l+0xa6c>
    632a:	5642                	lw	a2,48(sp)
    632c:	56d2                	lw	a3,52(sp)
    632e:	856a                	mv	a0,s10
    6330:	85e6                	mv	a1,s9
    6332:	b5afb0ef          	jal	168c <__muldf3>
    6336:	872a                	mv	a4,a0
    6338:	8d2e                	mv	s10,a1
    633a:	87aa                	mv	a5,a0
    633c:	8dae                	mv	s11,a1
    633e:	f40c10e3          	bnez	s8,627e <_strtod_l+0xa76>
    6342:	800006b7          	lui	a3,0x80000
    6346:	00b6cd33          	xor	s10,a3,a1
    634a:	bf15                	j	627e <_strtod_l+0xa76>
    634c:	4701                	li	a4,0
    634e:	3ff00d37          	lui	s10,0x3ff00
    6352:	4781                	li	a5,0
    6354:	3ff00db7          	lui	s11,0x3ff00
    6358:	b71d                	j	627e <_strtod_l+0xa76>
    635a:	03500437          	lui	s0,0x3500
    635e:	942e                	add	s0,s0,a1
    6360:	f80b97e3          	bnez	s7,62ee <_strtod_l+0xae6>
    6364:	7ff00737          	lui	a4,0x7ff00
    6368:	8f61                	and	a4,a4,s0
    636a:	f8ec92e3          	bne	s9,a4,62ee <_strtod_l+0xae6>
    636e:	853e                	mv	a0,a5
    6370:	85ee                	mv	a1,s11
    6372:	8d3e                	mv	s10,a5
    6374:	98cfc0ef          	jal	2500 <__fixdfdi>
    6378:	a20fc0ef          	jal	2598 <__floatdidf>
    637c:	862a                	mv	a2,a0
    637e:	86ae                	mv	a3,a1
    6380:	856a                	mv	a0,s10
    6382:	85ee                	mv	a1,s11
    6384:	f72fb0ef          	jal	1af6 <__subdf3>
    6388:	00c41793          	sll	a5,s0,0xc
    638c:	83b1                	srl	a5,a5,0xc
    638e:	8fc5                	or	a5,a5,s1
    6390:	0187e7b3          	or	a5,a5,s8
    6394:	8d2a                	mv	s10,a0
    6396:	8cae                	mv	s9,a1
    6398:	c7d5                	beqz	a5,6444 <_strtod_l+0xc3c>
    639a:	67a9                	lui	a5,0xa
    639c:	2f87a603          	lw	a2,760(a5) # a2f8 <_global_impure_ptr+0x30>
    63a0:	2fc7a683          	lw	a3,764(a5)
    63a4:	fc1fb0ef          	jal	2364 <__ledf2>
    63a8:	960542e3          	bltz	a0,5d0c <_strtod_l+0x504>
    63ac:	67a9                	lui	a5,0xa
    63ae:	3007a603          	lw	a2,768(a5) # a300 <_global_impure_ptr+0x38>
    63b2:	3047a683          	lw	a3,772(a5)
    63b6:	856a                	mv	a0,s10
    63b8:	85e6                	mv	a1,s9
    63ba:	f11fb0ef          	jal	22ca <__gedf2>
    63be:	f2a058e3          	blez	a0,62ee <_strtod_l+0xae6>
    63c2:	b2a9                	j	5d0c <_strtod_l+0x504>
    63c4:	040b8b63          	beqz	s7,641a <_strtod_l+0xc12>
    63c8:	06a00737          	lui	a4,0x6a00
    63cc:	05976763          	bltu	a4,s9,641a <_strtod_l+0xc12>
    63d0:	5662                	lw	a2,56(sp)
    63d2:	56f2                	lw	a3,60(sp)
    63d4:	853e                	mv	a0,a5
    63d6:	85ee                	mv	a1,s11
    63d8:	c29a                	sw	t1,68(sp)
    63da:	d03e                	sw	a5,32(sp)
    63dc:	c4ea                	sw	s10,72(sp)
    63de:	f87fb0ef          	jal	2364 <__ledf2>
    63e2:	5782                	lw	a5,32(sp)
    63e4:	4316                	lw	t1,68(sp)
    63e6:	4826                	lw	a6,72(sp)
    63e8:	02a04463          	bgtz	a0,6410 <_strtod_l+0xc08>
    63ec:	853e                	mv	a0,a5
    63ee:	85ee                	mv	a1,s11
    63f0:	d13fb0ef          	jal	2102 <__fixunsdfsi>
    63f4:	e111                	bnez	a0,63f8 <_strtod_l+0xbf0>
    63f6:	4505                	li	a0,1
    63f8:	d6ffb0ef          	jal	2166 <__floatunsidf>
    63fc:	832a                	mv	t1,a0
    63fe:	87aa                	mv	a5,a0
    6400:	8dae                	mv	s11,a1
    6402:	882e                	mv	a6,a1
    6404:	000c1663          	bnez	s8,6410 <_strtod_l+0xc08>
    6408:	80000737          	lui	a4,0x80000
    640c:	00b74833          	xor	a6,a4,a1
    6410:	06b00737          	lui	a4,0x6b00
    6414:	9742                	add	a4,a4,a6
    6416:	41970833          	sub	a6,a4,s9
    641a:	4542                	lw	a0,16(sp)
    641c:	45d2                	lw	a1,20(sp)
    641e:	849a                	mv	s1,t1
    6420:	8442                	mv	s0,a6
    6422:	d03e                	sw	a5,32(sp)
    6424:	568020ef          	jal	898c <__ulp>
    6428:	862a                	mv	a2,a0
    642a:	86ae                	mv	a3,a1
    642c:	8526                	mv	a0,s1
    642e:	85a2                	mv	a1,s0
    6430:	a5cfb0ef          	jal	168c <__muldf3>
    6434:	4642                	lw	a2,16(sp)
    6436:	46d2                	lw	a3,20(sp)
    6438:	f22fa0ef          	jal	b5a <__adddf3>
    643c:	5782                	lw	a5,32(sp)
    643e:	84aa                	mv	s1,a0
    6440:	842e                	mv	s0,a1
    6442:	bf39                	j	6360 <_strtod_l+0xb58>
    6444:	67a9                	lui	a5,0xa
    6446:	3087a603          	lw	a2,776(a5) # a308 <_global_impure_ptr+0x40>
    644a:	30c7a683          	lw	a3,780(a5)
    644e:	f17fb0ef          	jal	2364 <__ledf2>
    6452:	e8055ee3          	bgez	a0,62ee <_strtod_l+0xae6>
    6456:	8b7ff06f          	j	5d0c <_strtod_l+0x504>
    645a:	06500693          	li	a3,101
    645e:	00d78763          	beq	a5,a3,646c <_strtod_l+0xc64>
    6462:	04500693          	li	a3,69
    6466:	4505                	li	a0,1
    6468:	eed79f63          	bne	a5,a3,5b66 <_strtod_l+0x35e>
    646c:	4a01                	li	s4,0
    646e:	4505                	li	a0,1
    6470:	d74ff06f          	j	59e4 <_strtod_l+0x1dc>

00006474 <_strtod_r>:
    6474:	011506b7          	lui	a3,0x1150
    6478:	06068693          	add	a3,a3,96 # 1150060 <__global_locale>
    647c:	b8cff06f          	j	5808 <_strtod_l>

00006480 <_strtol_l.isra.0>:
    6480:	1141                	add	sp,sp,-16
    6482:	c606                	sw	ra,12(sp)
    6484:	c422                	sw	s0,8(sp)
    6486:	02400793          	li	a5,36
    648a:	06d7e363          	bltu	a5,a3,64f0 <_strtol_l.isra.0+0x70>
    648e:	4705                	li	a4,1
    6490:	87ae                	mv	a5,a1
    6492:	04e68f63          	beq	a3,a4,64f0 <_strtol_l.isra.0+0x70>
    6496:	68a9                	lui	a7,0xa
    6498:	8f2a                	mv	t5,a0
    649a:	05988893          	add	a7,a7,89 # a059 <_ctype_+0x1>
    649e:	833e                	mv	t1,a5
    64a0:	0007c703          	lbu	a4,0(a5)
    64a4:	0785                	add	a5,a5,1
    64a6:	01170533          	add	a0,a4,a7
    64aa:	00054803          	lbu	a6,0(a0)
    64ae:	00887813          	and	a6,a6,8
    64b2:	fe0816e3          	bnez	a6,649e <_strtol_l.isra.0+0x1e>
    64b6:	02d00513          	li	a0,45
    64ba:	04a71463          	bne	a4,a0,6502 <_strtol_l.isra.0+0x82>
    64be:	0007c703          	lbu	a4,0(a5)
    64c2:	4f85                	li	t6,1
    64c4:	00230793          	add	a5,t1,2
    64c8:	fef6f513          	and	a0,a3,-17
    64cc:	ed21                	bnez	a0,6524 <_strtol_l.isra.0+0xa4>
    64ce:	03000513          	li	a0,48
    64d2:	04a71263          	bne	a4,a0,6516 <_strtol_l.isra.0+0x96>
    64d6:	0007c803          	lbu	a6,0(a5)
    64da:	05800513          	li	a0,88
    64de:	0df87813          	and	a6,a6,223
    64e2:	02a81a63          	bne	a6,a0,6516 <_strtol_l.isra.0+0x96>
    64e6:	0017c703          	lbu	a4,1(a5)
    64ea:	0789                	add	a5,a5,2
    64ec:	46c1                	li	a3,16
    64ee:	a81d                	j	6524 <_strtol_l.isra.0+0xa4>
    64f0:	93afe0ef          	jal	462a <__errno>
    64f4:	47d9                	li	a5,22
    64f6:	c11c                	sw	a5,0(a0)
    64f8:	4501                	li	a0,0
    64fa:	40b2                	lw	ra,12(sp)
    64fc:	4422                	lw	s0,8(sp)
    64fe:	0141                	add	sp,sp,16
    6500:	8082                	ret
    6502:	02b00513          	li	a0,43
    6506:	4f81                	li	t6,0
    6508:	fca710e3          	bne	a4,a0,64c8 <_strtol_l.isra.0+0x48>
    650c:	0007c703          	lbu	a4,0(a5)
    6510:	00230793          	add	a5,t1,2
    6514:	bf55                	j	64c8 <_strtol_l.isra.0+0x48>
    6516:	faf9                	bnez	a3,64ec <_strtol_l.isra.0+0x6c>
    6518:	03000513          	li	a0,48
    651c:	46a9                	li	a3,10
    651e:	00a71363          	bne	a4,a0,6524 <_strtol_l.isra.0+0xa4>
    6522:	46a1                	li	a3,8
    6524:	800008b7          	lui	a7,0x80000
    6528:	18fd                	add	a7,a7,-1 # 7fffffff <__share_mem_end__+0x7ee7ffff>
    652a:	98fe                	add	a7,a7,t6
    652c:	02d8f2b3          	remu	t0,a7,a3
    6530:	4301                	li	t1,0
    6532:	4501                	li	a0,0
    6534:	43a5                	li	t2,9
    6536:	4ee5                	li	t4,25
    6538:	547d                	li	s0,-1
    653a:	02d8de33          	divu	t3,a7,a3
    653e:	fd070813          	add	a6,a4,-48 # 6afffd0 <__share_mem_end__+0x597ffd0>
    6542:	0303e663          	bltu	t2,a6,656e <_strtol_l.isra.0+0xee>
    6546:	8742                	mv	a4,a6
    6548:	04d75163          	bge	a4,a3,658a <_strtol_l.isra.0+0x10a>
    654c:	00830d63          	beq	t1,s0,6566 <_strtol_l.isra.0+0xe6>
    6550:	537d                	li	t1,-1
    6552:	00ae6a63          	bltu	t3,a0,6566 <_strtol_l.isra.0+0xe6>
    6556:	00ae1463          	bne	t3,a0,655e <_strtol_l.isra.0+0xde>
    655a:	00e2c663          	blt	t0,a4,6566 <_strtol_l.isra.0+0xe6>
    655e:	4305                	li	t1,1
    6560:	02a68533          	mul	a0,a3,a0
    6564:	953a                	add	a0,a0,a4
    6566:	0785                	add	a5,a5,1
    6568:	fff7c703          	lbu	a4,-1(a5)
    656c:	bfc9                	j	653e <_strtol_l.isra.0+0xbe>
    656e:	fbf70813          	add	a6,a4,-65
    6572:	010ee563          	bltu	t4,a6,657c <_strtol_l.isra.0+0xfc>
    6576:	fc970713          	add	a4,a4,-55
    657a:	b7f9                	j	6548 <_strtol_l.isra.0+0xc8>
    657c:	f9f70813          	add	a6,a4,-97
    6580:	010ee563          	bltu	t4,a6,658a <_strtol_l.isra.0+0x10a>
    6584:	fa970713          	add	a4,a4,-87
    6588:	b7c1                	j	6548 <_strtol_l.isra.0+0xc8>
    658a:	577d                	li	a4,-1
    658c:	00e31b63          	bne	t1,a4,65a2 <_strtol_l.isra.0+0x122>
    6590:	02200713          	li	a4,34
    6594:	00ef2023          	sw	a4,0(t5)
    6598:	8546                	mv	a0,a7
    659a:	d225                	beqz	a2,64fa <_strtol_l.isra.0+0x7a>
    659c:	fff78593          	add	a1,a5,-1
    65a0:	a801                	j	65b0 <_strtol_l.isra.0+0x130>
    65a2:	000f8463          	beqz	t6,65aa <_strtol_l.isra.0+0x12a>
    65a6:	40a00533          	neg	a0,a0
    65aa:	da21                	beqz	a2,64fa <_strtol_l.isra.0+0x7a>
    65ac:	fe0318e3          	bnez	t1,659c <_strtol_l.isra.0+0x11c>
    65b0:	c20c                	sw	a1,0(a2)
    65b2:	b7a1                	j	64fa <_strtol_l.isra.0+0x7a>

000065b4 <_strtol_r>:
    65b4:	b5f1                	j	6480 <_strtol_l.isra.0>

000065b6 <__swbuf_r>:
    65b6:	1101                	add	sp,sp,-32
    65b8:	cc22                	sw	s0,24(sp)
    65ba:	ca26                	sw	s1,20(sp)
    65bc:	c84a                	sw	s2,16(sp)
    65be:	ce06                	sw	ra,28(sp)
    65c0:	c64e                	sw	s3,12(sp)
    65c2:	84aa                	mv	s1,a0
    65c4:	892e                	mv	s2,a1
    65c6:	8432                	mv	s0,a2
    65c8:	c509                	beqz	a0,65d2 <__swbuf_r+0x1c>
    65ca:	4d1c                	lw	a5,24(a0)
    65cc:	e399                	bnez	a5,65d2 <__swbuf_r+0x1c>
    65ce:	11e010ef          	jal	76ec <__sinit>
    65d2:	67a9                	lui	a5,0xa
    65d4:	19c78793          	add	a5,a5,412 # a19c <__sf_fake_stdin>
    65d8:	02f41863          	bne	s0,a5,6608 <__swbuf_r+0x52>
    65dc:	40c0                	lw	s0,4(s1)
    65de:	4c1c                	lw	a5,24(s0)
    65e0:	c41c                	sw	a5,8(s0)
    65e2:	00c45783          	lhu	a5,12(s0) # 350000c <__share_mem_end__+0x238000c>
    65e6:	8ba1                	and	a5,a5,8
    65e8:	c399                	beqz	a5,65ee <__swbuf_r+0x38>
    65ea:	481c                	lw	a5,16(s0)
    65ec:	ef85                	bnez	a5,6624 <__swbuf_r+0x6e>
    65ee:	85a2                	mv	a1,s0
    65f0:	8526                	mv	a0,s1
    65f2:	2051                	jal	6676 <__swsetup_r>
    65f4:	c905                	beqz	a0,6624 <__swbuf_r+0x6e>
    65f6:	597d                	li	s2,-1
    65f8:	40f2                	lw	ra,28(sp)
    65fa:	4462                	lw	s0,24(sp)
    65fc:	44d2                	lw	s1,20(sp)
    65fe:	49b2                	lw	s3,12(sp)
    6600:	854a                	mv	a0,s2
    6602:	4942                	lw	s2,16(sp)
    6604:	6105                	add	sp,sp,32
    6606:	8082                	ret
    6608:	67a9                	lui	a5,0xa
    660a:	17c78793          	add	a5,a5,380 # a17c <__sf_fake_stdout>
    660e:	00f41463          	bne	s0,a5,6616 <__swbuf_r+0x60>
    6612:	4480                	lw	s0,8(s1)
    6614:	b7e9                	j	65de <__swbuf_r+0x28>
    6616:	67a9                	lui	a5,0xa
    6618:	15c78793          	add	a5,a5,348 # a15c <__sf_fake_stderr>
    661c:	fcf411e3          	bne	s0,a5,65de <__swbuf_r+0x28>
    6620:	44c0                	lw	s0,12(s1)
    6622:	bf75                	j	65de <__swbuf_r+0x28>
    6624:	481c                	lw	a5,16(s0)
    6626:	4008                	lw	a0,0(s0)
    6628:	0ff97993          	zext.b	s3,s2
    662c:	0ff97913          	zext.b	s2,s2
    6630:	8d1d                	sub	a0,a0,a5
    6632:	485c                	lw	a5,20(s0)
    6634:	00f54763          	blt	a0,a5,6642 <__swbuf_r+0x8c>
    6638:	85a2                	mv	a1,s0
    663a:	8526                	mv	a0,s1
    663c:	79f000ef          	jal	75da <_fflush_r>
    6640:	f95d                	bnez	a0,65f6 <__swbuf_r+0x40>
    6642:	441c                	lw	a5,8(s0)
    6644:	0505                	add	a0,a0,1
    6646:	17fd                	add	a5,a5,-1
    6648:	c41c                	sw	a5,8(s0)
    664a:	401c                	lw	a5,0(s0)
    664c:	00178713          	add	a4,a5,1
    6650:	c018                	sw	a4,0(s0)
    6652:	01378023          	sb	s3,0(a5)
    6656:	485c                	lw	a5,20(s0)
    6658:	00a78963          	beq	a5,a0,666a <__swbuf_r+0xb4>
    665c:	00c45783          	lhu	a5,12(s0)
    6660:	8b85                	and	a5,a5,1
    6662:	dbd9                	beqz	a5,65f8 <__swbuf_r+0x42>
    6664:	47a9                	li	a5,10
    6666:	f8f919e3          	bne	s2,a5,65f8 <__swbuf_r+0x42>
    666a:	85a2                	mv	a1,s0
    666c:	8526                	mv	a0,s1
    666e:	76d000ef          	jal	75da <_fflush_r>
    6672:	d159                	beqz	a0,65f8 <__swbuf_r+0x42>
    6674:	b749                	j	65f6 <__swbuf_r+0x40>

00006676 <__swsetup_r>:
    6676:	1141                	add	sp,sp,-16
    6678:	c226                	sw	s1,4(sp)
    667a:	9cc1a483          	lw	s1,-1588(gp) # 11501cc <_impure_ptr>
    667e:	c422                	sw	s0,8(sp)
    6680:	c04a                	sw	s2,0(sp)
    6682:	c606                	sw	ra,12(sp)
    6684:	892a                	mv	s2,a0
    6686:	842e                	mv	s0,a1
    6688:	c491                	beqz	s1,6694 <__swsetup_r+0x1e>
    668a:	4c9c                	lw	a5,24(s1)
    668c:	e781                	bnez	a5,6694 <__swsetup_r+0x1e>
    668e:	8526                	mv	a0,s1
    6690:	05c010ef          	jal	76ec <__sinit>
    6694:	67a9                	lui	a5,0xa
    6696:	19c78793          	add	a5,a5,412 # a19c <__sf_fake_stdin>
    669a:	02f41463          	bne	s0,a5,66c2 <__swsetup_r+0x4c>
    669e:	40c0                	lw	s0,4(s1)
    66a0:	00c41783          	lh	a5,12(s0)
    66a4:	0087f713          	and	a4,a5,8
    66a8:	eb25                	bnez	a4,6718 <__swsetup_r+0xa2>
    66aa:	0107f713          	and	a4,a5,16
    66ae:	eb05                	bnez	a4,66de <__swsetup_r+0x68>
    66b0:	4725                	li	a4,9
    66b2:	00e92023          	sw	a4,0(s2)
    66b6:	0407e793          	or	a5,a5,64
    66ba:	00f41623          	sh	a5,12(s0)
    66be:	557d                	li	a0,-1
    66c0:	a859                	j	6756 <__swsetup_r+0xe0>
    66c2:	67a9                	lui	a5,0xa
    66c4:	17c78793          	add	a5,a5,380 # a17c <__sf_fake_stdout>
    66c8:	00f41463          	bne	s0,a5,66d0 <__swsetup_r+0x5a>
    66cc:	4480                	lw	s0,8(s1)
    66ce:	bfc9                	j	66a0 <__swsetup_r+0x2a>
    66d0:	67a9                	lui	a5,0xa
    66d2:	15c78793          	add	a5,a5,348 # a15c <__sf_fake_stderr>
    66d6:	fcf415e3          	bne	s0,a5,66a0 <__swsetup_r+0x2a>
    66da:	44c0                	lw	s0,12(s1)
    66dc:	b7d1                	j	66a0 <__swsetup_r+0x2a>
    66de:	8b91                	and	a5,a5,4
    66e0:	c795                	beqz	a5,670c <__swsetup_r+0x96>
    66e2:	584c                	lw	a1,52(s0)
    66e4:	c991                	beqz	a1,66f8 <__swsetup_r+0x82>
    66e6:	04440793          	add	a5,s0,68
    66ea:	00f58563          	beq	a1,a5,66f4 <__swsetup_r+0x7e>
    66ee:	854a                	mv	a0,s2
    66f0:	5aa020ef          	jal	8c9a <_free_r>
    66f4:	02042a23          	sw	zero,52(s0)
    66f8:	00c45783          	lhu	a5,12(s0)
    66fc:	00042223          	sw	zero,4(s0)
    6700:	fdb7f793          	and	a5,a5,-37
    6704:	00f41623          	sh	a5,12(s0)
    6708:	481c                	lw	a5,16(s0)
    670a:	c01c                	sw	a5,0(s0)
    670c:	00c45783          	lhu	a5,12(s0)
    6710:	0087e793          	or	a5,a5,8
    6714:	00f41623          	sh	a5,12(s0)
    6718:	481c                	lw	a5,16(s0)
    671a:	ef89                	bnez	a5,6734 <__swsetup_r+0xbe>
    671c:	00c45783          	lhu	a5,12(s0)
    6720:	20000713          	li	a4,512
    6724:	2807f793          	and	a5,a5,640
    6728:	00e78663          	beq	a5,a4,6734 <__swsetup_r+0xbe>
    672c:	85a2                	mv	a1,s0
    672e:	854a                	mv	a0,s2
    6730:	119010ef          	jal	8048 <__smakebuf_r>
    6734:	00c41783          	lh	a5,12(s0)
    6738:	0017f713          	and	a4,a5,1
    673c:	c31d                	beqz	a4,6762 <__swsetup_r+0xec>
    673e:	4858                	lw	a4,20(s0)
    6740:	00042423          	sw	zero,8(s0)
    6744:	40e00733          	neg	a4,a4
    6748:	cc18                	sw	a4,24(s0)
    674a:	4818                	lw	a4,16(s0)
    674c:	4501                	li	a0,0
    674e:	e701                	bnez	a4,6756 <__swsetup_r+0xe0>
    6750:	0807f713          	and	a4,a5,128
    6754:	f32d                	bnez	a4,66b6 <__swsetup_r+0x40>
    6756:	40b2                	lw	ra,12(sp)
    6758:	4422                	lw	s0,8(sp)
    675a:	4492                	lw	s1,4(sp)
    675c:	4902                	lw	s2,0(sp)
    675e:	0141                	add	sp,sp,16
    6760:	8082                	ret
    6762:	0027f713          	and	a4,a5,2
    6766:	4681                	li	a3,0
    6768:	e311                	bnez	a4,676c <__swsetup_r+0xf6>
    676a:	4854                	lw	a3,20(s0)
    676c:	c414                	sw	a3,8(s0)
    676e:	bff1                	j	674a <__swsetup_r+0xd4>

00006770 <abort>:
    6770:	1141                	add	sp,sp,-16
    6772:	4519                	li	a0,6
    6774:	c606                	sw	ra,12(sp)
    6776:	301020ef          	jal	9276 <raise>
    677a:	4505                	li	a0,1
    677c:	597020ef          	jal	9512 <_exit>

00006780 <quorem>:
    6780:	1101                	add	sp,sp,-32
    6782:	cc22                	sw	s0,24(sp)
    6784:	491c                	lw	a5,16(a0)
    6786:	4980                	lw	s0,16(a1)
    6788:	ce06                	sw	ra,28(sp)
    678a:	ca26                	sw	s1,20(sp)
    678c:	c84a                	sw	s2,16(sp)
    678e:	c64e                	sw	s3,12(sp)
    6790:	c452                	sw	s4,8(sp)
    6792:	c256                	sw	s5,4(sp)
    6794:	1087cc63          	blt	a5,s0,68ac <quorem+0x12c>
    6798:	147d                	add	s0,s0,-1
    679a:	00241613          	sll	a2,s0,0x2
    679e:	01458a93          	add	s5,a1,20
    67a2:	00ca8a33          	add	s4,s5,a2
    67a6:	01450993          	add	s3,a0,20
    67aa:	000a2783          	lw	a5,0(s4)
    67ae:	964e                	add	a2,a2,s3
    67b0:	4218                	lw	a4,0(a2)
    67b2:	0785                	add	a5,a5,1
    67b4:	892a                	mv	s2,a0
    67b6:	02f754b3          	divu	s1,a4,a5
    67ba:	06f76463          	bltu	a4,a5,6822 <quorem+0xa2>
    67be:	6841                	lui	a6,0x10
    67c0:	834e                	mv	t1,s3
    67c2:	88d6                	mv	a7,s5
    67c4:	4e01                	li	t3,0
    67c6:	4e81                	li	t4,0
    67c8:	187d                	add	a6,a6,-1 # ffff <__fast_load_addr__+0x5a9f>
    67ca:	0008a703          	lw	a4,0(a7)
    67ce:	0891                	add	a7,a7,4
    67d0:	0311                	add	t1,t1,4
    67d2:	01077533          	and	a0,a4,a6
    67d6:	8341                	srl	a4,a4,0x10
    67d8:	02950533          	mul	a0,a0,s1
    67dc:	02970733          	mul	a4,a4,s1
    67e0:	9572                	add	a0,a0,t3
    67e2:	01055793          	srl	a5,a0,0x10
    67e6:	01057533          	and	a0,a0,a6
    67ea:	973e                	add	a4,a4,a5
    67ec:	ffc32783          	lw	a5,-4(t1)
    67f0:	01075e13          	srl	t3,a4,0x10
    67f4:	01077733          	and	a4,a4,a6
    67f8:	0107f6b3          	and	a3,a5,a6
    67fc:	8e89                	sub	a3,a3,a0
    67fe:	96f6                	add	a3,a3,t4
    6800:	83c1                	srl	a5,a5,0x10
    6802:	8f99                	sub	a5,a5,a4
    6804:	4106d713          	sra	a4,a3,0x10
    6808:	97ba                	add	a5,a5,a4
    680a:	4107de93          	sra	t4,a5,0x10
    680e:	0106f6b3          	and	a3,a3,a6
    6812:	07c2                	sll	a5,a5,0x10
    6814:	8edd                	or	a3,a3,a5
    6816:	fed32e23          	sw	a3,-4(t1)
    681a:	fb1a78e3          	bgeu	s4,a7,67ca <quorem+0x4a>
    681e:	421c                	lw	a5,0(a2)
    6820:	c7bd                	beqz	a5,688e <quorem+0x10e>
    6822:	854a                	mv	a0,s2
    6824:	7d1010ef          	jal	87f4 <__mcmp>
    6828:	04054663          	bltz	a0,6874 <quorem+0xf4>
    682c:	6641                	lui	a2,0x10
    682e:	85ce                	mv	a1,s3
    6830:	86d6                	mv	a3,s5
    6832:	4801                	li	a6,0
    6834:	167d                	add	a2,a2,-1 # ffff <__fast_load_addr__+0x5a9f>
    6836:	4288                	lw	a0,0(a3)
    6838:	419c                	lw	a5,0(a1)
    683a:	0691                	add	a3,a3,4
    683c:	00c578b3          	and	a7,a0,a2
    6840:	00c7f733          	and	a4,a5,a2
    6844:	41170733          	sub	a4,a4,a7
    6848:	9742                	add	a4,a4,a6
    684a:	8141                	srl	a0,a0,0x10
    684c:	83c1                	srl	a5,a5,0x10
    684e:	8f89                	sub	a5,a5,a0
    6850:	41075513          	sra	a0,a4,0x10
    6854:	97aa                	add	a5,a5,a0
    6856:	4107d813          	sra	a6,a5,0x10
    685a:	8f71                	and	a4,a4,a2
    685c:	07c2                	sll	a5,a5,0x10
    685e:	8f5d                	or	a4,a4,a5
    6860:	c198                	sw	a4,0(a1)
    6862:	0591                	add	a1,a1,4
    6864:	fcda79e3          	bgeu	s4,a3,6836 <quorem+0xb6>
    6868:	00241793          	sll	a5,s0,0x2
    686c:	97ce                	add	a5,a5,s3
    686e:	4398                	lw	a4,0(a5)
    6870:	cb05                	beqz	a4,68a0 <quorem+0x120>
    6872:	0485                	add	s1,s1,1
    6874:	8526                	mv	a0,s1
    6876:	40f2                	lw	ra,28(sp)
    6878:	4462                	lw	s0,24(sp)
    687a:	44d2                	lw	s1,20(sp)
    687c:	4942                	lw	s2,16(sp)
    687e:	49b2                	lw	s3,12(sp)
    6880:	4a22                	lw	s4,8(sp)
    6882:	4a92                	lw	s5,4(sp)
    6884:	6105                	add	sp,sp,32
    6886:	8082                	ret
    6888:	421c                	lw	a5,0(a2)
    688a:	e789                	bnez	a5,6894 <quorem+0x114>
    688c:	147d                	add	s0,s0,-1
    688e:	1671                	add	a2,a2,-4
    6890:	fec9ece3          	bltu	s3,a2,6888 <quorem+0x108>
    6894:	00892823          	sw	s0,16(s2)
    6898:	b769                	j	6822 <quorem+0xa2>
    689a:	4398                	lw	a4,0(a5)
    689c:	e709                	bnez	a4,68a6 <quorem+0x126>
    689e:	147d                	add	s0,s0,-1
    68a0:	17f1                	add	a5,a5,-4
    68a2:	fef9ece3          	bltu	s3,a5,689a <quorem+0x11a>
    68a6:	00892823          	sw	s0,16(s2)
    68aa:	b7e1                	j	6872 <quorem+0xf2>
    68ac:	4501                	li	a0,0
    68ae:	b7e1                	j	6876 <quorem+0xf6>

000068b0 <_dtoa_r>:
    68b0:	7171                	add	sp,sp,-176
    68b2:	de3e                	sw	a5,60(sp)
    68b4:	515c                	lw	a5,36(a0)
    68b6:	d522                	sw	s0,168(sp)
    68b8:	d14a                	sw	s2,160(sp)
    68ba:	cd52                	sw	s4,152(sp)
    68bc:	cb56                	sw	s5,148(sp)
    68be:	c95a                	sw	s6,144(sp)
    68c0:	d706                	sw	ra,172(sp)
    68c2:	d326                	sw	s1,164(sp)
    68c4:	cf4e                	sw	s3,156(sp)
    68c6:	c75e                	sw	s7,140(sp)
    68c8:	c562                	sw	s8,136(sp)
    68ca:	c366                	sw	s9,132(sp)
    68cc:	c16a                	sw	s10,128(sp)
    68ce:	deee                	sw	s11,124(sp)
    68d0:	c62a                	sw	a0,12(sp)
    68d2:	ce36                	sw	a3,28(sp)
    68d4:	d23a                	sw	a4,36(sp)
    68d6:	d446                	sw	a7,40(sp)
    68d8:	8aae                	mv	s5,a1
    68da:	8432                	mv	s0,a2
    68dc:	8942                	mv	s2,a6
    68de:	8a2e                	mv	s4,a1
    68e0:	8b32                	mv	s6,a2
    68e2:	eb95                	bnez	a5,6916 <_dtoa_r+0x66>
    68e4:	4541                	li	a0,16
    68e6:	009010ef          	jal	80ee <malloc>
    68ea:	47b2                	lw	a5,12(sp)
    68ec:	d3c8                	sw	a0,36(a5)
    68ee:	ed01                	bnez	a0,6906 <_dtoa_r+0x56>
    68f0:	66a9                	lui	a3,0xa
    68f2:	dfc68693          	add	a3,a3,-516 # 9dfc <s_wdgs+0x1b0>
    68f6:	4601                	li	a2,0
    68f8:	0ea00593          	li	a1,234
    68fc:	6529                	lui	a0,0xa
    68fe:	e1450513          	add	a0,a0,-492 # 9e14 <s_wdgs+0x1c8>
    6902:	cf3fd0ef          	jal	45f4 <__assert_func>
    6906:	00052223          	sw	zero,4(a0)
    690a:	00052423          	sw	zero,8(a0)
    690e:	00052023          	sw	zero,0(a0)
    6912:	00052623          	sw	zero,12(a0)
    6916:	47b2                	lw	a5,12(sp)
    6918:	53dc                	lw	a5,36(a5)
    691a:	438c                	lw	a1,0(a5)
    691c:	cd91                	beqz	a1,6938 <_dtoa_r+0x88>
    691e:	43d8                	lw	a4,4(a5)
    6920:	4532                	lw	a0,12(sp)
    6922:	4785                	li	a5,1
    6924:	00e797b3          	sll	a5,a5,a4
    6928:	c59c                	sw	a5,8(a1)
    692a:	c1d8                	sw	a4,4(a1)
    692c:	0cb010ef          	jal	81f6 <_Bfree>
    6930:	47b2                	lw	a5,12(sp)
    6932:	53dc                	lw	a5,36(a5)
    6934:	0007a023          	sw	zero,0(a5)
    6938:	04045563          	bgez	s0,6982 <_dtoa_r+0xd2>
    693c:	4785                	li	a5,1
    693e:	0406                	sll	s0,s0,0x1
    6940:	00f92023          	sw	a5,0(s2)
    6944:	00145b13          	srl	s6,s0,0x1
    6948:	7ff007b7          	lui	a5,0x7ff00
    694c:	00fb7733          	and	a4,s6,a5
    6950:	02f71c63          	bne	a4,a5,6988 <_dtoa_r+0xd8>
    6954:	5772                	lw	a4,60(sp)
    6956:	6789                	lui	a5,0x2
    6958:	0b32                	sll	s6,s6,0xc
    695a:	70f78793          	add	a5,a5,1807 # 270f <__extenddftf2+0xd>
    695e:	00cb5b13          	srl	s6,s6,0xc
    6962:	c31c                	sw	a5,0(a4)
    6964:	015b6b33          	or	s6,s6,s5
    6968:	2c0b00e3          	beqz	s6,7428 <_dtoa_r+0xb78>
    696c:	5722                	lw	a4,40(sp)
    696e:	67a9                	lui	a5,0xa
    6970:	df878413          	add	s0,a5,-520 # 9df8 <s_wdgs+0x1ac>
    6974:	2c0704e3          	beqz	a4,743c <_dtoa_r+0xb8c>
    6978:	67a9                	lui	a5,0xa
    697a:	dfb78793          	add	a5,a5,-517 # 9dfb <s_wdgs+0x1af>
    697e:	2bb0006f          	j	7438 <_dtoa_r+0xb88>
    6982:	00092023          	sw	zero,0(s2)
    6986:	b7c9                	j	6948 <_dtoa_r+0x98>
    6988:	4601                	li	a2,0
    698a:	4681                	li	a3,0
    698c:	8556                	mv	a0,s5
    698e:	85da                	mv	a1,s6
    6990:	8bd6                	mv	s7,s5
    6992:	dc56                	sw	s5,56(sp)
    6994:	d85a                	sw	s6,48(sp)
    6996:	8cbfb0ef          	jal	2260 <__eqdf2>
    699a:	e105                	bnez	a0,69ba <_dtoa_r+0x10a>
    699c:	5772                	lw	a4,60(sp)
    699e:	4785                	li	a5,1
    69a0:	c31c                	sw	a5,0(a4)
    69a2:	57a2                	lw	a5,40(sp)
    69a4:	c791                	beqz	a5,69b0 <_dtoa_r+0x100>
    69a6:	5722                	lw	a4,40(sp)
    69a8:	67a9                	lui	a5,0xa
    69aa:	d9578793          	add	a5,a5,-619 # 9d95 <s_wdgs+0x149>
    69ae:	c31c                	sw	a5,0(a4)
    69b0:	67a9                	lui	a5,0xa
    69b2:	d9478413          	add	s0,a5,-620 # 9d94 <s_wdgs+0x148>
    69b6:	2870006f          	j	743c <_dtoa_r+0xb8c>
    69ba:	4532                	lw	a0,12(sp)
    69bc:	10b8                	add	a4,sp,104
    69be:	10f4                	add	a3,sp,108
    69c0:	865a                	mv	a2,s6
    69c2:	85d6                	mv	a1,s5
    69c4:	0c2020ef          	jal	8a86 <__d2b>
    69c8:	014b5913          	srl	s2,s6,0x14
    69cc:	cc2a                	sw	a0,24(sp)
    69ce:	7ff97913          	and	s2,s2,2047
    69d2:	59a6                	lw	s3,104(sp)
    69d4:	12090163          	beqz	s2,6af6 <_dtoa_r+0x246>
    69d8:	57c2                	lw	a5,48(sp)
    69da:	3ff00737          	lui	a4,0x3ff00
    69de:	c0190913          	add	s2,s2,-1023
    69e2:	07b2                	sll	a5,a5,0xc
    69e4:	83b1                	srl	a5,a5,0xc
    69e6:	8fd9                	or	a5,a5,a4
    69e8:	c282                	sw	zero,68(sp)
    69ea:	6729                	lui	a4,0xa
    69ec:	31872603          	lw	a2,792(a4) # a318 <_global_impure_ptr+0x50>
    69f0:	31c72683          	lw	a3,796(a4)
    69f4:	855e                	mv	a0,s7
    69f6:	85be                	mv	a1,a5
    69f8:	8fefb0ef          	jal	1af6 <__subdf3>
    69fc:	67a9                	lui	a5,0xa
    69fe:	3207a603          	lw	a2,800(a5) # a320 <_global_impure_ptr+0x58>
    6a02:	3247a683          	lw	a3,804(a5)
    6a06:	c87fa0ef          	jal	168c <__muldf3>
    6a0a:	67a9                	lui	a5,0xa
    6a0c:	3287a603          	lw	a2,808(a5) # a328 <_global_impure_ptr+0x60>
    6a10:	32c7a683          	lw	a3,812(a5)
    6a14:	946fa0ef          	jal	b5a <__adddf3>
    6a18:	8baa                	mv	s7,a0
    6a1a:	854a                	mv	a0,s2
    6a1c:	8aae                	mv	s5,a1
    6a1e:	a7dfb0ef          	jal	249a <__floatsidf>
    6a22:	67a9                	lui	a5,0xa
    6a24:	3307a603          	lw	a2,816(a5) # a330 <_global_impure_ptr+0x68>
    6a28:	3347a683          	lw	a3,820(a5)
    6a2c:	c61fa0ef          	jal	168c <__muldf3>
    6a30:	862a                	mv	a2,a0
    6a32:	86ae                	mv	a3,a1
    6a34:	855e                	mv	a0,s7
    6a36:	85d6                	mv	a1,s5
    6a38:	922fa0ef          	jal	b5a <__adddf3>
    6a3c:	8baa                	mv	s7,a0
    6a3e:	8aae                	mv	s5,a1
    6a40:	9f7fb0ef          	jal	2436 <__fixdfsi>
    6a44:	8c2a                	mv	s8,a0
    6a46:	4601                	li	a2,0
    6a48:	4681                	li	a3,0
    6a4a:	855e                	mv	a0,s7
    6a4c:	85d6                	mv	a1,s5
    6a4e:	917fb0ef          	jal	2364 <__ledf2>
    6a52:	00055b63          	bgez	a0,6a68 <_dtoa_r+0x1b8>
    6a56:	8562                	mv	a0,s8
    6a58:	a43fb0ef          	jal	249a <__floatsidf>
    6a5c:	865e                	mv	a2,s7
    6a5e:	86d6                	mv	a3,s5
    6a60:	801fb0ef          	jal	2260 <__eqdf2>
    6a64:	c111                	beqz	a0,6a68 <_dtoa_r+0x1b8>
    6a66:	1c7d                	add	s8,s8,-1
    6a68:	4705                	li	a4,1
    6a6a:	47d9                	li	a5,22
    6a6c:	da3a                	sw	a4,52(sp)
    6a6e:	0387e263          	bltu	a5,s8,6a92 <_dtoa_r+0x1e2>
    6a72:	6729                	lui	a4,0xa
    6a74:	003c1793          	sll	a5,s8,0x3
    6a78:	20070713          	add	a4,a4,512 # a200 <__mprec_tens>
    6a7c:	97ba                	add	a5,a5,a4
    6a7e:	4390                	lw	a2,0(a5)
    6a80:	43d4                	lw	a3,4(a5)
    6a82:	5562                	lw	a0,56(sp)
    6a84:	55c2                	lw	a1,48(sp)
    6a86:	8dffb0ef          	jal	2364 <__ledf2>
    6a8a:	00055363          	bgez	a0,6a90 <_dtoa_r+0x1e0>
    6a8e:	1c7d                	add	s8,s8,-1
    6a90:	da02                	sw	zero,52(sp)
    6a92:	412989b3          	sub	s3,s3,s2
    6a96:	fff98c93          	add	s9,s3,-1
    6a9a:	4b81                	li	s7,0
    6a9c:	000cd663          	bgez	s9,6aa8 <_dtoa_r+0x1f8>
    6aa0:	4b85                	li	s7,1
    6aa2:	413b8bb3          	sub	s7,s7,s3
    6aa6:	4c81                	li	s9,0
    6aa8:	080c4863          	bltz	s8,6b38 <_dtoa_r+0x288>
    6aac:	9ce2                	add	s9,s9,s8
    6aae:	d662                	sw	s8,44(sp)
    6ab0:	4d01                	li	s10,0
    6ab2:	4772                	lw	a4,28(sp)
    6ab4:	47a5                	li	a5,9
    6ab6:	0ee7e163          	bltu	a5,a4,6b98 <_dtoa_r+0x2e8>
    6aba:	4795                	li	a5,5
    6abc:	4905                	li	s2,1
    6abe:	00e7d663          	bge	a5,a4,6aca <_dtoa_r+0x21a>
    6ac2:	ffc70793          	add	a5,a4,-4
    6ac6:	ce3e                	sw	a5,28(sp)
    6ac8:	4901                	li	s2,0
    6aca:	4772                	lw	a4,28(sp)
    6acc:	4791                	li	a5,4
    6ace:	06f70b63          	beq	a4,a5,6b44 <_dtoa_r+0x294>
    6ad2:	4795                	li	a5,5
    6ad4:	0af70663          	beq	a4,a5,6b80 <_dtoa_r+0x2d0>
    6ad8:	4789                	li	a5,2
    6ada:	0af70163          	beq	a4,a5,6b7c <_dtoa_r+0x2cc>
    6ade:	478d                	li	a5,3
    6ae0:	d002                	sw	zero,32(sp)
    6ae2:	0af70163          	beq	a4,a5,6b84 <_dtoa_r+0x2d4>
    6ae6:	4785                	li	a5,1
    6ae8:	d03e                	sw	a5,32(sp)
    6aea:	57fd                	li	a5,-1
    6aec:	c83e                	sw	a5,16(sp)
    6aee:	5dfd                	li	s11,-1
    6af0:	47c9                	li	a5,18
    6af2:	d202                	sw	zero,36(sp)
    6af4:	a8b9                	j	6b52 <_dtoa_r+0x2a2>
    6af6:	5936                	lw	s2,108(sp)
    6af8:	02000793          	li	a5,32
    6afc:	994e                	add	s2,s2,s3
    6afe:	43290713          	add	a4,s2,1074
    6b02:	02e7d763          	bge	a5,a4,6b30 <_dtoa_r+0x280>
    6b06:	04000793          	li	a5,64
    6b0a:	8f99                	sub	a5,a5,a4
    6b0c:	41290713          	add	a4,s2,1042
    6b10:	00fb17b3          	sll	a5,s6,a5
    6b14:	00ead733          	srl	a4,s5,a4
    6b18:	00e7e533          	or	a0,a5,a4
    6b1c:	e4afb0ef          	jal	2166 <__floatunsidf>
    6b20:	fe1007b7          	lui	a5,0xfe100
    6b24:	4705                	li	a4,1
    6b26:	8baa                	mv	s7,a0
    6b28:	97ae                	add	a5,a5,a1
    6b2a:	197d                	add	s2,s2,-1
    6b2c:	c2ba                	sw	a4,68(sp)
    6b2e:	bd75                	j	69ea <_dtoa_r+0x13a>
    6b30:	8f99                	sub	a5,a5,a4
    6b32:	00fa9533          	sll	a0,s5,a5
    6b36:	b7dd                	j	6b1c <_dtoa_r+0x26c>
    6b38:	418b8bb3          	sub	s7,s7,s8
    6b3c:	41800d33          	neg	s10,s8
    6b40:	d602                	sw	zero,44(sp)
    6b42:	bf85                	j	6ab2 <_dtoa_r+0x202>
    6b44:	4785                	li	a5,1
    6b46:	d03e                	sw	a5,32(sp)
    6b48:	5792                	lw	a5,36(sp)
    6b4a:	04f05a63          	blez	a5,6b9e <_dtoa_r+0x2ee>
    6b4e:	c83e                	sw	a5,16(sp)
    6b50:	8dbe                	mv	s11,a5
    6b52:	4732                	lw	a4,12(sp)
    6b54:	4581                	li	a1,0
    6b56:	5354                	lw	a3,36(a4)
    6b58:	4711                	li	a4,4
    6b5a:	01470613          	add	a2,a4,20
    6b5e:	04c7f663          	bgeu	a5,a2,6baa <_dtoa_r+0x2fa>
    6b62:	4532                	lw	a0,12(sp)
    6b64:	c2cc                	sw	a1,4(a3)
    6b66:	5e6010ef          	jal	814c <_Balloc>
    6b6a:	842a                	mv	s0,a0
    6b6c:	e131                	bnez	a0,6bb0 <_dtoa_r+0x300>
    6b6e:	66a9                	lui	a3,0xa
    6b70:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    6b74:	4601                	li	a2,0
    6b76:	1aa00593          	li	a1,426
    6b7a:	b349                	j	68fc <_dtoa_r+0x4c>
    6b7c:	d002                	sw	zero,32(sp)
    6b7e:	b7e9                	j	6b48 <_dtoa_r+0x298>
    6b80:	4785                	li	a5,1
    6b82:	d03e                	sw	a5,32(sp)
    6b84:	5792                	lw	a5,36(sp)
    6b86:	97e2                	add	a5,a5,s8
    6b88:	c83e                	sw	a5,16(sp)
    6b8a:	00178d93          	add	s11,a5,1 # fe100001 <__share_mem_end__+0xfcf80001>
    6b8e:	87ee                	mv	a5,s11
    6b90:	fdb041e3          	bgtz	s11,6b52 <_dtoa_r+0x2a2>
    6b94:	4785                	li	a5,1
    6b96:	bf75                	j	6b52 <_dtoa_r+0x2a2>
    6b98:	4905                	li	s2,1
    6b9a:	ce02                	sw	zero,28(sp)
    6b9c:	b7a9                	j	6ae6 <_dtoa_r+0x236>
    6b9e:	4785                	li	a5,1
    6ba0:	4705                	li	a4,1
    6ba2:	c83e                	sw	a5,16(sp)
    6ba4:	4d85                	li	s11,1
    6ba6:	d23a                	sw	a4,36(sp)
    6ba8:	b76d                	j	6b52 <_dtoa_r+0x2a2>
    6baa:	0585                	add	a1,a1,1
    6bac:	0706                	sll	a4,a4,0x1
    6bae:	b775                	j	6b5a <_dtoa_r+0x2aa>
    6bb0:	47b2                	lw	a5,12(sp)
    6bb2:	53dc                	lw	a5,36(a5)
    6bb4:	c388                	sw	a0,0(a5)
    6bb6:	47b9                	li	a5,14
    6bb8:	11b7ed63          	bltu	a5,s11,6cd2 <_dtoa_r+0x422>
    6bbc:	10090b63          	beqz	s2,6cd2 <_dtoa_r+0x422>
    6bc0:	1b805c63          	blez	s8,6d78 <_dtoa_r+0x4c8>
    6bc4:	00fc7793          	and	a5,s8,15
    6bc8:	6729                	lui	a4,0xa
    6bca:	20070713          	add	a4,a4,512 # a200 <__mprec_tens>
    6bce:	078e                	sll	a5,a5,0x3
    6bd0:	404c5993          	sra	s3,s8,0x4
    6bd4:	97ba                	add	a5,a5,a4
    6bd6:	6929                	lui	s2,0xa
    6bd8:	0109f693          	and	a3,s3,16
    6bdc:	4398                	lw	a4,0(a5)
    6bde:	43c4                	lw	s1,4(a5)
    6be0:	1d890913          	add	s2,s2,472 # a1d8 <__mprec_bigtens>
    6be4:	4a89                	li	s5,2
    6be6:	c285                	beqz	a3,6c06 <_dtoa_r+0x356>
    6be8:	02092603          	lw	a2,32(s2)
    6bec:	02492683          	lw	a3,36(s2)
    6bf0:	5562                	lw	a0,56(sp)
    6bf2:	55c2                	lw	a1,48(sp)
    6bf4:	c0ba                	sw	a4,64(sp)
    6bf6:	00f9f993          	and	s3,s3,15
    6bfa:	d52fa0ef          	jal	114c <__divdf3>
    6bfe:	4706                	lw	a4,64(sp)
    6c00:	8a2a                	mv	s4,a0
    6c02:	8b2e                	mv	s6,a1
    6c04:	4a8d                	li	s5,3
    6c06:	14099763          	bnez	s3,6d54 <_dtoa_r+0x4a4>
    6c0a:	8552                	mv	a0,s4
    6c0c:	863a                	mv	a2,a4
    6c0e:	86a6                	mv	a3,s1
    6c10:	85da                	mv	a1,s6
    6c12:	d3afa0ef          	jal	114c <__divdf3>
    6c16:	8a2a                	mv	s4,a0
    6c18:	8b2e                	mv	s6,a1
    6c1a:	57d2                	lw	a5,52(sp)
    6c1c:	1a078d63          	beqz	a5,6dd6 <_dtoa_r+0x526>
    6c20:	67a9                	lui	a5,0xa
    6c22:	2e07a603          	lw	a2,736(a5) # a2e0 <_global_impure_ptr+0x18>
    6c26:	2e47a683          	lw	a3,740(a5)
    6c2a:	8552                	mv	a0,s4
    6c2c:	85da                	mv	a1,s6
    6c2e:	f36fb0ef          	jal	2364 <__ledf2>
    6c32:	1a055263          	bgez	a0,6dd6 <_dtoa_r+0x526>
    6c36:	1a0d8363          	beqz	s11,6ddc <_dtoa_r+0x52c>
    6c3a:	47c2                	lw	a5,16(sp)
    6c3c:	08f05963          	blez	a5,6cce <_dtoa_r+0x41e>
    6c40:	67a9                	lui	a5,0xa
    6c42:	3387a603          	lw	a2,824(a5) # a338 <_global_impure_ptr+0x70>
    6c46:	33c7a683          	lw	a3,828(a5)
    6c4a:	8552                	mv	a0,s4
    6c4c:	85da                	mv	a1,s6
    6c4e:	a3ffa0ef          	jal	168c <__muldf3>
    6c52:	4742                	lw	a4,16(sp)
    6c54:	fffc0493          	add	s1,s8,-1
    6c58:	8a2a                	mv	s4,a0
    6c5a:	8b2e                	mv	s6,a1
    6c5c:	0a85                	add	s5,s5,1
    6c5e:	8556                	mv	a0,s5
    6c60:	c8ba                	sw	a4,80(sp)
    6c62:	c4d2                	sw	s4,72(sp)
    6c64:	c0da                	sw	s6,64(sp)
    6c66:	835fb0ef          	jal	249a <__floatsidf>
    6c6a:	8652                	mv	a2,s4
    6c6c:	86da                	mv	a3,s6
    6c6e:	a1ffa0ef          	jal	168c <__muldf3>
    6c72:	66a9                	lui	a3,0xa
    6c74:	3406a603          	lw	a2,832(a3) # a340 <_global_impure_ptr+0x78>
    6c78:	3446a683          	lw	a3,836(a3)
    6c7c:	89d2                	mv	s3,s4
    6c7e:	895a                	mv	s2,s6
    6c80:	edbf90ef          	jal	b5a <__adddf3>
    6c84:	4746                	lw	a4,80(sp)
    6c86:	fcc008b7          	lui	a7,0xfcc00
    6c8a:	8b2a                	mv	s6,a0
    6c8c:	00b88a33          	add	s4,a7,a1
    6c90:	14071963          	bnez	a4,6de2 <_dtoa_r+0x532>
    6c94:	6729                	lui	a4,0xa
    6c96:	34872603          	lw	a2,840(a4) # a348 <_global_impure_ptr+0x80>
    6c9a:	34c72683          	lw	a3,844(a4)
    6c9e:	854e                	mv	a0,s3
    6ca0:	85ca                	mv	a1,s2
    6ca2:	e55fa0ef          	jal	1af6 <__subdf3>
    6ca6:	865a                	mv	a2,s6
    6ca8:	86d2                	mv	a3,s4
    6caa:	89aa                	mv	s3,a0
    6cac:	892e                	mv	s2,a1
    6cae:	e1cfb0ef          	jal	22ca <__gedf2>
    6cb2:	58a04963          	bgtz	a0,7244 <_dtoa_r+0x994>
    6cb6:	800007b7          	lui	a5,0x80000
    6cba:	0147c7b3          	xor	a5,a5,s4
    6cbe:	865a                	mv	a2,s6
    6cc0:	86be                	mv	a3,a5
    6cc2:	854e                	mv	a0,s3
    6cc4:	85ca                	mv	a1,s2
    6cc6:	e9efb0ef          	jal	2364 <__ledf2>
    6cca:	04054b63          	bltz	a0,6d20 <_dtoa_r+0x470>
    6cce:	5a62                	lw	s4,56(sp)
    6cd0:	5b42                	lw	s6,48(sp)
    6cd2:	57b6                	lw	a5,108(sp)
    6cd4:	3607ca63          	bltz	a5,7048 <_dtoa_r+0x798>
    6cd8:	4739                	li	a4,14
    6cda:	37874763          	blt	a4,s8,7048 <_dtoa_r+0x798>
    6cde:	6729                	lui	a4,0xa
    6ce0:	003c1793          	sll	a5,s8,0x3
    6ce4:	20070713          	add	a4,a4,512 # a200 <__mprec_tens>
    6ce8:	97ba                	add	a5,a5,a4
    6cea:	0047a803          	lw	a6,4(a5) # 80000004 <__share_mem_end__+0x7ee80004>
    6cee:	439c                	lw	a5,0(a5)
    6cf0:	ca42                	sw	a6,20(sp)
    6cf2:	c83e                	sw	a5,16(sp)
    6cf4:	5792                	lw	a5,36(sp)
    6cf6:	2607d663          	bgez	a5,6f62 <_dtoa_r+0x6b2>
    6cfa:	27b04463          	bgtz	s11,6f62 <_dtoa_r+0x6b2>
    6cfe:	020d9163          	bnez	s11,6d20 <_dtoa_r+0x470>
    6d02:	67a9                	lui	a5,0xa
    6d04:	3487a603          	lw	a2,840(a5) # a348 <_global_impure_ptr+0x80>
    6d08:	34c7a683          	lw	a3,844(a5)
    6d0c:	4542                	lw	a0,16(sp)
    6d0e:	45d2                	lw	a1,20(sp)
    6d10:	97dfa0ef          	jal	168c <__muldf3>
    6d14:	8652                	mv	a2,s4
    6d16:	86da                	mv	a3,s6
    6d18:	db2fb0ef          	jal	22ca <__gedf2>
    6d1c:	52054363          	bltz	a0,7242 <_dtoa_r+0x992>
    6d20:	4a81                	li	s5,0
    6d22:	4901                	li	s2,0
    6d24:	5792                	lw	a5,36(sp)
    6d26:	8a22                	mv	s4,s0
    6d28:	fff7c493          	not	s1,a5
    6d2c:	4b01                	li	s6,0
    6d2e:	4532                	lw	a0,12(sp)
    6d30:	85d6                	mv	a1,s5
    6d32:	4c4010ef          	jal	81f6 <_Bfree>
    6d36:	20090d63          	beqz	s2,6f50 <_dtoa_r+0x6a0>
    6d3a:	000b0863          	beqz	s6,6d4a <_dtoa_r+0x49a>
    6d3e:	012b0663          	beq	s6,s2,6d4a <_dtoa_r+0x49a>
    6d42:	4532                	lw	a0,12(sp)
    6d44:	85da                	mv	a1,s6
    6d46:	4b0010ef          	jal	81f6 <_Bfree>
    6d4a:	4532                	lw	a0,12(sp)
    6d4c:	85ca                	mv	a1,s2
    6d4e:	4a8010ef          	jal	81f6 <_Bfree>
    6d52:	aafd                	j	6f50 <_dtoa_r+0x6a0>
    6d54:	0019f693          	and	a3,s3,1
    6d58:	ce81                	beqz	a3,6d70 <_dtoa_r+0x4c0>
    6d5a:	00092603          	lw	a2,0(s2)
    6d5e:	00492683          	lw	a3,4(s2)
    6d62:	853a                	mv	a0,a4
    6d64:	85a6                	mv	a1,s1
    6d66:	927fa0ef          	jal	168c <__muldf3>
    6d6a:	0a85                	add	s5,s5,1
    6d6c:	872a                	mv	a4,a0
    6d6e:	84ae                	mv	s1,a1
    6d70:	4019d993          	sra	s3,s3,0x1
    6d74:	0921                	add	s2,s2,8
    6d76:	bd41                	j	6c06 <_dtoa_r+0x356>
    6d78:	4a89                	li	s5,2
    6d7a:	ea0c00e3          	beqz	s8,6c1a <_dtoa_r+0x36a>
    6d7e:	41800933          	neg	s2,s8
    6d82:	00f97793          	and	a5,s2,15
    6d86:	6729                	lui	a4,0xa
    6d88:	20070713          	add	a4,a4,512 # a200 <__mprec_tens>
    6d8c:	078e                	sll	a5,a5,0x3
    6d8e:	97ba                	add	a5,a5,a4
    6d90:	4390                	lw	a2,0(a5)
    6d92:	43d4                	lw	a3,4(a5)
    6d94:	5562                	lw	a0,56(sp)
    6d96:	55c2                	lw	a1,48(sp)
    6d98:	69a9                	lui	s3,0xa
    6d9a:	40495913          	sra	s2,s2,0x4
    6d9e:	8effa0ef          	jal	168c <__muldf3>
    6da2:	8a2a                	mv	s4,a0
    6da4:	8b2e                	mv	s6,a1
    6da6:	1d898993          	add	s3,s3,472 # a1d8 <__mprec_bigtens>
    6daa:	4781                	li	a5,0
    6dac:	00091663          	bnez	s2,6db8 <_dtoa_r+0x508>
    6db0:	e60785e3          	beqz	a5,6c1a <_dtoa_r+0x36a>
    6db4:	8a2a                	mv	s4,a0
    6db6:	b58d                	j	6c18 <_dtoa_r+0x368>
    6db8:	00197713          	and	a4,s2,1
    6dbc:	cb09                	beqz	a4,6dce <_dtoa_r+0x51e>
    6dbe:	0009a603          	lw	a2,0(s3)
    6dc2:	0049a683          	lw	a3,4(s3)
    6dc6:	0a85                	add	s5,s5,1
    6dc8:	8c5fa0ef          	jal	168c <__muldf3>
    6dcc:	4785                	li	a5,1
    6dce:	40195913          	sra	s2,s2,0x1
    6dd2:	09a1                	add	s3,s3,8
    6dd4:	bfe1                	j	6dac <_dtoa_r+0x4fc>
    6dd6:	84e2                	mv	s1,s8
    6dd8:	876e                	mv	a4,s11
    6dda:	b551                	j	6c5e <_dtoa_r+0x3ae>
    6ddc:	84e2                	mv	s1,s8
    6dde:	4701                	li	a4,0
    6de0:	bdbd                	j	6c5e <_dtoa_r+0x3ae>
    6de2:	fff70793          	add	a5,a4,-1
    6de6:	66a9                	lui	a3,0xa
    6de8:	20068693          	add	a3,a3,512 # a200 <__mprec_tens>
    6dec:	078e                	sll	a5,a5,0x3
    6dee:	97b6                	add	a5,a5,a3
    6df0:	4390                	lw	a2,0(a5)
    6df2:	43d4                	lw	a3,4(a5)
    6df4:	00e407b3          	add	a5,s0,a4
    6df8:	c0be                	sw	a5,64(sp)
    6dfa:	5782                	lw	a5,32(sp)
    6dfc:	cbcd                	beqz	a5,6eae <_dtoa_r+0x5fe>
    6dfe:	67a9                	lui	a5,0xa
    6e00:	2d87a503          	lw	a0,728(a5) # a2d8 <_global_impure_ptr+0x10>
    6e04:	2dc7a583          	lw	a1,732(a5)
    6e08:	c4d2                	sw	s4,72(sp)
    6e0a:	b42fa0ef          	jal	114c <__divdf3>
    6e0e:	865a                	mv	a2,s6
    6e10:	86d2                	mv	a3,s4
    6e12:	ce5fa0ef          	jal	1af6 <__subdf3>
    6e16:	67a9                	lui	a5,0xa
    6e18:	2e47a803          	lw	a6,740(a5) # a2e4 <_global_impure_ptr+0x1c>
    6e1c:	2e07a783          	lw	a5,736(a5)
    6e20:	8aaa                	mv	s5,a0
    6e22:	cac2                	sw	a6,84(sp)
    6e24:	c8be                	sw	a5,80(sp)
    6e26:	67a9                	lui	a5,0xa
    6e28:	33c7a803          	lw	a6,828(a5) # a33c <_global_impure_ptr+0x74>
    6e2c:	3387a783          	lw	a5,824(a5)
    6e30:	8b2e                	mv	s6,a1
    6e32:	8a22                	mv	s4,s0
    6e34:	c4be                	sw	a5,72(sp)
    6e36:	c6c2                	sw	a6,76(sp)
    6e38:	85ca                	mv	a1,s2
    6e3a:	854e                	mv	a0,s3
    6e3c:	dfafb0ef          	jal	2436 <__fixdfsi>
    6e40:	ccaa                	sw	a0,88(sp)
    6e42:	e58fb0ef          	jal	249a <__floatsidf>
    6e46:	862a                	mv	a2,a0
    6e48:	86ae                	mv	a3,a1
    6e4a:	854e                	mv	a0,s3
    6e4c:	85ca                	mv	a1,s2
    6e4e:	ca9fa0ef          	jal	1af6 <__subdf3>
    6e52:	47e6                	lw	a5,88(sp)
    6e54:	0a05                	add	s4,s4,1
    6e56:	8656                	mv	a2,s5
    6e58:	03078793          	add	a5,a5,48
    6e5c:	fefa0fa3          	sb	a5,-1(s4)
    6e60:	86da                	mv	a3,s6
    6e62:	892a                	mv	s2,a0
    6e64:	89ae                	mv	s3,a1
    6e66:	cfefb0ef          	jal	2364 <__ledf2>
    6e6a:	0e054363          	bltz	a0,6f50 <_dtoa_r+0x6a0>
    6e6e:	4546                	lw	a0,80(sp)
    6e70:	45d6                	lw	a1,84(sp)
    6e72:	864a                	mv	a2,s2
    6e74:	86ce                	mv	a3,s3
    6e76:	c81fa0ef          	jal	1af6 <__subdf3>
    6e7a:	8656                	mv	a2,s5
    6e7c:	86da                	mv	a3,s6
    6e7e:	ce6fb0ef          	jal	2364 <__ledf2>
    6e82:	16054e63          	bltz	a0,6ffe <_dtoa_r+0x74e>
    6e86:	4786                	lw	a5,64(sp)
    6e88:	e4fa03e3          	beq	s4,a5,6cce <_dtoa_r+0x41e>
    6e8c:	4626                	lw	a2,72(sp)
    6e8e:	46b6                	lw	a3,76(sp)
    6e90:	8556                	mv	a0,s5
    6e92:	85da                	mv	a1,s6
    6e94:	ff8fa0ef          	jal	168c <__muldf3>
    6e98:	4626                	lw	a2,72(sp)
    6e9a:	46b6                	lw	a3,76(sp)
    6e9c:	8aaa                	mv	s5,a0
    6e9e:	8b2e                	mv	s6,a1
    6ea0:	854a                	mv	a0,s2
    6ea2:	85ce                	mv	a1,s3
    6ea4:	fe8fa0ef          	jal	168c <__muldf3>
    6ea8:	89aa                	mv	s3,a0
    6eaa:	892e                	mv	s2,a1
    6eac:	b771                	j	6e38 <_dtoa_r+0x588>
    6eae:	85d2                	mv	a1,s4
    6eb0:	fdcfa0ef          	jal	168c <__muldf3>
    6eb4:	4786                	lw	a5,64(sp)
    6eb6:	8b2a                	mv	s6,a0
    6eb8:	c8ae                	sw	a1,80(sp)
    6eba:	c4be                	sw	a5,72(sp)
    6ebc:	67a9                	lui	a5,0xa
    6ebe:	33c7a803          	lw	a6,828(a5) # a33c <_global_impure_ptr+0x74>
    6ec2:	3387a783          	lw	a5,824(a5)
    6ec6:	8aa2                	mv	s5,s0
    6ec8:	cec2                	sw	a6,92(sp)
    6eca:	ccbe                	sw	a5,88(sp)
    6ecc:	85ca                	mv	a1,s2
    6ece:	854e                	mv	a0,s3
    6ed0:	d66fb0ef          	jal	2436 <__fixdfsi>
    6ed4:	8a2a                	mv	s4,a0
    6ed6:	dc4fb0ef          	jal	249a <__floatsidf>
    6eda:	862a                	mv	a2,a0
    6edc:	86ae                	mv	a3,a1
    6ede:	854e                	mv	a0,s3
    6ee0:	85ca                	mv	a1,s2
    6ee2:	c15fa0ef          	jal	1af6 <__subdf3>
    6ee6:	030a0793          	add	a5,s4,48
    6eea:	00fa8023          	sb	a5,0(s5)
    6eee:	4786                	lw	a5,64(sp)
    6ef0:	0a85                	add	s5,s5,1
    6ef2:	89aa                	mv	s3,a0
    6ef4:	892e                	mv	s2,a1
    6ef6:	04fa9f63          	bne	s5,a5,6f54 <_dtoa_r+0x6a4>
    6efa:	6a29                	lui	s4,0xa
    6efc:	2d8a2603          	lw	a2,728(s4) # a2d8 <_global_impure_ptr+0x10>
    6f00:	2dca2683          	lw	a3,732(s4)
    6f04:	45c6                	lw	a1,80(sp)
    6f06:	855a                	mv	a0,s6
    6f08:	c53f90ef          	jal	b5a <__adddf3>
    6f0c:	862a                	mv	a2,a0
    6f0e:	86ae                	mv	a3,a1
    6f10:	854e                	mv	a0,s3
    6f12:	85ca                	mv	a1,s2
    6f14:	bb6fb0ef          	jal	22ca <__gedf2>
    6f18:	0ea04263          	bgtz	a0,6ffc <_dtoa_r+0x74c>
    6f1c:	46c6                	lw	a3,80(sp)
    6f1e:	2d8a2503          	lw	a0,728(s4)
    6f22:	2dca2583          	lw	a1,732(s4)
    6f26:	865a                	mv	a2,s6
    6f28:	bcffa0ef          	jal	1af6 <__subdf3>
    6f2c:	862a                	mv	a2,a0
    6f2e:	86ae                	mv	a3,a1
    6f30:	854e                	mv	a0,s3
    6f32:	85ca                	mv	a1,s2
    6f34:	c30fb0ef          	jal	2364 <__ledf2>
    6f38:	d8055be3          	bgez	a0,6cce <_dtoa_r+0x41e>
    6f3c:	03000793          	li	a5,48
    6f40:	4a26                	lw	s4,72(sp)
    6f42:	fffa0713          	add	a4,s4,-1
    6f46:	c4ba                	sw	a4,72(sp)
    6f48:	fffa4703          	lbu	a4,-1(s4)
    6f4c:	fef70ae3          	beq	a4,a5,6f40 <_dtoa_r+0x690>
    6f50:	8c26                	mv	s8,s1
    6f52:	a069                	j	6fdc <_dtoa_r+0x72c>
    6f54:	4666                	lw	a2,88(sp)
    6f56:	46f6                	lw	a3,92(sp)
    6f58:	f34fa0ef          	jal	168c <__muldf3>
    6f5c:	89aa                	mv	s3,a0
    6f5e:	892e                	mv	s2,a1
    6f60:	b7b5                	j	6ecc <_dtoa_r+0x61c>
    6f62:	66a9                	lui	a3,0xa
    6f64:	84da                	mv	s1,s6
    6f66:	33c6ab83          	lw	s7,828(a3) # a33c <_global_impure_ptr+0x74>
    6f6a:	3386ab03          	lw	s6,824(a3)
    6f6e:	8952                	mv	s2,s4
    6f70:	00140c93          	add	s9,s0,1
    6f74:	9da2                	add	s11,s11,s0
    6f76:	4642                	lw	a2,16(sp)
    6f78:	46d2                	lw	a3,20(sp)
    6f7a:	854a                	mv	a0,s2
    6f7c:	85a6                	mv	a1,s1
    6f7e:	9cefa0ef          	jal	114c <__divdf3>
    6f82:	cb4fb0ef          	jal	2436 <__fixdfsi>
    6f86:	8aaa                	mv	s5,a0
    6f88:	d12fb0ef          	jal	249a <__floatsidf>
    6f8c:	4642                	lw	a2,16(sp)
    6f8e:	46d2                	lw	a3,20(sp)
    6f90:	8a66                	mv	s4,s9
    6f92:	efafa0ef          	jal	168c <__muldf3>
    6f96:	86ae                	mv	a3,a1
    6f98:	862a                	mv	a2,a0
    6f9a:	85a6                	mv	a1,s1
    6f9c:	854a                	mv	a0,s2
    6f9e:	b59fa0ef          	jal	1af6 <__subdf3>
    6fa2:	030a8693          	add	a3,s5,48
    6fa6:	fedc8fa3          	sb	a3,-1(s9)
    6faa:	099d9263          	bne	s11,s9,702e <_dtoa_r+0x77e>
    6fae:	862a                	mv	a2,a0
    6fb0:	86ae                	mv	a3,a1
    6fb2:	ba9f90ef          	jal	b5a <__adddf3>
    6fb6:	4642                	lw	a2,16(sp)
    6fb8:	46d2                	lw	a3,20(sp)
    6fba:	8baa                	mv	s7,a0
    6fbc:	8b2e                	mv	s6,a1
    6fbe:	b0cfb0ef          	jal	22ca <__gedf2>
    6fc2:	06a04463          	bgtz	a0,702a <_dtoa_r+0x77a>
    6fc6:	4642                	lw	a2,16(sp)
    6fc8:	46d2                	lw	a3,20(sp)
    6fca:	855e                	mv	a0,s7
    6fcc:	85da                	mv	a1,s6
    6fce:	a92fb0ef          	jal	2260 <__eqdf2>
    6fd2:	e509                	bnez	a0,6fdc <_dtoa_r+0x72c>
    6fd4:	001afa93          	and	s5,s5,1
    6fd8:	040a9963          	bnez	s5,702a <_dtoa_r+0x77a>
    6fdc:	45e2                	lw	a1,24(sp)
    6fde:	4532                	lw	a0,12(sp)
    6fe0:	0c05                	add	s8,s8,1
    6fe2:	214010ef          	jal	81f6 <_Bfree>
    6fe6:	57f2                	lw	a5,60(sp)
    6fe8:	000a0023          	sb	zero,0(s4)
    6fec:	0187a023          	sw	s8,0(a5)
    6ff0:	57a2                	lw	a5,40(sp)
    6ff2:	44078563          	beqz	a5,743c <_dtoa_r+0xb8c>
    6ff6:	0147a023          	sw	s4,0(a5)
    6ffa:	a189                	j	743c <_dtoa_r+0xb8c>
    6ffc:	8a56                	mv	s4,s5
    6ffe:	87d2                	mv	a5,s4
    7000:	03900713          	li	a4,57
    7004:	8a3e                	mv	s4,a5
    7006:	fff7c683          	lbu	a3,-1(a5)
    700a:	17fd                	add	a5,a5,-1
    700c:	00e69963          	bne	a3,a4,701e <_dtoa_r+0x76e>
    7010:	fef41ae3          	bne	s0,a5,7004 <_dtoa_r+0x754>
    7014:	03000713          	li	a4,48
    7018:	0485                	add	s1,s1,1
    701a:	00e40023          	sb	a4,0(s0)
    701e:	0007c703          	lbu	a4,0(a5)
    7022:	0705                	add	a4,a4,1
    7024:	00e78023          	sb	a4,0(a5)
    7028:	b725                	j	6f50 <_dtoa_r+0x6a0>
    702a:	84e2                	mv	s1,s8
    702c:	bfc9                	j	6ffe <_dtoa_r+0x74e>
    702e:	865a                	mv	a2,s6
    7030:	86de                	mv	a3,s7
    7032:	e5afa0ef          	jal	168c <__muldf3>
    7036:	4601                	li	a2,0
    7038:	4681                	li	a3,0
    703a:	892a                	mv	s2,a0
    703c:	84ae                	mv	s1,a1
    703e:	0c85                	add	s9,s9,1
    7040:	a20fb0ef          	jal	2260 <__eqdf2>
    7044:	f90d                	bnez	a0,6f76 <_dtoa_r+0x6c6>
    7046:	bf59                	j	6fdc <_dtoa_r+0x72c>
    7048:	5702                	lw	a4,32(sp)
    704a:	1a070063          	beqz	a4,71ea <_dtoa_r+0x93a>
    704e:	46f2                	lw	a3,28(sp)
    7050:	4705                	li	a4,1
    7052:	16d74363          	blt	a4,a3,71b8 <_dtoa_r+0x908>
    7056:	4716                	lw	a4,68(sp)
    7058:	43378793          	add	a5,a5,1075
    705c:	e709                	bnez	a4,7066 <_dtoa_r+0x7b6>
    705e:	5726                	lw	a4,104(sp)
    7060:	03600793          	li	a5,54
    7064:	8f99                	sub	a5,a5,a4
    7066:	8aea                	mv	s5,s10
    7068:	89de                	mv	s3,s7
    706a:	4532                	lw	a0,12(sp)
    706c:	4585                	li	a1,1
    706e:	9bbe                	add	s7,s7,a5
    7070:	9cbe                	add	s9,s9,a5
    7072:	408010ef          	jal	847a <__i2b>
    7076:	892a                	mv	s2,a0
    7078:	00098e63          	beqz	s3,7094 <_dtoa_r+0x7e4>
    707c:	01905c63          	blez	s9,7094 <_dtoa_r+0x7e4>
    7080:	87ce                	mv	a5,s3
    7082:	013cd363          	bge	s9,s3,7088 <_dtoa_r+0x7d8>
    7086:	87e6                	mv	a5,s9
    7088:	40fb8bb3          	sub	s7,s7,a5
    708c:	40f989b3          	sub	s3,s3,a5
    7090:	40fc8cb3          	sub	s9,s9,a5
    7094:	040d0163          	beqz	s10,70d6 <_dtoa_r+0x826>
    7098:	5782                	lw	a5,32(sp)
    709a:	14078c63          	beqz	a5,71f2 <_dtoa_r+0x942>
    709e:	020a8363          	beqz	s5,70c4 <_dtoa_r+0x814>
    70a2:	4532                	lw	a0,12(sp)
    70a4:	85ca                	mv	a1,s2
    70a6:	8656                	mv	a2,s5
    70a8:	57e010ef          	jal	8626 <__pow5mult>
    70ac:	85aa                	mv	a1,a0
    70ae:	4662                	lw	a2,24(sp)
    70b0:	892a                	mv	s2,a0
    70b2:	4532                	lw	a0,12(sp)
    70b4:	3fa010ef          	jal	84ae <__multiply>
    70b8:	84aa                	mv	s1,a0
    70ba:	45e2                	lw	a1,24(sp)
    70bc:	4532                	lw	a0,12(sp)
    70be:	138010ef          	jal	81f6 <_Bfree>
    70c2:	cc26                	sw	s1,24(sp)
    70c4:	415d0633          	sub	a2,s10,s5
    70c8:	015d0763          	beq	s10,s5,70d6 <_dtoa_r+0x826>
    70cc:	45e2                	lw	a1,24(sp)
    70ce:	4532                	lw	a0,12(sp)
    70d0:	556010ef          	jal	8626 <__pow5mult>
    70d4:	cc2a                	sw	a0,24(sp)
    70d6:	4532                	lw	a0,12(sp)
    70d8:	4585                	li	a1,1
    70da:	3a0010ef          	jal	847a <__i2b>
    70de:	57b2                	lw	a5,44(sp)
    70e0:	8aaa                	mv	s5,a0
    70e2:	36078d63          	beqz	a5,745c <_dtoa_r+0xbac>
    70e6:	85aa                	mv	a1,a0
    70e8:	4532                	lw	a0,12(sp)
    70ea:	863e                	mv	a2,a5
    70ec:	4d01                	li	s10,0
    70ee:	538010ef          	jal	8626 <__pow5mult>
    70f2:	4772                	lw	a4,28(sp)
    70f4:	4785                	li	a5,1
    70f6:	8aaa                	mv	s5,a0
    70f8:	02e7c363          	blt	a5,a4,711e <_dtoa_r+0x86e>
    70fc:	4d01                	li	s10,0
    70fe:	000a1d63          	bnez	s4,7118 <_dtoa_r+0x868>
    7102:	00cb1793          	sll	a5,s6,0xc
    7106:	eb89                	bnez	a5,7118 <_dtoa_r+0x868>
    7108:	014b5793          	srl	a5,s6,0x14
    710c:	7ff7f793          	and	a5,a5,2047
    7110:	c781                	beqz	a5,7118 <_dtoa_r+0x868>
    7112:	0b85                	add	s7,s7,1
    7114:	0c85                	add	s9,s9,1
    7116:	4d05                	li	s10,1
    7118:	57b2                	lw	a5,44(sp)
    711a:	4505                	li	a0,1
    711c:	cf89                	beqz	a5,7136 <_dtoa_r+0x886>
    711e:	010aa783          	lw	a5,16(s5)
    7122:	078d                	add	a5,a5,3
    7124:	078a                	sll	a5,a5,0x2
    7126:	97d6                	add	a5,a5,s5
    7128:	43c8                	lw	a0,4(a5)
    712a:	2a0010ef          	jal	83ca <__hi0bits>
    712e:	02000793          	li	a5,32
    7132:	40a78533          	sub	a0,a5,a0
    7136:	9566                	add	a0,a0,s9
    7138:	897d                	and	a0,a0,31
    713a:	c171                	beqz	a0,71fe <_dtoa_r+0x94e>
    713c:	02000793          	li	a5,32
    7140:	8f89                	sub	a5,a5,a0
    7142:	4711                	li	a4,4
    7144:	0af75963          	bge	a4,a5,71f6 <_dtoa_r+0x946>
    7148:	47f1                	li	a5,28
    714a:	8f89                	sub	a5,a5,a0
    714c:	9bbe                	add	s7,s7,a5
    714e:	99be                	add	s3,s3,a5
    7150:	9cbe                	add	s9,s9,a5
    7152:	01705863          	blez	s7,7162 <_dtoa_r+0x8b2>
    7156:	45e2                	lw	a1,24(sp)
    7158:	4532                	lw	a0,12(sp)
    715a:	865e                	mv	a2,s7
    715c:	59e010ef          	jal	86fa <__lshift>
    7160:	cc2a                	sw	a0,24(sp)
    7162:	01905863          	blez	s9,7172 <_dtoa_r+0x8c2>
    7166:	4532                	lw	a0,12(sp)
    7168:	85d6                	mv	a1,s5
    716a:	8666                	mv	a2,s9
    716c:	58e010ef          	jal	86fa <__lshift>
    7170:	8aaa                	mv	s5,a0
    7172:	57d2                	lw	a5,52(sp)
    7174:	c7d9                	beqz	a5,7202 <_dtoa_r+0x952>
    7176:	4562                	lw	a0,24(sp)
    7178:	85d6                	mv	a1,s5
    717a:	67a010ef          	jal	87f4 <__mcmp>
    717e:	08055263          	bgez	a0,7202 <_dtoa_r+0x952>
    7182:	45e2                	lw	a1,24(sp)
    7184:	4532                	lw	a0,12(sp)
    7186:	4681                	li	a3,0
    7188:	4629                	li	a2,10
    718a:	0c8010ef          	jal	8252 <__multadd>
    718e:	5782                	lw	a5,32(sp)
    7190:	cc2a                	sw	a0,24(sp)
    7192:	fffc0493          	add	s1,s8,-1
    7196:	2c078a63          	beqz	a5,746a <_dtoa_r+0xbba>
    719a:	4532                	lw	a0,12(sp)
    719c:	85ca                	mv	a1,s2
    719e:	4681                	li	a3,0
    71a0:	4629                	li	a2,10
    71a2:	0b0010ef          	jal	8252 <__multadd>
    71a6:	47c2                	lw	a5,16(sp)
    71a8:	892a                	mv	s2,a0
    71aa:	0af04363          	bgtz	a5,7250 <_dtoa_r+0x9a0>
    71ae:	4772                	lw	a4,28(sp)
    71b0:	4789                	li	a5,2
    71b2:	06e7c063          	blt	a5,a4,7212 <_dtoa_r+0x962>
    71b6:	a869                	j	7250 <_dtoa_r+0x9a0>
    71b8:	fffd8a93          	add	s5,s11,-1 # 3fefffff <__share_mem_end__+0x3ed7ffff>
    71bc:	015d4963          	blt	s10,s5,71ce <_dtoa_r+0x91e>
    71c0:	415d0ab3          	sub	s5,s10,s5
    71c4:	000dcf63          	bltz	s11,71e2 <_dtoa_r+0x932>
    71c8:	89de                	mv	s3,s7
    71ca:	87ee                	mv	a5,s11
    71cc:	bd79                	j	706a <_dtoa_r+0x7ba>
    71ce:	5732                	lw	a4,44(sp)
    71d0:	41aa87b3          	sub	a5,s5,s10
    71d4:	89de                	mv	s3,s7
    71d6:	97ba                	add	a5,a5,a4
    71d8:	d63e                	sw	a5,44(sp)
    71da:	8d56                	mv	s10,s5
    71dc:	87ee                	mv	a5,s11
    71de:	4a81                	li	s5,0
    71e0:	b569                	j	706a <_dtoa_r+0x7ba>
    71e2:	41bb89b3          	sub	s3,s7,s11
    71e6:	4781                	li	a5,0
    71e8:	b549                	j	706a <_dtoa_r+0x7ba>
    71ea:	8aea                	mv	s5,s10
    71ec:	89de                	mv	s3,s7
    71ee:	4901                	li	s2,0
    71f0:	b561                	j	7078 <_dtoa_r+0x7c8>
    71f2:	866a                	mv	a2,s10
    71f4:	bde1                	j	70cc <_dtoa_r+0x81c>
    71f6:	f4e78ee3          	beq	a5,a4,7152 <_dtoa_r+0x8a2>
    71fa:	07f1                	add	a5,a5,28
    71fc:	bf81                	j	714c <_dtoa_r+0x89c>
    71fe:	4781                	li	a5,0
    7200:	bfed                	j	71fa <_dtoa_r+0x94a>
    7202:	c86e                	sw	s11,16(sp)
    7204:	84e2                	mv	s1,s8
    7206:	05b04263          	bgtz	s11,724a <_dtoa_r+0x99a>
    720a:	4772                	lw	a4,28(sp)
    720c:	4789                	li	a5,2
    720e:	02e7de63          	bge	a5,a4,724a <_dtoa_r+0x99a>
    7212:	47c2                	lw	a5,16(sp)
    7214:	b00798e3          	bnez	a5,6d24 <_dtoa_r+0x474>
    7218:	4532                	lw	a0,12(sp)
    721a:	85d6                	mv	a1,s5
    721c:	4681                	li	a3,0
    721e:	4615                	li	a2,5
    7220:	032010ef          	jal	8252 <__multadd>
    7224:	8aaa                	mv	s5,a0
    7226:	85aa                	mv	a1,a0
    7228:	4562                	lw	a0,24(sp)
    722a:	5ca010ef          	jal	87f4 <__mcmp>
    722e:	aea05be3          	blez	a0,6d24 <_dtoa_r+0x474>
    7232:	03100793          	li	a5,49
    7236:	00140a13          	add	s4,s0,1
    723a:	00f40023          	sb	a5,0(s0)
    723e:	0485                	add	s1,s1,1
    7240:	b4f5                	j	6d2c <_dtoa_r+0x47c>
    7242:	84e2                	mv	s1,s8
    7244:	4a81                	li	s5,0
    7246:	4901                	li	s2,0
    7248:	b7ed                	j	7232 <_dtoa_r+0x982>
    724a:	5782                	lw	a5,32(sp)
    724c:	22078263          	beqz	a5,7470 <_dtoa_r+0xbc0>
    7250:	01305863          	blez	s3,7260 <_dtoa_r+0x9b0>
    7254:	4532                	lw	a0,12(sp)
    7256:	85ca                	mv	a1,s2
    7258:	864e                	mv	a2,s3
    725a:	4a0010ef          	jal	86fa <__lshift>
    725e:	892a                	mv	s2,a0
    7260:	854a                	mv	a0,s2
    7262:	020d0f63          	beqz	s10,72a0 <_dtoa_r+0x9f0>
    7266:	00492583          	lw	a1,4(s2)
    726a:	4532                	lw	a0,12(sp)
    726c:	6e1000ef          	jal	814c <_Balloc>
    7270:	89aa                	mv	s3,a0
    7272:	e909                	bnez	a0,7284 <_dtoa_r+0x9d4>
    7274:	66a9                	lui	a3,0xa
    7276:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    727a:	4601                	li	a2,0
    727c:	2ea00593          	li	a1,746
    7280:	e7cff06f          	j	68fc <_dtoa_r+0x4c>
    7284:	01092603          	lw	a2,16(s2)
    7288:	00c90593          	add	a1,s2,12
    728c:	0531                	add	a0,a0,12
    728e:	0609                	add	a2,a2,2
    7290:	060a                	sll	a2,a2,0x2
    7292:	f83fa0ef          	jal	2214 <memcpy>
    7296:	4532                	lw	a0,12(sp)
    7298:	4605                	li	a2,1
    729a:	85ce                	mv	a1,s3
    729c:	45e010ef          	jal	86fa <__lshift>
    72a0:	47c2                	lw	a5,16(sp)
    72a2:	8b4a                	mv	s6,s2
    72a4:	00140c13          	add	s8,s0,1
    72a8:	97a2                	add	a5,a5,s0
    72aa:	c83e                	sw	a5,16(sp)
    72ac:	892a                	mv	s2,a0
    72ae:	001a7993          	and	s3,s4,1
    72b2:	4562                	lw	a0,24(sp)
    72b4:	85d6                	mv	a1,s5
    72b6:	fffc0d13          	add	s10,s8,-1
    72ba:	cc6ff0ef          	jal	6780 <quorem>
    72be:	8caa                	mv	s9,a0
    72c0:	03050d93          	add	s11,a0,48
    72c4:	4562                	lw	a0,24(sp)
    72c6:	85da                	mv	a1,s6
    72c8:	52c010ef          	jal	87f4 <__mcmp>
    72cc:	8baa                	mv	s7,a0
    72ce:	4532                	lw	a0,12(sp)
    72d0:	85d6                	mv	a1,s5
    72d2:	864a                	mv	a2,s2
    72d4:	556010ef          	jal	882a <__mdiff>
    72d8:	4554                	lw	a3,12(a0)
    72da:	85aa                	mv	a1,a0
    72dc:	4705                	li	a4,1
    72de:	e699                	bnez	a3,72ec <_dtoa_r+0xa3c>
    72e0:	d02a                	sw	a0,32(sp)
    72e2:	4562                	lw	a0,24(sp)
    72e4:	510010ef          	jal	87f4 <__mcmp>
    72e8:	5582                	lw	a1,32(sp)
    72ea:	872a                	mv	a4,a0
    72ec:	4532                	lw	a0,12(sp)
    72ee:	d03a                	sw	a4,32(sp)
    72f0:	8a62                	mv	s4,s8
    72f2:	705000ef          	jal	81f6 <_Bfree>
    72f6:	47f2                	lw	a5,28(sp)
    72f8:	5702                	lw	a4,32(sp)
    72fa:	00f766b3          	or	a3,a4,a5
    72fe:	0136e6b3          	or	a3,a3,s3
    7302:	ee81                	bnez	a3,731a <_dtoa_r+0xa6a>
    7304:	03900713          	li	a4,57
    7308:	04ed8763          	beq	s11,a4,7356 <_dtoa_r+0xaa6>
    730c:	01705463          	blez	s7,7314 <_dtoa_r+0xa64>
    7310:	031c8d93          	add	s11,s9,49
    7314:	01bd0023          	sb	s11,0(s10) # 3ff00000 <__share_mem_end__+0x3ed80000>
    7318:	bc19                	j	6d2e <_dtoa_r+0x47e>
    731a:	000bc963          	bltz	s7,732c <_dtoa_r+0xa7c>
    731e:	47f2                	lw	a5,28(sp)
    7320:	0177ebb3          	or	s7,a5,s7
    7324:	013bebb3          	or	s7,s7,s3
    7328:	040b9863          	bnez	s7,7378 <_dtoa_r+0xac8>
    732c:	fee054e3          	blez	a4,7314 <_dtoa_r+0xa64>
    7330:	45e2                	lw	a1,24(sp)
    7332:	4532                	lw	a0,12(sp)
    7334:	4605                	li	a2,1
    7336:	3c4010ef          	jal	86fa <__lshift>
    733a:	85d6                	mv	a1,s5
    733c:	cc2a                	sw	a0,24(sp)
    733e:	4b6010ef          	jal	87f4 <__mcmp>
    7342:	00a04663          	bgtz	a0,734e <_dtoa_r+0xa9e>
    7346:	f579                	bnez	a0,7314 <_dtoa_r+0xa64>
    7348:	001df713          	and	a4,s11,1
    734c:	d761                	beqz	a4,7314 <_dtoa_r+0xa64>
    734e:	03900713          	li	a4,57
    7352:	faed9fe3          	bne	s11,a4,7310 <_dtoa_r+0xa60>
    7356:	03900793          	li	a5,57
    735a:	00fd0023          	sb	a5,0(s10)
    735e:	87d2                	mv	a5,s4
    7360:	03900693          	li	a3,57
    7364:	8a3e                	mv	s4,a5
    7366:	fffa4703          	lbu	a4,-1(s4)
    736a:	17fd                	add	a5,a5,-1
    736c:	0ad70563          	beq	a4,a3,7416 <_dtoa_r+0xb66>
    7370:	0705                	add	a4,a4,1
    7372:	00e78023          	sb	a4,0(a5)
    7376:	ba65                	j	6d2e <_dtoa_r+0x47e>
    7378:	00e05b63          	blez	a4,738e <_dtoa_r+0xade>
    737c:	03900713          	li	a4,57
    7380:	fced8be3          	beq	s11,a4,7356 <_dtoa_r+0xaa6>
    7384:	001d8793          	add	a5,s11,1
    7388:	00fd0023          	sb	a5,0(s10)
    738c:	b24d                	j	6d2e <_dtoa_r+0x47e>
    738e:	47c2                	lw	a5,16(sp)
    7390:	ffbc0fa3          	sb	s11,-1(s8)
    7394:	05878763          	beq	a5,s8,73e2 <_dtoa_r+0xb32>
    7398:	45e2                	lw	a1,24(sp)
    739a:	4532                	lw	a0,12(sp)
    739c:	4681                	li	a3,0
    739e:	4629                	li	a2,10
    73a0:	6b3000ef          	jal	8252 <__multadd>
    73a4:	cc2a                	sw	a0,24(sp)
    73a6:	4681                	li	a3,0
    73a8:	4532                	lw	a0,12(sp)
    73aa:	4629                	li	a2,10
    73ac:	85da                	mv	a1,s6
    73ae:	012b1863          	bne	s6,s2,73be <_dtoa_r+0xb0e>
    73b2:	6a1000ef          	jal	8252 <__multadd>
    73b6:	8b2a                	mv	s6,a0
    73b8:	892a                	mv	s2,a0
    73ba:	0c05                	add	s8,s8,1
    73bc:	bddd                	j	72b2 <_dtoa_r+0xa02>
    73be:	695000ef          	jal	8252 <__multadd>
    73c2:	8b2a                	mv	s6,a0
    73c4:	4532                	lw	a0,12(sp)
    73c6:	85ca                	mv	a1,s2
    73c8:	4681                	li	a3,0
    73ca:	4629                	li	a2,10
    73cc:	687000ef          	jal	8252 <__multadd>
    73d0:	892a                	mv	s2,a0
    73d2:	b7e5                	j	73ba <_dtoa_r+0xb0a>
    73d4:	47c2                	lw	a5,16(sp)
    73d6:	4a05                	li	s4,1
    73d8:	00f05363          	blez	a5,73de <_dtoa_r+0xb2e>
    73dc:	8a3e                	mv	s4,a5
    73de:	9a22                	add	s4,s4,s0
    73e0:	4b01                	li	s6,0
    73e2:	45e2                	lw	a1,24(sp)
    73e4:	4532                	lw	a0,12(sp)
    73e6:	4605                	li	a2,1
    73e8:	312010ef          	jal	86fa <__lshift>
    73ec:	85d6                	mv	a1,s5
    73ee:	cc2a                	sw	a0,24(sp)
    73f0:	404010ef          	jal	87f4 <__mcmp>
    73f4:	f6a045e3          	bgtz	a0,735e <_dtoa_r+0xaae>
    73f8:	e501                	bnez	a0,7400 <_dtoa_r+0xb50>
    73fa:	001df793          	and	a5,s11,1
    73fe:	f3a5                	bnez	a5,735e <_dtoa_r+0xaae>
    7400:	87d2                	mv	a5,s4
    7402:	03000713          	li	a4,48
    7406:	8a3e                	mv	s4,a5
    7408:	fff7c683          	lbu	a3,-1(a5)
    740c:	17fd                	add	a5,a5,-1
    740e:	fee68ce3          	beq	a3,a4,7406 <_dtoa_r+0xb56>
    7412:	91dff06f          	j	6d2e <_dtoa_r+0x47e>
    7416:	f4f417e3          	bne	s0,a5,7364 <_dtoa_r+0xab4>
    741a:	03100793          	li	a5,49
    741e:	0485                	add	s1,s1,1
    7420:	00f40023          	sb	a5,0(s0)
    7424:	90bff06f          	j	6d2e <_dtoa_r+0x47e>
    7428:	5722                	lw	a4,40(sp)
    742a:	67a9                	lui	a5,0xa
    742c:	dec78413          	add	s0,a5,-532 # 9dec <s_wdgs+0x1a0>
    7430:	c711                	beqz	a4,743c <_dtoa_r+0xb8c>
    7432:	67a9                	lui	a5,0xa
    7434:	df478793          	add	a5,a5,-524 # 9df4 <s_wdgs+0x1a8>
    7438:	5722                	lw	a4,40(sp)
    743a:	c31c                	sw	a5,0(a4)
    743c:	50ba                	lw	ra,172(sp)
    743e:	8522                	mv	a0,s0
    7440:	542a                	lw	s0,168(sp)
    7442:	549a                	lw	s1,164(sp)
    7444:	590a                	lw	s2,160(sp)
    7446:	49fa                	lw	s3,156(sp)
    7448:	4a6a                	lw	s4,152(sp)
    744a:	4ada                	lw	s5,148(sp)
    744c:	4b4a                	lw	s6,144(sp)
    744e:	4bba                	lw	s7,140(sp)
    7450:	4c2a                	lw	s8,136(sp)
    7452:	4c9a                	lw	s9,132(sp)
    7454:	4d0a                	lw	s10,128(sp)
    7456:	5df6                	lw	s11,124(sp)
    7458:	614d                	add	sp,sp,176
    745a:	8082                	ret
    745c:	4772                	lw	a4,28(sp)
    745e:	4785                	li	a5,1
    7460:	c8e7dee3          	bge	a5,a4,70fc <_dtoa_r+0x84c>
    7464:	4d01                	li	s10,0
    7466:	4505                	li	a0,1
    7468:	b1f9                	j	7136 <_dtoa_r+0x886>
    746a:	47c2                	lw	a5,16(sp)
    746c:	d8f05fe3          	blez	a5,720a <_dtoa_r+0x95a>
    7470:	4981                	li	s3,0
    7472:	4562                	lw	a0,24(sp)
    7474:	85d6                	mv	a1,s5
    7476:	b0aff0ef          	jal	6780 <quorem>
    747a:	47c2                	lw	a5,16(sp)
    747c:	01340733          	add	a4,s0,s3
    7480:	03050d93          	add	s11,a0,48
    7484:	01b70023          	sb	s11,0(a4)
    7488:	0985                	add	s3,s3,1
    748a:	f4f9d5e3          	bge	s3,a5,73d4 <_dtoa_r+0xb24>
    748e:	45e2                	lw	a1,24(sp)
    7490:	4532                	lw	a0,12(sp)
    7492:	4681                	li	a3,0
    7494:	4629                	li	a2,10
    7496:	5bd000ef          	jal	8252 <__multadd>
    749a:	cc2a                	sw	a0,24(sp)
    749c:	bfd9                	j	7472 <_dtoa_r+0xbc2>

0000749e <__sflush_r>:
    749e:	00c59783          	lh	a5,12(a1)
    74a2:	1101                	add	sp,sp,-32
    74a4:	cc22                	sw	s0,24(sp)
    74a6:	ca26                	sw	s1,20(sp)
    74a8:	ce06                	sw	ra,28(sp)
    74aa:	c84a                	sw	s2,16(sp)
    74ac:	c64e                	sw	s3,12(sp)
    74ae:	0087f713          	and	a4,a5,8
    74b2:	84aa                	mv	s1,a0
    74b4:	842e                	mv	s0,a1
    74b6:	e779                	bnez	a4,7584 <__sflush_r+0xe6>
    74b8:	41d8                	lw	a4,4(a1)
    74ba:	00e04563          	bgtz	a4,74c4 <__sflush_r+0x26>
    74be:	41b8                	lw	a4,64(a1)
    74c0:	0ae05b63          	blez	a4,7576 <__sflush_r+0xd8>
    74c4:	5458                	lw	a4,44(s0)
    74c6:	cb45                	beqz	a4,7576 <__sflush_r+0xd8>
    74c8:	0004a903          	lw	s2,0(s1)
    74cc:	01379693          	sll	a3,a5,0x13
    74d0:	0004a023          	sw	zero,0(s1)
    74d4:	500c                	lw	a1,32(s0)
    74d6:	0606de63          	bgez	a3,7552 <__sflush_r+0xb4>
    74da:	4870                	lw	a2,84(s0)
    74dc:	00c45783          	lhu	a5,12(s0)
    74e0:	8b91                	and	a5,a5,4
    74e2:	c799                	beqz	a5,74f0 <__sflush_r+0x52>
    74e4:	405c                	lw	a5,4(s0)
    74e6:	8e1d                	sub	a2,a2,a5
    74e8:	585c                	lw	a5,52(s0)
    74ea:	c399                	beqz	a5,74f0 <__sflush_r+0x52>
    74ec:	403c                	lw	a5,64(s0)
    74ee:	8e1d                	sub	a2,a2,a5
    74f0:	545c                	lw	a5,44(s0)
    74f2:	500c                	lw	a1,32(s0)
    74f4:	4681                	li	a3,0
    74f6:	8526                	mv	a0,s1
    74f8:	9782                	jalr	a5
    74fa:	577d                	li	a4,-1
    74fc:	00c45783          	lhu	a5,12(s0)
    7500:	00e51d63          	bne	a0,a4,751a <__sflush_r+0x7c>
    7504:	4094                	lw	a3,0(s1)
    7506:	4775                	li	a4,29
    7508:	06d76963          	bltu	a4,a3,757a <__sflush_r+0xdc>
    750c:	20400737          	lui	a4,0x20400
    7510:	0705                	add	a4,a4,1 # 20400001 <__share_mem_end__+0x1f280001>
    7512:	00d75733          	srl	a4,a4,a3
    7516:	8b05                	and	a4,a4,1
    7518:	c32d                	beqz	a4,757a <__sflush_r+0xdc>
    751a:	4818                	lw	a4,16(s0)
    751c:	00042223          	sw	zero,4(s0)
    7520:	c018                	sw	a4,0(s0)
    7522:	01379713          	sll	a4,a5,0x13
    7526:	00075863          	bgez	a4,7536 <__sflush_r+0x98>
    752a:	57fd                	li	a5,-1
    752c:	00f51463          	bne	a0,a5,7534 <__sflush_r+0x96>
    7530:	409c                	lw	a5,0(s1)
    7532:	e391                	bnez	a5,7536 <__sflush_r+0x98>
    7534:	c868                	sw	a0,84(s0)
    7536:	584c                	lw	a1,52(s0)
    7538:	0124a023          	sw	s2,0(s1)
    753c:	cd8d                	beqz	a1,7576 <__sflush_r+0xd8>
    753e:	04440793          	add	a5,s0,68
    7542:	00f58563          	beq	a1,a5,754c <__sflush_r+0xae>
    7546:	8526                	mv	a0,s1
    7548:	752010ef          	jal	8c9a <_free_r>
    754c:	02042a23          	sw	zero,52(s0)
    7550:	a01d                	j	7576 <__sflush_r+0xd8>
    7552:	4601                	li	a2,0
    7554:	4685                	li	a3,1
    7556:	8526                	mv	a0,s1
    7558:	9702                	jalr	a4
    755a:	57fd                	li	a5,-1
    755c:	862a                	mv	a2,a0
    755e:	f6f51fe3          	bne	a0,a5,74dc <__sflush_r+0x3e>
    7562:	409c                	lw	a5,0(s1)
    7564:	dfa5                	beqz	a5,74dc <__sflush_r+0x3e>
    7566:	4775                	li	a4,29
    7568:	00e78563          	beq	a5,a4,7572 <__sflush_r+0xd4>
    756c:	4759                	li	a4,22
    756e:	04e79463          	bne	a5,a4,75b6 <__sflush_r+0x118>
    7572:	0124a023          	sw	s2,0(s1)
    7576:	4501                	li	a0,0
    7578:	a0b1                	j	75c4 <__sflush_r+0x126>
    757a:	0407e793          	or	a5,a5,64
    757e:	07c2                	sll	a5,a5,0x10
    7580:	87c1                	sra	a5,a5,0x10
    7582:	a835                	j	75be <__sflush_r+0x120>
    7584:	0105a983          	lw	s3,16(a1)
    7588:	fe0987e3          	beqz	s3,7576 <__sflush_r+0xd8>
    758c:	0005a903          	lw	s2,0(a1)
    7590:	8b8d                	and	a5,a5,3
    7592:	0135a023          	sw	s3,0(a1)
    7596:	41390933          	sub	s2,s2,s3
    759a:	4701                	li	a4,0
    759c:	e391                	bnez	a5,75a0 <__sflush_r+0x102>
    759e:	49d8                	lw	a4,20(a1)
    75a0:	c418                	sw	a4,8(s0)
    75a2:	fd205ae3          	blez	s2,7576 <__sflush_r+0xd8>
    75a6:	541c                	lw	a5,40(s0)
    75a8:	500c                	lw	a1,32(s0)
    75aa:	86ca                	mv	a3,s2
    75ac:	864e                	mv	a2,s3
    75ae:	8526                	mv	a0,s1
    75b0:	9782                	jalr	a5
    75b2:	02a04063          	bgtz	a0,75d2 <__sflush_r+0x134>
    75b6:	00c41783          	lh	a5,12(s0)
    75ba:	0407e793          	or	a5,a5,64
    75be:	00f41623          	sh	a5,12(s0)
    75c2:	557d                	li	a0,-1
    75c4:	40f2                	lw	ra,28(sp)
    75c6:	4462                	lw	s0,24(sp)
    75c8:	44d2                	lw	s1,20(sp)
    75ca:	4942                	lw	s2,16(sp)
    75cc:	49b2                	lw	s3,12(sp)
    75ce:	6105                	add	sp,sp,32
    75d0:	8082                	ret
    75d2:	99aa                	add	s3,s3,a0
    75d4:	40a90933          	sub	s2,s2,a0
    75d8:	b7e9                	j	75a2 <__sflush_r+0x104>

000075da <_fflush_r>:
    75da:	499c                	lw	a5,16(a1)
    75dc:	cfa9                	beqz	a5,7636 <_fflush_r+0x5c>
    75de:	1101                	add	sp,sp,-32
    75e0:	cc22                	sw	s0,24(sp)
    75e2:	ce06                	sw	ra,28(sp)
    75e4:	842a                	mv	s0,a0
    75e6:	c511                	beqz	a0,75f2 <_fflush_r+0x18>
    75e8:	4d1c                	lw	a5,24(a0)
    75ea:	e781                	bnez	a5,75f2 <_fflush_r+0x18>
    75ec:	c62e                	sw	a1,12(sp)
    75ee:	28fd                	jal	76ec <__sinit>
    75f0:	45b2                	lw	a1,12(sp)
    75f2:	67a9                	lui	a5,0xa
    75f4:	19c78793          	add	a5,a5,412 # a19c <__sf_fake_stdin>
    75f8:	00f59c63          	bne	a1,a5,7610 <_fflush_r+0x36>
    75fc:	404c                	lw	a1,4(s0)
    75fe:	00c59783          	lh	a5,12(a1)
    7602:	c78d                	beqz	a5,762c <_fflush_r+0x52>
    7604:	8522                	mv	a0,s0
    7606:	4462                	lw	s0,24(sp)
    7608:	40f2                	lw	ra,28(sp)
    760a:	6105                	add	sp,sp,32
    760c:	e93ff06f          	j	749e <__sflush_r>
    7610:	67a9                	lui	a5,0xa
    7612:	17c78793          	add	a5,a5,380 # a17c <__sf_fake_stdout>
    7616:	00f59463          	bne	a1,a5,761e <_fflush_r+0x44>
    761a:	440c                	lw	a1,8(s0)
    761c:	b7cd                	j	75fe <_fflush_r+0x24>
    761e:	67a9                	lui	a5,0xa
    7620:	15c78793          	add	a5,a5,348 # a15c <__sf_fake_stderr>
    7624:	fcf59de3          	bne	a1,a5,75fe <_fflush_r+0x24>
    7628:	444c                	lw	a1,12(s0)
    762a:	bfd1                	j	75fe <_fflush_r+0x24>
    762c:	40f2                	lw	ra,28(sp)
    762e:	4462                	lw	s0,24(sp)
    7630:	4501                	li	a0,0
    7632:	6105                	add	sp,sp,32
    7634:	8082                	ret
    7636:	4501                	li	a0,0
    7638:	8082                	ret

0000763a <std>:
    763a:	1141                	add	sp,sp,-16
    763c:	c422                	sw	s0,8(sp)
    763e:	c606                	sw	ra,12(sp)
    7640:	842a                	mv	s0,a0
    7642:	00b51623          	sh	a1,12(a0)
    7646:	00c51723          	sh	a2,14(a0)
    764a:	00052023          	sw	zero,0(a0)
    764e:	00052223          	sw	zero,4(a0)
    7652:	00052423          	sw	zero,8(a0)
    7656:	06052223          	sw	zero,100(a0)
    765a:	00052823          	sw	zero,16(a0)
    765e:	00052a23          	sw	zero,20(a0)
    7662:	00052c23          	sw	zero,24(a0)
    7666:	4621                	li	a2,8
    7668:	4581                	li	a1,0
    766a:	05c50513          	add	a0,a0,92
    766e:	bbdfa0ef          	jal	222a <memset>
    7672:	67a5                	lui	a5,0x9
    7674:	2ba78793          	add	a5,a5,698 # 92ba <__sread>
    7678:	d05c                	sw	a5,36(s0)
    767a:	67a5                	lui	a5,0x9
    767c:	2ea78793          	add	a5,a5,746 # 92ea <__swrite>
    7680:	d41c                	sw	a5,40(s0)
    7682:	67a5                	lui	a5,0x9
    7684:	33878793          	add	a5,a5,824 # 9338 <__sseek>
    7688:	d45c                	sw	a5,44(s0)
    768a:	67a5                	lui	a5,0x9
    768c:	36e78793          	add	a5,a5,878 # 936e <__sclose>
    7690:	40b2                	lw	ra,12(sp)
    7692:	d000                	sw	s0,32(s0)
    7694:	d81c                	sw	a5,48(s0)
    7696:	4422                	lw	s0,8(sp)
    7698:	0141                	add	sp,sp,16
    769a:	8082                	ret

0000769c <_cleanup_r>:
    769c:	659d                	lui	a1,0x7
    769e:	5da58593          	add	a1,a1,1498 # 75da <_fflush_r>
    76a2:	aa91                	j	77f6 <_fwalk_reent>

000076a4 <__sfmoreglue>:
    76a4:	1141                	add	sp,sp,-16
    76a6:	c226                	sw	s1,4(sp)
    76a8:	06800793          	li	a5,104
    76ac:	fff58493          	add	s1,a1,-1
    76b0:	02f484b3          	mul	s1,s1,a5
    76b4:	c04a                	sw	s2,0(sp)
    76b6:	892e                	mv	s2,a1
    76b8:	c422                	sw	s0,8(sp)
    76ba:	c606                	sw	ra,12(sp)
    76bc:	07448593          	add	a1,s1,116
    76c0:	67c010ef          	jal	8d3c <_malloc_r>
    76c4:	842a                	mv	s0,a0
    76c6:	cd01                	beqz	a0,76de <__sfmoreglue+0x3a>
    76c8:	00052023          	sw	zero,0(a0)
    76cc:	01252223          	sw	s2,4(a0)
    76d0:	0531                	add	a0,a0,12
    76d2:	c408                	sw	a0,8(s0)
    76d4:	06848613          	add	a2,s1,104
    76d8:	4581                	li	a1,0
    76da:	b51fa0ef          	jal	222a <memset>
    76de:	40b2                	lw	ra,12(sp)
    76e0:	8522                	mv	a0,s0
    76e2:	4422                	lw	s0,8(sp)
    76e4:	4492                	lw	s1,4(sp)
    76e6:	4902                	lw	s2,0(sp)
    76e8:	0141                	add	sp,sp,16
    76ea:	8082                	ret

000076ec <__sinit>:
    76ec:	4d1c                	lw	a5,24(a0)
    76ee:	e7a5                	bnez	a5,7756 <__sinit+0x6a>
    76f0:	1141                	add	sp,sp,-16
    76f2:	679d                	lui	a5,0x7
    76f4:	c422                	sw	s0,8(sp)
    76f6:	c606                	sw	ra,12(sp)
    76f8:	69c78793          	add	a5,a5,1692 # 769c <_cleanup_r>
    76fc:	d51c                	sw	a5,40(a0)
    76fe:	67a9                	lui	a5,0xa
    7700:	2c87a783          	lw	a5,712(a5) # a2c8 <_global_impure_ptr>
    7704:	04052423          	sw	zero,72(a0)
    7708:	04052623          	sw	zero,76(a0)
    770c:	04052823          	sw	zero,80(a0)
    7710:	842a                	mv	s0,a0
    7712:	00f51463          	bne	a0,a5,771a <__sinit+0x2e>
    7716:	4785                	li	a5,1
    7718:	cd1c                	sw	a5,24(a0)
    771a:	8522                	mv	a0,s0
    771c:	2835                	jal	7758 <__sfp>
    771e:	c048                	sw	a0,4(s0)
    7720:	8522                	mv	a0,s0
    7722:	281d                	jal	7758 <__sfp>
    7724:	c408                	sw	a0,8(s0)
    7726:	8522                	mv	a0,s0
    7728:	2805                	jal	7758 <__sfp>
    772a:	c448                	sw	a0,12(s0)
    772c:	4048                	lw	a0,4(s0)
    772e:	4601                	li	a2,0
    7730:	4591                	li	a1,4
    7732:	f09ff0ef          	jal	763a <std>
    7736:	4408                	lw	a0,8(s0)
    7738:	4605                	li	a2,1
    773a:	45a5                	li	a1,9
    773c:	effff0ef          	jal	763a <std>
    7740:	4448                	lw	a0,12(s0)
    7742:	4609                	li	a2,2
    7744:	45c9                	li	a1,18
    7746:	ef5ff0ef          	jal	763a <std>
    774a:	4785                	li	a5,1
    774c:	40b2                	lw	ra,12(sp)
    774e:	cc1c                	sw	a5,24(s0)
    7750:	4422                	lw	s0,8(sp)
    7752:	0141                	add	sp,sp,16
    7754:	8082                	ret
    7756:	8082                	ret

00007758 <__sfp>:
    7758:	1141                	add	sp,sp,-16
    775a:	67a9                	lui	a5,0xa
    775c:	c226                	sw	s1,4(sp)
    775e:	2c87a483          	lw	s1,712(a5) # a2c8 <_global_impure_ptr>
    7762:	c04a                	sw	s2,0(sp)
    7764:	c606                	sw	ra,12(sp)
    7766:	4c9c                	lw	a5,24(s1)
    7768:	c422                	sw	s0,8(sp)
    776a:	892a                	mv	s2,a0
    776c:	e399                	bnez	a5,7772 <__sfp+0x1a>
    776e:	8526                	mv	a0,s1
    7770:	3fb5                	jal	76ec <__sinit>
    7772:	04848493          	add	s1,s1,72
    7776:	4480                	lw	s0,8(s1)
    7778:	40dc                	lw	a5,4(s1)
    777a:	17fd                	add	a5,a5,-1
    777c:	0007d663          	bgez	a5,7788 <__sfp+0x30>
    7780:	409c                	lw	a5,0(s1)
    7782:	cfb9                	beqz	a5,77e0 <__sfp+0x88>
    7784:	4084                	lw	s1,0(s1)
    7786:	bfc5                	j	7776 <__sfp+0x1e>
    7788:	00c41703          	lh	a4,12(s0)
    778c:	e739                	bnez	a4,77da <__sfp+0x82>
    778e:	77c1                	lui	a5,0xffff0
    7790:	0785                	add	a5,a5,1 # ffff0001 <__share_mem_end__+0xfee70001>
    7792:	06042223          	sw	zero,100(s0)
    7796:	00042023          	sw	zero,0(s0)
    779a:	00042223          	sw	zero,4(s0)
    779e:	00042423          	sw	zero,8(s0)
    77a2:	c45c                	sw	a5,12(s0)
    77a4:	00042823          	sw	zero,16(s0)
    77a8:	00042a23          	sw	zero,20(s0)
    77ac:	00042c23          	sw	zero,24(s0)
    77b0:	4621                	li	a2,8
    77b2:	4581                	li	a1,0
    77b4:	05c40513          	add	a0,s0,92
    77b8:	a73fa0ef          	jal	222a <memset>
    77bc:	02042a23          	sw	zero,52(s0)
    77c0:	02042c23          	sw	zero,56(s0)
    77c4:	04042423          	sw	zero,72(s0)
    77c8:	04042623          	sw	zero,76(s0)
    77cc:	40b2                	lw	ra,12(sp)
    77ce:	8522                	mv	a0,s0
    77d0:	4422                	lw	s0,8(sp)
    77d2:	4492                	lw	s1,4(sp)
    77d4:	4902                	lw	s2,0(sp)
    77d6:	0141                	add	sp,sp,16
    77d8:	8082                	ret
    77da:	06840413          	add	s0,s0,104
    77de:	bf71                	j	777a <__sfp+0x22>
    77e0:	4591                	li	a1,4
    77e2:	854a                	mv	a0,s2
    77e4:	ec1ff0ef          	jal	76a4 <__sfmoreglue>
    77e8:	c088                	sw	a0,0(s1)
    77ea:	842a                	mv	s0,a0
    77ec:	fd41                	bnez	a0,7784 <__sfp+0x2c>
    77ee:	47b1                	li	a5,12
    77f0:	00f92023          	sw	a5,0(s2)
    77f4:	bfe1                	j	77cc <__sfp+0x74>

000077f6 <_fwalk_reent>:
    77f6:	7179                	add	sp,sp,-48
    77f8:	d422                	sw	s0,40(sp)
    77fa:	d04a                	sw	s2,32(sp)
    77fc:	ce4e                	sw	s3,28(sp)
    77fe:	cc52                	sw	s4,24(sp)
    7800:	c85a                	sw	s6,16(sp)
    7802:	c65e                	sw	s7,12(sp)
    7804:	d606                	sw	ra,44(sp)
    7806:	d226                	sw	s1,36(sp)
    7808:	ca56                	sw	s5,20(sp)
    780a:	892a                	mv	s2,a0
    780c:	8a2e                	mv	s4,a1
    780e:	04850413          	add	s0,a0,72
    7812:	4981                	li	s3,0
    7814:	4b05                	li	s6,1
    7816:	5bfd                	li	s7,-1
    7818:	4404                	lw	s1,8(s0)
    781a:	00442a83          	lw	s5,4(s0)
    781e:	1afd                	add	s5,s5,-1
    7820:	020ad063          	bgez	s5,7840 <_fwalk_reent+0x4a>
    7824:	4000                	lw	s0,0(s0)
    7826:	f86d                	bnez	s0,7818 <_fwalk_reent+0x22>
    7828:	50b2                	lw	ra,44(sp)
    782a:	5422                	lw	s0,40(sp)
    782c:	5492                	lw	s1,36(sp)
    782e:	5902                	lw	s2,32(sp)
    7830:	4a62                	lw	s4,24(sp)
    7832:	4ad2                	lw	s5,20(sp)
    7834:	4b42                	lw	s6,16(sp)
    7836:	4bb2                	lw	s7,12(sp)
    7838:	854e                	mv	a0,s3
    783a:	49f2                	lw	s3,28(sp)
    783c:	6145                	add	sp,sp,48
    783e:	8082                	ret
    7840:	00c4d783          	lhu	a5,12(s1)
    7844:	00fb7b63          	bgeu	s6,a5,785a <_fwalk_reent+0x64>
    7848:	00e49783          	lh	a5,14(s1)
    784c:	01778763          	beq	a5,s7,785a <_fwalk_reent+0x64>
    7850:	85a6                	mv	a1,s1
    7852:	854a                	mv	a0,s2
    7854:	9a02                	jalr	s4
    7856:	00a9e9b3          	or	s3,s3,a0
    785a:	06848493          	add	s1,s1,104
    785e:	b7c1                	j	781e <_fwalk_reent+0x28>

00007860 <rshift>:
    7860:	01052803          	lw	a6,16(a0)
    7864:	01450693          	add	a3,a0,20
    7868:	4055de13          	sra	t3,a1,0x5
    786c:	87b6                	mv	a5,a3
    786e:	070e5263          	bge	t3,a6,78d2 <rshift+0x72>
    7872:	00281893          	sll	a7,a6,0x2
    7876:	002e1793          	sll	a5,t3,0x2
    787a:	89fd                	and	a1,a1,31
    787c:	98b6                	add	a7,a7,a3
    787e:	97b6                	add	a5,a5,a3
    7880:	e185                	bnez	a1,78a0 <rshift+0x40>
    7882:	8636                	mv	a2,a3
    7884:	873e                	mv	a4,a5
    7886:	07176d63          	bltu	a4,a7,7900 <rshift+0xa0>
    788a:	ffd78713          	add	a4,a5,-3
    788e:	4781                	li	a5,0
    7890:	00e8e663          	bltu	a7,a4,789c <rshift+0x3c>
    7894:	41c80833          	sub	a6,a6,t3
    7898:	00281793          	sll	a5,a6,0x2
    789c:	97b6                	add	a5,a5,a3
    789e:	a815                	j	78d2 <rshift+0x72>
    78a0:	4390                	lw	a2,0(a5)
    78a2:	02000e93          	li	t4,32
    78a6:	40be8eb3          	sub	t4,t4,a1
    78aa:	00b65633          	srl	a2,a2,a1
    78ae:	00478713          	add	a4,a5,4
    78b2:	8f36                	mv	t5,a3
    78b4:	03176863          	bltu	a4,a7,78e4 <rshift+0x84>
    78b8:	00178713          	add	a4,a5,1
    78bc:	4781                	li	a5,0
    78be:	00e8e663          	bltu	a7,a4,78ca <rshift+0x6a>
    78c2:	41c807b3          	sub	a5,a6,t3
    78c6:	078a                	sll	a5,a5,0x2
    78c8:	17f1                	add	a5,a5,-4
    78ca:	97b6                	add	a5,a5,a3
    78cc:	c390                	sw	a2,0(a5)
    78ce:	c211                	beqz	a2,78d2 <rshift+0x72>
    78d0:	0791                	add	a5,a5,4
    78d2:	40d78733          	sub	a4,a5,a3
    78d6:	8709                	sra	a4,a4,0x2
    78d8:	c918                	sw	a4,16(a0)
    78da:	00d79463          	bne	a5,a3,78e2 <rshift+0x82>
    78de:	00052a23          	sw	zero,20(a0)
    78e2:	8082                	ret
    78e4:	00072303          	lw	t1,0(a4)
    78e8:	0f11                	add	t5,t5,4
    78ea:	01d31333          	sll	t1,t1,t4
    78ee:	00c36633          	or	a2,t1,a2
    78f2:	fecf2e23          	sw	a2,-4(t5)
    78f6:	4310                	lw	a2,0(a4)
    78f8:	0711                	add	a4,a4,4
    78fa:	00b65633          	srl	a2,a2,a1
    78fe:	bf5d                	j	78b4 <rshift+0x54>
    7900:	430c                	lw	a1,0(a4)
    7902:	0711                	add	a4,a4,4
    7904:	c20c                	sw	a1,0(a2)
    7906:	0611                	add	a2,a2,4
    7908:	bfbd                	j	7886 <rshift+0x26>

0000790a <__hexdig_fun>:
    790a:	fd050713          	add	a4,a0,-48
    790e:	0ff77713          	zext.b	a4,a4
    7912:	46a5                	li	a3,9
    7914:	87aa                	mv	a5,a0
    7916:	00e6e763          	bltu	a3,a4,7924 <__hexdig_fun+0x1a>
    791a:	fe050793          	add	a5,a0,-32
    791e:	0ff7f513          	zext.b	a0,a5
    7922:	8082                	ret
    7924:	f9f50713          	add	a4,a0,-97
    7928:	0ff77713          	zext.b	a4,a4
    792c:	4695                	li	a3,5
    792e:	00e6e563          	bltu	a3,a4,7938 <__hexdig_fun+0x2e>
    7932:	fb950793          	add	a5,a0,-71
    7936:	b7e5                	j	791e <__hexdig_fun+0x14>
    7938:	fbf50713          	add	a4,a0,-65
    793c:	0ff77713          	zext.b	a4,a4
    7940:	4501                	li	a0,0
    7942:	fee6e0e3          	bltu	a3,a4,7922 <__hexdig_fun+0x18>
    7946:	fd978793          	add	a5,a5,-39
    794a:	bfd1                	j	791e <__hexdig_fun+0x14>

0000794c <__gethex>:
    794c:	711d                	add	sp,sp,-96
    794e:	c0da                	sw	s6,64(sp)
    7950:	8b3e                	mv	s6,a5
    7952:	67a9                	lui	a5,0xa
    7954:	1bc7a783          	lw	a5,444(a5) # a1bc <_C_numeric_locale>
    7958:	c22a                	sw	a0,4(sp)
    795a:	cca2                	sw	s0,88(sp)
    795c:	853e                	mv	a0,a5
    795e:	c6ce                	sw	s3,76(sp)
    7960:	c4d2                	sw	s4,72(sp)
    7962:	dc62                	sw	s8,56(sp)
    7964:	c43e                	sw	a5,8(sp)
    7966:	8c3a                	mv	s8,a4
    7968:	ce86                	sw	ra,92(sp)
    796a:	caa6                	sw	s1,84(sp)
    796c:	c8ca                	sw	s2,80(sp)
    796e:	c2d6                	sw	s5,68(sp)
    7970:	de5e                	sw	s7,60(sp)
    7972:	da66                	sw	s9,52(sp)
    7974:	d86a                	sw	s10,48(sp)
    7976:	d66e                	sw	s11,44(sp)
    7978:	c62e                	sw	a1,12(sp)
    797a:	89b2                	mv	s3,a2
    797c:	c836                	sw	a3,16(sp)
    797e:	e29fd0ef          	jal	57a6 <strlen>
    7982:	47a2                	lw	a5,8(sp)
    7984:	8a2a                	mv	s4,a0
    7986:	03000713          	li	a4,48
    798a:	97aa                	add	a5,a5,a0
    798c:	fff7c783          	lbu	a5,-1(a5)
    7990:	ca3e                	sw	a5,20(sp)
    7992:	47b2                	lw	a5,12(sp)
    7994:	4380                	lw	s0,0(a5)
    7996:	00240793          	add	a5,s0,2
    799a:	893e                	mv	s2,a5
    799c:	0007c503          	lbu	a0,0(a5)
    79a0:	0785                	add	a5,a5,1
    79a2:	fee50ce3          	beq	a0,a4,799a <__gethex+0x4e>
    79a6:	40890433          	sub	s0,s2,s0
    79aa:	1479                	add	s0,s0,-2
    79ac:	f5fff0ef          	jal	790a <__hexdig_fun>
    79b0:	e93d                	bnez	a0,7a26 <__gethex+0xda>
    79b2:	45a2                	lw	a1,8(sp)
    79b4:	8652                	mv	a2,s4
    79b6:	854a                	mv	a0,s2
    79b8:	1bd010ef          	jal	9374 <strncmp>
    79bc:	84aa                	mv	s1,a0
    79be:	e169                	bnez	a0,7a80 <__gethex+0x134>
    79c0:	01490cb3          	add	s9,s2,s4
    79c4:	000cc503          	lbu	a0,0(s9)
    79c8:	4b85                	li	s7,1
    79ca:	f41ff0ef          	jal	790a <__hexdig_fun>
    79ce:	c525                	beqz	a0,7a36 <__gethex+0xea>
    79d0:	8966                	mv	s2,s9
    79d2:	03000793          	li	a5,48
    79d6:	00094503          	lbu	a0,0(s2)
    79da:	00f50a63          	beq	a0,a5,79ee <__gethex+0xa2>
    79de:	f2dff0ef          	jal	790a <__hexdig_fun>
    79e2:	00153b93          	seqz	s7,a0
    79e6:	8de6                	mv	s11,s9
    79e8:	4405                	li	s0,1
    79ea:	8cca                	mv	s9,s2
    79ec:	a021                	j	79f4 <__gethex+0xa8>
    79ee:	0905                	add	s2,s2,1
    79f0:	b7dd                	j	79d6 <__gethex+0x8a>
    79f2:	0c85                	add	s9,s9,1
    79f4:	000cc503          	lbu	a0,0(s9)
    79f8:	f13ff0ef          	jal	790a <__hexdig_fun>
    79fc:	f97d                	bnez	a0,79f2 <__gethex+0xa6>
    79fe:	45a2                	lw	a1,8(sp)
    7a00:	8652                	mv	a2,s4
    7a02:	8566                	mv	a0,s9
    7a04:	171010ef          	jal	9374 <strncmp>
    7a08:	e505                	bnez	a0,7a30 <__gethex+0xe4>
    7a0a:	000d9963          	bnez	s11,7a1c <__gethex+0xd0>
    7a0e:	9cd2                	add	s9,s9,s4
    7a10:	8de6                	mv	s11,s9
    7a12:	000cc503          	lbu	a0,0(s9)
    7a16:	ef5ff0ef          	jal	790a <__hexdig_fun>
    7a1a:	e909                	bnez	a0,7a2c <__gethex+0xe0>
    7a1c:	419d8db3          	sub	s11,s11,s9
    7a20:	002d9493          	sll	s1,s11,0x2
    7a24:	a809                	j	7a36 <__gethex+0xea>
    7a26:	4b81                	li	s7,0
    7a28:	4d81                	li	s11,0
    7a2a:	b7c1                	j	79ea <__gethex+0x9e>
    7a2c:	0c85                	add	s9,s9,1
    7a2e:	b7d5                	j	7a12 <__gethex+0xc6>
    7a30:	4481                	li	s1,0
    7a32:	fe0d95e3          	bnez	s11,7a1c <__gethex+0xd0>
    7a36:	000cc683          	lbu	a3,0(s9)
    7a3a:	05000613          	li	a2,80
    7a3e:	8ae6                	mv	s5,s9
    7a40:	0df6f693          	and	a3,a3,223
    7a44:	06c69e63          	bne	a3,a2,7ac0 <__gethex+0x174>
    7a48:	001cc783          	lbu	a5,1(s9)
    7a4c:	02b00693          	li	a3,43
    7a50:	02d78c63          	beq	a5,a3,7a88 <__gethex+0x13c>
    7a54:	02d00693          	li	a3,45
    7a58:	02d78c63          	beq	a5,a3,7a90 <__gethex+0x144>
    7a5c:	001c8a93          	add	s5,s9,1
    7a60:	4d01                	li	s10,0
    7a62:	000ac503          	lbu	a0,0(s5)
    7a66:	ea5ff0ef          	jal	790a <__hexdig_fun>
    7a6a:	fff50613          	add	a2,a0,-1
    7a6e:	0ff67613          	zext.b	a2,a2
    7a72:	45e1                	li	a1,24
    7a74:	ff050d93          	add	s11,a0,-16
    7a78:	02c5f263          	bgeu	a1,a2,7a9c <__gethex+0x150>
    7a7c:	8ae6                	mv	s5,s9
    7a7e:	a089                	j	7ac0 <__gethex+0x174>
    7a80:	8cca                	mv	s9,s2
    7a82:	4481                	li	s1,0
    7a84:	4b85                	li	s7,1
    7a86:	bf45                	j	7a36 <__gethex+0xea>
    7a88:	4d01                	li	s10,0
    7a8a:	002c8a93          	add	s5,s9,2
    7a8e:	bfd1                	j	7a62 <__gethex+0x116>
    7a90:	4d05                	li	s10,1
    7a92:	bfe5                	j	7a8a <__gethex+0x13e>
    7a94:	030d8db3          	mul	s11,s11,a6
    7a98:	9daa                	add	s11,s11,a0
    7a9a:	1dc1                	add	s11,s11,-16
    7a9c:	001ac503          	lbu	a0,1(s5)
    7aa0:	0a85                	add	s5,s5,1
    7aa2:	e69ff0ef          	jal	790a <__hexdig_fun>
    7aa6:	fff50613          	add	a2,a0,-1
    7aaa:	0ff67613          	zext.b	a2,a2
    7aae:	45e1                	li	a1,24
    7ab0:	4829                	li	a6,10
    7ab2:	fec5f1e3          	bgeu	a1,a2,7a94 <__gethex+0x148>
    7ab6:	000d0463          	beqz	s10,7abe <__gethex+0x172>
    7aba:	41b00db3          	neg	s11,s11
    7abe:	94ee                	add	s1,s1,s11
    7ac0:	47b2                	lw	a5,12(sp)
    7ac2:	0157a023          	sw	s5,0(a5)
    7ac6:	020b8563          	beqz	s7,7af0 <__gethex+0x1a4>
    7aca:	4919                	li	s2,6
    7acc:	c011                	beqz	s0,7ad0 <__gethex+0x184>
    7ace:	4901                	li	s2,0
    7ad0:	40f6                	lw	ra,92(sp)
    7ad2:	4466                	lw	s0,88(sp)
    7ad4:	44d6                	lw	s1,84(sp)
    7ad6:	49b6                	lw	s3,76(sp)
    7ad8:	4a26                	lw	s4,72(sp)
    7ada:	4a96                	lw	s5,68(sp)
    7adc:	4b06                	lw	s6,64(sp)
    7ade:	5bf2                	lw	s7,60(sp)
    7ae0:	5c62                	lw	s8,56(sp)
    7ae2:	5cd2                	lw	s9,52(sp)
    7ae4:	5d42                	lw	s10,48(sp)
    7ae6:	5db2                	lw	s11,44(sp)
    7ae8:	854a                	mv	a0,s2
    7aea:	4946                	lw	s2,80(sp)
    7aec:	6125                	add	sp,sp,96
    7aee:	8082                	ret
    7af0:	412c87b3          	sub	a5,s9,s2
    7af4:	17fd                	add	a5,a5,-1
    7af6:	4581                	li	a1,0
    7af8:	469d                	li	a3,7
    7afa:	02f6c163          	blt	a3,a5,7b1c <__gethex+0x1d0>
    7afe:	4512                	lw	a0,4(sp)
    7b00:	25b1                	jal	814c <_Balloc>
    7b02:	842a                	mv	s0,a0
    7b04:	ed19                	bnez	a0,7b22 <__gethex+0x1d6>
    7b06:	66a9                	lui	a3,0xa
    7b08:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    7b0c:	4601                	li	a2,0
    7b0e:	0de00593          	li	a1,222
    7b12:	6529                	lui	a0,0xa
    7b14:	e7450513          	add	a0,a0,-396 # 9e74 <s_wdgs+0x228>
    7b18:	addfc0ef          	jal	45f4 <__assert_func>
    7b1c:	0585                	add	a1,a1,1
    7b1e:	8785                	sra	a5,a5,0x1
    7b20:	bfe9                	j	7afa <__gethex+0x1ae>
    7b22:	4605                	li	a2,1
    7b24:	01450b93          	add	s7,a0,20
    7b28:	414607b3          	sub	a5,a2,s4
    7b2c:	8dde                	mv	s11,s7
    7b2e:	4d01                	li	s10,0
    7b30:	4a81                	li	s5,0
    7b32:	cc3e                	sw	a5,24(sp)
    7b34:	07996f63          	bltu	s2,s9,7bb2 <__gethex+0x266>
    7b38:	004d8913          	add	s2,s11,4
    7b3c:	41790933          	sub	s2,s2,s7
    7b40:	015da023          	sw	s5,0(s11)
    7b44:	40295913          	sra	s2,s2,0x2
    7b48:	01242823          	sw	s2,16(s0)
    7b4c:	8556                	mv	a0,s5
    7b4e:	07d000ef          	jal	83ca <__hi0bits>
    7b52:	0009aa03          	lw	s4,0(s3)
    7b56:	0916                	sll	s2,s2,0x5
    7b58:	40a90933          	sub	s2,s2,a0
    7b5c:	0d2a5163          	bge	s4,s2,7c1e <__gethex+0x2d2>
    7b60:	41490933          	sub	s2,s2,s4
    7b64:	85ca                	mv	a1,s2
    7b66:	8522                	mv	a0,s0
    7b68:	0b8010ef          	jal	8c20 <__any_on>
    7b6c:	8d2a                	mv	s10,a0
    7b6e:	c10d                	beqz	a0,7b90 <__gethex+0x244>
    7b70:	fff90693          	add	a3,s2,-1
    7b74:	4056d713          	sra	a4,a3,0x5
    7b78:	070a                	sll	a4,a4,0x2
    7b7a:	975e                	add	a4,a4,s7
    7b7c:	4318                	lw	a4,0(a4)
    7b7e:	4785                	li	a5,1
    7b80:	00d797b3          	sll	a5,a5,a3
    7b84:	8ff9                	and	a5,a5,a4
    7b86:	4d05                	li	s10,1
    7b88:	c781                	beqz	a5,7b90 <__gethex+0x244>
    7b8a:	08dd4263          	blt	s10,a3,7c0e <__gethex+0x2c2>
    7b8e:	4d09                	li	s10,2
    7b90:	85ca                	mv	a1,s2
    7b92:	8522                	mv	a0,s0
    7b94:	ccdff0ef          	jal	7860 <rshift>
    7b98:	94ca                	add	s1,s1,s2
    7b9a:	0089a783          	lw	a5,8(s3)
    7b9e:	0a97d063          	bge	a5,s1,7c3e <__gethex+0x2f2>
    7ba2:	4512                	lw	a0,4(sp)
    7ba4:	85a2                	mv	a1,s0
    7ba6:	0a300913          	li	s2,163
    7baa:	25b1                	jal	81f6 <_Bfree>
    7bac:	000c2023          	sw	zero,0(s8)
    7bb0:	b705                	j	7ad0 <__gethex+0x184>
    7bb2:	fffc8793          	add	a5,s9,-1
    7bb6:	c63e                	sw	a5,12(sp)
    7bb8:	fffcc603          	lbu	a2,-1(s9)
    7bbc:	47d2                	lw	a5,20(sp)
    7bbe:	02f60763          	beq	a2,a5,7bec <__gethex+0x2a0>
    7bc2:	02000793          	li	a5,32
    7bc6:	00fd1763          	bne	s10,a5,7bd4 <__gethex+0x288>
    7bca:	015da023          	sw	s5,0(s11)
    7bce:	4d01                	li	s10,0
    7bd0:	0d91                	add	s11,s11,4
    7bd2:	4a81                	li	s5,0
    7bd4:	fffcc503          	lbu	a0,-1(s9)
    7bd8:	d33ff0ef          	jal	790a <__hexdig_fun>
    7bdc:	893d                	and	a0,a0,15
    7bde:	01a51533          	sll	a0,a0,s10
    7be2:	48b2                	lw	a7,12(sp)
    7be4:	00aaeab3          	or	s5,s5,a0
    7be8:	0d11                	add	s10,s10,4
    7bea:	a005                	j	7c0a <__gethex+0x2be>
    7bec:	4762                	lw	a4,24(sp)
    7bee:	fffc8793          	add	a5,s9,-1
    7bf2:	00e788b3          	add	a7,a5,a4
    7bf6:	fd28e6e3          	bltu	a7,s2,7bc2 <__gethex+0x276>
    7bfa:	45a2                	lw	a1,8(sp)
    7bfc:	8546                	mv	a0,a7
    7bfe:	8652                	mv	a2,s4
    7c00:	ce46                	sw	a7,28(sp)
    7c02:	772010ef          	jal	9374 <strncmp>
    7c06:	48f2                	lw	a7,28(sp)
    7c08:	fd4d                	bnez	a0,7bc2 <__gethex+0x276>
    7c0a:	8cc6                	mv	s9,a7
    7c0c:	b725                	j	7b34 <__gethex+0x1e8>
    7c0e:	ffe90593          	add	a1,s2,-2
    7c12:	8522                	mv	a0,s0
    7c14:	00c010ef          	jal	8c20 <__any_on>
    7c18:	d93d                	beqz	a0,7b8e <__gethex+0x242>
    7c1a:	4d0d                	li	s10,3
    7c1c:	bf95                	j	7b90 <__gethex+0x244>
    7c1e:	4d01                	li	s10,0
    7c20:	f7495de3          	bge	s2,s4,7b9a <__gethex+0x24e>
    7c24:	4512                	lw	a0,4(sp)
    7c26:	412a0933          	sub	s2,s4,s2
    7c2a:	85a2                	mv	a1,s0
    7c2c:	864a                	mv	a2,s2
    7c2e:	2cd000ef          	jal	86fa <__lshift>
    7c32:	842a                	mv	s0,a0
    7c34:	412484b3          	sub	s1,s1,s2
    7c38:	01450b93          	add	s7,a0,20
    7c3c:	bfb9                	j	7b9a <__gethex+0x24e>
    7c3e:	0049a783          	lw	a5,4(s3)
    7c42:	0ef4d363          	bge	s1,a5,7d28 <__gethex+0x3dc>
    7c46:	409784b3          	sub	s1,a5,s1
    7c4a:	0744c263          	blt	s1,s4,7cae <__gethex+0x362>
    7c4e:	00c9a783          	lw	a5,12(s3)
    7c52:	4709                	li	a4,2
    7c54:	04e78763          	beq	a5,a4,7ca2 <__gethex+0x356>
    7c58:	470d                	li	a4,3
    7c5a:	04e78763          	beq	a5,a4,7ca8 <__gethex+0x35c>
    7c5e:	4705                	li	a4,1
    7c60:	02e79963          	bne	a5,a4,7c92 <__gethex+0x346>
    7c64:	029a1763          	bne	s4,s1,7c92 <__gethex+0x346>
    7c68:	00fa1f63          	bne	s4,a5,7c86 <__gethex+0x33a>
    7c6c:	0049a783          	lw	a5,4(s3)
    7c70:	4742                	lw	a4,16(sp)
    7c72:	06200913          	li	s2,98
    7c76:	c31c                	sw	a5,0(a4)
    7c78:	4785                	li	a5,1
    7c7a:	c81c                	sw	a5,16(s0)
    7c7c:	00fba023          	sw	a5,0(s7)
    7c80:	008c2023          	sw	s0,0(s8)
    7c84:	b5b1                	j	7ad0 <__gethex+0x184>
    7c86:	fffa0593          	add	a1,s4,-1
    7c8a:	8522                	mv	a0,s0
    7c8c:	795000ef          	jal	8c20 <__any_on>
    7c90:	fd71                	bnez	a0,7c6c <__gethex+0x320>
    7c92:	4512                	lw	a0,4(sp)
    7c94:	85a2                	mv	a1,s0
    7c96:	05000913          	li	s2,80
    7c9a:	2bb1                	jal	81f6 <_Bfree>
    7c9c:	000c2023          	sw	zero,0(s8)
    7ca0:	bd05                	j	7ad0 <__gethex+0x184>
    7ca2:	fe0b18e3          	bnez	s6,7c92 <__gethex+0x346>
    7ca6:	b7d9                	j	7c6c <__gethex+0x320>
    7ca8:	fc0b12e3          	bnez	s6,7c6c <__gethex+0x320>
    7cac:	b7dd                	j	7c92 <__gethex+0x346>
    7cae:	fff48913          	add	s2,s1,-1
    7cb2:	060d1963          	bnez	s10,7d24 <__gethex+0x3d8>
    7cb6:	00090763          	beqz	s2,7cc4 <__gethex+0x378>
    7cba:	85ca                	mv	a1,s2
    7cbc:	8522                	mv	a0,s0
    7cbe:	763000ef          	jal	8c20 <__any_on>
    7cc2:	8d2a                	mv	s10,a0
    7cc4:	40595713          	sra	a4,s2,0x5
    7cc8:	070a                	sll	a4,a4,0x2
    7cca:	975e                	add	a4,a4,s7
    7ccc:	4318                	lw	a4,0(a4)
    7cce:	4785                	li	a5,1
    7cd0:	012797b3          	sll	a5,a5,s2
    7cd4:	8ff9                	and	a5,a5,a4
    7cd6:	c399                	beqz	a5,7cdc <__gethex+0x390>
    7cd8:	002d6d13          	or	s10,s10,2
    7cdc:	85a6                	mv	a1,s1
    7cde:	8522                	mv	a0,s0
    7ce0:	409a0a33          	sub	s4,s4,s1
    7ce4:	b7dff0ef          	jal	7860 <rshift>
    7ce8:	0049a483          	lw	s1,4(s3)
    7cec:	4909                	li	s2,2
    7cee:	080d0863          	beqz	s10,7d7e <__gethex+0x432>
    7cf2:	00c9a783          	lw	a5,12(s3)
    7cf6:	4709                	li	a4,2
    7cf8:	02e78a63          	beq	a5,a4,7d2c <__gethex+0x3e0>
    7cfc:	470d                	li	a4,3
    7cfe:	02e78a63          	beq	a5,a4,7d32 <__gethex+0x3e6>
    7d02:	4705                	li	a4,1
    7d04:	00e79d63          	bne	a5,a4,7d1e <__gethex+0x3d2>
    7d08:	002d7793          	and	a5,s10,2
    7d0c:	cb89                	beqz	a5,7d1e <__gethex+0x3d2>
    7d0e:	000ba783          	lw	a5,0(s7)
    7d12:	00fd6d33          	or	s10,s10,a5
    7d16:	001d7d13          	and	s10,s10,1
    7d1a:	000d1e63          	bnez	s10,7d36 <__gethex+0x3ea>
    7d1e:	01096913          	or	s2,s2,16
    7d22:	a8b1                	j	7d7e <__gethex+0x432>
    7d24:	4d05                	li	s10,1
    7d26:	bf79                	j	7cc4 <__gethex+0x378>
    7d28:	4905                	li	s2,1
    7d2a:	b7d1                	j	7cee <__gethex+0x3a2>
    7d2c:	4785                	li	a5,1
    7d2e:	41678b33          	sub	s6,a5,s6
    7d32:	fe0b06e3          	beqz	s6,7d1e <__gethex+0x3d2>
    7d36:	01042d03          	lw	s10,16(s0)
    7d3a:	01440793          	add	a5,s0,20
    7d3e:	567d                	li	a2,-1
    7d40:	002d1b13          	sll	s6,s10,0x2
    7d44:	016786b3          	add	a3,a5,s6
    7d48:	4398                	lw	a4,0(a5)
    7d4a:	02c70f63          	beq	a4,a2,7d88 <__gethex+0x43c>
    7d4e:	0705                	add	a4,a4,1
    7d50:	c398                	sw	a4,0(a5)
    7d52:	4709                	li	a4,2
    7d54:	01440793          	add	a5,s0,20
    7d58:	08e91363          	bne	s2,a4,7dde <__gethex+0x492>
    7d5c:	0009a703          	lw	a4,0(s3)
    7d60:	177d                	add	a4,a4,-1
    7d62:	01471c63          	bne	a4,s4,7d7a <__gethex+0x42e>
    7d66:	405a5713          	sra	a4,s4,0x5
    7d6a:	070a                	sll	a4,a4,0x2
    7d6c:	97ba                	add	a5,a5,a4
    7d6e:	439c                	lw	a5,0(a5)
    7d70:	4705                	li	a4,1
    7d72:	01471733          	sll	a4,a4,s4
    7d76:	8ff9                	and	a5,a5,a4
    7d78:	efbd                	bnez	a5,7df6 <__gethex+0x4aa>
    7d7a:	02096913          	or	s2,s2,32
    7d7e:	47c2                	lw	a5,16(sp)
    7d80:	008c2023          	sw	s0,0(s8)
    7d84:	c384                	sw	s1,0(a5)
    7d86:	b3a9                	j	7ad0 <__gethex+0x184>
    7d88:	0007a023          	sw	zero,0(a5)
    7d8c:	0791                	add	a5,a5,4
    7d8e:	fad7ede3          	bltu	a5,a3,7d48 <__gethex+0x3fc>
    7d92:	441c                	lw	a5,8(s0)
    7d94:	02fd4b63          	blt	s10,a5,7dca <__gethex+0x47e>
    7d98:	404c                	lw	a1,4(s0)
    7d9a:	4512                	lw	a0,4(sp)
    7d9c:	0585                	add	a1,a1,1
    7d9e:	267d                	jal	814c <_Balloc>
    7da0:	8baa                	mv	s7,a0
    7da2:	e901                	bnez	a0,7db2 <__gethex+0x466>
    7da4:	66a9                	lui	a3,0xa
    7da6:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    7daa:	4601                	li	a2,0
    7dac:	08400593          	li	a1,132
    7db0:	b38d                	j	7b12 <__gethex+0x1c6>
    7db2:	4810                	lw	a2,16(s0)
    7db4:	00c40593          	add	a1,s0,12
    7db8:	0531                	add	a0,a0,12
    7dba:	0609                	add	a2,a2,2
    7dbc:	060a                	sll	a2,a2,0x2
    7dbe:	c56fa0ef          	jal	2214 <memcpy>
    7dc2:	4512                	lw	a0,4(sp)
    7dc4:	85a2                	mv	a1,s0
    7dc6:	845e                	mv	s0,s7
    7dc8:	213d                	jal	81f6 <_Bfree>
    7dca:	481c                	lw	a5,16(s0)
    7dcc:	00178713          	add	a4,a5,1
    7dd0:	0791                	add	a5,a5,4
    7dd2:	078a                	sll	a5,a5,0x2
    7dd4:	c818                	sw	a4,16(s0)
    7dd6:	97a2                	add	a5,a5,s0
    7dd8:	4705                	li	a4,1
    7dda:	c3d8                	sw	a4,4(a5)
    7ddc:	bf9d                	j	7d52 <__gethex+0x406>
    7dde:	4818                	lw	a4,16(s0)
    7de0:	00ed5d63          	bge	s10,a4,7dfa <__gethex+0x4ae>
    7de4:	4585                	li	a1,1
    7de6:	8522                	mv	a0,s0
    7de8:	a79ff0ef          	jal	7860 <rshift>
    7dec:	0089a783          	lw	a5,8(s3)
    7df0:	0485                	add	s1,s1,1
    7df2:	da97c8e3          	blt	a5,s1,7ba2 <__gethex+0x256>
    7df6:	4905                	li	s2,1
    7df8:	b749                	j	7d7a <__gethex+0x42e>
    7dfa:	01fa7a13          	and	s4,s4,31
    7dfe:	fe0a0ce3          	beqz	s4,7df6 <__gethex+0x4aa>
    7e02:	97da                	add	a5,a5,s6
    7e04:	ffc7a503          	lw	a0,-4(a5)
    7e08:	23c9                	jal	83ca <__hi0bits>
    7e0a:	02000793          	li	a5,32
    7e0e:	414787b3          	sub	a5,a5,s4
    7e12:	fcf549e3          	blt	a0,a5,7de4 <__gethex+0x498>
    7e16:	b7c5                	j	7df6 <__gethex+0x4aa>

00007e18 <L_shift>:
    7e18:	47a1                	li	a5,8
    7e1a:	40c78633          	sub	a2,a5,a2
    7e1e:	060a                	sll	a2,a2,0x2
    7e20:	02000693          	li	a3,32
    7e24:	8e91                	sub	a3,a3,a2
    7e26:	415c                	lw	a5,4(a0)
    7e28:	4118                	lw	a4,0(a0)
    7e2a:	00d79833          	sll	a6,a5,a3
    7e2e:	01076733          	or	a4,a4,a6
    7e32:	00c7d7b3          	srl	a5,a5,a2
    7e36:	c118                	sw	a4,0(a0)
    7e38:	c15c                	sw	a5,4(a0)
    7e3a:	0511                	add	a0,a0,4
    7e3c:	feb565e3          	bltu	a0,a1,7e26 <L_shift+0xe>
    7e40:	8082                	ret

00007e42 <__match>:
    7e42:	411c                	lw	a5,0(a0)
    7e44:	4865                	li	a6,25
    7e46:	0005c603          	lbu	a2,0(a1)
    7e4a:	0585                	add	a1,a1,1
    7e4c:	0785                	add	a5,a5,1
    7e4e:	e601                	bnez	a2,7e56 <__match+0x14>
    7e50:	c11c                	sw	a5,0(a0)
    7e52:	4505                	li	a0,1
    7e54:	8082                	ret
    7e56:	0007c703          	lbu	a4,0(a5)
    7e5a:	fbf70693          	add	a3,a4,-65
    7e5e:	0ff6f693          	zext.b	a3,a3
    7e62:	00d86463          	bltu	a6,a3,7e6a <__match+0x28>
    7e66:	02070713          	add	a4,a4,32
    7e6a:	fcc70ee3          	beq	a4,a2,7e46 <__match+0x4>
    7e6e:	4501                	li	a0,0
    7e70:	8082                	ret

00007e72 <__hexnan>:
    7e72:	715d                	add	sp,sp,-80
    7e74:	dc52                	sw	s4,56(sp)
    7e76:	0005aa03          	lw	s4,0(a1)
    7e7a:	c2a6                	sw	s1,68(sp)
    7e7c:	de4e                	sw	s3,60(sp)
    7e7e:	405a5493          	sra	s1,s4,0x5
    7e82:	da56                	sw	s5,52(sp)
    7e84:	048a                	sll	s1,s1,0x2
    7e86:	c686                	sw	ra,76(sp)
    7e88:	c4a2                	sw	s0,72(sp)
    7e8a:	c0ca                	sw	s2,64(sp)
    7e8c:	d85a                	sw	s6,48(sp)
    7e8e:	d65e                	sw	s7,44(sp)
    7e90:	d462                	sw	s8,40(sp)
    7e92:	d266                	sw	s9,36(sp)
    7e94:	d06a                	sw	s10,32(sp)
    7e96:	ce6e                	sw	s11,28(sp)
    7e98:	01fa7a13          	and	s4,s4,31
    7e9c:	8aaa                	mv	s5,a0
    7e9e:	89b2                	mv	s3,a2
    7ea0:	94b2                	add	s1,s1,a2
    7ea2:	000a0363          	beqz	s4,7ea8 <__hexnan+0x36>
    7ea6:	0491                	add	s1,s1,4
    7ea8:	000aa783          	lw	a5,0(s5)
    7eac:	ffc48913          	add	s2,s1,-4
    7eb0:	fe04ae23          	sw	zero,-4(s1)
    7eb4:	8dca                	mv	s11,s2
    7eb6:	844a                	mv	s0,s2
    7eb8:	4601                	li	a2,0
    7eba:	4b01                	li	s6,0
    7ebc:	4b81                	li	s7,0
    7ebe:	4c21                	li	s8,8
    7ec0:	02000c93          	li	s9,32
    7ec4:	4d1d                	li	s10,7
    7ec6:	0017c683          	lbu	a3,1(a5)
    7eca:	00178713          	add	a4,a5,1
    7ece:	c03a                	sw	a4,0(sp)
    7ed0:	cab1                	beqz	a3,7f24 <__hexnan+0xb2>
    7ed2:	8536                	mv	a0,a3
    7ed4:	c632                	sw	a2,12(sp)
    7ed6:	c43e                	sw	a5,8(sp)
    7ed8:	c236                	sw	a3,4(sp)
    7eda:	a31ff0ef          	jal	790a <__hexdig_fun>
    7ede:	4632                	lw	a2,12(sp)
    7ee0:	e161                	bnez	a0,7fa0 <__hexnan+0x12e>
    7ee2:	4692                	lw	a3,4(sp)
    7ee4:	47a2                	lw	a5,8(sp)
    7ee6:	02dce863          	bltu	s9,a3,7f16 <__hexnan+0xa4>
    7eea:	037b5463          	bge	s6,s7,7f12 <__hexnan+0xa0>
    7eee:	01b47863          	bgeu	s0,s11,7efe <__hexnan+0x8c>
    7ef2:	00cd4663          	blt	s10,a2,7efe <__hexnan+0x8c>
    7ef6:	85ee                	mv	a1,s11
    7ef8:	8522                	mv	a0,s0
    7efa:	f1fff0ef          	jal	7e18 <L_shift>
    7efe:	4621                	li	a2,8
    7f00:	0089f963          	bgeu	s3,s0,7f12 <__hexnan+0xa0>
    7f04:	ffc40d93          	add	s11,s0,-4
    7f08:	fe042e23          	sw	zero,-4(s0)
    7f0c:	8b5e                	mv	s6,s7
    7f0e:	846e                	mv	s0,s11
    7f10:	4601                	li	a2,0
    7f12:	4782                	lw	a5,0(sp)
    7f14:	bf4d                	j	7ec6 <__hexnan+0x54>
    7f16:	02900593          	li	a1,41
    7f1a:	0cb69463          	bne	a3,a1,7fe2 <__hexnan+0x170>
    7f1e:	0789                	add	a5,a5,2
    7f20:	00faa023          	sw	a5,0(s5)
    7f24:	0a0b8f63          	beqz	s7,7fe2 <__hexnan+0x170>
    7f28:	01b47963          	bgeu	s0,s11,7f3a <__hexnan+0xc8>
    7f2c:	479d                	li	a5,7
    7f2e:	00c7c663          	blt	a5,a2,7f3a <__hexnan+0xc8>
    7f32:	85ee                	mv	a1,s11
    7f34:	8522                	mv	a0,s0
    7f36:	ee3ff0ef          	jal	7e18 <L_shift>
    7f3a:	0889f363          	bgeu	s3,s0,7fc0 <__hexnan+0x14e>
    7f3e:	874e                	mv	a4,s3
    7f40:	87a2                	mv	a5,s0
    7f42:	4394                	lw	a3,0(a5)
    7f44:	0791                	add	a5,a5,4
    7f46:	c314                	sw	a3,0(a4)
    7f48:	0711                	add	a4,a4,4
    7f4a:	fef97ce3          	bgeu	s2,a5,7f42 <__hexnan+0xd0>
    7f4e:	00140713          	add	a4,s0,1
    7f52:	14f5                	add	s1,s1,-3
    7f54:	4791                	li	a5,4
    7f56:	00e4e763          	bltu	s1,a4,7f64 <__hexnan+0xf2>
    7f5a:	40890433          	sub	s0,s2,s0
    7f5e:	9871                	and	s0,s0,-4
    7f60:	00440793          	add	a5,s0,4
    7f64:	97ce                	add	a5,a5,s3
    7f66:	0007a023          	sw	zero,0(a5)
    7f6a:	0791                	add	a5,a5,4
    7f6c:	fef97de3          	bgeu	s2,a5,7f66 <__hexnan+0xf4>
    7f70:	00092783          	lw	a5,0(s2)
    7f74:	e791                	bnez	a5,7f80 <__hexnan+0x10e>
    7f76:	07391463          	bne	s2,s3,7fde <__hexnan+0x16c>
    7f7a:	4785                	li	a5,1
    7f7c:	00f92023          	sw	a5,0(s2)
    7f80:	4515                	li	a0,5
    7f82:	40b6                	lw	ra,76(sp)
    7f84:	4426                	lw	s0,72(sp)
    7f86:	4496                	lw	s1,68(sp)
    7f88:	4906                	lw	s2,64(sp)
    7f8a:	59f2                	lw	s3,60(sp)
    7f8c:	5a62                	lw	s4,56(sp)
    7f8e:	5ad2                	lw	s5,52(sp)
    7f90:	5b42                	lw	s6,48(sp)
    7f92:	5bb2                	lw	s7,44(sp)
    7f94:	5c22                	lw	s8,40(sp)
    7f96:	5c92                	lw	s9,36(sp)
    7f98:	5d02                	lw	s10,32(sp)
    7f9a:	4df2                	lw	s11,28(sp)
    7f9c:	6161                	add	sp,sp,80
    7f9e:	8082                	ret
    7fa0:	0605                	add	a2,a2,1
    7fa2:	0b85                	add	s7,s7,1
    7fa4:	00cc5863          	bge	s8,a2,7fb4 <__hexnan+0x142>
    7fa8:	f689f5e3          	bgeu	s3,s0,7f12 <__hexnan+0xa0>
    7fac:	fe042e23          	sw	zero,-4(s0)
    7fb0:	4605                	li	a2,1
    7fb2:	1471                	add	s0,s0,-4
    7fb4:	401c                	lw	a5,0(s0)
    7fb6:	893d                	and	a0,a0,15
    7fb8:	0792                	sll	a5,a5,0x4
    7fba:	8fc9                	or	a5,a5,a0
    7fbc:	c01c                	sw	a5,0(s0)
    7fbe:	bf91                	j	7f12 <__hexnan+0xa0>
    7fc0:	fa0a08e3          	beqz	s4,7f70 <__hexnan+0xfe>
    7fc4:	02000793          	li	a5,32
    7fc8:	414787b3          	sub	a5,a5,s4
    7fcc:	577d                	li	a4,-1
    7fce:	00f75733          	srl	a4,a4,a5
    7fd2:	ffc4a783          	lw	a5,-4(s1)
    7fd6:	8ff9                	and	a5,a5,a4
    7fd8:	fef4ae23          	sw	a5,-4(s1)
    7fdc:	bf51                	j	7f70 <__hexnan+0xfe>
    7fde:	1971                	add	s2,s2,-4
    7fe0:	bf41                	j	7f70 <__hexnan+0xfe>
    7fe2:	4511                	li	a0,4
    7fe4:	bf79                	j	7f82 <__hexnan+0x110>

00007fe6 <_localeconv_r>:
    7fe6:	95018513          	add	a0,gp,-1712 # 1150150 <__global_locale+0xf0>
    7fea:	8082                	ret

00007fec <__swhatbuf_r>:
    7fec:	7159                	add	sp,sp,-112
    7fee:	d4a2                	sw	s0,104(sp)
    7ff0:	842e                	mv	s0,a1
    7ff2:	00e59583          	lh	a1,14(a1)
    7ff6:	d2a6                	sw	s1,100(sp)
    7ff8:	d0ca                	sw	s2,96(sp)
    7ffa:	d686                	sw	ra,108(sp)
    7ffc:	84b2                	mv	s1,a2
    7ffe:	8936                	mv	s2,a3
    8000:	0205d363          	bgez	a1,8026 <__swhatbuf_r+0x3a>
    8004:	00c45783          	lhu	a5,12(s0)
    8008:	0807f793          	and	a5,a5,128
    800c:	eb95                	bnez	a5,8040 <__swhatbuf_r+0x54>
    800e:	40000713          	li	a4,1024
    8012:	50b6                	lw	ra,108(sp)
    8014:	5426                	lw	s0,104(sp)
    8016:	00f92023          	sw	a5,0(s2)
    801a:	c098                	sw	a4,0(s1)
    801c:	5906                	lw	s2,96(sp)
    801e:	5496                	lw	s1,100(sp)
    8020:	4501                	li	a0,0
    8022:	6165                	add	sp,sp,112
    8024:	8082                	ret
    8026:	0030                	add	a2,sp,8
    8028:	3f2010ef          	jal	941a <_fstat_r>
    802c:	fc054ce3          	bltz	a0,8004 <__swhatbuf_r+0x18>
    8030:	4732                	lw	a4,12(sp)
    8032:	67bd                	lui	a5,0xf
    8034:	8ff9                	and	a5,a5,a4
    8036:	7779                	lui	a4,0xffffe
    8038:	97ba                	add	a5,a5,a4
    803a:	0017b793          	seqz	a5,a5
    803e:	bfc1                	j	800e <__swhatbuf_r+0x22>
    8040:	4781                	li	a5,0
    8042:	04000713          	li	a4,64
    8046:	b7f1                	j	8012 <__swhatbuf_r+0x26>

00008048 <__smakebuf_r>:
    8048:	00c5d783          	lhu	a5,12(a1)
    804c:	7179                	add	sp,sp,-48
    804e:	d422                	sw	s0,40(sp)
    8050:	d606                	sw	ra,44(sp)
    8052:	d226                	sw	s1,36(sp)
    8054:	d04a                	sw	s2,32(sp)
    8056:	ce4e                	sw	s3,28(sp)
    8058:	8b89                	and	a5,a5,2
    805a:	842e                	mv	s0,a1
    805c:	cf91                	beqz	a5,8078 <__smakebuf_r+0x30>
    805e:	04740793          	add	a5,s0,71
    8062:	c01c                	sw	a5,0(s0)
    8064:	c81c                	sw	a5,16(s0)
    8066:	4785                	li	a5,1
    8068:	c85c                	sw	a5,20(s0)
    806a:	50b2                	lw	ra,44(sp)
    806c:	5422                	lw	s0,40(sp)
    806e:	5492                	lw	s1,36(sp)
    8070:	5902                	lw	s2,32(sp)
    8072:	49f2                	lw	s3,28(sp)
    8074:	6145                	add	sp,sp,48
    8076:	8082                	ret
    8078:	0074                	add	a3,sp,12
    807a:	0030                	add	a2,sp,8
    807c:	84aa                	mv	s1,a0
    807e:	f6fff0ef          	jal	7fec <__swhatbuf_r>
    8082:	49a2                	lw	s3,8(sp)
    8084:	892a                	mv	s2,a0
    8086:	8526                	mv	a0,s1
    8088:	85ce                	mv	a1,s3
    808a:	4b3000ef          	jal	8d3c <_malloc_r>
    808e:	ed01                	bnez	a0,80a6 <__smakebuf_r+0x5e>
    8090:	00c41783          	lh	a5,12(s0)
    8094:	2007f713          	and	a4,a5,512
    8098:	fb69                	bnez	a4,806a <__smakebuf_r+0x22>
    809a:	9bf1                	and	a5,a5,-4
    809c:	0027e793          	or	a5,a5,2
    80a0:	00f41623          	sh	a5,12(s0)
    80a4:	bf6d                	j	805e <__smakebuf_r+0x16>
    80a6:	679d                	lui	a5,0x7
    80a8:	69c78793          	add	a5,a5,1692 # 769c <_cleanup_r>
    80ac:	d49c                	sw	a5,40(s1)
    80ae:	00c45783          	lhu	a5,12(s0)
    80b2:	c008                	sw	a0,0(s0)
    80b4:	c808                	sw	a0,16(s0)
    80b6:	0807e793          	or	a5,a5,128
    80ba:	00f41623          	sh	a5,12(s0)
    80be:	47b2                	lw	a5,12(sp)
    80c0:	01342a23          	sw	s3,20(s0)
    80c4:	cf91                	beqz	a5,80e0 <__smakebuf_r+0x98>
    80c6:	00e41583          	lh	a1,14(s0)
    80ca:	8526                	mv	a0,s1
    80cc:	37c010ef          	jal	9448 <_isatty_r>
    80d0:	c901                	beqz	a0,80e0 <__smakebuf_r+0x98>
    80d2:	00c45783          	lhu	a5,12(s0)
    80d6:	9bf1                	and	a5,a5,-4
    80d8:	0017e793          	or	a5,a5,1
    80dc:	00f41623          	sh	a5,12(s0)
    80e0:	00c45783          	lhu	a5,12(s0)
    80e4:	0127e533          	or	a0,a5,s2
    80e8:	00a41623          	sh	a0,12(s0)
    80ec:	bfbd                	j	806a <__smakebuf_r+0x22>

000080ee <malloc>:
    80ee:	85aa                	mv	a1,a0
    80f0:	9cc1a503          	lw	a0,-1588(gp) # 11501cc <_impure_ptr>
    80f4:	4490006f          	j	8d3c <_malloc_r>

000080f8 <__ascii_mbtowc>:
    80f8:	e185                	bnez	a1,8118 <__ascii_mbtowc+0x20>
    80fa:	1141                	add	sp,sp,-16
    80fc:	006c                	add	a1,sp,12
    80fe:	4501                	li	a0,0
    8100:	ca11                	beqz	a2,8114 <__ascii_mbtowc+0x1c>
    8102:	5579                	li	a0,-2
    8104:	ca81                	beqz	a3,8114 <__ascii_mbtowc+0x1c>
    8106:	00064783          	lbu	a5,0(a2)
    810a:	c19c                	sw	a5,0(a1)
    810c:	00064503          	lbu	a0,0(a2)
    8110:	00a03533          	snez	a0,a0
    8114:	0141                	add	sp,sp,16
    8116:	8082                	ret
    8118:	4501                	li	a0,0
    811a:	ca19                	beqz	a2,8130 <__ascii_mbtowc+0x38>
    811c:	5579                	li	a0,-2
    811e:	ca89                	beqz	a3,8130 <__ascii_mbtowc+0x38>
    8120:	00064783          	lbu	a5,0(a2)
    8124:	c19c                	sw	a5,0(a1)
    8126:	00064503          	lbu	a0,0(a2)
    812a:	00a03533          	snez	a0,a0
    812e:	8082                	ret
    8130:	8082                	ret

00008132 <memchr>:
    8132:	0ff5f593          	zext.b	a1,a1
    8136:	962a                	add	a2,a2,a0
    8138:	00c51463          	bne	a0,a2,8140 <memchr+0xe>
    813c:	4501                	li	a0,0
    813e:	8082                	ret
    8140:	00054783          	lbu	a5,0(a0)
    8144:	feb78de3          	beq	a5,a1,813e <memchr+0xc>
    8148:	0505                	add	a0,a0,1
    814a:	b7fd                	j	8138 <memchr+0x6>

0000814c <_Balloc>:
    814c:	515c                	lw	a5,36(a0)
    814e:	1141                	add	sp,sp,-16
    8150:	c422                	sw	s0,8(sp)
    8152:	c226                	sw	s1,4(sp)
    8154:	c606                	sw	ra,12(sp)
    8156:	c04a                	sw	s2,0(sp)
    8158:	842a                	mv	s0,a0
    815a:	84ae                	mv	s1,a1
    815c:	eb8d                	bnez	a5,818e <_Balloc+0x42>
    815e:	4541                	li	a0,16
    8160:	f8fff0ef          	jal	80ee <malloc>
    8164:	d048                	sw	a0,36(s0)
    8166:	ed01                	bnez	a0,817e <_Balloc+0x32>
    8168:	66a9                	lui	a3,0xa
    816a:	6529                	lui	a0,0xa
    816c:	dfc68693          	add	a3,a3,-516 # 9dfc <s_wdgs+0x1b0>
    8170:	4601                	li	a2,0
    8172:	06600593          	li	a1,102
    8176:	ed850513          	add	a0,a0,-296 # 9ed8 <s_wdgs+0x28c>
    817a:	c7afc0ef          	jal	45f4 <__assert_func>
    817e:	00052223          	sw	zero,4(a0)
    8182:	00052423          	sw	zero,8(a0)
    8186:	00052023          	sw	zero,0(a0)
    818a:	00052623          	sw	zero,12(a0)
    818e:	02442903          	lw	s2,36(s0)
    8192:	00c92783          	lw	a5,12(s2)
    8196:	c79d                	beqz	a5,81c4 <_Balloc+0x78>
    8198:	505c                	lw	a5,36(s0)
    819a:	00249713          	sll	a4,s1,0x2
    819e:	47dc                	lw	a5,12(a5)
    81a0:	97ba                	add	a5,a5,a4
    81a2:	4388                	lw	a0,0(a5)
    81a4:	e131                	bnez	a0,81e8 <_Balloc+0x9c>
    81a6:	4905                	li	s2,1
    81a8:	00991933          	sll	s2,s2,s1
    81ac:	00590613          	add	a2,s2,5
    81b0:	060a                	sll	a2,a2,0x2
    81b2:	4585                	li	a1,1
    81b4:	8522                	mv	a0,s0
    81b6:	2b1000ef          	jal	8c66 <_calloc_r>
    81ba:	c105                	beqz	a0,81da <_Balloc+0x8e>
    81bc:	c144                	sw	s1,4(a0)
    81be:	01252423          	sw	s2,8(a0)
    81c2:	a02d                	j	81ec <_Balloc+0xa0>
    81c4:	02100613          	li	a2,33
    81c8:	4591                	li	a1,4
    81ca:	8522                	mv	a0,s0
    81cc:	29b000ef          	jal	8c66 <_calloc_r>
    81d0:	505c                	lw	a5,36(s0)
    81d2:	00a92623          	sw	a0,12(s2)
    81d6:	47dc                	lw	a5,12(a5)
    81d8:	f3e1                	bnez	a5,8198 <_Balloc+0x4c>
    81da:	4501                	li	a0,0
    81dc:	40b2                	lw	ra,12(sp)
    81de:	4422                	lw	s0,8(sp)
    81e0:	4492                	lw	s1,4(sp)
    81e2:	4902                	lw	s2,0(sp)
    81e4:	0141                	add	sp,sp,16
    81e6:	8082                	ret
    81e8:	4118                	lw	a4,0(a0)
    81ea:	c398                	sw	a4,0(a5)
    81ec:	00052823          	sw	zero,16(a0)
    81f0:	00052623          	sw	zero,12(a0)
    81f4:	b7e5                	j	81dc <_Balloc+0x90>

000081f6 <_Bfree>:
    81f6:	515c                	lw	a5,36(a0)
    81f8:	1141                	add	sp,sp,-16
    81fa:	c422                	sw	s0,8(sp)
    81fc:	c226                	sw	s1,4(sp)
    81fe:	c606                	sw	ra,12(sp)
    8200:	84aa                	mv	s1,a0
    8202:	842e                	mv	s0,a1
    8204:	eb8d                	bnez	a5,8236 <_Bfree+0x40>
    8206:	4541                	li	a0,16
    8208:	ee7ff0ef          	jal	80ee <malloc>
    820c:	d0c8                	sw	a0,36(s1)
    820e:	ed01                	bnez	a0,8226 <_Bfree+0x30>
    8210:	66a9                	lui	a3,0xa
    8212:	6529                	lui	a0,0xa
    8214:	dfc68693          	add	a3,a3,-516 # 9dfc <s_wdgs+0x1b0>
    8218:	4601                	li	a2,0
    821a:	08a00593          	li	a1,138
    821e:	ed850513          	add	a0,a0,-296 # 9ed8 <s_wdgs+0x28c>
    8222:	bd2fc0ef          	jal	45f4 <__assert_func>
    8226:	00052223          	sw	zero,4(a0)
    822a:	00052423          	sw	zero,8(a0)
    822e:	00052023          	sw	zero,0(a0)
    8232:	00052623          	sw	zero,12(a0)
    8236:	c809                	beqz	s0,8248 <_Bfree+0x52>
    8238:	50dc                	lw	a5,36(s1)
    823a:	4058                	lw	a4,4(s0)
    823c:	47dc                	lw	a5,12(a5)
    823e:	070a                	sll	a4,a4,0x2
    8240:	97ba                	add	a5,a5,a4
    8242:	4398                	lw	a4,0(a5)
    8244:	c018                	sw	a4,0(s0)
    8246:	c380                	sw	s0,0(a5)
    8248:	40b2                	lw	ra,12(sp)
    824a:	4422                	lw	s0,8(sp)
    824c:	4492                	lw	s1,4(sp)
    824e:	0141                	add	sp,sp,16
    8250:	8082                	ret

00008252 <__multadd>:
    8252:	1101                	add	sp,sp,-32
    8254:	cc22                	sw	s0,24(sp)
    8256:	c84a                	sw	s2,16(sp)
    8258:	c64e                	sw	s3,12(sp)
    825a:	0105a903          	lw	s2,16(a1)
    825e:	842e                	mv	s0,a1
    8260:	89b6                	mv	s3,a3
    8262:	01458693          	add	a3,a1,20
    8266:	65c1                	lui	a1,0x10
    8268:	ca26                	sw	s1,20(sp)
    826a:	ce06                	sw	ra,28(sp)
    826c:	84aa                	mv	s1,a0
    826e:	c452                	sw	s4,8(sp)
    8270:	4501                	li	a0,0
    8272:	15fd                	add	a1,a1,-1 # ffff <__fast_load_addr__+0x5a9f>
    8274:	429c                	lw	a5,0(a3)
    8276:	0505                	add	a0,a0,1
    8278:	00b7f733          	and	a4,a5,a1
    827c:	02c70733          	mul	a4,a4,a2
    8280:	83c1                	srl	a5,a5,0x10
    8282:	02c787b3          	mul	a5,a5,a2
    8286:	974e                	add	a4,a4,s3
    8288:	01075813          	srl	a6,a4,0x10
    828c:	8f6d                	and	a4,a4,a1
    828e:	97c2                	add	a5,a5,a6
    8290:	0107d993          	srl	s3,a5,0x10
    8294:	07c2                	sll	a5,a5,0x10
    8296:	97ba                	add	a5,a5,a4
    8298:	c29c                	sw	a5,0(a3)
    829a:	0691                	add	a3,a3,4
    829c:	fd254ce3          	blt	a0,s2,8274 <__multadd+0x22>
    82a0:	04098d63          	beqz	s3,82fa <__multadd+0xa8>
    82a4:	441c                	lw	a5,8(s0)
    82a6:	04f94163          	blt	s2,a5,82e8 <__multadd+0x96>
    82aa:	404c                	lw	a1,4(s0)
    82ac:	8526                	mv	a0,s1
    82ae:	0585                	add	a1,a1,1
    82b0:	e9dff0ef          	jal	814c <_Balloc>
    82b4:	8a2a                	mv	s4,a0
    82b6:	ed01                	bnez	a0,82ce <__multadd+0x7c>
    82b8:	66a9                	lui	a3,0xa
    82ba:	6529                	lui	a0,0xa
    82bc:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    82c0:	4601                	li	a2,0
    82c2:	0b500593          	li	a1,181
    82c6:	ed850513          	add	a0,a0,-296 # 9ed8 <s_wdgs+0x28c>
    82ca:	b2afc0ef          	jal	45f4 <__assert_func>
    82ce:	4810                	lw	a2,16(s0)
    82d0:	00c40593          	add	a1,s0,12
    82d4:	0531                	add	a0,a0,12
    82d6:	0609                	add	a2,a2,2
    82d8:	060a                	sll	a2,a2,0x2
    82da:	f3bf90ef          	jal	2214 <memcpy>
    82de:	85a2                	mv	a1,s0
    82e0:	8526                	mv	a0,s1
    82e2:	f15ff0ef          	jal	81f6 <_Bfree>
    82e6:	8452                	mv	s0,s4
    82e8:	00490793          	add	a5,s2,4
    82ec:	078a                	sll	a5,a5,0x2
    82ee:	97a2                	add	a5,a5,s0
    82f0:	0137a223          	sw	s3,4(a5)
    82f4:	0905                	add	s2,s2,1
    82f6:	01242823          	sw	s2,16(s0)
    82fa:	40f2                	lw	ra,28(sp)
    82fc:	8522                	mv	a0,s0
    82fe:	4462                	lw	s0,24(sp)
    8300:	44d2                	lw	s1,20(sp)
    8302:	4942                	lw	s2,16(sp)
    8304:	49b2                	lw	s3,12(sp)
    8306:	4a22                	lw	s4,8(sp)
    8308:	6105                	add	sp,sp,32
    830a:	8082                	ret

0000830c <__s2b>:
    830c:	1101                	add	sp,sp,-32
    830e:	c452                	sw	s4,8(sp)
    8310:	00868793          	add	a5,a3,8
    8314:	8a3a                	mv	s4,a4
    8316:	4725                	li	a4,9
    8318:	02e7c7b3          	div	a5,a5,a4
    831c:	cc22                	sw	s0,24(sp)
    831e:	ca26                	sw	s1,20(sp)
    8320:	c84a                	sw	s2,16(sp)
    8322:	c64e                	sw	s3,12(sp)
    8324:	842e                	mv	s0,a1
    8326:	ce06                	sw	ra,28(sp)
    8328:	c256                	sw	s5,4(sp)
    832a:	892a                	mv	s2,a0
    832c:	84b2                	mv	s1,a2
    832e:	89b6                	mv	s3,a3
    8330:	4705                	li	a4,1
    8332:	4581                	li	a1,0
    8334:	02f74163          	blt	a4,a5,8356 <__s2b+0x4a>
    8338:	854a                	mv	a0,s2
    833a:	e13ff0ef          	jal	814c <_Balloc>
    833e:	ed19                	bnez	a0,835c <__s2b+0x50>
    8340:	66a9                	lui	a3,0xa
    8342:	6529                	lui	a0,0xa
    8344:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    8348:	4601                	li	a2,0
    834a:	0ce00593          	li	a1,206
    834e:	ed850513          	add	a0,a0,-296 # 9ed8 <s_wdgs+0x28c>
    8352:	aa2fc0ef          	jal	45f4 <__assert_func>
    8356:	0706                	sll	a4,a4,0x1
    8358:	0585                	add	a1,a1,1
    835a:	bfe9                	j	8334 <__s2b+0x28>
    835c:	4785                	li	a5,1
    835e:	c91c                	sw	a5,16(a0)
    8360:	01452a23          	sw	s4,20(a0)
    8364:	47a5                	li	a5,9
    8366:	0497d163          	bge	a5,s1,83a8 <__s2b+0x9c>
    836a:	00940a93          	add	s5,s0,9
    836e:	8a56                	mv	s4,s5
    8370:	9426                	add	s0,s0,s1
    8372:	000a4683          	lbu	a3,0(s4)
    8376:	0a05                	add	s4,s4,1
    8378:	85aa                	mv	a1,a0
    837a:	fd068693          	add	a3,a3,-48
    837e:	4629                	li	a2,10
    8380:	854a                	mv	a0,s2
    8382:	ed1ff0ef          	jal	8252 <__multadd>
    8386:	fe8a16e3          	bne	s4,s0,8372 <__s2b+0x66>
    838a:	ff848413          	add	s0,s1,-8
    838e:	9456                	add	s0,s0,s5
    8390:	8a26                	mv	s4,s1
    8392:	013a4e63          	blt	s4,s3,83ae <__s2b+0xa2>
    8396:	40f2                	lw	ra,28(sp)
    8398:	4462                	lw	s0,24(sp)
    839a:	44d2                	lw	s1,20(sp)
    839c:	4942                	lw	s2,16(sp)
    839e:	49b2                	lw	s3,12(sp)
    83a0:	4a22                	lw	s4,8(sp)
    83a2:	4a92                	lw	s5,4(sp)
    83a4:	6105                	add	sp,sp,32
    83a6:	8082                	ret
    83a8:	0429                	add	s0,s0,10
    83aa:	44a5                	li	s1,9
    83ac:	b7d5                	j	8390 <__s2b+0x84>
    83ae:	409a07b3          	sub	a5,s4,s1
    83b2:	97a2                	add	a5,a5,s0
    83b4:	0007c683          	lbu	a3,0(a5)
    83b8:	85aa                	mv	a1,a0
    83ba:	4629                	li	a2,10
    83bc:	fd068693          	add	a3,a3,-48
    83c0:	854a                	mv	a0,s2
    83c2:	e91ff0ef          	jal	8252 <__multadd>
    83c6:	0a05                	add	s4,s4,1
    83c8:	b7e9                	j	8392 <__s2b+0x86>

000083ca <__hi0bits>:
    83ca:	87aa                	mv	a5,a0
    83cc:	6741                	lui	a4,0x10
    83ce:	4501                	li	a0,0
    83d0:	00e7f463          	bgeu	a5,a4,83d8 <__hi0bits+0xe>
    83d4:	07c2                	sll	a5,a5,0x10
    83d6:	4541                	li	a0,16
    83d8:	01000737          	lui	a4,0x1000
    83dc:	00e7f463          	bgeu	a5,a4,83e4 <__hi0bits+0x1a>
    83e0:	0521                	add	a0,a0,8
    83e2:	07a2                	sll	a5,a5,0x8
    83e4:	10000737          	lui	a4,0x10000
    83e8:	00e7f463          	bgeu	a5,a4,83f0 <__hi0bits+0x26>
    83ec:	0511                	add	a0,a0,4
    83ee:	0792                	sll	a5,a5,0x4
    83f0:	40000737          	lui	a4,0x40000
    83f4:	00e7f463          	bgeu	a5,a4,83fc <__hi0bits+0x32>
    83f8:	0509                	add	a0,a0,2
    83fa:	078a                	sll	a5,a5,0x2
    83fc:	0007c963          	bltz	a5,840e <__hi0bits+0x44>
    8400:	00179713          	sll	a4,a5,0x1
    8404:	0505                	add	a0,a0,1
    8406:	00074463          	bltz	a4,840e <__hi0bits+0x44>
    840a:	02000513          	li	a0,32
    840e:	8082                	ret

00008410 <__lo0bits>:
    8410:	411c                	lw	a5,0(a0)
    8412:	872a                	mv	a4,a0
    8414:	0077f693          	and	a3,a5,7
    8418:	c285                	beqz	a3,8438 <__lo0bits+0x28>
    841a:	0017f693          	and	a3,a5,1
    841e:	4501                	li	a0,0
    8420:	eea1                	bnez	a3,8478 <__lo0bits+0x68>
    8422:	0027f693          	and	a3,a5,2
    8426:	c689                	beqz	a3,8430 <__lo0bits+0x20>
    8428:	8385                	srl	a5,a5,0x1
    842a:	c31c                	sw	a5,0(a4)
    842c:	4505                	li	a0,1
    842e:	8082                	ret
    8430:	8389                	srl	a5,a5,0x2
    8432:	c31c                	sw	a5,0(a4)
    8434:	4509                	li	a0,2
    8436:	8082                	ret
    8438:	01079693          	sll	a3,a5,0x10
    843c:	82c1                	srl	a3,a3,0x10
    843e:	4501                	li	a0,0
    8440:	e299                	bnez	a3,8446 <__lo0bits+0x36>
    8442:	83c1                	srl	a5,a5,0x10
    8444:	4541                	li	a0,16
    8446:	0ff7f693          	zext.b	a3,a5
    844a:	e299                	bnez	a3,8450 <__lo0bits+0x40>
    844c:	0521                	add	a0,a0,8
    844e:	83a1                	srl	a5,a5,0x8
    8450:	00f7f693          	and	a3,a5,15
    8454:	e299                	bnez	a3,845a <__lo0bits+0x4a>
    8456:	0511                	add	a0,a0,4
    8458:	8391                	srl	a5,a5,0x4
    845a:	0037f693          	and	a3,a5,3
    845e:	e299                	bnez	a3,8464 <__lo0bits+0x54>
    8460:	0509                	add	a0,a0,2
    8462:	8389                	srl	a5,a5,0x2
    8464:	0017f693          	and	a3,a5,1
    8468:	e681                	bnez	a3,8470 <__lo0bits+0x60>
    846a:	8385                	srl	a5,a5,0x1
    846c:	0505                	add	a0,a0,1
    846e:	c399                	beqz	a5,8474 <__lo0bits+0x64>
    8470:	c31c                	sw	a5,0(a4)
    8472:	8082                	ret
    8474:	02000513          	li	a0,32
    8478:	8082                	ret

0000847a <__i2b>:
    847a:	1141                	add	sp,sp,-16
    847c:	c422                	sw	s0,8(sp)
    847e:	842e                	mv	s0,a1
    8480:	4585                	li	a1,1
    8482:	c606                	sw	ra,12(sp)
    8484:	cc9ff0ef          	jal	814c <_Balloc>
    8488:	ed01                	bnez	a0,84a0 <__i2b+0x26>
    848a:	66a9                	lui	a3,0xa
    848c:	6529                	lui	a0,0xa
    848e:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    8492:	4601                	li	a2,0
    8494:	14000593          	li	a1,320
    8498:	ed850513          	add	a0,a0,-296 # 9ed8 <s_wdgs+0x28c>
    849c:	958fc0ef          	jal	45f4 <__assert_func>
    84a0:	40b2                	lw	ra,12(sp)
    84a2:	c940                	sw	s0,20(a0)
    84a4:	4422                	lw	s0,8(sp)
    84a6:	4705                	li	a4,1
    84a8:	c918                	sw	a4,16(a0)
    84aa:	0141                	add	sp,sp,16
    84ac:	8082                	ret

000084ae <__multiply>:
    84ae:	4998                	lw	a4,16(a1)
    84b0:	4a1c                	lw	a5,16(a2)
    84b2:	1101                	add	sp,sp,-32
    84b4:	cc22                	sw	s0,24(sp)
    84b6:	c84a                	sw	s2,16(sp)
    84b8:	ce06                	sw	ra,28(sp)
    84ba:	ca26                	sw	s1,20(sp)
    84bc:	c64e                	sw	s3,12(sp)
    84be:	c452                	sw	s4,8(sp)
    84c0:	892e                	mv	s2,a1
    84c2:	8432                	mv	s0,a2
    84c4:	00f74463          	blt	a4,a5,84cc <__multiply+0x1e>
    84c8:	842e                	mv	s0,a1
    84ca:	8932                	mv	s2,a2
    84cc:	01042a03          	lw	s4,16(s0)
    84d0:	01092983          	lw	s3,16(s2)
    84d4:	441c                	lw	a5,8(s0)
    84d6:	404c                	lw	a1,4(s0)
    84d8:	013a04b3          	add	s1,s4,s3
    84dc:	0097d363          	bge	a5,s1,84e2 <__multiply+0x34>
    84e0:	0585                	add	a1,a1,1
    84e2:	c6bff0ef          	jal	814c <_Balloc>
    84e6:	ed01                	bnez	a0,84fe <__multiply+0x50>
    84e8:	66a9                	lui	a3,0xa
    84ea:	6529                	lui	a0,0xa
    84ec:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    84f0:	4601                	li	a2,0
    84f2:	15d00593          	li	a1,349
    84f6:	ed850513          	add	a0,a0,-296 # 9ed8 <s_wdgs+0x28c>
    84fa:	8fafc0ef          	jal	45f4 <__assert_func>
    84fe:	01450693          	add	a3,a0,20
    8502:	00249813          	sll	a6,s1,0x2
    8506:	9836                	add	a6,a6,a3
    8508:	87b6                	mv	a5,a3
    850a:	0507ea63          	bltu	a5,a6,855e <__multiply+0xb0>
    850e:	01440313          	add	t1,s0,20
    8512:	002a1613          	sll	a2,s4,0x2
    8516:	01490593          	add	a1,s2,20
    851a:	00299893          	sll	a7,s3,0x2
    851e:	961a                	add	a2,a2,t1
    8520:	01540793          	add	a5,s0,21
    8524:	98ae                	add	a7,a7,a1
    8526:	4e11                	li	t3,4
    8528:	00f66863          	bltu	a2,a5,8538 <__multiply+0x8a>
    852c:	40860433          	sub	s0,a2,s0
    8530:	142d                	add	s0,s0,-21
    8532:	9871                	and	s0,s0,-4
    8534:	00440e13          	add	t3,s0,4
    8538:	6ec1                	lui	t4,0x10
    853a:	1efd                	add	t4,t4,-1 # ffff <__fast_load_addr__+0x5a9f>
    853c:	0315e563          	bltu	a1,a7,8566 <__multiply+0xb8>
    8540:	00905663          	blez	s1,854c <__multiply+0x9e>
    8544:	ffc82783          	lw	a5,-4(a6)
    8548:	1871                	add	a6,a6,-4
    854a:	cfe1                	beqz	a5,8622 <__multiply+0x174>
    854c:	40f2                	lw	ra,28(sp)
    854e:	4462                	lw	s0,24(sp)
    8550:	c904                	sw	s1,16(a0)
    8552:	4942                	lw	s2,16(sp)
    8554:	44d2                	lw	s1,20(sp)
    8556:	49b2                	lw	s3,12(sp)
    8558:	4a22                	lw	s4,8(sp)
    855a:	6105                	add	sp,sp,32
    855c:	8082                	ret
    855e:	0007a023          	sw	zero,0(a5)
    8562:	0791                	add	a5,a5,4
    8564:	b75d                	j	850a <__multiply+0x5c>
    8566:	0005af03          	lw	t5,0(a1)
    856a:	01df7f33          	and	t5,t5,t4
    856e:	040f0963          	beqz	t5,85c0 <__multiply+0x112>
    8572:	82b6                	mv	t0,a3
    8574:	8f9a                	mv	t6,t1
    8576:	4401                	li	s0,0
    8578:	000fa783          	lw	a5,0(t6)
    857c:	0002a383          	lw	t2,0(t0)
    8580:	0f91                	add	t6,t6,4
    8582:	01d7f733          	and	a4,a5,t4
    8586:	03e70733          	mul	a4,a4,t5
    858a:	83c1                	srl	a5,a5,0x10
    858c:	01d3f933          	and	s2,t2,t4
    8590:	0103d393          	srl	t2,t2,0x10
    8594:	0291                	add	t0,t0,4
    8596:	03e787b3          	mul	a5,a5,t5
    859a:	974a                	add	a4,a4,s2
    859c:	9722                	add	a4,a4,s0
    859e:	979e                	add	a5,a5,t2
    85a0:	01075393          	srl	t2,a4,0x10
    85a4:	979e                	add	a5,a5,t2
    85a6:	0107d413          	srl	s0,a5,0x10
    85aa:	01d77733          	and	a4,a4,t4
    85ae:	07c2                	sll	a5,a5,0x10
    85b0:	8fd9                	or	a5,a5,a4
    85b2:	fef2ae23          	sw	a5,-4(t0)
    85b6:	fccfe1e3          	bltu	t6,a2,8578 <__multiply+0xca>
    85ba:	01c687b3          	add	a5,a3,t3
    85be:	c380                	sw	s0,0(a5)
    85c0:	0025d383          	lhu	t2,2(a1)
    85c4:	04038c63          	beqz	t2,861c <__multiply+0x16e>
    85c8:	429c                	lw	a5,0(a3)
    85ca:	8f1a                	mv	t5,t1
    85cc:	8fb6                	mv	t6,a3
    85ce:	4281                	li	t0,0
    85d0:	000f2703          	lw	a4,0(t5)
    85d4:	002fd403          	lhu	s0,2(t6)
    85d8:	01d7f7b3          	and	a5,a5,t4
    85dc:	01d77733          	and	a4,a4,t4
    85e0:	02770733          	mul	a4,a4,t2
    85e4:	0f11                	add	t5,t5,4
    85e6:	0f91                	add	t6,t6,4
    85e8:	9722                	add	a4,a4,s0
    85ea:	9716                	add	a4,a4,t0
    85ec:	01071293          	sll	t0,a4,0x10
    85f0:	00f2e7b3          	or	a5,t0,a5
    85f4:	feffae23          	sw	a5,-4(t6)
    85f8:	ffef5783          	lhu	a5,-2(t5)
    85fc:	000fa283          	lw	t0,0(t6)
    8600:	8341                	srl	a4,a4,0x10
    8602:	027787b3          	mul	a5,a5,t2
    8606:	01d2f2b3          	and	t0,t0,t4
    860a:	9796                	add	a5,a5,t0
    860c:	97ba                	add	a5,a5,a4
    860e:	0107d293          	srl	t0,a5,0x10
    8612:	facf6fe3          	bltu	t5,a2,85d0 <__multiply+0x122>
    8616:	01c68733          	add	a4,a3,t3
    861a:	c31c                	sw	a5,0(a4)
    861c:	0591                	add	a1,a1,4
    861e:	0691                	add	a3,a3,4
    8620:	bf31                	j	853c <__multiply+0x8e>
    8622:	14fd                	add	s1,s1,-1
    8624:	bf31                	j	8540 <__multiply+0x92>

00008626 <__pow5mult>:
    8626:	1101                	add	sp,sp,-32
    8628:	ca26                	sw	s1,20(sp)
    862a:	c84a                	sw	s2,16(sp)
    862c:	c64e                	sw	s3,12(sp)
    862e:	ce06                	sw	ra,28(sp)
    8630:	cc22                	sw	s0,24(sp)
    8632:	c452                	sw	s4,8(sp)
    8634:	00367793          	and	a5,a2,3
    8638:	892a                	mv	s2,a0
    863a:	84b2                	mv	s1,a2
    863c:	89ae                	mv	s3,a1
    863e:	cf81                	beqz	a5,8656 <__pow5mult+0x30>
    8640:	6729                	lui	a4,0xa
    8642:	17fd                	add	a5,a5,-1
    8644:	1c870713          	add	a4,a4,456 # a1c8 <p05.0>
    8648:	078a                	sll	a5,a5,0x2
    864a:	97ba                	add	a5,a5,a4
    864c:	4390                	lw	a2,0(a5)
    864e:	4681                	li	a3,0
    8650:	c03ff0ef          	jal	8252 <__multadd>
    8654:	89aa                	mv	s3,a0
    8656:	8489                	sra	s1,s1,0x2
    8658:	c8c1                	beqz	s1,86e8 <__pow5mult+0xc2>
    865a:	02492783          	lw	a5,36(s2)
    865e:	eb95                	bnez	a5,8692 <__pow5mult+0x6c>
    8660:	4541                	li	a0,16
    8662:	a8dff0ef          	jal	80ee <malloc>
    8666:	02a92223          	sw	a0,36(s2)
    866a:	ed01                	bnez	a0,8682 <__pow5mult+0x5c>
    866c:	66a9                	lui	a3,0xa
    866e:	6529                	lui	a0,0xa
    8670:	dfc68693          	add	a3,a3,-516 # 9dfc <s_wdgs+0x1b0>
    8674:	4601                	li	a2,0
    8676:	1ae00593          	li	a1,430
    867a:	ed850513          	add	a0,a0,-296 # 9ed8 <s_wdgs+0x28c>
    867e:	f77fb0ef          	jal	45f4 <__assert_func>
    8682:	00052223          	sw	zero,4(a0)
    8686:	00052423          	sw	zero,8(a0)
    868a:	00052023          	sw	zero,0(a0)
    868e:	00052623          	sw	zero,12(a0)
    8692:	02492a03          	lw	s4,36(s2)
    8696:	008a2403          	lw	s0,8(s4)
    869a:	e819                	bnez	s0,86b0 <__pow5mult+0x8a>
    869c:	27100593          	li	a1,625
    86a0:	854a                	mv	a0,s2
    86a2:	dd9ff0ef          	jal	847a <__i2b>
    86a6:	00aa2423          	sw	a0,8(s4)
    86aa:	842a                	mv	s0,a0
    86ac:	00052023          	sw	zero,0(a0)
    86b0:	0014f793          	and	a5,s1,1
    86b4:	cf81                	beqz	a5,86cc <__pow5mult+0xa6>
    86b6:	85ce                	mv	a1,s3
    86b8:	8622                	mv	a2,s0
    86ba:	854a                	mv	a0,s2
    86bc:	df3ff0ef          	jal	84ae <__multiply>
    86c0:	8a2a                	mv	s4,a0
    86c2:	85ce                	mv	a1,s3
    86c4:	854a                	mv	a0,s2
    86c6:	b31ff0ef          	jal	81f6 <_Bfree>
    86ca:	89d2                	mv	s3,s4
    86cc:	8485                	sra	s1,s1,0x1
    86ce:	cc89                	beqz	s1,86e8 <__pow5mult+0xc2>
    86d0:	4008                	lw	a0,0(s0)
    86d2:	e909                	bnez	a0,86e4 <__pow5mult+0xbe>
    86d4:	8622                	mv	a2,s0
    86d6:	85a2                	mv	a1,s0
    86d8:	854a                	mv	a0,s2
    86da:	dd5ff0ef          	jal	84ae <__multiply>
    86de:	c008                	sw	a0,0(s0)
    86e0:	00052023          	sw	zero,0(a0)
    86e4:	842a                	mv	s0,a0
    86e6:	b7e9                	j	86b0 <__pow5mult+0x8a>
    86e8:	40f2                	lw	ra,28(sp)
    86ea:	4462                	lw	s0,24(sp)
    86ec:	44d2                	lw	s1,20(sp)
    86ee:	4942                	lw	s2,16(sp)
    86f0:	4a22                	lw	s4,8(sp)
    86f2:	854e                	mv	a0,s3
    86f4:	49b2                	lw	s3,12(sp)
    86f6:	6105                	add	sp,sp,32
    86f8:	8082                	ret

000086fa <__lshift>:
    86fa:	1101                	add	sp,sp,-32
    86fc:	ca26                	sw	s1,20(sp)
    86fe:	84ae                	mv	s1,a1
    8700:	c05a                	sw	s6,0(sp)
    8702:	0104ab03          	lw	s6,16(s1)
    8706:	c84a                	sw	s2,16(sp)
    8708:	41cc                	lw	a1,4(a1)
    870a:	40565913          	sra	s2,a2,0x5
    870e:	449c                	lw	a5,8(s1)
    8710:	9b4a                	add	s6,s6,s2
    8712:	cc22                	sw	s0,24(sp)
    8714:	c64e                	sw	s3,12(sp)
    8716:	c256                	sw	s5,4(sp)
    8718:	ce06                	sw	ra,28(sp)
    871a:	c452                	sw	s4,8(sp)
    871c:	842a                	mv	s0,a0
    871e:	89b2                	mv	s3,a2
    8720:	001b0a93          	add	s5,s6,1
    8724:	0357c263          	blt	a5,s5,8748 <__lshift+0x4e>
    8728:	8522                	mv	a0,s0
    872a:	a23ff0ef          	jal	814c <_Balloc>
    872e:	8a2a                	mv	s4,a0
    8730:	ed19                	bnez	a0,874e <__lshift+0x54>
    8732:	66a9                	lui	a3,0xa
    8734:	6529                	lui	a0,0xa
    8736:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    873a:	4601                	li	a2,0
    873c:	1d900593          	li	a1,473
    8740:	ed850513          	add	a0,a0,-296 # 9ed8 <s_wdgs+0x28c>
    8744:	eb1fb0ef          	jal	45f4 <__assert_func>
    8748:	0585                	add	a1,a1,1
    874a:	0786                	sll	a5,a5,0x1
    874c:	bfe1                	j	8724 <__lshift+0x2a>
    874e:	01450693          	add	a3,a0,20
    8752:	8736                	mv	a4,a3
    8754:	4781                	li	a5,0
    8756:	0927c363          	blt	a5,s2,87dc <__lshift+0xe2>
    875a:	00095363          	bgez	s2,8760 <__lshift+0x66>
    875e:	4901                	li	s2,0
    8760:	4898                	lw	a4,16(s1)
    8762:	090a                	sll	s2,s2,0x2
    8764:	01448793          	add	a5,s1,20
    8768:	070a                	sll	a4,a4,0x2
    876a:	01f9f613          	and	a2,s3,31
    876e:	96ca                	add	a3,a3,s2
    8770:	973e                	add	a4,a4,a5
    8772:	ca35                	beqz	a2,87e6 <__lshift+0xec>
    8774:	02000893          	li	a7,32
    8778:	40c888b3          	sub	a7,a7,a2
    877c:	8836                	mv	a6,a3
    877e:	4581                	li	a1,0
    8780:	4388                	lw	a0,0(a5)
    8782:	0811                	add	a6,a6,4
    8784:	00c51533          	sll	a0,a0,a2
    8788:	8dc9                	or	a1,a1,a0
    878a:	feb82e23          	sw	a1,-4(a6)
    878e:	438c                	lw	a1,0(a5)
    8790:	0791                	add	a5,a5,4
    8792:	0115d5b3          	srl	a1,a1,a7
    8796:	fee7e5e3          	bltu	a5,a4,8780 <__lshift+0x86>
    879a:	01548793          	add	a5,s1,21
    879e:	4611                	li	a2,4
    87a0:	00f76763          	bltu	a4,a5,87ae <__lshift+0xb4>
    87a4:	8f05                	sub	a4,a4,s1
    87a6:	172d                	add	a4,a4,-21
    87a8:	9b71                	and	a4,a4,-4
    87aa:	00470613          	add	a2,a4,4
    87ae:	96b2                	add	a3,a3,a2
    87b0:	c28c                	sw	a1,0(a3)
    87b2:	c199                	beqz	a1,87b8 <__lshift+0xbe>
    87b4:	002b0a93          	add	s5,s6,2
    87b8:	1afd                	add	s5,s5,-1
    87ba:	015a2823          	sw	s5,16(s4)
    87be:	8522                	mv	a0,s0
    87c0:	85a6                	mv	a1,s1
    87c2:	a35ff0ef          	jal	81f6 <_Bfree>
    87c6:	40f2                	lw	ra,28(sp)
    87c8:	4462                	lw	s0,24(sp)
    87ca:	44d2                	lw	s1,20(sp)
    87cc:	4942                	lw	s2,16(sp)
    87ce:	49b2                	lw	s3,12(sp)
    87d0:	4a92                	lw	s5,4(sp)
    87d2:	4b02                	lw	s6,0(sp)
    87d4:	8552                	mv	a0,s4
    87d6:	4a22                	lw	s4,8(sp)
    87d8:	6105                	add	sp,sp,32
    87da:	8082                	ret
    87dc:	00072023          	sw	zero,0(a4)
    87e0:	0785                	add	a5,a5,1
    87e2:	0711                	add	a4,a4,4
    87e4:	bf8d                	j	8756 <__lshift+0x5c>
    87e6:	4390                	lw	a2,0(a5)
    87e8:	0791                	add	a5,a5,4
    87ea:	c290                	sw	a2,0(a3)
    87ec:	0691                	add	a3,a3,4
    87ee:	fee7ece3          	bltu	a5,a4,87e6 <__lshift+0xec>
    87f2:	b7d9                	j	87b8 <__lshift+0xbe>

000087f4 <__mcmp>:
    87f4:	4914                	lw	a3,16(a0)
    87f6:	4998                	lw	a4,16(a1)
    87f8:	87aa                	mv	a5,a0
    87fa:	40e68533          	sub	a0,a3,a4
    87fe:	02e69563          	bne	a3,a4,8828 <__mcmp+0x34>
    8802:	070a                	sll	a4,a4,0x2
    8804:	07d1                	add	a5,a5,20
    8806:	05d1                	add	a1,a1,20
    8808:	00e786b3          	add	a3,a5,a4
    880c:	95ba                	add	a1,a1,a4
    880e:	16f1                	add	a3,a3,-4
    8810:	15f1                	add	a1,a1,-4
    8812:	4290                	lw	a2,0(a3)
    8814:	4198                	lw	a4,0(a1)
    8816:	00e60763          	beq	a2,a4,8824 <__mcmp+0x30>
    881a:	4505                	li	a0,1
    881c:	00e67663          	bgeu	a2,a4,8828 <__mcmp+0x34>
    8820:	557d                	li	a0,-1
    8822:	8082                	ret
    8824:	fed7e5e3          	bltu	a5,a3,880e <__mcmp+0x1a>
    8828:	8082                	ret

0000882a <__mdiff>:
    882a:	1101                	add	sp,sp,-32
    882c:	ca26                	sw	s1,20(sp)
    882e:	84ae                	mv	s1,a1
    8830:	c84a                	sw	s2,16(sp)
    8832:	85b2                	mv	a1,a2
    8834:	892a                	mv	s2,a0
    8836:	8526                	mv	a0,s1
    8838:	cc22                	sw	s0,24(sp)
    883a:	ce06                	sw	ra,28(sp)
    883c:	c64e                	sw	s3,12(sp)
    883e:	8432                	mv	s0,a2
    8840:	fb5ff0ef          	jal	87f4 <__mcmp>
    8844:	ed05                	bnez	a0,887c <__mdiff+0x52>
    8846:	4581                	li	a1,0
    8848:	854a                	mv	a0,s2
    884a:	903ff0ef          	jal	814c <_Balloc>
    884e:	ed01                	bnez	a0,8866 <__mdiff+0x3c>
    8850:	66a9                	lui	a3,0xa
    8852:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    8856:	4601                	li	a2,0
    8858:	23200593          	li	a1,562
    885c:	6529                	lui	a0,0xa
    885e:	ed850513          	add	a0,a0,-296 # 9ed8 <s_wdgs+0x28c>
    8862:	d93fb0ef          	jal	45f4 <__assert_func>
    8866:	4785                	li	a5,1
    8868:	c91c                	sw	a5,16(a0)
    886a:	00052a23          	sw	zero,20(a0)
    886e:	40f2                	lw	ra,28(sp)
    8870:	4462                	lw	s0,24(sp)
    8872:	44d2                	lw	s1,20(sp)
    8874:	4942                	lw	s2,16(sp)
    8876:	49b2                	lw	s3,12(sp)
    8878:	6105                	add	sp,sp,32
    887a:	8082                	ret
    887c:	4981                	li	s3,0
    887e:	00055663          	bgez	a0,888a <__mdiff+0x60>
    8882:	87a6                	mv	a5,s1
    8884:	4985                	li	s3,1
    8886:	84a2                	mv	s1,s0
    8888:	843e                	mv	s0,a5
    888a:	40cc                	lw	a1,4(s1)
    888c:	854a                	mv	a0,s2
    888e:	8bfff0ef          	jal	814c <_Balloc>
    8892:	e901                	bnez	a0,88a2 <__mdiff+0x78>
    8894:	66a9                	lui	a3,0xa
    8896:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    889a:	4601                	li	a2,0
    889c:	24000593          	li	a1,576
    88a0:	bf75                	j	885c <__mdiff+0x32>
    88a2:	0104a803          	lw	a6,16(s1)
    88a6:	4818                	lw	a4,16(s0)
    88a8:	01448893          	add	a7,s1,20
    88ac:	00281613          	sll	a2,a6,0x2
    88b0:	01440793          	add	a5,s0,20
    88b4:	070a                	sll	a4,a4,0x2
    88b6:	6ec1                	lui	t4,0x10
    88b8:	01352623          	sw	s3,12(a0)
    88bc:	9646                	add	a2,a2,a7
    88be:	97ba                	add	a5,a5,a4
    88c0:	01450593          	add	a1,a0,20
    88c4:	4e51                	li	t3,20
    88c6:	4301                	li	t1,0
    88c8:	1efd                	add	t4,t4,-1 # ffff <__fast_load_addr__+0x5a9f>
    88ca:	01c406b3          	add	a3,s0,t3
    88ce:	01c48733          	add	a4,s1,t3
    88d2:	0006af03          	lw	t5,0(a3)
    88d6:	4318                	lw	a4,0(a4)
    88d8:	01df7fb3          	and	t6,t5,t4
    88dc:	01d776b3          	and	a3,a4,t4
    88e0:	41f686b3          	sub	a3,a3,t6
    88e4:	969a                	add	a3,a3,t1
    88e6:	010f5f13          	srl	t5,t5,0x10
    88ea:	8341                	srl	a4,a4,0x10
    88ec:	4106d313          	sra	t1,a3,0x10
    88f0:	41e70733          	sub	a4,a4,t5
    88f4:	971a                	add	a4,a4,t1
    88f6:	41075313          	sra	t1,a4,0x10
    88fa:	01d6f6b3          	and	a3,a3,t4
    88fe:	0742                	sll	a4,a4,0x10
    8900:	01c50f33          	add	t5,a0,t3
    8904:	8ed9                	or	a3,a3,a4
    8906:	0e11                	add	t3,t3,4
    8908:	00df2023          	sw	a3,0(t5)
    890c:	008e0733          	add	a4,t3,s0
    8910:	faf76de3          	bltu	a4,a5,88ca <__mdiff+0xa0>
    8914:	01540693          	add	a3,s0,21
    8918:	4711                	li	a4,4
    891a:	00d7e763          	bltu	a5,a3,8928 <__mdiff+0xfe>
    891e:	8f81                	sub	a5,a5,s0
    8920:	17ad                	add	a5,a5,-21
    8922:	9bf1                	and	a5,a5,-4
    8924:	00478713          	add	a4,a5,4
    8928:	00e586b3          	add	a3,a1,a4
    892c:	98ba                	add	a7,a7,a4
    892e:	6e41                	lui	t3,0x10
    8930:	8eb6                	mv	t4,a3
    8932:	85c6                	mv	a1,a7
    8934:	1e7d                	add	t3,t3,-1 # ffff <__fast_load_addr__+0x5a9f>
    8936:	02c5e463          	bltu	a1,a2,895e <__mdiff+0x134>
    893a:	ffd88793          	add	a5,a7,-3 # fcbffffd <__share_mem_end__+0xfba7fffd>
    893e:	4701                	li	a4,0
    8940:	00f66763          	bltu	a2,a5,894e <__mdiff+0x124>
    8944:	060d                	add	a2,a2,3
    8946:	41160633          	sub	a2,a2,a7
    894a:	ffc67713          	and	a4,a2,-4
    894e:	00e687b3          	add	a5,a3,a4
    8952:	17f1                	add	a5,a5,-4
    8954:	4398                	lw	a4,0(a5)
    8956:	cb0d                	beqz	a4,8988 <__mdiff+0x15e>
    8958:	01052823          	sw	a6,16(a0)
    895c:	bf09                	j	886e <__mdiff+0x44>
    895e:	4198                	lw	a4,0(a1)
    8960:	8f1a                	mv	t5,t1
    8962:	0591                	add	a1,a1,4
    8964:	01c777b3          	and	a5,a4,t3
    8968:	979a                	add	a5,a5,t1
    896a:	87c1                	sra	a5,a5,0x10
    896c:	01075313          	srl	t1,a4,0x10
    8970:	979a                	add	a5,a5,t1
    8972:	977a                	add	a4,a4,t5
    8974:	4107d313          	sra	t1,a5,0x10
    8978:	01c77733          	and	a4,a4,t3
    897c:	07c2                	sll	a5,a5,0x10
    897e:	8f5d                	or	a4,a4,a5
    8980:	00eea023          	sw	a4,0(t4)
    8984:	0e91                	add	t4,t4,4
    8986:	bf45                	j	8936 <__mdiff+0x10c>
    8988:	187d                	add	a6,a6,-1
    898a:	b7e1                	j	8952 <__mdiff+0x128>

0000898c <__ulp>:
    898c:	7ff007b7          	lui	a5,0x7ff00
    8990:	8dfd                	and	a1,a1,a5
    8992:	fcc007b7          	lui	a5,0xfcc00
    8996:	95be                	add	a1,a1,a5
    8998:	00b04d63          	bgtz	a1,89b2 <__ulp+0x26>
    899c:	40b005b3          	neg	a1,a1
    89a0:	4145d793          	sra	a5,a1,0x14
    89a4:	474d                	li	a4,19
    89a6:	00f74863          	blt	a4,a5,89b6 <__ulp+0x2a>
    89aa:	000805b7          	lui	a1,0x80
    89ae:	40f5d5b3          	sra	a1,a1,a5
    89b2:	4781                	li	a5,0
    89b4:	a821                	j	89cc <__ulp+0x40>
    89b6:	fec78713          	add	a4,a5,-20 # fcbfffec <__share_mem_end__+0xfba7ffec>
    89ba:	46f9                	li	a3,30
    89bc:	4785                	li	a5,1
    89be:	00e6c663          	blt	a3,a4,89ca <__ulp+0x3e>
    89c2:	800007b7          	lui	a5,0x80000
    89c6:	00e7d7b3          	srl	a5,a5,a4
    89ca:	4581                	li	a1,0
    89cc:	853e                	mv	a0,a5
    89ce:	8082                	ret

000089d0 <__b2d>:
    89d0:	1101                	add	sp,sp,-32
    89d2:	ca26                	sw	s1,20(sp)
    89d4:	4904                	lw	s1,16(a0)
    89d6:	c64e                	sw	s3,12(sp)
    89d8:	01450993          	add	s3,a0,20
    89dc:	048a                	sll	s1,s1,0x2
    89de:	94ce                	add	s1,s1,s3
    89e0:	cc22                	sw	s0,24(sp)
    89e2:	ffc4a403          	lw	s0,-4(s1)
    89e6:	c84a                	sw	s2,16(sp)
    89e8:	c452                	sw	s4,8(sp)
    89ea:	8522                	mv	a0,s0
    89ec:	8a2e                	mv	s4,a1
    89ee:	ce06                	sw	ra,28(sp)
    89f0:	9dbff0ef          	jal	83ca <__hi0bits>
    89f4:	02000793          	li	a5,32
    89f8:	8f89                	sub	a5,a5,a0
    89fa:	00fa2023          	sw	a5,0(s4)
    89fe:	47a9                	li	a5,10
    8a00:	ffc48913          	add	s2,s1,-4
    8a04:	02a7ce63          	blt	a5,a0,8a40 <__b2d+0x70>
    8a08:	46ad                	li	a3,11
    8a0a:	8e89                	sub	a3,a3,a0
    8a0c:	3ff007b7          	lui	a5,0x3ff00
    8a10:	00d45733          	srl	a4,s0,a3
    8a14:	8f5d                	or	a4,a4,a5
    8a16:	4781                	li	a5,0
    8a18:	0129f463          	bgeu	s3,s2,8a20 <__b2d+0x50>
    8a1c:	ff84a783          	lw	a5,-8(s1)
    8a20:	0555                	add	a0,a0,21
    8a22:	00a41433          	sll	s0,s0,a0
    8a26:	00d7d7b3          	srl	a5,a5,a3
    8a2a:	8fc1                	or	a5,a5,s0
    8a2c:	40f2                	lw	ra,28(sp)
    8a2e:	4462                	lw	s0,24(sp)
    8a30:	44d2                	lw	s1,20(sp)
    8a32:	4942                	lw	s2,16(sp)
    8a34:	49b2                	lw	s3,12(sp)
    8a36:	4a22                	lw	s4,8(sp)
    8a38:	853e                	mv	a0,a5
    8a3a:	85ba                	mv	a1,a4
    8a3c:	6105                	add	sp,sp,32
    8a3e:	8082                	ret
    8a40:	4781                	li	a5,0
    8a42:	0129f663          	bgeu	s3,s2,8a4e <__b2d+0x7e>
    8a46:	ff84a783          	lw	a5,-8(s1)
    8a4a:	ff848913          	add	s2,s1,-8
    8a4e:	1555                	add	a0,a0,-11
    8a50:	c51d                	beqz	a0,8a7e <__b2d+0xae>
    8a52:	02000613          	li	a2,32
    8a56:	8e09                	sub	a2,a2,a0
    8a58:	00c7d733          	srl	a4,a5,a2
    8a5c:	00a41433          	sll	s0,s0,a0
    8a60:	8c59                	or	s0,s0,a4
    8a62:	3ff00737          	lui	a4,0x3ff00
    8a66:	8f41                	or	a4,a4,s0
    8a68:	4681                	li	a3,0
    8a6a:	0129f463          	bgeu	s3,s2,8a72 <__b2d+0xa2>
    8a6e:	ffc92683          	lw	a3,-4(s2)
    8a72:	00a797b3          	sll	a5,a5,a0
    8a76:	00c6d6b3          	srl	a3,a3,a2
    8a7a:	8fd5                	or	a5,a5,a3
    8a7c:	bf45                	j	8a2c <__b2d+0x5c>
    8a7e:	3ff00737          	lui	a4,0x3ff00
    8a82:	8f41                	or	a4,a4,s0
    8a84:	b765                	j	8a2c <__b2d+0x5c>

00008a86 <__d2b>:
    8a86:	7179                	add	sp,sp,-48
    8a88:	d422                	sw	s0,40(sp)
    8a8a:	842e                	mv	s0,a1
    8a8c:	4585                	li	a1,1
    8a8e:	d226                	sw	s1,36(sp)
    8a90:	d04a                	sw	s2,32(sp)
    8a92:	ce4e                	sw	s3,28(sp)
    8a94:	d606                	sw	ra,44(sp)
    8a96:	cc52                	sw	s4,24(sp)
    8a98:	84b2                	mv	s1,a2
    8a9a:	89b6                	mv	s3,a3
    8a9c:	893a                	mv	s2,a4
    8a9e:	eaeff0ef          	jal	814c <_Balloc>
    8aa2:	ed01                	bnez	a0,8aba <__d2b+0x34>
    8aa4:	66a9                	lui	a3,0xa
    8aa6:	6529                	lui	a0,0xa
    8aa8:	e6068693          	add	a3,a3,-416 # 9e60 <s_wdgs+0x214>
    8aac:	4601                	li	a2,0
    8aae:	30a00593          	li	a1,778
    8ab2:	ed850513          	add	a0,a0,-296 # 9ed8 <s_wdgs+0x28c>
    8ab6:	b3ffb0ef          	jal	45f4 <__assert_func>
    8aba:	00100737          	lui	a4,0x100
    8abe:	fff70793          	add	a5,a4,-1 # fffff <_stack+0x77fff>
    8ac2:	8fe5                	and	a5,a5,s1
    8ac4:	80d1                	srl	s1,s1,0x14
    8ac6:	7ff4f493          	and	s1,s1,2047
    8aca:	8a2a                	mv	s4,a0
    8acc:	c091                	beqz	s1,8ad0 <__d2b+0x4a>
    8ace:	8fd9                	or	a5,a5,a4
    8ad0:	c63e                	sw	a5,12(sp)
    8ad2:	c035                	beqz	s0,8b36 <__d2b+0xb0>
    8ad4:	0028                	add	a0,sp,8
    8ad6:	c422                	sw	s0,8(sp)
    8ad8:	939ff0ef          	jal	8410 <__lo0bits>
    8adc:	4732                	lw	a4,12(sp)
    8ade:	46a2                	lw	a3,8(sp)
    8ae0:	c921                	beqz	a0,8b30 <__d2b+0xaa>
    8ae2:	02000793          	li	a5,32
    8ae6:	8f89                	sub	a5,a5,a0
    8ae8:	00f717b3          	sll	a5,a4,a5
    8aec:	8fd5                	or	a5,a5,a3
    8aee:	00a75733          	srl	a4,a4,a0
    8af2:	00fa2a23          	sw	a5,20(s4)
    8af6:	c63a                	sw	a4,12(sp)
    8af8:	4432                	lw	s0,12(sp)
    8afa:	008a2c23          	sw	s0,24(s4)
    8afe:	00803433          	snez	s0,s0
    8b02:	0405                	add	s0,s0,1
    8b04:	008a2823          	sw	s0,16(s4)
    8b08:	c0a9                	beqz	s1,8b4a <__d2b+0xc4>
    8b0a:	bcd48493          	add	s1,s1,-1075
    8b0e:	94aa                	add	s1,s1,a0
    8b10:	0099a023          	sw	s1,0(s3)
    8b14:	03500413          	li	s0,53
    8b18:	8c09                	sub	s0,s0,a0
    8b1a:	00892023          	sw	s0,0(s2)
    8b1e:	50b2                	lw	ra,44(sp)
    8b20:	5422                	lw	s0,40(sp)
    8b22:	5492                	lw	s1,36(sp)
    8b24:	5902                	lw	s2,32(sp)
    8b26:	49f2                	lw	s3,28(sp)
    8b28:	8552                	mv	a0,s4
    8b2a:	4a62                	lw	s4,24(sp)
    8b2c:	6145                	add	sp,sp,48
    8b2e:	8082                	ret
    8b30:	00da2a23          	sw	a3,20(s4)
    8b34:	b7d1                	j	8af8 <__d2b+0x72>
    8b36:	0068                	add	a0,sp,12
    8b38:	8d9ff0ef          	jal	8410 <__lo0bits>
    8b3c:	47b2                	lw	a5,12(sp)
    8b3e:	02050513          	add	a0,a0,32
    8b42:	4405                	li	s0,1
    8b44:	00fa2a23          	sw	a5,20(s4)
    8b48:	bf75                	j	8b04 <__d2b+0x7e>
    8b4a:	bce50793          	add	a5,a0,-1074
    8b4e:	00f9a023          	sw	a5,0(s3)
    8b52:	00241793          	sll	a5,s0,0x2
    8b56:	97d2                	add	a5,a5,s4
    8b58:	4b88                	lw	a0,16(a5)
    8b5a:	0416                	sll	s0,s0,0x5
    8b5c:	86fff0ef          	jal	83ca <__hi0bits>
    8b60:	bf65                	j	8b18 <__d2b+0x92>

00008b62 <__ratio>:
    8b62:	7179                	add	sp,sp,-48
    8b64:	d226                	sw	s1,36(sp)
    8b66:	84ae                	mv	s1,a1
    8b68:	002c                	add	a1,sp,8
    8b6a:	d606                	sw	ra,44(sp)
    8b6c:	d422                	sw	s0,40(sp)
    8b6e:	d04a                	sw	s2,32(sp)
    8b70:	ce4e                	sw	s3,28(sp)
    8b72:	cc52                	sw	s4,24(sp)
    8b74:	89aa                	mv	s3,a0
    8b76:	e5bff0ef          	jal	89d0 <__b2d>
    8b7a:	892a                	mv	s2,a0
    8b7c:	842e                	mv	s0,a1
    8b7e:	8a2e                	mv	s4,a1
    8b80:	8526                	mv	a0,s1
    8b82:	006c                	add	a1,sp,12
    8b84:	e4dff0ef          	jal	89d0 <__b2d>
    8b88:	4894                	lw	a3,16(s1)
    8b8a:	0109a783          	lw	a5,16(s3)
    8b8e:	872e                	mv	a4,a1
    8b90:	862e                	mv	a2,a1
    8b92:	8f95                	sub	a5,a5,a3
    8b94:	45b2                	lw	a1,12(sp)
    8b96:	46a2                	lw	a3,8(sp)
    8b98:	0796                	sll	a5,a5,0x5
    8b9a:	8e8d                	sub	a3,a3,a1
    8b9c:	97b6                	add	a5,a5,a3
    8b9e:	02f05463          	blez	a5,8bc6 <__ratio+0x64>
    8ba2:	07d2                	sll	a5,a5,0x14
    8ba4:	00878a33          	add	s4,a5,s0
    8ba8:	87b2                	mv	a5,a2
    8baa:	85d2                	mv	a1,s4
    8bac:	862a                	mv	a2,a0
    8bae:	86be                	mv	a3,a5
    8bb0:	854a                	mv	a0,s2
    8bb2:	d9af80ef          	jal	114c <__divdf3>
    8bb6:	50b2                	lw	ra,44(sp)
    8bb8:	5422                	lw	s0,40(sp)
    8bba:	5492                	lw	s1,36(sp)
    8bbc:	5902                	lw	s2,32(sp)
    8bbe:	49f2                	lw	s3,28(sp)
    8bc0:	4a62                	lw	s4,24(sp)
    8bc2:	6145                	add	sp,sp,48
    8bc4:	8082                	ret
    8bc6:	fff006b7          	lui	a3,0xfff00
    8bca:	02d787b3          	mul	a5,a5,a3
    8bce:	00e78633          	add	a2,a5,a4
    8bd2:	bfd9                	j	8ba8 <__ratio+0x46>

00008bd4 <__copybits>:
    8bd4:	fff58793          	add	a5,a1,-1 # 7ffff <__fast_load_addr__+0x75a9f>
    8bd8:	4a18                	lw	a4,16(a2)
    8bda:	8795                	sra	a5,a5,0x5
    8bdc:	0785                	add	a5,a5,1 # 3ff00001 <__share_mem_end__+0x3ed80001>
    8bde:	078a                	sll	a5,a5,0x2
    8be0:	01460693          	add	a3,a2,20
    8be4:	070a                	sll	a4,a4,0x2
    8be6:	97aa                	add	a5,a5,a0
    8be8:	9736                	add	a4,a4,a3
    8bea:	85aa                	mv	a1,a0
    8bec:	00e6ef63          	bltu	a3,a4,8c0a <__copybits+0x36>
    8bf0:	01160693          	add	a3,a2,17
    8bf4:	4581                	li	a1,0
    8bf6:	00d76663          	bltu	a4,a3,8c02 <__copybits+0x2e>
    8bfa:	8f11                	sub	a4,a4,a2
    8bfc:	173d                	add	a4,a4,-17
    8bfe:	ffc77593          	and	a1,a4,-4
    8c02:	952e                	add	a0,a0,a1
    8c04:	00f56a63          	bltu	a0,a5,8c18 <__copybits+0x44>
    8c08:	8082                	ret
    8c0a:	0006a803          	lw	a6,0(a3) # fff00000 <__share_mem_end__+0xfed80000>
    8c0e:	0691                	add	a3,a3,4
    8c10:	0105a023          	sw	a6,0(a1)
    8c14:	0591                	add	a1,a1,4
    8c16:	bfd9                	j	8bec <__copybits+0x18>
    8c18:	00052023          	sw	zero,0(a0)
    8c1c:	0511                	add	a0,a0,4
    8c1e:	b7dd                	j	8c04 <__copybits+0x30>

00008c20 <__any_on>:
    8c20:	4914                	lw	a3,16(a0)
    8c22:	4055d793          	sra	a5,a1,0x5
    8c26:	01450713          	add	a4,a0,20
    8c2a:	02f6c763          	blt	a3,a5,8c58 <__any_on+0x38>
    8c2e:	00d7df63          	bge	a5,a3,8c4c <__any_on+0x2c>
    8c32:	89fd                	and	a1,a1,31
    8c34:	cd81                	beqz	a1,8c4c <__any_on+0x2c>
    8c36:	00279693          	sll	a3,a5,0x2
    8c3a:	96ba                	add	a3,a3,a4
    8c3c:	4290                	lw	a2,0(a3)
    8c3e:	4505                	li	a0,1
    8c40:	00b656b3          	srl	a3,a2,a1
    8c44:	00b696b3          	sll	a3,a3,a1
    8c48:	00d61e63          	bne	a2,a3,8c64 <__any_on+0x44>
    8c4c:	078a                	sll	a5,a5,0x2
    8c4e:	97ba                	add	a5,a5,a4
    8c50:	00f76663          	bltu	a4,a5,8c5c <__any_on+0x3c>
    8c54:	4501                	li	a0,0
    8c56:	8082                	ret
    8c58:	87b6                	mv	a5,a3
    8c5a:	bfcd                	j	8c4c <__any_on+0x2c>
    8c5c:	17f1                	add	a5,a5,-4
    8c5e:	4394                	lw	a3,0(a5)
    8c60:	dae5                	beqz	a3,8c50 <__any_on+0x30>
    8c62:	4505                	li	a0,1
    8c64:	8082                	ret

00008c66 <_calloc_r>:
    8c66:	02c5b733          	mulhu	a4,a1,a2
    8c6a:	1101                	add	sp,sp,-32
    8c6c:	ce06                	sw	ra,28(sp)
    8c6e:	cc22                	sw	s0,24(sp)
    8c70:	02c58633          	mul	a2,a1,a2
    8c74:	cb09                	beqz	a4,8c86 <_calloc_r+0x20>
    8c76:	4731                	li	a4,12
    8c78:	c118                	sw	a4,0(a0)
    8c7a:	4401                	li	s0,0
    8c7c:	40f2                	lw	ra,28(sp)
    8c7e:	8522                	mv	a0,s0
    8c80:	4462                	lw	s0,24(sp)
    8c82:	6105                	add	sp,sp,32
    8c84:	8082                	ret
    8c86:	85b2                	mv	a1,a2
    8c88:	c632                	sw	a2,12(sp)
    8c8a:	284d                	jal	8d3c <_malloc_r>
    8c8c:	842a                	mv	s0,a0
    8c8e:	d57d                	beqz	a0,8c7c <_calloc_r+0x16>
    8c90:	4632                	lw	a2,12(sp)
    8c92:	4581                	li	a1,0
    8c94:	d96f90ef          	jal	222a <memset>
    8c98:	b7d5                	j	8c7c <_calloc_r+0x16>

00008c9a <_free_r>:
    8c9a:	c1c5                	beqz	a1,8d3a <_free_r+0xa0>
    8c9c:	ffc5a783          	lw	a5,-4(a1)
    8ca0:	1101                	add	sp,sp,-32
    8ca2:	cc22                	sw	s0,24(sp)
    8ca4:	ce06                	sw	ra,28(sp)
    8ca6:	ffc58413          	add	s0,a1,-4
    8caa:	0007d363          	bgez	a5,8cb0 <_free_r+0x16>
    8cae:	943e                	add	s0,s0,a5
    8cb0:	c62a                	sw	a0,12(sp)
    8cb2:	7ee000ef          	jal	94a0 <__malloc_lock>
    8cb6:	9ec1a783          	lw	a5,-1556(gp) # 11501ec <__malloc_free_list>
    8cba:	4532                	lw	a0,12(sp)
    8cbc:	eb91                	bnez	a5,8cd0 <_free_r+0x36>
    8cbe:	00042223          	sw	zero,4(s0)
    8cc2:	9e81a623          	sw	s0,-1556(gp) # 11501ec <__malloc_free_list>
    8cc6:	4462                	lw	s0,24(sp)
    8cc8:	40f2                	lw	ra,28(sp)
    8cca:	6105                	add	sp,sp,32
    8ccc:	7d60006f          	j	94a2 <__malloc_unlock>
    8cd0:	00f47d63          	bgeu	s0,a5,8cea <_free_r+0x50>
    8cd4:	4010                	lw	a2,0(s0)
    8cd6:	00c406b3          	add	a3,s0,a2
    8cda:	00d79663          	bne	a5,a3,8ce6 <_free_r+0x4c>
    8cde:	4394                	lw	a3,0(a5)
    8ce0:	43dc                	lw	a5,4(a5)
    8ce2:	96b2                	add	a3,a3,a2
    8ce4:	c014                	sw	a3,0(s0)
    8ce6:	c05c                	sw	a5,4(s0)
    8ce8:	bfe9                	j	8cc2 <_free_r+0x28>
    8cea:	873e                	mv	a4,a5
    8cec:	43dc                	lw	a5,4(a5)
    8cee:	c399                	beqz	a5,8cf4 <_free_r+0x5a>
    8cf0:	fef47de3          	bgeu	s0,a5,8cea <_free_r+0x50>
    8cf4:	4314                	lw	a3,0(a4)
    8cf6:	00d70633          	add	a2,a4,a3
    8cfa:	00861f63          	bne	a2,s0,8d18 <_free_r+0x7e>
    8cfe:	4010                	lw	a2,0(s0)
    8d00:	96b2                	add	a3,a3,a2
    8d02:	c314                	sw	a3,0(a4)
    8d04:	00d70633          	add	a2,a4,a3
    8d08:	fac79fe3          	bne	a5,a2,8cc6 <_free_r+0x2c>
    8d0c:	4390                	lw	a2,0(a5)
    8d0e:	43dc                	lw	a5,4(a5)
    8d10:	96b2                	add	a3,a3,a2
    8d12:	c314                	sw	a3,0(a4)
    8d14:	c35c                	sw	a5,4(a4)
    8d16:	bf45                	j	8cc6 <_free_r+0x2c>
    8d18:	00c47563          	bgeu	s0,a2,8d22 <_free_r+0x88>
    8d1c:	47b1                	li	a5,12
    8d1e:	c11c                	sw	a5,0(a0)
    8d20:	b75d                	j	8cc6 <_free_r+0x2c>
    8d22:	4010                	lw	a2,0(s0)
    8d24:	00c406b3          	add	a3,s0,a2
    8d28:	00d79663          	bne	a5,a3,8d34 <_free_r+0x9a>
    8d2c:	4394                	lw	a3,0(a5)
    8d2e:	43dc                	lw	a5,4(a5)
    8d30:	96b2                	add	a3,a3,a2
    8d32:	c014                	sw	a3,0(s0)
    8d34:	c05c                	sw	a5,4(s0)
    8d36:	c340                	sw	s0,4(a4)
    8d38:	b779                	j	8cc6 <_free_r+0x2c>
    8d3a:	8082                	ret

00008d3c <_malloc_r>:
    8d3c:	1101                	add	sp,sp,-32
    8d3e:	ca26                	sw	s1,20(sp)
    8d40:	00358493          	add	s1,a1,3
    8d44:	98f1                	and	s1,s1,-4
    8d46:	c84a                	sw	s2,16(sp)
    8d48:	ce06                	sw	ra,28(sp)
    8d4a:	cc22                	sw	s0,24(sp)
    8d4c:	c64e                	sw	s3,12(sp)
    8d4e:	04a1                	add	s1,s1,8
    8d50:	47b1                	li	a5,12
    8d52:	892a                	mv	s2,a0
    8d54:	04f4f063          	bgeu	s1,a5,8d94 <_malloc_r+0x58>
    8d58:	44b1                	li	s1,12
    8d5a:	02b4ef63          	bltu	s1,a1,8d98 <_malloc_r+0x5c>
    8d5e:	854a                	mv	a0,s2
    8d60:	740000ef          	jal	94a0 <__malloc_lock>
    8d64:	9ec1a703          	lw	a4,-1556(gp) # 11501ec <__malloc_free_list>
    8d68:	843a                	mv	s0,a4
    8d6a:	e031                	bnez	s0,8dae <_malloc_r+0x72>
    8d6c:	9e81a783          	lw	a5,-1560(gp) # 11501e8 <__malloc_sbrk_start>
    8d70:	e791                	bnez	a5,8d7c <_malloc_r+0x40>
    8d72:	4581                	li	a1,0
    8d74:	854a                	mv	a0,s2
    8d76:	2995                	jal	91ea <_sbrk_r>
    8d78:	9ea1a423          	sw	a0,-1560(gp) # 11501e8 <__malloc_sbrk_start>
    8d7c:	85a6                	mv	a1,s1
    8d7e:	854a                	mv	a0,s2
    8d80:	21ad                	jal	91ea <_sbrk_r>
    8d82:	59fd                	li	s3,-1
    8d84:	07351963          	bne	a0,s3,8df6 <_malloc_r+0xba>
    8d88:	47b1                	li	a5,12
    8d8a:	00f92023          	sw	a5,0(s2)
    8d8e:	854a                	mv	a0,s2
    8d90:	2f09                	jal	94a2 <__malloc_unlock>
    8d92:	a031                	j	8d9e <_malloc_r+0x62>
    8d94:	fc04d3e3          	bgez	s1,8d5a <_malloc_r+0x1e>
    8d98:	47b1                	li	a5,12
    8d9a:	00f92023          	sw	a5,0(s2)
    8d9e:	4501                	li	a0,0
    8da0:	40f2                	lw	ra,28(sp)
    8da2:	4462                	lw	s0,24(sp)
    8da4:	44d2                	lw	s1,20(sp)
    8da6:	4942                	lw	s2,16(sp)
    8da8:	49b2                	lw	s3,12(sp)
    8daa:	6105                	add	sp,sp,32
    8dac:	8082                	ret
    8dae:	401c                	lw	a5,0(s0)
    8db0:	8f85                	sub	a5,a5,s1
    8db2:	0207cf63          	bltz	a5,8df0 <_malloc_r+0xb4>
    8db6:	462d                	li	a2,11
    8db8:	00f67663          	bgeu	a2,a5,8dc4 <_malloc_r+0x88>
    8dbc:	c01c                	sw	a5,0(s0)
    8dbe:	943e                	add	s0,s0,a5
    8dc0:	c004                	sw	s1,0(s0)
    8dc2:	a031                	j	8dce <_malloc_r+0x92>
    8dc4:	405c                	lw	a5,4(s0)
    8dc6:	02871363          	bne	a4,s0,8dec <_malloc_r+0xb0>
    8dca:	9ef1a623          	sw	a5,-1556(gp) # 11501ec <__malloc_free_list>
    8dce:	854a                	mv	a0,s2
    8dd0:	2dc9                	jal	94a2 <__malloc_unlock>
    8dd2:	00b40513          	add	a0,s0,11
    8dd6:	00440793          	add	a5,s0,4
    8dda:	9961                	and	a0,a0,-8
    8ddc:	40f50733          	sub	a4,a0,a5
    8de0:	fcf500e3          	beq	a0,a5,8da0 <_malloc_r+0x64>
    8de4:	943a                	add	s0,s0,a4
    8de6:	8f89                	sub	a5,a5,a0
    8de8:	c01c                	sw	a5,0(s0)
    8dea:	bf5d                	j	8da0 <_malloc_r+0x64>
    8dec:	c35c                	sw	a5,4(a4)
    8dee:	b7c5                	j	8dce <_malloc_r+0x92>
    8df0:	8722                	mv	a4,s0
    8df2:	4040                	lw	s0,4(s0)
    8df4:	bf9d                	j	8d6a <_malloc_r+0x2e>
    8df6:	00350413          	add	s0,a0,3
    8dfa:	9871                	and	s0,s0,-4
    8dfc:	fc8502e3          	beq	a0,s0,8dc0 <_malloc_r+0x84>
    8e00:	40a405b3          	sub	a1,s0,a0
    8e04:	854a                	mv	a0,s2
    8e06:	26d5                	jal	91ea <_sbrk_r>
    8e08:	fb351ce3          	bne	a0,s3,8dc0 <_malloc_r+0x84>
    8e0c:	bfb5                	j	8d88 <_malloc_r+0x4c>

00008e0e <_realloc_r>:
    8e0e:	1101                	add	sp,sp,-32
    8e10:	cc22                	sw	s0,24(sp)
    8e12:	ce06                	sw	ra,28(sp)
    8e14:	ca26                	sw	s1,20(sp)
    8e16:	c84a                	sw	s2,16(sp)
    8e18:	c64e                	sw	s3,12(sp)
    8e1a:	c452                	sw	s4,8(sp)
    8e1c:	8432                	mv	s0,a2
    8e1e:	e999                	bnez	a1,8e34 <_realloc_r+0x26>
    8e20:	4462                	lw	s0,24(sp)
    8e22:	40f2                	lw	ra,28(sp)
    8e24:	44d2                	lw	s1,20(sp)
    8e26:	4942                	lw	s2,16(sp)
    8e28:	49b2                	lw	s3,12(sp)
    8e2a:	4a22                	lw	s4,8(sp)
    8e2c:	85b2                	mv	a1,a2
    8e2e:	6105                	add	sp,sp,32
    8e30:	f0dff06f          	j	8d3c <_malloc_r>
    8e34:	ee09                	bnez	a2,8e4e <_realloc_r+0x40>
    8e36:	e65ff0ef          	jal	8c9a <_free_r>
    8e3a:	4481                	li	s1,0
    8e3c:	40f2                	lw	ra,28(sp)
    8e3e:	4462                	lw	s0,24(sp)
    8e40:	4942                	lw	s2,16(sp)
    8e42:	49b2                	lw	s3,12(sp)
    8e44:	4a22                	lw	s4,8(sp)
    8e46:	8526                	mv	a0,s1
    8e48:	44d2                	lw	s1,20(sp)
    8e4a:	6105                	add	sp,sp,32
    8e4c:	8082                	ret
    8e4e:	8a2a                	mv	s4,a0
    8e50:	84ae                	mv	s1,a1
    8e52:	2d89                	jal	94a4 <_malloc_usable_size_r>
    8e54:	892a                	mv	s2,a0
    8e56:	00856663          	bltu	a0,s0,8e62 <_realloc_r+0x54>
    8e5a:	00155793          	srl	a5,a0,0x1
    8e5e:	fc87efe3          	bltu	a5,s0,8e3c <_realloc_r+0x2e>
    8e62:	85a2                	mv	a1,s0
    8e64:	8552                	mv	a0,s4
    8e66:	ed7ff0ef          	jal	8d3c <_malloc_r>
    8e6a:	89aa                	mv	s3,a0
    8e6c:	e119                	bnez	a0,8e72 <_realloc_r+0x64>
    8e6e:	84ce                	mv	s1,s3
    8e70:	b7f1                	j	8e3c <_realloc_r+0x2e>
    8e72:	8622                	mv	a2,s0
    8e74:	00897363          	bgeu	s2,s0,8e7a <_realloc_r+0x6c>
    8e78:	864a                	mv	a2,s2
    8e7a:	85a6                	mv	a1,s1
    8e7c:	854e                	mv	a0,s3
    8e7e:	b96f90ef          	jal	2214 <memcpy>
    8e82:	85a6                	mv	a1,s1
    8e84:	8552                	mv	a0,s4
    8e86:	e15ff0ef          	jal	8c9a <_free_r>
    8e8a:	b7d5                	j	8e6e <_realloc_r+0x60>

00008e8c <__ssputs_r>:
    8e8c:	1101                	add	sp,sp,-32
    8e8e:	c84a                	sw	s2,16(sp)
    8e90:	0085a903          	lw	s2,8(a1)
    8e94:	cc22                	sw	s0,24(sp)
    8e96:	c64e                	sw	s3,12(sp)
    8e98:	c256                	sw	s5,4(sp)
    8e9a:	c05a                	sw	s6,0(sp)
    8e9c:	ce06                	sw	ra,28(sp)
    8e9e:	ca26                	sw	s1,20(sp)
    8ea0:	c452                	sw	s4,8(sp)
    8ea2:	0005aa83          	lw	s5,0(a1)
    8ea6:	842e                	mv	s0,a1
    8ea8:	8b32                	mv	s6,a2
    8eaa:	89b6                	mv	s3,a3
    8eac:	0726e963          	bltu	a3,s2,8f1e <__ssputs_r+0x92>
    8eb0:	00c59783          	lh	a5,12(a1)
    8eb4:	4807f713          	and	a4,a5,1152
    8eb8:	c32d                	beqz	a4,8f1a <__ssputs_r+0x8e>
    8eba:	4858                	lw	a4,20(s0)
    8ebc:	448d                	li	s1,3
    8ebe:	498c                	lw	a1,16(a1)
    8ec0:	02e484b3          	mul	s1,s1,a4
    8ec4:	4709                	li	a4,2
    8ec6:	40ba8ab3          	sub	s5,s5,a1
    8eca:	8a2a                	mv	s4,a0
    8ecc:	02e4c4b3          	div	s1,s1,a4
    8ed0:	00168713          	add	a4,a3,1
    8ed4:	9756                	add	a4,a4,s5
    8ed6:	00e4f363          	bgeu	s1,a4,8edc <__ssputs_r+0x50>
    8eda:	84ba                	mv	s1,a4
    8edc:	4007f793          	and	a5,a5,1024
    8ee0:	c7bd                	beqz	a5,8f4e <__ssputs_r+0xc2>
    8ee2:	85a6                	mv	a1,s1
    8ee4:	8552                	mv	a0,s4
    8ee6:	e57ff0ef          	jal	8d3c <_malloc_r>
    8eea:	892a                	mv	s2,a0
    8eec:	c93d                	beqz	a0,8f62 <__ssputs_r+0xd6>
    8eee:	480c                	lw	a1,16(s0)
    8ef0:	8656                	mv	a2,s5
    8ef2:	b22f90ef          	jal	2214 <memcpy>
    8ef6:	00c45783          	lhu	a5,12(s0)
    8efa:	b7f7f793          	and	a5,a5,-1153
    8efe:	0807e793          	or	a5,a5,128
    8f02:	00f41623          	sh	a5,12(s0)
    8f06:	01242823          	sw	s2,16(s0)
    8f0a:	c844                	sw	s1,20(s0)
    8f0c:	9956                	add	s2,s2,s5
    8f0e:	415484b3          	sub	s1,s1,s5
    8f12:	01242023          	sw	s2,0(s0)
    8f16:	c404                	sw	s1,8(s0)
    8f18:	894e                	mv	s2,s3
    8f1a:	0129f363          	bgeu	s3,s2,8f20 <__ssputs_r+0x94>
    8f1e:	894e                	mv	s2,s3
    8f20:	4008                	lw	a0,0(s0)
    8f22:	864a                	mv	a2,s2
    8f24:	85da                	mv	a1,s6
    8f26:	b14f90ef          	jal	223a <memmove>
    8f2a:	441c                	lw	a5,8(s0)
    8f2c:	4501                	li	a0,0
    8f2e:	412787b3          	sub	a5,a5,s2
    8f32:	c41c                	sw	a5,8(s0)
    8f34:	401c                	lw	a5,0(s0)
    8f36:	97ca                	add	a5,a5,s2
    8f38:	c01c                	sw	a5,0(s0)
    8f3a:	40f2                	lw	ra,28(sp)
    8f3c:	4462                	lw	s0,24(sp)
    8f3e:	44d2                	lw	s1,20(sp)
    8f40:	4942                	lw	s2,16(sp)
    8f42:	49b2                	lw	s3,12(sp)
    8f44:	4a22                	lw	s4,8(sp)
    8f46:	4a92                	lw	s5,4(sp)
    8f48:	4b02                	lw	s6,0(sp)
    8f4a:	6105                	add	sp,sp,32
    8f4c:	8082                	ret
    8f4e:	8626                	mv	a2,s1
    8f50:	8552                	mv	a0,s4
    8f52:	ebdff0ef          	jal	8e0e <_realloc_r>
    8f56:	892a                	mv	s2,a0
    8f58:	f55d                	bnez	a0,8f06 <__ssputs_r+0x7a>
    8f5a:	480c                	lw	a1,16(s0)
    8f5c:	8552                	mv	a0,s4
    8f5e:	d3dff0ef          	jal	8c9a <_free_r>
    8f62:	47b1                	li	a5,12
    8f64:	00fa2023          	sw	a5,0(s4)
    8f68:	00c45783          	lhu	a5,12(s0)
    8f6c:	557d                	li	a0,-1
    8f6e:	0407e793          	or	a5,a5,64
    8f72:	00f41623          	sh	a5,12(s0)
    8f76:	b7d1                	j	8f3a <__ssputs_r+0xae>

00008f78 <_svfiprintf_r>:
    8f78:	00c5d783          	lhu	a5,12(a1)
    8f7c:	7171                	add	sp,sp,-176
    8f7e:	d522                	sw	s0,168(sp)
    8f80:	d326                	sw	s1,164(sp)
    8f82:	d14a                	sw	s2,160(sp)
    8f84:	cd52                	sw	s4,152(sp)
    8f86:	d706                	sw	ra,172(sp)
    8f88:	cf4e                	sw	s3,156(sp)
    8f8a:	cb56                	sw	s5,148(sp)
    8f8c:	c95a                	sw	s6,144(sp)
    8f8e:	c75e                	sw	s7,140(sp)
    8f90:	c562                	sw	s8,136(sp)
    8f92:	c366                	sw	s9,132(sp)
    8f94:	c16a                	sw	s10,128(sp)
    8f96:	deee                	sw	s11,124(sp)
    8f98:	0807f793          	and	a5,a5,128
    8f9c:	8a2a                	mv	s4,a0
    8f9e:	892e                	mv	s2,a1
    8fa0:	84b2                	mv	s1,a2
    8fa2:	8436                	mv	s0,a3
    8fa4:	c3b9                	beqz	a5,8fea <_svfiprintf_r+0x72>
    8fa6:	499c                	lw	a5,16(a1)
    8fa8:	e3a9                	bnez	a5,8fea <_svfiprintf_r+0x72>
    8faa:	04000593          	li	a1,64
    8fae:	d8fff0ef          	jal	8d3c <_malloc_r>
    8fb2:	00a92023          	sw	a0,0(s2)
    8fb6:	00a92823          	sw	a0,16(s2)
    8fba:	e505                	bnez	a0,8fe2 <_svfiprintf_r+0x6a>
    8fbc:	47b1                	li	a5,12
    8fbe:	00fa2023          	sw	a5,0(s4)
    8fc2:	557d                	li	a0,-1
    8fc4:	50ba                	lw	ra,172(sp)
    8fc6:	542a                	lw	s0,168(sp)
    8fc8:	549a                	lw	s1,164(sp)
    8fca:	590a                	lw	s2,160(sp)
    8fcc:	49fa                	lw	s3,156(sp)
    8fce:	4a6a                	lw	s4,152(sp)
    8fd0:	4ada                	lw	s5,148(sp)
    8fd2:	4b4a                	lw	s6,144(sp)
    8fd4:	4bba                	lw	s7,140(sp)
    8fd6:	4c2a                	lw	s8,136(sp)
    8fd8:	4c9a                	lw	s9,132(sp)
    8fda:	4d0a                	lw	s10,128(sp)
    8fdc:	5df6                	lw	s11,124(sp)
    8fde:	614d                	add	sp,sp,176
    8fe0:	8082                	ret
    8fe2:	04000793          	li	a5,64
    8fe6:	00f92a23          	sw	a5,20(s2)
    8fea:	02000793          	li	a5,32
    8fee:	02f104a3          	sb	a5,41(sp)
    8ff2:	6a91                	lui	s5,0x4
    8ff4:	03000793          	li	a5,48
    8ff8:	d202                	sw	zero,36(sp)
    8ffa:	02f10523          	sb	a5,42(sp)
    8ffe:	c622                	sw	s0,12(sp)
    9000:	02500c93          	li	s9,37
    9004:	6b29                	lui	s6,0xa
    9006:	6ba9                	lui	s7,0xa
    9008:	6d29                	lui	s10,0xa
    900a:	6c25                	lui	s8,0x9
    900c:	7e4a8a93          	add	s5,s5,2020 # 47e4 <_printf_float>
    9010:	8426                	mv	s0,s1
    9012:	00044783          	lbu	a5,0(s0)
    9016:	c399                	beqz	a5,901c <_svfiprintf_r+0xa4>
    9018:	0b979063          	bne	a5,s9,90b8 <_svfiprintf_r+0x140>
    901c:	40940db3          	sub	s11,s0,s1
    9020:	00940e63          	beq	s0,s1,903c <_svfiprintf_r+0xc4>
    9024:	86ee                	mv	a3,s11
    9026:	8626                	mv	a2,s1
    9028:	85ca                	mv	a1,s2
    902a:	8552                	mv	a0,s4
    902c:	e61ff0ef          	jal	8e8c <__ssputs_r>
    9030:	57fd                	li	a5,-1
    9032:	18f50b63          	beq	a0,a5,91c8 <_svfiprintf_r+0x250>
    9036:	5792                	lw	a5,36(sp)
    9038:	97ee                	add	a5,a5,s11
    903a:	d23e                	sw	a5,36(sp)
    903c:	00044783          	lbu	a5,0(s0)
    9040:	18078463          	beqz	a5,91c8 <_svfiprintf_r+0x250>
    9044:	57fd                	li	a5,-1
    9046:	00140493          	add	s1,s0,1
    904a:	c802                	sw	zero,16(sp)
    904c:	ce02                	sw	zero,28(sp)
    904e:	ca3e                	sw	a5,20(sp)
    9050:	cc02                	sw	zero,24(sp)
    9052:	040109a3          	sb	zero,83(sp)
    9056:	d482                	sw	zero,104(sp)
    9058:	4d85                	li	s11,1
    905a:	0004c583          	lbu	a1,0(s1)
    905e:	4615                	li	a2,5
    9060:	dc0b0513          	add	a0,s6,-576 # 9dc0 <s_wdgs+0x174>
    9064:	8ceff0ef          	jal	8132 <memchr>
    9068:	47c2                	lw	a5,16(sp)
    906a:	00148413          	add	s0,s1,1
    906e:	e539                	bnez	a0,90bc <_svfiprintf_r+0x144>
    9070:	0107f713          	and	a4,a5,16
    9074:	c709                	beqz	a4,907e <_svfiprintf_r+0x106>
    9076:	02000713          	li	a4,32
    907a:	04e109a3          	sb	a4,83(sp)
    907e:	0087f713          	and	a4,a5,8
    9082:	c709                	beqz	a4,908c <_svfiprintf_r+0x114>
    9084:	02b00713          	li	a4,43
    9088:	04e109a3          	sb	a4,83(sp)
    908c:	0004c683          	lbu	a3,0(s1)
    9090:	02a00713          	li	a4,42
    9094:	02e68d63          	beq	a3,a4,90ce <_svfiprintf_r+0x156>
    9098:	47f2                	lw	a5,28(sp)
    909a:	8426                	mv	s0,s1
    909c:	4681                	li	a3,0
    909e:	4625                	li	a2,9
    90a0:	4529                	li	a0,10
    90a2:	00044703          	lbu	a4,0(s0)
    90a6:	00140593          	add	a1,s0,1
    90aa:	fd070713          	add	a4,a4,-48
    90ae:	06e67663          	bgeu	a2,a4,911a <_svfiprintf_r+0x1a2>
    90b2:	c695                	beqz	a3,90de <_svfiprintf_r+0x166>
    90b4:	ce3e                	sw	a5,28(sp)
    90b6:	a025                	j	90de <_svfiprintf_r+0x166>
    90b8:	0405                	add	s0,s0,1
    90ba:	bfa1                	j	9012 <_svfiprintf_r+0x9a>
    90bc:	dc0b0713          	add	a4,s6,-576
    90c0:	8d19                	sub	a0,a0,a4
    90c2:	00ad9533          	sll	a0,s11,a0
    90c6:	8fc9                	or	a5,a5,a0
    90c8:	c83e                	sw	a5,16(sp)
    90ca:	84a2                	mv	s1,s0
    90cc:	b779                	j	905a <_svfiprintf_r+0xe2>
    90ce:	4732                	lw	a4,12(sp)
    90d0:	00470693          	add	a3,a4,4
    90d4:	4318                	lw	a4,0(a4)
    90d6:	c636                	sw	a3,12(sp)
    90d8:	02074a63          	bltz	a4,910c <_svfiprintf_r+0x194>
    90dc:	ce3a                	sw	a4,28(sp)
    90de:	00044703          	lbu	a4,0(s0)
    90e2:	02e00793          	li	a5,46
    90e6:	04f71f63          	bne	a4,a5,9144 <_svfiprintf_r+0x1cc>
    90ea:	00144703          	lbu	a4,1(s0)
    90ee:	02a00793          	li	a5,42
    90f2:	02f71a63          	bne	a4,a5,9126 <_svfiprintf_r+0x1ae>
    90f6:	47b2                	lw	a5,12(sp)
    90f8:	0409                	add	s0,s0,2
    90fa:	00478713          	add	a4,a5,4
    90fe:	439c                	lw	a5,0(a5)
    9100:	c63a                	sw	a4,12(sp)
    9102:	0007d363          	bgez	a5,9108 <_svfiprintf_r+0x190>
    9106:	57fd                	li	a5,-1
    9108:	ca3e                	sw	a5,20(sp)
    910a:	a82d                	j	9144 <_svfiprintf_r+0x1cc>
    910c:	40e00733          	neg	a4,a4
    9110:	0027e793          	or	a5,a5,2
    9114:	ce3a                	sw	a4,28(sp)
    9116:	c83e                	sw	a5,16(sp)
    9118:	b7d9                	j	90de <_svfiprintf_r+0x166>
    911a:	02a787b3          	mul	a5,a5,a0
    911e:	842e                	mv	s0,a1
    9120:	4685                	li	a3,1
    9122:	97ba                	add	a5,a5,a4
    9124:	bfbd                	j	90a2 <_svfiprintf_r+0x12a>
    9126:	0405                	add	s0,s0,1
    9128:	ca02                	sw	zero,20(sp)
    912a:	4681                	li	a3,0
    912c:	4781                	li	a5,0
    912e:	4625                	li	a2,9
    9130:	4529                	li	a0,10
    9132:	00044703          	lbu	a4,0(s0)
    9136:	00140593          	add	a1,s0,1
    913a:	fd070713          	add	a4,a4,-48
    913e:	04e67f63          	bgeu	a2,a4,919c <_svfiprintf_r+0x224>
    9142:	f2f9                	bnez	a3,9108 <_svfiprintf_r+0x190>
    9144:	00044583          	lbu	a1,0(s0)
    9148:	460d                	li	a2,3
    914a:	dc8b8513          	add	a0,s7,-568 # 9dc8 <s_wdgs+0x17c>
    914e:	fe5fe0ef          	jal	8132 <memchr>
    9152:	cd01                	beqz	a0,916a <_svfiprintf_r+0x1f2>
    9154:	dc8b8793          	add	a5,s7,-568
    9158:	8d1d                	sub	a0,a0,a5
    915a:	47c2                	lw	a5,16(sp)
    915c:	04000713          	li	a4,64
    9160:	00a71733          	sll	a4,a4,a0
    9164:	8fd9                	or	a5,a5,a4
    9166:	0405                	add	s0,s0,1
    9168:	c83e                	sw	a5,16(sp)
    916a:	00044583          	lbu	a1,0(s0)
    916e:	4619                	li	a2,6
    9170:	dccd0513          	add	a0,s10,-564 # 9dcc <s_wdgs+0x180>
    9174:	00140493          	add	s1,s0,1
    9178:	02b10423          	sb	a1,40(sp)
    917c:	fb7fe0ef          	jal	8132 <memchr>
    9180:	cd21                	beqz	a0,91d8 <_svfiprintf_r+0x260>
    9182:	020a9763          	bnez	s5,91b0 <_svfiprintf_r+0x238>
    9186:	4742                	lw	a4,16(sp)
    9188:	47b2                	lw	a5,12(sp)
    918a:	10077713          	and	a4,a4,256
    918e:	cf09                	beqz	a4,91a8 <_svfiprintf_r+0x230>
    9190:	0791                	add	a5,a5,4
    9192:	c63e                	sw	a5,12(sp)
    9194:	5792                	lw	a5,36(sp)
    9196:	97ce                	add	a5,a5,s3
    9198:	d23e                	sw	a5,36(sp)
    919a:	bd9d                	j	9010 <_svfiprintf_r+0x98>
    919c:	02a787b3          	mul	a5,a5,a0
    91a0:	842e                	mv	s0,a1
    91a2:	4685                	li	a3,1
    91a4:	97ba                	add	a5,a5,a4
    91a6:	b771                	j	9132 <_svfiprintf_r+0x1ba>
    91a8:	079d                	add	a5,a5,7
    91aa:	9be1                	and	a5,a5,-8
    91ac:	07a1                	add	a5,a5,8
    91ae:	b7d5                	j	9192 <_svfiprintf_r+0x21a>
    91b0:	0078                	add	a4,sp,12
    91b2:	e8cc0693          	add	a3,s8,-372 # 8e8c <__ssputs_r>
    91b6:	864a                	mv	a2,s2
    91b8:	080c                	add	a1,sp,16
    91ba:	8552                	mv	a0,s4
    91bc:	e28fb0ef          	jal	47e4 <_printf_float>
    91c0:	57fd                	li	a5,-1
    91c2:	89aa                	mv	s3,a0
    91c4:	fcf518e3          	bne	a0,a5,9194 <_svfiprintf_r+0x21c>
    91c8:	00c95783          	lhu	a5,12(s2)
    91cc:	0407f793          	and	a5,a5,64
    91d0:	de0799e3          	bnez	a5,8fc2 <_svfiprintf_r+0x4a>
    91d4:	5512                	lw	a0,36(sp)
    91d6:	b3fd                	j	8fc4 <_svfiprintf_r+0x4c>
    91d8:	0078                	add	a4,sp,12
    91da:	e8cc0693          	add	a3,s8,-372
    91de:	864a                	mv	a2,s2
    91e0:	080c                	add	a1,sp,16
    91e2:	8552                	mv	a0,s4
    91e4:	bbffb0ef          	jal	4da2 <_printf_i>
    91e8:	bfe1                	j	91c0 <_svfiprintf_r+0x248>

000091ea <_sbrk_r>:
    91ea:	1141                	add	sp,sp,-16
    91ec:	c422                	sw	s0,8(sp)
    91ee:	c226                	sw	s1,4(sp)
    91f0:	842a                	mv	s0,a0
    91f2:	852e                	mv	a0,a1
    91f4:	c606                	sw	ra,12(sp)
    91f6:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    91fa:	a8cfb0ef          	jal	4486 <_sbrk>
    91fe:	57fd                	li	a5,-1
    9200:	00f51663          	bne	a0,a5,920c <_sbrk_r+0x22>
    9204:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    9208:	c391                	beqz	a5,920c <_sbrk_r+0x22>
    920a:	c01c                	sw	a5,0(s0)
    920c:	40b2                	lw	ra,12(sp)
    920e:	4422                	lw	s0,8(sp)
    9210:	4492                	lw	s1,4(sp)
    9212:	0141                	add	sp,sp,16
    9214:	8082                	ret

00009216 <_raise_r>:
    9216:	1101                	add	sp,sp,-32
    9218:	cc22                	sw	s0,24(sp)
    921a:	ce06                	sw	ra,28(sp)
    921c:	47fd                	li	a5,31
    921e:	842a                	mv	s0,a0
    9220:	00b7f963          	bgeu	a5,a1,9232 <_raise_r+0x1c>
    9224:	47d9                	li	a5,22
    9226:	c11c                	sw	a5,0(a0)
    9228:	557d                	li	a0,-1
    922a:	40f2                	lw	ra,28(sp)
    922c:	4462                	lw	s0,24(sp)
    922e:	6105                	add	sp,sp,32
    9230:	8082                	ret
    9232:	417c                	lw	a5,68(a0)
    9234:	862e                	mv	a2,a1
    9236:	c791                	beqz	a5,9242 <_raise_r+0x2c>
    9238:	00259713          	sll	a4,a1,0x2
    923c:	97ba                	add	a5,a5,a4
    923e:	4398                	lw	a4,0(a5)
    9240:	eb19                	bnez	a4,9256 <_raise_r+0x40>
    9242:	8522                	mv	a0,s0
    9244:	c632                	sw	a2,12(sp)
    9246:	209d                	jal	92ac <_getpid_r>
    9248:	85aa                	mv	a1,a0
    924a:	8522                	mv	a0,s0
    924c:	4462                	lw	s0,24(sp)
    924e:	4632                	lw	a2,12(sp)
    9250:	40f2                	lw	ra,28(sp)
    9252:	6105                	add	sp,sp,32
    9254:	a035                	j	9280 <_kill_r>
    9256:	4685                	li	a3,1
    9258:	00d70d63          	beq	a4,a3,9272 <_raise_r+0x5c>
    925c:	56fd                	li	a3,-1
    925e:	00d71663          	bne	a4,a3,926a <_raise_r+0x54>
    9262:	47d9                	li	a5,22
    9264:	c11c                	sw	a5,0(a0)
    9266:	4505                	li	a0,1
    9268:	b7c9                	j	922a <_raise_r+0x14>
    926a:	0007a023          	sw	zero,0(a5)
    926e:	852e                	mv	a0,a1
    9270:	9702                	jalr	a4
    9272:	4501                	li	a0,0
    9274:	bf5d                	j	922a <_raise_r+0x14>

00009276 <raise>:
    9276:	85aa                	mv	a1,a0
    9278:	9cc1a503          	lw	a0,-1588(gp) # 11501cc <_impure_ptr>
    927c:	f9bff06f          	j	9216 <_raise_r>

00009280 <_kill_r>:
    9280:	1141                	add	sp,sp,-16
    9282:	c422                	sw	s0,8(sp)
    9284:	c226                	sw	s1,4(sp)
    9286:	842a                	mv	s0,a0
    9288:	852e                	mv	a0,a1
    928a:	85b2                	mv	a1,a2
    928c:	c606                	sw	ra,12(sp)
    928e:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    9292:	24d9                	jal	9558 <_kill>
    9294:	57fd                	li	a5,-1
    9296:	00f51663          	bne	a0,a5,92a2 <_kill_r+0x22>
    929a:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    929e:	c391                	beqz	a5,92a2 <_kill_r+0x22>
    92a0:	c01c                	sw	a5,0(s0)
    92a2:	40b2                	lw	ra,12(sp)
    92a4:	4422                	lw	s0,8(sp)
    92a6:	4492                	lw	s1,4(sp)
    92a8:	0141                	add	sp,sp,16
    92aa:	8082                	ret

000092ac <_getpid_r>:
    92ac:	a461                	j	9534 <_getpid>

000092ae <nan>:
    92ae:	67a9                	lui	a5,0xa
    92b0:	3507a503          	lw	a0,848(a5) # a350 <_global_impure_ptr+0x88>
    92b4:	3547a583          	lw	a1,852(a5)
    92b8:	8082                	ret

000092ba <__sread>:
    92ba:	1141                	add	sp,sp,-16
    92bc:	c422                	sw	s0,8(sp)
    92be:	842e                	mv	s0,a1
    92c0:	00e59583          	lh	a1,14(a1)
    92c4:	c606                	sw	ra,12(sp)
    92c6:	2acd                	jal	94b8 <_read_r>
    92c8:	00054963          	bltz	a0,92da <__sread+0x20>
    92cc:	487c                	lw	a5,84(s0)
    92ce:	97aa                	add	a5,a5,a0
    92d0:	c87c                	sw	a5,84(s0)
    92d2:	40b2                	lw	ra,12(sp)
    92d4:	4422                	lw	s0,8(sp)
    92d6:	0141                	add	sp,sp,16
    92d8:	8082                	ret
    92da:	00c45783          	lhu	a5,12(s0)
    92de:	777d                	lui	a4,0xfffff
    92e0:	177d                	add	a4,a4,-1 # ffffefff <__share_mem_end__+0xfee7efff>
    92e2:	8ff9                	and	a5,a5,a4
    92e4:	00f41623          	sh	a5,12(s0)
    92e8:	b7ed                	j	92d2 <__sread+0x18>

000092ea <__swrite>:
    92ea:	00c5d783          	lhu	a5,12(a1)
    92ee:	1101                	add	sp,sp,-32
    92f0:	cc22                	sw	s0,24(sp)
    92f2:	ca26                	sw	s1,20(sp)
    92f4:	c84a                	sw	s2,16(sp)
    92f6:	c64e                	sw	s3,12(sp)
    92f8:	ce06                	sw	ra,28(sp)
    92fa:	1007f793          	and	a5,a5,256
    92fe:	84aa                	mv	s1,a0
    9300:	842e                	mv	s0,a1
    9302:	8932                	mv	s2,a2
    9304:	89b6                	mv	s3,a3
    9306:	c791                	beqz	a5,9312 <__swrite+0x28>
    9308:	00e59583          	lh	a1,14(a1)
    930c:	4689                	li	a3,2
    930e:	4601                	li	a2,0
    9310:	228d                	jal	9472 <_lseek_r>
    9312:	00c45783          	lhu	a5,12(s0)
    9316:	777d                	lui	a4,0xfffff
    9318:	177d                	add	a4,a4,-1 # ffffefff <__share_mem_end__+0xfee7efff>
    931a:	8ff9                	and	a5,a5,a4
    931c:	00e41583          	lh	a1,14(s0)
    9320:	00f41623          	sh	a5,12(s0)
    9324:	4462                	lw	s0,24(sp)
    9326:	40f2                	lw	ra,28(sp)
    9328:	86ce                	mv	a3,s3
    932a:	864a                	mv	a2,s2
    932c:	49b2                	lw	s3,12(sp)
    932e:	4942                	lw	s2,16(sp)
    9330:	8526                	mv	a0,s1
    9332:	44d2                	lw	s1,20(sp)
    9334:	6105                	add	sp,sp,32
    9336:	a069                	j	93c0 <_write_r>

00009338 <__sseek>:
    9338:	1141                	add	sp,sp,-16
    933a:	c422                	sw	s0,8(sp)
    933c:	842e                	mv	s0,a1
    933e:	00e59583          	lh	a1,14(a1)
    9342:	c606                	sw	ra,12(sp)
    9344:	223d                	jal	9472 <_lseek_r>
    9346:	577d                	li	a4,-1
    9348:	00c45783          	lhu	a5,12(s0)
    934c:	00e51b63          	bne	a0,a4,9362 <__sseek+0x2a>
    9350:	777d                	lui	a4,0xfffff
    9352:	177d                	add	a4,a4,-1 # ffffefff <__share_mem_end__+0xfee7efff>
    9354:	8ff9                	and	a5,a5,a4
    9356:	00f41623          	sh	a5,12(s0)
    935a:	40b2                	lw	ra,12(sp)
    935c:	4422                	lw	s0,8(sp)
    935e:	0141                	add	sp,sp,16
    9360:	8082                	ret
    9362:	6705                	lui	a4,0x1
    9364:	8fd9                	or	a5,a5,a4
    9366:	00f41623          	sh	a5,12(s0)
    936a:	c868                	sw	a0,84(s0)
    936c:	b7fd                	j	935a <__sseek+0x22>

0000936e <__sclose>:
    936e:	00e59583          	lh	a1,14(a1)
    9372:	a8bd                	j	93f0 <_close_r>

00009374 <strncmp>:
    9374:	c605                	beqz	a2,939c <strncmp+0x28>
    9376:	167d                	add	a2,a2,-1
    9378:	4701                	li	a4,0
    937a:	00e507b3          	add	a5,a0,a4
    937e:	00e586b3          	add	a3,a1,a4
    9382:	0007c783          	lbu	a5,0(a5)
    9386:	0006c683          	lbu	a3,0(a3)
    938a:	00d79663          	bne	a5,a3,9396 <strncmp+0x22>
    938e:	00c70463          	beq	a4,a2,9396 <strncmp+0x22>
    9392:	0705                	add	a4,a4,1 # 1001 <__adddf3+0x4a7>
    9394:	f3fd                	bnez	a5,937a <strncmp+0x6>
    9396:	40d78533          	sub	a0,a5,a3
    939a:	8082                	ret
    939c:	4501                	li	a0,0
    939e:	8082                	ret

000093a0 <__ascii_wctomb>:
    93a0:	cd91                	beqz	a1,93bc <__ascii_wctomb+0x1c>
    93a2:	0ff00793          	li	a5,255
    93a6:	00c7f763          	bgeu	a5,a2,93b4 <__ascii_wctomb+0x14>
    93aa:	08a00793          	li	a5,138
    93ae:	c11c                	sw	a5,0(a0)
    93b0:	557d                	li	a0,-1
    93b2:	8082                	ret
    93b4:	00c58023          	sb	a2,0(a1)
    93b8:	4505                	li	a0,1
    93ba:	8082                	ret
    93bc:	4501                	li	a0,0
    93be:	8082                	ret

000093c0 <_write_r>:
    93c0:	1141                	add	sp,sp,-16
    93c2:	c422                	sw	s0,8(sp)
    93c4:	c226                	sw	s1,4(sp)
    93c6:	842a                	mv	s0,a0
    93c8:	852e                	mv	a0,a1
    93ca:	85b2                	mv	a1,a2
    93cc:	8636                	mv	a2,a3
    93ce:	c606                	sw	ra,12(sp)
    93d0:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    93d4:	972fb0ef          	jal	4546 <_write>
    93d8:	57fd                	li	a5,-1
    93da:	00f51663          	bne	a0,a5,93e6 <_write_r+0x26>
    93de:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    93e2:	c391                	beqz	a5,93e6 <_write_r+0x26>
    93e4:	c01c                	sw	a5,0(s0)
    93e6:	40b2                	lw	ra,12(sp)
    93e8:	4422                	lw	s0,8(sp)
    93ea:	4492                	lw	s1,4(sp)
    93ec:	0141                	add	sp,sp,16
    93ee:	8082                	ret

000093f0 <_close_r>:
    93f0:	1141                	add	sp,sp,-16
    93f2:	c422                	sw	s0,8(sp)
    93f4:	c226                	sw	s1,4(sp)
    93f6:	842a                	mv	s0,a0
    93f8:	852e                	mv	a0,a1
    93fa:	c606                	sw	ra,12(sp)
    93fc:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    9400:	20e5                	jal	94e8 <_close>
    9402:	57fd                	li	a5,-1
    9404:	00f51663          	bne	a0,a5,9410 <_close_r+0x20>
    9408:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    940c:	c391                	beqz	a5,9410 <_close_r+0x20>
    940e:	c01c                	sw	a5,0(s0)
    9410:	40b2                	lw	ra,12(sp)
    9412:	4422                	lw	s0,8(sp)
    9414:	4492                	lw	s1,4(sp)
    9416:	0141                	add	sp,sp,16
    9418:	8082                	ret

0000941a <_fstat_r>:
    941a:	1141                	add	sp,sp,-16
    941c:	c422                	sw	s0,8(sp)
    941e:	c226                	sw	s1,4(sp)
    9420:	842a                	mv	s0,a0
    9422:	852e                	mv	a0,a1
    9424:	85b2                	mv	a1,a2
    9426:	c606                	sw	ra,12(sp)
    9428:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    942c:	9b4fb0ef          	jal	45e0 <_fstat>
    9430:	57fd                	li	a5,-1
    9432:	00f51663          	bne	a0,a5,943e <_fstat_r+0x24>
    9436:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    943a:	c391                	beqz	a5,943e <_fstat_r+0x24>
    943c:	c01c                	sw	a5,0(s0)
    943e:	40b2                	lw	ra,12(sp)
    9440:	4422                	lw	s0,8(sp)
    9442:	4492                	lw	s1,4(sp)
    9444:	0141                	add	sp,sp,16
    9446:	8082                	ret

00009448 <_isatty_r>:
    9448:	1141                	add	sp,sp,-16
    944a:	c422                	sw	s0,8(sp)
    944c:	c226                	sw	s1,4(sp)
    944e:	842a                	mv	s0,a0
    9450:	852e                	mv	a0,a1
    9452:	c606                	sw	ra,12(sp)
    9454:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    9458:	20c5                	jal	9538 <_isatty>
    945a:	57fd                	li	a5,-1
    945c:	00f51663          	bne	a0,a5,9468 <_isatty_r+0x20>
    9460:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    9464:	c391                	beqz	a5,9468 <_isatty_r+0x20>
    9466:	c01c                	sw	a5,0(s0)
    9468:	40b2                	lw	ra,12(sp)
    946a:	4422                	lw	s0,8(sp)
    946c:	4492                	lw	s1,4(sp)
    946e:	0141                	add	sp,sp,16
    9470:	8082                	ret

00009472 <_lseek_r>:
    9472:	1141                	add	sp,sp,-16
    9474:	c422                	sw	s0,8(sp)
    9476:	c226                	sw	s1,4(sp)
    9478:	842a                	mv	s0,a0
    947a:	852e                	mv	a0,a1
    947c:	85b2                	mv	a1,a2
    947e:	8636                	mv	a2,a3
    9480:	c606                	sw	ra,12(sp)
    9482:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    9486:	20dd                	jal	956c <_lseek>
    9488:	57fd                	li	a5,-1
    948a:	00f51663          	bne	a0,a5,9496 <_lseek_r+0x24>
    948e:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    9492:	c391                	beqz	a5,9496 <_lseek_r+0x24>
    9494:	c01c                	sw	a5,0(s0)
    9496:	40b2                	lw	ra,12(sp)
    9498:	4422                	lw	s0,8(sp)
    949a:	4492                	lw	s1,4(sp)
    949c:	0141                	add	sp,sp,16
    949e:	8082                	ret

000094a0 <__malloc_lock>:
    94a0:	8082                	ret

000094a2 <__malloc_unlock>:
    94a2:	8082                	ret

000094a4 <_malloc_usable_size_r>:
    94a4:	ffc5a783          	lw	a5,-4(a1)
    94a8:	ffc78513          	add	a0,a5,-4
    94ac:	0007d563          	bgez	a5,94b6 <_malloc_usable_size_r+0x12>
    94b0:	95aa                	add	a1,a1,a0
    94b2:	419c                	lw	a5,0(a1)
    94b4:	953e                	add	a0,a0,a5
    94b6:	8082                	ret

000094b8 <_read_r>:
    94b8:	1141                	add	sp,sp,-16
    94ba:	c422                	sw	s0,8(sp)
    94bc:	c226                	sw	s1,4(sp)
    94be:	842a                	mv	s0,a0
    94c0:	852e                	mv	a0,a1
    94c2:	85b2                	mv	a1,a2
    94c4:	8636                	mv	a2,a3
    94c6:	c606                	sw	ra,12(sp)
    94c8:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    94cc:	8eefb0ef          	jal	45ba <_read>
    94d0:	57fd                	li	a5,-1
    94d2:	00f51663          	bne	a0,a5,94de <_read_r+0x26>
    94d6:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    94da:	c391                	beqz	a5,94de <_read_r+0x26>
    94dc:	c01c                	sw	a5,0(s0)
    94de:	40b2                	lw	ra,12(sp)
    94e0:	4422                	lw	s0,8(sp)
    94e2:	4492                	lw	s1,4(sp)
    94e4:	0141                	add	sp,sp,16
    94e6:	8082                	ret

000094e8 <_close>:
    94e8:	1141                	add	sp,sp,-16
    94ea:	c606                	sw	ra,12(sp)
    94ec:	c422                	sw	s0,8(sp)
    94ee:	03900893          	li	a7,57
    94f2:	00000073          	ecall
    94f6:	842a                	mv	s0,a0
    94f8:	00055863          	bgez	a0,9508 <_close+0x20>
    94fc:	40800433          	neg	s0,s0
    9500:	92afb0ef          	jal	462a <__errno>
    9504:	c100                	sw	s0,0(a0)
    9506:	547d                	li	s0,-1
    9508:	40b2                	lw	ra,12(sp)
    950a:	8522                	mv	a0,s0
    950c:	4422                	lw	s0,8(sp)
    950e:	0141                	add	sp,sp,16
    9510:	8082                	ret

00009512 <_exit>:
    9512:	05d00893          	li	a7,93
    9516:	00000073          	ecall
    951a:	00055c63          	bgez	a0,9532 <_exit+0x20>
    951e:	1141                	add	sp,sp,-16
    9520:	c422                	sw	s0,8(sp)
    9522:	842a                	mv	s0,a0
    9524:	c606                	sw	ra,12(sp)
    9526:	40800433          	neg	s0,s0
    952a:	900fb0ef          	jal	462a <__errno>
    952e:	c100                	sw	s0,0(a0)
    9530:	a001                	j	9530 <_exit+0x1e>
    9532:	a001                	j	9532 <_exit+0x20>

00009534 <_getpid>:
    9534:	4505                	li	a0,1
    9536:	8082                	ret

00009538 <_isatty>:
    9538:	7159                	add	sp,sp,-112
    953a:	002c                	add	a1,sp,8
    953c:	d686                	sw	ra,108(sp)
    953e:	8a2fb0ef          	jal	45e0 <_fstat>
    9542:	57fd                	li	a5,-1
    9544:	00f50863          	beq	a0,a5,9554 <_isatty+0x1c>
    9548:	4532                	lw	a0,12(sp)
    954a:	8135                	srl	a0,a0,0xd
    954c:	8905                	and	a0,a0,1
    954e:	50b6                	lw	ra,108(sp)
    9550:	6165                	add	sp,sp,112
    9552:	8082                	ret
    9554:	4501                	li	a0,0
    9556:	bfe5                	j	954e <_isatty+0x16>

00009558 <_kill>:
    9558:	1141                	add	sp,sp,-16
    955a:	c606                	sw	ra,12(sp)
    955c:	8cefb0ef          	jal	462a <__errno>
    9560:	40b2                	lw	ra,12(sp)
    9562:	47d9                	li	a5,22
    9564:	c11c                	sw	a5,0(a0)
    9566:	557d                	li	a0,-1
    9568:	0141                	add	sp,sp,16
    956a:	8082                	ret

0000956c <_lseek>:
    956c:	1141                	add	sp,sp,-16
    956e:	c606                	sw	ra,12(sp)
    9570:	c422                	sw	s0,8(sp)
    9572:	03e00893          	li	a7,62
    9576:	00000073          	ecall
    957a:	842a                	mv	s0,a0
    957c:	00055863          	bgez	a0,958c <_lseek+0x20>
    9580:	40800433          	neg	s0,s0
    9584:	8a6fb0ef          	jal	462a <__errno>
    9588:	c100                	sw	s0,0(a0)
    958a:	547d                	li	s0,-1
    958c:	40b2                	lw	ra,12(sp)
    958e:	8522                	mv	a0,s0
    9590:	4422                	lw	s0,8(sp)
    9592:	0141                	add	sp,sp,16
    9594:	8082                	ret
    9596:	0000                	unimp
    9598:	6e6e                	.insn	2, 0x6e6e
    959a:	7070                	.insn	2, 0x7070
    959c:	7070                	.insn	2, 0x7070
    959e:	7272                	.insn	2, 0x7272
    95a0:	7272                	.insn	2, 0x7272
    95a2:	7474                	.insn	2, 0x7474
    95a4:	7474                	.insn	2, 0x7474
    95a6:	7676                	.insn	2, 0x7676
    95a8:	7876                	.insn	2, 0x7876
    95aa:	7878                	.insn	2, 0x7878
    95ac:	7a78                	.insn	2, 0x7a78
    95ae:	7a7a                	.insn	2, 0x7a7a
    95b0:	7c7a                	.insn	2, 0x7c7a
    95b2:	7c7c                	.insn	2, 0x7c7c
    95b4:	7e7e                	.insn	2, 0x7e7e
    95b6:	7e7e                	.insn	2, 0x7e7e
    95b8:	3d3d                	jal	93f6 <_close_r+0x6>
    95ba:	3d3d                	jal	93f8 <_close_r+0x8>
    95bc:	3d3d                	jal	93fa <_close_r+0xa>
    95be:	3d3d                	jal	93fc <_close_r+0xc>
    95c0:	3d3d                	jal	93fe <_close_r+0xe>
    95c2:	3d3d                	jal	9400 <_close_r+0x10>
    95c4:	3d3d                	jal	9402 <_close_r+0x12>
    95c6:	3d3d                	jal	9404 <_close_r+0x14>
    95c8:	3d3d                	jal	9406 <_close_r+0x16>
    95ca:	3d3d                	jal	9408 <_close_r+0x18>
    95cc:	3d3d                	jal	940a <_close_r+0x1a>
    95ce:	3d3d                	jal	940c <_close_r+0x1c>
    95d0:	3d3d                	jal	940e <_close_r+0x1e>
    95d2:	3d3d                	jal	9410 <_close_r+0x20>
    95d4:	3d3d                	jal	9412 <_close_r+0x22>
    95d6:	000a                	c.slli	zero,0x2
    95d8:	7068                	.insn	2, 0x7068
    95da:	366d                	jal	9184 <_svfiprintf_r+0x20c>
    95dc:	65303537          	lui	a0,0x65303
    95e0:	6b76                	.insn	2, 0x6b76
    95e2:	696d                	lui	s2,0x1b
    95e4:	696e                	.insn	2, 0x696e
    95e6:	0000                	unimp
    95e8:	2520                	.insn	2, 0x2520
    95ea:	6c632073          	csrs	0x6c6,t1
    95ee:	206b636f          	jal	t1,bf7f4 <_stack+0x377f4>
    95f2:	6d6d7573          	csrrc	a0,0x6d6,26
    95f6:	7261                	lui	tp,0xffff8
    95f8:	0a79                	add	s4,s4,30
    95fa:	0000                	unimp
    95fc:	30757063          	bgeu	a0,t2,98fc <_lseek+0x390>
    9600:	093a                	sll	s2,s2,0xe
    9602:	2009                	jal	9604 <_lseek+0x98>
    9604:	6c25                	lui	s8,0x9
    9606:	4875                	li	a6,29
    9608:	0a7a                	sll	s4,s4,0x1e
    960a:	0000                	unimp
    960c:	31757063          	bgeu	a0,s7,990c <_lseek+0x3a0>
    9610:	093a                	sll	s2,s2,0xe
    9612:	2009                	jal	9614 <_lseek+0xa8>
    9614:	6c25                	lui	s8,0x9
    9616:	4875                	li	a6,29
    9618:	0a7a                	sll	s4,s4,0x1e
    961a:	0000                	unimp
    961c:	7861                	lui	a6,0xffff8
    961e:	3069                	jal	8ea8 <__ssputs_r+0x1c>
    9620:	093a                	sll	s2,s2,0xe
    9622:	2009                	jal	9624 <_lseek+0xb8>
    9624:	6c25                	lui	s8,0x9
    9626:	4875                	li	a6,29
    9628:	0a7a                	sll	s4,s4,0x1e
    962a:	0000                	unimp
    962c:	7861                	lui	a6,0xffff8
    962e:	3169                	jal	92b8 <nan+0xa>
    9630:	093a                	sll	s2,s2,0xe
    9632:	2009                	jal	9634 <_lseek+0xc8>
    9634:	6c25                	lui	s8,0x9
    9636:	4875                	li	a6,29
    9638:	0a7a                	sll	s4,s4,0x1e
    963a:	0000                	unimp
    963c:	7861                	lui	a6,0xffff8
    963e:	3269                	jal	8fc8 <_svfiprintf_r+0x50>
    9640:	093a                	sll	s2,s2,0xe
    9642:	2009                	jal	9644 <_lseek+0xd8>
    9644:	6c25                	lui	s8,0x9
    9646:	4875                	li	a6,29
    9648:	0a7a                	sll	s4,s4,0x1e
    964a:	0000                	unimp
    964c:	6861                	lui	a6,0x18
    964e:	3a62                	.insn	2, 0x3a62
    9650:	0909                	add	s2,s2,2 # 1b002 <__fast_load_addr__+0x10aa2>
    9652:	2520                	.insn	2, 0x2520
    9654:	756c                	.insn	2, 0x756c
    9656:	7a48                	.insn	2, 0x7a48
    9658:	000a                	c.slli	zero,0x2
    965a:	0000                	unimp
    965c:	636d                	lui	t1,0x1b
    965e:	7468                	.insn	2, 0x7468
    9660:	726d                	lui	tp,0xffffb
    9662:	3a30                	.insn	2, 0x3a30
    9664:	2009                	jal	9666 <_lseek+0xfa>
    9666:	6c25                	lui	s8,0x9
    9668:	4875                	li	a6,29
    966a:	0a7a                	sll	s4,s4,0x1e
    966c:	0000                	unimp
    966e:	0000                	unimp
    9670:	636d                	lui	t1,0x1b
    9672:	7468                	.insn	2, 0x7468
    9674:	726d                	lui	tp,0xffffb
    9676:	3a31                	jal	8f92 <_svfiprintf_r+0x1a>
    9678:	2009                	jal	967a <_lseek+0x10e>
    967a:	6c25                	lui	s8,0x9
    967c:	4875                	li	a6,29
    967e:	0a7a                	sll	s4,s4,0x1e
    9680:	0000                	unimp
    9682:	0000                	unimp
    9684:	7078                	.insn	2, 0x7078
    9686:	3069                	jal	8f10 <__ssputs_r+0x84>
    9688:	093a                	sll	s2,s2,0xe
    968a:	2009                	jal	968c <_lseek+0x120>
    968c:	6c25                	lui	s8,0x9
    968e:	4875                	li	a6,29
    9690:	0a7a                	sll	s4,s4,0x1e
    9692:	0000                	unimp
    9694:	7078                	.insn	2, 0x7078
    9696:	3169                	jal	9320 <__swrite+0x36>
    9698:	093a                	sll	s2,s2,0xe
    969a:	2009                	jal	969c <_lseek+0x130>
    969c:	6c25                	lui	s8,0x9
    969e:	4875                	li	a6,29
    96a0:	0a7a                	sll	s4,s4,0x1e
    96a2:	0000                	unimp
    96a4:	6566                	.insn	2, 0x6566
    96a6:	636d                	lui	t1,0x1b
    96a8:	093a                	sll	s2,s2,0xe
    96aa:	2009                	jal	96ac <_lseek+0x140>
    96ac:	6c25                	lui	s8,0x9
    96ae:	4875                	li	a6,29
    96b0:	0a7a                	sll	s4,s4,0x1e
    96b2:	0000                	unimp
    96b4:	2e31                	jal	99d0 <_lseek+0x464>
    96b6:	3031                	jal	8ec2 <__ssputs_r+0x36>
    96b8:	302e                	.insn	2, 0x302e
    96ba:	0000                	unimp
    96bc:	7068                	.insn	2, 0x7068
    96be:	5f6d                	li	t5,-5
    96c0:	3a6b6473          	csrrs	s0,0x3a6,22
    96c4:	2520                	.insn	2, 0x2520
    96c6:	00000a73          	.insn	4, 0x0a73
    96ca:	0000                	unimp
    96cc:	7325                	lui	t1,0xfffe9
    96ce:	0000                	unimp
    96d0:	2d0a                	.insn	2, 0x2d0a
    96d2:	2d2d                	jal	9d0c <s_wdgs+0xc0>
    96d4:	2d2d                	jal	9d0e <s_wdgs+0xc2>
    96d6:	2d2d                	jal	9d10 <s_wdgs+0xc4>
    96d8:	2d2d                	jal	9d12 <s_wdgs+0xc6>
    96da:	2d2d                	jal	9d14 <s_wdgs+0xc8>
    96dc:	2d2d                	jal	9d16 <s_wdgs+0xca>
    96de:	2d2d                	jal	9d18 <s_wdgs+0xcc>
    96e0:	2d2d                	jal	9d1a <s_wdgs+0xce>
    96e2:	2d2d                	jal	9d1c <s_wdgs+0xd0>
    96e4:	2d2d                	jal	9d1e <s_wdgs+0xd2>
    96e6:	2d2d                	jal	9d20 <s_wdgs+0xd4>
    96e8:	2d2d                	jal	9d22 <s_wdgs+0xd6>
    96ea:	2d2d                	jal	9d24 <s_wdgs+0xd8>
    96ec:	2d2d                	jal	9d26 <s_wdgs+0xda>
    96ee:	2d2d                	jal	9d28 <s_wdgs+0xdc>
    96f0:	2d2d                	jal	9d2a <s_wdgs+0xde>
    96f2:	2d2d                	jal	9d2c <s_wdgs+0xe0>
    96f4:	2d2d                	jal	9d2e <s_wdgs+0xe2>
    96f6:	2d2d                	jal	9d30 <s_wdgs+0xe4>
    96f8:	2d2d                	jal	9d32 <s_wdgs+0xe6>
    96fa:	2d2d                	jal	9d34 <s_wdgs+0xe8>
    96fc:	2d2d                	jal	9d36 <s_wdgs+0xea>
    96fe:	2d2d                	jal	9d38 <s_wdgs+0xec>
    9700:	2d2d                	jal	9d3a <s_wdgs+0xee>
    9702:	2d2d                	jal	9d3c <s_wdgs+0xf0>
    9704:	2d2d                	jal	9d3e <s_wdgs+0xf2>
    9706:	2d2d                	jal	9d40 <s_wdgs+0xf4>
    9708:	2d2d                	jal	9d42 <s_wdgs+0xf6>
    970a:	2d2d                	jal	9d44 <s_wdgs+0xf8>
    970c:	2d2d                	jal	9d46 <s_wdgs+0xfa>
    970e:	2d2d                	jal	9d48 <s_wdgs+0xfc>
    9710:	2d2d                	jal	9d4a <s_wdgs+0xfe>
    9712:	2d2d                	jal	9d4c <s_wdgs+0x100>
    9714:	2d2d                	jal	9d4e <s_wdgs+0x102>
    9716:	0a2d                	add	s4,s4,11
    9718:	2424                	.insn	2, 0x2424
    971a:	205c                	.insn	2, 0x205c
    971c:	2020                	.insn	2, 0x2020
    971e:	2424                	.insn	2, 0x2424
    9720:	205c                	.insn	2, 0x205c
    9722:	2424                	.insn	2, 0x2424
    9724:	2424                	.insn	2, 0x2424
    9726:	2424                	.insn	2, 0x2424
    9728:	5c24                	lw	s1,120(s0)
    972a:	2020                	.insn	2, 0x2020
    972c:	2424                	.insn	2, 0x2424
    972e:	205c                	.insn	2, 0x205c
    9730:	2020                	.insn	2, 0x2020
    9732:	2020                	.insn	2, 0x2020
    9734:	2420                	.insn	2, 0x2420
    9736:	5c24                	lw	s1,120(s0)
    9738:	2420                	.insn	2, 0x2420
    973a:	5c24                	lw	s1,120(s0)
    973c:	240a                	.insn	2, 0x240a
    973e:	2024                	.insn	2, 0x2024
    9740:	207c                	.insn	2, 0x207c
    9742:	2420                	.insn	2, 0x2420
    9744:	2024                	.insn	2, 0x2024
    9746:	247c                	.insn	2, 0x247c
    9748:	2024                	.insn	2, 0x2024
    974a:	5f20                	lw	s0,120(a4)
    974c:	245f 5c24 2420      	.insn	6, 0x24205c24245f
    9752:	2424                	.insn	2, 0x2424
    9754:	205c                	.insn	2, 0x205c
    9756:	2020                	.insn	2, 0x2020
    9758:	2420                	.insn	2, 0x2420
    975a:	2424                	.insn	2, 0x2424
    975c:	7c20                	.insn	2, 0x7c20
    975e:	5f5c                	lw	a5,60(a4)
    9760:	7c5f 240a 2024      	.insn	6, 0x2024240a7c5f
    9766:	207c                	.insn	2, 0x207c
    9768:	2420                	.insn	2, 0x2420
    976a:	2024                	.insn	2, 0x2024
    976c:	247c                	.insn	2, 0x247c
    976e:	2024                	.insn	2, 0x2024
    9770:	207c                	.insn	2, 0x207c
    9772:	2420                	.insn	2, 0x2420
    9774:	2024                	.insn	2, 0x2024
    9776:	247c                	.insn	2, 0x247c
    9778:	2424                	.insn	2, 0x2424
    977a:	5c24                	lw	s1,120(s0)
    977c:	2020                	.insn	2, 0x2020
    977e:	2424                	.insn	2, 0x2424
    9780:	2424                	.insn	2, 0x2424
    9782:	7c20                	.insn	2, 0x7c20
    9784:	2424                	.insn	2, 0x2424
    9786:	205c                	.insn	2, 0x205c
    9788:	2420                	.insn	2, 0x2420
    978a:	2424                	.insn	2, 0x2424
    978c:	2424                	.insn	2, 0x2424
    978e:	2424                	.insn	2, 0x2424
    9790:	205c                	.insn	2, 0x205c
    9792:	2420                	.insn	2, 0x2420
    9794:	2424                	.insn	2, 0x2424
    9796:	2424                	.insn	2, 0x2424
    9798:	5c24                	lw	s1,120(s0)
    979a:	2020                	.insn	2, 0x2020
    979c:	2420                	.insn	2, 0x2420
    979e:	2424                	.insn	2, 0x2424
    97a0:	2424                	.insn	2, 0x2424
    97a2:	5c24                	lw	s1,120(s0)
    97a4:	240a                	.insn	2, 0x240a
    97a6:	2424                	.insn	2, 0x2424
    97a8:	2424                	.insn	2, 0x2424
    97aa:	2424                	.insn	2, 0x2424
    97ac:	2024                	.insn	2, 0x2024
    97ae:	247c                	.insn	2, 0x247c
    97b0:	2424                	.insn	2, 0x2424
    97b2:	2424                	.insn	2, 0x2424
    97b4:	2424                	.insn	2, 0x2424
    97b6:	2020                	.insn	2, 0x2020
    97b8:	247c                	.insn	2, 0x247c
    97ba:	5c24                	lw	s1,120(s0)
    97bc:	2424                	.insn	2, 0x2424
    97be:	245c                	.insn	2, 0x245c
    97c0:	2024                	.insn	2, 0x2024
    97c2:	2424                	.insn	2, 0x2424
    97c4:	7c20                	.insn	2, 0x7c20
    97c6:	2424                	.insn	2, 0x2424
    97c8:	7c20                	.insn	2, 0x7c20
    97ca:	2424                	.insn	2, 0x2424
    97cc:	2020                	.insn	2, 0x2020
    97ce:	5f5f 5f5f 7c5f      	.insn	6, 0x7c5f5f5f5f5f
    97d4:	2424                	.insn	2, 0x2424
    97d6:	2020                	.insn	2, 0x2020
    97d8:	5f5f 2424 205c      	.insn	6, 0x205c24245f5f
    97de:	2424                	.insn	2, 0x2424
    97e0:	2020                	.insn	2, 0x2020
    97e2:	5f5f 2424 0a5c      	.insn	6, 0x0a5c24245f5f
    97e8:	2424                	.insn	2, 0x2424
    97ea:	2020                	.insn	2, 0x2020
    97ec:	5f5f 2424 7c20      	.insn	6, 0x7c2024245f5f
    97f2:	2424                	.insn	2, 0x2424
    97f4:	2020                	.insn	2, 0x2020
    97f6:	5f5f 5f5f 202f      	.insn	6, 0x202f5f5f5f5f
    97fc:	2424                	.insn	2, 0x2424
    97fe:	5c20                	lw	s0,120(s0)
    9800:	2424                	.insn	2, 0x2424
    9802:	2024                	.insn	2, 0x2024
    9804:	2420                	.insn	2, 0x2420
    9806:	2024                	.insn	2, 0x2024
    9808:	247c                	.insn	2, 0x247c
    980a:	2024                	.insn	2, 0x2024
    980c:	247c                	.insn	2, 0x247c
    980e:	2024                	.insn	2, 0x2024
    9810:	2020202f          	amoxor.w	zero,sp,(zero)
    9814:	2020                	.insn	2, 0x2020
    9816:	2420                	.insn	2, 0x2420
    9818:	2024                	.insn	2, 0x2024
    981a:	207c                	.insn	2, 0x207c
    981c:	5c20                	lw	s0,120(s0)
    981e:	5f5f 247c 2024      	.insn	6, 0x2024247c5f5f
    9824:	2420202f          	amoxor.w.aq	zero,sp,(zero)
    9828:	2024                	.insn	2, 0x2024
    982a:	0a7c                	add	a5,sp,284
    982c:	2424                	.insn	2, 0x2424
    982e:	7c20                	.insn	2, 0x7c20
    9830:	2020                	.insn	2, 0x2020
    9832:	2424                	.insn	2, 0x2424
    9834:	7c20                	.insn	2, 0x7c20
    9836:	2424                	.insn	2, 0x2424
    9838:	7c20                	.insn	2, 0x7c20
    983a:	2020                	.insn	2, 0x2020
    983c:	2020                	.insn	2, 0x2020
    983e:	2020                	.insn	2, 0x2020
    9840:	2424                	.insn	2, 0x2424
    9842:	7c20                	.insn	2, 0x7c20
    9844:	245c                	.insn	2, 0x245c
    9846:	2020                	.insn	2, 0x2020
    9848:	2024242f          	amoxor.w	s0,sp,(s0)
    984c:	247c                	.insn	2, 0x247c
    984e:	2024                	.insn	2, 0x2024
    9850:	247c                	.insn	2, 0x247c
    9852:	2024                	.insn	2, 0x2024
    9854:	207c                	.insn	2, 0x207c
    9856:	2020                	.insn	2, 0x2020
    9858:	2020                	.insn	2, 0x2020
    985a:	2420                	.insn	2, 0x2420
    985c:	2024                	.insn	2, 0x2024
    985e:	207c                	.insn	2, 0x207c
    9860:	2020                	.insn	2, 0x2020
    9862:	2020                	.insn	2, 0x2020
    9864:	2420                	.insn	2, 0x2420
    9866:	2024                	.insn	2, 0x2024
    9868:	207c                	.insn	2, 0x207c
    986a:	2420                	.insn	2, 0x2420
    986c:	2024                	.insn	2, 0x2024
    986e:	0a7c                	add	a5,sp,284
    9870:	2424                	.insn	2, 0x2424
    9872:	7c20                	.insn	2, 0x7c20
    9874:	2020                	.insn	2, 0x2020
    9876:	2424                	.insn	2, 0x2424
    9878:	7c20                	.insn	2, 0x7c20
    987a:	2424                	.insn	2, 0x2424
    987c:	7c20                	.insn	2, 0x7c20
    987e:	2020                	.insn	2, 0x2020
    9880:	2020                	.insn	2, 0x2020
    9882:	2020                	.insn	2, 0x2020
    9884:	2424                	.insn	2, 0x2424
    9886:	7c20                	.insn	2, 0x7c20
    9888:	5c20                	lw	s0,120(s0)
    988a:	2f5f 2420 2024      	.insn	6, 0x202424202f5f
    9890:	247c                	.insn	2, 0x247c
    9892:	2024                	.insn	2, 0x2024
    9894:	5c7c                	lw	a5,124(s0)
    9896:	2424                	.insn	2, 0x2424
    9898:	2424                	.insn	2, 0x2424
    989a:	2424                	.insn	2, 0x2424
    989c:	5c24                	lw	s1,120(s0)
    989e:	2420                	.insn	2, 0x2420
    98a0:	2024                	.insn	2, 0x2024
    98a2:	207c                	.insn	2, 0x207c
    98a4:	2020                	.insn	2, 0x2020
    98a6:	2020                	.insn	2, 0x2020
    98a8:	5c20                	lw	s0,120(s0)
    98aa:	2424                	.insn	2, 0x2424
    98ac:	2424                	.insn	2, 0x2424
    98ae:	2424                	.insn	2, 0x2424
    98b0:	2020                	.insn	2, 0x2020
    98b2:	0a7c                	add	a5,sp,284
    98b4:	5f5c                	lw	a5,60(a4)
    98b6:	7c5f 2020 5f5c      	.insn	6, 0x5f5c20207c5f
    98bc:	7c5f 5f5c 7c5f      	.insn	6, 0x7c5f5f5c7c5f
    98c2:	2020                	.insn	2, 0x2020
    98c4:	2020                	.insn	2, 0x2020
    98c6:	2020                	.insn	2, 0x2020
    98c8:	5f5c                	lw	a5,60(a4)
    98ca:	7c5f 2020 2020      	.insn	6, 0x202020207c5f
    98d0:	5c20                	lw	s0,120(s0)
    98d2:	5f5f 5c7c 5f5f      	.insn	6, 0x5f5f5c7c5f5f
    98d8:	207c                	.insn	2, 0x207c
    98da:	5f5c                	lw	a5,60(a4)
    98dc:	5f5f 5f5f 5f5f      	.insn	6, 0x5f5f5f5f5f5f
    98e2:	5c7c                	lw	a5,124(s0)
    98e4:	5f5f 207c 2020      	.insn	6, 0x2020207c5f5f
    98ea:	2020                	.insn	2, 0x2020
    98ec:	2020                	.insn	2, 0x2020
    98ee:	5f5c                	lw	a5,60(a4)
    98f0:	5f5f 5f5f 2f5f      	.insn	6, 0x2f5f5f5f5f5f
    98f6:	2d0a                	.insn	2, 0x2d0a
    98f8:	2d2d                	jal	9f32 <s_wdgs+0x2e6>
    98fa:	2d2d                	jal	9f34 <s_wdgs+0x2e8>
    98fc:	2d2d                	jal	9f36 <s_wdgs+0x2ea>
    98fe:	2d2d                	jal	9f38 <s_wdgs+0x2ec>
    9900:	2d2d                	jal	9f3a <s_wdgs+0x2ee>
    9902:	2d2d                	jal	9f3c <s_wdgs+0x2f0>
    9904:	2d2d                	jal	9f3e <s_wdgs+0x2f2>
    9906:	2d2d                	jal	9f40 <s_wdgs+0x2f4>
    9908:	2d2d                	jal	9f42 <s_wdgs+0x2f6>
    990a:	2d2d                	jal	9f44 <s_wdgs+0x2f8>
    990c:	2d2d                	jal	9f46 <s_wdgs+0x2fa>
    990e:	2d2d                	jal	9f48 <s_wdgs+0x2fc>
    9910:	2d2d                	jal	9f4a <s_wdgs+0x2fe>
    9912:	2d2d                	jal	9f4c <s_wdgs+0x300>
    9914:	2d2d                	jal	9f4e <s_wdgs+0x302>
    9916:	2d2d                	jal	9f50 <s_wdgs+0x304>
    9918:	2d2d                	jal	9f52 <s_wdgs+0x306>
    991a:	2d2d                	jal	9f54 <s_wdgs+0x308>
    991c:	2d2d                	jal	9f56 <s_wdgs+0x30a>
    991e:	2d2d                	jal	9f58 <s_wdgs+0x30c>
    9920:	2d2d                	jal	9f5a <s_wdgs+0x30e>
    9922:	2d2d                	jal	9f5c <s_wdgs+0x310>
    9924:	2d2d                	jal	9f5e <s_wdgs+0x312>
    9926:	2d2d                	jal	9f60 <s_wdgs+0x314>
    9928:	2d2d                	jal	9f62 <s_wdgs+0x316>
    992a:	2d2d                	jal	9f64 <s_wdgs+0x318>
    992c:	2d2d                	jal	9f66 <s_wdgs+0x31a>
    992e:	2d2d                	jal	9f68 <s_wdgs+0x31c>
    9930:	2d2d                	jal	9f6a <s_wdgs+0x31e>
    9932:	2d2d                	jal	9f6c <s_wdgs+0x320>
    9934:	2d2d                	jal	9f6e <s_wdgs+0x322>
    9936:	2d2d                	jal	9f70 <s_wdgs+0x324>
    9938:	2d2d                	jal	9f72 <s_wdgs+0x326>
    993a:	2d2d                	jal	9f74 <s_wdgs+0x328>
    993c:	0a2d                	add	s4,s4,11
    993e:	0000                	unimp
    9940:	204b4c43          	.insn	4, 0x204b4c43
    9944:	7369                	lui	t1,0xffffa
    9946:	6c20                	.insn	2, 0x6c20
    9948:	202c776f          	jal	a4,d0b4a <_stack+0x48b4a>
    994c:	6c70                	.insn	2, 0x6c70
    994e:	6165                	add	sp,sp,112
    9950:	70206573          	csrrs	a0,0x702,0
    9954:	7265776f          	jal	a4,6107a <__fast_load_addr__+0x56b1a>
    9958:	6320                	.insn	2, 0x6320
    995a:	6379                	lui	t1,0x1e
    995c:	656c                	.insn	2, 0x656c
    995e:	7420                	.insn	2, 0x7420
    9960:	6568                	.insn	2, 0x6568
    9962:	6220                	.insn	2, 0x6220
    9964:	6472616f          	jal	sp,307aa <__fast_load_addr__+0x2624a>
    9968:	000a                	c.slli	zero,0x2
    996a:	0000                	unimp
    996c:	20414453          	.insn	4, 0x20414453
    9970:	7369                	lui	t1,0xffffa
    9972:	6c20                	.insn	2, 0x6c20
    9974:	202c776f          	jal	a4,d0b76 <_stack+0x48b76>
    9978:	7274                	.insn	2, 0x7274
    997a:	2079                	jal	9a08 <_lseek+0x49c>
    997c:	6f74                	.insn	2, 0x6f74
    997e:	6920                	.insn	2, 0x6920
    9980:	65757373          	csrrc	t1,hviprio2h,10
    9984:	4920                	lw	s0,80(a0)
    9986:	4332                	lw	t1,12(sp)
    9988:	6220                	.insn	2, 0x6220
    998a:	7375                	lui	t1,0xffffd
    998c:	6320                	.insn	2, 0x6320
    998e:	656c                	.insn	2, 0x656c
    9990:	7261                	lui	tp,0xffff8
    9992:	000a                	c.slli	zero,0x2
    9994:	3249                	jal	9316 <__swrite+0x2c>
    9996:	75622043          	.insn	4, 0x75622043
    999a:	73692073          	csrs	mhpmevent22h,s2
    999e:	7220                	.insn	2, 0x7220
    99a0:	6165                	add	sp,sp,112
    99a2:	7964                	.insn	2, 0x7964
    99a4:	000a                	c.slli	zero,0x2
    99a6:	0000                	unimp
    99a8:	3249                	jal	932a <__swrite+0x40>
    99aa:	75622043          	.insn	4, 0x75622043
    99ae:	73692073          	csrs	mhpmevent22h,s2
    99b2:	6320                	.insn	2, 0x6320
    99b4:	656c                	.insn	2, 0x656c
    99b6:	7261                	lui	tp,0xffff8
    99b8:	6465                	lui	s0,0x19
    99ba:	000a                	c.slli	zero,0x2
    99bc:	6166                	.insn	2, 0x6166
    99be:	6c69                	lui	s8,0x1a
    99c0:	6465                	lui	s0,0x19
    99c2:	7420                	.insn	2, 0x7420
    99c4:	6e69206f          	j	9c0aa <_stack+0x140aa>
    99c8:	7469                	lui	s0,0xffffa
    99ca:	6169                	add	sp,sp,208
    99cc:	696c                	.insn	2, 0x696c
    99ce:	657a                	.insn	2, 0x657a
    99d0:	6920                	.insn	2, 0x6920
    99d2:	6332                	.insn	2, 0x6332
    99d4:	3020                	.insn	2, 0x3020
    99d6:	2578                	.insn	2, 0x2578
    99d8:	786c                	.insn	2, 0x786c
    99da:	000a                	c.slli	zero,0x2
    99dc:	6c28                	.insn	2, 0x6c28
    99de:	6e65                	lui	t3,0x19
    99e0:	20687467          	.insn	4, 0x20687467
    99e4:	2026                	.insn	2, 0x2026
    99e6:	6c28                	.insn	2, 0x6c28
    99e8:	6e65                	lui	t3,0x19
    99ea:	20687467          	.insn	4, 0x20687467
    99ee:	202d                	jal	9a18 <_lseek+0x4ac>
    99f0:	5531                	li	a0,-20
    99f2:	2929                	jal	9e0c <s_wdgs+0x1c0>
    99f4:	3d20                	.insn	2, 0x3d20
    99f6:	203d                	jal	9a24 <_lseek+0x4b8>
    99f8:	5530                	lw	a2,104(a0)
    99fa:	0000                	unimp
    99fc:	3a46                	.insn	2, 0x3a46
    99fe:	4d50482f          	.insn	4, 0x4d50482f
    9a02:	4d5f 5543 732f      	.insn	6, 0x732f55434d5f
    9a08:	6b64                	.insn	2, 0x6b64
    9a0a:	655f 766e 6d2d      	.insn	6, 0x6d2d766e655f
    9a10:	6961                	lui	s2,0x18
    9a12:	2f6e                	.insn	2, 0x2f6e
    9a14:	7068                	.insn	2, 0x7068
    9a16:	5f6d                	li	t5,-5
    9a18:	2f6b6473          	csrrs	s0,0x2f6,22
    9a1c:	6f62                	.insn	2, 0x6f62
    9a1e:	7261                	lui	tp,0xffff8
    9a20:	7364                	.insn	2, 0x7364
    9a22:	6d70682f          	.insn	4, 0x6d70682f
    9a26:	3736                	.insn	2, 0x3736
    9a28:	3035                	jal	9254 <_raise_r+0x3e>
    9a2a:	7665                	lui	a2,0xffff9
    9a2c:	6e696d6b          	.insn	4, 0x6e696d6b
    9a30:	2f69                	jal	a1ca <p05.0+0x2>
    9a32:	6f62                	.insn	2, 0x6f62
    9a34:	7261                	lui	tp,0xffff8
    9a36:	2e64                	.insn	2, 0x2e64
    9a38:	00000063          	beqz	zero,9a38 <_lseek+0x4cc>
    9a3c:	7328                	.insn	2, 0x7328
    9a3e:	6174                	.insn	2, 0x6174
    9a40:	7472                	.insn	2, 0x7472
    9a42:	615f 6464 2072      	.insn	6, 0x20726464615f
    9a48:	2026                	.insn	2, 0x2026
    9a4a:	6c28                	.insn	2, 0x6c28
    9a4c:	6e65                	lui	t3,0x19
    9a4e:	20687467          	.insn	4, 0x20687467
    9a52:	202d                	jal	9a7c <_lseek+0x510>
    9a54:	5531                	li	a0,-20
    9a56:	2929                	jal	9e70 <s_wdgs+0x224>
    9a58:	3d20                	.insn	2, 0x3d20
    9a5a:	203d                	jal	9a88 <_lseek+0x51c>
    9a5c:	5530                	lw	a2,104(a0)
    9a5e:	0000                	unimp
    9a60:	6146                	.insn	2, 0x6146
    9a62:	6c69                	lui	s8,0x1a
    9a64:	6465                	lui	s0,0x19
    9a66:	7420                	.insn	2, 0x7420
    9a68:	6573206f          	j	3c8be <__fast_load_addr__+0x3235e>
    9a6c:	2074                	.insn	2, 0x2074
    9a6e:	6c70                	.insn	2, 0x6c70
    9a70:	306c                	.insn	2, 0x306c
    9a72:	635f 6b6c 2030      	.insn	6, 0x20306b6c635f
    9a78:	6f74                	.insn	2, 0x6f74
    9a7a:	2520                	.insn	2, 0x2520
    9a7c:	646c                	.insn	2, 0x646c
    9a7e:	7a48                	.insn	2, 0x7a48
    9a80:	000a                	c.slli	zero,0x2
	...
    9a8a:	0000                	unimp
    9a8c:	e360                	.insn	2, 0xe360
    9a8e:	4176                	lw	sp,92(sp)
    9a90:	0000                	unimp
    9a92:	0000                	unimp
    9a94:	0000                	unimp
    9a96:	4170                	lw	a2,68(a0)
    9a98:	0000                	unimp
    9a9a:	0000                	unimp
    9a9c:	0000                	unimp
    9a9e:	3fe0                	.insn	2, 0x3fe0
    9aa0:	15c4                	add	s1,sp,740
    9aa2:	0000                	unimp
    9aa4:	1678                	add	a4,sp,812
    9aa6:	0000                	unimp
    9aa8:	15ce                	sll	a1,a1,0x33
    9aaa:	0000                	unimp
    9aac:	1678                	add	a4,sp,812
    9aae:	0000                	unimp
    9ab0:	15d2                	sll	a1,a1,0x34
    9ab2:	0000                	unimp
    9ab4:	1678                	add	a4,sp,812
    9ab6:	0000                	unimp
    9ab8:	15ce                	sll	a1,a1,0x33
    9aba:	0000                	unimp
    9abc:	15c4                	add	s1,sp,740
    9abe:	0000                	unimp
    9ac0:	15c4                	add	s1,sp,740
    9ac2:	0000                	unimp
    9ac4:	15d2                	sll	a1,a1,0x34
    9ac6:	0000                	unimp
    9ac8:	15ce                	sll	a1,a1,0x33
    9aca:	0000                	unimp
    9acc:	15aa                	sll	a1,a1,0x2a
    9ace:	0000                	unimp
    9ad0:	15aa                	sll	a1,a1,0x2a
    9ad2:	0000                	unimp
    9ad4:	15aa                	sll	a1,a1,0x2a
    9ad6:	0000                	unimp
    9ad8:	15d2                	sll	a1,a1,0x34
	...

00009adc <__clz_tab>:
    9adc:	0100 0202 0303 0303 0404 0404 0404 0404     ................
    9aec:	0505 0505 0505 0505 0505 0505 0505 0505     ................
    9afc:	0606 0606 0606 0606 0606 0606 0606 0606     ................
    9b0c:	0606 0606 0606 0606 0606 0606 0606 0606     ................
    9b1c:	0707 0707 0707 0707 0707 0707 0707 0707     ................
    9b2c:	0707 0707 0707 0707 0707 0707 0707 0707     ................
    9b3c:	0707 0707 0707 0707 0707 0707 0707 0707     ................
    9b4c:	0707 0707 0707 0707 0707 0707 0707 0707     ................
    9b5c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b6c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b7c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b8c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b9c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9bac:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9bbc:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9bcc:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9bdc:	2fb8 0000 2fb8 0000 2fb8 0000 2fb8 0000     ./.../.../.../..
    9bec:	2fb8 0000 2fb8 0000 2fb8 0000 2fb8 0000     ./.../.../.../..
    9bfc:	2fb8 0000 2fb8 0000 2fb8 0000 2fb8 0000     ./.../.../.../..
    9c0c:	2fb8 0000 2fb8 0000 2fb8 0000 2fb8 0000     ./.../.../.../..

00009c1c <__func__.0>:
    9c1c:	6f62 7261 5f64 6e69 7469 705f 706d 0000     board_init_pmp..

00009c2c <s_adc_clk_mux_node>:
    9c2c:	0007 0000 0030 0000 0031 0000 0032 0000     ....0...1...2...

00009c3c <s_i2s_clk_mux_node>:
    9c3c:	0007 0000 0033 0000 0034 0000 0035 0000     ....3...4...5...

00009c4c <s_wdgs>:
    9c4c:	0000 f009 4000 f009 8000 f009 c000 f009     .....@..........
    9c5c:	369c 0000 36a4 0000 36ae 0000 36b8 0000     .6...6...6...6..
    9c6c:	36c6 0000 36d2 0000 36da 0000 36e2 0000     .6...6...6...6..
    9c7c:	36ea 0000 36f2 0000 36fa 0000 3702 0000     .6...6...6...7..
    9c8c:	36c0 0000 373e 0000 374a 0000 3758 0000     .6..>7..J7..X7..
    9c9c:	377a 0000 379c 0000 37be 0000 37e0 0000     z7...7...7...7..
    9cac:	37ee 0000 3dda 0000 3dae 0000 3db8 0000     .7...=...=...=..
    9cbc:	3dc2 0000 3dcc 0000 4052 0000 405a 0000     .=...=..R@..Z@..
    9ccc:	4062 0000 406a 0000 4072 0000 407a 0000     b@..j@..r@..z@..
    9cdc:	4082 0000 408a 0000 4092 0000 409a 0000     .@...@...@...@..
    9cec:	40a2 0000 40aa 0000 40b2 0000 40ba 0000     .@...@...@...@..
    9cfc:	40c2 0000 40ca 0000 41c4 0000 41cc 0000     .@...@...A...A..
    9d0c:	41d4 0000 41dc 0000 41e4 0000 41ec 0000     .A...A...A...A..
    9d1c:	41f4 0000 41fc 0000 4204 0000 420c 0000     .A...A...B...B..
    9d2c:	4214 0000 421c 0000 4224 0000 422c 0000     .B...B..$B..,B..
    9d3c:	4234 0000 423c 0000 202c 7566 636e 6974     4B..<B.., functi
    9d4c:	6e6f 203a 0000 0000 7361 6573 7472 6f69     on: ....assertio
    9d5c:	206e 2522 2273 6620 6961 656c 3a64 6620     n "%s" failed: f
    9d6c:	6c69 2065 2522 2273 202c 696c 656e 2520     ile "%s", line %
    9d7c:	2564 2573 0a73 0000 4e49 0046 6e69 0066     d%s%s...INF.inf.
    9d8c:	414e 004e 616e 006e 0030 0000 3130 3332     NAN.nan.0...0123
    9d9c:	3534 3736 3938 4241 4443 4645 0000 0000     456789ABCDEF....
    9dac:	3130 3332 3534 3736 3938 6261 6463 6665     0123456789abcdef
    9dbc:	0000 0000 2d23 2b30 0020 0000 6c68 004c     ....#-0+ ...hlL.
    9dcc:	6665 4567 4746 0000 2565 646c 0000 0000     efgEFG..e%ld....
    9ddc:	666e 0000 6e69 7469 0079 0000 6e61 0000     nf..inity...an..
    9dec:	6e49 6966 696e 7974 0000 0000 614e 004e     Infinity....NaN.
    9dfc:	4552 4e45 2054 616d 6c6c 636f 7320 6375     REENT malloc suc
    9e0c:	6563 6465 6465 0000 682f 6d6f 2f65 7562     ceeded../home/bu
    9e1c:	6c69 6564 2f72 6572 6f70 2f73 6972 6373     ilder/repos/risc
    9e2c:	2d76 6e67 2d75 6f74 6c6f 6863 6961 2f6e     v-gnu-toolchain/
    9e3c:	656e 6c77 6269 6e2f 7765 696c 2f62 696c     newlib/newlib/li
    9e4c:	6362 732f 6474 696c 2f62 7464 616f 632e     bc/stdlib/dtoa.c
    9e5c:	0000 0000 6142 6c6c 636f 7320 6375 6563     ....Balloc succe
    9e6c:	6465 6465 0000 0000 682f 6d6f 2f65 7562     eded..../home/bu
    9e7c:	6c69 6564 2f72 6572 6f70 2f73 6972 6373     ilder/repos/risc
    9e8c:	2d76 6e67 2d75 6f74 6c6f 6863 6961 2f6e     v-gnu-toolchain/
    9e9c:	656e 6c77 6269 6e2f 7765 696c 2f62 696c     newlib/newlib/li
    9eac:	6362 732f 6474 696c 2f62 6467 6f74 2d61     bc/stdlib/gdtoa-
    9ebc:	6567 6874 7865 632e 0000 0000 002e 0000     gethex.c........
    9ecc:	0043 0000 4f50 4953 0058 0000 682f 6d6f     C...POSIX.../hom
    9edc:	2f65 7562 6c69 6564 2f72 6572 6f70 2f73     e/builder/repos/
    9eec:	6972 6373 2d76 6e67 2d75 6f74 6c6f 6863     riscv-gnu-toolch
    9efc:	6961 2f6e 656e 6c77 6269 6e2f 7765 696c     ain/newlib/newli
    9f0c:	2f62 696c 6362 732f 6474 696c 2f62 706d     b/libc/stdlib/mp
    9f1c:	6572 2e63 0063 0000 4e06 0000 4e1c 0000     rec.c....N...N..
    9f2c:	4de0 0000 4de0 0000 4de0 0000 4de0 0000     .M...M...M...M..
    9f3c:	4e1c 0000 4de0 0000 4de0 0000 4de0 0000     .N...M...M...M..
    9f4c:	4de0 0000 4f5a 0000 4e58 0000 4f02 0000     .M..ZO..XN...O..
    9f5c:	4de0 0000 4de0 0000 4f8a 0000 4de0 0000     .M...M...O...M..
    9f6c:	4e58 0000 4de0 0000 4de0 0000 4f0a 0000     XN...M...M...O..
    9f7c:	54d0 0000 538e 0000 538e 0000 538e 0000     .T...S...S...S..
    9f8c:	552e 0000 5506 0000 538e 0000 538e 0000     .U...U...S...S..
    9f9c:	54da 0000 538e 0000 538e 0000 538e 0000     .T...S...S...S..
    9fac:	538e 0000 5496 0000 5486 0000 538e 0000     .S...T...T...S..
    9fbc:	5486 0000 551a 0000 538e 0000 542c 0000     .T...U...S..,T..
    9fcc:	546c 0000 546c 0000 546c 0000 546c 0000     lT..lT..lT..lT..
    9fdc:	546c 0000 546c 0000 546c 0000 546c 0000     lT..lT..lT..lT..
    9fec:	546c 0000 5962 0000 594e 0000 5978 0000     lT..bY..NY..xY..
    9ffc:	597e 0000 5962 0000                         ~Y..bY..

0000a004 <fpinan.0>:
    a004:	0034 0000 fbce ffff 03cb 0000 0001 0000     4...............
    a014:	0000 0000                                   ....

0000a018 <fpi.1>:
    a018:	0035 0000 fbce ffff 03cb 0000 0001 0000     5...............
	...

0000a030 <tinytens>:
    a030:	89bc 97d8 d2b2 3c9c a733 d5a8 f623 3949     .......<3...#.I9
    a040:	a73d 44f4 0ffd 32a5 979d cf8c ba08 255b     =..D...2......[%
    a050:	6f43 64ac 0628 1168                         Co.d(.h.

0000a058 <_ctype_>:
    a058:	2000 2020 2020 2020 2020 2828 2828 2028     .         ((((( 
    a068:	2020 2020 2020 2020 2020 2020 2020 2020                     
    a078:	8820 1010 1010 1010 1010 1010 1010 1010      ...............
    a088:	0410 0404 0404 0404 0404 1004 1010 1010     ................
    a098:	1010 4141 4141 4141 0101 0101 0101 0101     ..AAAAAA........
    a0a8:	0101 0101 0101 0101 0101 0101 1010 1010     ................
    a0b8:	1010 4242 4242 4242 0202 0202 0202 0202     ..BBBBBB........
    a0c8:	0202 0202 0202 0202 0202 0202 1010 1010     ................
    a0d8:	0020 0000 0000 0000 0000 0000 0000 0000      ...............
	...

0000a15c <__sf_fake_stderr>:
	...

0000a17c <__sf_fake_stdout>:
	...

0000a19c <__sf_fake_stdin>:
	...

0000a1bc <_C_numeric_locale>:
    a1bc:	9ec8 0000 9d50 0000 01d0 0115               ....P.......

0000a1c8 <p05.0>:
    a1c8:	0005 0000 0019 0000 007d 0000 0000 0000     ........}.......

0000a1d8 <__mprec_bigtens>:
    a1d8:	8000 37e0 c379 4341 6e17 b505 b8b5 4693     ...7y.AC.n.....F
    a1e8:	f9f5 e93f 4f03 4d38 1d32 f930 7748 5a82     ..?..O8M2.0.Hw.Z
    a1f8:	bf3c 7f73 4fdd 7515                         <.s..O.u

0000a200 <__mprec_tens>:
    a200:	0000 0000 0000 3ff0 0000 0000 0000 4024     .......?......$@
    a210:	0000 0000 0000 4059 0000 0000 4000 408f     ......Y@.....@.@
    a220:	0000 0000 8800 40c3 0000 0000 6a00 40f8     .......@.....j.@
    a230:	0000 0000 8480 412e 0000 0000 12d0 4163     .......A......cA
    a240:	0000 0000 d784 4197 0000 0000 cd65 41cd     .......A....e..A
    a250:	0000 2000 a05f 4202 0000 e800 4876 4237     ... _..B....vH7B
    a260:	0000 a200 1a94 426d 0000 e540 309c 42a2     ......mB..@..0.B
    a270:	0000 1e90 bcc4 42d6 0000 2634 6bf5 430c     .......B..4&.k.C
    a280:	8000 37e0 c379 4341 a000 85d8 3457 4376     ...7y.AC....W4vC
    a290:	c800 674e c16d 43ab 3d00 6091 58e4 43e1     ..Ngm..C.=.`.X.C
    a2a0:	8c40 78b5 af1d 4415 ef50 d6e2 1ae4 444b     @..x...DP.....KD
    a2b0:	d592 064d f0cf 4480 4af6 c7e1 2d02 44b5     ..M....D.J...-.D
    a2c0:	9db4 79d9 7843 44ea                         ...yCx.D

0000a2c8 <_global_impure_ptr>:
    a2c8:	0000 0115 0000 0000 ffff ffff ffff 7fef     ................
    a2d8:	0000 0000 0000 3fe0 0000 0000 0000 3ff0     .......?.......?
    a2e8:	0000 0000 0000 4000 0000 ffc0 ffff 41df     .......@.......A
    a2f8:	3595 94a0 ffff 3fdf e535 35af 0000 3fe0     .5.....?5..5...?
    a308:	3595 94a0 ffff 3fcf 0000 0000 0000 3950     .5.....?......P9
    a318:	0000 0000 0000 3ff8 4361 636f 87a7 3fd2     .......?aCoc...?
    a328:	c8b3 8b60 8a28 3fc6 79fb 509f 4413 3fd3     ..`.(..?.y.P.D.?
    a338:	0000 0000 0000 4024 0000 0000 0000 401c     ......$@.......@
    a348:	0000 0000 0000 4014 0000 0000 0000 7ff8     .......@........
    a358:	0000 7fc0 0000 0000                         ........
