
F:/HPM_MCU/sdk_env-main/hpm_sdk/samples/mytest/tran_receTest/core1/hpm6750evkmini_flash_sdram_xip_debug/output/demo.elf:     file format elf32-littleriscv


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
  32:	775020ef          	jal	2fa6 <l1c_ic_enable>
#endif
#ifdef CONFIG_NOT_ENABLE_DCACHE
    call l1c_dc_invalidate_all
    call l1c_dc_disable
#else
    call l1c_dc_enable
  36:	73d020ef          	jal	2f72 <l1c_dc_enable>
    call l1c_dc_invalidate_all
  3a:	79b020ef          	jal	2fd4 <l1c_dc_invalidate_all>

    /*
     * Initialize LMA/VMA sections.
     * Relocation for any sections that need to be copied from LMA to VMA.
     */
    call c_startup
  3e:	4eb020ef          	jal	2d28 <c_startup>
    la t1, __SEGGER_RTL_init_heap
    jalr t1
#endif

    /* Do global constructors */
    call __libc_init_array
  42:	3cd020ef          	jal	2c0e <__libc_init_array>

#ifndef NO_CLEANUP_AT_START
    /* clean up */
    call _clean_up
  46:	437020ef          	jal	2c7c <_clean_up>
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
  56:	6c1020ef          	jal	2f16 <reset_handler>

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
 270:	4bf020ef          	jal	2f2e <mchtmr_isr>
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
 2ac:	487020ef          	jal	2f32 <swi_isr>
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
 2f2:	f3678793          	add	a5,a5,-202 # 2f36 <syscall_handler>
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
 30e:	43b020ef          	jal	2f48 <exception_handler>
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
 35e:	5d5020ef          	jal	3132 <gptmr_check_status>
 362:	87aa                	mv	a5,a0
 364:	cb89                	beqz	a5,376 <board_timer_isr+0x22>
        gptmr_clear_status(BOARD_CALLBACK_TIMER, GPTMR_CH_RLD_STAT_MASK(BOARD_CALLBACK_TIMER_CH));
 366:	45c1                	li	a1,16
 368:	f301c537          	lui	a0,0xf301c
 36c:	5eb020ef          	jal	3156 <gptmr_clear_status>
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
     810:	a8c58593          	add	a1,a1,-1396 # 9a8c <__clz_tab>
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
     a2e:	a8c78793          	add	a5,a5,-1396 # 9a8c <__clz_tab>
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
     af6:	fffe0693          	add	a3,t3,-1 # ffff <__fast_load_addr__+0x5aef>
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
     b3a:	17fd                	add	a5,a5,-1 # ffff <__fast_load_addr__+0x5aef>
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
    11ee:	a5068693          	add	a3,a3,-1456 # 9a50 <_lseek+0x534>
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
    1392:	fff40e13          	add	t3,s0,-1 # ffff <__fast_load_addr__+0x5aef>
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
    13d2:	1ffd                	add	t6,t6,-1 # ffff <__fast_load_addr__+0x5aef>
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
    14dc:	137d                	add	t1,t1,-1 # ffff <__fast_load_addr__+0x5aef>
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
    1738:	fff30e13          	add	t3,t1,-1 # ffff <__fast_load_addr__+0x5aef>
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
    17a8:	fff40f93          	add	t6,s0,-1 # ffff <__fast_load_addr__+0x5aef>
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
    17ea:	fff48413          	add	s0,s1,-1 # ffff <__fast_load_addr__+0x5aef>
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
    18aa:	ff550713          	add	a4,a0,-11 # 7fff5 <__fast_load_addr__+0x75ae5>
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
    18d8:	01578713          	add	a4,a5,21 # 10015 <__fast_load_addr__+0x5b05>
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
    21f6:	a8c70793          	add	a5,a4,-1396 # 9a8c <__clz_tab>
    21fa:	97aa                	add	a5,a5,a0
    21fc:	0007c503          	lbu	a0,0(a5) # 10000 <__fast_load_addr__+0x5af0>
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
    2736:	c0068693          	add	a3,a3,-1024 # 3c00 <uart_calculate_baudrate+0x1d2>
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
    2824:	c0c70713          	add	a4,a4,-1012 # 3c0c <uart_calculate_baudrate+0x1de>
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
    286a:	177d                	add	a4,a4,-1 # 7fff <__smakebuf_r+0x7>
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
    2a6a:	0008a303          	lw	t1,0(a7) # 10000 <__fast_load_addr__+0x5af0>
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
    2c0a:	2375                	jal	31b6 <board_init_core1>
    
    while(1){
    2c0c:	a001                	j	2c0c <main+0xe>

00002c0e <__libc_init_array>:
 * to prevent been instrumented for coverage analysis when GCOV=1 is applied.
 */
/* Iterate over all the init routines.  */
void __libc_init_array(void) __attribute__((no_profile_instrument_function));
void __libc_init_array(void)
{
    2c0e:	1101                	add	sp,sp,-32
    2c10:	ce06                	sw	ra,28(sp)
    uint32_t count;
    uint32_t i;

    count = __preinit_array_end - __preinit_array_start;
    2c12:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2c16:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2c1a:	40f707b3          	sub	a5,a4,a5
    2c1e:	8789                	sra	a5,a5,0x2
    2c20:	c43e                	sw	a5,8(sp)
    for (i = 0; i < count; i++) {
    2c22:	c602                	sw	zero,12(sp)
    2c24:	a819                	j	2c3a <__libc_init_array+0x2c>
        __preinit_array_start[i]();
    2c26:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2c2a:	47b2                	lw	a5,12(sp)
    2c2c:	078a                	sll	a5,a5,0x2
    2c2e:	97ba                	add	a5,a5,a4
    2c30:	439c                	lw	a5,0(a5)
    2c32:	9782                	jalr	a5
    for (i = 0; i < count; i++) {
    2c34:	47b2                	lw	a5,12(sp)
    2c36:	0785                	add	a5,a5,1
    2c38:	c63e                	sw	a5,12(sp)
    2c3a:	4732                	lw	a4,12(sp)
    2c3c:	47a2                	lw	a5,8(sp)
    2c3e:	fef764e3          	bltu	a4,a5,2c26 <__libc_init_array+0x18>
    }

    count = __init_array_end - __init_array_start;
    2c42:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2c46:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2c4a:	40f707b3          	sub	a5,a4,a5
    2c4e:	8789                	sra	a5,a5,0x2
    2c50:	c43e                	sw	a5,8(sp)
    for (i = 0; i < count; i++) {
    2c52:	c602                	sw	zero,12(sp)
    2c54:	a819                	j	2c6a <__libc_init_array+0x5c>
        __init_array_start[i]();
    2c56:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2c5a:	47b2                	lw	a5,12(sp)
    2c5c:	078a                	sll	a5,a5,0x2
    2c5e:	97ba                	add	a5,a5,a4
    2c60:	439c                	lw	a5,0(a5)
    2c62:	9782                	jalr	a5
    for (i = 0; i < count; i++) {
    2c64:	47b2                	lw	a5,12(sp)
    2c66:	0785                	add	a5,a5,1
    2c68:	c63e                	sw	a5,12(sp)
    2c6a:	4732                	lw	a4,12(sp)
    2c6c:	47a2                	lw	a5,8(sp)
    2c6e:	fef764e3          	bltu	a4,a5,2c56 <__libc_init_array+0x48>
    }
}
    2c72:	0001                	nop
    2c74:	0001                	nop
    2c76:	40f2                	lw	ra,28(sp)
    2c78:	6105                	add	sp,sp,32
    2c7a:	8082                	ret

00002c7c <_clean_up>:
#define MAIN_ENTRY main
#endif
extern int MAIN_ENTRY(void);

__attribute__((weak)) void _clean_up(void)
{
    2c7c:	7139                	add	sp,sp,-64
    clear_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
    2c7e:	6785                	lui	a5,0x1
    2c80:	80078793          	add	a5,a5,-2048 # 800 <__udivdi3>
    2c84:	3047b073          	csrc	mie,a5
}
    2c88:	0001                	nop
    2c8a:	da02                	sw	zero,52(sp)
    2c8c:	d802                	sw	zero,48(sp)
    2c8e:	e40007b7          	lui	a5,0xe4000
    2c92:	d63e                	sw	a5,44(sp)
    2c94:	57d2                	lw	a5,52(sp)
    2c96:	d43e                	sw	a5,40(sp)
    2c98:	57c2                	lw	a5,48(sp)
    2c9a:	d23e                	sw	a5,36(sp)
            (target << HPM_PLIC_THRESHOLD_SHIFT_PER_TARGET));
    2c9c:	57a2                	lw	a5,40(sp)
    2c9e:	00c79713          	sll	a4,a5,0xc
            HPM_PLIC_THRESHOLD_OFFSET +
    2ca2:	57b2                	lw	a5,44(sp)
    2ca4:	973e                	add	a4,a4,a5
    2ca6:	002007b7          	lui	a5,0x200
    2caa:	97ba                	add	a5,a5,a4
    volatile uint32_t *threshold_ptr = (volatile uint32_t *)(base +
    2cac:	d03e                	sw	a5,32(sp)
    *threshold_ptr = threshold;
    2cae:	5782                	lw	a5,32(sp)
    2cb0:	5712                	lw	a4,36(sp)
    2cb2:	c398                	sw	a4,0(a5)
}
    2cb4:	0001                	nop
 * @param[in] threshold Threshold of IRQ can be serviced
 */
ATTR_ALWAYS_INLINE static inline void intc_set_threshold(uint32_t target, uint32_t threshold)
{
    __plic_set_threshold(HPM_PLIC_BASE, target, threshold);
}
    2cb6:	0001                	nop
    /* clean up plic, it will help while debugging */
    disable_irq_from_intc();
    intc_m_set_threshold(0);
    for (uint32_t irq = 0; irq < 128; irq++) {
    2cb8:	de02                	sw	zero,60(sp)
    2cba:	a82d                	j	2cf4 <_clean_up+0x78>
    2cbc:	ce02                	sw	zero,28(sp)
    2cbe:	57f2                	lw	a5,60(sp)
    2cc0:	cc3e                	sw	a5,24(sp)
    2cc2:	e40007b7          	lui	a5,0xe4000
    2cc6:	ca3e                	sw	a5,20(sp)
    2cc8:	47f2                	lw	a5,28(sp)
    2cca:	c83e                	sw	a5,16(sp)
    2ccc:	47e2                	lw	a5,24(sp)
    2cce:	c63e                	sw	a5,12(sp)
            (target << HPM_PLIC_CLAIM_SHIFT_PER_TARGET));
    2cd0:	47c2                	lw	a5,16(sp)
    2cd2:	00c79713          	sll	a4,a5,0xc
            HPM_PLIC_CLAIM_OFFSET +
    2cd6:	47d2                	lw	a5,20(sp)
    2cd8:	973e                	add	a4,a4,a5
    2cda:	002007b7          	lui	a5,0x200
    2cde:	0791                	add	a5,a5,4 # 200004 <_stack+0x178004>
    2ce0:	97ba                	add	a5,a5,a4
    volatile uint32_t *claim_addr = (volatile uint32_t *)(base +
    2ce2:	c43e                	sw	a5,8(sp)
    *claim_addr = irq;
    2ce4:	47a2                	lw	a5,8(sp)
    2ce6:	4732                	lw	a4,12(sp)
    2ce8:	c398                	sw	a4,0(a5)
}
    2cea:	0001                	nop
 *
 */
ATTR_ALWAYS_INLINE static inline void intc_complete_irq(uint32_t target, uint32_t irq)
{
    __plic_complete_irq(HPM_PLIC_BASE, target, irq);
}
    2cec:	0001                	nop
    2cee:	57f2                	lw	a5,60(sp)
    2cf0:	0785                	add	a5,a5,1
    2cf2:	de3e                	sw	a5,60(sp)
    2cf4:	5772                	lw	a4,60(sp)
    2cf6:	07f00793          	li	a5,127
    2cfa:	fce7f1e3          	bgeu	a5,a4,2cbc <_clean_up+0x40>
        intc_m_complete_irq(irq);
    }
    /* clear any bits left in plic enable register */
    for (uint32_t i = 0; i < 4; i++) {
    2cfe:	dc02                	sw	zero,56(sp)
    2d00:	a821                	j	2d18 <_clean_up+0x9c>
        *(volatile uint32_t *)(HPM_PLIC_BASE + HPM_PLIC_ENABLE_OFFSET + (i << 2)) = 0;
    2d02:	57e2                	lw	a5,56(sp)
    2d04:	00279713          	sll	a4,a5,0x2
    2d08:	e40027b7          	lui	a5,0xe4002
    2d0c:	97ba                	add	a5,a5,a4
    2d0e:	0007a023          	sw	zero,0(a5) # e4002000 <__share_mem_end__+0xe2e82000>
    for (uint32_t i = 0; i < 4; i++) {
    2d12:	57e2                	lw	a5,56(sp)
    2d14:	0785                	add	a5,a5,1
    2d16:	dc3e                	sw	a5,56(sp)
    2d18:	5762                	lw	a4,56(sp)
    2d1a:	478d                	li	a5,3
    2d1c:	fee7f3e3          	bgeu	a5,a4,2d02 <_clean_up+0x86>
    }
}
    2d20:	0001                	nop
    2d22:	0001                	nop
    2d24:	6121                	add	sp,sp,64
    2d26:	8082                	ret

00002d28 <c_startup>:

__attribute__((weak)) void c_startup(void)
{
    2d28:	1141                	add	sp,sp,-16
        *(__vector_ram_start__ + i) = *(__vector_load_addr__ + i);
    }
#endif

    /* bss section */
    size = __bss_end__ - __bss_start__;
    2d2a:	9f818713          	add	a4,gp,-1544 # 11501f8 <__bss_end__>
    2d2e:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2d32:	40f707b3          	sub	a5,a4,a5
    2d36:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2d38:	c602                	sw	zero,12(sp)
    2d3a:	a811                	j	2d4e <c_startup+0x26>
        *(__bss_start__ + i) = 0;
    2d3c:	4732                	lw	a4,12(sp)
    2d3e:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2d42:	97ba                	add	a5,a5,a4
    2d44:	00078023          	sb	zero,0(a5)
    for (i = 0; i < size; i++) {
    2d48:	47b2                	lw	a5,12(sp)
    2d4a:	0785                	add	a5,a5,1
    2d4c:	c63e                	sw	a5,12(sp)
    2d4e:	4732                	lw	a4,12(sp)
    2d50:	47a2                	lw	a5,8(sp)
    2d52:	fef765e3          	bltu	a4,a5,2d3c <c_startup+0x14>
    }

    /* noncacheable bss section */
    size = __noncacheable_bss_end__ - __noncacheable_bss_start__;
    2d56:	011407b7          	lui	a5,0x1140
    2d5a:	00078713          	mv	a4,a5
    2d5e:	011407b7          	lui	a5,0x1140
    2d62:	00078793          	mv	a5,a5
    2d66:	40f707b3          	sub	a5,a4,a5
    2d6a:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2d6c:	c602                	sw	zero,12(sp)
    2d6e:	a821                	j	2d86 <c_startup+0x5e>
        *(__noncacheable_bss_start__ + i) = 0;
    2d70:	4732                	lw	a4,12(sp)
    2d72:	011407b7          	lui	a5,0x1140
    2d76:	00078793          	mv	a5,a5
    2d7a:	97ba                	add	a5,a5,a4
    2d7c:	00078023          	sb	zero,0(a5) # 1140000 <__noncacheable_bss_end__>
    for (i = 0; i < size; i++) {
    2d80:	47b2                	lw	a5,12(sp)
    2d82:	0785                	add	a5,a5,1
    2d84:	c63e                	sw	a5,12(sp)
    2d86:	4732                	lw	a4,12(sp)
    2d88:	47a2                	lw	a5,8(sp)
    2d8a:	fef763e3          	bltu	a4,a5,2d70 <c_startup+0x48>
    }

    /* fast_ram bss section */
    size = __fast_ram_bss_end__ - __fast_ram_bss_start__;
    2d8e:	000807b7          	lui	a5,0x80
    2d92:	00078713          	mv	a4,a5
    2d96:	000807b7          	lui	a5,0x80
    2d9a:	00078793          	mv	a5,a5
    2d9e:	40f707b3          	sub	a5,a4,a5
    2da2:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2da4:	c602                	sw	zero,12(sp)
    2da6:	a821                	j	2dbe <c_startup+0x96>
        *(__fast_ram_bss_start__ + i) = 0;
    2da8:	4732                	lw	a4,12(sp)
    2daa:	000807b7          	lui	a5,0x80
    2dae:	00078793          	mv	a5,a5
    2db2:	97ba                	add	a5,a5,a4
    2db4:	00078023          	sb	zero,0(a5) # 80000 <__fast_ram_bss_end__>
    for (i = 0; i < size; i++) {
    2db8:	47b2                	lw	a5,12(sp)
    2dba:	0785                	add	a5,a5,1
    2dbc:	c63e                	sw	a5,12(sp)
    2dbe:	4732                	lw	a4,12(sp)
    2dc0:	47a2                	lw	a5,8(sp)
    2dc2:	fef763e3          	bltu	a4,a5,2da8 <c_startup+0x80>
    }

    /* data section LMA: etext */
    size = __data_end__ - __data_start__;
    2dc6:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2dca:	011507b7          	lui	a5,0x1150
    2dce:	00078793          	mv	a5,a5
    2dd2:	40f707b3          	sub	a5,a4,a5
    2dd6:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2dd8:	c602                	sw	zero,12(sp)
    2dda:	a01d                	j	2e00 <c_startup+0xd8>
        *(__data_start__ + i) = *(__data_load_addr__ + i);
    2ddc:	4732                	lw	a4,12(sp)
    2dde:	67a9                	lui	a5,0xa
    2de0:	33878793          	add	a5,a5,824 # a338 <__data_load_addr__>
    2de4:	973e                	add	a4,a4,a5
    2de6:	46b2                	lw	a3,12(sp)
    2de8:	011507b7          	lui	a5,0x1150
    2dec:	00078793          	mv	a5,a5
    2df0:	97b6                	add	a5,a5,a3
    2df2:	00074703          	lbu	a4,0(a4) # 80000 <__fast_ram_bss_end__>
    2df6:	00e78023          	sb	a4,0(a5) # 1150000 <impure_data>
    for (i = 0; i < size; i++) {
    2dfa:	47b2                	lw	a5,12(sp)
    2dfc:	0785                	add	a5,a5,1
    2dfe:	c63e                	sw	a5,12(sp)
    2e00:	4732                	lw	a4,12(sp)
    2e02:	47a2                	lw	a5,8(sp)
    2e04:	fcf76ce3          	bltu	a4,a5,2ddc <c_startup+0xb4>
    }

    /* ramfunc section LMA: etext + data length */
    size = __ramfunc_end__ - __ramfunc_start__;
    2e08:	67a9                	lui	a5,0xa
    2e0a:	33878713          	add	a4,a5,824 # a338 <__data_load_addr__>
    2e0e:	67a9                	lui	a5,0xa
    2e10:	33878793          	add	a5,a5,824 # a338 <__data_load_addr__>
    2e14:	40f707b3          	sub	a5,a4,a5
    2e18:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2e1a:	c602                	sw	zero,12(sp)
    2e1c:	a015                	j	2e40 <c_startup+0x118>
        *(__ramfunc_start__ + i) = *(__fast_load_addr__ + i);
    2e1e:	4732                	lw	a4,12(sp)
    2e20:	67a9                	lui	a5,0xa
    2e22:	51078793          	add	a5,a5,1296 # a510 <__fast_load_addr__>
    2e26:	973e                	add	a4,a4,a5
    2e28:	46b2                	lw	a3,12(sp)
    2e2a:	67a9                	lui	a5,0xa
    2e2c:	33878793          	add	a5,a5,824 # a338 <__data_load_addr__>
    2e30:	97b6                	add	a5,a5,a3
    2e32:	00074703          	lbu	a4,0(a4)
    2e36:	00e78023          	sb	a4,0(a5)
    for (i = 0; i < size; i++) {
    2e3a:	47b2                	lw	a5,12(sp)
    2e3c:	0785                	add	a5,a5,1
    2e3e:	c63e                	sw	a5,12(sp)
    2e40:	4732                	lw	a4,12(sp)
    2e42:	47a2                	lw	a5,8(sp)
    2e44:	fcf76de3          	bltu	a4,a5,2e1e <c_startup+0xf6>
    }

    /* tdata section LMA: etext + data length + ramfunc length */
    size = __tdata_end__ - __tdata_start__;
    2e48:	9d818713          	add	a4,gp,-1576 # 11501d8 <timer_cb>
    2e4c:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2e50:	40f707b3          	sub	a5,a4,a5
    2e54:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2e56:	c602                	sw	zero,12(sp)
    2e58:	a00d                	j	2e7a <c_startup+0x152>
        *(__tdata_start__ + i) = *(__tdata_load_addr__ + i);
    2e5a:	4732                	lw	a4,12(sp)
    2e5c:	67a9                	lui	a5,0xa
    2e5e:	51078793          	add	a5,a5,1296 # a510 <__fast_load_addr__>
    2e62:	973e                	add	a4,a4,a5
    2e64:	46b2                	lw	a3,12(sp)
    2e66:	9d818793          	add	a5,gp,-1576 # 11501d8 <timer_cb>
    2e6a:	97b6                	add	a5,a5,a3
    2e6c:	00074703          	lbu	a4,0(a4)
    2e70:	00e78023          	sb	a4,0(a5)
    for (i = 0; i < size; i++) {
    2e74:	47b2                	lw	a5,12(sp)
    2e76:	0785                	add	a5,a5,1
    2e78:	c63e                	sw	a5,12(sp)
    2e7a:	4732                	lw	a4,12(sp)
    2e7c:	47a2                	lw	a5,8(sp)
    2e7e:	fcf76ee3          	bltu	a4,a5,2e5a <c_startup+0x132>
    }

    /* noncacheable init section LMA: etext + data length + ramfunc legnth + tdata length*/
    size = __noncacheable_init_end__ - __noncacheable_init_start__;
    2e82:	011407b7          	lui	a5,0x1140
    2e86:	00078713          	mv	a4,a5
    2e8a:	011407b7          	lui	a5,0x1140
    2e8e:	00078793          	mv	a5,a5
    2e92:	40f707b3          	sub	a5,a4,a5
    2e96:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2e98:	c602                	sw	zero,12(sp)
    2e9a:	a01d                	j	2ec0 <c_startup+0x198>
        *(__noncacheable_init_start__ + i) = *(__noncacheable_init_load_addr__ + i);
    2e9c:	4732                	lw	a4,12(sp)
    2e9e:	67a9                	lui	a5,0xa
    2ea0:	51078793          	add	a5,a5,1296 # a510 <__fast_load_addr__>
    2ea4:	973e                	add	a4,a4,a5
    2ea6:	46b2                	lw	a3,12(sp)
    2ea8:	011407b7          	lui	a5,0x1140
    2eac:	00078793          	mv	a5,a5
    2eb0:	97b6                	add	a5,a5,a3
    2eb2:	00074703          	lbu	a4,0(a4)
    2eb6:	00e78023          	sb	a4,0(a5) # 1140000 <__noncacheable_bss_end__>
    for (i = 0; i < size; i++) {
    2eba:	47b2                	lw	a5,12(sp)
    2ebc:	0785                	add	a5,a5,1
    2ebe:	c63e                	sw	a5,12(sp)
    2ec0:	4732                	lw	a4,12(sp)
    2ec2:	47a2                	lw	a5,8(sp)
    2ec4:	fcf76ce3          	bltu	a4,a5,2e9c <c_startup+0x174>
    }

    /* fast_ram init section LMA: etext + data length + ramfunc legnth + tdata length*/
    size = __fast_ram_init_end__ - __fast_ram_init_start__;
    2ec8:	000807b7          	lui	a5,0x80
    2ecc:	00078713          	mv	a4,a5
    2ed0:	000807b7          	lui	a5,0x80
    2ed4:	00078793          	mv	a5,a5
    2ed8:	40f707b3          	sub	a5,a4,a5
    2edc:	c43e                	sw	a5,8(sp)
    for (i = 0; i < size; i++) {
    2ede:	c602                	sw	zero,12(sp)
    2ee0:	a01d                	j	2f06 <c_startup+0x1de>
        *(__fast_ram_init_start__ + i) = *(__fast_ram_init_load_addr__ + i);
    2ee2:	4732                	lw	a4,12(sp)
    2ee4:	67a9                	lui	a5,0xa
    2ee6:	51078793          	add	a5,a5,1296 # a510 <__fast_load_addr__>
    2eea:	973e                	add	a4,a4,a5
    2eec:	46b2                	lw	a3,12(sp)
    2eee:	000807b7          	lui	a5,0x80
    2ef2:	00078793          	mv	a5,a5
    2ef6:	97b6                	add	a5,a5,a3
    2ef8:	00074703          	lbu	a4,0(a4)
    2efc:	00e78023          	sb	a4,0(a5) # 80000 <__fast_ram_bss_end__>
    for (i = 0; i < size; i++) {
    2f00:	47b2                	lw	a5,12(sp)
    2f02:	0785                	add	a5,a5,1
    2f04:	c63e                	sw	a5,12(sp)
    2f06:	4732                	lw	a4,12(sp)
    2f08:	47a2                	lw	a5,8(sp)
    2f0a:	fcf76ce3          	bltu	a4,a5,2ee2 <c_startup+0x1ba>
    }
}
    2f0e:	0001                	nop
    2f10:	0001                	nop
    2f12:	0141                	add	sp,sp,16
    2f14:	8082                	ret

00002f16 <reset_handler>:
        ;
    }
}

__attribute__((weak)) void reset_handler(void)
{
    2f16:	1141                	add	sp,sp,-16
    2f18:	c606                	sw	ra,12(sp)
    fencei();
    2f1a:	0000100f          	fence.i

    /* Call platform specific hardware initialization */
    system_init();
    2f1e:	2b29                	jal	3438 <system_init>

    /* Entry function */
    MAIN_ENTRY();
    2f20:	39f9                	jal	2bfe <main>
}
    2f22:	0001                	nop
    2f24:	40b2                	lw	ra,12(sp)
    2f26:	0141                	add	sp,sp,16
    2f28:	8082                	ret

00002f2a <_init>:
__attribute__((weak)) void *__dso_handle = (void *) &__dso_handle;
#endif

__attribute__((weak)) void _init(void)
{
}
    2f2a:	0001                	nop
    2f2c:	8082                	ret

00002f2e <mchtmr_isr>:
}
    2f2e:	0001                	nop
    2f30:	8082                	ret

00002f32 <swi_isr>:
}
    2f32:	0001                	nop
    2f34:	8082                	ret

00002f36 <syscall_handler>:
{
    2f36:	1101                	add	sp,sp,-32
    2f38:	ce2a                	sw	a0,28(sp)
    2f3a:	cc2e                	sw	a1,24(sp)
    2f3c:	ca32                	sw	a2,20(sp)
    2f3e:	c836                	sw	a3,16(sp)
    2f40:	c63a                	sw	a4,12(sp)
}
    2f42:	0001                	nop
    2f44:	6105                	add	sp,sp,32
    2f46:	8082                	ret

00002f48 <exception_handler>:
{
    2f48:	1141                	add	sp,sp,-16
    2f4a:	c62a                	sw	a0,12(sp)
    2f4c:	c42e                	sw	a1,8(sp)
    switch (cause) {
    2f4e:	4732                	lw	a4,12(sp)
    2f50:	47bd                	li	a5,15
    2f52:	00e7eb63          	bltu	a5,a4,2f68 <exception_handler+0x20>
    2f56:	47b2                	lw	a5,12(sp)
    2f58:	00279713          	sll	a4,a5,0x2
    2f5c:	67a9                	lui	a5,0xa
    2f5e:	b8c78793          	add	a5,a5,-1140 # 9b8c <__clz_tab+0x100>
    2f62:	97ba                	add	a5,a5,a4
    2f64:	439c                	lw	a5,0(a5)
    2f66:	8782                	jr	a5
        break;
    2f68:	0001                	nop
    return epc;
    2f6a:	47a2                	lw	a5,8(sp)
}
    2f6c:	853e                	mv	a0,a5
    2f6e:	0141                	add	sp,sp,16
    2f70:	8082                	ret

00002f72 <l1c_dc_enable>:
    }
#endif
}

void l1c_dc_enable(void)
{
    2f72:	1101                	add	sp,sp,-32
    2f74:	ce06                	sw	ra,28(sp)
#endif

/* get cache control register value */
ATTR_ALWAYS_INLINE static inline uint32_t l1c_get_control(void)
{
    return read_csr(CSR_MCACHE_CTL);
    2f76:	7ca027f3          	csrr	a5,0x7ca
    2f7a:	c63e                	sw	a5,12(sp)
    2f7c:	47b2                	lw	a5,12(sp)
    2f7e:	0001                	nop
}

ATTR_ALWAYS_INLINE static inline bool l1c_dc_is_enabled(void)
{
    return l1c_get_control() & HPM_MCACHE_CTL_DC_EN_MASK;
    2f80:	8b89                	and	a5,a5,2
    2f82:	00f037b3          	snez	a5,a5
    2f86:	0ff7f793          	zext.b	a5,a5
    if (!l1c_dc_is_enabled()) {
    2f8a:	0017c793          	xor	a5,a5,1
    2f8e:	0ff7f793          	zext.b	a5,a5
    2f92:	c791                	beqz	a5,2f9e <l1c_dc_enable+0x2c>
#ifdef L1C_DC_DISABLE_WRITEAROUND_ON_ENABLE
        l1c_dc_disable_writearound();
#else
        l1c_dc_enable_writearound();
    2f94:	28a1                	jal	2fec <l1c_dc_enable_writearound>
#endif
        set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DPREF_EN_MASK | HPM_MCACHE_CTL_DC_EN_MASK);
    2f96:	40200793          	li	a5,1026
    2f9a:	7ca7a073          	csrs	0x7ca,a5
    }
}
    2f9e:	0001                	nop
    2fa0:	40f2                	lw	ra,28(sp)
    2fa2:	6105                	add	sp,sp,32
    2fa4:	8082                	ret

00002fa6 <l1c_ic_enable>:
        clear_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DC_EN_MASK);
    }
}

void l1c_ic_enable(void)
{
    2fa6:	1141                	add	sp,sp,-16
    return read_csr(CSR_MCACHE_CTL);
    2fa8:	7ca027f3          	csrr	a5,0x7ca
    2fac:	c63e                	sw	a5,12(sp)
    2fae:	47b2                	lw	a5,12(sp)
    2fb0:	0001                	nop
}

ATTR_ALWAYS_INLINE static inline bool l1c_ic_is_enabled(void)
{
    return l1c_get_control() & HPM_MCACHE_CTL_IC_EN_MASK;
    2fb2:	8b85                	and	a5,a5,1
    2fb4:	00f037b3          	snez	a5,a5
    2fb8:	0ff7f793          	zext.b	a5,a5
    if (!l1c_ic_is_enabled()) {
    2fbc:	0017c793          	xor	a5,a5,1
    2fc0:	0ff7f793          	zext.b	a5,a5
    2fc4:	c789                	beqz	a5,2fce <l1c_ic_enable+0x28>
        set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_IPREF_EN_MASK
    2fc6:	30100793          	li	a5,769
    2fca:	7ca7a073          	csrs	0x7ca,a5
                              | HPM_MCACHE_CTL_CCTL_SUEN_MASK
                              | HPM_MCACHE_CTL_IC_EN_MASK);
    }
}
    2fce:	0001                	nop
    2fd0:	0141                	add	sp,sp,16
    2fd2:	8082                	ret

00002fd4 <l1c_dc_invalidate_all>:
{
    __asm("fence.i");
}

void l1c_dc_invalidate_all(void)
{
    2fd4:	1141                	add	sp,sp,-16
    2fd6:	47dd                	li	a5,23
    2fd8:	00f107a3          	sb	a5,15(sp)
}

/* send command */
ATTR_ALWAYS_INLINE static inline void l1c_cctl_cmd(uint8_t cmd)
{
    write_csr(CSR_MCCTLCOMMAND, cmd);
    2fdc:	00f14783          	lbu	a5,15(sp)
    2fe0:	7cc79073          	csrw	0x7cc,a5
}
    2fe4:	0001                	nop
    l1c_cctl_cmd(HPM_L1C_CCTL_CMD_L1D_INVAL_ALL);
}
    2fe6:	0001                	nop
    2fe8:	0141                	add	sp,sp,16
    2fea:	8082                	ret

00002fec <l1c_dc_enable_writearound>:
    l1c_op(HPM_L1C_CCTL_CMD_L1I_VA_UNLOCK, address, size);
}

void l1c_dc_enable_writearound(void)
{
    set_csr(CSR_MCACHE_CTL, HPM_MCACHE_CTL_DC_WAROUND_MASK);
    2fec:	6799                	lui	a5,0x6
    2fee:	7ca7a073          	csrs	0x7ca,a5
}
    2ff2:	0001                	nop
    2ff4:	8082                	ret

00002ff6 <init_uart_pins>:
 */

#include "board.h"

void init_uart_pins(UART_Type *ptr)
{
    2ff6:	1141                	add	sp,sp,-16
    2ff8:	c62a                	sw	a0,12(sp)
    if (ptr == HPM_UART0) {
    2ffa:	4732                	lw	a4,12(sp)
    2ffc:	f00407b7          	lui	a5,0xf0040
    3000:	02f71f63          	bne	a4,a5,303e <init_uart_pins+0x48>
        HPM_IOC->PAD[IOC_PAD_PY07].FUNC_CTL = IOC_PY07_FUNC_CTL_UART0_RXD;
    3004:	f4040737          	lui	a4,0xf4040
    3008:	6785                	lui	a5,0x1
    300a:	97ba                	add	a5,a5,a4
    300c:	4709                	li	a4,2
    300e:	e2e7ac23          	sw	a4,-456(a5) # e38 <__adddf3+0x2de>
        HPM_IOC->PAD[IOC_PAD_PY06].FUNC_CTL = IOC_PY06_FUNC_CTL_UART0_TXD;
    3012:	f4040737          	lui	a4,0xf4040
    3016:	6785                	lui	a5,0x1
    3018:	97ba                	add	a5,a5,a4
    301a:	4709                	li	a4,2
    301c:	e2e7a823          	sw	a4,-464(a5) # e30 <__adddf3+0x2d6>
        /* PY port IO needs to configure PIOC as well */
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_SOC_PY_07;
    3020:	f40d8737          	lui	a4,0xf40d8
    3024:	6785                	lui	a5,0x1
    3026:	97ba                	add	a5,a5,a4
    3028:	470d                	li	a4,3
    302a:	e2e7ac23          	sw	a4,-456(a5) # e38 <__adddf3+0x2de>
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_SOC_PY_06;
    302e:	f40d8737          	lui	a4,0xf40d8
    3032:	6785                	lui	a5,0x1
    3034:	97ba                	add	a5,a5,a4
    3036:	470d                	li	a4,3
    3038:	e2e7a823          	sw	a4,-464(a5) # e30 <__adddf3+0x2d6>
        HPM_BIOC->PAD[IOC_PAD_PZ11].FUNC_CTL = BIOC_PZ11_FUNC_CTL_SOC_PZ_11;
    } else if (ptr == HPM_PUART) {
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_PUART_RXD;
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_PUART_TXD;
    }
}
    303c:	a8c5                	j	312c <init_uart_pins+0x136>
    } else if (ptr == HPM_UART6) {
    303e:	4732                	lw	a4,12(sp)
    3040:	f00587b7          	lui	a5,0xf0058
    3044:	00f71d63          	bne	a4,a5,305e <init_uart_pins+0x68>
        HPM_IOC->PAD[IOC_PAD_PE27].FUNC_CTL = IOC_PE27_FUNC_CTL_UART6_RXD;
    3048:	f40407b7          	lui	a5,0xf4040
    304c:	4709                	li	a4,2
    304e:	4ce7ac23          	sw	a4,1240(a5) # f40404d8 <__share_mem_end__+0xf2ec04d8>
        HPM_IOC->PAD[IOC_PAD_PE28].FUNC_CTL = IOC_PE28_FUNC_CTL_UART6_TXD;
    3052:	f40407b7          	lui	a5,0xf4040
    3056:	4709                	li	a4,2
    3058:	4ee7a023          	sw	a4,1248(a5) # f40404e0 <__share_mem_end__+0xf2ec04e0>
}
    305c:	a8c1                	j	312c <init_uart_pins+0x136>
    } else if (ptr == HPM_UART7) {
    305e:	4732                	lw	a4,12(sp)
    3060:	f005c7b7          	lui	a5,0xf005c
    3064:	00f71d63          	bne	a4,a5,307e <init_uart_pins+0x88>
        HPM_IOC->PAD[IOC_PAD_PC02].FUNC_CTL = IOC_PC02_FUNC_CTL_UART7_RXD;
    3068:	f40407b7          	lui	a5,0xf4040
    306c:	4709                	li	a4,2
    306e:	20e7a823          	sw	a4,528(a5) # f4040210 <__share_mem_end__+0xf2ec0210>
        HPM_IOC->PAD[IOC_PAD_PC03].FUNC_CTL = IOC_PC03_FUNC_CTL_UART7_TXD;
    3072:	f40407b7          	lui	a5,0xf4040
    3076:	4709                	li	a4,2
    3078:	20e7ac23          	sw	a4,536(a5) # f4040218 <__share_mem_end__+0xf2ec0218>
}
    307c:	a845                	j	312c <init_uart_pins+0x136>
    } else if (ptr == HPM_UART13) {
    307e:	4732                	lw	a4,12(sp)
    3080:	f00747b7          	lui	a5,0xf0074
    3084:	02f71f63          	bne	a4,a5,30c2 <init_uart_pins+0xcc>
        HPM_IOC->PAD[IOC_PAD_PZ08].FUNC_CTL = IOC_PZ08_FUNC_CTL_UART13_RXD;
    3088:	f4040737          	lui	a4,0xf4040
    308c:	6785                	lui	a5,0x1
    308e:	97ba                	add	a5,a5,a4
    3090:	4709                	li	a4,2
    3092:	f4e7a023          	sw	a4,-192(a5) # f40 <__adddf3+0x3e6>
        HPM_IOC->PAD[IOC_PAD_PZ09].FUNC_CTL = IOC_PZ09_FUNC_CTL_UART13_TXD;
    3096:	f4040737          	lui	a4,0xf4040
    309a:	6785                	lui	a5,0x1
    309c:	97ba                	add	a5,a5,a4
    309e:	4709                	li	a4,2
    30a0:	f4e7a423          	sw	a4,-184(a5) # f48 <__adddf3+0x3ee>
        HPM_BIOC->PAD[IOC_PAD_PZ08].FUNC_CTL = BIOC_PZ08_FUNC_CTL_SOC_PZ_08;
    30a4:	f5010737          	lui	a4,0xf5010
    30a8:	6785                	lui	a5,0x1
    30aa:	97ba                	add	a5,a5,a4
    30ac:	470d                	li	a4,3
    30ae:	f4e7a023          	sw	a4,-192(a5) # f40 <__adddf3+0x3e6>
        HPM_BIOC->PAD[IOC_PAD_PZ09].FUNC_CTL = BIOC_PZ09_FUNC_CTL_SOC_PZ_09;
    30b2:	f5010737          	lui	a4,0xf5010
    30b6:	6785                	lui	a5,0x1
    30b8:	97ba                	add	a5,a5,a4
    30ba:	470d                	li	a4,3
    30bc:	f4e7a423          	sw	a4,-184(a5) # f48 <__adddf3+0x3ee>
}
    30c0:	a0b5                	j	312c <init_uart_pins+0x136>
    } else if (ptr == HPM_UART14) {
    30c2:	4732                	lw	a4,12(sp)
    30c4:	f00787b7          	lui	a5,0xf0078
    30c8:	02f71f63          	bne	a4,a5,3106 <init_uart_pins+0x110>
        HPM_IOC->PAD[IOC_PAD_PZ10].FUNC_CTL = IOC_PZ10_FUNC_CTL_UART14_RXD;
    30cc:	f4040737          	lui	a4,0xf4040
    30d0:	6785                	lui	a5,0x1
    30d2:	97ba                	add	a5,a5,a4
    30d4:	4709                	li	a4,2
    30d6:	f4e7a823          	sw	a4,-176(a5) # f50 <__adddf3+0x3f6>
        HPM_IOC->PAD[IOC_PAD_PZ11].FUNC_CTL = IOC_PZ11_FUNC_CTL_UART14_TXD;
    30da:	f4040737          	lui	a4,0xf4040
    30de:	6785                	lui	a5,0x1
    30e0:	97ba                	add	a5,a5,a4
    30e2:	4709                	li	a4,2
    30e4:	f4e7ac23          	sw	a4,-168(a5) # f58 <__adddf3+0x3fe>
        HPM_BIOC->PAD[IOC_PAD_PZ10].FUNC_CTL = BIOC_PZ10_FUNC_CTL_SOC_PZ_10;
    30e8:	f5010737          	lui	a4,0xf5010
    30ec:	6785                	lui	a5,0x1
    30ee:	97ba                	add	a5,a5,a4
    30f0:	470d                	li	a4,3
    30f2:	f4e7a823          	sw	a4,-176(a5) # f50 <__adddf3+0x3f6>
        HPM_BIOC->PAD[IOC_PAD_PZ11].FUNC_CTL = BIOC_PZ11_FUNC_CTL_SOC_PZ_11;
    30f6:	f5010737          	lui	a4,0xf5010
    30fa:	6785                	lui	a5,0x1
    30fc:	97ba                	add	a5,a5,a4
    30fe:	470d                	li	a4,3
    3100:	f4e7ac23          	sw	a4,-168(a5) # f58 <__adddf3+0x3fe>
}
    3104:	a025                	j	312c <init_uart_pins+0x136>
    } else if (ptr == HPM_PUART) {
    3106:	4732                	lw	a4,12(sp)
    3108:	f40e47b7          	lui	a5,0xf40e4
    310c:	02f71063          	bne	a4,a5,312c <init_uart_pins+0x136>
        HPM_PIOC->PAD[IOC_PAD_PY07].FUNC_CTL = PIOC_PY07_FUNC_CTL_PUART_RXD;
    3110:	f40d8737          	lui	a4,0xf40d8
    3114:	6785                	lui	a5,0x1
    3116:	97ba                	add	a5,a5,a4
    3118:	4705                	li	a4,1
    311a:	e2e7ac23          	sw	a4,-456(a5) # e38 <__adddf3+0x2de>
        HPM_PIOC->PAD[IOC_PAD_PY06].FUNC_CTL = PIOC_PY06_FUNC_CTL_PUART_TXD;
    311e:	f40d8737          	lui	a4,0xf40d8
    3122:	6785                	lui	a5,0x1
    3124:	97ba                	add	a5,a5,a4
    3126:	4705                	li	a4,1
    3128:	e2e7a823          	sw	a4,-464(a5) # e30 <__adddf3+0x2d6>
}
    312c:	0001                	nop
    312e:	0141                	add	sp,sp,16
    3130:	8082                	ret

00003132 <gptmr_check_status>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] mask channel flag mask
 */
static inline bool gptmr_check_status(GPTMR_Type *ptr, uint32_t mask)
{
    3132:	1141                	add	sp,sp,-16
    3134:	c62a                	sw	a0,12(sp)
    3136:	c42e                	sw	a1,8(sp)
    return (ptr->SR & mask) == mask;
    3138:	47b2                	lw	a5,12(sp)
    313a:	2007a703          	lw	a4,512(a5)
    313e:	47a2                	lw	a5,8(sp)
    3140:	8ff9                	and	a5,a5,a4
    3142:	4722                	lw	a4,8(sp)
    3144:	40f707b3          	sub	a5,a4,a5
    3148:	0017b793          	seqz	a5,a5
    314c:	0ff7f793          	zext.b	a5,a5
}
    3150:	853e                	mv	a0,a5
    3152:	0141                	add	sp,sp,16
    3154:	8082                	ret

00003156 <gptmr_clear_status>:
 *
 * @param [in] ptr GPTMR base address
 * @param [in] mask channel flag mask
 */
static inline void gptmr_clear_status(GPTMR_Type *ptr, uint32_t mask)
{
    3156:	1141                	add	sp,sp,-16
    3158:	c62a                	sw	a0,12(sp)
    315a:	c42e                	sw	a1,8(sp)
    ptr->SR = mask;
    315c:	47b2                	lw	a5,12(sp)
    315e:	4722                	lw	a4,8(sp)
    3160:	20e7a023          	sw	a4,512(a5)
}
    3164:	0001                	nop
    3166:	0141                	add	sp,sp,16
    3168:	8082                	ret

0000316a <board_init_console>:
{
    316a:	1101                	add	sp,sp,-32
    316c:	ce06                	sw	ra,28(sp)
    init_uart_pins((UART_Type *) BOARD_CONSOLE_UART_BASE);
    316e:	f0074537          	lui	a0,0xf0074
    3172:	3551                	jal	2ff6 <init_uart_pins>
    clock_add_to_group(BOARD_CONSOLE_UART_CLK_NAME, 0);
    3174:	4581                	li	a1,0
    3176:	012f07b7          	lui	a5,0x12f0
    317a:	02078513          	add	a0,a5,32 # 12f0020 <__share_mem_end__+0x170020>
    317e:	7b8000ef          	jal	3936 <clock_add_to_group>
    cfg.type = BOARD_CONSOLE_TYPE;
    3182:	c002                	sw	zero,0(sp)
    cfg.base = (uint32_t) BOARD_CONSOLE_UART_BASE;
    3184:	f00747b7          	lui	a5,0xf0074
    3188:	c23e                	sw	a5,4(sp)
    cfg.src_freq_in_hz = clock_get_frequency(BOARD_CONSOLE_UART_CLK_NAME);
    318a:	012f07b7          	lui	a5,0x12f0
    318e:	02078513          	add	a0,a5,32 # 12f0020 <__share_mem_end__+0x170020>
    3192:	2159                	jal	3618 <clock_get_frequency>
    3194:	87aa                	mv	a5,a0
    3196:	c43e                	sw	a5,8(sp)
    cfg.baudrate = BOARD_CONSOLE_UART_BAUDRATE;
    3198:	67f1                	lui	a5,0x1c
    319a:	20078793          	add	a5,a5,512 # 1c200 <__fast_load_addr__+0x11cf0>
    319e:	c63e                	sw	a5,12(sp)
    if (status_success != console_init(&cfg)) {
    31a0:	878a                	mv	a5,sp
    31a2:	853e                	mv	a0,a5
    31a4:	2f2010ef          	jal	4496 <console_init>
    31a8:	87aa                	mv	a5,a0
    31aa:	c391                	beqz	a5,31ae <board_init_console+0x44>
        while (1) {
    31ac:	a001                	j	31ac <board_init_console+0x42>
}
    31ae:	0001                	nop
    31b0:	40f2                	lw	ra,28(sp)
    31b2:	6105                	add	sp,sp,32
    31b4:	8082                	ret

000031b6 <board_init_core1>:
{
    31b6:	1141                	add	sp,sp,-16
    31b8:	c606                	sw	ra,12(sp)
    clock_update_core_clock();
    31ba:	7ae000ef          	jal	3968 <clock_update_core_clock>
    board_init_console();
    31be:	3775                	jal	316a <board_init_console>
    board_init_pmp();
    31c0:	2029                	jal	31ca <board_init_pmp>
}
    31c2:	0001                	nop
    31c4:	40b2                	lw	ra,12(sp)
    31c6:	0141                	add	sp,sp,16
    31c8:	8082                	ret

000031ca <board_init_pmp>:
        clock_add_to_group(clock_usb0, 0);
    }
}

void board_init_pmp(void)
{
    31ca:	712d                	add	sp,sp,-288
    31cc:	10112e23          	sw	ra,284(sp)
    uint32_t start_addr;
    uint32_t end_addr;
    uint32_t length;
    pmp_entry_t pmp_entry[16];
    uint8_t index = 0;
    31d0:	100107a3          	sb	zero,271(sp)

    /* Init noncachable memory */
    extern uint32_t __noncacheable_start__[];
    extern uint32_t __noncacheable_end__[];
    start_addr = (uint32_t) __noncacheable_start__;
    31d4:	011407b7          	lui	a5,0x1140
    31d8:	00078793          	mv	a5,a5
    31dc:	10f12423          	sw	a5,264(sp)
    end_addr = (uint32_t) __noncacheable_end__;
    31e0:	011507b7          	lui	a5,0x1150
    31e4:	00078793          	mv	a5,a5
    31e8:	10f12223          	sw	a5,260(sp)
    length = end_addr - start_addr;
    31ec:	10412703          	lw	a4,260(sp)
    31f0:	10812783          	lw	a5,264(sp)
    31f4:	40f707b3          	sub	a5,a4,a5
    31f8:	10f12023          	sw	a5,256(sp)
    if (length > 0) {
    31fc:	10012783          	lw	a5,256(sp)
    3200:	c3f5                	beqz	a5,32e4 <board_init_pmp+0x11a>
        /* Ensure the address and the length are power of 2 aligned */
        assert((length & (length - 1U)) == 0U);
    3202:	10012783          	lw	a5,256(sp)
    3206:	fff78713          	add	a4,a5,-1 # 114ffff <__noncacheable_bss_end__+0xffff>
    320a:	10012783          	lw	a5,256(sp)
    320e:	8ff9                	and	a5,a5,a4
    3210:	cf91                	beqz	a5,322c <board_init_pmp+0x62>
    3212:	67a9                	lui	a5,0xa
    3214:	98c78693          	add	a3,a5,-1652 # 998c <_lseek+0x470>
    3218:	67a9                	lui	a5,0xa
    321a:	bcc78613          	add	a2,a5,-1076 # 9bcc <__func__.0>
    321e:	26400593          	li	a1,612
    3222:	67a9                	lui	a5,0xa
    3224:	9ac78513          	add	a0,a5,-1620 # 99ac <_lseek+0x490>
    3228:	37c010ef          	jal	45a4 <__assert_func>
        assert((start_addr & (length - 1U)) == 0U);
    322c:	10012783          	lw	a5,256(sp)
    3230:	fff78713          	add	a4,a5,-1
    3234:	10812783          	lw	a5,264(sp)
    3238:	8ff9                	and	a5,a5,a4
    323a:	cf91                	beqz	a5,3256 <board_init_pmp+0x8c>
    323c:	67a9                	lui	a5,0xa
    323e:	9ec78693          	add	a3,a5,-1556 # 99ec <_lseek+0x4d0>
    3242:	67a9                	lui	a5,0xa
    3244:	bcc78613          	add	a2,a5,-1076 # 9bcc <__func__.0>
    3248:	26500593          	li	a1,613
    324c:	67a9                	lui	a5,0xa
    324e:	9ac78513          	add	a0,a5,-1620 # 99ac <_lseek+0x490>
    3252:	352010ef          	jal	45a4 <__assert_func>
        pmp_entry[index].pmp_addr = PMP_NAPOT_ADDR(start_addr, length);
    3256:	10812783          	lw	a5,264(sp)
    325a:	0027d713          	srl	a4,a5,0x2
    325e:	10012783          	lw	a5,256(sp)
    3262:	17fd                	add	a5,a5,-1
    3264:	838d                	srl	a5,a5,0x3
    3266:	00f766b3          	or	a3,a4,a5
    326a:	10012783          	lw	a5,256(sp)
    326e:	838d                	srl	a5,a5,0x3
    3270:	fff7c713          	not	a4,a5
    3274:	10f14783          	lbu	a5,271(sp)
    3278:	8f75                	and	a4,a4,a3
    327a:	0792                	sll	a5,a5,0x4
    327c:	11078793          	add	a5,a5,272
    3280:	978a                	add	a5,a5,sp
    3282:	eee7aa23          	sw	a4,-268(a5)
        pmp_entry[index].pmp_cfg.val = PMP_CFG(READ_EN, WRITE_EN, EXECUTE_EN, ADDR_MATCH_NAPOT, REG_UNLOCK);
    3286:	10f14783          	lbu	a5,271(sp)
    328a:	0792                	sll	a5,a5,0x4
    328c:	11078793          	add	a5,a5,272
    3290:	978a                	add	a5,a5,sp
    3292:	477d                	li	a4,31
    3294:	eee78823          	sb	a4,-272(a5)
        pmp_entry[index].pma_addr = PMA_NAPOT_ADDR(start_addr, length);
    3298:	10812783          	lw	a5,264(sp)
    329c:	0027d713          	srl	a4,a5,0x2
    32a0:	10012783          	lw	a5,256(sp)
    32a4:	17fd                	add	a5,a5,-1
    32a6:	838d                	srl	a5,a5,0x3
    32a8:	00f766b3          	or	a3,a4,a5
    32ac:	10012783          	lw	a5,256(sp)
    32b0:	838d                	srl	a5,a5,0x3
    32b2:	fff7c713          	not	a4,a5
    32b6:	10f14783          	lbu	a5,271(sp)
    32ba:	8f75                	and	a4,a4,a3
    32bc:	0792                	sll	a5,a5,0x4
    32be:	11078793          	add	a5,a5,272
    32c2:	978a                	add	a5,a5,sp
    32c4:	eee7ae23          	sw	a4,-260(a5)
        pmp_entry[index].pma_cfg.val = PMA_CFG(ADDR_MATCH_NAPOT, MEM_TYPE_MEM_NON_CACHE_BUF, AMO_EN);
    32c8:	10f14783          	lbu	a5,271(sp)
    32cc:	0792                	sll	a5,a5,0x4
    32ce:	11078793          	add	a5,a5,272
    32d2:	978a                	add	a5,a5,sp
    32d4:	473d                	li	a4,15
    32d6:	eee78c23          	sb	a4,-264(a5)
        index++;
    32da:	10f14783          	lbu	a5,271(sp)
    32de:	0785                	add	a5,a5,1
    32e0:	10f107a3          	sb	a5,271(sp)
    }

    /* Init share memory */
    extern uint32_t __share_mem_start__[];
    extern uint32_t __share_mem_end__[];
    start_addr = (uint32_t)__share_mem_start__;
    32e4:	0117c7b7          	lui	a5,0x117c
    32e8:	00078793          	mv	a5,a5
    32ec:	10f12423          	sw	a5,264(sp)
    end_addr = (uint32_t)__share_mem_end__;
    32f0:	011807b7          	lui	a5,0x1180
    32f4:	00078793          	mv	a5,a5
    32f8:	10f12223          	sw	a5,260(sp)
    length = end_addr - start_addr;
    32fc:	10412703          	lw	a4,260(sp)
    3300:	10812783          	lw	a5,264(sp)
    3304:	40f707b3          	sub	a5,a4,a5
    3308:	10f12023          	sw	a5,256(sp)
    if (length > 0) {
    330c:	10012783          	lw	a5,256(sp)
    3310:	c3f5                	beqz	a5,33f4 <board_init_pmp+0x22a>
        /* Ensure the address and the length are power of 2 aligned */
        assert((length & (length - 1U)) == 0U);
    3312:	10012783          	lw	a5,256(sp)
    3316:	fff78713          	add	a4,a5,-1 # 117ffff <g_shared_memory2+0x3beb>
    331a:	10012783          	lw	a5,256(sp)
    331e:	8ff9                	and	a5,a5,a4
    3320:	cf91                	beqz	a5,333c <board_init_pmp+0x172>
    3322:	67a9                	lui	a5,0xa
    3324:	98c78693          	add	a3,a5,-1652 # 998c <_lseek+0x470>
    3328:	67a9                	lui	a5,0xa
    332a:	bcc78613          	add	a2,a5,-1076 # 9bcc <__func__.0>
    332e:	27500593          	li	a1,629
    3332:	67a9                	lui	a5,0xa
    3334:	9ac78513          	add	a0,a5,-1620 # 99ac <_lseek+0x490>
    3338:	26c010ef          	jal	45a4 <__assert_func>
        assert((start_addr & (length - 1U)) == 0U);
    333c:	10012783          	lw	a5,256(sp)
    3340:	fff78713          	add	a4,a5,-1
    3344:	10812783          	lw	a5,264(sp)
    3348:	8ff9                	and	a5,a5,a4
    334a:	cf91                	beqz	a5,3366 <board_init_pmp+0x19c>
    334c:	67a9                	lui	a5,0xa
    334e:	9ec78693          	add	a3,a5,-1556 # 99ec <_lseek+0x4d0>
    3352:	67a9                	lui	a5,0xa
    3354:	bcc78613          	add	a2,a5,-1076 # 9bcc <__func__.0>
    3358:	27600593          	li	a1,630
    335c:	67a9                	lui	a5,0xa
    335e:	9ac78513          	add	a0,a5,-1620 # 99ac <_lseek+0x490>
    3362:	242010ef          	jal	45a4 <__assert_func>
        pmp_entry[index].pmp_addr = PMP_NAPOT_ADDR(start_addr, length);
    3366:	10812783          	lw	a5,264(sp)
    336a:	0027d713          	srl	a4,a5,0x2
    336e:	10012783          	lw	a5,256(sp)
    3372:	17fd                	add	a5,a5,-1
    3374:	838d                	srl	a5,a5,0x3
    3376:	00f766b3          	or	a3,a4,a5
    337a:	10012783          	lw	a5,256(sp)
    337e:	838d                	srl	a5,a5,0x3
    3380:	fff7c713          	not	a4,a5
    3384:	10f14783          	lbu	a5,271(sp)
    3388:	8f75                	and	a4,a4,a3
    338a:	0792                	sll	a5,a5,0x4
    338c:	11078793          	add	a5,a5,272
    3390:	978a                	add	a5,a5,sp
    3392:	eee7aa23          	sw	a4,-268(a5)
        pmp_entry[index].pmp_cfg.val = PMP_CFG(READ_EN, WRITE_EN, EXECUTE_EN, ADDR_MATCH_NAPOT, REG_UNLOCK);
    3396:	10f14783          	lbu	a5,271(sp)
    339a:	0792                	sll	a5,a5,0x4
    339c:	11078793          	add	a5,a5,272
    33a0:	978a                	add	a5,a5,sp
    33a2:	477d                	li	a4,31
    33a4:	eee78823          	sb	a4,-272(a5)
        pmp_entry[index].pma_addr = PMA_NAPOT_ADDR(start_addr, length);
    33a8:	10812783          	lw	a5,264(sp)
    33ac:	0027d713          	srl	a4,a5,0x2
    33b0:	10012783          	lw	a5,256(sp)
    33b4:	17fd                	add	a5,a5,-1
    33b6:	838d                	srl	a5,a5,0x3
    33b8:	00f766b3          	or	a3,a4,a5
    33bc:	10012783          	lw	a5,256(sp)
    33c0:	838d                	srl	a5,a5,0x3
    33c2:	fff7c713          	not	a4,a5
    33c6:	10f14783          	lbu	a5,271(sp)
    33ca:	8f75                	and	a4,a4,a3
    33cc:	0792                	sll	a5,a5,0x4
    33ce:	11078793          	add	a5,a5,272
    33d2:	978a                	add	a5,a5,sp
    33d4:	eee7ae23          	sw	a4,-260(a5)
        pmp_entry[index].pma_cfg.val = PMA_CFG(ADDR_MATCH_NAPOT, MEM_TYPE_MEM_NON_CACHE_BUF, AMO_EN);
    33d8:	10f14783          	lbu	a5,271(sp)
    33dc:	0792                	sll	a5,a5,0x4
    33de:	11078793          	add	a5,a5,272
    33e2:	978a                	add	a5,a5,sp
    33e4:	473d                	li	a4,15
    33e6:	eee78c23          	sb	a4,-264(a5)
        index++;
    33ea:	10f14783          	lbu	a5,271(sp)
    33ee:	0785                	add	a5,a5,1
    33f0:	10f107a3          	sb	a5,271(sp)
    }

    pmp_config(&pmp_entry[0], index);
    33f4:	10f14703          	lbu	a4,271(sp)
    33f8:	878a                	mv	a5,sp
    33fa:	85ba                	mv	a1,a4
    33fc:	853e                	mv	a0,a5
    33fe:	5ff000ef          	jal	41fc <pmp_config>
}
    3402:	0001                	nop
    3404:	11c12083          	lw	ra,284(sp)
    3408:	6115                	add	sp,sp,288
    340a:	8082                	ret

0000340c <enable_plic_feature>:
#ifndef CONFIG_DISABLE_GLOBAL_IRQ_ON_STARTUP
#define CONFIG_DISABLE_GLOBAL_IRQ_ON_STARTUP 0
#endif

void enable_plic_feature(void)
{
    340c:	1141                	add	sp,sp,-16
    uint32_t plic_feature = 0;
    340e:	c602                	sw	zero,12(sp)
#if !defined(USE_NONVECTOR_MODE) || (USE_NONVECTOR_MODE == 0)
    /* enabled vector mode and preemptive priority interrupt */
    plic_feature |= HPM_PLIC_FEATURE_VECTORED_MODE;
    3410:	47b2                	lw	a5,12(sp)
    3412:	0027e793          	or	a5,a5,2
    3416:	c63e                	sw	a5,12(sp)
#endif
#if !defined(DISABLE_IRQ_PREEMPTIVE) || (DISABLE_IRQ_PREEMPTIVE == 0)
    /* enabled preemptive priority interrupt */
    plic_feature |= HPM_PLIC_FEATURE_PREEMPTIVE_PRIORITY_IRQ;
    3418:	47b2                	lw	a5,12(sp)
    341a:	0017e793          	or	a5,a5,1
    341e:	c63e                	sw	a5,12(sp)
    3420:	e40007b7          	lui	a5,0xe4000
    3424:	c43e                	sw	a5,8(sp)
    3426:	47b2                	lw	a5,12(sp)
    3428:	c23e                	sw	a5,4(sp)
    *(volatile uint32_t *)(base + HPM_PLIC_FEATURE_OFFSET) = feature;
    342a:	47a2                	lw	a5,8(sp)
    342c:	4712                	lw	a4,4(sp)
    342e:	c398                	sw	a4,0(a5)
}
    3430:	0001                	nop
#endif
    __plic_set_feature(HPM_PLIC_BASE, plic_feature);
}
    3432:	0001                	nop
    3434:	0141                	add	sp,sp,16
    3436:	8082                	ret

00003438 <system_init>:

__attribute__((weak)) void system_init(void)
{
    3438:	7179                	add	sp,sp,-48
    343a:	d606                	sw	ra,44(sp)
    343c:	47a1                	li	a5,8
    343e:	c83e                	sw	a5,16(sp)
    return read_clear_csr(CSR_MSTATUS, mask);
    3440:	c602                	sw	zero,12(sp)
    3442:	47c2                	lw	a5,16(sp)
    3444:	3007b7f3          	csrrc	a5,mstatus,a5
    3448:	c63e                	sw	a5,12(sp)
    344a:	47b2                	lw	a5,12(sp)
    344c:	0001                	nop
    clear_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
    344e:	6785                	lui	a5,0x1
    3450:	80078793          	add	a5,a5,-2048 # 800 <__udivdi3>
    3454:	3047b073          	csrc	mie,a5
}
    3458:	0001                	nop
    disable_global_irq(CSR_MSTATUS_MIE_MASK);
    disable_irq_from_intc();
    enable_plic_feature();
    345a:	3f4d                	jal	340c <enable_plic_feature>
    set_csr(CSR_MIE, CSR_MIE_MEIE_MASK);
    345c:	6785                	lui	a5,0x1
    345e:	80078793          	add	a5,a5,-2048 # 800 <__udivdi3>
    3462:	3047a073          	csrs	mie,a5
}
    3466:	0001                	nop
    3468:	47a1                	li	a5,8
    346a:	ca3e                	sw	a5,20(sp)
    set_csr(CSR_MSTATUS, mask);
    346c:	47d2                	lw	a5,20(sp)
    346e:	3007a073          	csrs	mstatus,a5
}
    3472:	0001                	nop
#if !CONFIG_DISABLE_GLOBAL_IRQ_ON_STARTUP
    enable_global_irq(CSR_MSTATUS_MIE_MASK);
#endif

#ifndef CONFIG_NOT_ENALBE_ACCESS_TO_CYCLE_CSR
    uint32_t mcounteren = read_csr(CSR_MCOUNTEREN);
    3474:	306027f3          	csrr	a5,mcounteren
    3478:	ce3e                	sw	a5,28(sp)
    347a:	47f2                	lw	a5,28(sp)
    347c:	cc3e                	sw	a5,24(sp)
    write_csr(CSR_MCOUNTEREN, mcounteren | 1); /* Enable MCYCLE */
    347e:	47e2                	lw	a5,24(sp)
    3480:	0017e793          	or	a5,a5,1
    3484:	30679073          	csrw	mcounteren,a5
#endif

#if defined(CONFIG_ENABLE_BPOR_RETENTION) && CONFIG_ENABLE_BPOR_RETENTION
    bpor_enable_reg_value_retention(HPM_BPOR);
#endif
}
    3488:	0001                	nop
    348a:	50b2                	lw	ra,44(sp)
    348c:	6145                	add	sp,sp,48
    348e:	8082                	ret

00003490 <sysctl_resource_target_is_busy>:
    3490:	1141                	add	sp,sp,-16
    3492:	c62a                	sw	a0,12(sp)
    3494:	c42e                	sw	a1,8(sp)
    3496:	4732                	lw	a4,12(sp)
    3498:	47a2                	lw	a5,8(sp)
    349a:	078a                	sll	a5,a5,0x2
    349c:	97ba                	add	a5,a5,a4
    349e:	4398                	lw	a4,0(a5)
    34a0:	400007b7          	lui	a5,0x40000
    34a4:	8ff9                	and	a5,a5,a4
    34a6:	00f037b3          	snez	a5,a5
    34aa:	0ff7f793          	zext.b	a5,a5
    34ae:	853e                	mv	a0,a5
    34b0:	0141                	add	sp,sp,16
    34b2:	8082                	ret

000034b4 <sysctl_enable_group_resource>:
{
    34b4:	7179                	add	sp,sp,-48
    34b6:	d606                	sw	ra,44(sp)
    34b8:	c62a                	sw	a0,12(sp)
    34ba:	87ae                	mv	a5,a1
    34bc:	c232                	sw	a2,4(sp)
    34be:	8736                	mv	a4,a3
    34c0:	00f105a3          	sb	a5,11(sp)
    34c4:	87ba                	mv	a5,a4
    34c6:	00f10523          	sb	a5,10(sp)
    if (resource < sysctl_resource_linkable_start) {
    34ca:	4712                	lw	a4,4(sp)
    34cc:	0ff00793          	li	a5,255
    34d0:	00e7e463          	bltu	a5,a4,34d8 <sysctl_enable_group_resource+0x24>
        return status_invalid_argument;
    34d4:	4789                	li	a5,2
    34d6:	a8c1                	j	35a6 <sysctl_enable_group_resource+0xf2>
    index = (resource - sysctl_resource_linkable_start) / 32;
    34d8:	4792                	lw	a5,4(sp)
    34da:	f0078793          	add	a5,a5,-256 # 3fffff00 <__share_mem_end__+0x3ee7ff00>
    34de:	8395                	srl	a5,a5,0x5
    34e0:	ce3e                	sw	a5,28(sp)
    offset = (resource - sysctl_resource_linkable_start) % 32;
    34e2:	4792                	lw	a5,4(sp)
    34e4:	8bfd                	and	a5,a5,31
    34e6:	cc3e                	sw	a5,24(sp)
    switch (group) {
    34e8:	00b14783          	lbu	a5,11(sp)
    34ec:	c789                	beqz	a5,34f6 <sysctl_enable_group_resource+0x42>
    34ee:	4705                	li	a4,1
    34f0:	04e78c63          	beq	a5,a4,3548 <sysctl_enable_group_resource+0x94>
    34f4:	a05d                	j	359a <sysctl_enable_group_resource+0xe6>
        ptr->GROUP0[index].VALUE = (ptr->GROUP0[index].VALUE & ~(1UL << offset))
    34f6:	4732                	lw	a4,12(sp)
    34f8:	47f2                	lw	a5,28(sp)
    34fa:	08078793          	add	a5,a5,128
    34fe:	0792                	sll	a5,a5,0x4
    3500:	97ba                	add	a5,a5,a4
    3502:	4398                	lw	a4,0(a5)
    3504:	47e2                	lw	a5,24(sp)
    3506:	4685                	li	a3,1
    3508:	00f697b3          	sll	a5,a3,a5
    350c:	fff7c793          	not	a5,a5
    3510:	8f7d                	and	a4,a4,a5
            | (enable ? (1UL << offset) : 0);
    3512:	00a14783          	lbu	a5,10(sp)
    3516:	c791                	beqz	a5,3522 <sysctl_enable_group_resource+0x6e>
    3518:	47e2                	lw	a5,24(sp)
    351a:	4685                	li	a3,1
    351c:	00f697b3          	sll	a5,a3,a5
    3520:	a011                	j	3524 <sysctl_enable_group_resource+0x70>
    3522:	4781                	li	a5,0
    3524:	8f5d                	or	a4,a4,a5
        ptr->GROUP0[index].VALUE = (ptr->GROUP0[index].VALUE & ~(1UL << offset))
    3526:	46b2                	lw	a3,12(sp)
    3528:	47f2                	lw	a5,28(sp)
    352a:	08078793          	add	a5,a5,128
    352e:	0792                	sll	a5,a5,0x4
    3530:	97b6                	add	a5,a5,a3
    3532:	c398                	sw	a4,0(a5)
        if (enable) {
    3534:	00a14783          	lbu	a5,10(sp)
    3538:	c3bd                	beqz	a5,359e <sysctl_enable_group_resource+0xea>
            while (sysctl_resource_target_is_busy(ptr, resource)) {
    353a:	0001                	nop
    353c:	4592                	lw	a1,4(sp)
    353e:	4532                	lw	a0,12(sp)
    3540:	3f81                	jal	3490 <sysctl_resource_target_is_busy>
    3542:	87aa                	mv	a5,a0
    3544:	ffe5                	bnez	a5,353c <sysctl_enable_group_resource+0x88>
        break;
    3546:	a8a1                	j	359e <sysctl_enable_group_resource+0xea>
        ptr->GROUP1[index].VALUE = (ptr->GROUP1[index].VALUE & ~(1UL << offset))
    3548:	4732                	lw	a4,12(sp)
    354a:	47f2                	lw	a5,28(sp)
    354c:	08478793          	add	a5,a5,132
    3550:	0792                	sll	a5,a5,0x4
    3552:	97ba                	add	a5,a5,a4
    3554:	4398                	lw	a4,0(a5)
    3556:	47e2                	lw	a5,24(sp)
    3558:	4685                	li	a3,1
    355a:	00f697b3          	sll	a5,a3,a5
    355e:	fff7c793          	not	a5,a5
    3562:	8f7d                	and	a4,a4,a5
            | (enable ? (1UL << offset) : 0);
    3564:	00a14783          	lbu	a5,10(sp)
    3568:	c791                	beqz	a5,3574 <sysctl_enable_group_resource+0xc0>
    356a:	47e2                	lw	a5,24(sp)
    356c:	4685                	li	a3,1
    356e:	00f697b3          	sll	a5,a3,a5
    3572:	a011                	j	3576 <sysctl_enable_group_resource+0xc2>
    3574:	4781                	li	a5,0
    3576:	8f5d                	or	a4,a4,a5
        ptr->GROUP1[index].VALUE = (ptr->GROUP1[index].VALUE & ~(1UL << offset))
    3578:	46b2                	lw	a3,12(sp)
    357a:	47f2                	lw	a5,28(sp)
    357c:	08478793          	add	a5,a5,132
    3580:	0792                	sll	a5,a5,0x4
    3582:	97b6                	add	a5,a5,a3
    3584:	c398                	sw	a4,0(a5)
        if (enable) {
    3586:	00a14783          	lbu	a5,10(sp)
    358a:	cf81                	beqz	a5,35a2 <sysctl_enable_group_resource+0xee>
            while (sysctl_resource_target_is_busy(ptr, resource)) {
    358c:	0001                	nop
    358e:	4592                	lw	a1,4(sp)
    3590:	4532                	lw	a0,12(sp)
    3592:	3dfd                	jal	3490 <sysctl_resource_target_is_busy>
    3594:	87aa                	mv	a5,a0
    3596:	ffe5                	bnez	a5,358e <sysctl_enable_group_resource+0xda>
        break;
    3598:	a029                	j	35a2 <sysctl_enable_group_resource+0xee>
        return status_invalid_argument;
    359a:	4789                	li	a5,2
    359c:	a029                	j	35a6 <sysctl_enable_group_resource+0xf2>
        break;
    359e:	0001                	nop
    35a0:	a011                	j	35a4 <sysctl_enable_group_resource+0xf0>
        break;
    35a2:	0001                	nop
    return status_success;
    35a4:	4781                	li	a5,0
}
    35a6:	853e                	mv	a0,a5
    35a8:	50b2                	lw	ra,44(sp)
    35aa:	6145                	add	sp,sp,48
    35ac:	8082                	ret

000035ae <pllctl_get_div>:
 * @param [in] pll Index of the PLL to query
 * @param [in] div_index Divider index (0: DIV0, 1: DIV1)
 * @return Current divider value (1-based) or error status
 */
static inline hpm_stat_t pllctl_get_div(PLLCTL_Type *ptr, uint8_t pll, uint8_t div_index)
{
    35ae:	1141                	add	sp,sp,-16
    35b0:	c62a                	sw	a0,12(sp)
    35b2:	87ae                	mv	a5,a1
    35b4:	8732                	mv	a4,a2
    35b6:	00f105a3          	sb	a5,11(sp)
    35ba:	87ba                	mv	a5,a4
    35bc:	00f10523          	sb	a5,10(sp)
    if ((pll > (PLLCTL_SOC_PLL_MAX_COUNT - 1))
    35c0:	00b14703          	lbu	a4,11(sp)
    35c4:	4791                	li	a5,4
    35c6:	00e7ec63          	bltu	a5,a4,35de <pllctl_get_div+0x30>
            || !(PLLCTL_SOC_PLL_HAS_DIV0(pll))) {
    35ca:	00b14703          	lbu	a4,11(sp)
    35ce:	4785                	li	a5,1
    35d0:	00f70963          	beq	a4,a5,35e2 <pllctl_get_div+0x34>
    35d4:	00b14703          	lbu	a4,11(sp)
    35d8:	4789                	li	a5,2
    35da:	00f70463          	beq	a4,a5,35e2 <pllctl_get_div+0x34>
        return status_invalid_argument;
    35de:	4789                	li	a5,2
    35e0:	a80d                	j	3612 <pllctl_get_div+0x64>
    }
    if (div_index) {
    35e2:	00a14783          	lbu	a5,10(sp)
    35e6:	cf81                	beqz	a5,35fe <pllctl_get_div+0x50>
        return PLLCTL_PLL_DIV0_DIV_GET(ptr->PLL[pll].DIV1) + 1;
    35e8:	00b14783          	lbu	a5,11(sp)
    35ec:	4732                	lw	a4,12(sp)
    35ee:	079e                	sll	a5,a5,0x7
    35f0:	97ba                	add	a5,a5,a4
    35f2:	0c47a783          	lw	a5,196(a5)
    35f6:	0ff7f793          	zext.b	a5,a5
    35fa:	0785                	add	a5,a5,1
    35fc:	a819                	j	3612 <pllctl_get_div+0x64>
    } else {
        return PLLCTL_PLL_DIV0_DIV_GET(ptr->PLL[pll].DIV0) + 1;
    35fe:	00b14783          	lbu	a5,11(sp)
    3602:	4732                	lw	a4,12(sp)
    3604:	079e                	sll	a5,a5,0x7
    3606:	97ba                	add	a5,a5,a4
    3608:	0c07a783          	lw	a5,192(a5)
    360c:	0ff7f793          	zext.b	a5,a5
    3610:	0785                	add	a5,a5,1
    }
}
    3612:	853e                	mv	a0,a5
    3614:	0141                	add	sp,sp,16
    3616:	8082                	ret

00003618 <clock_get_frequency>:

/***********************************************************************************************************************
 * Codes
 **********************************************************************************************************************/
uint32_t clock_get_frequency(clock_name_t clock_name)
{
    3618:	7179                	add	sp,sp,-48
    361a:	d606                	sw	ra,44(sp)
    361c:	c62a                	sw	a0,12(sp)
    uint32_t clk_freq = 0UL;
    361e:	ce02                	sw	zero,28(sp)
    uint32_t clk_src_type = GET_CLK_SRC_GROUP_FROM_NAME(clock_name);
    3620:	47b2                	lw	a5,12(sp)
    3622:	83a1                	srl	a5,a5,0x8
    3624:	0ff7f793          	zext.b	a5,a5
    3628:	cc3e                	sw	a5,24(sp)
    uint32_t node_or_instance = GET_CLK_NODE_FROM_NAME(clock_name);
    362a:	47b2                	lw	a5,12(sp)
    362c:	0ff7f793          	zext.b	a5,a5
    3630:	ca3e                	sw	a5,20(sp)
    switch (clk_src_type) {
    3632:	4762                	lw	a4,24(sp)
    3634:	47b1                	li	a5,12
    3636:	08e7e263          	bltu	a5,a4,36ba <clock_get_frequency+0xa2>
    363a:	47e2                	lw	a5,24(sp)
    363c:	00279713          	sll	a4,a5,0x2
    3640:	67a9                	lui	a5,0xa
    3642:	c0c78793          	add	a5,a5,-1012 # 9c0c <s_wdgs+0x10>
    3646:	97ba                	add	a5,a5,a4
    3648:	439c                	lw	a5,0(a5)
    364a:	8782                	jr	a5
    case CLK_SRC_GROUP_COMMON:
        clk_freq = get_frequency_for_ip_in_common_group((clock_node_t) node_or_instance);
    364c:	4552                	lw	a0,20(sp)
    364e:	22b5                	jal	37ba <get_frequency_for_ip_in_common_group>
    3650:	ce2a                	sw	a0,28(sp)
        break;
    3652:	a0b5                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_ADC:
        clk_freq = get_frequency_for_i2s_or_adc(CLK_SRC_GROUP_ADC, node_or_instance);
    3654:	45d2                	lw	a1,20(sp)
    3656:	4505                	li	a0,1
    3658:	22d9                	jal	381e <get_frequency_for_i2s_or_adc>
    365a:	ce2a                	sw	a0,28(sp)
        break;
    365c:	a08d                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_I2S:
        clk_freq = get_frequency_for_i2s_or_adc(CLK_SRC_GROUP_I2S, node_or_instance);
    365e:	45d2                	lw	a1,20(sp)
    3660:	4509                	li	a0,2
    3662:	2a75                	jal	381e <get_frequency_for_i2s_or_adc>
    3664:	ce2a                	sw	a0,28(sp)
        break;
    3666:	a8a1                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_WDG:
        clk_freq = get_frequency_for_wdg(node_or_instance);
    3668:	4552                	lw	a0,20(sp)
    366a:	2ca5                	jal	38e2 <get_frequency_for_wdg>
    366c:	ce2a                	sw	a0,28(sp)
        break;
    366e:	a881                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_PWDG:
        clk_freq = get_frequency_for_pwdg();
    3670:	244d                	jal	3912 <get_frequency_for_pwdg>
    3672:	ce2a                	sw	a0,28(sp)
        break;
    3674:	a0a9                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_PMIC:
        clk_freq = FREQ_PRESET1_OSC0_CLK0;
    3676:	016e37b7          	lui	a5,0x16e3
    367a:	60078793          	add	a5,a5,1536 # 16e3600 <__share_mem_end__+0x563600>
    367e:	ce3e                	sw	a5,28(sp)
        break;
    3680:	a83d                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_AHB:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_ahb0);
    3682:	451d                	li	a0,7
    3684:	2a1d                	jal	37ba <get_frequency_for_ip_in_common_group>
    3686:	ce2a                	sw	a0,28(sp)
        break;
    3688:	a81d                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_AXI0:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi0);
    368a:	4511                	li	a0,4
    368c:	223d                	jal	37ba <get_frequency_for_ip_in_common_group>
    368e:	ce2a                	sw	a0,28(sp)
        break;
    3690:	a03d                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_AXI1:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi1);
    3692:	4515                	li	a0,5
    3694:	221d                	jal	37ba <get_frequency_for_ip_in_common_group>
    3696:	ce2a                	sw	a0,28(sp)
        break;
    3698:	a01d                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_AXI2:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_axi2);
    369a:	4519                	li	a0,6
    369c:	2a39                	jal	37ba <get_frequency_for_ip_in_common_group>
    369e:	ce2a                	sw	a0,28(sp)
        break;
    36a0:	a839                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_CPU0:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_cpu0);
    36a2:	4501                	li	a0,0
    36a4:	2a19                	jal	37ba <get_frequency_for_ip_in_common_group>
    36a6:	ce2a                	sw	a0,28(sp)
        break;
    36a8:	a819                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_CPU1:
        clk_freq = get_frequency_for_ip_in_common_group(clock_node_cpu1);
    36aa:	4509                	li	a0,2
    36ac:	2239                	jal	37ba <get_frequency_for_ip_in_common_group>
    36ae:	ce2a                	sw	a0,28(sp)
        break;
    36b0:	a039                	j	36be <clock_get_frequency+0xa6>
    case CLK_SRC_GROUP_SRC:
        clk_freq = get_frequency_for_source((clock_source_t) node_or_instance);
    36b2:	4552                	lw	a0,20(sp)
    36b4:	2811                	jal	36c8 <get_frequency_for_source>
    36b6:	ce2a                	sw	a0,28(sp)
        break;
    36b8:	a019                	j	36be <clock_get_frequency+0xa6>
    default:
        clk_freq = 0UL;
    36ba:	ce02                	sw	zero,28(sp)
        break;
    36bc:	0001                	nop
    }
    return clk_freq;
    36be:	47f2                	lw	a5,28(sp)
}
    36c0:	853e                	mv	a0,a5
    36c2:	50b2                	lw	ra,44(sp)
    36c4:	6145                	add	sp,sp,48
    36c6:	8082                	ret

000036c8 <get_frequency_for_source>:

uint32_t get_frequency_for_source(clock_source_t source)
{
    36c8:	7179                	add	sp,sp,-48
    36ca:	d606                	sw	ra,44(sp)
    36cc:	c62a                	sw	a0,12(sp)
    uint32_t clk_freq = 0UL;
    36ce:	ce02                	sw	zero,28(sp)
    uint32_t div = 1;
    36d0:	4785                	li	a5,1
    36d2:	cc3e                	sw	a5,24(sp)
    switch (source) {
    36d4:	4732                	lw	a4,12(sp)
    36d6:	479d                	li	a5,7
    36d8:	0ce7ea63          	bltu	a5,a4,37ac <get_frequency_for_source+0xe4>
    36dc:	47b2                	lw	a5,12(sp)
    36de:	00279713          	sll	a4,a5,0x2
    36e2:	67a9                	lui	a5,0xa
    36e4:	c4078793          	add	a5,a5,-960 # 9c40 <s_wdgs+0x44>
    36e8:	97ba                	add	a5,a5,a4
    36ea:	439c                	lw	a5,0(a5)
    36ec:	8782                	jr	a5
    case clock_source_osc0_clk0:
        clk_freq = FREQ_PRESET1_OSC0_CLK0;
    36ee:	016e37b7          	lui	a5,0x16e3
    36f2:	60078793          	add	a5,a5,1536 # 16e3600 <__share_mem_end__+0x563600>
    36f6:	ce3e                	sw	a5,28(sp)
        break;
    36f8:	a865                	j	37b0 <get_frequency_for_source+0xe8>
    case clock_source_pll0_clk0:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 0U);
    36fa:	4581                	li	a1,0
    36fc:	f4100537          	lui	a0,0xf4100
    3700:	3cb000ef          	jal	42ca <pllctl_get_pll_freq_in_hz>
    3704:	ce2a                	sw	a0,28(sp)
        break;
    3706:	a06d                	j	37b0 <get_frequency_for_source+0xe8>
    case clock_source_pll1_clk0:
        div = pllctl_get_div(HPM_PLLCTL, 1, 0);
    3708:	4601                	li	a2,0
    370a:	4585                	li	a1,1
    370c:	f4100537          	lui	a0,0xf4100
    3710:	3d79                	jal	35ae <pllctl_get_div>
    3712:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 1U) / div;
    3714:	4585                	li	a1,1
    3716:	f4100537          	lui	a0,0xf4100
    371a:	3b1000ef          	jal	42ca <pllctl_get_pll_freq_in_hz>
    371e:	872a                	mv	a4,a0
    3720:	47e2                	lw	a5,24(sp)
    3722:	02f757b3          	divu	a5,a4,a5
    3726:	ce3e                	sw	a5,28(sp)
        break;
    3728:	a061                	j	37b0 <get_frequency_for_source+0xe8>
    case clock_source_pll1_clk1:
        div = pllctl_get_div(HPM_PLLCTL, 1, 1);
    372a:	4605                	li	a2,1
    372c:	4585                	li	a1,1
    372e:	f4100537          	lui	a0,0xf4100
    3732:	3db5                	jal	35ae <pllctl_get_div>
    3734:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 1U) / div;
    3736:	4585                	li	a1,1
    3738:	f4100537          	lui	a0,0xf4100
    373c:	38f000ef          	jal	42ca <pllctl_get_pll_freq_in_hz>
    3740:	872a                	mv	a4,a0
    3742:	47e2                	lw	a5,24(sp)
    3744:	02f757b3          	divu	a5,a4,a5
    3748:	ce3e                	sw	a5,28(sp)
        break;
    374a:	a09d                	j	37b0 <get_frequency_for_source+0xe8>
    case clock_source_pll2_clk0:
        div = pllctl_get_div(HPM_PLLCTL, 2, 0);
    374c:	4601                	li	a2,0
    374e:	4589                	li	a1,2
    3750:	f4100537          	lui	a0,0xf4100
    3754:	3da9                	jal	35ae <pllctl_get_div>
    3756:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 2U) / div;
    3758:	4589                	li	a1,2
    375a:	f4100537          	lui	a0,0xf4100
    375e:	36d000ef          	jal	42ca <pllctl_get_pll_freq_in_hz>
    3762:	872a                	mv	a4,a0
    3764:	47e2                	lw	a5,24(sp)
    3766:	02f757b3          	divu	a5,a4,a5
    376a:	ce3e                	sw	a5,28(sp)
        break;
    376c:	a091                	j	37b0 <get_frequency_for_source+0xe8>
    case clock_source_pll2_clk1:
        div = pllctl_get_div(HPM_PLLCTL, 2, 1);
    376e:	4605                	li	a2,1
    3770:	4589                	li	a1,2
    3772:	f4100537          	lui	a0,0xf4100
    3776:	3d25                	jal	35ae <pllctl_get_div>
    3778:	cc2a                	sw	a0,24(sp)
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 2U) / div;
    377a:	4589                	li	a1,2
    377c:	f4100537          	lui	a0,0xf4100
    3780:	34b000ef          	jal	42ca <pllctl_get_pll_freq_in_hz>
    3784:	872a                	mv	a4,a0
    3786:	47e2                	lw	a5,24(sp)
    3788:	02f757b3          	divu	a5,a4,a5
    378c:	ce3e                	sw	a5,28(sp)
        break;
    378e:	a00d                	j	37b0 <get_frequency_for_source+0xe8>
    case clock_source_pll3_clk0:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 3U);
    3790:	458d                	li	a1,3
    3792:	f4100537          	lui	a0,0xf4100
    3796:	335000ef          	jal	42ca <pllctl_get_pll_freq_in_hz>
    379a:	ce2a                	sw	a0,28(sp)
        break;
    379c:	a811                	j	37b0 <get_frequency_for_source+0xe8>
    case clock_source_pll4_clk0:
        clk_freq = pllctl_get_pll_freq_in_hz(HPM_PLLCTL, 4U);
    379e:	4591                	li	a1,4
    37a0:	f4100537          	lui	a0,0xf4100
    37a4:	327000ef          	jal	42ca <pllctl_get_pll_freq_in_hz>
    37a8:	ce2a                	sw	a0,28(sp)
        break;
    37aa:	a019                	j	37b0 <get_frequency_for_source+0xe8>
    default:
        clk_freq = 0UL;
    37ac:	ce02                	sw	zero,28(sp)
        break;
    37ae:	0001                	nop
    }

    return clk_freq;
    37b0:	47f2                	lw	a5,28(sp)
}
    37b2:	853e                	mv	a0,a5
    37b4:	50b2                	lw	ra,44(sp)
    37b6:	6145                	add	sp,sp,48
    37b8:	8082                	ret

000037ba <get_frequency_for_ip_in_common_group>:

static uint32_t get_frequency_for_ip_in_common_group(clock_node_t node)
{
    37ba:	7139                	add	sp,sp,-64
    37bc:	de06                	sw	ra,60(sp)
    37be:	c62a                	sw	a0,12(sp)
    uint32_t clk_freq = 0UL;
    37c0:	d602                	sw	zero,44(sp)
    uint32_t node_or_instance = GET_CLK_NODE_FROM_NAME(node);
    37c2:	47b2                	lw	a5,12(sp)
    37c4:	0ff7f793          	zext.b	a5,a5
    37c8:	d43e                	sw	a5,40(sp)

    if (node_or_instance < clock_node_end) {
    37ca:	5722                	lw	a4,40(sp)
    37cc:	04a00793          	li	a5,74
    37d0:	04e7e263          	bltu	a5,a4,3814 <get_frequency_for_ip_in_common_group+0x5a>
        uint32_t clk_node = (uint32_t) node_or_instance;
    37d4:	57a2                	lw	a5,40(sp)
    37d6:	d23e                	sw	a5,36(sp)

        uint32_t clk_div = 1UL + SYSCTL_CLOCK_DIV_GET(HPM_SYSCTL->CLOCK[clk_node]);
    37d8:	f4000737          	lui	a4,0xf4000
    37dc:	5792                	lw	a5,36(sp)
    37de:	60078793          	add	a5,a5,1536
    37e2:	078a                	sll	a5,a5,0x2
    37e4:	97ba                	add	a5,a5,a4
    37e6:	439c                	lw	a5,0(a5)
    37e8:	0ff7f793          	zext.b	a5,a5
    37ec:	0785                	add	a5,a5,1
    37ee:	d03e                	sw	a5,32(sp)
        clock_source_t clk_mux = (clock_source_t) SYSCTL_CLOCK_MUX_GET(HPM_SYSCTL->CLOCK[clk_node]);
    37f0:	f4000737          	lui	a4,0xf4000
    37f4:	5792                	lw	a5,36(sp)
    37f6:	60078793          	add	a5,a5,1536
    37fa:	078a                	sll	a5,a5,0x2
    37fc:	97ba                	add	a5,a5,a4
    37fe:	439c                	lw	a5,0(a5)
    3800:	83a1                	srl	a5,a5,0x8
    3802:	8bbd                	and	a5,a5,15
    3804:	ce3e                	sw	a5,28(sp)
        clk_freq = get_frequency_for_source(clk_mux) / clk_div;
    3806:	4572                	lw	a0,28(sp)
    3808:	35c1                	jal	36c8 <get_frequency_for_source>
    380a:	872a                	mv	a4,a0
    380c:	5782                	lw	a5,32(sp)
    380e:	02f757b3          	divu	a5,a4,a5
    3812:	d63e                	sw	a5,44(sp)
    }
    return clk_freq;
    3814:	57b2                	lw	a5,44(sp)
}
    3816:	853e                	mv	a0,a5
    3818:	50f2                	lw	ra,60(sp)
    381a:	6121                	add	sp,sp,64
    381c:	8082                	ret

0000381e <get_frequency_for_i2s_or_adc>:

static uint32_t get_frequency_for_i2s_or_adc(uint32_t clk_src_type, uint32_t instance)
{
    381e:	7139                	add	sp,sp,-64
    3820:	de06                	sw	ra,60(sp)
    3822:	c62a                	sw	a0,12(sp)
    3824:	c42e                	sw	a1,8(sp)
    uint32_t clk_freq = 0UL;
    3826:	d602                	sw	zero,44(sp)
    bool is_mux_valid = false;
    3828:	020105a3          	sb	zero,43(sp)
    clock_node_t node = clock_node_end;
    382c:	04b00793          	li	a5,75
    3830:	d23e                	sw	a5,36(sp)
    if (clk_src_type == CLK_SRC_GROUP_ADC) {
    3832:	4732                	lw	a4,12(sp)
    3834:	4785                	li	a5,1
    3836:	04f71363          	bne	a4,a5,387c <get_frequency_for_i2s_or_adc+0x5e>
        uint32_t adc_index = instance;
    383a:	47a2                	lw	a5,8(sp)
    383c:	cc3e                	sw	a5,24(sp)
        if (adc_index < ADC_INSTANCE_NUM) {
    383e:	4762                	lw	a4,24(sp)
    3840:	478d                	li	a5,3
    3842:	06e7ed63          	bltu	a5,a4,38bc <get_frequency_for_i2s_or_adc+0x9e>
            uint32_t mux_in_reg = SYSCTL_ADCCLK_MUX_GET(HPM_SYSCTL->ADCCLK[adc_index]);
    3846:	f4000737          	lui	a4,0xf4000
    384a:	47e2                	lw	a5,24(sp)
    384c:	70078793          	add	a5,a5,1792
    3850:	078a                	sll	a5,a5,0x2
    3852:	97ba                	add	a5,a5,a4
    3854:	439c                	lw	a5,0(a5)
    3856:	83a1                	srl	a5,a5,0x8
    3858:	8b9d                	and	a5,a5,7
    385a:	ca3e                	sw	a5,20(sp)
            if (mux_in_reg < ARRAY_SIZE(s_adc_clk_mux_node)) {
    385c:	4752                	lw	a4,20(sp)
    385e:	478d                	li	a5,3
    3860:	04e7ee63          	bltu	a5,a4,38bc <get_frequency_for_i2s_or_adc+0x9e>
                node = s_adc_clk_mux_node[mux_in_reg];
    3864:	67a9                	lui	a5,0xa
    3866:	bdc78713          	add	a4,a5,-1060 # 9bdc <s_adc_clk_mux_node>
    386a:	47d2                	lw	a5,20(sp)
    386c:	078a                	sll	a5,a5,0x2
    386e:	97ba                	add	a5,a5,a4
    3870:	439c                	lw	a5,0(a5)
    3872:	d23e                	sw	a5,36(sp)
                is_mux_valid = true;
    3874:	4785                	li	a5,1
    3876:	02f105a3          	sb	a5,43(sp)
    387a:	a089                	j	38bc <get_frequency_for_i2s_or_adc+0x9e>
            }
        }
    } else {
        uint32_t i2s_index = instance;
    387c:	47a2                	lw	a5,8(sp)
    387e:	d03e                	sw	a5,32(sp)
        if (i2s_index < I2S_INSTANCE_NUM) {
    3880:	5702                	lw	a4,32(sp)
    3882:	478d                	li	a5,3
    3884:	02e7ec63          	bltu	a5,a4,38bc <get_frequency_for_i2s_or_adc+0x9e>
            uint32_t mux_in_reg = SYSCTL_I2SCLK_MUX_GET(HPM_SYSCTL->I2SCLK[i2s_index]);
    3888:	f4000737          	lui	a4,0xf4000
    388c:	5782                	lw	a5,32(sp)
    388e:	70478793          	add	a5,a5,1796
    3892:	078a                	sll	a5,a5,0x2
    3894:	97ba                	add	a5,a5,a4
    3896:	439c                	lw	a5,0(a5)
    3898:	83a1                	srl	a5,a5,0x8
    389a:	8b9d                	and	a5,a5,7
    389c:	ce3e                	sw	a5,28(sp)
            if (mux_in_reg < ARRAY_SIZE(s_i2s_clk_mux_node)) {
    389e:	4772                	lw	a4,28(sp)
    38a0:	478d                	li	a5,3
    38a2:	00e7ed63          	bltu	a5,a4,38bc <get_frequency_for_i2s_or_adc+0x9e>
                node = s_i2s_clk_mux_node[mux_in_reg];
    38a6:	67a9                	lui	a5,0xa
    38a8:	bec78713          	add	a4,a5,-1044 # 9bec <s_i2s_clk_mux_node>
    38ac:	47f2                	lw	a5,28(sp)
    38ae:	078a                	sll	a5,a5,0x2
    38b0:	97ba                	add	a5,a5,a4
    38b2:	439c                	lw	a5,0(a5)
    38b4:	d23e                	sw	a5,36(sp)
                is_mux_valid = true;
    38b6:	4785                	li	a5,1
    38b8:	02f105a3          	sb	a5,43(sp)
            }
        }
    }

    if (is_mux_valid) {
    38bc:	02b14783          	lbu	a5,43(sp)
    38c0:	cf81                	beqz	a5,38d8 <get_frequency_for_i2s_or_adc+0xba>
        if (node == clock_node_ahb0) {
    38c2:	5712                	lw	a4,36(sp)
    38c4:	479d                	li	a5,7
    38c6:	00f71663          	bne	a4,a5,38d2 <get_frequency_for_i2s_or_adc+0xb4>
            clk_freq = get_frequency_for_ip_in_common_group(clock_node_ahb0);
    38ca:	451d                	li	a0,7
    38cc:	35fd                	jal	37ba <get_frequency_for_ip_in_common_group>
    38ce:	d62a                	sw	a0,44(sp)
    38d0:	a021                	j	38d8 <get_frequency_for_i2s_or_adc+0xba>
        } else {
            clk_freq = get_frequency_for_ip_in_common_group(node);
    38d2:	5512                	lw	a0,36(sp)
    38d4:	35dd                	jal	37ba <get_frequency_for_ip_in_common_group>
    38d6:	d62a                	sw	a0,44(sp)
        }
    }
    return clk_freq;
    38d8:	57b2                	lw	a5,44(sp)
}
    38da:	853e                	mv	a0,a5
    38dc:	50f2                	lw	ra,60(sp)
    38de:	6121                	add	sp,sp,64
    38e0:	8082                	ret

000038e2 <get_frequency_for_wdg>:

static uint32_t get_frequency_for_wdg(uint32_t instance)
{
    38e2:	7179                	add	sp,sp,-48
    38e4:	d606                	sw	ra,44(sp)
    38e6:	c62a                	sw	a0,12(sp)
    uint32_t freq_in_hz;
    /* EXT clock is chosen */
    if (WDG_CTRL_CLKSEL_GET(s_wdgs[instance]->CTRL) == 0) {
    38e8:	67a9                	lui	a5,0xa
    38ea:	bfc78713          	add	a4,a5,-1028 # 9bfc <s_wdgs>
    38ee:	47b2                	lw	a5,12(sp)
    38f0:	078a                	sll	a5,a5,0x2
    38f2:	97ba                	add	a5,a5,a4
    38f4:	439c                	lw	a5,0(a5)
    38f6:	4b9c                	lw	a5,16(a5)
    38f8:	8b89                	and	a5,a5,2
    38fa:	e789                	bnez	a5,3904 <get_frequency_for_wdg+0x22>
        freq_in_hz = get_frequency_for_ip_in_common_group(clock_node_ahb0);
    38fc:	451d                	li	a0,7
    38fe:	3d75                	jal	37ba <get_frequency_for_ip_in_common_group>
    3900:	ce2a                	sw	a0,28(sp)
    3902:	a019                	j	3908 <get_frequency_for_wdg+0x26>
    }
        /* PCLK is chosen */
    else {
        freq_in_hz = FREQ_32KHz;
    3904:	67a1                	lui	a5,0x8
    3906:	ce3e                	sw	a5,28(sp)
    }

    return freq_in_hz;
    3908:	47f2                	lw	a5,28(sp)
}
    390a:	853e                	mv	a0,a5
    390c:	50b2                	lw	ra,44(sp)
    390e:	6145                	add	sp,sp,48
    3910:	8082                	ret

00003912 <get_frequency_for_pwdg>:

static uint32_t get_frequency_for_pwdg(void)
{
    3912:	1141                	add	sp,sp,-16
    uint32_t freq_in_hz;
    if (WDG_CTRL_CLKSEL_GET(HPM_PWDG->CTRL) == 0) {
    3914:	f40e87b7          	lui	a5,0xf40e8
    3918:	4b9c                	lw	a5,16(a5)
    391a:	8b89                	and	a5,a5,2
    391c:	e799                	bnez	a5,392a <get_frequency_for_pwdg+0x18>
        freq_in_hz = FREQ_PRESET1_OSC0_CLK0;
    391e:	016e37b7          	lui	a5,0x16e3
    3922:	60078793          	add	a5,a5,1536 # 16e3600 <__share_mem_end__+0x563600>
    3926:	c63e                	sw	a5,12(sp)
    3928:	a019                	j	392e <get_frequency_for_pwdg+0x1c>
    } else {
        freq_in_hz = FREQ_32KHz;
    392a:	67a1                	lui	a5,0x8
    392c:	c63e                	sw	a5,12(sp)
    }

    return freq_in_hz;
    392e:	47b2                	lw	a5,12(sp)
}
    3930:	853e                	mv	a0,a5
    3932:	0141                	add	sp,sp,16
    3934:	8082                	ret

00003936 <clock_add_to_group>:
{
    switch_ip_clock(clock_name, CLOCK_OFF);
}

void clock_add_to_group(clock_name_t clock_name, uint32_t group)
{
    3936:	7179                	add	sp,sp,-48
    3938:	d606                	sw	ra,44(sp)
    393a:	c62a                	sw	a0,12(sp)
    393c:	c42e                	sw	a1,8(sp)
    uint32_t resource = GET_CLK_RESOURCE_FROM_NAME(clock_name);
    393e:	47b2                	lw	a5,12(sp)
    3940:	83c1                	srl	a5,a5,0x10
    3942:	ce3e                	sw	a5,28(sp)

    if (resource < sysctl_resource_end) {
    3944:	4772                	lw	a4,28(sp)
    3946:	15d00793          	li	a5,349
    394a:	00e7eb63          	bltu	a5,a4,3960 <clock_add_to_group+0x2a>
        sysctl_enable_group_resource(HPM_SYSCTL, group, resource, true);
    394e:	47a2                	lw	a5,8(sp)
    3950:	0ff7f793          	zext.b	a5,a5
    3954:	4685                	li	a3,1
    3956:	4672                	lw	a2,28(sp)
    3958:	85be                	mv	a1,a5
    395a:	f4000537          	lui	a0,0xf4000
    395e:	3e99                	jal	34b4 <sysctl_enable_group_resource>
    }
}
    3960:	0001                	nop
    3962:	50b2                	lw	ra,44(sp)
    3964:	6145                	add	sp,sp,48
    3966:	8082                	ret

00003968 <clock_update_core_clock>:
    while (hpm_csr_get_core_cycle() < expected_ticks) {
    }
}

void clock_update_core_clock(void)
{
    3968:	1101                	add	sp,sp,-32
    396a:	ce06                	sw	ra,28(sp)
    uint32_t hart_id = read_csr(CSR_MHARTID);
    396c:	f14027f3          	csrr	a5,mhartid
    3970:	c63e                	sw	a5,12(sp)
    3972:	47b2                	lw	a5,12(sp)
    3974:	c43e                	sw	a5,8(sp)
    clock_name_t cpu_clk_name = (hart_id == 1U) ? clock_cpu1 : clock_cpu0;
    3976:	4722                	lw	a4,8(sp)
    3978:	4785                	li	a5,1
    397a:	00f71663          	bne	a4,a5,3986 <clock_update_core_clock+0x1e>
    397e:	000807b7          	lui	a5,0x80
    3982:	0789                	add	a5,a5,2 # 80002 <__fast_ram_bss_end__+0x2>
    3984:	a011                	j	3988 <clock_update_core_clock+0x20>
    3986:	4781                	li	a5,0
    3988:	c23e                	sw	a5,4(sp)
    hpm_core_clock = clock_get_frequency(cpu_clk_name);
    398a:	4512                	lw	a0,4(sp)
    398c:	3171                	jal	3618 <clock_get_frequency>
    398e:	872a                	mv	a4,a0
    3990:	9ce1ae23          	sw	a4,-1572(gp) # 11501dc <hpm_core_clock>
    3994:	0001                	nop
    3996:	40f2                	lw	ra,28(sp)
    3998:	6105                	add	sp,sp,32
    399a:	8082                	ret

0000399c <uart_modem_config>:
#if defined(HPM_IP_FEATURE_UART_DISABLE_DMA_TIMEOUT) && (HPM_IP_FEATURE_UART_DISABLE_DMA_TIMEOUT == 1)
                | UART_FCRR_TMOUT_RXDMA_DIS_MASK /**< disable RX timeout trigger dma */
#endif
                | UART_FCRR_TFIFORST_SET(ctrl->reset_tx_fifo)
                | UART_FCRR_RFIFORST_SET(ctrl->reset_rx_fifo)
                | UART_FCRR_FIFOE_SET(ctrl->fifo_enable);
    399c:	1141                	add	sp,sp,-16
    399e:	c62a                	sw	a0,12(sp)
    39a0:	c42e                	sw	a1,8(sp)
#else
    39a2:	47a2                	lw	a5,8(sp)
    39a4:	0007c783          	lbu	a5,0(a5)
    39a8:	0796                	sll	a5,a5,0x5
    39aa:	0207f713          	and	a4,a5,32
    ptr->FCR =  UART_FCR_TFIFOT_SET(ctrl->tx_fifo_level)
    39ae:	47a2                	lw	a5,8(sp)
    39b0:	0017c783          	lbu	a5,1(a5)
    39b4:	0792                	sll	a5,a5,0x4
    39b6:	8bc1                	and	a5,a5,16
    39b8:	8f5d                	or	a4,a4,a5
                | UART_FCR_RFIFOT_SET(ctrl->rx_fifo_level)
    39ba:	47a2                	lw	a5,8(sp)
    39bc:	0027c783          	lbu	a5,2(a5)
    39c0:	0017c793          	xor	a5,a5,1
    39c4:	0ff7f793          	zext.b	a5,a5
    39c8:	0786                	sll	a5,a5,0x1
    39ca:	8b89                	and	a5,a5,2
    39cc:	8f5d                	or	a4,a4,a5
#else
    39ce:	47b2                	lw	a5,12(sp)
    39d0:	db98                	sw	a4,48(a5)
                | UART_FCR_TFIFORST_SET(ctrl->reset_tx_fifo)
    39d2:	0001                	nop
    39d4:	0141                	add	sp,sp,16
    39d6:	8082                	ret

000039d8 <uart_default_config>:
{
    39d8:	1141                	add	sp,sp,-16
    39da:	c62a                	sw	a0,12(sp)
    39dc:	c42e                	sw	a1,8(sp)
    config->baudrate = 115200;
    39de:	47a2                	lw	a5,8(sp)
    39e0:	6771                	lui	a4,0x1c
    39e2:	20070713          	add	a4,a4,512 # 1c200 <__fast_load_addr__+0x11cf0>
    39e6:	c3d8                	sw	a4,4(a5)
    config->word_length = word_length_8_bits;
    39e8:	47a2                	lw	a5,8(sp)
    39ea:	470d                	li	a4,3
    39ec:	00e784a3          	sb	a4,9(a5)
    config->parity = parity_none;
    39f0:	47a2                	lw	a5,8(sp)
    39f2:	00078523          	sb	zero,10(a5)
    config->num_of_stop_bits = stop_bits_1;
    39f6:	47a2                	lw	a5,8(sp)
    39f8:	00078423          	sb	zero,8(a5)
    config->fifo_enable = true;
    39fc:	47a2                	lw	a5,8(sp)
    39fe:	4705                	li	a4,1
    3a00:	00e78723          	sb	a4,14(a5)
    config->rx_fifo_level = uart_rx_fifo_trg_not_empty;
    3a04:	47a2                	lw	a5,8(sp)
    3a06:	00078623          	sb	zero,12(a5)
    config->tx_fifo_level = uart_tx_fifo_trg_not_full;
    3a0a:	47a2                	lw	a5,8(sp)
    3a0c:	000785a3          	sb	zero,11(a5)
    config->dma_enable = false;
    3a10:	47a2                	lw	a5,8(sp)
    3a12:	000786a3          	sb	zero,13(a5)
    config->modem_config.auto_flow_ctrl_en = false;
    3a16:	47a2                	lw	a5,8(sp)
    3a18:	000787a3          	sb	zero,15(a5)
    config->modem_config.loop_back_en = false;
    3a1c:	47a2                	lw	a5,8(sp)
    3a1e:	00078823          	sb	zero,16(a5)
    config->modem_config.set_rts_high = false;
    3a22:	47a2                	lw	a5,8(sp)
    3a24:	000788a3          	sb	zero,17(a5)
}
    3a28:	0001                	nop
    3a2a:	0141                	add	sp,sp,16
    3a2c:	8082                	ret

00003a2e <uart_calculate_baudrate>:
{
    3a2e:	7119                	add	sp,sp,-128
    3a30:	de86                	sw	ra,124(sp)
    3a32:	dca2                	sw	s0,120(sp)
    3a34:	daa6                	sw	s1,116(sp)
    3a36:	d8ca                	sw	s2,112(sp)
    3a38:	d6ce                	sw	s3,108(sp)
    3a3a:	d4d2                	sw	s4,104(sp)
    3a3c:	d2d6                	sw	s5,100(sp)
    3a3e:	d0da                	sw	s6,96(sp)
    3a40:	cede                	sw	s7,92(sp)
    3a42:	cce2                	sw	s8,88(sp)
    3a44:	cae6                	sw	s9,84(sp)
    3a46:	c8ea                	sw	s10,80(sp)
    3a48:	c6ee                	sw	s11,76(sp)
    3a4a:	ce2a                	sw	a0,28(sp)
    3a4c:	cc2e                	sw	a1,24(sp)
    3a4e:	ca32                	sw	a2,20(sp)
    3a50:	c836                	sw	a3,16(sp)
    if ((div_out == NULL) || (!freq) || (!baudrate)
    3a52:	46d2                	lw	a3,20(sp)
    3a54:	ca85                	beqz	a3,3a84 <uart_calculate_baudrate+0x56>
    3a56:	46f2                	lw	a3,28(sp)
    3a58:	c695                	beqz	a3,3a84 <uart_calculate_baudrate+0x56>
    3a5a:	46e2                	lw	a3,24(sp)
    3a5c:	c685                	beqz	a3,3a84 <uart_calculate_baudrate+0x56>
            || (baudrate < HPM_UART_MINIMUM_BAUDRATE)
    3a5e:	4662                	lw	a2,24(sp)
    3a60:	0c700693          	li	a3,199
    3a64:	02c6f063          	bgeu	a3,a2,3a84 <uart_calculate_baudrate+0x56>
            || (freq / HPM_UART_BAUDRATE_DIV_MIN < baudrate * HPM_UART_OSC_MIN)
    3a68:	46e2                	lw	a3,24(sp)
    3a6a:	068e                	sll	a3,a3,0x3
    3a6c:	4672                	lw	a2,28(sp)
    3a6e:	00d66b63          	bltu	a2,a3,3a84 <uart_calculate_baudrate+0x56>
            || (freq / HPM_UART_BAUDRATE_DIV_MAX > (baudrate * HPM_UART_OSC_MAX))) {
    3a72:	4672                	lw	a2,28(sp)
    3a74:	66c1                	lui	a3,0x10
    3a76:	16fd                	add	a3,a3,-1 # ffff <__fast_load_addr__+0x5aef>
    3a78:	02d65633          	divu	a2,a2,a3
    3a7c:	46e2                	lw	a3,24(sp)
    3a7e:	0696                	sll	a3,a3,0x5
    3a80:	00c6f463          	bgeu	a3,a2,3a88 <uart_calculate_baudrate+0x5a>
        return 0;
    3a84:	4781                	li	a5,0
    3a86:	ac21                	j	3c9e <uart_calculate_baudrate+0x270>
    tmp = ((uint64_t)freq * HPM_UART_BAUDRATE_SCALE) / baudrate;
    3a88:	46f2                	lw	a3,28(sp)
    3a8a:	8736                	mv	a4,a3
    3a8c:	4781                	li	a5,0
    3a8e:	3e800693          	li	a3,1000
    3a92:	02d78633          	mul	a2,a5,a3
    3a96:	4681                	li	a3,0
    3a98:	02d706b3          	mul	a3,a4,a3
    3a9c:	9636                	add	a2,a2,a3
    3a9e:	3e800693          	li	a3,1000
    3aa2:	02d705b3          	mul	a1,a4,a3
    3aa6:	02d738b3          	mulhu	a7,a4,a3
    3aaa:	882e                	mv	a6,a1
    3aac:	011607b3          	add	a5,a2,a7
    3ab0:	88be                	mv	a7,a5
    3ab2:	47e2                	lw	a5,24(sp)
    3ab4:	833e                	mv	t1,a5
    3ab6:	4381                	li	t2,0
    3ab8:	861a                	mv	a2,t1
    3aba:	869e                	mv	a3,t2
    3abc:	8542                	mv	a0,a6
    3abe:	85c6                	mv	a1,a7
    3ac0:	d41fc0ef          	jal	800 <__udivdi3>
    3ac4:	872a                	mv	a4,a0
    3ac6:	87ae                	mv	a5,a1
    3ac8:	d83a                	sw	a4,48(sp)
    3aca:	da3e                	sw	a5,52(sp)
    for (osc = HPM_UART_OSC_MIN; osc <= UART_SOC_OVERSAMPLE_MAX; osc += 2) {
    3acc:	47a1                	li	a5,8
    3ace:	02f11f23          	sh	a5,62(sp)
    3ad2:	aa7d                	j	3c90 <uart_calculate_baudrate+0x262>
        delta = 0;
    3ad4:	02011e23          	sh	zero,60(sp)
        div = (uint16_t)((tmp + osc * (HPM_UART_BAUDRATE_SCALE / 2)) / (osc * HPM_UART_BAUDRATE_SCALE));
    3ad8:	03e15703          	lhu	a4,62(sp)
    3adc:	1f400793          	li	a5,500
    3ae0:	02f707b3          	mul	a5,a4,a5
    3ae4:	843e                	mv	s0,a5
    3ae6:	4481                	li	s1,0
    3ae8:	5642                	lw	a2,48(sp)
    3aea:	56d2                	lw	a3,52(sp)
    3aec:	00c40733          	add	a4,s0,a2
    3af0:	85ba                	mv	a1,a4
    3af2:	0085b5b3          	sltu	a1,a1,s0
    3af6:	00d487b3          	add	a5,s1,a3
    3afa:	00f586b3          	add	a3,a1,a5
    3afe:	87b6                	mv	a5,a3
    3b00:	853a                	mv	a0,a4
    3b02:	85be                	mv	a1,a5
    3b04:	03e15703          	lhu	a4,62(sp)
    3b08:	3e800793          	li	a5,1000
    3b0c:	02f707b3          	mul	a5,a4,a5
    3b10:	8d3e                	mv	s10,a5
    3b12:	4d81                	li	s11,0
    3b14:	866a                	mv	a2,s10
    3b16:	86ee                	mv	a3,s11
    3b18:	ce9fc0ef          	jal	800 <__udivdi3>
    3b1c:	872a                	mv	a4,a0
    3b1e:	87ae                	mv	a5,a1
    3b20:	02e11723          	sh	a4,46(sp)
        if (div < HPM_UART_BAUDRATE_DIV_MIN) {
    3b24:	02e15783          	lhu	a5,46(sp)
    3b28:	14078c63          	beqz	a5,3c80 <uart_calculate_baudrate+0x252>
        if ((div * osc * HPM_UART_BAUDRATE_SCALE) > tmp) {
    3b2c:	02e15703          	lhu	a4,46(sp)
    3b30:	03e15783          	lhu	a5,62(sp)
    3b34:	02f707b3          	mul	a5,a4,a5
    3b38:	873e                	mv	a4,a5
    3b3a:	3e800793          	li	a5,1000
    3b3e:	02f707b3          	mul	a5,a4,a5
    3b42:	8b3e                	mv	s6,a5
    3b44:	4b81                	li	s7,0
    3b46:	57d2                	lw	a5,52(sp)
    3b48:	875e                	mv	a4,s7
    3b4a:	00e7ea63          	bltu	a5,a4,3b5e <uart_calculate_baudrate+0x130>
    3b4e:	57d2                	lw	a5,52(sp)
    3b50:	875e                	mv	a4,s7
    3b52:	04e79b63          	bne	a5,a4,3ba8 <uart_calculate_baudrate+0x17a>
    3b56:	57c2                	lw	a5,48(sp)
    3b58:	875a                	mv	a4,s6
    3b5a:	04e7f763          	bgeu	a5,a4,3ba8 <uart_calculate_baudrate+0x17a>
            delta = (uint16_t)(((div * osc * HPM_UART_BAUDRATE_SCALE) - tmp) / HPM_UART_BAUDRATE_SCALE);
    3b5e:	02e15703          	lhu	a4,46(sp)
    3b62:	03e15783          	lhu	a5,62(sp)
    3b66:	02f707b3          	mul	a5,a4,a5
    3b6a:	873e                	mv	a4,a5
    3b6c:	3e800793          	li	a5,1000
    3b70:	02f707b3          	mul	a5,a4,a5
    3b74:	893e                	mv	s2,a5
    3b76:	4981                	li	s3,0
    3b78:	5642                	lw	a2,48(sp)
    3b7a:	56d2                	lw	a3,52(sp)
    3b7c:	40c90733          	sub	a4,s2,a2
    3b80:	85ba                	mv	a1,a4
    3b82:	00b935b3          	sltu	a1,s2,a1
    3b86:	40d987b3          	sub	a5,s3,a3
    3b8a:	40b786b3          	sub	a3,a5,a1
    3b8e:	87b6                	mv	a5,a3
    3b90:	3e800613          	li	a2,1000
    3b94:	4681                	li	a3,0
    3b96:	853a                	mv	a0,a4
    3b98:	85be                	mv	a1,a5
    3b9a:	c67fc0ef          	jal	800 <__udivdi3>
    3b9e:	872a                	mv	a4,a0
    3ba0:	87ae                	mv	a5,a1
    3ba2:	02e11e23          	sh	a4,60(sp)
    3ba6:	a8a5                	j	3c1e <uart_calculate_baudrate+0x1f0>
        } else if (div * osc < tmp) {
    3ba8:	02e15703          	lhu	a4,46(sp)
    3bac:	03e15783          	lhu	a5,62(sp)
    3bb0:	02f707b3          	mul	a5,a4,a5
    3bb4:	8c3e                	mv	s8,a5
    3bb6:	87fd                	sra	a5,a5,0x1f
    3bb8:	8cbe                	mv	s9,a5
    3bba:	57d2                	lw	a5,52(sp)
    3bbc:	8766                	mv	a4,s9
    3bbe:	00f76a63          	bltu	a4,a5,3bd2 <uart_calculate_baudrate+0x1a4>
    3bc2:	57d2                	lw	a5,52(sp)
    3bc4:	8766                	mv	a4,s9
    3bc6:	04e79c63          	bne	a5,a4,3c1e <uart_calculate_baudrate+0x1f0>
    3bca:	57c2                	lw	a5,48(sp)
    3bcc:	8762                	mv	a4,s8
    3bce:	04f77863          	bgeu	a4,a5,3c1e <uart_calculate_baudrate+0x1f0>
            delta = (uint16_t)((tmp - (div * osc * HPM_UART_BAUDRATE_SCALE)) / HPM_UART_BAUDRATE_SCALE);
    3bd2:	02e15703          	lhu	a4,46(sp)
    3bd6:	03e15783          	lhu	a5,62(sp)
    3bda:	02f707b3          	mul	a5,a4,a5
    3bde:	873e                	mv	a4,a5
    3be0:	3e800793          	li	a5,1000
    3be4:	02f707b3          	mul	a5,a4,a5
    3be8:	8a3e                	mv	s4,a5
    3bea:	4a81                	li	s5,0
    3bec:	5742                	lw	a4,48(sp)
    3bee:	57d2                	lw	a5,52(sp)
    3bf0:	41470633          	sub	a2,a4,s4
    3bf4:	85b2                	mv	a1,a2
    3bf6:	00b735b3          	sltu	a1,a4,a1
    3bfa:	415786b3          	sub	a3,a5,s5
    3bfe:	40b687b3          	sub	a5,a3,a1
    3c02:	86be                	mv	a3,a5
    3c04:	8732                	mv	a4,a2
    3c06:	87b6                	mv	a5,a3
    3c08:	3e800613          	li	a2,1000
    3c0c:	4681                	li	a3,0
    3c0e:	853a                	mv	a0,a4
    3c10:	85be                	mv	a1,a5
    3c12:	beffc0ef          	jal	800 <__udivdi3>
    3c16:	872a                	mv	a4,a0
    3c18:	87ae                	mv	a5,a1
    3c1a:	02e11e23          	sh	a4,60(sp)
        if (delta && (((delta * 100 * HPM_UART_BAUDRATE_SCALE) / tmp) > HPM_UART_BAUDRATE_TOLERANCE)) {
    3c1e:	03c15783          	lhu	a5,60(sp)
    3c22:	cb8d                	beqz	a5,3c54 <uart_calculate_baudrate+0x226>
    3c24:	03c15703          	lhu	a4,60(sp)
    3c28:	67e1                	lui	a5,0x18
    3c2a:	6a078793          	add	a5,a5,1696 # 186a0 <__fast_load_addr__+0xe190>
    3c2e:	02f707b3          	mul	a5,a4,a5
    3c32:	c43e                	sw	a5,8(sp)
    3c34:	c602                	sw	zero,12(sp)
    3c36:	5642                	lw	a2,48(sp)
    3c38:	56d2                	lw	a3,52(sp)
    3c3a:	4522                	lw	a0,8(sp)
    3c3c:	45b2                	lw	a1,12(sp)
    3c3e:	bc3fc0ef          	jal	800 <__udivdi3>
    3c42:	872a                	mv	a4,a0
    3c44:	87ae                	mv	a5,a1
    3c46:	86be                	mv	a3,a5
    3c48:	ee95                	bnez	a3,3c84 <uart_calculate_baudrate+0x256>
    3c4a:	86be                	mv	a3,a5
    3c4c:	e681                	bnez	a3,3c54 <uart_calculate_baudrate+0x226>
    3c4e:	478d                	li	a5,3
    3c50:	02e7ea63          	bltu	a5,a4,3c84 <uart_calculate_baudrate+0x256>
            *div_out = div;
    3c54:	47d2                	lw	a5,20(sp)
    3c56:	02e15703          	lhu	a4,46(sp)
    3c5a:	00e79023          	sh	a4,0(a5)
            *osc_out = (osc == HPM_UART_OSC_MAX) ? 0 : osc; /* osc == 0 in bitfield, oversample rate is 32 */
    3c5e:	03e15703          	lhu	a4,62(sp)
    3c62:	02000793          	li	a5,32
    3c66:	00f70763          	beq	a4,a5,3c74 <uart_calculate_baudrate+0x246>
    3c6a:	03e15783          	lhu	a5,62(sp)
    3c6e:	0ff7f793          	zext.b	a5,a5
    3c72:	a011                	j	3c76 <uart_calculate_baudrate+0x248>
    3c74:	4781                	li	a5,0
    3c76:	4742                	lw	a4,16(sp)
    3c78:	00f70023          	sb	a5,0(a4)
            return true;
    3c7c:	4785                	li	a5,1
    3c7e:	a005                	j	3c9e <uart_calculate_baudrate+0x270>
            continue;
    3c80:	0001                	nop
    3c82:	a011                	j	3c86 <uart_calculate_baudrate+0x258>
            continue;
    3c84:	0001                	nop
    for (osc = HPM_UART_OSC_MIN; osc <= UART_SOC_OVERSAMPLE_MAX; osc += 2) {
    3c86:	03e15783          	lhu	a5,62(sp)
    3c8a:	0789                	add	a5,a5,2
    3c8c:	02f11f23          	sh	a5,62(sp)
    3c90:	03e15703          	lhu	a4,62(sp)
    3c94:	02000793          	li	a5,32
    3c98:	e2e7fee3          	bgeu	a5,a4,3ad4 <uart_calculate_baudrate+0xa6>
    return false;
    3c9c:	4781                	li	a5,0
}
    3c9e:	853e                	mv	a0,a5
    3ca0:	50f6                	lw	ra,124(sp)
    3ca2:	5466                	lw	s0,120(sp)
    3ca4:	54d6                	lw	s1,116(sp)
    3ca6:	5946                	lw	s2,112(sp)
    3ca8:	59b6                	lw	s3,108(sp)
    3caa:	5a26                	lw	s4,104(sp)
    3cac:	5a96                	lw	s5,100(sp)
    3cae:	5b06                	lw	s6,96(sp)
    3cb0:	4bf6                	lw	s7,92(sp)
    3cb2:	4c66                	lw	s8,88(sp)
    3cb4:	4cd6                	lw	s9,84(sp)
    3cb6:	4d46                	lw	s10,80(sp)
    3cb8:	4db6                	lw	s11,76(sp)
    3cba:	6109                	add	sp,sp,128
    3cbc:	8082                	ret

00003cbe <uart_init>:
{
    3cbe:	7179                	add	sp,sp,-48
    3cc0:	d606                	sw	ra,44(sp)
    3cc2:	c62a                	sw	a0,12(sp)
    3cc4:	c42e                	sw	a1,8(sp)
    ptr->IER = 0;
    3cc6:	47b2                	lw	a5,12(sp)
    3cc8:	0207a223          	sw	zero,36(a5)
    ptr->LCR |= UART_LCR_DLAB_MASK;
    3ccc:	47b2                	lw	a5,12(sp)
    3cce:	57dc                	lw	a5,44(a5)
    3cd0:	0807e713          	or	a4,a5,128
    3cd4:	47b2                	lw	a5,12(sp)
    3cd6:	d7d8                	sw	a4,44(a5)
    if (!uart_calculate_baudrate(config->src_freq_in_hz, config->baudrate, &div, &osc)) {
    3cd8:	47a2                	lw	a5,8(sp)
    3cda:	4398                	lw	a4,0(a5)
    3cdc:	47a2                	lw	a5,8(sp)
    3cde:	43dc                	lw	a5,4(a5)
    3ce0:	01b10693          	add	a3,sp,27
    3ce4:	0830                	add	a2,sp,24
    3ce6:	85be                	mv	a1,a5
    3ce8:	853a                	mv	a0,a4
    3cea:	3391                	jal	3a2e <uart_calculate_baudrate>
    3cec:	87aa                	mv	a5,a0
    3cee:	0017c793          	xor	a5,a5,1
    3cf2:	0ff7f793          	zext.b	a5,a5
    3cf6:	c781                	beqz	a5,3cfe <uart_init+0x40>
        return status_uart_no_suitable_baudrate_parameter_found;
    3cf8:	3e900793          	li	a5,1001
    3cfc:	aa25                	j	3e34 <uart_init+0x176>
    ptr->OSCR = (ptr->OSCR & ~UART_OSCR_OSC_MASK)
    3cfe:	47b2                	lw	a5,12(sp)
    3d00:	4bdc                	lw	a5,20(a5)
    3d02:	fe07f713          	and	a4,a5,-32
        | UART_OSCR_OSC_SET(osc);
    3d06:	01b14783          	lbu	a5,27(sp)
    3d0a:	8bfd                	and	a5,a5,31
    3d0c:	8f5d                	or	a4,a4,a5
    ptr->OSCR = (ptr->OSCR & ~UART_OSCR_OSC_MASK)
    3d0e:	47b2                	lw	a5,12(sp)
    3d10:	cbd8                	sw	a4,20(a5)
    ptr->DLL = UART_DLL_DLL_SET(div >> 0);
    3d12:	01815783          	lhu	a5,24(sp)
    3d16:	0ff7f713          	zext.b	a4,a5
    3d1a:	47b2                	lw	a5,12(sp)
    3d1c:	d398                	sw	a4,32(a5)
    ptr->DLM = UART_DLM_DLM_SET(div >> 8);
    3d1e:	01815783          	lhu	a5,24(sp)
    3d22:	83a1                	srl	a5,a5,0x8
    3d24:	07c2                	sll	a5,a5,0x10
    3d26:	83c1                	srl	a5,a5,0x10
    3d28:	0ff7f713          	zext.b	a4,a5
    3d2c:	47b2                	lw	a5,12(sp)
    3d2e:	d3d8                	sw	a4,36(a5)
    tmp = ptr->LCR & (~UART_LCR_DLAB_MASK);
    3d30:	47b2                	lw	a5,12(sp)
    3d32:	57dc                	lw	a5,44(a5)
    3d34:	f7f7f793          	and	a5,a5,-129
    3d38:	ce3e                	sw	a5,28(sp)
    tmp &= ~(UART_LCR_SPS_MASK | UART_LCR_EPS_MASK | UART_LCR_PEN_MASK);
    3d3a:	47f2                	lw	a5,28(sp)
    3d3c:	fc77f793          	and	a5,a5,-57
    3d40:	ce3e                	sw	a5,28(sp)
    switch (config->parity) {
    3d42:	47a2                	lw	a5,8(sp)
    3d44:	00a7c783          	lbu	a5,10(a5)
    3d48:	4711                	li	a4,4
    3d4a:	02f76e63          	bltu	a4,a5,3d86 <uart_init+0xc8>
    3d4e:	00279713          	sll	a4,a5,0x2
    3d52:	67a9                	lui	a5,0xa
    3d54:	c6078793          	add	a5,a5,-928 # 9c60 <s_wdgs+0x64>
    3d58:	97ba                	add	a5,a5,a4
    3d5a:	439c                	lw	a5,0(a5)
    3d5c:	8782                	jr	a5
        tmp |= UART_LCR_PEN_MASK;
    3d5e:	47f2                	lw	a5,28(sp)
    3d60:	0087e793          	or	a5,a5,8
    3d64:	ce3e                	sw	a5,28(sp)
        break;
    3d66:	a01d                	j	3d8c <uart_init+0xce>
        tmp |= UART_LCR_PEN_MASK | UART_LCR_EPS_MASK;
    3d68:	47f2                	lw	a5,28(sp)
    3d6a:	0187e793          	or	a5,a5,24
    3d6e:	ce3e                	sw	a5,28(sp)
        break;
    3d70:	a831                	j	3d8c <uart_init+0xce>
        tmp |= UART_LCR_PEN_MASK | UART_LCR_SPS_MASK;
    3d72:	47f2                	lw	a5,28(sp)
    3d74:	0287e793          	or	a5,a5,40
    3d78:	ce3e                	sw	a5,28(sp)
        break;
    3d7a:	a809                	j	3d8c <uart_init+0xce>
        tmp |= UART_LCR_EPS_MASK | UART_LCR_PEN_MASK
    3d7c:	47f2                	lw	a5,28(sp)
    3d7e:	0387e793          	or	a5,a5,56
    3d82:	ce3e                	sw	a5,28(sp)
        break;
    3d84:	a021                	j	3d8c <uart_init+0xce>
        return status_invalid_argument;
    3d86:	4789                	li	a5,2
    3d88:	a075                	j	3e34 <uart_init+0x176>
        break;
    3d8a:	0001                	nop
    tmp &= ~(UART_LCR_STB_MASK | UART_LCR_WLS_MASK);
    3d8c:	47f2                	lw	a5,28(sp)
    3d8e:	9be1                	and	a5,a5,-8
    3d90:	ce3e                	sw	a5,28(sp)
    switch (config->num_of_stop_bits) {
    3d92:	47a2                	lw	a5,8(sp)
    3d94:	0087c783          	lbu	a5,8(a5)
    3d98:	4709                	li	a4,2
    3d9a:	00e78e63          	beq	a5,a4,3db6 <uart_init+0xf8>
    3d9e:	4709                	li	a4,2
    3da0:	02f74663          	blt	a4,a5,3dcc <uart_init+0x10e>
    3da4:	c795                	beqz	a5,3dd0 <uart_init+0x112>
    3da6:	4705                	li	a4,1
    3da8:	02e79263          	bne	a5,a4,3dcc <uart_init+0x10e>
        tmp |= UART_LCR_STB_MASK;
    3dac:	47f2                	lw	a5,28(sp)
    3dae:	0047e793          	or	a5,a5,4
    3db2:	ce3e                	sw	a5,28(sp)
        break;
    3db4:	a839                	j	3dd2 <uart_init+0x114>
        if (config->word_length < word_length_6_bits) {
    3db6:	47a2                	lw	a5,8(sp)
    3db8:	0097c783          	lbu	a5,9(a5)
    3dbc:	e399                	bnez	a5,3dc2 <uart_init+0x104>
            return status_invalid_argument;
    3dbe:	4789                	li	a5,2
    3dc0:	a895                	j	3e34 <uart_init+0x176>
        tmp |= UART_LCR_STB_MASK;
    3dc2:	47f2                	lw	a5,28(sp)
    3dc4:	0047e793          	or	a5,a5,4
    3dc8:	ce3e                	sw	a5,28(sp)
        break;
    3dca:	a021                	j	3dd2 <uart_init+0x114>
        return status_invalid_argument;
    3dcc:	4789                	li	a5,2
    3dce:	a09d                	j	3e34 <uart_init+0x176>
        break;
    3dd0:	0001                	nop
    ptr->LCR = tmp | UART_LCR_WLS_SET(config->word_length);
    3dd2:	47a2                	lw	a5,8(sp)
    3dd4:	0097c783          	lbu	a5,9(a5)
    3dd8:	0037f713          	and	a4,a5,3
    3ddc:	47f2                	lw	a5,28(sp)
    3dde:	8f5d                	or	a4,a4,a5
    3de0:	47b2                	lw	a5,12(sp)
    3de2:	d7d8                	sw	a4,44(a5)
    ptr->FCR = UART_FCR_TFIFORST_MASK | UART_FCR_RFIFORST_MASK;
    3de4:	47b2                	lw	a5,12(sp)
    3de6:	4719                	li	a4,6
    3de8:	d798                	sw	a4,40(a5)
    tmp = UART_FCR_FIFOE_SET(config->fifo_enable)
    3dea:	47a2                	lw	a5,8(sp)
    3dec:	00e7c783          	lbu	a5,14(a5)
    3df0:	873e                	mv	a4,a5
        | UART_FCR_TFIFOT_SET(config->tx_fifo_level)
    3df2:	47a2                	lw	a5,8(sp)
    3df4:	00b7c783          	lbu	a5,11(a5)
    3df8:	0792                	sll	a5,a5,0x4
    3dfa:	0307f793          	and	a5,a5,48
    3dfe:	8f5d                	or	a4,a4,a5
        | UART_FCR_RFIFOT_SET(config->rx_fifo_level)
    3e00:	47a2                	lw	a5,8(sp)
    3e02:	00c7c783          	lbu	a5,12(a5)
    3e06:	079a                	sll	a5,a5,0x6
    3e08:	0ff7f793          	zext.b	a5,a5
    3e0c:	8f5d                	or	a4,a4,a5
        | UART_FCR_DMAE_SET(config->dma_enable);
    3e0e:	47a2                	lw	a5,8(sp)
    3e10:	00d7c783          	lbu	a5,13(a5)
    3e14:	078e                	sll	a5,a5,0x3
    3e16:	8ba1                	and	a5,a5,8
    tmp = UART_FCR_FIFOE_SET(config->fifo_enable)
    3e18:	8fd9                	or	a5,a5,a4
    3e1a:	ce3e                	sw	a5,28(sp)
    ptr->FCR = tmp;
    3e1c:	47b2                	lw	a5,12(sp)
    3e1e:	4772                	lw	a4,28(sp)
    3e20:	d798                	sw	a4,40(a5)
    ptr->GPR = tmp;
    3e22:	47b2                	lw	a5,12(sp)
    3e24:	4772                	lw	a4,28(sp)
    3e26:	dfd8                	sw	a4,60(a5)
    uart_modem_config(ptr, &config->modem_config);
    3e28:	47a2                	lw	a5,8(sp)
    3e2a:	07bd                	add	a5,a5,15
    3e2c:	85be                	mv	a1,a5
    3e2e:	4532                	lw	a0,12(sp)
    3e30:	36b5                	jal	399c <uart_modem_config>
    return status_success;
    3e32:	4781                	li	a5,0
}
    3e34:	853e                	mv	a0,a5
    3e36:	50b2                	lw	ra,44(sp)
    3e38:	6145                	add	sp,sp,48
    3e3a:	8082                	ret

00003e3c <uart_send_byte>:
{
    3e3c:	1101                	add	sp,sp,-32
    3e3e:	c62a                	sw	a0,12(sp)
    3e40:	87ae                	mv	a5,a1
    3e42:	00f105a3          	sb	a5,11(sp)
    uint32_t retry = 0;
    3e46:	ce02                	sw	zero,28(sp)
    while (!(ptr->LSR & UART_LSR_THRE_MASK)) {
    3e48:	a811                	j	3e5c <uart_send_byte+0x20>
        if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3e4a:	4772                	lw	a4,28(sp)
    3e4c:	6785                	lui	a5,0x1
    3e4e:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3e52:	00e7eb63          	bltu	a5,a4,3e68 <uart_send_byte+0x2c>
        retry++;
    3e56:	47f2                	lw	a5,28(sp)
    3e58:	0785                	add	a5,a5,1
    3e5a:	ce3e                	sw	a5,28(sp)
    while (!(ptr->LSR & UART_LSR_THRE_MASK)) {
    3e5c:	47b2                	lw	a5,12(sp)
    3e5e:	5bdc                	lw	a5,52(a5)
    3e60:	0207f793          	and	a5,a5,32
    3e64:	d3fd                	beqz	a5,3e4a <uart_send_byte+0xe>
    3e66:	a011                	j	3e6a <uart_send_byte+0x2e>
            break;
    3e68:	0001                	nop
    if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3e6a:	4772                	lw	a4,28(sp)
    3e6c:	6785                	lui	a5,0x1
    3e6e:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3e72:	00e7f463          	bgeu	a5,a4,3e7a <uart_send_byte+0x3e>
        return status_timeout;
    3e76:	478d                	li	a5,3
    3e78:	a031                	j	3e84 <uart_send_byte+0x48>
    ptr->THR = UART_THR_THR_SET(c);
    3e7a:	00b14703          	lbu	a4,11(sp)
    3e7e:	47b2                	lw	a5,12(sp)
    3e80:	d398                	sw	a4,32(a5)
    return status_success;
    3e82:	4781                	li	a5,0
}
    3e84:	853e                	mv	a0,a5
    3e86:	6105                	add	sp,sp,32
    3e88:	8082                	ret

00003e8a <uart_flush>:
{
    3e8a:	1101                	add	sp,sp,-32
    3e8c:	c62a                	sw	a0,12(sp)
    uint32_t retry = 0;
    3e8e:	ce02                	sw	zero,28(sp)
    while (!(ptr->LSR & UART_LSR_TEMT_MASK)) {
    3e90:	a811                	j	3ea4 <uart_flush+0x1a>
        if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3e92:	4772                	lw	a4,28(sp)
    3e94:	6785                	lui	a5,0x1
    3e96:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3e9a:	00e7eb63          	bltu	a5,a4,3eb0 <uart_flush+0x26>
        retry++;
    3e9e:	47f2                	lw	a5,28(sp)
    3ea0:	0785                	add	a5,a5,1
    3ea2:	ce3e                	sw	a5,28(sp)
    while (!(ptr->LSR & UART_LSR_TEMT_MASK)) {
    3ea4:	47b2                	lw	a5,12(sp)
    3ea6:	5bdc                	lw	a5,52(a5)
    3ea8:	0407f793          	and	a5,a5,64
    3eac:	d3fd                	beqz	a5,3e92 <uart_flush+0x8>
    3eae:	a011                	j	3eb2 <uart_flush+0x28>
            break;
    3eb0:	0001                	nop
    if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3eb2:	4772                	lw	a4,28(sp)
    3eb4:	6785                	lui	a5,0x1
    3eb6:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3eba:	00e7f463          	bgeu	a5,a4,3ec2 <uart_flush+0x38>
        return status_timeout;
    3ebe:	478d                	li	a5,3
    3ec0:	a011                	j	3ec4 <uart_flush+0x3a>
    return status_success;
    3ec2:	4781                	li	a5,0
}
    3ec4:	853e                	mv	a0,a5
    3ec6:	6105                	add	sp,sp,32
    3ec8:	8082                	ret

00003eca <uart_receive_byte>:
{
    3eca:	1101                	add	sp,sp,-32
    3ecc:	c62a                	sw	a0,12(sp)
    3ece:	c42e                	sw	a1,8(sp)
    uint32_t retry = 0;
    3ed0:	ce02                	sw	zero,28(sp)
    while (!(ptr->LSR & UART_LSR_DR_MASK)) {
    3ed2:	a811                	j	3ee6 <uart_receive_byte+0x1c>
        if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3ed4:	4772                	lw	a4,28(sp)
    3ed6:	6785                	lui	a5,0x1
    3ed8:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3edc:	00e7ea63          	bltu	a5,a4,3ef0 <uart_receive_byte+0x26>
        retry++;
    3ee0:	47f2                	lw	a5,28(sp)
    3ee2:	0785                	add	a5,a5,1
    3ee4:	ce3e                	sw	a5,28(sp)
    while (!(ptr->LSR & UART_LSR_DR_MASK)) {
    3ee6:	47b2                	lw	a5,12(sp)
    3ee8:	5bdc                	lw	a5,52(a5)
    3eea:	8b85                	and	a5,a5,1
    3eec:	d7e5                	beqz	a5,3ed4 <uart_receive_byte+0xa>
    3eee:	a011                	j	3ef2 <uart_receive_byte+0x28>
            break;
    3ef0:	0001                	nop
    if (retry > HPM_UART_DRV_RETRY_COUNT) {
    3ef2:	4772                	lw	a4,28(sp)
    3ef4:	6785                	lui	a5,0x1
    3ef6:	38878793          	add	a5,a5,904 # 1388 <__divdf3+0x23c>
    3efa:	00e7f463          	bgeu	a5,a4,3f02 <uart_receive_byte+0x38>
        return status_timeout;
    3efe:	478d                	li	a5,3
    3f00:	a809                	j	3f12 <uart_receive_byte+0x48>
    *byte = ptr->RBR & UART_RBR_RBR_MASK;
    3f02:	47b2                	lw	a5,12(sp)
    3f04:	539c                	lw	a5,32(a5)
    3f06:	0ff7f713          	zext.b	a4,a5
    3f0a:	47a2                	lw	a5,8(sp)
    3f0c:	00e78023          	sb	a4,0(a5)
    return status_success;
    3f10:	4781                	li	a5,0
}
    3f12:	853e                	mv	a0,a5
    3f14:	6105                	add	sp,sp,32
    3f16:	8082                	ret

00003f18 <read_pmp_cfg>:

#define PMP_ENTRY_MAX 16
#define PMA_ENTRY_MAX 16

uint32_t read_pmp_cfg(uint32_t idx)
{
    3f18:	7179                	add	sp,sp,-48
    3f1a:	c62a                	sw	a0,12(sp)
    uint32_t pmp_cfg = 0;
    3f1c:	d602                	sw	zero,44(sp)
    switch (idx) {
    3f1e:	4732                	lw	a4,12(sp)
    3f20:	478d                	li	a5,3
    3f22:	04f70763          	beq	a4,a5,3f70 <read_pmp_cfg+0x58>
    3f26:	4732                	lw	a4,12(sp)
    3f28:	478d                	li	a5,3
    3f2a:	04e7e963          	bltu	a5,a4,3f7c <read_pmp_cfg+0x64>
    3f2e:	4732                	lw	a4,12(sp)
    3f30:	4789                	li	a5,2
    3f32:	02f70963          	beq	a4,a5,3f64 <read_pmp_cfg+0x4c>
    3f36:	4732                	lw	a4,12(sp)
    3f38:	4789                	li	a5,2
    3f3a:	04e7e163          	bltu	a5,a4,3f7c <read_pmp_cfg+0x64>
    3f3e:	47b2                	lw	a5,12(sp)
    3f40:	c791                	beqz	a5,3f4c <read_pmp_cfg+0x34>
    3f42:	4732                	lw	a4,12(sp)
    3f44:	4785                	li	a5,1
    3f46:	00f70963          	beq	a4,a5,3f58 <read_pmp_cfg+0x40>
    case 3:
        pmp_cfg = read_csr(CSR_PMPCFG3);
        break;
    default:
        /* Do nothing */
        break;
    3f4a:	a80d                	j	3f7c <read_pmp_cfg+0x64>
        pmp_cfg = read_csr(CSR_PMPCFG0);
    3f4c:	3a0027f3          	csrr	a5,pmpcfg0
    3f50:	ce3e                	sw	a5,28(sp)
    3f52:	47f2                	lw	a5,28(sp)
    3f54:	d63e                	sw	a5,44(sp)
        break;
    3f56:	a025                	j	3f7e <read_pmp_cfg+0x66>
        pmp_cfg = read_csr(CSR_PMPCFG1);
    3f58:	3a1027f3          	csrr	a5,pmpcfg1
    3f5c:	d03e                	sw	a5,32(sp)
    3f5e:	5782                	lw	a5,32(sp)
    3f60:	d63e                	sw	a5,44(sp)
        break;
    3f62:	a831                	j	3f7e <read_pmp_cfg+0x66>
        pmp_cfg = read_csr(CSR_PMPCFG2);
    3f64:	3a2027f3          	csrr	a5,pmpcfg2
    3f68:	d23e                	sw	a5,36(sp)
    3f6a:	5792                	lw	a5,36(sp)
    3f6c:	d63e                	sw	a5,44(sp)
        break;
    3f6e:	a801                	j	3f7e <read_pmp_cfg+0x66>
        pmp_cfg = read_csr(CSR_PMPCFG3);
    3f70:	3a3027f3          	csrr	a5,pmpcfg3
    3f74:	d43e                	sw	a5,40(sp)
    3f76:	57a2                	lw	a5,40(sp)
    3f78:	d63e                	sw	a5,44(sp)
        break;
    3f7a:	a011                	j	3f7e <read_pmp_cfg+0x66>
        break;
    3f7c:	0001                	nop
    }
    return pmp_cfg;
    3f7e:	57b2                	lw	a5,44(sp)
}
    3f80:	853e                	mv	a0,a5
    3f82:	6145                	add	sp,sp,48
    3f84:	8082                	ret

00003f86 <write_pmp_cfg>:

void write_pmp_cfg(uint32_t value, uint32_t idx)
{
    3f86:	1141                	add	sp,sp,-16
    3f88:	c62a                	sw	a0,12(sp)
    3f8a:	c42e                	sw	a1,8(sp)
    switch (idx) {
    3f8c:	4722                	lw	a4,8(sp)
    3f8e:	478d                	li	a5,3
    3f90:	04f70163          	beq	a4,a5,3fd2 <write_pmp_cfg+0x4c>
    3f94:	4722                	lw	a4,8(sp)
    3f96:	478d                	li	a5,3
    3f98:	04e7e163          	bltu	a5,a4,3fda <write_pmp_cfg+0x54>
    3f9c:	4722                	lw	a4,8(sp)
    3f9e:	4789                	li	a5,2
    3fa0:	02f70563          	beq	a4,a5,3fca <write_pmp_cfg+0x44>
    3fa4:	4722                	lw	a4,8(sp)
    3fa6:	4789                	li	a5,2
    3fa8:	02e7e963          	bltu	a5,a4,3fda <write_pmp_cfg+0x54>
    3fac:	47a2                	lw	a5,8(sp)
    3fae:	c791                	beqz	a5,3fba <write_pmp_cfg+0x34>
    3fb0:	4722                	lw	a4,8(sp)
    3fb2:	4785                	li	a5,1
    3fb4:	00f70763          	beq	a4,a5,3fc2 <write_pmp_cfg+0x3c>
    case 3:
        write_csr(CSR_PMPCFG3, value);
        break;
    default:
        /* Do nothing */
        break;
    3fb8:	a00d                	j	3fda <write_pmp_cfg+0x54>
        write_csr(CSR_PMPCFG0, value);
    3fba:	47b2                	lw	a5,12(sp)
    3fbc:	3a079073          	csrw	pmpcfg0,a5
        break;
    3fc0:	a831                	j	3fdc <write_pmp_cfg+0x56>
        write_csr(CSR_PMPCFG1, value);
    3fc2:	47b2                	lw	a5,12(sp)
    3fc4:	3a179073          	csrw	pmpcfg1,a5
        break;
    3fc8:	a811                	j	3fdc <write_pmp_cfg+0x56>
        write_csr(CSR_PMPCFG2, value);
    3fca:	47b2                	lw	a5,12(sp)
    3fcc:	3a279073          	csrw	pmpcfg2,a5
        break;
    3fd0:	a031                	j	3fdc <write_pmp_cfg+0x56>
        write_csr(CSR_PMPCFG3, value);
    3fd2:	47b2                	lw	a5,12(sp)
    3fd4:	3a379073          	csrw	pmpcfg3,a5
        break;
    3fd8:	a011                	j	3fdc <write_pmp_cfg+0x56>
        break;
    3fda:	0001                	nop
    }
}
    3fdc:	0001                	nop
    3fde:	0141                	add	sp,sp,16
    3fe0:	8082                	ret

00003fe2 <write_pmp_addr>:

void write_pmp_addr(uint32_t value, uint32_t idx)
{
    3fe2:	1141                	add	sp,sp,-16
    3fe4:	c62a                	sw	a0,12(sp)
    3fe6:	c42e                	sw	a1,8(sp)
    switch (idx) {
    3fe8:	4722                	lw	a4,8(sp)
    3fea:	47bd                	li	a5,15
    3fec:	08e7eb63          	bltu	a5,a4,4082 <HEAP_SIZE+0x82>
    3ff0:	47a2                	lw	a5,8(sp)
    3ff2:	00279713          	sll	a4,a5,0x2
    3ff6:	67a9                	lui	a5,0xa
    3ff8:	c7478793          	add	a5,a5,-908 # 9c74 <s_wdgs+0x78>
    3ffc:	97ba                	add	a5,a5,a4
    3ffe:	439c                	lw	a5,0(a5)
    4000:	8782                	jr	a5
    case 0:
        write_csr(CSR_PMPADDR0, value);
    4002:	47b2                	lw	a5,12(sp)
    4004:	3b079073          	csrw	pmpaddr0,a5
        break;
    4008:	a8b5                	j	4084 <HEAP_SIZE+0x84>
    case 1:
        write_csr(CSR_PMPADDR1, value);
    400a:	47b2                	lw	a5,12(sp)
    400c:	3b179073          	csrw	pmpaddr1,a5
        break;
    4010:	a895                	j	4084 <HEAP_SIZE+0x84>
    case 2:
        write_csr(CSR_PMPADDR2, value);
    4012:	47b2                	lw	a5,12(sp)
    4014:	3b279073          	csrw	pmpaddr2,a5
        break;
    4018:	a0b5                	j	4084 <HEAP_SIZE+0x84>
    case 3:
        write_csr(CSR_PMPADDR3, value);
    401a:	47b2                	lw	a5,12(sp)
    401c:	3b379073          	csrw	pmpaddr3,a5
        break;
    4020:	a095                	j	4084 <HEAP_SIZE+0x84>
    case 4:
        write_csr(CSR_PMPADDR4, value);
    4022:	47b2                	lw	a5,12(sp)
    4024:	3b479073          	csrw	pmpaddr4,a5
        break;
    4028:	a8b1                	j	4084 <HEAP_SIZE+0x84>
    case 5:
        write_csr(CSR_PMPADDR5, value);
    402a:	47b2                	lw	a5,12(sp)
    402c:	3b579073          	csrw	pmpaddr5,a5
        break;
    4030:	a891                	j	4084 <HEAP_SIZE+0x84>
    case 6:
        write_csr(CSR_PMPADDR6, value);
    4032:	47b2                	lw	a5,12(sp)
    4034:	3b679073          	csrw	pmpaddr6,a5
        break;
    4038:	a0b1                	j	4084 <HEAP_SIZE+0x84>
    case 7:
        write_csr(CSR_PMPADDR7, value);
    403a:	47b2                	lw	a5,12(sp)
    403c:	3b779073          	csrw	pmpaddr7,a5
        break;
    4040:	a091                	j	4084 <HEAP_SIZE+0x84>
    case 8:
        write_csr(CSR_PMPADDR8, value);
    4042:	47b2                	lw	a5,12(sp)
    4044:	3b879073          	csrw	pmpaddr8,a5
        break;
    4048:	a835                	j	4084 <HEAP_SIZE+0x84>
    case 9:
        write_csr(CSR_PMPADDR9, value);
    404a:	47b2                	lw	a5,12(sp)
    404c:	3b979073          	csrw	pmpaddr9,a5
        break;
    4050:	a815                	j	4084 <HEAP_SIZE+0x84>
    case 10:
        write_csr(CSR_PMPADDR10, value);
    4052:	47b2                	lw	a5,12(sp)
    4054:	3ba79073          	csrw	pmpaddr10,a5
        break;
    4058:	a035                	j	4084 <HEAP_SIZE+0x84>
    case 11:
        write_csr(CSR_PMPADDR11, value);
    405a:	47b2                	lw	a5,12(sp)
    405c:	3bb79073          	csrw	pmpaddr11,a5
        break;
    4060:	a015                	j	4084 <HEAP_SIZE+0x84>
    case 12:
        write_csr(CSR_PMPADDR12, value);
    4062:	47b2                	lw	a5,12(sp)
    4064:	3bc79073          	csrw	pmpaddr12,a5
        break;
    4068:	a831                	j	4084 <HEAP_SIZE+0x84>
    case 13:
        write_csr(CSR_PMPADDR13, value);
    406a:	47b2                	lw	a5,12(sp)
    406c:	3bd79073          	csrw	pmpaddr13,a5
        break;
    4070:	a811                	j	4084 <HEAP_SIZE+0x84>
    case 14:
        write_csr(CSR_PMPADDR14, value);
    4072:	47b2                	lw	a5,12(sp)
    4074:	3be79073          	csrw	pmpaddr14,a5
        break;
    4078:	a031                	j	4084 <HEAP_SIZE+0x84>
    case 15:
        write_csr(CSR_PMPADDR15, value);
    407a:	47b2                	lw	a5,12(sp)
    407c:	3bf79073          	csrw	pmpaddr15,a5
        break;
    4080:	a011                	j	4084 <HEAP_SIZE+0x84>
    default:
        /* Do nothing */
        break;
    4082:	0001                	nop
    }
}
    4084:	0001                	nop
    4086:	0141                	add	sp,sp,16
    4088:	8082                	ret

0000408a <read_pma_cfg>:
    return status_success;
}

#if (!defined(PMP_SUPPORT_PMA)) || (defined(PMP_SUPPORT_PMA) && (PMP_SUPPORT_PMA == 1))
uint32_t read_pma_cfg(uint32_t idx)
{
    408a:	7179                	add	sp,sp,-48
    408c:	c62a                	sw	a0,12(sp)
    uint32_t pma_cfg = 0;
    408e:	d602                	sw	zero,44(sp)
    switch (idx) {
    4090:	4732                	lw	a4,12(sp)
    4092:	478d                	li	a5,3
    4094:	04f70763          	beq	a4,a5,40e2 <read_pma_cfg+0x58>
    4098:	4732                	lw	a4,12(sp)
    409a:	478d                	li	a5,3
    409c:	04e7e963          	bltu	a5,a4,40ee <read_pma_cfg+0x64>
    40a0:	4732                	lw	a4,12(sp)
    40a2:	4789                	li	a5,2
    40a4:	02f70963          	beq	a4,a5,40d6 <read_pma_cfg+0x4c>
    40a8:	4732                	lw	a4,12(sp)
    40aa:	4789                	li	a5,2
    40ac:	04e7e163          	bltu	a5,a4,40ee <read_pma_cfg+0x64>
    40b0:	47b2                	lw	a5,12(sp)
    40b2:	c791                	beqz	a5,40be <read_pma_cfg+0x34>
    40b4:	4732                	lw	a4,12(sp)
    40b6:	4785                	li	a5,1
    40b8:	00f70963          	beq	a4,a5,40ca <read_pma_cfg+0x40>
    case 3:
        pma_cfg = read_csr(CSR_PMACFG3);
        break;
    default:
        /* Do nothing */
        break;
    40bc:	a80d                	j	40ee <read_pma_cfg+0x64>
        pma_cfg = read_csr(CSR_PMACFG0);
    40be:	bc0027f3          	csrr	a5,0xbc0
    40c2:	ce3e                	sw	a5,28(sp)
    40c4:	47f2                	lw	a5,28(sp)
    40c6:	d63e                	sw	a5,44(sp)
        break;
    40c8:	a025                	j	40f0 <read_pma_cfg+0x66>
        pma_cfg = read_csr(CSR_PMACFG1);
    40ca:	bc1027f3          	csrr	a5,0xbc1
    40ce:	d03e                	sw	a5,32(sp)
    40d0:	5782                	lw	a5,32(sp)
    40d2:	d63e                	sw	a5,44(sp)
        break;
    40d4:	a831                	j	40f0 <read_pma_cfg+0x66>
        pma_cfg = read_csr(CSR_PMACFG2);
    40d6:	bc2027f3          	csrr	a5,0xbc2
    40da:	d23e                	sw	a5,36(sp)
    40dc:	5792                	lw	a5,36(sp)
    40de:	d63e                	sw	a5,44(sp)
        break;
    40e0:	a801                	j	40f0 <read_pma_cfg+0x66>
        pma_cfg = read_csr(CSR_PMACFG3);
    40e2:	bc3027f3          	csrr	a5,0xbc3
    40e6:	d43e                	sw	a5,40(sp)
    40e8:	57a2                	lw	a5,40(sp)
    40ea:	d63e                	sw	a5,44(sp)
        break;
    40ec:	a011                	j	40f0 <read_pma_cfg+0x66>
        break;
    40ee:	0001                	nop
    }
    return pma_cfg;
    40f0:	57b2                	lw	a5,44(sp)
}
    40f2:	853e                	mv	a0,a5
    40f4:	6145                	add	sp,sp,48
    40f6:	8082                	ret

000040f8 <write_pma_cfg>:

void write_pma_cfg(uint32_t value, uint32_t idx)
{
    40f8:	1141                	add	sp,sp,-16
    40fa:	c62a                	sw	a0,12(sp)
    40fc:	c42e                	sw	a1,8(sp)
    switch (idx) {
    40fe:	4722                	lw	a4,8(sp)
    4100:	478d                	li	a5,3
    4102:	04f70163          	beq	a4,a5,4144 <write_pma_cfg+0x4c>
    4106:	4722                	lw	a4,8(sp)
    4108:	478d                	li	a5,3
    410a:	04e7e163          	bltu	a5,a4,414c <write_pma_cfg+0x54>
    410e:	4722                	lw	a4,8(sp)
    4110:	4789                	li	a5,2
    4112:	02f70563          	beq	a4,a5,413c <write_pma_cfg+0x44>
    4116:	4722                	lw	a4,8(sp)
    4118:	4789                	li	a5,2
    411a:	02e7e963          	bltu	a5,a4,414c <write_pma_cfg+0x54>
    411e:	47a2                	lw	a5,8(sp)
    4120:	c791                	beqz	a5,412c <write_pma_cfg+0x34>
    4122:	4722                	lw	a4,8(sp)
    4124:	4785                	li	a5,1
    4126:	00f70763          	beq	a4,a5,4134 <write_pma_cfg+0x3c>
    case 3:
        write_csr(CSR_PMACFG3, value);
        break;
    default:
        /* Do nothing */
        break;
    412a:	a00d                	j	414c <write_pma_cfg+0x54>
        write_csr(CSR_PMACFG0, value);
    412c:	47b2                	lw	a5,12(sp)
    412e:	bc079073          	csrw	0xbc0,a5
        break;
    4132:	a831                	j	414e <write_pma_cfg+0x56>
        write_csr(CSR_PMACFG1, value);
    4134:	47b2                	lw	a5,12(sp)
    4136:	bc179073          	csrw	0xbc1,a5
        break;
    413a:	a811                	j	414e <write_pma_cfg+0x56>
        write_csr(CSR_PMACFG2, value);
    413c:	47b2                	lw	a5,12(sp)
    413e:	bc279073          	csrw	0xbc2,a5
        break;
    4142:	a031                	j	414e <write_pma_cfg+0x56>
        write_csr(CSR_PMACFG3, value);
    4144:	47b2                	lw	a5,12(sp)
    4146:	bc379073          	csrw	0xbc3,a5
        break;
    414a:	a011                	j	414e <write_pma_cfg+0x56>
        break;
    414c:	0001                	nop
    }
}
    414e:	0001                	nop
    4150:	0141                	add	sp,sp,16
    4152:	8082                	ret

00004154 <write_pma_addr>:
void write_pma_addr(uint32_t value, uint32_t idx)
{
    4154:	1141                	add	sp,sp,-16
    4156:	c62a                	sw	a0,12(sp)
    4158:	c42e                	sw	a1,8(sp)
    switch (idx) {
    415a:	4722                	lw	a4,8(sp)
    415c:	47bd                	li	a5,15
    415e:	08e7eb63          	bltu	a5,a4,41f4 <write_pma_addr+0xa0>
    4162:	47a2                	lw	a5,8(sp)
    4164:	00279713          	sll	a4,a5,0x2
    4168:	67a9                	lui	a5,0xa
    416a:	cb478793          	add	a5,a5,-844 # 9cb4 <s_wdgs+0xb8>
    416e:	97ba                	add	a5,a5,a4
    4170:	439c                	lw	a5,0(a5)
    4172:	8782                	jr	a5
    case 0:
        write_csr(CSR_PMAADDR0, value);
    4174:	47b2                	lw	a5,12(sp)
    4176:	bd079073          	csrw	0xbd0,a5
        break;
    417a:	a8b5                	j	41f6 <write_pma_addr+0xa2>
    case 1:
        write_csr(CSR_PMAADDR1, value);
    417c:	47b2                	lw	a5,12(sp)
    417e:	bd179073          	csrw	0xbd1,a5
        break;
    4182:	a895                	j	41f6 <write_pma_addr+0xa2>
    case 2:
        write_csr(CSR_PMAADDR2, value);
    4184:	47b2                	lw	a5,12(sp)
    4186:	bd279073          	csrw	0xbd2,a5
        break;
    418a:	a0b5                	j	41f6 <write_pma_addr+0xa2>
    case 3:
        write_csr(CSR_PMAADDR3, value);
    418c:	47b2                	lw	a5,12(sp)
    418e:	bd379073          	csrw	0xbd3,a5
        break;
    4192:	a095                	j	41f6 <write_pma_addr+0xa2>
    case 4:
        write_csr(CSR_PMAADDR4, value);
    4194:	47b2                	lw	a5,12(sp)
    4196:	bd479073          	csrw	0xbd4,a5
        break;
    419a:	a8b1                	j	41f6 <write_pma_addr+0xa2>
    case 5:
        write_csr(CSR_PMAADDR5, value);
    419c:	47b2                	lw	a5,12(sp)
    419e:	bd579073          	csrw	0xbd5,a5
        break;
    41a2:	a891                	j	41f6 <write_pma_addr+0xa2>
    case 6:
        write_csr(CSR_PMAADDR6, value);
    41a4:	47b2                	lw	a5,12(sp)
    41a6:	bd679073          	csrw	0xbd6,a5
        break;
    41aa:	a0b1                	j	41f6 <write_pma_addr+0xa2>
    case 7:
        write_csr(CSR_PMAADDR7, value);
    41ac:	47b2                	lw	a5,12(sp)
    41ae:	bd779073          	csrw	0xbd7,a5
        break;
    41b2:	a091                	j	41f6 <write_pma_addr+0xa2>
    case 8:
        write_csr(CSR_PMAADDR8, value);
    41b4:	47b2                	lw	a5,12(sp)
    41b6:	bd879073          	csrw	0xbd8,a5
        break;
    41ba:	a835                	j	41f6 <write_pma_addr+0xa2>
    case 9:
        write_csr(CSR_PMAADDR9, value);
    41bc:	47b2                	lw	a5,12(sp)
    41be:	bd979073          	csrw	0xbd9,a5
        break;
    41c2:	a815                	j	41f6 <write_pma_addr+0xa2>
    case 10:
        write_csr(CSR_PMAADDR10, value);
    41c4:	47b2                	lw	a5,12(sp)
    41c6:	bda79073          	csrw	0xbda,a5
        break;
    41ca:	a035                	j	41f6 <write_pma_addr+0xa2>
    case 11:
        write_csr(CSR_PMAADDR11, value);
    41cc:	47b2                	lw	a5,12(sp)
    41ce:	bdb79073          	csrw	0xbdb,a5
        break;
    41d2:	a015                	j	41f6 <write_pma_addr+0xa2>
    case 12:
        write_csr(CSR_PMAADDR12, value);
    41d4:	47b2                	lw	a5,12(sp)
    41d6:	bdc79073          	csrw	0xbdc,a5
        break;
    41da:	a831                	j	41f6 <write_pma_addr+0xa2>
    case 13:
        write_csr(CSR_PMAADDR13, value);
    41dc:	47b2                	lw	a5,12(sp)
    41de:	bdd79073          	csrw	0xbdd,a5
        break;
    41e2:	a811                	j	41f6 <write_pma_addr+0xa2>
    case 14:
        write_csr(CSR_PMAADDR14, value);
    41e4:	47b2                	lw	a5,12(sp)
    41e6:	bde79073          	csrw	0xbde,a5
        break;
    41ea:	a031                	j	41f6 <write_pma_addr+0xa2>
    case 15:
        write_csr(CSR_PMAADDR15, value);
    41ec:	47b2                	lw	a5,12(sp)
    41ee:	bdf79073          	csrw	0xbdf,a5
        break;
    41f2:	a011                	j	41f6 <write_pma_addr+0xa2>
    default:
        /* Do nothing */
        break;
    41f4:	0001                	nop
    }
}
    41f6:	0001                	nop
    41f8:	0141                	add	sp,sp,16
    41fa:	8082                	ret

000041fc <pmp_config>:

    return status;
}

hpm_stat_t pmp_config(const pmp_entry_t *entry, uint32_t num_of_entries)
{
    41fc:	7139                	add	sp,sp,-64
    41fe:	de06                	sw	ra,60(sp)
    4200:	c62a                	sw	a0,12(sp)
    4202:	c42e                	sw	a1,8(sp)
    hpm_stat_t status = status_invalid_argument;
    4204:	4789                	li	a5,2
    4206:	d63e                	sw	a5,44(sp)
    do {
        HPM_BREAK_IF((entry == NULL) || (num_of_entries < 1U) || (num_of_entries > 15U));
    4208:	47b2                	lw	a5,12(sp)
    420a:	cbdd                	beqz	a5,42c0 <pmp_config+0xc4>
    420c:	47a2                	lw	a5,8(sp)
    420e:	cbcd                	beqz	a5,42c0 <pmp_config+0xc4>
    4210:	4722                	lw	a4,8(sp)
    4212:	47bd                	li	a5,15
    4214:	0ae7e663          	bltu	a5,a4,42c0 <pmp_config+0xc4>

        for (uint32_t i = 0; i < num_of_entries; i++) {
    4218:	d402                	sw	zero,40(sp)
    421a:	a861                	j	42b2 <pmp_config+0xb6>
            uint32_t idx = i / 4;
    421c:	57a2                	lw	a5,40(sp)
    421e:	8389                	srl	a5,a5,0x2
    4220:	d23e                	sw	a5,36(sp)
            uint32_t offset = (i * 8) & 0x1F;
    4222:	57a2                	lw	a5,40(sp)
    4224:	078e                	sll	a5,a5,0x3
    4226:	8be1                	and	a5,a5,24
    4228:	d03e                	sw	a5,32(sp)
            uint32_t pmp_cfg = read_pmp_cfg(idx);
    422a:	5512                	lw	a0,36(sp)
    422c:	31f5                	jal	3f18 <read_pmp_cfg>
    422e:	ce2a                	sw	a0,28(sp)
            pmp_cfg &= ~(0xFFUL << offset);
    4230:	5782                	lw	a5,32(sp)
    4232:	0ff00713          	li	a4,255
    4236:	00f717b3          	sll	a5,a4,a5
    423a:	fff7c793          	not	a5,a5
    423e:	4772                	lw	a4,28(sp)
    4240:	8ff9                	and	a5,a5,a4
    4242:	ce3e                	sw	a5,28(sp)
            pmp_cfg |= ((uint32_t)entry->pmp_cfg.val) << offset;
    4244:	47b2                	lw	a5,12(sp)
    4246:	0007c783          	lbu	a5,0(a5)
    424a:	873e                	mv	a4,a5
    424c:	5782                	lw	a5,32(sp)
    424e:	00f717b3          	sll	a5,a4,a5
    4252:	4772                	lw	a4,28(sp)
    4254:	8fd9                	or	a5,a5,a4
    4256:	ce3e                	sw	a5,28(sp)
            write_pmp_addr(entry->pmp_addr, i);
    4258:	47b2                	lw	a5,12(sp)
    425a:	43dc                	lw	a5,4(a5)
    425c:	55a2                	lw	a1,40(sp)
    425e:	853e                	mv	a0,a5
    4260:	3349                	jal	3fe2 <write_pmp_addr>
            write_pmp_cfg(pmp_cfg, idx);
    4262:	5592                	lw	a1,36(sp)
    4264:	4572                	lw	a0,28(sp)
    4266:	3305                	jal	3f86 <write_pmp_cfg>
#if (!defined(PMP_SUPPORT_PMA)) || (defined(PMP_SUPPORT_PMA) && (PMP_SUPPORT_PMA == 1))
            uint32_t pma_cfg = read_pma_cfg(idx);
    4268:	5512                	lw	a0,36(sp)
    426a:	3505                	jal	408a <read_pma_cfg>
    426c:	cc2a                	sw	a0,24(sp)
            pma_cfg &= ~(0xFFUL << offset);
    426e:	5782                	lw	a5,32(sp)
    4270:	0ff00713          	li	a4,255
    4274:	00f717b3          	sll	a5,a4,a5
    4278:	fff7c793          	not	a5,a5
    427c:	4762                	lw	a4,24(sp)
    427e:	8ff9                	and	a5,a5,a4
    4280:	cc3e                	sw	a5,24(sp)
            pma_cfg |= ((uint32_t)entry->pma_cfg.val) << offset;
    4282:	47b2                	lw	a5,12(sp)
    4284:	0087c783          	lbu	a5,8(a5)
    4288:	873e                	mv	a4,a5
    428a:	5782                	lw	a5,32(sp)
    428c:	00f717b3          	sll	a5,a4,a5
    4290:	4762                	lw	a4,24(sp)
    4292:	8fd9                	or	a5,a5,a4
    4294:	cc3e                	sw	a5,24(sp)
            write_pma_cfg(pma_cfg, idx);
    4296:	5592                	lw	a1,36(sp)
    4298:	4562                	lw	a0,24(sp)
    429a:	3db9                	jal	40f8 <write_pma_cfg>
            write_pma_addr(entry->pma_addr, i);
    429c:	47b2                	lw	a5,12(sp)
    429e:	47dc                	lw	a5,12(a5)
    42a0:	55a2                	lw	a1,40(sp)
    42a2:	853e                	mv	a0,a5
    42a4:	3d45                	jal	4154 <write_pma_addr>
#endif
            ++entry;
    42a6:	47b2                	lw	a5,12(sp)
    42a8:	07c1                	add	a5,a5,16
    42aa:	c63e                	sw	a5,12(sp)
        for (uint32_t i = 0; i < num_of_entries; i++) {
    42ac:	57a2                	lw	a5,40(sp)
    42ae:	0785                	add	a5,a5,1
    42b0:	d43e                	sw	a5,40(sp)
    42b2:	5722                	lw	a4,40(sp)
    42b4:	47a2                	lw	a5,8(sp)
    42b6:	f6f763e3          	bltu	a4,a5,421c <pmp_config+0x20>
        }
        fencei();
    42ba:	0000100f          	fence.i

        status = status_success;
    42be:	d602                	sw	zero,44(sp)

    } while (false);

    return status;
    42c0:	57b2                	lw	a5,44(sp)
}
    42c2:	853e                	mv	a0,a5
    42c4:	50f2                	lw	ra,60(sp)
    42c6:	6121                	add	sp,sp,64
    42c8:	8082                	ret

000042ca <pllctl_get_pll_freq_in_hz>:
    }
    return status_success;
}

uint32_t pllctl_get_pll_freq_in_hz(PLLCTL_Type *ptr, uint8_t pll)
{
    42ca:	715d                	add	sp,sp,-80
    42cc:	c686                	sw	ra,76(sp)
    42ce:	c4a2                	sw	s0,72(sp)
    42d0:	c2a6                	sw	s1,68(sp)
    42d2:	c0ca                	sw	s2,64(sp)
    42d4:	de4e                	sw	s3,60(sp)
    42d6:	c62a                	sw	a0,12(sp)
    42d8:	87ae                	mv	a5,a1
    42da:	00f105a3          	sb	a5,11(sp)
    if ((ptr == NULL) || (pll >= PLLCTL_SOC_PLL_MAX_COUNT)) {
    42de:	47b2                	lw	a5,12(sp)
    42e0:	c791                	beqz	a5,42ec <pllctl_get_pll_freq_in_hz+0x22>
    42e2:	00b14703          	lbu	a4,11(sp)
    42e6:	4791                	li	a5,4
    42e8:	00e7f463          	bgeu	a5,a4,42f0 <pllctl_get_pll_freq_in_hz+0x26>
        return status_invalid_argument;
    42ec:	4789                	li	a5,2
    42ee:	aa25                	j	4426 <pllctl_get_pll_freq_in_hz+0x15c>
    }
    uint32_t fbdiv, frac, refdiv, postdiv, refclk, freq;
    if (ptr->PLL[pll].CFG1 & PLLCTL_PLL_CFG1_PLLPD_SW_MASK) {
    42f0:	00b14783          	lbu	a5,11(sp)
    42f4:	4732                	lw	a4,12(sp)
    42f6:	0785                	add	a5,a5,1
    42f8:	079e                	sll	a5,a5,0x7
    42fa:	97ba                	add	a5,a5,a4
    42fc:	43d8                	lw	a4,4(a5)
    42fe:	020007b7          	lui	a5,0x2000
    4302:	8ff9                	and	a5,a5,a4
    4304:	c399                	beqz	a5,430a <pllctl_get_pll_freq_in_hz+0x40>
        /* pll is powered down */
        return 0;
    4306:	4781                	li	a5,0
    4308:	aa39                	j	4426 <pllctl_get_pll_freq_in_hz+0x15c>
    }

    refdiv = PLLCTL_PLL_CFG0_REFDIV_GET(ptr->PLL[pll].CFG0);
    430a:	00b14783          	lbu	a5,11(sp)
    430e:	4732                	lw	a4,12(sp)
    4310:	0785                	add	a5,a5,1 # 2000001 <__share_mem_end__+0xe80001>
    4312:	079e                	sll	a5,a5,0x7
    4314:	97ba                	add	a5,a5,a4
    4316:	439c                	lw	a5,0(a5)
    4318:	83e1                	srl	a5,a5,0x18
    431a:	03f7f793          	and	a5,a5,63
    431e:	d43e                	sw	a5,40(sp)
    postdiv = PLLCTL_PLL_CFG0_POSTDIV1_GET(ptr->PLL[pll].CFG0);
    4320:	00b14783          	lbu	a5,11(sp)
    4324:	4732                	lw	a4,12(sp)
    4326:	0785                	add	a5,a5,1
    4328:	079e                	sll	a5,a5,0x7
    432a:	97ba                	add	a5,a5,a4
    432c:	439c                	lw	a5,0(a5)
    432e:	83d1                	srl	a5,a5,0x14
    4330:	8b9d                	and	a5,a5,7
    4332:	d23e                	sw	a5,36(sp)
    refclk = PLLCTL_SOC_PLL_REFCLK_FREQ / (refdiv * postdiv);
    4334:	5722                	lw	a4,40(sp)
    4336:	5792                	lw	a5,36(sp)
    4338:	02f707b3          	mul	a5,a4,a5
    433c:	016e3737          	lui	a4,0x16e3
    4340:	60070713          	add	a4,a4,1536 # 16e3600 <__share_mem_end__+0x563600>
    4344:	02f757b3          	divu	a5,a4,a5
    4348:	d03e                	sw	a5,32(sp)

    if (ptr->PLL[pll].CFG0 & PLLCTL_PLL_CFG0_DSMPD_MASK) {
    434a:	00b14783          	lbu	a5,11(sp)
    434e:	4732                	lw	a4,12(sp)
    4350:	0785                	add	a5,a5,1
    4352:	079e                	sll	a5,a5,0x7
    4354:	97ba                	add	a5,a5,a4
    4356:	439c                	lw	a5,0(a5)
    4358:	8ba1                	and	a5,a5,8
    435a:	c395                	beqz	a5,437e <pllctl_get_pll_freq_in_hz+0xb4>
        /* pll int mode */
        fbdiv = PLLCTL_PLL_CFG2_FBDIV_INT_GET(ptr->PLL[pll].CFG2);
    435c:	00b14783          	lbu	a5,11(sp)
    4360:	4732                	lw	a4,12(sp)
    4362:	0785                	add	a5,a5,1
    4364:	079e                	sll	a5,a5,0x7
    4366:	97ba                	add	a5,a5,a4
    4368:	4798                	lw	a4,8(a5)
    436a:	6785                	lui	a5,0x1
    436c:	17fd                	add	a5,a5,-1 # fff <__adddf3+0x4a5>
    436e:	8ff9                	and	a5,a5,a4
    4370:	ce3e                	sw	a5,28(sp)
        freq = refclk * fbdiv;
    4372:	5702                	lw	a4,32(sp)
    4374:	47f2                	lw	a5,28(sp)
    4376:	02f707b3          	mul	a5,a4,a5
    437a:	d63e                	sw	a5,44(sp)
    437c:	a065                	j	4424 <pllctl_get_pll_freq_in_hz+0x15a>
    } else {
        /* pll frac mode */
        fbdiv = PLLCTL_PLL_FREQ_FBDIV_FRAC_GET(ptr->PLL[pll].FREQ);
    437e:	00b14783          	lbu	a5,11(sp)
    4382:	4732                	lw	a4,12(sp)
    4384:	0785                	add	a5,a5,1
    4386:	079e                	sll	a5,a5,0x7
    4388:	97ba                	add	a5,a5,a4
    438a:	47dc                	lw	a5,12(a5)
    438c:	0ff7f793          	zext.b	a5,a5
    4390:	ce3e                	sw	a5,28(sp)
        frac = PLLCTL_PLL_FREQ_FRAC_GET(ptr->PLL[pll].FREQ);
    4392:	00b14783          	lbu	a5,11(sp)
    4396:	4732                	lw	a4,12(sp)
    4398:	0785                	add	a5,a5,1
    439a:	079e                	sll	a5,a5,0x7
    439c:	97ba                	add	a5,a5,a4
    439e:	47dc                	lw	a5,12(a5)
    43a0:	0087d713          	srl	a4,a5,0x8
    43a4:	010007b7          	lui	a5,0x1000
    43a8:	17fd                	add	a5,a5,-1 # ffffff <_flash_size+0x7fffff>
    43aa:	8ff9                	and	a5,a5,a4
    43ac:	cc3e                	sw	a5,24(sp)
        freq = (uint32_t)((refclk * (fbdiv + ((double) frac / (1 << 24)))) + 0.5);
    43ae:	5502                	lw	a0,32(sp)
    43b0:	db7fd0ef          	jal	2166 <__floatunsidf>
    43b4:	842a                	mv	s0,a0
    43b6:	84ae                	mv	s1,a1
    43b8:	4572                	lw	a0,28(sp)
    43ba:	dadfd0ef          	jal	2166 <__floatunsidf>
    43be:	892a                	mv	s2,a0
    43c0:	89ae                	mv	s3,a1
    43c2:	4562                	lw	a0,24(sp)
    43c4:	da3fd0ef          	jal	2166 <__floatunsidf>
    43c8:	872a                	mv	a4,a0
    43ca:	87ae                	mv	a5,a1
    43cc:	66a9                	lui	a3,0xa
    43ce:	a406a603          	lw	a2,-1472(a3) # 9a40 <_lseek+0x524>
    43d2:	a446a683          	lw	a3,-1468(a3)
    43d6:	853a                	mv	a0,a4
    43d8:	85be                	mv	a1,a5
    43da:	d73fc0ef          	jal	114c <__divdf3>
    43de:	872a                	mv	a4,a0
    43e0:	87ae                	mv	a5,a1
    43e2:	863a                	mv	a2,a4
    43e4:	86be                	mv	a3,a5
    43e6:	854a                	mv	a0,s2
    43e8:	85ce                	mv	a1,s3
    43ea:	f70fc0ef          	jal	b5a <__adddf3>
    43ee:	872a                	mv	a4,a0
    43f0:	87ae                	mv	a5,a1
    43f2:	863a                	mv	a2,a4
    43f4:	86be                	mv	a3,a5
    43f6:	8522                	mv	a0,s0
    43f8:	85a6                	mv	a1,s1
    43fa:	a92fd0ef          	jal	168c <__muldf3>
    43fe:	872a                	mv	a4,a0
    4400:	87ae                	mv	a5,a1
    4402:	853a                	mv	a0,a4
    4404:	85be                	mv	a1,a5
    4406:	67a9                	lui	a5,0xa
    4408:	a487a603          	lw	a2,-1464(a5) # 9a48 <_lseek+0x52c>
    440c:	a4c7a683          	lw	a3,-1460(a5)
    4410:	f4afc0ef          	jal	b5a <__adddf3>
    4414:	872a                	mv	a4,a0
    4416:	87ae                	mv	a5,a1
    4418:	853a                	mv	a0,a4
    441a:	85be                	mv	a1,a5
    441c:	ce7fd0ef          	jal	2102 <__fixunsdfsi>
    4420:	87aa                	mv	a5,a0
    4422:	d63e                	sw	a5,44(sp)
    }
    return freq;
    4424:	57b2                	lw	a5,44(sp)
}
    4426:	853e                	mv	a0,a5
    4428:	40b6                	lw	ra,76(sp)
    442a:	4426                	lw	s0,72(sp)
    442c:	4496                	lw	s1,68(sp)
    442e:	4906                	lw	s2,64(sp)
    4430:	59f2                	lw	s3,60(sp)
    4432:	6161                	add	sp,sp,80
    4434:	8082                	ret

00004436 <_sbrk>:
#include <stdio.h>
#include <errno.h>
#include "hpm_common.h"

void *_sbrk(int incr)
{
    4436:	7179                	add	sp,sp,-48
    4438:	d606                	sw	ra,44(sp)
    443a:	c62a                	sw	a0,12(sp)
    extern char __heap_start__, __heap_end__;
    static char *heap_end;
    char *prev_heap_end;
    void *ret;

    if (heap_end == NULL)
    443c:	9e01a783          	lw	a5,-1568(gp) # 11501e0 <heap_end.0>
    4440:	e799                	bnez	a5,444e <_sbrk+0x18>
    {
        heap_end = &__heap_start__;
    4442:	00080737          	lui	a4,0x80
    4446:	00070713          	mv	a4,a4
    444a:	9ee1a023          	sw	a4,-1568(gp) # 11501e0 <heap_end.0>
    }

    prev_heap_end = heap_end;
    444e:	9e01a783          	lw	a5,-1568(gp) # 11501e0 <heap_end.0>
    4452:	cc3e                	sw	a5,24(sp)

    if ((unsigned int)heap_end + (unsigned int)incr > (unsigned int)(&__heap_end__))
    4454:	9e01a783          	lw	a5,-1568(gp) # 11501e0 <heap_end.0>
    4458:	873e                	mv	a4,a5
    445a:	47b2                	lw	a5,12(sp)
    445c:	973e                	add	a4,a4,a5
    445e:	000847b7          	lui	a5,0x84
    4462:	00078793          	mv	a5,a5
    4466:	00e7f963          	bgeu	a5,a4,4478 <_sbrk+0x42>
    {
        errno = ENOMEM;
    446a:	2a85                	jal	45da <__errno>
    446c:	872a                	mv	a4,a0
    446e:	47b1                	li	a5,12
    4470:	c31c                	sw	a5,0(a4)

        ret = (void *)-1;
    4472:	57fd                	li	a5,-1
    4474:	ce3e                	sw	a5,28(sp)
    4476:	a819                	j	448c <_sbrk+0x56>
    }
    else
    {
        heap_end = (char *)((unsigned int)heap_end + (unsigned int)incr);
    4478:	9e01a783          	lw	a5,-1568(gp) # 11501e0 <heap_end.0>
    447c:	873e                	mv	a4,a5
    447e:	47b2                	lw	a5,12(sp)
    4480:	97ba                	add	a5,a5,a4
    4482:	873e                	mv	a4,a5
    4484:	9ee1a023          	sw	a4,-1568(gp) # 11501e0 <heap_end.0>

        ret = (void *)prev_heap_end;
    4488:	47e2                	lw	a5,24(sp)
    448a:	ce3e                	sw	a5,28(sp)
    }

    return ret;
    448c:	47f2                	lw	a5,28(sp)
}
    448e:	853e                	mv	a0,a5
    4490:	50b2                	lw	ra,44(sp)
    4492:	6145                	add	sp,sp,48
    4494:	8082                	ret

00004496 <console_init>:
#include "hpm_uart_drv.h"

static UART_Type* g_console_uart = NULL;

hpm_stat_t console_init(console_config_t *cfg)
{
    4496:	7139                	add	sp,sp,-64
    4498:	de06                	sw	ra,60(sp)
    449a:	c62a                	sw	a0,12(sp)
    hpm_stat_t stat = status_fail;
    449c:	4785                	li	a5,1
    449e:	d63e                	sw	a5,44(sp)

    if (cfg->type == CONSOLE_TYPE_UART) {
    44a0:	47b2                	lw	a5,12(sp)
    44a2:	439c                	lw	a5,0(a5)
    44a4:	e7a1                	bnez	a5,44ec <console_init+0x56>
        uart_config_t config = {0};
    44a6:	cc02                	sw	zero,24(sp)
    44a8:	ce02                	sw	zero,28(sp)
    44aa:	d002                	sw	zero,32(sp)
    44ac:	d202                	sw	zero,36(sp)
    44ae:	d402                	sw	zero,40(sp)
        uart_default_config((UART_Type *)cfg->base, &config);
    44b0:	47b2                	lw	a5,12(sp)
    44b2:	43dc                	lw	a5,4(a5)
    44b4:	873e                	mv	a4,a5
    44b6:	083c                	add	a5,sp,24
    44b8:	85be                	mv	a1,a5
    44ba:	853a                	mv	a0,a4
    44bc:	d1cff0ef          	jal	39d8 <uart_default_config>
        config.src_freq_in_hz = cfg->src_freq_in_hz;
    44c0:	47b2                	lw	a5,12(sp)
    44c2:	479c                	lw	a5,8(a5)
    44c4:	cc3e                	sw	a5,24(sp)
        config.baudrate = cfg->baudrate;
    44c6:	47b2                	lw	a5,12(sp)
    44c8:	47dc                	lw	a5,12(a5)
    44ca:	ce3e                	sw	a5,28(sp)
        stat = uart_init((UART_Type *)cfg->base, &config);
    44cc:	47b2                	lw	a5,12(sp)
    44ce:	43dc                	lw	a5,4(a5)
    44d0:	873e                	mv	a4,a5
    44d2:	083c                	add	a5,sp,24
    44d4:	85be                	mv	a1,a5
    44d6:	853a                	mv	a0,a4
    44d8:	fe6ff0ef          	jal	3cbe <uart_init>
    44dc:	d62a                	sw	a0,44(sp)
        if (status_success == stat) {
    44de:	57b2                	lw	a5,44(sp)
    44e0:	e791                	bnez	a5,44ec <console_init+0x56>
            g_console_uart = (UART_Type *)cfg->base;
    44e2:	47b2                	lw	a5,12(sp)
    44e4:	43dc                	lw	a5,4(a5)
    44e6:	873e                	mv	a4,a5
    44e8:	9ee1a223          	sw	a4,-1564(gp) # 11501e4 <g_console_uart>
        }
    }

    return stat;
    44ec:	57b2                	lw	a5,44(sp)
}
    44ee:	853e                	mv	a0,a5
    44f0:	50f2                	lw	ra,60(sp)
    44f2:	6121                	add	sp,sp,64
    44f4:	8082                	ret

000044f6 <_write>:
}

#endif

int _write(int file, char *data, int size)
{
    44f6:	7179                	add	sp,sp,-48
    44f8:	d606                	sw	ra,44(sp)
    44fa:	c62a                	sw	a0,12(sp)
    44fc:	c42e                	sw	a1,8(sp)
    44fe:	c232                	sw	a2,4(sp)
    int count;
    (void)file;
    for (count = 0; count < size; count++) {
    4500:	ce02                	sw	zero,28(sp)
    4502:	a099                	j	4548 <_write+0x52>
        if (data[count] == '\n') {
    4504:	47f2                	lw	a5,28(sp)
    4506:	4722                	lw	a4,8(sp)
    4508:	97ba                	add	a5,a5,a4
    450a:	0007c703          	lbu	a4,0(a5) # 84000 <__heap_end__>
    450e:	47a9                	li	a5,10
    4510:	00f71b63          	bne	a4,a5,4526 <_write+0x30>
            while (status_success != uart_send_byte(g_console_uart, '\r')) {
    4514:	0001                	nop
    4516:	9e41a783          	lw	a5,-1564(gp) # 11501e4 <g_console_uart>
    451a:	45b5                	li	a1,13
    451c:	853e                	mv	a0,a5
    451e:	91fff0ef          	jal	3e3c <uart_send_byte>
    4522:	87aa                	mv	a5,a0
    4524:	fbed                	bnez	a5,4516 <_write+0x20>
            }
        }
        while (status_success != uart_send_byte(g_console_uart, data[count])) {
    4526:	0001                	nop
    4528:	9e41a683          	lw	a3,-1564(gp) # 11501e4 <g_console_uart>
    452c:	47f2                	lw	a5,28(sp)
    452e:	4722                	lw	a4,8(sp)
    4530:	97ba                	add	a5,a5,a4
    4532:	0007c783          	lbu	a5,0(a5)
    4536:	85be                	mv	a1,a5
    4538:	8536                	mv	a0,a3
    453a:	903ff0ef          	jal	3e3c <uart_send_byte>
    453e:	87aa                	mv	a5,a0
    4540:	f7e5                	bnez	a5,4528 <_write+0x32>
    for (count = 0; count < size; count++) {
    4542:	47f2                	lw	a5,28(sp)
    4544:	0785                	add	a5,a5,1
    4546:	ce3e                	sw	a5,28(sp)
    4548:	4772                	lw	a4,28(sp)
    454a:	4792                	lw	a5,4(sp)
    454c:	faf74ce3          	blt	a4,a5,4504 <_write+0xe>
        }
    }
    while (status_success != uart_flush(g_console_uart)) {
    4550:	0001                	nop
    4552:	9e41a783          	lw	a5,-1564(gp) # 11501e4 <g_console_uart>
    4556:	853e                	mv	a0,a5
    4558:	933ff0ef          	jal	3e8a <uart_flush>
    455c:	87aa                	mv	a5,a0
    455e:	fbf5                	bnez	a5,4552 <_write+0x5c>
    }
    return count;
    4560:	47f2                	lw	a5,28(sp)
}
    4562:	853e                	mv	a0,a5
    4564:	50b2                	lw	ra,44(sp)
    4566:	6145                	add	sp,sp,48
    4568:	8082                	ret

0000456a <_read>:

int _read(int file, char *s, int size)
{
    456a:	1101                	add	sp,sp,-32
    456c:	ce06                	sw	ra,28(sp)
    456e:	c62a                	sw	a0,12(sp)
    4570:	c42e                	sw	a1,8(sp)
    4572:	c232                	sw	a2,4(sp)
    (void)file;
    (void) size;
    while (status_success != uart_receive_byte(g_console_uart, (uint8_t *)s)) {
    4574:	0001                	nop
    4576:	9e41a783          	lw	a5,-1564(gp) # 11501e4 <g_console_uart>
    457a:	45a2                	lw	a1,8(sp)
    457c:	853e                	mv	a0,a5
    457e:	94dff0ef          	jal	3eca <uart_receive_byte>
    4582:	87aa                	mv	a5,a0
    4584:	fbed                	bnez	a5,4576 <_read+0xc>
    }
    return 1;
    4586:	4785                	li	a5,1
}
    4588:	853e                	mv	a0,a5
    458a:	40f2                	lw	ra,28(sp)
    458c:	6105                	add	sp,sp,32
    458e:	8082                	ret

00004590 <_fstat>:

#endif

#ifndef __ICCRISCV__
int _fstat(int file, struct stat *s)
{
    4590:	1141                	add	sp,sp,-16
    4592:	c62a                	sw	a0,12(sp)
    4594:	c42e                	sw	a1,8(sp)
    (void) file;
    s->st_mode = S_IFCHR;
    4596:	47a2                	lw	a5,8(sp)
    4598:	6709                	lui	a4,0x2
    459a:	c3d8                	sw	a4,4(a5)
    return 0;
    459c:	4781                	li	a5,0
}
    459e:	853e                	mv	a0,a5
    45a0:	0141                	add	sp,sp,16
    45a2:	8082                	ret

000045a4 <__assert_func>:
    45a4:	9cc1a783          	lw	a5,-1588(gp) # 11501cc <_impure_ptr>
    45a8:	1141                	add	sp,sp,-16
    45aa:	8832                	mv	a6,a2
    45ac:	c606                	sw	ra,12(sp)
    45ae:	88aa                	mv	a7,a0
    45b0:	872e                	mv	a4,a1
    45b2:	47c8                	lw	a0,12(a5)
    45b4:	8636                	mv	a2,a3
    45b6:	00080c63          	beqz	a6,45ce <__assert_func+0x2a>
    45ba:	67a9                	lui	a5,0xa
    45bc:	cf478793          	add	a5,a5,-780 # 9cf4 <s_wdgs+0xf8>
    45c0:	65a9                	lui	a1,0xa
    45c2:	86c6                	mv	a3,a7
    45c4:	d0458593          	add	a1,a1,-764 # 9d04 <s_wdgs+0x108>
    45c8:	2821                	jal	45e0 <fiprintf>
    45ca:	156020ef          	jal	6720 <abort>
    45ce:	6829                	lui	a6,0xa
    45d0:	d0080793          	add	a5,a6,-768 # 9d00 <s_wdgs+0x104>
    45d4:	d0080813          	add	a6,a6,-768
    45d8:	b7e5                	j	45c0 <__assert_func+0x1c>

000045da <__errno>:
    45da:	9cc1a503          	lw	a0,-1588(gp) # 11501cc <_impure_ptr>
    45de:	8082                	ret

000045e0 <fiprintf>:
    45e0:	7139                	add	sp,sp,-64
    45e2:	da3e                	sw	a5,52(sp)
    45e4:	d432                	sw	a2,40(sp)
    45e6:	862e                	mv	a2,a1
    45e8:	85aa                	mv	a1,a0
    45ea:	9cc1a503          	lw	a0,-1588(gp) # 11501cc <_impure_ptr>
    45ee:	d636                	sw	a3,44(sp)
    45f0:	1034                	add	a3,sp,40
    45f2:	ce06                	sw	ra,28(sp)
    45f4:	d83a                	sw	a4,48(sp)
    45f6:	dc42                	sw	a6,56(sp)
    45f8:	de46                	sw	a7,60(sp)
    45fa:	c636                	sw	a3,12(sp)
    45fc:	215000ef          	jal	5010 <_vfiprintf_r>
    4600:	40f2                	lw	ra,28(sp)
    4602:	6121                	add	sp,sp,64
    4604:	8082                	ret

00004606 <__cvt>:
    4606:	7179                	add	sp,sp,-48
    4608:	d422                	sw	s0,40(sp)
    460a:	d226                	sw	s1,36(sp)
    460c:	cc52                	sw	s4,24(sp)
    460e:	ca56                	sw	s5,20(sp)
    4610:	c85a                	sw	s6,16(sp)
    4612:	d606                	sw	ra,44(sp)
    4614:	d04a                	sw	s2,32(sp)
    4616:	ce4e                	sw	s3,28(sp)
    4618:	8a3a                	mv	s4,a4
    461a:	8aae                	mv	s5,a1
    461c:	8432                	mv	s0,a2
    461e:	84b6                	mv	s1,a3
    4620:	8b42                	mv	s6,a6
    4622:	4701                	li	a4,0
    4624:	00065863          	bgez	a2,4634 <__cvt+0x2e>
    4628:	80000737          	lui	a4,0x80000
    462c:	00c74433          	xor	s0,a4,a2
    4630:	02d00713          	li	a4,45
    4634:	00e78023          	sb	a4,0(a5)
    4638:	fdf8f913          	and	s2,a7,-33
    463c:	04600793          	li	a5,70
    4640:	468d                	li	a3,3
    4642:	00f90863          	beq	s2,a5,4652 <__cvt+0x4c>
    4646:	04500793          	li	a5,69
    464a:	4689                	li	a3,2
    464c:	00f91363          	bne	s2,a5,4652 <__cvt+0x4c>
    4650:	0485                	add	s1,s1,1
    4652:	87da                	mv	a5,s6
    4654:	00c10893          	add	a7,sp,12
    4658:	00810813          	add	a6,sp,8
    465c:	8726                	mv	a4,s1
    465e:	85d6                	mv	a1,s5
    4660:	8622                	mv	a2,s0
    4662:	1fe020ef          	jal	6860 <_dtoa_r>
    4666:	04700793          	li	a5,71
    466a:	89aa                	mv	s3,a0
    466c:	04f91563          	bne	s2,a5,46b6 <__cvt+0xb0>
    4670:	001a7a13          	and	s4,s4,1
    4674:	020a0163          	beqz	s4,4696 <__cvt+0x90>
    4678:	00950a33          	add	s4,a0,s1
    467c:	4601                	li	a2,0
    467e:	4681                	li	a3,0
    4680:	8556                	mv	a0,s5
    4682:	85a2                	mv	a1,s0
    4684:	bddfd0ef          	jal	2260 <__eqdf2>
    4688:	e111                	bnez	a0,468c <__cvt+0x86>
    468a:	c652                	sw	s4,12(sp)
    468c:	03000713          	li	a4,48
    4690:	47b2                	lw	a5,12(sp)
    4692:	0547ed63          	bltu	a5,s4,46ec <__cvt+0xe6>
    4696:	47b2                	lw	a5,12(sp)
    4698:	5742                	lw	a4,48(sp)
    469a:	50b2                	lw	ra,44(sp)
    469c:	5422                	lw	s0,40(sp)
    469e:	413787b3          	sub	a5,a5,s3
    46a2:	c31c                	sw	a5,0(a4)
    46a4:	5492                	lw	s1,36(sp)
    46a6:	5902                	lw	s2,32(sp)
    46a8:	4a62                	lw	s4,24(sp)
    46aa:	4ad2                	lw	s5,20(sp)
    46ac:	4b42                	lw	s6,16(sp)
    46ae:	854e                	mv	a0,s3
    46b0:	49f2                	lw	s3,28(sp)
    46b2:	6145                	add	sp,sp,48
    46b4:	8082                	ret
    46b6:	04600793          	li	a5,70
    46ba:	00950a33          	add	s4,a0,s1
    46be:	faf91fe3          	bne	s2,a5,467c <__cvt+0x76>
    46c2:	00054703          	lbu	a4,0(a0) # f4000000 <__share_mem_end__+0xf2e80000>
    46c6:	03000793          	li	a5,48
    46ca:	00f71d63          	bne	a4,a5,46e4 <__cvt+0xde>
    46ce:	4601                	li	a2,0
    46d0:	4681                	li	a3,0
    46d2:	8556                	mv	a0,s5
    46d4:	85a2                	mv	a1,s0
    46d6:	b8bfd0ef          	jal	2260 <__eqdf2>
    46da:	c509                	beqz	a0,46e4 <__cvt+0xde>
    46dc:	4785                	li	a5,1
    46de:	8f85                	sub	a5,a5,s1
    46e0:	00fb2023          	sw	a5,0(s6)
    46e4:	000b2783          	lw	a5,0(s6)
    46e8:	9a3e                	add	s4,s4,a5
    46ea:	bf49                	j	467c <__cvt+0x76>
    46ec:	00178693          	add	a3,a5,1
    46f0:	c636                	sw	a3,12(sp)
    46f2:	00e78023          	sb	a4,0(a5)
    46f6:	bf69                	j	4690 <__cvt+0x8a>

000046f8 <__exponent>:
    46f8:	00c50023          	sb	a2,0(a0)
    46fc:	02b00793          	li	a5,43
    4700:	0005d663          	bgez	a1,470c <__exponent+0x14>
    4704:	40b005b3          	neg	a1,a1
    4708:	02d00793          	li	a5,45
    470c:	00f500a3          	sb	a5,1(a0)
    4710:	47a5                	li	a5,9
    4712:	06b7d463          	bge	a5,a1,477a <__exponent+0x82>
    4716:	1141                	add	sp,sp,-16
    4718:	00f10713          	add	a4,sp,15
    471c:	883a                	mv	a6,a4
    471e:	4629                	li	a2,10
    4720:	06300893          	li	a7,99
    4724:	02c5e7b3          	rem	a5,a1,a2
    4728:	86ba                	mv	a3,a4
    472a:	177d                	add	a4,a4,-1 # 7fffffff <__share_mem_end__+0x7ee7ffff>
    472c:	03078793          	add	a5,a5,48
    4730:	fef68fa3          	sb	a5,-1(a3)
    4734:	87ae                	mv	a5,a1
    4736:	02c5c5b3          	div	a1,a1,a2
    473a:	fef8c5e3          	blt	a7,a5,4724 <__exponent+0x2c>
    473e:	00250793          	add	a5,a0,2
    4742:	ffe68893          	add	a7,a3,-2
    4746:	03058593          	add	a1,a1,48
    474a:	feb70fa3          	sb	a1,-1(a4)
    474e:	863e                	mv	a2,a5
    4750:	8746                	mv	a4,a7
    4752:	01076d63          	bltu	a4,a6,476c <__exponent+0x74>
    4756:	4701                	li	a4,0
    4758:	01186563          	bltu	a6,a7,4762 <__exponent+0x6a>
    475c:	01110713          	add	a4,sp,17
    4760:	8f15                	sub	a4,a4,a3
    4762:	97ba                	add	a5,a5,a4
    4764:	40a78533          	sub	a0,a5,a0
    4768:	0141                	add	sp,sp,16
    476a:	8082                	ret
    476c:	00074583          	lbu	a1,0(a4)
    4770:	0705                	add	a4,a4,1
    4772:	0605                	add	a2,a2,1
    4774:	feb60fa3          	sb	a1,-1(a2)
    4778:	bfe9                	j	4752 <__exponent+0x5a>
    477a:	03000793          	li	a5,48
    477e:	00f50123          	sb	a5,2(a0)
    4782:	03058593          	add	a1,a1,48
    4786:	00450793          	add	a5,a0,4
    478a:	00b501a3          	sb	a1,3(a0)
    478e:	40a78533          	sub	a0,a5,a0
    4792:	8082                	ret

00004794 <_printf_float>:
    4794:	7119                	add	sp,sp,-128
    4796:	de86                	sw	ra,124(sp)
    4798:	dca2                	sw	s0,120(sp)
    479a:	d8ca                	sw	s2,112(sp)
    479c:	842e                	mv	s0,a1
    479e:	893a                	mv	s2,a4
    47a0:	d4d2                	sw	s4,104(sp)
    47a2:	d2d6                	sw	s5,100(sp)
    47a4:	d0da                	sw	s6,96(sp)
    47a6:	cede                	sw	s7,92(sp)
    47a8:	cce2                	sw	s8,88(sp)
    47aa:	cae6                	sw	s9,84(sp)
    47ac:	8a32                	mv	s4,a2
    47ae:	8ab6                	mv	s5,a3
    47b0:	daa6                	sw	s1,116(sp)
    47b2:	d6ce                	sw	s3,108(sp)
    47b4:	c8ea                	sw	s10,80(sp)
    47b6:	c6ee                	sw	s11,76(sp)
    47b8:	ce2a                	sw	a0,28(sp)
    47ba:	7dc030ef          	jal	7f96 <_localeconv_r>
    47be:	00052c83          	lw	s9,0(a0)
    47c2:	8566                	mv	a0,s9
    47c4:	793000ef          	jal	5756 <strlen>
    47c8:	00042b83          	lw	s7,0(s0)
    47cc:	dc02                	sw	zero,56(sp)
    47ce:	01844b03          	lbu	s6,24(s0)
    47d2:	100bf713          	and	a4,s7,256
    47d6:	00092783          	lw	a5,0(s2)
    47da:	8c2a                	mv	s8,a0
    47dc:	c371                	beqz	a4,48a0 <_printf_float+0x10c>
    47de:	00478713          	add	a4,a5,4
    47e2:	00e92023          	sw	a4,0(s2)
    47e6:	439c                	lw	a5,0(a5)
    47e8:	1008                	add	a0,sp,32
    47ea:	4398                	lw	a4,0(a5)
    47ec:	d03a                	sw	a4,32(sp)
    47ee:	43d8                	lw	a4,4(a5)
    47f0:	d23a                	sw	a4,36(sp)
    47f2:	4798                	lw	a4,8(a5)
    47f4:	d43a                	sw	a4,40(sp)
    47f6:	47dc                	lw	a5,12(a5)
    47f8:	d63e                	sw	a5,44(sp)
    47fa:	98afe0ef          	jal	2984 <__trunctfdf2>
    47fe:	8daa                	mv	s11,a0
    4800:	8d2e                	mv	s10,a1
    4802:	6729                	lui	a4,0xa
    4804:	28072903          	lw	s2,640(a4) # a280 <_global_impure_ptr+0x8>
    4808:	28472983          	lw	s3,644(a4)
    480c:	001d1793          	sll	a5,s10,0x1
    4810:	0017d493          	srl	s1,a5,0x1
    4814:	05b42423          	sw	s11,72(s0)
    4818:	05a42623          	sw	s10,76(s0)
    481c:	864a                	mv	a2,s2
    481e:	86ce                	mv	a3,s3
    4820:	856e                	mv	a0,s11
    4822:	85a6                	mv	a1,s1
    4824:	bdbfd0ef          	jal	23fe <__unorddf2>
    4828:	e559                	bnez	a0,48b6 <_printf_float+0x122>
    482a:	864a                	mv	a2,s2
    482c:	86ce                	mv	a3,s3
    482e:	856e                	mv	a0,s11
    4830:	85a6                	mv	a1,s1
    4832:	b33fd0ef          	jal	2364 <__ledf2>
    4836:	08a05063          	blez	a0,48b6 <_printf_float+0x122>
    483a:	4601                	li	a2,0
    483c:	4681                	li	a3,0
    483e:	856e                	mv	a0,s11
    4840:	85ea                	mv	a1,s10
    4842:	b23fd0ef          	jal	2364 <__ledf2>
    4846:	00055663          	bgez	a0,4852 <_printf_float+0xbe>
    484a:	02d00793          	li	a5,45
    484e:	04f401a3          	sb	a5,67(s0)
    4852:	04700793          	li	a5,71
    4856:	0967e563          	bltu	a5,s6,48e0 <_printf_float+0x14c>
    485a:	6929                	lui	s2,0xa
    485c:	d3490913          	add	s2,s2,-716 # 9d34 <s_wdgs+0x138>
    4860:	478d                	li	a5,3
    4862:	ffbbfb93          	and	s7,s7,-5
    4866:	c81c                	sw	a5,16(s0)
    4868:	01742023          	sw	s7,0(s0)
    486c:	4981                	li	s3,0
    486e:	4572                	lw	a0,28(sp)
    4870:	8756                	mv	a4,s5
    4872:	86d2                	mv	a3,s4
    4874:	1870                	add	a2,sp,60
    4876:	85a2                	mv	a1,s0
    4878:	26e9                	jal	4c42 <_printf_common>
    487a:	5bfd                	li	s7,-1
    487c:	17751663          	bne	a0,s7,49e8 <_printf_float+0x254>
    4880:	557d                	li	a0,-1
    4882:	50f6                	lw	ra,124(sp)
    4884:	5466                	lw	s0,120(sp)
    4886:	54d6                	lw	s1,116(sp)
    4888:	5946                	lw	s2,112(sp)
    488a:	59b6                	lw	s3,108(sp)
    488c:	5a26                	lw	s4,104(sp)
    488e:	5a96                	lw	s5,100(sp)
    4890:	5b06                	lw	s6,96(sp)
    4892:	4bf6                	lw	s7,92(sp)
    4894:	4c66                	lw	s8,88(sp)
    4896:	4cd6                	lw	s9,84(sp)
    4898:	4d46                	lw	s10,80(sp)
    489a:	4db6                	lw	s11,76(sp)
    489c:	6109                	add	sp,sp,128
    489e:	8082                	ret
    48a0:	079d                	add	a5,a5,7
    48a2:	9be1                	and	a5,a5,-8
    48a4:	00878713          	add	a4,a5,8
    48a8:	0007ad83          	lw	s11,0(a5)
    48ac:	0047ad03          	lw	s10,4(a5)
    48b0:	00e92023          	sw	a4,0(s2)
    48b4:	b7b9                	j	4802 <_printf_float+0x6e>
    48b6:	866e                	mv	a2,s11
    48b8:	86ea                	mv	a3,s10
    48ba:	856e                	mv	a0,s11
    48bc:	85ea                	mv	a1,s10
    48be:	b41fd0ef          	jal	23fe <__unorddf2>
    48c2:	c51d                	beqz	a0,48f0 <_printf_float+0x15c>
    48c4:	000d5663          	bgez	s10,48d0 <_printf_float+0x13c>
    48c8:	02d00793          	li	a5,45
    48cc:	04f401a3          	sb	a5,67(s0)
    48d0:	04700793          	li	a5,71
    48d4:	0167ea63          	bltu	a5,s6,48e8 <_printf_float+0x154>
    48d8:	6929                	lui	s2,0xa
    48da:	d3c90913          	add	s2,s2,-708 # 9d3c <s_wdgs+0x140>
    48de:	b749                	j	4860 <_printf_float+0xcc>
    48e0:	6929                	lui	s2,0xa
    48e2:	d3890913          	add	s2,s2,-712 # 9d38 <s_wdgs+0x13c>
    48e6:	bfad                	j	4860 <_printf_float+0xcc>
    48e8:	6929                	lui	s2,0xa
    48ea:	d4090913          	add	s2,s2,-704 # 9d40 <s_wdgs+0x144>
    48ee:	bf8d                	j	4860 <_printf_float+0xcc>
    48f0:	405c                	lw	a5,4(s0)
    48f2:	577d                	li	a4,-1
    48f4:	0dfb7993          	and	s3,s6,223
    48f8:	06e79f63          	bne	a5,a4,4976 <_printf_float+0x1e2>
    48fc:	4799                	li	a5,6
    48fe:	c05c                	sw	a5,4(s0)
    4900:	400be713          	or	a4,s7,1024
    4904:	c018                	sw	a4,0(s0)
    4906:	183c                	add	a5,sp,56
    4908:	c03e                	sw	a5,0(sp)
    490a:	c202                	sw	zero,4(sp)
    490c:	4054                	lw	a3,4(s0)
    490e:	4572                	lw	a0,28(sp)
    4910:	03310793          	add	a5,sp,51
    4914:	85ee                	mv	a1,s11
    4916:	88da                	mv	a7,s6
    4918:	03410813          	add	a6,sp,52
    491c:	866a                	mv	a2,s10
    491e:	31e5                	jal	4606 <__cvt>
    4920:	04700793          	li	a5,71
    4924:	55d2                	lw	a1,52(sp)
    4926:	892a                	mv	s2,a0
    4928:	04f99e63          	bne	s3,a5,4984 <_printf_float+0x1f0>
    492c:	57f5                	li	a5,-3
    492e:	00f5c563          	blt	a1,a5,4938 <_printf_float+0x1a4>
    4932:	405c                	lw	a5,4(s0)
    4934:	08b7d763          	bge	a5,a1,49c2 <_printf_float+0x22e>
    4938:	1b79                	add	s6,s6,-2
    493a:	0ffb7b13          	zext.b	s6,s6
    493e:	15fd                	add	a1,a1,-1
    4940:	865a                	mv	a2,s6
    4942:	05040513          	add	a0,s0,80
    4946:	da2e                	sw	a1,52(sp)
    4948:	3b45                	jal	46f8 <__exponent>
    494a:	5762                	lw	a4,56(sp)
    494c:	4685                	li	a3,1
    494e:	89aa                	mv	s3,a0
    4950:	00a707b3          	add	a5,a4,a0
    4954:	c81c                	sw	a5,16(s0)
    4956:	00e6c563          	blt	a3,a4,4960 <_printf_float+0x1cc>
    495a:	4018                	lw	a4,0(s0)
    495c:	8b05                	and	a4,a4,1
    495e:	c319                	beqz	a4,4964 <_printf_float+0x1d0>
    4960:	0785                	add	a5,a5,1
    4962:	c81c                	sw	a5,16(s0)
    4964:	03314783          	lbu	a5,51(sp)
    4968:	f00783e3          	beqz	a5,486e <_printf_float+0xda>
    496c:	02d00793          	li	a5,45
    4970:	04f401a3          	sb	a5,67(s0)
    4974:	bded                	j	486e <_printf_float+0xda>
    4976:	04700713          	li	a4,71
    497a:	f8e993e3          	bne	s3,a4,4900 <_printf_float+0x16c>
    497e:	f3c9                	bnez	a5,4900 <_printf_float+0x16c>
    4980:	4785                	li	a5,1
    4982:	bfb5                	j	48fe <_printf_float+0x16a>
    4984:	06500793          	li	a5,101
    4988:	fb67fbe3          	bgeu	a5,s6,493e <_printf_float+0x1aa>
    498c:	06600793          	li	a5,102
    4990:	02fb1b63          	bne	s6,a5,49c6 <_printf_float+0x232>
    4994:	405c                	lw	a5,4(s0)
    4996:	00b05b63          	blez	a1,49ac <_printf_float+0x218>
    499a:	c80c                	sw	a1,16(s0)
    499c:	e781                	bnez	a5,49a4 <_printf_float+0x210>
    499e:	4018                	lw	a4,0(s0)
    49a0:	8b05                	and	a4,a4,1
    49a2:	cf09                	beqz	a4,49bc <_printf_float+0x228>
    49a4:	0785                	add	a5,a5,1
    49a6:	97ae                	add	a5,a5,a1
    49a8:	c81c                	sw	a5,16(s0)
    49aa:	a809                	j	49bc <_printf_float+0x228>
    49ac:	e789                	bnez	a5,49b6 <_printf_float+0x222>
    49ae:	4018                	lw	a4,0(s0)
    49b0:	4685                	li	a3,1
    49b2:	8b05                	and	a4,a4,1
    49b4:	c319                	beqz	a4,49ba <_printf_float+0x226>
    49b6:	00278693          	add	a3,a5,2
    49ba:	c814                	sw	a3,16(s0)
    49bc:	cc2c                	sw	a1,88(s0)
    49be:	4981                	li	s3,0
    49c0:	b755                	j	4964 <_printf_float+0x1d0>
    49c2:	06700b13          	li	s6,103
    49c6:	57e2                	lw	a5,56(sp)
    49c8:	00f5c963          	blt	a1,a5,49da <_printf_float+0x246>
    49cc:	401c                	lw	a5,0(s0)
    49ce:	c80c                	sw	a1,16(s0)
    49d0:	8b85                	and	a5,a5,1
    49d2:	d7ed                	beqz	a5,49bc <_printf_float+0x228>
    49d4:	00158793          	add	a5,a1,1
    49d8:	bfc1                	j	49a8 <_printf_float+0x214>
    49da:	4705                	li	a4,1
    49dc:	00b04463          	bgtz	a1,49e4 <_printf_float+0x250>
    49e0:	4709                	li	a4,2
    49e2:	8f0d                	sub	a4,a4,a1
    49e4:	97ba                	add	a5,a5,a4
    49e6:	b7c9                	j	49a8 <_printf_float+0x214>
    49e8:	401c                	lw	a5,0(s0)
    49ea:	4007f713          	and	a4,a5,1024
    49ee:	e315                	bnez	a4,4a12 <_printf_float+0x27e>
    49f0:	4814                	lw	a3,16(s0)
    49f2:	4572                	lw	a0,28(sp)
    49f4:	864a                	mv	a2,s2
    49f6:	85d2                	mv	a1,s4
    49f8:	9a82                	jalr	s5
    49fa:	e97503e3          	beq	a0,s7,4880 <_printf_float+0xec>
    49fe:	401c                	lw	a5,0(s0)
    4a00:	8b89                	and	a5,a5,2
    4a02:	22079b63          	bnez	a5,4c38 <_printf_float+0x4a4>
    4a06:	57f2                	lw	a5,60(sp)
    4a08:	4448                	lw	a0,12(s0)
    4a0a:	e6f55ce3          	bge	a0,a5,4882 <_printf_float+0xee>
    4a0e:	853e                	mv	a0,a5
    4a10:	bd8d                	j	4882 <_printf_float+0xee>
    4a12:	06500713          	li	a4,101
    4a16:	19677a63          	bgeu	a4,s6,4baa <_printf_float+0x416>
    4a1a:	4428                	lw	a0,72(s0)
    4a1c:	446c                	lw	a1,76(s0)
    4a1e:	4601                	li	a2,0
    4a20:	4681                	li	a3,0
    4a22:	83ffd0ef          	jal	2260 <__eqdf2>
    4a26:	e929                	bnez	a0,4a78 <_printf_float+0x2e4>
    4a28:	4572                	lw	a0,28(sp)
    4a2a:	6629                	lui	a2,0xa
    4a2c:	4685                	li	a3,1
    4a2e:	d4460613          	add	a2,a2,-700 # 9d44 <s_wdgs+0x148>
    4a32:	85d2                	mv	a1,s4
    4a34:	9a82                	jalr	s5
    4a36:	e57505e3          	beq	a0,s7,4880 <_printf_float+0xec>
    4a3a:	5962                	lw	s2,56(sp)
    4a3c:	57d2                	lw	a5,52(sp)
    4a3e:	0127c563          	blt	a5,s2,4a48 <_printf_float+0x2b4>
    4a42:	401c                	lw	a5,0(s0)
    4a44:	8b85                	and	a5,a5,1
    4a46:	dfc5                	beqz	a5,49fe <_printf_float+0x26a>
    4a48:	4572                	lw	a0,28(sp)
    4a4a:	86e2                	mv	a3,s8
    4a4c:	8666                	mv	a2,s9
    4a4e:	85d2                	mv	a1,s4
    4a50:	9a82                	jalr	s5
    4a52:	57fd                	li	a5,-1
    4a54:	e2f506e3          	beq	a0,a5,4880 <_printf_float+0xec>
    4a58:	4981                	li	s3,0
    4a5a:	197d                	add	s2,s2,-1
    4a5c:	01a40b13          	add	s6,s0,26
    4a60:	5bfd                	li	s7,-1
    4a62:	f929dee3          	bge	s3,s2,49fe <_printf_float+0x26a>
    4a66:	4572                	lw	a0,28(sp)
    4a68:	4685                	li	a3,1
    4a6a:	865a                	mv	a2,s6
    4a6c:	85d2                	mv	a1,s4
    4a6e:	9a82                	jalr	s5
    4a70:	e17508e3          	beq	a0,s7,4880 <_printf_float+0xec>
    4a74:	0985                	add	s3,s3,1
    4a76:	b7f5                	j	4a62 <_printf_float+0x2ce>
    4a78:	57d2                	lw	a5,52(sp)
    4a7a:	06f04663          	bgtz	a5,4ae6 <_printf_float+0x352>
    4a7e:	4572                	lw	a0,28(sp)
    4a80:	6629                	lui	a2,0xa
    4a82:	4685                	li	a3,1
    4a84:	d4460613          	add	a2,a2,-700 # 9d44 <s_wdgs+0x148>
    4a88:	85d2                	mv	a1,s4
    4a8a:	9a82                	jalr	s5
    4a8c:	df750ae3          	beq	a0,s7,4880 <_printf_float+0xec>
    4a90:	5b62                	lw	s6,56(sp)
    4a92:	57d2                	lw	a5,52(sp)
    4a94:	00fb67b3          	or	a5,s6,a5
    4a98:	e781                	bnez	a5,4aa0 <_printf_float+0x30c>
    4a9a:	401c                	lw	a5,0(s0)
    4a9c:	8b85                	and	a5,a5,1
    4a9e:	d3a5                	beqz	a5,49fe <_printf_float+0x26a>
    4aa0:	4572                	lw	a0,28(sp)
    4aa2:	86e2                	mv	a3,s8
    4aa4:	8666                	mv	a2,s9
    4aa6:	85d2                	mv	a1,s4
    4aa8:	9a82                	jalr	s5
    4aaa:	57fd                	li	a5,-1
    4aac:	dcf50ae3          	beq	a0,a5,4880 <_printf_float+0xec>
    4ab0:	4981                	li	s3,0
    4ab2:	01a40b93          	add	s7,s0,26
    4ab6:	5c7d                	li	s8,-1
    4ab8:	57d2                	lw	a5,52(sp)
    4aba:	40f007b3          	neg	a5,a5
    4abe:	00f9cb63          	blt	s3,a5,4ad4 <_printf_float+0x340>
    4ac2:	86da                	mv	a3,s6
    4ac4:	864a                	mv	a2,s2
    4ac6:	4572                	lw	a0,28(sp)
    4ac8:	85d2                	mv	a1,s4
    4aca:	9a82                	jalr	s5
    4acc:	57fd                	li	a5,-1
    4ace:	f2f518e3          	bne	a0,a5,49fe <_printf_float+0x26a>
    4ad2:	b37d                	j	4880 <_printf_float+0xec>
    4ad4:	4572                	lw	a0,28(sp)
    4ad6:	4685                	li	a3,1
    4ad8:	865e                	mv	a2,s7
    4ada:	85d2                	mv	a1,s4
    4adc:	9a82                	jalr	s5
    4ade:	db8501e3          	beq	a0,s8,4880 <_printf_float+0xec>
    4ae2:	0985                	add	s3,s3,1
    4ae4:	bfd1                	j	4ab8 <_printf_float+0x324>
    4ae6:	5b62                	lw	s6,56(sp)
    4ae8:	05842983          	lw	s3,88(s0)
    4aec:	013b5363          	bge	s6,s3,4af2 <_printf_float+0x35e>
    4af0:	89da                	mv	s3,s6
    4af2:	07304763          	bgtz	s3,4b60 <_printf_float+0x3cc>
    4af6:	4d81                	li	s11,0
    4af8:	01a40d13          	add	s10,s0,26
    4afc:	54fd                	li	s1,-1
    4afe:	05842b83          	lw	s7,88(s0)
    4b02:	87ce                	mv	a5,s3
    4b04:	0009d363          	bgez	s3,4b0a <_printf_float+0x376>
    4b08:	4781                	li	a5,0
    4b0a:	40fb87b3          	sub	a5,s7,a5
    4b0e:	06fdc263          	blt	s11,a5,4b72 <_printf_float+0x3de>
    4b12:	57d2                	lw	a5,52(sp)
    4b14:	0767c863          	blt	a5,s6,4b84 <_printf_float+0x3f0>
    4b18:	401c                	lw	a5,0(s0)
    4b1a:	8b85                	and	a5,a5,1
    4b1c:	e7a5                	bnez	a5,4b84 <_printf_float+0x3f0>
    4b1e:	59d2                	lw	s3,52(sp)
    4b20:	417b07b3          	sub	a5,s6,s7
    4b24:	413b09b3          	sub	s3,s6,s3
    4b28:	0137d363          	bge	a5,s3,4b2e <_printf_float+0x39a>
    4b2c:	89be                	mv	s3,a5
    4b2e:	07304463          	bgtz	s3,4b96 <_printf_float+0x402>
    4b32:	4901                	li	s2,0
    4b34:	01a40b93          	add	s7,s0,26
    4b38:	5c7d                	li	s8,-1
    4b3a:	57d2                	lw	a5,52(sp)
    4b3c:	874e                	mv	a4,s3
    4b3e:	40fb07b3          	sub	a5,s6,a5
    4b42:	0009d363          	bgez	s3,4b48 <_printf_float+0x3b4>
    4b46:	4701                	li	a4,0
    4b48:	8f99                	sub	a5,a5,a4
    4b4a:	eaf95ae3          	bge	s2,a5,49fe <_printf_float+0x26a>
    4b4e:	4572                	lw	a0,28(sp)
    4b50:	4685                	li	a3,1
    4b52:	865e                	mv	a2,s7
    4b54:	85d2                	mv	a1,s4
    4b56:	9a82                	jalr	s5
    4b58:	d38504e3          	beq	a0,s8,4880 <_printf_float+0xec>
    4b5c:	0905                	add	s2,s2,1
    4b5e:	bff1                	j	4b3a <_printf_float+0x3a6>
    4b60:	4572                	lw	a0,28(sp)
    4b62:	86ce                	mv	a3,s3
    4b64:	864a                	mv	a2,s2
    4b66:	85d2                	mv	a1,s4
    4b68:	9a82                	jalr	s5
    4b6a:	57fd                	li	a5,-1
    4b6c:	f8f515e3          	bne	a0,a5,4af6 <_printf_float+0x362>
    4b70:	bb01                	j	4880 <_printf_float+0xec>
    4b72:	4572                	lw	a0,28(sp)
    4b74:	4685                	li	a3,1
    4b76:	866a                	mv	a2,s10
    4b78:	85d2                	mv	a1,s4
    4b7a:	9a82                	jalr	s5
    4b7c:	d09502e3          	beq	a0,s1,4880 <_printf_float+0xec>
    4b80:	0d85                	add	s11,s11,1
    4b82:	bfb5                	j	4afe <_printf_float+0x36a>
    4b84:	4572                	lw	a0,28(sp)
    4b86:	86e2                	mv	a3,s8
    4b88:	8666                	mv	a2,s9
    4b8a:	85d2                	mv	a1,s4
    4b8c:	9a82                	jalr	s5
    4b8e:	57fd                	li	a5,-1
    4b90:	f8f517e3          	bne	a0,a5,4b1e <_printf_float+0x38a>
    4b94:	b1f5                	j	4880 <_printf_float+0xec>
    4b96:	4572                	lw	a0,28(sp)
    4b98:	86ce                	mv	a3,s3
    4b9a:	01790633          	add	a2,s2,s7
    4b9e:	85d2                	mv	a1,s4
    4ba0:	9a82                	jalr	s5
    4ba2:	57fd                	li	a5,-1
    4ba4:	f8f517e3          	bne	a0,a5,4b32 <_printf_float+0x39e>
    4ba8:	b9e1                	j	4880 <_printf_float+0xec>
    4baa:	5b62                	lw	s6,56(sp)
    4bac:	4705                	li	a4,1
    4bae:	4685                	li	a3,1
    4bb0:	864a                	mv	a2,s2
    4bb2:	01674463          	blt	a4,s6,4bba <_printf_float+0x426>
    4bb6:	8b85                	and	a5,a5,1
    4bb8:	cb8d                	beqz	a5,4bea <_printf_float+0x456>
    4bba:	4572                	lw	a0,28(sp)
    4bbc:	85d2                	mv	a1,s4
    4bbe:	5bfd                	li	s7,-1
    4bc0:	9a82                	jalr	s5
    4bc2:	cb750fe3          	beq	a0,s7,4880 <_printf_float+0xec>
    4bc6:	4572                	lw	a0,28(sp)
    4bc8:	86e2                	mv	a3,s8
    4bca:	8666                	mv	a2,s9
    4bcc:	85d2                	mv	a1,s4
    4bce:	9a82                	jalr	s5
    4bd0:	cb7508e3          	beq	a0,s7,4880 <_printf_float+0xec>
    4bd4:	4428                	lw	a0,72(s0)
    4bd6:	446c                	lw	a1,76(s0)
    4bd8:	4601                	li	a2,0
    4bda:	4681                	li	a3,0
    4bdc:	1b7d                	add	s6,s6,-1
    4bde:	e82fd0ef          	jal	2260 <__eqdf2>
    4be2:	c905                	beqz	a0,4c12 <_printf_float+0x47e>
    4be4:	86da                	mv	a3,s6
    4be6:	00190613          	add	a2,s2,1
    4bea:	4572                	lw	a0,28(sp)
    4bec:	85d2                	mv	a1,s4
    4bee:	9a82                	jalr	s5
    4bf0:	01751d63          	bne	a0,s7,4c0a <_printf_float+0x476>
    4bf4:	b171                	j	4880 <_printf_float+0xec>
    4bf6:	4572                	lw	a0,28(sp)
    4bf8:	4685                	li	a3,1
    4bfa:	865e                	mv	a2,s7
    4bfc:	85d2                	mv	a1,s4
    4bfe:	9a82                	jalr	s5
    4c00:	c98500e3          	beq	a0,s8,4880 <_printf_float+0xec>
    4c04:	0905                	add	s2,s2,1
    4c06:	ff6948e3          	blt	s2,s6,4bf6 <_printf_float+0x462>
    4c0a:	86ce                	mv	a3,s3
    4c0c:	05040613          	add	a2,s0,80
    4c10:	bd5d                	j	4ac6 <_printf_float+0x332>
    4c12:	4901                	li	s2,0
    4c14:	01a40b93          	add	s7,s0,26
    4c18:	5c7d                	li	s8,-1
    4c1a:	b7f5                	j	4c06 <_printf_float+0x472>
    4c1c:	4572                	lw	a0,28(sp)
    4c1e:	4685                	li	a3,1
    4c20:	864e                	mv	a2,s3
    4c22:	85d2                	mv	a1,s4
    4c24:	9a82                	jalr	s5
    4c26:	c5650de3          	beq	a0,s6,4880 <_printf_float+0xec>
    4c2a:	0905                	add	s2,s2,1
    4c2c:	445c                	lw	a5,12(s0)
    4c2e:	5772                	lw	a4,60(sp)
    4c30:	8f99                	sub	a5,a5,a4
    4c32:	fef945e3          	blt	s2,a5,4c1c <_printf_float+0x488>
    4c36:	bbc1                	j	4a06 <_printf_float+0x272>
    4c38:	4901                	li	s2,0
    4c3a:	01940993          	add	s3,s0,25
    4c3e:	5b7d                	li	s6,-1
    4c40:	b7f5                	j	4c2c <_printf_float+0x498>

00004c42 <_printf_common>:
    4c42:	7179                	add	sp,sp,-48
    4c44:	ca56                	sw	s5,20(sp)
    4c46:	499c                	lw	a5,16(a1)
    4c48:	8aba                	mv	s5,a4
    4c4a:	4598                	lw	a4,8(a1)
    4c4c:	d422                	sw	s0,40(sp)
    4c4e:	d04a                	sw	s2,32(sp)
    4c50:	ce4e                	sw	s3,28(sp)
    4c52:	cc52                	sw	s4,24(sp)
    4c54:	d606                	sw	ra,44(sp)
    4c56:	d226                	sw	s1,36(sp)
    4c58:	c85a                	sw	s6,16(sp)
    4c5a:	c65e                	sw	s7,12(sp)
    4c5c:	89aa                	mv	s3,a0
    4c5e:	842e                	mv	s0,a1
    4c60:	8932                	mv	s2,a2
    4c62:	8a36                	mv	s4,a3
    4c64:	00e7d363          	bge	a5,a4,4c6a <_printf_common+0x28>
    4c68:	87ba                	mv	a5,a4
    4c6a:	00f92023          	sw	a5,0(s2)
    4c6e:	04344703          	lbu	a4,67(s0)
    4c72:	c701                	beqz	a4,4c7a <_printf_common+0x38>
    4c74:	0785                	add	a5,a5,1
    4c76:	00f92023          	sw	a5,0(s2)
    4c7a:	401c                	lw	a5,0(s0)
    4c7c:	0207f793          	and	a5,a5,32
    4c80:	c791                	beqz	a5,4c8c <_printf_common+0x4a>
    4c82:	00092783          	lw	a5,0(s2)
    4c86:	0789                	add	a5,a5,2
    4c88:	00f92023          	sw	a5,0(s2)
    4c8c:	4004                	lw	s1,0(s0)
    4c8e:	8899                	and	s1,s1,6
    4c90:	e891                	bnez	s1,4ca4 <_printf_common+0x62>
    4c92:	01940b13          	add	s6,s0,25
    4c96:	5bfd                	li	s7,-1
    4c98:	445c                	lw	a5,12(s0)
    4c9a:	00092703          	lw	a4,0(s2)
    4c9e:	8f99                	sub	a5,a5,a4
    4ca0:	04f4cc63          	blt	s1,a5,4cf8 <_printf_common+0xb6>
    4ca4:	04344783          	lbu	a5,67(s0)
    4ca8:	00f036b3          	snez	a3,a5
    4cac:	401c                	lw	a5,0(s0)
    4cae:	0207f793          	and	a5,a5,32
    4cb2:	eba5                	bnez	a5,4d22 <_printf_common+0xe0>
    4cb4:	04340613          	add	a2,s0,67
    4cb8:	85d2                	mv	a1,s4
    4cba:	854e                	mv	a0,s3
    4cbc:	9a82                	jalr	s5
    4cbe:	57fd                	li	a5,-1
    4cc0:	04f50363          	beq	a0,a5,4d06 <_printf_common+0xc4>
    4cc4:	401c                	lw	a5,0(s0)
    4cc6:	4711                	li	a4,4
    4cc8:	4481                	li	s1,0
    4cca:	8b99                	and	a5,a5,6
    4ccc:	00e79963          	bne	a5,a4,4cde <_printf_common+0x9c>
    4cd0:	4444                	lw	s1,12(s0)
    4cd2:	00092783          	lw	a5,0(s2)
    4cd6:	8c9d                	sub	s1,s1,a5
    4cd8:	0004d363          	bgez	s1,4cde <_printf_common+0x9c>
    4cdc:	4481                	li	s1,0
    4cde:	441c                	lw	a5,8(s0)
    4ce0:	4818                	lw	a4,16(s0)
    4ce2:	00f75463          	bge	a4,a5,4cea <_printf_common+0xa8>
    4ce6:	8f99                	sub	a5,a5,a4
    4ce8:	94be                	add	s1,s1,a5
    4cea:	4901                	li	s2,0
    4cec:	0469                	add	s0,s0,26
    4cee:	5b7d                	li	s6,-1
    4cf0:	05249863          	bne	s1,s2,4d40 <_printf_common+0xfe>
    4cf4:	4501                	li	a0,0
    4cf6:	a809                	j	4d08 <_printf_common+0xc6>
    4cf8:	4685                	li	a3,1
    4cfa:	865a                	mv	a2,s6
    4cfc:	85d2                	mv	a1,s4
    4cfe:	854e                	mv	a0,s3
    4d00:	9a82                	jalr	s5
    4d02:	01751e63          	bne	a0,s7,4d1e <_printf_common+0xdc>
    4d06:	557d                	li	a0,-1
    4d08:	50b2                	lw	ra,44(sp)
    4d0a:	5422                	lw	s0,40(sp)
    4d0c:	5492                	lw	s1,36(sp)
    4d0e:	5902                	lw	s2,32(sp)
    4d10:	49f2                	lw	s3,28(sp)
    4d12:	4a62                	lw	s4,24(sp)
    4d14:	4ad2                	lw	s5,20(sp)
    4d16:	4b42                	lw	s6,16(sp)
    4d18:	4bb2                	lw	s7,12(sp)
    4d1a:	6145                	add	sp,sp,48
    4d1c:	8082                	ret
    4d1e:	0485                	add	s1,s1,1
    4d20:	bfa5                	j	4c98 <_printf_common+0x56>
    4d22:	00d40733          	add	a4,s0,a3
    4d26:	03000613          	li	a2,48
    4d2a:	04c701a3          	sb	a2,67(a4)
    4d2e:	04544703          	lbu	a4,69(s0)
    4d32:	00168793          	add	a5,a3,1
    4d36:	97a2                	add	a5,a5,s0
    4d38:	0689                	add	a3,a3,2
    4d3a:	04e781a3          	sb	a4,67(a5)
    4d3e:	bf9d                	j	4cb4 <_printf_common+0x72>
    4d40:	4685                	li	a3,1
    4d42:	8622                	mv	a2,s0
    4d44:	85d2                	mv	a1,s4
    4d46:	854e                	mv	a0,s3
    4d48:	9a82                	jalr	s5
    4d4a:	fb650ee3          	beq	a0,s6,4d06 <_printf_common+0xc4>
    4d4e:	0905                	add	s2,s2,1
    4d50:	b745                	j	4cf0 <_printf_common+0xae>

00004d52 <_printf_i>:
    4d52:	7179                	add	sp,sp,-48
    4d54:	d422                	sw	s0,40(sp)
    4d56:	d04a                	sw	s2,32(sp)
    4d58:	ce4e                	sw	s3,28(sp)
    4d5a:	cc52                	sw	s4,24(sp)
    4d5c:	d606                	sw	ra,44(sp)
    4d5e:	d226                	sw	s1,36(sp)
    4d60:	ca56                	sw	s5,20(sp)
    4d62:	c85a                	sw	s6,16(sp)
    4d64:	8a36                	mv	s4,a3
    4d66:	0185c683          	lbu	a3,24(a1)
    4d6a:	07800793          	li	a5,120
    4d6e:	892a                	mv	s2,a0
    4d70:	842e                	mv	s0,a1
    4d72:	89b2                	mv	s3,a2
    4d74:	00d7ee63          	bltu	a5,a3,4d90 <_printf_i+0x3e>
    4d78:	06200793          	li	a5,98
    4d7c:	04358613          	add	a2,a1,67
    4d80:	00d7ed63          	bltu	a5,a3,4d9a <_printf_i+0x48>
    4d84:	1a068763          	beqz	a3,4f32 <_printf_i+0x1e0>
    4d88:	05800793          	li	a5,88
    4d8c:	16f68463          	beq	a3,a5,4ef4 <_printf_i+0x1a2>
    4d90:	04240493          	add	s1,s0,66
    4d94:	04d40123          	sb	a3,66(s0)
    4d98:	a805                	j	4dc8 <_printf_i+0x76>
    4d9a:	f9d68793          	add	a5,a3,-99
    4d9e:	0ff7f793          	zext.b	a5,a5
    4da2:	45d5                	li	a1,21
    4da4:	fef5e6e3          	bltu	a1,a5,4d90 <_printf_i+0x3e>
    4da8:	65a9                	lui	a1,0xa
    4daa:	078a                	sll	a5,a5,0x2
    4dac:	ed458593          	add	a1,a1,-300 # 9ed4 <s_wdgs+0x2d8>
    4db0:	97ae                	add	a5,a5,a1
    4db2:	439c                	lw	a5,0(a5)
    4db4:	8782                	jr	a5
    4db6:	431c                	lw	a5,0(a4)
    4db8:	04240493          	add	s1,s0,66
    4dbc:	00478693          	add	a3,a5,4
    4dc0:	439c                	lw	a5,0(a5)
    4dc2:	c314                	sw	a3,0(a4)
    4dc4:	04f40123          	sb	a5,66(s0)
    4dc8:	4785                	li	a5,1
    4dca:	a271                	j	4f56 <_printf_i+0x204>
    4dcc:	401c                	lw	a5,0(s0)
    4dce:	4308                	lw	a0,0(a4)
    4dd0:	0807f693          	and	a3,a5,128
    4dd4:	00450593          	add	a1,a0,4
    4dd8:	c285                	beqz	a3,4df8 <_printf_i+0xa6>
    4dda:	411c                	lw	a5,0(a0)
    4ddc:	c30c                	sw	a1,0(a4)
    4dde:	6829                	lui	a6,0xa
    4de0:	0007d863          	bgez	a5,4df0 <_printf_i+0x9e>
    4de4:	02d00713          	li	a4,45
    4de8:	40f007b3          	neg	a5,a5
    4dec:	04e401a3          	sb	a4,67(s0)
    4df0:	d4880813          	add	a6,a6,-696 # 9d48 <s_wdgs+0x14c>
    4df4:	4729                	li	a4,10
    4df6:	a089                	j	4e38 <_printf_i+0xe6>
    4df8:	0407f693          	and	a3,a5,64
    4dfc:	411c                	lw	a5,0(a0)
    4dfe:	c30c                	sw	a1,0(a4)
    4e00:	def9                	beqz	a3,4dde <_printf_i+0x8c>
    4e02:	07c2                	sll	a5,a5,0x10
    4e04:	87c1                	sra	a5,a5,0x10
    4e06:	bfe1                	j	4dde <_printf_i+0x8c>
    4e08:	4008                	lw	a0,0(s0)
    4e0a:	430c                	lw	a1,0(a4)
    4e0c:	08057813          	and	a6,a0,128
    4e10:	419c                	lw	a5,0(a1)
    4e12:	0591                	add	a1,a1,4
    4e14:	00081763          	bnez	a6,4e22 <_printf_i+0xd0>
    4e18:	04057513          	and	a0,a0,64
    4e1c:	c119                	beqz	a0,4e22 <_printf_i+0xd0>
    4e1e:	07c2                	sll	a5,a5,0x10
    4e20:	83c1                	srl	a5,a5,0x10
    4e22:	c30c                	sw	a1,0(a4)
    4e24:	6829                	lui	a6,0xa
    4e26:	06f00713          	li	a4,111
    4e2a:	d4880813          	add	a6,a6,-696 # 9d48 <s_wdgs+0x14c>
    4e2e:	0ce69c63          	bne	a3,a4,4f06 <_printf_i+0x1b4>
    4e32:	4721                	li	a4,8
    4e34:	040401a3          	sb	zero,67(s0)
    4e38:	4054                	lw	a3,4(s0)
    4e3a:	c414                	sw	a3,8(s0)
    4e3c:	0006c863          	bltz	a3,4e4c <_printf_i+0xfa>
    4e40:	400c                	lw	a1,0(s0)
    4e42:	8edd                	or	a3,a3,a5
    4e44:	84b2                	mv	s1,a2
    4e46:	99ed                	and	a1,a1,-5
    4e48:	c00c                	sw	a1,0(s0)
    4e4a:	ce99                	beqz	a3,4e68 <_printf_i+0x116>
    4e4c:	84b2                	mv	s1,a2
    4e4e:	02e7f6b3          	remu	a3,a5,a4
    4e52:	14fd                	add	s1,s1,-1
    4e54:	96c2                	add	a3,a3,a6
    4e56:	0006c683          	lbu	a3,0(a3)
    4e5a:	00d48023          	sb	a3,0(s1)
    4e5e:	86be                	mv	a3,a5
    4e60:	02e7d7b3          	divu	a5,a5,a4
    4e64:	fee6f5e3          	bgeu	a3,a4,4e4e <_printf_i+0xfc>
    4e68:	47a1                	li	a5,8
    4e6a:	00f71e63          	bne	a4,a5,4e86 <_printf_i+0x134>
    4e6e:	401c                	lw	a5,0(s0)
    4e70:	8b85                	and	a5,a5,1
    4e72:	cb91                	beqz	a5,4e86 <_printf_i+0x134>
    4e74:	4058                	lw	a4,4(s0)
    4e76:	481c                	lw	a5,16(s0)
    4e78:	00e7c763          	blt	a5,a4,4e86 <_printf_i+0x134>
    4e7c:	03000793          	li	a5,48
    4e80:	fef48fa3          	sb	a5,-1(s1)
    4e84:	14fd                	add	s1,s1,-1
    4e86:	8e05                	sub	a2,a2,s1
    4e88:	c810                	sw	a2,16(s0)
    4e8a:	8752                	mv	a4,s4
    4e8c:	86ce                	mv	a3,s3
    4e8e:	0070                	add	a2,sp,12
    4e90:	85a2                	mv	a1,s0
    4e92:	854a                	mv	a0,s2
    4e94:	337d                	jal	4c42 <_printf_common>
    4e96:	5afd                	li	s5,-1
    4e98:	0d551363          	bne	a0,s5,4f5e <_printf_i+0x20c>
    4e9c:	557d                	li	a0,-1
    4e9e:	50b2                	lw	ra,44(sp)
    4ea0:	5422                	lw	s0,40(sp)
    4ea2:	5492                	lw	s1,36(sp)
    4ea4:	5902                	lw	s2,32(sp)
    4ea6:	49f2                	lw	s3,28(sp)
    4ea8:	4a62                	lw	s4,24(sp)
    4eaa:	4ad2                	lw	s5,20(sp)
    4eac:	4b42                	lw	s6,16(sp)
    4eae:	6145                	add	sp,sp,48
    4eb0:	8082                	ret
    4eb2:	401c                	lw	a5,0(s0)
    4eb4:	0207e793          	or	a5,a5,32
    4eb8:	c01c                	sw	a5,0(s0)
    4eba:	6829                	lui	a6,0xa
    4ebc:	07800693          	li	a3,120
    4ec0:	d5c80813          	add	a6,a6,-676 # 9d5c <s_wdgs+0x160>
    4ec4:	04d402a3          	sb	a3,69(s0)
    4ec8:	4014                	lw	a3,0(s0)
    4eca:	430c                	lw	a1,0(a4)
    4ecc:	0806f513          	and	a0,a3,128
    4ed0:	419c                	lw	a5,0(a1)
    4ed2:	0591                	add	a1,a1,4
    4ed4:	e511                	bnez	a0,4ee0 <_printf_i+0x18e>
    4ed6:	0406f513          	and	a0,a3,64
    4eda:	c119                	beqz	a0,4ee0 <_printf_i+0x18e>
    4edc:	07c2                	sll	a5,a5,0x10
    4ede:	83c1                	srl	a5,a5,0x10
    4ee0:	c30c                	sw	a1,0(a4)
    4ee2:	0016f713          	and	a4,a3,1
    4ee6:	c701                	beqz	a4,4eee <_printf_i+0x19c>
    4ee8:	0206e693          	or	a3,a3,32
    4eec:	c014                	sw	a3,0(s0)
    4eee:	c799                	beqz	a5,4efc <_printf_i+0x1aa>
    4ef0:	4741                	li	a4,16
    4ef2:	b789                	j	4e34 <_printf_i+0xe2>
    4ef4:	6829                	lui	a6,0xa
    4ef6:	d4880813          	add	a6,a6,-696 # 9d48 <s_wdgs+0x14c>
    4efa:	b7e9                	j	4ec4 <_printf_i+0x172>
    4efc:	4018                	lw	a4,0(s0)
    4efe:	fdf77713          	and	a4,a4,-33
    4f02:	c018                	sw	a4,0(s0)
    4f04:	b7f5                	j	4ef0 <_printf_i+0x19e>
    4f06:	4729                	li	a4,10
    4f08:	b735                	j	4e34 <_printf_i+0xe2>
    4f0a:	4014                	lw	a3,0(s0)
    4f0c:	431c                	lw	a5,0(a4)
    4f0e:	484c                	lw	a1,20(s0)
    4f10:	0806f813          	and	a6,a3,128
    4f14:	00478513          	add	a0,a5,4
    4f18:	00080663          	beqz	a6,4f24 <_printf_i+0x1d2>
    4f1c:	c308                	sw	a0,0(a4)
    4f1e:	439c                	lw	a5,0(a5)
    4f20:	c38c                	sw	a1,0(a5)
    4f22:	a801                	j	4f32 <_printf_i+0x1e0>
    4f24:	c308                	sw	a0,0(a4)
    4f26:	0406f693          	and	a3,a3,64
    4f2a:	439c                	lw	a5,0(a5)
    4f2c:	daf5                	beqz	a3,4f20 <_printf_i+0x1ce>
    4f2e:	00b79023          	sh	a1,0(a5)
    4f32:	00042823          	sw	zero,16(s0)
    4f36:	84b2                	mv	s1,a2
    4f38:	bf89                	j	4e8a <_printf_i+0x138>
    4f3a:	431c                	lw	a5,0(a4)
    4f3c:	4050                	lw	a2,4(s0)
    4f3e:	4581                	li	a1,0
    4f40:	00478693          	add	a3,a5,4
    4f44:	c314                	sw	a3,0(a4)
    4f46:	4384                	lw	s1,0(a5)
    4f48:	8526                	mv	a0,s1
    4f4a:	198030ef          	jal	80e2 <memchr>
    4f4e:	c119                	beqz	a0,4f54 <_printf_i+0x202>
    4f50:	8d05                	sub	a0,a0,s1
    4f52:	c048                	sw	a0,4(s0)
    4f54:	405c                	lw	a5,4(s0)
    4f56:	c81c                	sw	a5,16(s0)
    4f58:	040401a3          	sb	zero,67(s0)
    4f5c:	b73d                	j	4e8a <_printf_i+0x138>
    4f5e:	4814                	lw	a3,16(s0)
    4f60:	8626                	mv	a2,s1
    4f62:	85ce                	mv	a1,s3
    4f64:	854a                	mv	a0,s2
    4f66:	9a02                	jalr	s4
    4f68:	f3550ae3          	beq	a0,s5,4e9c <_printf_i+0x14a>
    4f6c:	401c                	lw	a5,0(s0)
    4f6e:	8b89                	and	a5,a5,2
    4f70:	e78d                	bnez	a5,4f9a <_printf_i+0x248>
    4f72:	47b2                	lw	a5,12(sp)
    4f74:	4448                	lw	a0,12(s0)
    4f76:	f2f554e3          	bge	a0,a5,4e9e <_printf_i+0x14c>
    4f7a:	853e                	mv	a0,a5
    4f7c:	b70d                	j	4e9e <_printf_i+0x14c>
    4f7e:	4685                	li	a3,1
    4f80:	8656                	mv	a2,s5
    4f82:	85ce                	mv	a1,s3
    4f84:	854a                	mv	a0,s2
    4f86:	9a02                	jalr	s4
    4f88:	f1650ae3          	beq	a0,s6,4e9c <_printf_i+0x14a>
    4f8c:	0485                	add	s1,s1,1
    4f8e:	445c                	lw	a5,12(s0)
    4f90:	4732                	lw	a4,12(sp)
    4f92:	8f99                	sub	a5,a5,a4
    4f94:	fef4c5e3          	blt	s1,a5,4f7e <_printf_i+0x22c>
    4f98:	bfe9                	j	4f72 <_printf_i+0x220>
    4f9a:	4481                	li	s1,0
    4f9c:	01940a93          	add	s5,s0,25
    4fa0:	5b7d                	li	s6,-1
    4fa2:	b7f5                	j	4f8e <_printf_i+0x23c>

00004fa4 <__sfputc_r>:
    4fa4:	461c                	lw	a5,8(a2)
    4fa6:	17fd                	add	a5,a5,-1
    4fa8:	c61c                	sw	a5,8(a2)
    4faa:	0007da63          	bgez	a5,4fbe <__sfputc_r+0x1a>
    4fae:	4e18                	lw	a4,24(a2)
    4fb0:	00e7c563          	blt	a5,a4,4fba <__sfputc_r+0x16>
    4fb4:	47a9                	li	a5,10
    4fb6:	00f59463          	bne	a1,a5,4fbe <__sfputc_r+0x1a>
    4fba:	5ac0106f          	j	6566 <__swbuf_r>
    4fbe:	421c                	lw	a5,0(a2)
    4fc0:	852e                	mv	a0,a1
    4fc2:	00178713          	add	a4,a5,1
    4fc6:	c218                	sw	a4,0(a2)
    4fc8:	00b78023          	sb	a1,0(a5)
    4fcc:	8082                	ret

00004fce <__sfputs_r>:
    4fce:	1101                	add	sp,sp,-32
    4fd0:	cc22                	sw	s0,24(sp)
    4fd2:	ca26                	sw	s1,20(sp)
    4fd4:	c84a                	sw	s2,16(sp)
    4fd6:	c64e                	sw	s3,12(sp)
    4fd8:	c452                	sw	s4,8(sp)
    4fda:	ce06                	sw	ra,28(sp)
    4fdc:	892a                	mv	s2,a0
    4fde:	89ae                	mv	s3,a1
    4fe0:	8432                	mv	s0,a2
    4fe2:	00d604b3          	add	s1,a2,a3
    4fe6:	5a7d                	li	s4,-1
    4fe8:	00941463          	bne	s0,s1,4ff0 <__sfputs_r+0x22>
    4fec:	4501                	li	a0,0
    4fee:	a809                	j	5000 <__sfputs_r+0x32>
    4ff0:	00044583          	lbu	a1,0(s0)
    4ff4:	864e                	mv	a2,s3
    4ff6:	854a                	mv	a0,s2
    4ff8:	3775                	jal	4fa4 <__sfputc_r>
    4ffa:	0405                	add	s0,s0,1
    4ffc:	ff4516e3          	bne	a0,s4,4fe8 <__sfputs_r+0x1a>
    5000:	40f2                	lw	ra,28(sp)
    5002:	4462                	lw	s0,24(sp)
    5004:	44d2                	lw	s1,20(sp)
    5006:	4942                	lw	s2,16(sp)
    5008:	49b2                	lw	s3,12(sp)
    500a:	4a22                	lw	s4,8(sp)
    500c:	6105                	add	sp,sp,32
    500e:	8082                	ret

00005010 <_vfiprintf_r>:
    5010:	7171                	add	sp,sp,-176
    5012:	d522                	sw	s0,168(sp)
    5014:	d326                	sw	s1,164(sp)
    5016:	d14a                	sw	s2,160(sp)
    5018:	cf4e                	sw	s3,156(sp)
    501a:	d706                	sw	ra,172(sp)
    501c:	cd52                	sw	s4,152(sp)
    501e:	cb56                	sw	s5,148(sp)
    5020:	c95a                	sw	s6,144(sp)
    5022:	c75e                	sw	s7,140(sp)
    5024:	c562                	sw	s8,136(sp)
    5026:	c366                	sw	s9,132(sp)
    5028:	c16a                	sw	s10,128(sp)
    502a:	deee                	sw	s11,124(sp)
    502c:	89aa                	mv	s3,a0
    502e:	84ae                	mv	s1,a1
    5030:	8932                	mv	s2,a2
    5032:	8436                	mv	s0,a3
    5034:	c509                	beqz	a0,503e <_vfiprintf_r+0x2e>
    5036:	4d1c                	lw	a5,24(a0)
    5038:	e399                	bnez	a5,503e <_vfiprintf_r+0x2e>
    503a:	662020ef          	jal	769c <__sinit>
    503e:	67a9                	lui	a5,0xa
    5040:	14c78793          	add	a5,a5,332 # a14c <__sf_fake_stdin>
    5044:	0ef49263          	bne	s1,a5,5128 <_vfiprintf_r+0x118>
    5048:	0049a483          	lw	s1,4(s3)
    504c:	00c4d783          	lhu	a5,12(s1)
    5050:	8ba1                	and	a5,a5,8
    5052:	0e078b63          	beqz	a5,5148 <_vfiprintf_r+0x138>
    5056:	489c                	lw	a5,16(s1)
    5058:	0e078863          	beqz	a5,5148 <_vfiprintf_r+0x138>
    505c:	02000793          	li	a5,32
    5060:	02f104a3          	sb	a5,41(sp)
    5064:	6a91                	lui	s5,0x4
    5066:	03000793          	li	a5,48
    506a:	d202                	sw	zero,36(sp)
    506c:	02f10523          	sb	a5,42(sp)
    5070:	c622                	sw	s0,12(sp)
    5072:	02500c93          	li	s9,37
    5076:	6b29                	lui	s6,0xa
    5078:	6ba9                	lui	s7,0xa
    507a:	6d29                	lui	s10,0xa
    507c:	6c15                	lui	s8,0x5
    507e:	794a8a93          	add	s5,s5,1940 # 4794 <_printf_float>
    5082:	844a                	mv	s0,s2
    5084:	00044783          	lbu	a5,0(s0)
    5088:	c399                	beqz	a5,508e <_vfiprintf_r+0x7e>
    508a:	0f979563          	bne	a5,s9,5174 <_vfiprintf_r+0x164>
    508e:	41240db3          	sub	s11,s0,s2
    5092:	01240d63          	beq	s0,s2,50ac <_vfiprintf_r+0x9c>
    5096:	86ee                	mv	a3,s11
    5098:	864a                	mv	a2,s2
    509a:	85a6                	mv	a1,s1
    509c:	854e                	mv	a0,s3
    509e:	3f05                	jal	4fce <__sfputs_r>
    50a0:	57fd                	li	a5,-1
    50a2:	1ef50163          	beq	a0,a5,5284 <_vfiprintf_r+0x274>
    50a6:	5792                	lw	a5,36(sp)
    50a8:	97ee                	add	a5,a5,s11
    50aa:	d23e                	sw	a5,36(sp)
    50ac:	00044783          	lbu	a5,0(s0)
    50b0:	1c078a63          	beqz	a5,5284 <_vfiprintf_r+0x274>
    50b4:	57fd                	li	a5,-1
    50b6:	00140913          	add	s2,s0,1
    50ba:	c802                	sw	zero,16(sp)
    50bc:	ce02                	sw	zero,28(sp)
    50be:	ca3e                	sw	a5,20(sp)
    50c0:	cc02                	sw	zero,24(sp)
    50c2:	040109a3          	sb	zero,83(sp)
    50c6:	d482                	sw	zero,104(sp)
    50c8:	4d85                	li	s11,1
    50ca:	00094583          	lbu	a1,0(s2)
    50ce:	4615                	li	a2,5
    50d0:	d70b0513          	add	a0,s6,-656 # 9d70 <s_wdgs+0x174>
    50d4:	00e030ef          	jal	80e2 <memchr>
    50d8:	47c2                	lw	a5,16(sp)
    50da:	00190413          	add	s0,s2,1
    50de:	ed49                	bnez	a0,5178 <_vfiprintf_r+0x168>
    50e0:	0107f713          	and	a4,a5,16
    50e4:	c709                	beqz	a4,50ee <_vfiprintf_r+0xde>
    50e6:	02000713          	li	a4,32
    50ea:	04e109a3          	sb	a4,83(sp)
    50ee:	0087f713          	and	a4,a5,8
    50f2:	c709                	beqz	a4,50fc <_vfiprintf_r+0xec>
    50f4:	02b00713          	li	a4,43
    50f8:	04e109a3          	sb	a4,83(sp)
    50fc:	00094683          	lbu	a3,0(s2)
    5100:	02a00713          	li	a4,42
    5104:	08e68363          	beq	a3,a4,518a <_vfiprintf_r+0x17a>
    5108:	47f2                	lw	a5,28(sp)
    510a:	844a                	mv	s0,s2
    510c:	4681                	li	a3,0
    510e:	4625                	li	a2,9
    5110:	4529                	li	a0,10
    5112:	00044703          	lbu	a4,0(s0)
    5116:	00140593          	add	a1,s0,1
    511a:	fd070713          	add	a4,a4,-48
    511e:	0ae67c63          	bgeu	a2,a4,51d6 <_vfiprintf_r+0x1c6>
    5122:	cea5                	beqz	a3,519a <_vfiprintf_r+0x18a>
    5124:	ce3e                	sw	a5,28(sp)
    5126:	a895                	j	519a <_vfiprintf_r+0x18a>
    5128:	67a9                	lui	a5,0xa
    512a:	12c78793          	add	a5,a5,300 # a12c <__sf_fake_stdout>
    512e:	00f49563          	bne	s1,a5,5138 <_vfiprintf_r+0x128>
    5132:	0089a483          	lw	s1,8(s3)
    5136:	bf19                	j	504c <_vfiprintf_r+0x3c>
    5138:	67a9                	lui	a5,0xa
    513a:	10c78793          	add	a5,a5,268 # a10c <__sf_fake_stderr>
    513e:	f0f497e3          	bne	s1,a5,504c <_vfiprintf_r+0x3c>
    5142:	00c9a483          	lw	s1,12(s3)
    5146:	b719                	j	504c <_vfiprintf_r+0x3c>
    5148:	85a6                	mv	a1,s1
    514a:	854e                	mv	a0,s3
    514c:	4da010ef          	jal	6626 <__swsetup_r>
    5150:	f00506e3          	beqz	a0,505c <_vfiprintf_r+0x4c>
    5154:	557d                	li	a0,-1
    5156:	50ba                	lw	ra,172(sp)
    5158:	542a                	lw	s0,168(sp)
    515a:	549a                	lw	s1,164(sp)
    515c:	590a                	lw	s2,160(sp)
    515e:	49fa                	lw	s3,156(sp)
    5160:	4a6a                	lw	s4,152(sp)
    5162:	4ada                	lw	s5,148(sp)
    5164:	4b4a                	lw	s6,144(sp)
    5166:	4bba                	lw	s7,140(sp)
    5168:	4c2a                	lw	s8,136(sp)
    516a:	4c9a                	lw	s9,132(sp)
    516c:	4d0a                	lw	s10,128(sp)
    516e:	5df6                	lw	s11,124(sp)
    5170:	614d                	add	sp,sp,176
    5172:	8082                	ret
    5174:	0405                	add	s0,s0,1
    5176:	b739                	j	5084 <_vfiprintf_r+0x74>
    5178:	d70b0713          	add	a4,s6,-656
    517c:	8d19                	sub	a0,a0,a4
    517e:	00ad9533          	sll	a0,s11,a0
    5182:	8fc9                	or	a5,a5,a0
    5184:	c83e                	sw	a5,16(sp)
    5186:	8922                	mv	s2,s0
    5188:	b789                	j	50ca <_vfiprintf_r+0xba>
    518a:	4732                	lw	a4,12(sp)
    518c:	00470693          	add	a3,a4,4
    5190:	4318                	lw	a4,0(a4)
    5192:	c636                	sw	a3,12(sp)
    5194:	02074a63          	bltz	a4,51c8 <_vfiprintf_r+0x1b8>
    5198:	ce3a                	sw	a4,28(sp)
    519a:	00044703          	lbu	a4,0(s0)
    519e:	02e00793          	li	a5,46
    51a2:	04f71f63          	bne	a4,a5,5200 <_vfiprintf_r+0x1f0>
    51a6:	00144703          	lbu	a4,1(s0)
    51aa:	02a00793          	li	a5,42
    51ae:	02f71a63          	bne	a4,a5,51e2 <_vfiprintf_r+0x1d2>
    51b2:	47b2                	lw	a5,12(sp)
    51b4:	0409                	add	s0,s0,2
    51b6:	00478713          	add	a4,a5,4
    51ba:	439c                	lw	a5,0(a5)
    51bc:	c63a                	sw	a4,12(sp)
    51be:	0007d363          	bgez	a5,51c4 <_vfiprintf_r+0x1b4>
    51c2:	57fd                	li	a5,-1
    51c4:	ca3e                	sw	a5,20(sp)
    51c6:	a82d                	j	5200 <_vfiprintf_r+0x1f0>
    51c8:	40e00733          	neg	a4,a4
    51cc:	0027e793          	or	a5,a5,2
    51d0:	ce3a                	sw	a4,28(sp)
    51d2:	c83e                	sw	a5,16(sp)
    51d4:	b7d9                	j	519a <_vfiprintf_r+0x18a>
    51d6:	02a787b3          	mul	a5,a5,a0
    51da:	842e                	mv	s0,a1
    51dc:	4685                	li	a3,1
    51de:	97ba                	add	a5,a5,a4
    51e0:	bf0d                	j	5112 <_vfiprintf_r+0x102>
    51e2:	0405                	add	s0,s0,1
    51e4:	ca02                	sw	zero,20(sp)
    51e6:	4681                	li	a3,0
    51e8:	4781                	li	a5,0
    51ea:	4625                	li	a2,9
    51ec:	4529                	li	a0,10
    51ee:	00044703          	lbu	a4,0(s0)
    51f2:	00140593          	add	a1,s0,1
    51f6:	fd070713          	add	a4,a4,-48
    51fa:	04e67f63          	bgeu	a2,a4,5258 <_vfiprintf_r+0x248>
    51fe:	f2f9                	bnez	a3,51c4 <_vfiprintf_r+0x1b4>
    5200:	00044583          	lbu	a1,0(s0)
    5204:	460d                	li	a2,3
    5206:	d78b8513          	add	a0,s7,-648 # 9d78 <s_wdgs+0x17c>
    520a:	6d9020ef          	jal	80e2 <memchr>
    520e:	cd01                	beqz	a0,5226 <_vfiprintf_r+0x216>
    5210:	d78b8793          	add	a5,s7,-648
    5214:	8d1d                	sub	a0,a0,a5
    5216:	47c2                	lw	a5,16(sp)
    5218:	04000713          	li	a4,64
    521c:	00a71733          	sll	a4,a4,a0
    5220:	8fd9                	or	a5,a5,a4
    5222:	0405                	add	s0,s0,1
    5224:	c83e                	sw	a5,16(sp)
    5226:	00044583          	lbu	a1,0(s0)
    522a:	4619                	li	a2,6
    522c:	d7cd0513          	add	a0,s10,-644 # 9d7c <s_wdgs+0x180>
    5230:	00140913          	add	s2,s0,1
    5234:	02b10423          	sb	a1,40(sp)
    5238:	6ab020ef          	jal	80e2 <memchr>
    523c:	cd21                	beqz	a0,5294 <_vfiprintf_r+0x284>
    523e:	020a9763          	bnez	s5,526c <_vfiprintf_r+0x25c>
    5242:	4742                	lw	a4,16(sp)
    5244:	47b2                	lw	a5,12(sp)
    5246:	10077713          	and	a4,a4,256
    524a:	cf09                	beqz	a4,5264 <_vfiprintf_r+0x254>
    524c:	0791                	add	a5,a5,4
    524e:	c63e                	sw	a5,12(sp)
    5250:	5792                	lw	a5,36(sp)
    5252:	97d2                	add	a5,a5,s4
    5254:	d23e                	sw	a5,36(sp)
    5256:	b535                	j	5082 <_vfiprintf_r+0x72>
    5258:	02a787b3          	mul	a5,a5,a0
    525c:	842e                	mv	s0,a1
    525e:	4685                	li	a3,1
    5260:	97ba                	add	a5,a5,a4
    5262:	b771                	j	51ee <_vfiprintf_r+0x1de>
    5264:	079d                	add	a5,a5,7
    5266:	9be1                	and	a5,a5,-8
    5268:	07a1                	add	a5,a5,8
    526a:	b7d5                	j	524e <_vfiprintf_r+0x23e>
    526c:	0078                	add	a4,sp,12
    526e:	fcec0693          	add	a3,s8,-50 # 4fce <__sfputs_r>
    5272:	8626                	mv	a2,s1
    5274:	080c                	add	a1,sp,16
    5276:	854e                	mv	a0,s3
    5278:	d1cff0ef          	jal	4794 <_printf_float>
    527c:	57fd                	li	a5,-1
    527e:	8a2a                	mv	s4,a0
    5280:	fcf518e3          	bne	a0,a5,5250 <_vfiprintf_r+0x240>
    5284:	00c4d783          	lhu	a5,12(s1)
    5288:	0407f793          	and	a5,a5,64
    528c:	ec0794e3          	bnez	a5,5154 <_vfiprintf_r+0x144>
    5290:	5512                	lw	a0,36(sp)
    5292:	b5d1                	j	5156 <_vfiprintf_r+0x146>
    5294:	0078                	add	a4,sp,12
    5296:	fcec0693          	add	a3,s8,-50
    529a:	8626                	mv	a2,s1
    529c:	080c                	add	a1,sp,16
    529e:	854e                	mv	a0,s3
    52a0:	ab3ff0ef          	jal	4d52 <_printf_i>
    52a4:	bfe1                	j	527c <_vfiprintf_r+0x26c>

000052a6 <_scanf_float>:
    52a6:	459c                	lw	a5,8(a1)
    52a8:	711d                	add	sp,sp,-96
    52aa:	cca2                	sw	s0,88(sp)
    52ac:	c6ce                	sw	s3,76(sp)
    52ae:	c2d6                	sw	s5,68(sp)
    52b0:	c0da                	sw	s6,64(sp)
    52b2:	89b2                	mv	s3,a2
    52b4:	ce86                	sw	ra,92(sp)
    52b6:	caa6                	sw	s1,84(sp)
    52b8:	c8ca                	sw	s2,80(sp)
    52ba:	c4d2                	sw	s4,72(sp)
    52bc:	de5e                	sw	s7,60(sp)
    52be:	dc62                	sw	s8,56(sp)
    52c0:	da66                	sw	s9,52(sp)
    52c2:	d86a                	sw	s10,48(sp)
    52c4:	d66e                	sw	s11,44(sp)
    52c6:	c42a                	sw	a0,8(sp)
    52c8:	fff78613          	add	a2,a5,-1
    52cc:	15c00713          	li	a4,348
    52d0:	842e                	mv	s0,a1
    52d2:	8b36                	mv	s6,a3
    52d4:	4a81                	li	s5,0
    52d6:	00c77763          	bgeu	a4,a2,52e4 <_scanf_float+0x3e>
    52da:	ea378a93          	add	s5,a5,-349
    52de:	15d00793          	li	a5,349
    52e2:	c59c                	sw	a5,8(a1)
    52e4:	401c                	lw	a5,0(s0)
    52e6:	01c40b93          	add	s7,s0,28
    52ea:	6629                	lui	a2,0xa
    52ec:	7807e793          	or	a5,a5,1920
    52f0:	6829                	lui	a6,0xa
    52f2:	68a9                	lui	a7,0xa
    52f4:	c01c                	sw	a5,0(s0)
    52f6:	84de                	mv	s1,s7
    52f8:	4901                	li	s2,0
    52fa:	4d81                	li	s11,0
    52fc:	4d01                	li	s10,0
    52fe:	4c81                	li	s9,0
    5300:	4a01                	li	s4,0
    5302:	4c01                	li	s8,0
    5304:	04e00313          	li	t1,78
    5308:	06e00e13          	li	t3,110
    530c:	f2c60613          	add	a2,a2,-212 # 9f2c <s_wdgs+0x330>
    5310:	f2c80813          	add	a6,a6,-212 # 9f2c <s_wdgs+0x330>
    5314:	f6488893          	add	a7,a7,-156 # 9f64 <s_wdgs+0x368>
    5318:	440c                	lw	a1,8(s0)
    531a:	c195                	beqz	a1,533e <_scanf_float+0x98>
    531c:	0009a783          	lw	a5,0(s3)
    5320:	0007c783          	lbu	a5,0(a5)
    5324:	08f36263          	bltu	t1,a5,53a8 <_scanf_float+0x102>
    5328:	04000713          	li	a4,64
    532c:	06f76063          	bltu	a4,a5,538c <_scanf_float+0xe6>
    5330:	fd578713          	add	a4,a5,-43
    5334:	0ff77713          	zext.b	a4,a4
    5338:	4539                	li	a0,14
    533a:	06e57363          	bgeu	a0,a4,53a0 <_scanf_float+0xfa>
    533e:	000a0663          	beqz	s4,534a <_scanf_float+0xa4>
    5342:	401c                	lw	a5,0(s0)
    5344:	eff7f793          	and	a5,a5,-257
    5348:	c01c                	sw	a5,0(s0)
    534a:	1dfd                	add	s11,s11,-1
    534c:	4785                	li	a5,1
    534e:	21b7e563          	bltu	a5,s11,5558 <_scanf_float+0x2b2>
    5352:	1e9be763          	bltu	s7,s1,5540 <_scanf_float+0x29a>
    5356:	4505                	li	a0,1
    5358:	40f6                	lw	ra,92(sp)
    535a:	4466                	lw	s0,88(sp)
    535c:	44d6                	lw	s1,84(sp)
    535e:	4946                	lw	s2,80(sp)
    5360:	49b6                	lw	s3,76(sp)
    5362:	4a26                	lw	s4,72(sp)
    5364:	4a96                	lw	s5,68(sp)
    5366:	4b06                	lw	s6,64(sp)
    5368:	5bf2                	lw	s7,60(sp)
    536a:	5c62                	lw	s8,56(sp)
    536c:	5cd2                	lw	s9,52(sp)
    536e:	5d42                	lw	s10,48(sp)
    5370:	5db2                	lw	s11,44(sp)
    5372:	6125                	add	sp,sp,96
    5374:	8082                	ret
    5376:	f9f78713          	add	a4,a5,-97
    537a:	0ff77713          	zext.b	a4,a4
    537e:	45b5                	li	a1,13
    5380:	fae5efe3          	bltu	a1,a4,533e <_scanf_float+0x98>
    5384:	070a                	sll	a4,a4,0x2
    5386:	9732                	add	a4,a4,a2
    5388:	4318                	lw	a4,0(a4)
    538a:	8702                	jr	a4
    538c:	fbf78713          	add	a4,a5,-65
    5390:	0ff77713          	zext.b	a4,a4
    5394:	45b5                	li	a1,13
    5396:	fae5e4e3          	bltu	a1,a4,533e <_scanf_float+0x98>
    539a:	070a                	sll	a4,a4,0x2
    539c:	9742                	add	a4,a4,a6
    539e:	b7ed                	j	5388 <_scanf_float+0xe2>
    53a0:	070a                	sll	a4,a4,0x2
    53a2:	9746                	add	a4,a4,a7
    53a4:	4318                	lw	a4,0(a4)
    53a6:	8702                	jr	a4
    53a8:	02fe6363          	bltu	t3,a5,53ce <_scanf_float+0x128>
    53ac:	06000713          	li	a4,96
    53b0:	fcf763e3          	bltu	a4,a5,5376 <_scanf_float+0xd0>
    53b4:	05400713          	li	a4,84
    53b8:	10e78463          	beq	a5,a4,54c0 <_scanf_float+0x21a>
    53bc:	05900713          	li	a4,89
    53c0:	f6e79fe3          	bne	a5,a4,533e <_scanf_float+0x98>
    53c4:	471d                	li	a4,7
    53c6:	f6e91ce3          	bne	s2,a4,533e <_scanf_float+0x98>
    53ca:	4921                	li	s2,8
    53cc:	a08d                	j	542e <_scanf_float+0x188>
    53ce:	07400713          	li	a4,116
    53d2:	0ee78763          	beq	a5,a4,54c0 <_scanf_float+0x21a>
    53d6:	07900713          	li	a4,121
    53da:	b7dd                	j	53c0 <_scanf_float+0x11a>
    53dc:	4018                	lw	a4,0(s0)
    53de:	10077513          	and	a0,a4,256
    53e2:	cd0d                	beqz	a0,541c <_scanf_float+0x176>
    53e4:	f7f77713          	and	a4,a4,-129
    53e8:	c018                	sw	a4,0(s0)
    53ea:	0a05                	add	s4,s4,1
    53ec:	000a8563          	beqz	s5,53f6 <_scanf_float+0x150>
    53f0:	0585                	add	a1,a1,1
    53f2:	1afd                	add	s5,s5,-1
    53f4:	c40c                	sw	a1,8(s0)
    53f6:	441c                	lw	a5,8(s0)
    53f8:	17fd                	add	a5,a5,-1
    53fa:	c41c                	sw	a5,8(s0)
    53fc:	481c                	lw	a5,16(s0)
    53fe:	0785                	add	a5,a5,1
    5400:	c81c                	sw	a5,16(s0)
    5402:	0049a783          	lw	a5,4(s3)
    5406:	17fd                	add	a5,a5,-1
    5408:	00f9a223          	sw	a5,4(s3)
    540c:	10f05563          	blez	a5,5516 <_scanf_float+0x270>
    5410:	0009a783          	lw	a5,0(s3)
    5414:	0785                	add	a5,a5,1
    5416:	00f9a023          	sw	a5,0(s3)
    541a:	bdfd                	j	5318 <_scanf_float+0x72>
    541c:	012d8733          	add	a4,s11,s2
    5420:	ff19                	bnez	a4,533e <_scanf_float+0x98>
    5422:	4018                	lw	a4,0(s0)
    5424:	4901                	li	s2,0
    5426:	4d81                	li	s11,0
    5428:	e7f77713          	and	a4,a4,-385
    542c:	c018                	sw	a4,0(s0)
    542e:	00f48023          	sb	a5,0(s1)
    5432:	0485                	add	s1,s1,1
    5434:	b7c9                	j	53f6 <_scanf_float+0x150>
    5436:	4018                	lw	a4,0(s0)
    5438:	08077593          	and	a1,a4,128
    543c:	d189                	beqz	a1,533e <_scanf_float+0x98>
    543e:	f7f77713          	and	a4,a4,-129
    5442:	c018                	sw	a4,0(s0)
    5444:	b7ed                	j	542e <_scanf_float+0x188>
    5446:	020d9063          	bnez	s11,5466 <_scanf_float+0x1c0>
    544a:	020a1163          	bnez	s4,546c <_scanf_float+0x1c6>
    544e:	4018                	lw	a4,0(s0)
    5450:	70000593          	li	a1,1792
    5454:	70077513          	and	a0,a4,1792
    5458:	00b51a63          	bne	a0,a1,546c <_scanf_float+0x1c6>
    545c:	87f77713          	and	a4,a4,-1921
    5460:	c018                	sw	a4,0(s0)
    5462:	4d85                	li	s11,1
    5464:	b7e9                	j	542e <_scanf_float+0x188>
    5466:	4709                	li	a4,2
    5468:	0aed8563          	beq	s11,a4,5512 <_scanf_float+0x26c>
    546c:	4705                	li	a4,1
    546e:	00e90563          	beq	s2,a4,5478 <_scanf_float+0x1d2>
    5472:	4711                	li	a4,4
    5474:	ece915e3          	bne	s2,a4,533e <_scanf_float+0x98>
    5478:	0905                	add	s2,s2,1
    547a:	0ff97913          	zext.b	s2,s2
    547e:	bf45                	j	542e <_scanf_float+0x188>
    5480:	4705                	li	a4,1
    5482:	eaed9ee3          	bne	s11,a4,533e <_scanf_float+0x98>
    5486:	4d89                	li	s11,2
    5488:	b75d                	j	542e <_scanf_float+0x188>
    548a:	02091063          	bnez	s2,54aa <_scanf_float+0x204>
    548e:	ea0a1ae3          	bnez	s4,5342 <_scanf_float+0x9c>
    5492:	4018                	lw	a4,0(s0)
    5494:	70000593          	li	a1,1792
    5498:	70077513          	and	a0,a4,1792
    549c:	26b51663          	bne	a0,a1,5708 <_scanf_float+0x462>
    54a0:	87f77713          	and	a4,a4,-1921
    54a4:	c018                	sw	a4,0(s0)
    54a6:	4905                	li	s2,1
    54a8:	b759                	j	542e <_scanf_float+0x188>
    54aa:	ffd90713          	add	a4,s2,-3
    54ae:	0fd77713          	and	a4,a4,253
    54b2:	d379                	beqz	a4,5478 <_scanf_float+0x1d2>
    54b4:	b569                	j	533e <_scanf_float+0x98>
    54b6:	4709                	li	a4,2
    54b8:	e8e913e3          	bne	s2,a4,533e <_scanf_float+0x98>
    54bc:	490d                	li	s2,3
    54be:	bf85                	j	542e <_scanf_float+0x188>
    54c0:	4719                	li	a4,6
    54c2:	e6e91ee3          	bne	s2,a4,533e <_scanf_float+0x98>
    54c6:	491d                	li	s2,7
    54c8:	b79d                	j	542e <_scanf_float+0x188>
    54ca:	4018                	lw	a4,0(s0)
    54cc:	20077593          	and	a1,a4,512
    54d0:	e60587e3          	beqz	a1,533e <_scanf_float+0x98>
    54d4:	d7f77713          	and	a4,a4,-641
    54d8:	c018                	sw	a4,0(s0)
    54da:	8c52                	mv	s8,s4
    54dc:	bf89                	j	542e <_scanf_float+0x188>
    54de:	4018                	lw	a4,0(s0)
    54e0:	40000593          	li	a1,1024
    54e4:	50077513          	and	a0,a4,1280
    54e8:	00b50863          	beq	a0,a1,54f8 <_scanf_float+0x252>
    54ec:	40077593          	and	a1,a4,1024
    54f0:	e40587e3          	beqz	a1,533e <_scanf_float+0x98>
    54f4:	200a0a63          	beqz	s4,5708 <_scanf_float+0x462>
    54f8:	20077593          	and	a1,a4,512
    54fc:	e581                	bnez	a1,5504 <_scanf_float+0x25e>
    54fe:	418a0cb3          	sub	s9,s4,s8
    5502:	8d26                	mv	s10,s1
    5504:	87f77713          	and	a4,a4,-1921
    5508:	18076713          	or	a4,a4,384
    550c:	c018                	sw	a4,0(s0)
    550e:	4a01                	li	s4,0
    5510:	bf39                	j	542e <_scanf_float+0x188>
    5512:	4d8d                	li	s11,3
    5514:	bf29                	j	542e <_scanf_float+0x188>
    5516:	18042783          	lw	a5,384(s0)
    551a:	4522                	lw	a0,8(sp)
    551c:	85ce                	mv	a1,s3
    551e:	9782                	jalr	a5
    5520:	67a9                	lui	a5,0xa
    5522:	f2c78613          	add	a2,a5,-212 # 9f2c <s_wdgs+0x330>
    5526:	67a9                	lui	a5,0xa
    5528:	f2c78813          	add	a6,a5,-212 # 9f2c <s_wdgs+0x330>
    552c:	67a9                	lui	a5,0xa
    552e:	04e00313          	li	t1,78
    5532:	06e00e13          	li	t3,110
    5536:	f6478893          	add	a7,a5,-156 # 9f64 <s_wdgs+0x368>
    553a:	dc050fe3          	beqz	a0,5318 <_scanf_float+0x72>
    553e:	b501                	j	533e <_scanf_float+0x98>
    5540:	17c42783          	lw	a5,380(s0)
    5544:	4522                	lw	a0,8(sp)
    5546:	fff4c583          	lbu	a1,-1(s1)
    554a:	864e                	mv	a2,s3
    554c:	14fd                	add	s1,s1,-1
    554e:	9782                	jalr	a5
    5550:	481c                	lw	a5,16(s0)
    5552:	17fd                	add	a5,a5,-1
    5554:	c81c                	sw	a5,16(s0)
    5556:	bbf5                	j	5352 <_scanf_float+0xac>
    5558:	fff90793          	add	a5,s2,-1
    555c:	4719                	li	a4,6
    555e:	02f76663          	bltu	a4,a5,558a <_scanf_float+0x2e4>
    5562:	4789                	li	a5,2
    5564:	8da6                	mv	s11,s1
    5566:	0927f063          	bgeu	a5,s2,55e6 <_scanf_float+0x340>
    556a:	40990733          	sub	a4,s2,s1
    556e:	0ff77713          	zext.b	a4,a4
    5572:	4a8d                	li	s5,3
    5574:	00ed87b3          	add	a5,s11,a4
    5578:	0ff7f793          	zext.b	a5,a5
    557c:	03579c63          	bne	a5,s5,55b4 <_scanf_float+0x30e>
    5580:	1975                	add	s2,s2,-3
    5582:	0ff97913          	zext.b	s2,s2
    5586:	412484b3          	sub	s1,s1,s2
    558a:	401c                	lw	a5,0(s0)
    558c:	1007f713          	and	a4,a5,256
    5590:	cf59                	beqz	a4,562e <_scanf_float+0x388>
    5592:	4007f793          	and	a5,a5,1024
    5596:	cbb9                	beqz	a5,55ec <_scanf_float+0x346>
    5598:	da9bffe3          	bgeu	s7,s1,5356 <_scanf_float+0xb0>
    559c:	17c42783          	lw	a5,380(s0)
    55a0:	4522                	lw	a0,8(sp)
    55a2:	fff4c583          	lbu	a1,-1(s1)
    55a6:	864e                	mv	a2,s3
    55a8:	14fd                	add	s1,s1,-1
    55aa:	9782                	jalr	a5
    55ac:	481c                	lw	a5,16(s0)
    55ae:	17fd                	add	a5,a5,-1
    55b0:	c81c                	sw	a5,16(s0)
    55b2:	b7dd                	j	5598 <_scanf_float+0x2f2>
    55b4:	17c42783          	lw	a5,380(s0)
    55b8:	4522                	lw	a0,8(sp)
    55ba:	fffdc583          	lbu	a1,-1(s11)
    55be:	864e                	mv	a2,s3
    55c0:	c63a                	sw	a4,12(sp)
    55c2:	9782                	jalr	a5
    55c4:	481c                	lw	a5,16(s0)
    55c6:	1dfd                	add	s11,s11,-1
    55c8:	4732                	lw	a4,12(sp)
    55ca:	17fd                	add	a5,a5,-1
    55cc:	c81c                	sw	a5,16(s0)
    55ce:	b75d                	j	5574 <_scanf_float+0x2ce>
    55d0:	17c42783          	lw	a5,380(s0)
    55d4:	4522                	lw	a0,8(sp)
    55d6:	fff4c583          	lbu	a1,-1(s1)
    55da:	864e                	mv	a2,s3
    55dc:	14fd                	add	s1,s1,-1
    55de:	9782                	jalr	a5
    55e0:	481c                	lw	a5,16(s0)
    55e2:	17fd                	add	a5,a5,-1
    55e4:	c81c                	sw	a5,16(s0)
    55e6:	fe9be5e3          	bltu	s7,s1,55d0 <_scanf_float+0x32a>
    55ea:	b3b5                	j	5356 <_scanf_float+0xb0>
    55ec:	481c                	lw	a5,16(s0)
    55ee:	fff4c583          	lbu	a1,-1(s1)
    55f2:	fff48913          	add	s2,s1,-1
    55f6:	17fd                	add	a5,a5,-1
    55f8:	c81c                	sw	a5,16(s0)
    55fa:	06500793          	li	a5,101
    55fe:	02f58263          	beq	a1,a5,5622 <_scanf_float+0x37c>
    5602:	04500793          	li	a5,69
    5606:	00f58e63          	beq	a1,a5,5622 <_scanf_float+0x37c>
    560a:	17c42783          	lw	a5,380(s0)
    560e:	4522                	lw	a0,8(sp)
    5610:	864e                	mv	a2,s3
    5612:	ffe48913          	add	s2,s1,-2
    5616:	9782                	jalr	a5
    5618:	481c                	lw	a5,16(s0)
    561a:	ffe4c583          	lbu	a1,-2(s1)
    561e:	17fd                	add	a5,a5,-1
    5620:	c81c                	sw	a5,16(s0)
    5622:	17c42783          	lw	a5,380(s0)
    5626:	4522                	lw	a0,8(sp)
    5628:	864e                	mv	a2,s3
    562a:	84ca                	mv	s1,s2
    562c:	9782                	jalr	a5
    562e:	401c                	lw	a5,0(s0)
    5630:	8bc1                	and	a5,a5,16
    5632:	c399                	beqz	a5,5638 <_scanf_float+0x392>
    5634:	4501                	li	a0,0
    5636:	b30d                	j	5358 <_scanf_float+0xb2>
    5638:	00048023          	sb	zero,0(s1)
    563c:	401c                	lw	a5,0(s0)
    563e:	40000713          	li	a4,1024
    5642:	6007f793          	and	a5,a5,1536
    5646:	02e79e63          	bne	a5,a4,5682 <_scanf_float+0x3dc>
    564a:	414c0633          	sub	a2,s8,s4
    564e:	054c1663          	bne	s8,s4,569a <_scanf_float+0x3f4>
    5652:	4522                	lw	a0,8(sp)
    5654:	4601                	li	a2,0
    5656:	85de                	mv	a1,s7
    5658:	5cd000ef          	jal	6424 <_strtod_r>
    565c:	4018                	lw	a4,0(s0)
    565e:	000b2783          	lw	a5,0(s6)
    5662:	892a                	mv	s2,a0
    5664:	00277693          	and	a3,a4,2
    5668:	84ae                	mv	s1,a1
    566a:	c6a1                	beqz	a3,56b2 <_scanf_float+0x40c>
    566c:	00478713          	add	a4,a5,4
    5670:	00eb2023          	sw	a4,0(s6)
    5674:	4394                	lw	a3,0(a5)
    5676:	c288                	sw	a0,0(a3)
    5678:	c2cc                	sw	a1,4(a3)
    567a:	445c                	lw	a5,12(s0)
    567c:	0785                	add	a5,a5,1
    567e:	c45c                	sw	a5,12(s0)
    5680:	bf55                	j	5634 <_scanf_float+0x38e>
    5682:	fc0c88e3          	beqz	s9,5652 <_scanf_float+0x3ac>
    5686:	4522                	lw	a0,8(sp)
    5688:	4601                	li	a2,0
    568a:	46a9                	li	a3,10
    568c:	001d0593          	add	a1,s10,1
    5690:	6d5000ef          	jal	6564 <_strtol_r>
    5694:	41950633          	sub	a2,a0,s9
    5698:	84ea                	mv	s1,s10
    569a:	16f40793          	add	a5,s0,367
    569e:	00f4e463          	bltu	s1,a5,56a6 <_scanf_float+0x400>
    56a2:	16e40493          	add	s1,s0,366
    56a6:	65a9                	lui	a1,0xa
    56a8:	d8458593          	add	a1,a1,-636 # 9d84 <s_wdgs+0x188>
    56ac:	8526                	mv	a0,s1
    56ae:	209d                	jal	5714 <siprintf>
    56b0:	b74d                	j	5652 <_scanf_float+0x3ac>
    56b2:	00478693          	add	a3,a5,4
    56b6:	00db2023          	sw	a3,0(s6)
    56ba:	8b11                	and	a4,a4,4
    56bc:	0007a983          	lw	s3,0(a5)
    56c0:	c31d                	beqz	a4,56e6 <_scanf_float+0x440>
    56c2:	85aa                	mv	a1,a0
    56c4:	8626                	mv	a2,s1
    56c6:	0808                	add	a0,sp,16
    56c8:	83afd0ef          	jal	2702 <__extenddftf2>
    56cc:	4642                	lw	a2,16(sp)
    56ce:	46d2                	lw	a3,20(sp)
    56d0:	4762                	lw	a4,24(sp)
    56d2:	47f2                	lw	a5,28(sp)
    56d4:	00c9a023          	sw	a2,0(s3)
    56d8:	00d9a223          	sw	a3,4(s3)
    56dc:	00e9a423          	sw	a4,8(s3)
    56e0:	00f9a623          	sw	a5,12(s3)
    56e4:	bf59                	j	567a <_scanf_float+0x3d4>
    56e6:	862a                	mv	a2,a0
    56e8:	86ae                	mv	a3,a1
    56ea:	d15fc0ef          	jal	23fe <__unorddf2>
    56ee:	c901                	beqz	a0,56fe <_scanf_float+0x458>
    56f0:	6529                	lui	a0,0xa
    56f2:	d0050513          	add	a0,a0,-768 # 9d00 <s_wdgs+0x104>
    56f6:	2819                	jal	570c <nanf>
    56f8:	00a9a023          	sw	a0,0(s3)
    56fc:	bfbd                	j	567a <_scanf_float+0x3d4>
    56fe:	854a                	mv	a0,s2
    5700:	85a6                	mv	a1,s1
    5702:	96cfd0ef          	jal	286e <__truncdfsf2>
    5706:	bfcd                	j	56f8 <_scanf_float+0x452>
    5708:	4a01                	li	s4,0
    570a:	b181                	j	534a <_scanf_float+0xa4>

0000570c <nanf>:
    570c:	67a9                	lui	a5,0xa
    570e:	3087a503          	lw	a0,776(a5) # a308 <_global_impure_ptr+0x90>
    5712:	8082                	ret

00005714 <siprintf>:
    5714:	7135                	add	sp,sp,-160
    5716:	cb3e                	sw	a5,148(sp)
    5718:	800007b7          	lui	a5,0x80000
    571c:	17fd                	add	a5,a5,-1 # 7fffffff <__share_mem_end__+0x7ee7ffff>
    571e:	ce3e                	sw	a5,28(sp)
    5720:	c83e                	sw	a5,16(sp)
    5722:	77c1                	lui	a5,0xffff0
    5724:	20878793          	add	a5,a5,520 # ffff0208 <__share_mem_end__+0xfee70208>
    5728:	ca3e                	sw	a5,20(sp)
    572a:	c42a                	sw	a0,8(sp)
    572c:	cc2a                	sw	a0,24(sp)
    572e:	9cc1a503          	lw	a0,-1588(gp) # 11501cc <_impure_ptr>
    5732:	c532                	sw	a2,136(sp)
    5734:	c736                	sw	a3,140(sp)
    5736:	862e                	mv	a2,a1
    5738:	0134                	add	a3,sp,136
    573a:	002c                	add	a1,sp,8
    573c:	de86                	sw	ra,124(sp)
    573e:	c93a                	sw	a4,144(sp)
    5740:	cd42                	sw	a6,152(sp)
    5742:	cf46                	sw	a7,156(sp)
    5744:	c236                	sw	a3,4(sp)
    5746:	7e2030ef          	jal	8f28 <_svfiprintf_r>
    574a:	47a2                	lw	a5,8(sp)
    574c:	00078023          	sb	zero,0(a5)
    5750:	50f6                	lw	ra,124(sp)
    5752:	610d                	add	sp,sp,160
    5754:	8082                	ret

00005756 <strlen>:
    5756:	87aa                	mv	a5,a0
    5758:	0007c703          	lbu	a4,0(a5)
    575c:	0785                	add	a5,a5,1
    575e:	ff6d                	bnez	a4,5758 <strlen+0x2>
    5760:	40a78533          	sub	a0,a5,a0
    5764:	157d                	add	a0,a0,-1
    5766:	8082                	ret

00005768 <sulp>:
    5768:	1141                	add	sp,sp,-16
    576a:	872a                	mv	a4,a0
    576c:	c422                	sw	s0,8(sp)
    576e:	842e                	mv	s0,a1
    5770:	853a                	mv	a0,a4
    5772:	85a2                	mv	a1,s0
    5774:	c226                	sw	s1,4(sp)
    5776:	c606                	sw	ra,12(sp)
    5778:	84b2                	mv	s1,a2
    577a:	1c2030ef          	jal	893c <__ulp>
    577e:	872a                	mv	a4,a0
    5780:	87ae                	mv	a5,a1
    5782:	c485                	beqz	s1,57aa <sulp+0x42>
    5784:	8051                	srl	s0,s0,0x14
    5786:	7ff47413          	and	s0,s0,2047
    578a:	06b00693          	li	a3,107
    578e:	8e81                	sub	a3,a3,s0
    5790:	00d05d63          	blez	a3,57aa <sulp+0x42>
    5794:	06d2                	sll	a3,a3,0x14
    5796:	3ff007b7          	lui	a5,0x3ff00
    579a:	4701                	li	a4,0
    579c:	97b6                	add	a5,a5,a3
    579e:	863a                	mv	a2,a4
    57a0:	86be                	mv	a3,a5
    57a2:	eebfb0ef          	jal	168c <__muldf3>
    57a6:	872a                	mv	a4,a0
    57a8:	87ae                	mv	a5,a1
    57aa:	40b2                	lw	ra,12(sp)
    57ac:	4422                	lw	s0,8(sp)
    57ae:	4492                	lw	s1,4(sp)
    57b0:	853a                	mv	a0,a4
    57b2:	85be                	mv	a1,a5
    57b4:	0141                	add	sp,sp,16
    57b6:	8082                	ret

000057b8 <_strtod_l>:
    57b8:	7171                	add	sp,sp,-176
    57ba:	67a9                	lui	a5,0xa
    57bc:	c95a                	sw	s6,144(sp)
    57be:	8b2e                	mv	s6,a1
    57c0:	16c7a583          	lw	a1,364(a5) # a16c <_C_numeric_locale>
    57c4:	c42a                	sw	a0,8(sp)
    57c6:	d522                	sw	s0,168(sp)
    57c8:	852e                	mv	a0,a1
    57ca:	d326                	sw	s1,164(sp)
    57cc:	cf4e                	sw	s3,156(sp)
    57ce:	c836                	sw	a3,16(sp)
    57d0:	c62e                	sw	a1,12(sp)
    57d2:	d706                	sw	ra,172(sp)
    57d4:	d14a                	sw	s2,160(sp)
    57d6:	cd52                	sw	s4,152(sp)
    57d8:	cb56                	sw	s5,148(sp)
    57da:	c75e                	sw	s7,140(sp)
    57dc:	c562                	sw	s8,136(sp)
    57de:	c366                	sw	s9,132(sp)
    57e0:	c16a                	sw	s10,128(sp)
    57e2:	deee                	sw	s11,124(sp)
    57e4:	d232                	sw	a2,36(sp)
    57e6:	d082                	sw	zero,96(sp)
    57e8:	37bd                	jal	5756 <strlen>
    57ea:	4842                	lw	a6,16(sp)
    57ec:	45b2                	lw	a1,12(sp)
    57ee:	89aa                	mv	s3,a0
    57f0:	4481                	li	s1,0
    57f2:	4401                	li	s0,0
    57f4:	875a                	mv	a4,s6
    57f6:	02b00693          	li	a3,43
    57fa:	ceba                	sw	a4,92(sp)
    57fc:	00074783          	lbu	a5,0(a4)
    5800:	0cd78563          	beq	a5,a3,58ca <_strtod_l+0x112>
    5804:	08f6e263          	bltu	a3,a5,5888 <_strtod_l+0xd0>
    5808:	4635                	li	a2,13
    580a:	06f66963          	bltu	a2,a5,587c <_strtod_l+0xc4>
    580e:	4621                	li	a2,8
    5810:	06f66a63          	bltu	a2,a5,5884 <_strtod_l+0xcc>
    5814:	c7d1                	beqz	a5,58a0 <_strtod_l+0xe8>
    5816:	c602                	sw	zero,12(sp)
    5818:	4af6                	lw	s5,92(sp)
    581a:	03000793          	li	a5,48
    581e:	4d01                	li	s10,0
    5820:	000ac703          	lbu	a4,0(s5)
    5824:	12f71463          	bne	a4,a5,594c <_strtod_l+0x194>
    5828:	001ac783          	lbu	a5,1(s5)
    582c:	05800693          	li	a3,88
    5830:	03000713          	li	a4,48
    5834:	0df7f793          	and	a5,a5,223
    5838:	10d79063          	bne	a5,a3,5938 <_strtod_l+0x180>
    583c:	47b2                	lw	a5,12(sp)
    583e:	4522                	lw	a0,8(sp)
    5840:	6629                	lui	a2,0xa
    5842:	1098                	add	a4,sp,96
    5844:	10d4                	add	a3,sp,100
    5846:	fc860613          	add	a2,a2,-56 # 9fc8 <fpi.1>
    584a:	08ec                	add	a1,sp,92
    584c:	0b0020ef          	jal	78fc <__gethex>
    5850:	00757993          	and	s3,a0,7
    5854:	8a2a                	mv	s4,a0
    5856:	00098863          	beqz	s3,5866 <_strtod_l+0xae>
    585a:	4799                	li	a5,6
    585c:	06f99963          	bne	s3,a5,58ce <_strtod_l+0x116>
    5860:	0a85                	add	s5,s5,1
    5862:	ced6                	sw	s5,92(sp)
    5864:	c602                	sw	zero,12(sp)
    5866:	5792                	lw	a5,36(sp)
    5868:	c781                	beqz	a5,5870 <_strtod_l+0xb8>
    586a:	47f6                	lw	a5,92(sp)
    586c:	5712                	lw	a4,36(sp)
    586e:	c31c                	sw	a5,0(a4)
    5870:	47b2                	lw	a5,12(sp)
    5872:	cb9d                	beqz	a5,58a8 <_strtod_l+0xf0>
    5874:	800007b7          	lui	a5,0x80000
    5878:	8c3d                	xor	s0,s0,a5
    587a:	a03d                	j	58a8 <_strtod_l+0xf0>
    587c:	02000613          	li	a2,32
    5880:	f8c79be3          	bne	a5,a2,5816 <_strtod_l+0x5e>
    5884:	0705                	add	a4,a4,1
    5886:	bf95                	j	57fa <_strtod_l+0x42>
    5888:	02d00693          	li	a3,45
    588c:	f8d795e3          	bne	a5,a3,5816 <_strtod_l+0x5e>
    5890:	4785                	li	a5,1
    5892:	c63e                	sw	a5,12(sp)
    5894:	00170793          	add	a5,a4,1
    5898:	cebe                	sw	a5,92(sp)
    589a:	00174783          	lbu	a5,1(a4)
    589e:	ffad                	bnez	a5,5818 <_strtod_l+0x60>
    58a0:	5792                	lw	a5,36(sp)
    58a2:	ceda                	sw	s6,92(sp)
    58a4:	c602                	sw	zero,12(sp)
    58a6:	f3f1                	bnez	a5,586a <_strtod_l+0xb2>
    58a8:	50ba                	lw	ra,172(sp)
    58aa:	85a2                	mv	a1,s0
    58ac:	542a                	lw	s0,168(sp)
    58ae:	590a                	lw	s2,160(sp)
    58b0:	49fa                	lw	s3,156(sp)
    58b2:	4a6a                	lw	s4,152(sp)
    58b4:	4ada                	lw	s5,148(sp)
    58b6:	4b4a                	lw	s6,144(sp)
    58b8:	4bba                	lw	s7,140(sp)
    58ba:	4c2a                	lw	s8,136(sp)
    58bc:	4c9a                	lw	s9,132(sp)
    58be:	4d0a                	lw	s10,128(sp)
    58c0:	5df6                	lw	s11,124(sp)
    58c2:	8526                	mv	a0,s1
    58c4:	549a                	lw	s1,164(sp)
    58c6:	614d                	add	sp,sp,176
    58c8:	8082                	ret
    58ca:	c602                	sw	zero,12(sp)
    58cc:	b7e1                	j	5894 <_strtod_l+0xdc>
    58ce:	5606                	lw	a2,96(sp)
    58d0:	ca11                	beqz	a2,58e4 <_strtod_l+0x12c>
    58d2:	03500593          	li	a1,53
    58d6:	10a8                	add	a0,sp,104
    58d8:	2ac030ef          	jal	8b84 <__copybits>
    58dc:	5586                	lw	a1,96(sp)
    58de:	4522                	lw	a0,8(sp)
    58e0:	0c7020ef          	jal	81a6 <_Bfree>
    58e4:	19fd                	add	s3,s3,-1
    58e6:	4711                	li	a4,4
    58e8:	5796                	lw	a5,100(sp)
    58ea:	01376c63          	bltu	a4,s3,5902 <_strtod_l+0x14a>
    58ee:	6729                	lui	a4,0xa
    58f0:	fa070713          	add	a4,a4,-96 # 9fa0 <s_wdgs+0x3a4>
    58f4:	098a                	sll	s3,s3,0x2
    58f6:	99ba                	add	s3,s3,a4
    58f8:	0009a703          	lw	a4,0(s3)
    58fc:	8702                	jr	a4
    58fe:	54a6                	lw	s1,104(sp)
    5900:	5436                	lw	s0,108(sp)
    5902:	008a7a13          	and	s4,s4,8
    5906:	f60a00e3          	beqz	s4,5866 <_strtod_l+0xae>
    590a:	800007b7          	lui	a5,0x80000
    590e:	8c5d                	or	s0,s0,a5
    5910:	bf99                	j	5866 <_strtod_l+0xae>
    5912:	5436                	lw	s0,108(sp)
    5914:	fff00737          	lui	a4,0xfff00
    5918:	177d                	add	a4,a4,-1 # ffefffff <__share_mem_end__+0xfed7ffff>
    591a:	43378793          	add	a5,a5,1075 # 80000433 <__share_mem_end__+0x7ee80433>
    591e:	8c79                	and	s0,s0,a4
    5920:	07d2                	sll	a5,a5,0x14
    5922:	54a6                	lw	s1,104(sp)
    5924:	8c5d                	or	s0,s0,a5
    5926:	bff1                	j	5902 <_strtod_l+0x14a>
    5928:	7ff00437          	lui	s0,0x7ff00
    592c:	bfd9                	j	5902 <_strtod_l+0x14a>
    592e:	80000437          	lui	s0,0x80000
    5932:	147d                	add	s0,s0,-1 # 7fffffff <__share_mem_end__+0x7ee7ffff>
    5934:	54fd                	li	s1,-1
    5936:	b7f1                	j	5902 <_strtod_l+0x14a>
    5938:	47f6                	lw	a5,92(sp)
    593a:	00178693          	add	a3,a5,1
    593e:	ceb6                	sw	a3,92(sp)
    5940:	0017c783          	lbu	a5,1(a5)
    5944:	fee78ae3          	beq	a5,a4,5938 <_strtod_l+0x180>
    5948:	df99                	beqz	a5,5866 <_strtod_l+0xae>
    594a:	4d05                	li	s10,1
    594c:	4cf6                	lw	s9,92(sp)
    594e:	4b81                	li	s7,0
    5950:	4a81                	li	s5,0
    5952:	4c01                	li	s8,0
    5954:	4625                	li	a2,9
    5956:	4821                	li	a6,8
    5958:	46a9                	li	a3,10
    595a:	4576                	lw	a0,92(sp)
    595c:	00054a03          	lbu	s4,0(a0)
    5960:	fd0a0713          	add	a4,s4,-48
    5964:	0ff77793          	zext.b	a5,a4
    5968:	04f67c63          	bgeu	a2,a5,59c0 <_strtod_l+0x208>
    596c:	864e                	mv	a2,s3
    596e:	1b7030ef          	jal	9324 <strncmp>
    5972:	c52d                	beqz	a0,59dc <_strtod_l+0x224>
    5974:	87d2                	mv	a5,s4
    5976:	8de2                	mv	s11,s8
    5978:	4701                	li	a4,0
    597a:	4a01                	li	s4,0
    597c:	4501                	li	a0,0
    597e:	06500693          	li	a3,101
    5982:	00d78763          	beq	a5,a3,5990 <_strtod_l+0x1d8>
    5986:	04500693          	li	a3,69
    598a:	4981                	li	s3,0
    598c:	18d79363          	bne	a5,a3,5b12 <_strtod_l+0x35a>
    5990:	000d9763          	bnez	s11,599e <_strtod_l+0x1e6>
    5994:	01a767b3          	or	a5,a4,s10
    5998:	f00784e3          	beqz	a5,58a0 <_strtod_l+0xe8>
    599c:	4d81                	li	s11,0
    599e:	4b76                	lw	s6,92(sp)
    59a0:	02b00693          	li	a3,43
    59a4:	001b0793          	add	a5,s6,1
    59a8:	cebe                	sw	a5,92(sp)
    59aa:	001b4783          	lbu	a5,1(s6)
    59ae:	0ed78b63          	beq	a5,a3,5aa4 <_strtod_l+0x2ec>
    59b2:	02d00693          	li	a3,45
    59b6:	4801                	li	a6,0
    59b8:	0ed79c63          	bne	a5,a3,5ab0 <_strtod_l+0x2f8>
    59bc:	4805                	li	a6,1
    59be:	a0e5                	j	5aa6 <_strtod_l+0x2ee>
    59c0:	01884a63          	blt	a6,s8,59d4 <_strtod_l+0x21c>
    59c4:	02da8ab3          	mul	s5,s5,a3
    59c8:	9aba                	add	s5,s5,a4
    59ca:	00150793          	add	a5,a0,1
    59ce:	0c05                	add	s8,s8,1
    59d0:	cebe                	sw	a5,92(sp)
    59d2:	b761                	j	595a <_strtod_l+0x1a2>
    59d4:	02db8bb3          	mul	s7,s7,a3
    59d8:	9bba                	add	s7,s7,a4
    59da:	bfc5                	j	59ca <_strtod_l+0x212>
    59dc:	47f6                	lw	a5,92(sp)
    59de:	4701                	li	a4,0
    59e0:	01378533          	add	a0,a5,s3
    59e4:	ceaa                	sw	a0,92(sp)
    59e6:	00054783          	lbu	a5,0(a0)
    59ea:	080c0563          	beqz	s8,5a74 <_strtod_l+0x2bc>
    59ee:	4a01                	li	s4,0
    59f0:	8de2                	mv	s11,s8
    59f2:	fd078693          	add	a3,a5,-48
    59f6:	4625                	li	a2,9
    59f8:	02d67663          	bgeu	a2,a3,5a24 <_strtod_l+0x26c>
    59fc:	4505                	li	a0,1
    59fe:	b741                	j	597e <_strtod_l+0x1c6>
    5a00:	47f6                	lw	a5,92(sp)
    5a02:	0705                	add	a4,a4,1
    5a04:	00178613          	add	a2,a5,1
    5a08:	ceb2                	sw	a2,92(sp)
    5a0a:	0017c783          	lbu	a5,1(a5)
    5a0e:	fed789e3          	beq	a5,a3,5a00 <_strtod_l+0x248>
    5a12:	fcf78693          	add	a3,a5,-49
    5a16:	4621                	li	a2,8
    5a18:	1ed669e3          	bltu	a2,a3,640a <_strtod_l+0xc52>
    5a1c:	4cf6                	lw	s9,92(sp)
    5a1e:	8a3a                	mv	s4,a4
    5a20:	4d81                	li	s11,0
    5a22:	4701                	li	a4,0
    5a24:	fd078793          	add	a5,a5,-48
    5a28:	00170693          	add	a3,a4,1
    5a2c:	cf85                	beqz	a5,5a64 <_strtod_l+0x2ac>
    5a2e:	9a36                	add	s4,s4,a3
    5a30:	85ee                	mv	a1,s11
    5a32:	48a1                	li	a7,8
    5a34:	4341                	li	t1,16
    5a36:	4529                	li	a0,10
    5a38:	00158613          	add	a2,a1,1
    5a3c:	41b60833          	sub	a6,a2,s11
    5a40:	02d84d63          	blt	a6,a3,5a7a <_strtod_l+0x2c2>
    5a44:	00075363          	bgez	a4,5a4a <_strtod_l+0x292>
    5a48:	4701                	li	a4,0
    5a4a:	00ed8633          	add	a2,s11,a4
    5a4e:	0d85                	add	s11,s11,1
    5a50:	9dba                	add	s11,s11,a4
    5a52:	4721                	li	a4,8
    5a54:	02c74e63          	blt	a4,a2,5a90 <_strtod_l+0x2d8>
    5a58:	4729                	li	a4,10
    5a5a:	02ea8733          	mul	a4,s5,a4
    5a5e:	4681                	li	a3,0
    5a60:	00e78ab3          	add	s5,a5,a4
    5a64:	47f6                	lw	a5,92(sp)
    5a66:	00178713          	add	a4,a5,1
    5a6a:	ceba                	sw	a4,92(sp)
    5a6c:	0017c783          	lbu	a5,1(a5)
    5a70:	8736                	mv	a4,a3
    5a72:	b741                	j	59f2 <_strtod_l+0x23a>
    5a74:	03000693          	li	a3,48
    5a78:	bf59                	j	5a0e <_strtod_l+0x256>
    5a7a:	00b8c663          	blt	a7,a1,5a86 <_strtod_l+0x2ce>
    5a7e:	02aa8ab3          	mul	s5,s5,a0
    5a82:	85b2                	mv	a1,a2
    5a84:	bf55                	j	5a38 <_strtod_l+0x280>
    5a86:	fec34ee3          	blt	t1,a2,5a82 <_strtod_l+0x2ca>
    5a8a:	02ab8bb3          	mul	s7,s7,a0
    5a8e:	bfd5                	j	5a82 <_strtod_l+0x2ca>
    5a90:	473d                	li	a4,15
    5a92:	4681                	li	a3,0
    5a94:	fcc748e3          	blt	a4,a2,5a64 <_strtod_l+0x2ac>
    5a98:	4729                	li	a4,10
    5a9a:	02eb8733          	mul	a4,s7,a4
    5a9e:	00e78bb3          	add	s7,a5,a4
    5aa2:	b7c9                	j	5a64 <_strtod_l+0x2ac>
    5aa4:	4801                	li	a6,0
    5aa6:	002b0793          	add	a5,s6,2
    5aaa:	cebe                	sw	a5,92(sp)
    5aac:	002b4783          	lbu	a5,2(s6)
    5ab0:	fd078693          	add	a3,a5,-48
    5ab4:	4625                	li	a2,9
    5ab6:	0ed66063          	bltu	a2,a3,5b96 <_strtod_l+0x3de>
    5aba:	03000693          	li	a3,48
    5abe:	0ad78f63          	beq	a5,a3,5b7c <_strtod_l+0x3c4>
    5ac2:	fcf78693          	add	a3,a5,-49
    5ac6:	4621                	li	a2,8
    5ac8:	4981                	li	s3,0
    5aca:	04d66463          	bltu	a2,a3,5b12 <_strtod_l+0x35a>
    5ace:	48f6                	lw	a7,92(sp)
    5ad0:	fd078693          	add	a3,a5,-48
    5ad4:	4325                	li	t1,9
    5ad6:	4e29                	li	t3,10
    5ad8:	47f6                	lw	a5,92(sp)
    5ada:	00178613          	add	a2,a5,1
    5ade:	ceb2                	sw	a2,92(sp)
    5ae0:	0017c783          	lbu	a5,1(a5)
    5ae4:	fd078593          	add	a1,a5,-48
    5ae8:	0ff5f593          	zext.b	a1,a1
    5aec:	08b37f63          	bgeu	t1,a1,5b8a <_strtod_l+0x3d2>
    5af0:	6995                	lui	s3,0x5
    5af2:	41160633          	sub	a2,a2,a7
    5af6:	e1f98993          	add	s3,s3,-481 # 4e1f <_printf_i+0xcd>
    5afa:	48a1                	li	a7,8
    5afc:	85ce                	mv	a1,s3
    5afe:	00c8c663          	blt	a7,a2,5b0a <_strtod_l+0x352>
    5b02:	89b6                	mv	s3,a3
    5b04:	00d5d363          	bge	a1,a3,5b0a <_strtod_l+0x352>
    5b08:	89ae                	mv	s3,a1
    5b0a:	00080463          	beqz	a6,5b12 <_strtod_l+0x35a>
    5b0e:	413009b3          	neg	s3,s3
    5b12:	0c0d9963          	bnez	s11,5be4 <_strtod_l+0x42c>
    5b16:	00ed6733          	or	a4,s10,a4
    5b1a:	d40716e3          	bnez	a4,5866 <_strtod_l+0xae>
    5b1e:	d80511e3          	bnez	a0,58a0 <_strtod_l+0xe8>
    5b22:	06900713          	li	a4,105
    5b26:	06e78e63          	beq	a5,a4,5ba2 <_strtod_l+0x3ea>
    5b2a:	06f74963          	blt	a4,a5,5b9c <_strtod_l+0x3e4>
    5b2e:	04900713          	li	a4,73
    5b32:	06e78863          	beq	a5,a4,5ba2 <_strtod_l+0x3ea>
    5b36:	04e00713          	li	a4,78
    5b3a:	d6e793e3          	bne	a5,a4,58a0 <_strtod_l+0xe8>
    5b3e:	65a9                	lui	a1,0xa
    5b40:	d9858593          	add	a1,a1,-616 # 9d98 <s_wdgs+0x19c>
    5b44:	08e8                	add	a0,sp,92
    5b46:	2ac020ef          	jal	7df2 <__match>
    5b4a:	d4050be3          	beqz	a0,58a0 <_strtod_l+0xe8>
    5b4e:	47f6                	lw	a5,92(sp)
    5b50:	0007c703          	lbu	a4,0(a5)
    5b54:	02800793          	li	a5,40
    5b58:	06f71e63          	bne	a4,a5,5bd4 <_strtod_l+0x41c>
    5b5c:	65a9                	lui	a1,0xa
    5b5e:	10b0                	add	a2,sp,104
    5b60:	fb458593          	add	a1,a1,-76 # 9fb4 <fpinan.0>
    5b64:	08e8                	add	a0,sp,92
    5b66:	2bc020ef          	jal	7e22 <__hexnan>
    5b6a:	4795                	li	a5,5
    5b6c:	06f51463          	bne	a0,a5,5bd4 <_strtod_l+0x41c>
    5b70:	57b6                	lw	a5,108(sp)
    5b72:	7ff00437          	lui	s0,0x7ff00
    5b76:	54a6                	lw	s1,104(sp)
    5b78:	8c5d                	or	s0,s0,a5
    5b7a:	b1f5                	j	5866 <_strtod_l+0xae>
    5b7c:	47f6                	lw	a5,92(sp)
    5b7e:	00178613          	add	a2,a5,1
    5b82:	ceb2                	sw	a2,92(sp)
    5b84:	0017c783          	lbu	a5,1(a5)
    5b88:	bf1d                	j	5abe <_strtod_l+0x306>
    5b8a:	03c686b3          	mul	a3,a3,t3
    5b8e:	96be                	add	a3,a3,a5
    5b90:	fd068693          	add	a3,a3,-48
    5b94:	b791                	j	5ad8 <_strtod_l+0x320>
    5b96:	ceda                	sw	s6,92(sp)
    5b98:	4981                	li	s3,0
    5b9a:	bfa5                	j	5b12 <_strtod_l+0x35a>
    5b9c:	06e00713          	li	a4,110
    5ba0:	bf69                	j	5b3a <_strtod_l+0x382>
    5ba2:	65a9                	lui	a1,0xa
    5ba4:	d8c58593          	add	a1,a1,-628 # 9d8c <s_wdgs+0x190>
    5ba8:	08e8                	add	a0,sp,92
    5baa:	248020ef          	jal	7df2 <__match>
    5bae:	ce0509e3          	beqz	a0,58a0 <_strtod_l+0xe8>
    5bb2:	47f6                	lw	a5,92(sp)
    5bb4:	65a9                	lui	a1,0xa
    5bb6:	d9058593          	add	a1,a1,-624 # 9d90 <s_wdgs+0x194>
    5bba:	17fd                	add	a5,a5,-1
    5bbc:	08e8                	add	a0,sp,92
    5bbe:	cebe                	sw	a5,92(sp)
    5bc0:	232020ef          	jal	7df2 <__match>
    5bc4:	e501                	bnez	a0,5bcc <_strtod_l+0x414>
    5bc6:	47f6                	lw	a5,92(sp)
    5bc8:	0785                	add	a5,a5,1
    5bca:	cebe                	sw	a5,92(sp)
    5bcc:	7ff00437          	lui	s0,0x7ff00
    5bd0:	4481                	li	s1,0
    5bd2:	b951                	j	5866 <_strtod_l+0xae>
    5bd4:	6529                	lui	a0,0xa
    5bd6:	d0050513          	add	a0,a0,-768 # 9d00 <s_wdgs+0x104>
    5bda:	684030ef          	jal	925e <nan>
    5bde:	84aa                	mv	s1,a0
    5be0:	842e                	mv	s0,a1
    5be2:	b151                	j	5866 <_strtod_l+0xae>
    5be4:	41498b33          	sub	s6,s3,s4
    5be8:	000c1363          	bnez	s8,5bee <_strtod_l+0x436>
    5bec:	8c6e                	mv	s8,s11
    5bee:	47c1                	li	a5,16
    5bf0:	8d6e                	mv	s10,s11
    5bf2:	01b7d363          	bge	a5,s11,5bf8 <_strtod_l+0x440>
    5bf6:	4d41                	li	s10,16
    5bf8:	8556                	mv	a0,s5
    5bfa:	d6cfc0ef          	jal	2166 <__floatunsidf>
    5bfe:	47a5                	li	a5,9
    5c00:	84aa                	mv	s1,a0
    5c02:	842e                	mv	s0,a1
    5c04:	03b7c763          	blt	a5,s11,5c32 <_strtod_l+0x47a>
    5c08:	c40b0fe3          	beqz	s6,5866 <_strtod_l+0xae>
    5c0c:	11605b63          	blez	s6,5d22 <_strtod_l+0x56a>
    5c10:	47d9                	li	a5,22
    5c12:	0d67ca63          	blt	a5,s6,5ce6 <_strtod_l+0x52e>
    5c16:	67a9                	lui	a5,0xa
    5c18:	0b0e                	sll	s6,s6,0x3
    5c1a:	1b078793          	add	a5,a5,432 # a1b0 <__mprec_tens>
    5c1e:	9b3e                	add	s6,s6,a5
    5c20:	000b2503          	lw	a0,0(s6)
    5c24:	004b2583          	lw	a1,4(s6)
    5c28:	8626                	mv	a2,s1
    5c2a:	86a2                	mv	a3,s0
    5c2c:	a61fb0ef          	jal	168c <__muldf3>
    5c30:	b77d                	j	5bde <_strtod_l+0x426>
    5c32:	ff7d0793          	add	a5,s10,-9
    5c36:	6729                	lui	a4,0xa
    5c38:	1b070713          	add	a4,a4,432 # a1b0 <__mprec_tens>
    5c3c:	078e                	sll	a5,a5,0x3
    5c3e:	97ba                	add	a5,a5,a4
    5c40:	4390                	lw	a2,0(a5)
    5c42:	43d4                	lw	a3,4(a5)
    5c44:	a49fb0ef          	jal	168c <__muldf3>
    5c48:	84aa                	mv	s1,a0
    5c4a:	855e                	mv	a0,s7
    5c4c:	842e                	mv	s0,a1
    5c4e:	d18fc0ef          	jal	2166 <__floatunsidf>
    5c52:	862a                	mv	a2,a0
    5c54:	86ae                	mv	a3,a1
    5c56:	8526                	mv	a0,s1
    5c58:	85a2                	mv	a1,s0
    5c5a:	f01fa0ef          	jal	b5a <__adddf3>
    5c5e:	47bd                	li	a5,15
    5c60:	84aa                	mv	s1,a0
    5c62:	842e                	mv	s0,a1
    5c64:	fbb7d2e3          	bge	a5,s11,5c08 <_strtod_l+0x450>
    5c68:	41ad8d33          	sub	s10,s11,s10
    5c6c:	9d5a                	add	s10,s10,s6
    5c6e:	17a05563          	blez	s10,5dd8 <_strtod_l+0x620>
    5c72:	00fd7793          	and	a5,s10,15
    5c76:	cf91                	beqz	a5,5c92 <_strtod_l+0x4da>
    5c78:	6729                	lui	a4,0xa
    5c7a:	1b070713          	add	a4,a4,432 # a1b0 <__mprec_tens>
    5c7e:	078e                	sll	a5,a5,0x3
    5c80:	97ba                	add	a5,a5,a4
    5c82:	4388                	lw	a0,0(a5)
    5c84:	43cc                	lw	a1,4(a5)
    5c86:	8626                	mv	a2,s1
    5c88:	86a2                	mv	a3,s0
    5c8a:	a03fb0ef          	jal	168c <__muldf3>
    5c8e:	84aa                	mv	s1,a0
    5c90:	842e                	mv	s0,a1
    5c92:	ff0d7d13          	and	s10,s10,-16
    5c96:	100d0763          	beqz	s10,5da4 <_strtod_l+0x5ec>
    5c9a:	13400793          	li	a5,308
    5c9e:	0ba7d563          	bge	a5,s10,5d48 <_strtod_l+0x590>
    5ca2:	4a81                	li	s5,0
    5ca4:	4981                	li	s3,0
    5ca6:	4901                	li	s2,0
    5ca8:	4a01                	li	s4,0
    5caa:	4722                	lw	a4,8(sp)
    5cac:	02200793          	li	a5,34
    5cb0:	7ff00437          	lui	s0,0x7ff00
    5cb4:	c31c                	sw	a5,0(a4)
    5cb6:	4481                	li	s1,0
    5cb8:	ba0907e3          	beqz	s2,5866 <_strtod_l+0xae>
    5cbc:	5586                	lw	a1,96(sp)
    5cbe:	4522                	lw	a0,8(sp)
    5cc0:	4e6020ef          	jal	81a6 <_Bfree>
    5cc4:	4522                	lw	a0,8(sp)
    5cc6:	85d2                	mv	a1,s4
    5cc8:	4de020ef          	jal	81a6 <_Bfree>
    5ccc:	4522                	lw	a0,8(sp)
    5cce:	85ce                	mv	a1,s3
    5cd0:	4d6020ef          	jal	81a6 <_Bfree>
    5cd4:	4522                	lw	a0,8(sp)
    5cd6:	85ca                	mv	a1,s2
    5cd8:	4ce020ef          	jal	81a6 <_Bfree>
    5cdc:	4522                	lw	a0,8(sp)
    5cde:	85d6                	mv	a1,s5
    5ce0:	4c6020ef          	jal	81a6 <_Bfree>
    5ce4:	b649                	j	5866 <_strtod_l+0xae>
    5ce6:	02500793          	li	a5,37
    5cea:	41b787b3          	sub	a5,a5,s11
    5cee:	f767cde3          	blt	a5,s6,5c68 <_strtod_l+0x4b0>
    5cf2:	493d                	li	s2,15
    5cf4:	41b90933          	sub	s2,s2,s11
    5cf8:	69a9                	lui	s3,0xa
    5cfa:	00391793          	sll	a5,s2,0x3
    5cfe:	1b098993          	add	s3,s3,432 # a1b0 <__mprec_tens>
    5d02:	97ce                	add	a5,a5,s3
    5d04:	4388                	lw	a0,0(a5)
    5d06:	43cc                	lw	a1,4(a5)
    5d08:	412b0933          	sub	s2,s6,s2
    5d0c:	8626                	mv	a2,s1
    5d0e:	86a2                	mv	a3,s0
    5d10:	090e                	sll	s2,s2,0x3
    5d12:	97bfb0ef          	jal	168c <__muldf3>
    5d16:	994e                	add	s2,s2,s3
    5d18:	00092603          	lw	a2,0(s2)
    5d1c:	00492683          	lw	a3,4(s2)
    5d20:	b731                	j	5c2c <_strtod_l+0x474>
    5d22:	57a9                	li	a5,-22
    5d24:	f4fb42e3          	blt	s6,a5,5c68 <_strtod_l+0x4b0>
    5d28:	413a09b3          	sub	s3,s4,s3
    5d2c:	67a9                	lui	a5,0xa
    5d2e:	1b078793          	add	a5,a5,432 # a1b0 <__mprec_tens>
    5d32:	098e                	sll	s3,s3,0x3
    5d34:	99be                	add	s3,s3,a5
    5d36:	0009a603          	lw	a2,0(s3)
    5d3a:	0049a683          	lw	a3,4(s3)
    5d3e:	8526                	mv	a0,s1
    5d40:	85a2                	mv	a1,s0
    5d42:	c0afb0ef          	jal	114c <__divdf3>
    5d46:	bd61                	j	5bde <_strtod_l+0x426>
    5d48:	6729                	lui	a4,0xa
    5d4a:	18870e13          	add	t3,a4,392 # a188 <__mprec_bigtens>
    5d4e:	18870b93          	add	s7,a4,392
    5d52:	404d5d13          	sra	s10,s10,0x4
    5d56:	87a6                	mv	a5,s1
    5d58:	85a2                	mv	a1,s0
    5d5a:	4681                	li	a3,0
    5d5c:	4901                	li	s2,0
    5d5e:	4705                	li	a4,1
    5d60:	05a74463          	blt	a4,s10,5da8 <_strtod_l+0x5f0>
    5d64:	c299                	beqz	a3,5d6a <_strtod_l+0x5b2>
    5d66:	84be                	mv	s1,a5
    5d68:	842e                	mv	s0,a1
    5d6a:	00391793          	sll	a5,s2,0x3
    5d6e:	00fb8733          	add	a4,s7,a5
    5d72:	4308                	lw	a0,0(a4)
    5d74:	434c                	lw	a1,4(a4)
    5d76:	fcb007b7          	lui	a5,0xfcb00
    5d7a:	97a2                	add	a5,a5,s0
    5d7c:	8626                	mv	a2,s1
    5d7e:	86be                	mv	a3,a5
    5d80:	90dfb0ef          	jal	168c <__muldf3>
    5d84:	7ff007b7          	lui	a5,0x7ff00
    5d88:	8fed                	and	a5,a5,a1
    5d8a:	7ca00737          	lui	a4,0x7ca00
    5d8e:	84aa                	mv	s1,a0
    5d90:	f0f769e3          	bltu	a4,a5,5ca2 <_strtod_l+0x4ea>
    5d94:	7c900737          	lui	a4,0x7c900
    5d98:	02f77c63          	bgeu	a4,a5,5dd0 <_strtod_l+0x618>
    5d9c:	7ff00437          	lui	s0,0x7ff00
    5da0:	147d                	add	s0,s0,-1 # 7fefffff <__share_mem_end__+0x7ed7ffff>
    5da2:	54fd                	li	s1,-1
    5da4:	4b81                	li	s7,0
    5da6:	a8dd                	j	5e9c <_strtod_l+0x6e4>
    5da8:	001d7613          	and	a2,s10,1
    5dac:	ce09                	beqz	a2,5dc6 <_strtod_l+0x60e>
    5dae:	004e2683          	lw	a3,4(t3)
    5db2:	000e2603          	lw	a2,0(t3)
    5db6:	853e                	mv	a0,a5
    5db8:	c872                	sw	t3,16(sp)
    5dba:	8d3fb0ef          	jal	168c <__muldf3>
    5dbe:	4e42                	lw	t3,16(sp)
    5dc0:	87aa                	mv	a5,a0
    5dc2:	4685                	li	a3,1
    5dc4:	4705                	li	a4,1
    5dc6:	0905                	add	s2,s2,1
    5dc8:	401d5d13          	sra	s10,s10,0x1
    5dcc:	0e21                	add	t3,t3,8
    5dce:	bf49                	j	5d60 <_strtod_l+0x5a8>
    5dd0:	03500437          	lui	s0,0x3500
    5dd4:	942e                	add	s0,s0,a1
    5dd6:	b7f9                	j	5da4 <_strtod_l+0x5ec>
    5dd8:	fc0d06e3          	beqz	s10,5da4 <_strtod_l+0x5ec>
    5ddc:	41a00d33          	neg	s10,s10
    5de0:	00fd7793          	and	a5,s10,15
    5de4:	cf91                	beqz	a5,5e00 <_strtod_l+0x648>
    5de6:	6729                	lui	a4,0xa
    5de8:	1b070713          	add	a4,a4,432 # a1b0 <__mprec_tens>
    5dec:	078e                	sll	a5,a5,0x3
    5dee:	97ba                	add	a5,a5,a4
    5df0:	4390                	lw	a2,0(a5)
    5df2:	43d4                	lw	a3,4(a5)
    5df4:	8526                	mv	a0,s1
    5df6:	85a2                	mv	a1,s0
    5df8:	b54fb0ef          	jal	114c <__divdf3>
    5dfc:	84aa                	mv	s1,a0
    5dfe:	842e                	mv	s0,a1
    5e00:	404d5d13          	sra	s10,s10,0x4
    5e04:	fa0d00e3          	beqz	s10,5da4 <_strtod_l+0x5ec>
    5e08:	47fd                	li	a5,31
    5e0a:	01a7dd63          	bge	a5,s10,5e24 <_strtod_l+0x66c>
    5e0e:	4a81                	li	s5,0
    5e10:	4981                	li	s3,0
    5e12:	4901                	li	s2,0
    5e14:	4a01                	li	s4,0
    5e16:	4722                	lw	a4,8(sp)
    5e18:	02200793          	li	a5,34
    5e1c:	4481                	li	s1,0
    5e1e:	4401                	li	s0,0
    5e20:	c31c                	sw	a5,0(a4)
    5e22:	bd59                	j	5cb8 <_strtod_l+0x500>
    5e24:	010d7b93          	and	s7,s10,16
    5e28:	000b8463          	beqz	s7,5e30 <_strtod_l+0x678>
    5e2c:	06a00b93          	li	s7,106
    5e30:	6729                	lui	a4,0xa
    5e32:	87a6                	mv	a5,s1
    5e34:	85a2                	mv	a1,s0
    5e36:	fe070913          	add	s2,a4,-32 # 9fe0 <tinytens>
    5e3a:	4681                	li	a3,0
    5e3c:	001d7613          	and	a2,s10,1
    5e40:	ca11                	beqz	a2,5e54 <_strtod_l+0x69c>
    5e42:	00492683          	lw	a3,4(s2)
    5e46:	00092603          	lw	a2,0(s2)
    5e4a:	853e                	mv	a0,a5
    5e4c:	841fb0ef          	jal	168c <__muldf3>
    5e50:	87aa                	mv	a5,a0
    5e52:	4685                	li	a3,1
    5e54:	401d5d13          	sra	s10,s10,0x1
    5e58:	0921                	add	s2,s2,8
    5e5a:	fe0d11e3          	bnez	s10,5e3c <_strtod_l+0x684>
    5e5e:	c299                	beqz	a3,5e64 <_strtod_l+0x6ac>
    5e60:	84be                	mv	s1,a5
    5e62:	842e                	mv	s0,a1
    5e64:	020b8563          	beqz	s7,5e8e <_strtod_l+0x6d6>
    5e68:	01445713          	srl	a4,s0,0x14
    5e6c:	7ff77713          	and	a4,a4,2047
    5e70:	06b00793          	li	a5,107
    5e74:	8f99                	sub	a5,a5,a4
    5e76:	00f05c63          	blez	a5,5e8e <_strtod_l+0x6d6>
    5e7a:	46fd                	li	a3,31
    5e7c:	0cf6dc63          	bge	a3,a5,5f54 <_strtod_l+0x79c>
    5e80:	03400693          	li	a3,52
    5e84:	4481                	li	s1,0
    5e86:	0af6de63          	bge	a3,a5,5f42 <_strtod_l+0x78a>
    5e8a:	03700437          	lui	s0,0x3700
    5e8e:	4601                	li	a2,0
    5e90:	4681                	li	a3,0
    5e92:	8526                	mv	a0,s1
    5e94:	85a2                	mv	a1,s0
    5e96:	bcafc0ef          	jal	2260 <__eqdf2>
    5e9a:	d935                	beqz	a0,5e0e <_strtod_l+0x656>
    5e9c:	4522                	lw	a0,8(sp)
    5e9e:	8756                	mv	a4,s5
    5ea0:	86ee                	mv	a3,s11
    5ea2:	8662                	mv	a2,s8
    5ea4:	85e6                	mv	a1,s9
    5ea6:	416020ef          	jal	82bc <__s2b>
    5eaa:	892a                	mv	s2,a0
    5eac:	de050be3          	beqz	a0,5ca2 <_strtod_l+0x4ea>
    5eb0:	41fb5793          	sra	a5,s6,0x1f
    5eb4:	413a0a33          	sub	s4,s4,s3
    5eb8:	00fa7a33          	and	s4,s4,a5
    5ebc:	ce52                	sw	s4,28(sp)
    5ebe:	cc5a                	sw	s6,24(sp)
    5ec0:	000b5363          	bgez	s6,5ec6 <_strtod_l+0x70e>
    5ec4:	cc02                	sw	zero,24(sp)
    5ec6:	00c90793          	add	a5,s2,12
    5eca:	c0be                	sw	a5,64(sp)
    5ecc:	67a9                	lui	a5,0xa
    5ece:	29c7a803          	lw	a6,668(a5) # a29c <_global_impure_ptr+0x24>
    5ed2:	2987a783          	lw	a5,664(a5)
    5ed6:	4a81                	li	s5,0
    5ed8:	d642                	sw	a6,44(sp)
    5eda:	d43e                	sw	a5,40(sp)
    5edc:	67a9                	lui	a5,0xa
    5ede:	28c7a803          	lw	a6,652(a5) # a28c <_global_impure_ptr+0x14>
    5ee2:	2887a783          	lw	a5,648(a5)
    5ee6:	4981                	li	s3,0
    5ee8:	da42                	sw	a6,52(sp)
    5eea:	d83e                	sw	a5,48(sp)
    5eec:	67a9                	lui	a5,0xa
    5eee:	2a47a803          	lw	a6,676(a5) # a2a4 <_global_impure_ptr+0x2c>
    5ef2:	2a07a783          	lw	a5,672(a5)
    5ef6:	de42                	sw	a6,60(sp)
    5ef8:	dc3e                	sw	a5,56(sp)
    5efa:	00492583          	lw	a1,4(s2)
    5efe:	4522                	lw	a0,8(sp)
    5f00:	1fc020ef          	jal	80fc <_Balloc>
    5f04:	8a2a                	mv	s4,a0
    5f06:	da0502e3          	beqz	a0,5caa <_strtod_l+0x4f2>
    5f0a:	01092603          	lw	a2,16(s2)
    5f0e:	4586                	lw	a1,64(sp)
    5f10:	0531                	add	a0,a0,12
    5f12:	0609                	add	a2,a2,2
    5f14:	060a                	sll	a2,a2,0x2
    5f16:	afefc0ef          	jal	2214 <memcpy>
    5f1a:	4522                	lw	a0,8(sp)
    5f1c:	10b8                	add	a4,sp,104
    5f1e:	10d4                	add	a3,sp,100
    5f20:	8622                	mv	a2,s0
    5f22:	85a6                	mv	a1,s1
    5f24:	c826                	sw	s1,16(sp)
    5f26:	ca22                	sw	s0,20(sp)
    5f28:	30f020ef          	jal	8a36 <__d2b>
    5f2c:	d0aa                	sw	a0,96(sp)
    5f2e:	d6050ee3          	beqz	a0,5caa <_strtod_l+0x4f2>
    5f32:	4522                	lw	a0,8(sp)
    5f34:	4585                	li	a1,1
    5f36:	4f4020ef          	jal	842a <__i2b>
    5f3a:	89aa                	mv	s3,a0
    5f3c:	e10d                	bnez	a0,5f5e <_strtod_l+0x7a6>
    5f3e:	4981                	li	s3,0
    5f40:	b3ad                	j	5caa <_strtod_l+0x4f2>
    5f42:	04b00793          	li	a5,75
    5f46:	40e78733          	sub	a4,a5,a4
    5f4a:	57fd                	li	a5,-1
    5f4c:	00e797b3          	sll	a5,a5,a4
    5f50:	8c7d                	and	s0,s0,a5
    5f52:	bf35                	j	5e8e <_strtod_l+0x6d6>
    5f54:	577d                	li	a4,-1
    5f56:	00f717b3          	sll	a5,a4,a5
    5f5a:	8cfd                	and	s1,s1,a5
    5f5c:	bf0d                	j	5e8e <_strtod_l+0x6d6>
    5f5e:	5796                	lw	a5,100(sp)
    5f60:	1607ca63          	bltz	a5,60d4 <_strtod_l+0x91c>
    5f64:	4772                	lw	a4,28(sp)
    5f66:	4c62                	lw	s8,24(sp)
    5f68:	00e78d33          	add	s10,a5,a4
    5f6c:	56a6                	lw	a3,104(sp)
    5f6e:	417787b3          	sub	a5,a5,s7
    5f72:	03600713          	li	a4,54
    5f76:	97b6                	add	a5,a5,a3
    5f78:	8f15                	sub	a4,a4,a3
    5f7a:	17fd                	add	a5,a5,-1
    5f7c:	c0200693          	li	a3,-1022
    5f80:	16d7d963          	bge	a5,a3,60f2 <_strtod_l+0x93a>
    5f84:	8e9d                	sub	a3,a3,a5
    5f86:	467d                	li	a2,31
    5f88:	8f15                	sub	a4,a4,a3
    5f8a:	14d64a63          	blt	a2,a3,60de <_strtod_l+0x926>
    5f8e:	4d85                	li	s11,1
    5f90:	00dd97b3          	sll	a5,s11,a3
    5f94:	d03e                	sw	a5,32(sp)
    5f96:	4c81                	li	s9,0
    5f98:	9c3a                	add	s8,s8,a4
    5f9a:	00ed0db3          	add	s11,s10,a4
    5f9e:	9c5e                	add	s8,s8,s7
    5fa0:	87ea                	mv	a5,s10
    5fa2:	01add363          	bge	s11,s10,5fa8 <_strtod_l+0x7f0>
    5fa6:	87ee                	mv	a5,s11
    5fa8:	00fc5363          	bge	s8,a5,5fae <_strtod_l+0x7f6>
    5fac:	87e2                	mv	a5,s8
    5fae:	00f05863          	blez	a5,5fbe <_strtod_l+0x806>
    5fb2:	40fd8db3          	sub	s11,s11,a5
    5fb6:	40fc0c33          	sub	s8,s8,a5
    5fba:	40fd0d33          	sub	s10,s10,a5
    5fbe:	47f2                	lw	a5,28(sp)
    5fc0:	02f05763          	blez	a5,5fee <_strtod_l+0x836>
    5fc4:	4522                	lw	a0,8(sp)
    5fc6:	85ce                	mv	a1,s3
    5fc8:	863e                	mv	a2,a5
    5fca:	60c020ef          	jal	85d6 <__pow5mult>
    5fce:	89aa                	mv	s3,a0
    5fd0:	d53d                	beqz	a0,5f3e <_strtod_l+0x786>
    5fd2:	85aa                	mv	a1,a0
    5fd4:	5606                	lw	a2,96(sp)
    5fd6:	4522                	lw	a0,8(sp)
    5fd8:	486020ef          	jal	845e <__multiply>
    5fdc:	c2aa                	sw	a0,68(sp)
    5fde:	cc0506e3          	beqz	a0,5caa <_strtod_l+0x4f2>
    5fe2:	5586                	lw	a1,96(sp)
    5fe4:	4522                	lw	a0,8(sp)
    5fe6:	1c0020ef          	jal	81a6 <_Bfree>
    5fea:	4796                	lw	a5,68(sp)
    5fec:	d0be                	sw	a5,96(sp)
    5fee:	11b04463          	bgtz	s11,60f6 <_strtod_l+0x93e>
    5ff2:	01605a63          	blez	s6,6006 <_strtod_l+0x84e>
    5ff6:	4662                	lw	a2,24(sp)
    5ff8:	4522                	lw	a0,8(sp)
    5ffa:	85d2                	mv	a1,s4
    5ffc:	5da020ef          	jal	85d6 <__pow5mult>
    6000:	8a2a                	mv	s4,a0
    6002:	ca0503e3          	beqz	a0,5ca8 <_strtod_l+0x4f0>
    6006:	01805a63          	blez	s8,601a <_strtod_l+0x862>
    600a:	4522                	lw	a0,8(sp)
    600c:	85d2                	mv	a1,s4
    600e:	8662                	mv	a2,s8
    6010:	69a020ef          	jal	86aa <__lshift>
    6014:	8a2a                	mv	s4,a0
    6016:	c80509e3          	beqz	a0,5ca8 <_strtod_l+0x4f0>
    601a:	01a05a63          	blez	s10,602e <_strtod_l+0x876>
    601e:	4522                	lw	a0,8(sp)
    6020:	85ce                	mv	a1,s3
    6022:	866a                	mv	a2,s10
    6024:	686020ef          	jal	86aa <__lshift>
    6028:	89aa                	mv	s3,a0
    602a:	c80500e3          	beqz	a0,5caa <_strtod_l+0x4f2>
    602e:	5586                	lw	a1,96(sp)
    6030:	4522                	lw	a0,8(sp)
    6032:	8652                	mv	a2,s4
    6034:	7a6020ef          	jal	87da <__mdiff>
    6038:	8aaa                	mv	s5,a0
    603a:	c60508e3          	beqz	a0,5caa <_strtod_l+0x4f2>
    603e:	00c52c03          	lw	s8,12(a0)
    6042:	85ce                	mv	a1,s3
    6044:	00052623          	sw	zero,12(a0)
    6048:	75c020ef          	jal	87a4 <__mcmp>
    604c:	0a055e63          	bgez	a0,6108 <_strtod_l+0x950>
    6050:	009c6c33          	or	s8,s8,s1
    6054:	100c1663          	bnez	s8,6160 <_strtod_l+0x9a8>
    6058:	00c41793          	sll	a5,s0,0xc
    605c:	10079263          	bnez	a5,6160 <_strtod_l+0x9a8>
    6060:	7ff007b7          	lui	a5,0x7ff00
    6064:	8fe1                	and	a5,a5,s0
    6066:	06b00737          	lui	a4,0x6b00
    606a:	0ef77b63          	bgeu	a4,a5,6160 <_strtod_l+0x9a8>
    606e:	014aa783          	lw	a5,20(s5)
    6072:	e791                	bnez	a5,607e <_strtod_l+0x8c6>
    6074:	010aa703          	lw	a4,16(s5)
    6078:	4785                	li	a5,1
    607a:	0ee7d363          	bge	a5,a4,6160 <_strtod_l+0x9a8>
    607e:	4522                	lw	a0,8(sp)
    6080:	85d6                	mv	a1,s5
    6082:	4605                	li	a2,1
    6084:	626020ef          	jal	86aa <__lshift>
    6088:	85ce                	mv	a1,s3
    608a:	8aaa                	mv	s5,a0
    608c:	718020ef          	jal	87a4 <__mcmp>
    6090:	0ca05863          	blez	a0,6160 <_strtod_l+0x9a8>
    6094:	7ff007b7          	lui	a5,0x7ff00
    6098:	8fe1                	and	a5,a5,s0
    609a:	0e0b8e63          	beqz	s7,6196 <_strtod_l+0x9de>
    609e:	06b00737          	lui	a4,0x6b00
    60a2:	0ef76a63          	bltu	a4,a5,6196 <_strtod_l+0x9de>
    60a6:	03700737          	lui	a4,0x3700
    60aa:	d6f776e3          	bgeu	a4,a5,5e16 <_strtod_l+0x65e>
    60ae:	67a9                	lui	a5,0xa
    60b0:	2c07a603          	lw	a2,704(a5) # a2c0 <_global_impure_ptr+0x48>
    60b4:	2c47a683          	lw	a3,708(a5)
    60b8:	8526                	mv	a0,s1
    60ba:	85a2                	mv	a1,s0
    60bc:	dd0fb0ef          	jal	168c <__muldf3>
    60c0:	842e                	mv	s0,a1
    60c2:	8dc9                	or	a1,a1,a0
    60c4:	84aa                	mv	s1,a0
    60c6:	be059be3          	bnez	a1,5cbc <_strtod_l+0x504>
    60ca:	4722                	lw	a4,8(sp)
    60cc:	02200793          	li	a5,34
    60d0:	c31c                	sw	a5,0(a4)
    60d2:	b6ed                	j	5cbc <_strtod_l+0x504>
    60d4:	4762                	lw	a4,24(sp)
    60d6:	4d72                	lw	s10,28(sp)
    60d8:	40f70c33          	sub	s8,a4,a5
    60dc:	bd41                	j	5f6c <_strtod_l+0x7b4>
    60de:	be200693          	li	a3,-1054
    60e2:	40f687b3          	sub	a5,a3,a5
    60e6:	4c85                	li	s9,1
    60e8:	00fc9cb3          	sll	s9,s9,a5
    60ec:	4785                	li	a5,1
    60ee:	d03e                	sw	a5,32(sp)
    60f0:	b565                	j	5f98 <_strtod_l+0x7e0>
    60f2:	4c81                	li	s9,0
    60f4:	bfe5                	j	60ec <_strtod_l+0x934>
    60f6:	5586                	lw	a1,96(sp)
    60f8:	4522                	lw	a0,8(sp)
    60fa:	866e                	mv	a2,s11
    60fc:	5ae020ef          	jal	86aa <__lshift>
    6100:	d0aa                	sw	a0,96(sp)
    6102:	ee0518e3          	bnez	a0,5ff2 <_strtod_l+0x83a>
    6106:	b655                	j	5caa <_strtod_l+0x4f2>
    6108:	e571                	bnez	a0,61d4 <_strtod_l+0xa1c>
    610a:	00100737          	lui	a4,0x100
    610e:	177d                	add	a4,a4,-1 # fffff <_stack+0x77fff>
    6110:	00e477b3          	and	a5,s0,a4
    6114:	040c0963          	beqz	s8,6166 <_strtod_l+0x9ae>
    6118:	04e79963          	bne	a5,a4,616a <_strtod_l+0x9b2>
    611c:	577d                	li	a4,-1
    611e:	020b8063          	beqz	s7,613e <_strtod_l+0x986>
    6122:	7ff007b7          	lui	a5,0x7ff00
    6126:	8fe1                	and	a5,a5,s0
    6128:	06a006b7          	lui	a3,0x6a00
    612c:	00f6e963          	bltu	a3,a5,613e <_strtod_l+0x986>
    6130:	83d1                	srl	a5,a5,0x14
    6132:	06b00693          	li	a3,107
    6136:	40f687b3          	sub	a5,a3,a5
    613a:	00f71733          	sll	a4,a4,a5
    613e:	02e49663          	bne	s1,a4,616a <_strtod_l+0x9b2>
    6142:	7ff007b7          	lui	a5,0x7ff00
    6146:	17fd                	add	a5,a5,-1 # 7fefffff <__share_mem_end__+0x7ed7ffff>
    6148:	00f41563          	bne	s0,a5,6152 <_strtod_l+0x99a>
    614c:	57fd                	li	a5,-1
    614e:	b4f48ee3          	beq	s1,a5,5caa <_strtod_l+0x4f2>
    6152:	7ff007b7          	lui	a5,0x7ff00
    6156:	8fe1                	and	a5,a5,s0
    6158:	00100437          	lui	s0,0x100
    615c:	943e                	add	s0,s0,a5
    615e:	4481                	li	s1,0
    6160:	f40b97e3          	bnez	s7,60ae <_strtod_l+0x8f6>
    6164:	bea1                	j	5cbc <_strtod_l+0x504>
    6166:	8fc5                	or	a5,a5,s1
    6168:	d795                	beqz	a5,6094 <_strtod_l+0x8dc>
    616a:	020c8f63          	beqz	s9,61a8 <_strtod_l+0x9f0>
    616e:	008cfcb3          	and	s9,s9,s0
    6172:	fe0c87e3          	beqz	s9,6160 <_strtod_l+0x9a8>
    6176:	865e                	mv	a2,s7
    6178:	8526                	mv	a0,s1
    617a:	85a2                	mv	a1,s0
    617c:	020c0c63          	beqz	s8,61b4 <_strtod_l+0x9fc>
    6180:	de8ff0ef          	jal	5768 <sulp>
    6184:	862a                	mv	a2,a0
    6186:	86ae                	mv	a3,a1
    6188:	4542                	lw	a0,16(sp)
    618a:	45d2                	lw	a1,20(sp)
    618c:	9cffa0ef          	jal	b5a <__adddf3>
    6190:	84aa                	mv	s1,a0
    6192:	842e                	mv	s0,a1
    6194:	b7f1                	j	6160 <_strtod_l+0x9a8>
    6196:	fff00737          	lui	a4,0xfff00
    619a:	00100437          	lui	s0,0x100
    619e:	97ba                	add	a5,a5,a4
    61a0:	147d                	add	s0,s0,-1 # fffff <_stack+0x77fff>
    61a2:	8c5d                	or	s0,s0,a5
    61a4:	54fd                	li	s1,-1
    61a6:	bf6d                	j	6160 <_strtod_l+0x9a8>
    61a8:	5782                	lw	a5,32(sp)
    61aa:	0097fdb3          	and	s11,a5,s1
    61ae:	fa0d89e3          	beqz	s11,6160 <_strtod_l+0x9a8>
    61b2:	b7d1                	j	6176 <_strtod_l+0x9be>
    61b4:	db4ff0ef          	jal	5768 <sulp>
    61b8:	862a                	mv	a2,a0
    61ba:	86ae                	mv	a3,a1
    61bc:	4542                	lw	a0,16(sp)
    61be:	45d2                	lw	a1,20(sp)
    61c0:	937fb0ef          	jal	1af6 <__subdf3>
    61c4:	4601                	li	a2,0
    61c6:	4681                	li	a3,0
    61c8:	84aa                	mv	s1,a0
    61ca:	842e                	mv	s0,a1
    61cc:	894fc0ef          	jal	2260 <__eqdf2>
    61d0:	f941                	bnez	a0,6160 <_strtod_l+0x9a8>
    61d2:	b191                	j	5e16 <_strtod_l+0x65e>
    61d4:	85ce                	mv	a1,s3
    61d6:	8556                	mv	a0,s5
    61d8:	13b020ef          	jal	8b12 <__ratio>
    61dc:	5622                	lw	a2,40(sp)
    61de:	56b2                	lw	a3,44(sp)
    61e0:	8d2a                	mv	s10,a0
    61e2:	8cae                	mv	s9,a1
    61e4:	980fc0ef          	jal	2364 <__ledf2>
    61e8:	0ea04963          	bgtz	a0,62da <_strtod_l+0xb22>
    61ec:	100c1863          	bnez	s8,62fc <_strtod_l+0xb44>
    61f0:	e8e1                	bnez	s1,62c0 <_strtod_l+0xb08>
    61f2:	00c41793          	sll	a5,s0,0xc
    61f6:	ebf1                	bnez	a5,62ca <_strtod_l+0xb12>
    61f8:	67a9                	lui	a5,0xa
    61fa:	2907a603          	lw	a2,656(a5) # a290 <_global_impure_ptr+0x18>
    61fe:	2947a683          	lw	a3,660(a5)
    6202:	856a                	mv	a0,s10
    6204:	85e6                	mv	a1,s9
    6206:	95efc0ef          	jal	2364 <__ledf2>
    620a:	0c054463          	bltz	a0,62d2 <_strtod_l+0xb1a>
    620e:	67a9                	lui	a5,0xa
    6210:	2887a603          	lw	a2,648(a5) # a288 <_global_impure_ptr+0x10>
    6214:	28c7a683          	lw	a3,652(a5)
    6218:	856a                	mv	a0,s10
    621a:	85e6                	mv	a1,s9
    621c:	c70fb0ef          	jal	168c <__muldf3>
    6220:	87aa                	mv	a5,a0
    6222:	8dae                	mv	s11,a1
    6224:	80000d37          	lui	s10,0x80000
    6228:	873e                	mv	a4,a5
    622a:	01bd4d33          	xor	s10,s10,s11
    622e:	7ff008b7          	lui	a7,0x7ff00
    6232:	01147cb3          	and	s9,s0,a7
    6236:	7fe006b7          	lui	a3,0x7fe00
    623a:	833a                	mv	t1,a4
    623c:	886a                	mv	a6,s10
    623e:	12dc9b63          	bne	s9,a3,6374 <_strtod_l+0xbbc>
    6242:	fcb00837          	lui	a6,0xfcb00
    6246:	9822                	add	a6,a6,s0
    6248:	85c2                	mv	a1,a6
    624a:	8526                	mv	a0,s1
    624c:	c4be                	sw	a5,72(sp)
    624e:	d042                	sw	a6,32(sp)
    6250:	c6ba                	sw	a4,76(sp)
    6252:	c2a6                	sw	s1,68(sp)
    6254:	6e8020ef          	jal	893c <__ulp>
    6258:	4736                	lw	a4,76(sp)
    625a:	86ea                	mv	a3,s10
    625c:	863a                	mv	a2,a4
    625e:	c2efb0ef          	jal	168c <__muldf3>
    6262:	4316                	lw	t1,68(sp)
    6264:	5802                	lw	a6,32(sp)
    6266:	861a                	mv	a2,t1
    6268:	86c2                	mv	a3,a6
    626a:	8f1fa0ef          	jal	b5a <__adddf3>
    626e:	7ff008b7          	lui	a7,0x7ff00
    6272:	00b8f8b3          	and	a7,a7,a1
    6276:	7ca00737          	lui	a4,0x7ca00
    627a:	47a6                	lw	a5,72(sp)
    627c:	84aa                	mv	s1,a0
    627e:	08e8e663          	bltu	a7,a4,630a <_strtod_l+0xb52>
    6282:	4752                	lw	a4,20(sp)
    6284:	7ff007b7          	lui	a5,0x7ff00
    6288:	17fd                	add	a5,a5,-1 # 7fefffff <__share_mem_end__+0x7ed7ffff>
    628a:	00e79663          	bne	a5,a4,6296 <_strtod_l+0xade>
    628e:	4742                	lw	a4,16(sp)
    6290:	57fd                	li	a5,-1
    6292:	a0e78ce3          	beq	a5,a4,5caa <_strtod_l+0x4f2>
    6296:	7ff00437          	lui	s0,0x7ff00
    629a:	147d                	add	s0,s0,-1 # 7fefffff <__share_mem_end__+0x7ed7ffff>
    629c:	54fd                	li	s1,-1
    629e:	5586                	lw	a1,96(sp)
    62a0:	4522                	lw	a0,8(sp)
    62a2:	705010ef          	jal	81a6 <_Bfree>
    62a6:	4522                	lw	a0,8(sp)
    62a8:	85d2                	mv	a1,s4
    62aa:	6fd010ef          	jal	81a6 <_Bfree>
    62ae:	4522                	lw	a0,8(sp)
    62b0:	85ce                	mv	a1,s3
    62b2:	6f5010ef          	jal	81a6 <_Bfree>
    62b6:	4522                	lw	a0,8(sp)
    62b8:	85d6                	mv	a1,s5
    62ba:	6ed010ef          	jal	81a6 <_Bfree>
    62be:	b935                	j	5efa <_strtod_l+0x742>
    62c0:	4785                	li	a5,1
    62c2:	00f49463          	bne	s1,a5,62ca <_strtod_l+0xb12>
    62c6:	b40408e3          	beqz	s0,5e16 <_strtod_l+0x65e>
    62ca:	4701                	li	a4,0
    62cc:	bff00d37          	lui	s10,0xbff00
    62d0:	a80d                	j	6302 <_strtod_l+0xb4a>
    62d2:	4781                	li	a5,0
    62d4:	3fe00db7          	lui	s11,0x3fe00
    62d8:	b7b1                	j	6224 <_strtod_l+0xa6c>
    62da:	5642                	lw	a2,48(sp)
    62dc:	56d2                	lw	a3,52(sp)
    62de:	856a                	mv	a0,s10
    62e0:	85e6                	mv	a1,s9
    62e2:	baafb0ef          	jal	168c <__muldf3>
    62e6:	872a                	mv	a4,a0
    62e8:	8d2e                	mv	s10,a1
    62ea:	87aa                	mv	a5,a0
    62ec:	8dae                	mv	s11,a1
    62ee:	f40c10e3          	bnez	s8,622e <_strtod_l+0xa76>
    62f2:	800006b7          	lui	a3,0x80000
    62f6:	00b6cd33          	xor	s10,a3,a1
    62fa:	bf15                	j	622e <_strtod_l+0xa76>
    62fc:	4701                	li	a4,0
    62fe:	3ff00d37          	lui	s10,0x3ff00
    6302:	4781                	li	a5,0
    6304:	3ff00db7          	lui	s11,0x3ff00
    6308:	b71d                	j	622e <_strtod_l+0xa76>
    630a:	03500437          	lui	s0,0x3500
    630e:	942e                	add	s0,s0,a1
    6310:	f80b97e3          	bnez	s7,629e <_strtod_l+0xae6>
    6314:	7ff00737          	lui	a4,0x7ff00
    6318:	8f61                	and	a4,a4,s0
    631a:	f8ec92e3          	bne	s9,a4,629e <_strtod_l+0xae6>
    631e:	853e                	mv	a0,a5
    6320:	85ee                	mv	a1,s11
    6322:	8d3e                	mv	s10,a5
    6324:	9dcfc0ef          	jal	2500 <__fixdfdi>
    6328:	a70fc0ef          	jal	2598 <__floatdidf>
    632c:	862a                	mv	a2,a0
    632e:	86ae                	mv	a3,a1
    6330:	856a                	mv	a0,s10
    6332:	85ee                	mv	a1,s11
    6334:	fc2fb0ef          	jal	1af6 <__subdf3>
    6338:	00c41793          	sll	a5,s0,0xc
    633c:	83b1                	srl	a5,a5,0xc
    633e:	8fc5                	or	a5,a5,s1
    6340:	0187e7b3          	or	a5,a5,s8
    6344:	8d2a                	mv	s10,a0
    6346:	8cae                	mv	s9,a1
    6348:	c7d5                	beqz	a5,63f4 <_strtod_l+0xc3c>
    634a:	67a9                	lui	a5,0xa
    634c:	2a87a603          	lw	a2,680(a5) # a2a8 <_global_impure_ptr+0x30>
    6350:	2ac7a683          	lw	a3,684(a5)
    6354:	810fc0ef          	jal	2364 <__ledf2>
    6358:	960542e3          	bltz	a0,5cbc <_strtod_l+0x504>
    635c:	67a9                	lui	a5,0xa
    635e:	2b07a603          	lw	a2,688(a5) # a2b0 <_global_impure_ptr+0x38>
    6362:	2b47a683          	lw	a3,692(a5)
    6366:	856a                	mv	a0,s10
    6368:	85e6                	mv	a1,s9
    636a:	f61fb0ef          	jal	22ca <__gedf2>
    636e:	f2a058e3          	blez	a0,629e <_strtod_l+0xae6>
    6372:	b2a9                	j	5cbc <_strtod_l+0x504>
    6374:	040b8b63          	beqz	s7,63ca <_strtod_l+0xc12>
    6378:	06a00737          	lui	a4,0x6a00
    637c:	05976763          	bltu	a4,s9,63ca <_strtod_l+0xc12>
    6380:	5662                	lw	a2,56(sp)
    6382:	56f2                	lw	a3,60(sp)
    6384:	853e                	mv	a0,a5
    6386:	85ee                	mv	a1,s11
    6388:	c29a                	sw	t1,68(sp)
    638a:	d03e                	sw	a5,32(sp)
    638c:	c4ea                	sw	s10,72(sp)
    638e:	fd7fb0ef          	jal	2364 <__ledf2>
    6392:	5782                	lw	a5,32(sp)
    6394:	4316                	lw	t1,68(sp)
    6396:	4826                	lw	a6,72(sp)
    6398:	02a04463          	bgtz	a0,63c0 <_strtod_l+0xc08>
    639c:	853e                	mv	a0,a5
    639e:	85ee                	mv	a1,s11
    63a0:	d63fb0ef          	jal	2102 <__fixunsdfsi>
    63a4:	e111                	bnez	a0,63a8 <_strtod_l+0xbf0>
    63a6:	4505                	li	a0,1
    63a8:	dbffb0ef          	jal	2166 <__floatunsidf>
    63ac:	832a                	mv	t1,a0
    63ae:	87aa                	mv	a5,a0
    63b0:	8dae                	mv	s11,a1
    63b2:	882e                	mv	a6,a1
    63b4:	000c1663          	bnez	s8,63c0 <_strtod_l+0xc08>
    63b8:	80000737          	lui	a4,0x80000
    63bc:	00b74833          	xor	a6,a4,a1
    63c0:	06b00737          	lui	a4,0x6b00
    63c4:	9742                	add	a4,a4,a6
    63c6:	41970833          	sub	a6,a4,s9
    63ca:	4542                	lw	a0,16(sp)
    63cc:	45d2                	lw	a1,20(sp)
    63ce:	849a                	mv	s1,t1
    63d0:	8442                	mv	s0,a6
    63d2:	d03e                	sw	a5,32(sp)
    63d4:	568020ef          	jal	893c <__ulp>
    63d8:	862a                	mv	a2,a0
    63da:	86ae                	mv	a3,a1
    63dc:	8526                	mv	a0,s1
    63de:	85a2                	mv	a1,s0
    63e0:	aacfb0ef          	jal	168c <__muldf3>
    63e4:	4642                	lw	a2,16(sp)
    63e6:	46d2                	lw	a3,20(sp)
    63e8:	f72fa0ef          	jal	b5a <__adddf3>
    63ec:	5782                	lw	a5,32(sp)
    63ee:	84aa                	mv	s1,a0
    63f0:	842e                	mv	s0,a1
    63f2:	bf39                	j	6310 <_strtod_l+0xb58>
    63f4:	67a9                	lui	a5,0xa
    63f6:	2b87a603          	lw	a2,696(a5) # a2b8 <_global_impure_ptr+0x40>
    63fa:	2bc7a683          	lw	a3,700(a5)
    63fe:	f67fb0ef          	jal	2364 <__ledf2>
    6402:	e8055ee3          	bgez	a0,629e <_strtod_l+0xae6>
    6406:	8b7ff06f          	j	5cbc <_strtod_l+0x504>
    640a:	06500693          	li	a3,101
    640e:	00d78763          	beq	a5,a3,641c <_strtod_l+0xc64>
    6412:	04500693          	li	a3,69
    6416:	4505                	li	a0,1
    6418:	eed79f63          	bne	a5,a3,5b16 <_strtod_l+0x35e>
    641c:	4a01                	li	s4,0
    641e:	4505                	li	a0,1
    6420:	d74ff06f          	j	5994 <_strtod_l+0x1dc>

00006424 <_strtod_r>:
    6424:	011506b7          	lui	a3,0x1150
    6428:	06068693          	add	a3,a3,96 # 1150060 <__global_locale>
    642c:	b8cff06f          	j	57b8 <_strtod_l>

00006430 <_strtol_l.isra.0>:
    6430:	1141                	add	sp,sp,-16
    6432:	c606                	sw	ra,12(sp)
    6434:	c422                	sw	s0,8(sp)
    6436:	02400793          	li	a5,36
    643a:	06d7e363          	bltu	a5,a3,64a0 <_strtol_l.isra.0+0x70>
    643e:	4705                	li	a4,1
    6440:	87ae                	mv	a5,a1
    6442:	04e68f63          	beq	a3,a4,64a0 <_strtol_l.isra.0+0x70>
    6446:	68a9                	lui	a7,0xa
    6448:	8f2a                	mv	t5,a0
    644a:	00988893          	add	a7,a7,9 # a009 <_ctype_+0x1>
    644e:	833e                	mv	t1,a5
    6450:	0007c703          	lbu	a4,0(a5)
    6454:	0785                	add	a5,a5,1
    6456:	01170533          	add	a0,a4,a7
    645a:	00054803          	lbu	a6,0(a0)
    645e:	00887813          	and	a6,a6,8
    6462:	fe0816e3          	bnez	a6,644e <_strtol_l.isra.0+0x1e>
    6466:	02d00513          	li	a0,45
    646a:	04a71463          	bne	a4,a0,64b2 <_strtol_l.isra.0+0x82>
    646e:	0007c703          	lbu	a4,0(a5)
    6472:	4f85                	li	t6,1
    6474:	00230793          	add	a5,t1,2
    6478:	fef6f513          	and	a0,a3,-17
    647c:	ed21                	bnez	a0,64d4 <_strtol_l.isra.0+0xa4>
    647e:	03000513          	li	a0,48
    6482:	04a71263          	bne	a4,a0,64c6 <_strtol_l.isra.0+0x96>
    6486:	0007c803          	lbu	a6,0(a5)
    648a:	05800513          	li	a0,88
    648e:	0df87813          	and	a6,a6,223
    6492:	02a81a63          	bne	a6,a0,64c6 <_strtol_l.isra.0+0x96>
    6496:	0017c703          	lbu	a4,1(a5)
    649a:	0789                	add	a5,a5,2
    649c:	46c1                	li	a3,16
    649e:	a81d                	j	64d4 <_strtol_l.isra.0+0xa4>
    64a0:	93afe0ef          	jal	45da <__errno>
    64a4:	47d9                	li	a5,22
    64a6:	c11c                	sw	a5,0(a0)
    64a8:	4501                	li	a0,0
    64aa:	40b2                	lw	ra,12(sp)
    64ac:	4422                	lw	s0,8(sp)
    64ae:	0141                	add	sp,sp,16
    64b0:	8082                	ret
    64b2:	02b00513          	li	a0,43
    64b6:	4f81                	li	t6,0
    64b8:	fca710e3          	bne	a4,a0,6478 <_strtol_l.isra.0+0x48>
    64bc:	0007c703          	lbu	a4,0(a5)
    64c0:	00230793          	add	a5,t1,2
    64c4:	bf55                	j	6478 <_strtol_l.isra.0+0x48>
    64c6:	faf9                	bnez	a3,649c <_strtol_l.isra.0+0x6c>
    64c8:	03000513          	li	a0,48
    64cc:	46a9                	li	a3,10
    64ce:	00a71363          	bne	a4,a0,64d4 <_strtol_l.isra.0+0xa4>
    64d2:	46a1                	li	a3,8
    64d4:	800008b7          	lui	a7,0x80000
    64d8:	18fd                	add	a7,a7,-1 # 7fffffff <__share_mem_end__+0x7ee7ffff>
    64da:	98fe                	add	a7,a7,t6
    64dc:	02d8f2b3          	remu	t0,a7,a3
    64e0:	4301                	li	t1,0
    64e2:	4501                	li	a0,0
    64e4:	43a5                	li	t2,9
    64e6:	4ee5                	li	t4,25
    64e8:	547d                	li	s0,-1
    64ea:	02d8de33          	divu	t3,a7,a3
    64ee:	fd070813          	add	a6,a4,-48 # 6afffd0 <__share_mem_end__+0x597ffd0>
    64f2:	0303e663          	bltu	t2,a6,651e <_strtol_l.isra.0+0xee>
    64f6:	8742                	mv	a4,a6
    64f8:	04d75163          	bge	a4,a3,653a <_strtol_l.isra.0+0x10a>
    64fc:	00830d63          	beq	t1,s0,6516 <_strtol_l.isra.0+0xe6>
    6500:	537d                	li	t1,-1
    6502:	00ae6a63          	bltu	t3,a0,6516 <_strtol_l.isra.0+0xe6>
    6506:	00ae1463          	bne	t3,a0,650e <_strtol_l.isra.0+0xde>
    650a:	00e2c663          	blt	t0,a4,6516 <_strtol_l.isra.0+0xe6>
    650e:	4305                	li	t1,1
    6510:	02a68533          	mul	a0,a3,a0
    6514:	953a                	add	a0,a0,a4
    6516:	0785                	add	a5,a5,1
    6518:	fff7c703          	lbu	a4,-1(a5)
    651c:	bfc9                	j	64ee <_strtol_l.isra.0+0xbe>
    651e:	fbf70813          	add	a6,a4,-65
    6522:	010ee563          	bltu	t4,a6,652c <_strtol_l.isra.0+0xfc>
    6526:	fc970713          	add	a4,a4,-55
    652a:	b7f9                	j	64f8 <_strtol_l.isra.0+0xc8>
    652c:	f9f70813          	add	a6,a4,-97
    6530:	010ee563          	bltu	t4,a6,653a <_strtol_l.isra.0+0x10a>
    6534:	fa970713          	add	a4,a4,-87
    6538:	b7c1                	j	64f8 <_strtol_l.isra.0+0xc8>
    653a:	577d                	li	a4,-1
    653c:	00e31b63          	bne	t1,a4,6552 <_strtol_l.isra.0+0x122>
    6540:	02200713          	li	a4,34
    6544:	00ef2023          	sw	a4,0(t5)
    6548:	8546                	mv	a0,a7
    654a:	d225                	beqz	a2,64aa <_strtol_l.isra.0+0x7a>
    654c:	fff78593          	add	a1,a5,-1
    6550:	a801                	j	6560 <_strtol_l.isra.0+0x130>
    6552:	000f8463          	beqz	t6,655a <_strtol_l.isra.0+0x12a>
    6556:	40a00533          	neg	a0,a0
    655a:	da21                	beqz	a2,64aa <_strtol_l.isra.0+0x7a>
    655c:	fe0318e3          	bnez	t1,654c <_strtol_l.isra.0+0x11c>
    6560:	c20c                	sw	a1,0(a2)
    6562:	b7a1                	j	64aa <_strtol_l.isra.0+0x7a>

00006564 <_strtol_r>:
    6564:	b5f1                	j	6430 <_strtol_l.isra.0>

00006566 <__swbuf_r>:
    6566:	1101                	add	sp,sp,-32
    6568:	cc22                	sw	s0,24(sp)
    656a:	ca26                	sw	s1,20(sp)
    656c:	c84a                	sw	s2,16(sp)
    656e:	ce06                	sw	ra,28(sp)
    6570:	c64e                	sw	s3,12(sp)
    6572:	84aa                	mv	s1,a0
    6574:	892e                	mv	s2,a1
    6576:	8432                	mv	s0,a2
    6578:	c509                	beqz	a0,6582 <__swbuf_r+0x1c>
    657a:	4d1c                	lw	a5,24(a0)
    657c:	e399                	bnez	a5,6582 <__swbuf_r+0x1c>
    657e:	11e010ef          	jal	769c <__sinit>
    6582:	67a9                	lui	a5,0xa
    6584:	14c78793          	add	a5,a5,332 # a14c <__sf_fake_stdin>
    6588:	02f41863          	bne	s0,a5,65b8 <__swbuf_r+0x52>
    658c:	40c0                	lw	s0,4(s1)
    658e:	4c1c                	lw	a5,24(s0)
    6590:	c41c                	sw	a5,8(s0)
    6592:	00c45783          	lhu	a5,12(s0) # 350000c <__share_mem_end__+0x238000c>
    6596:	8ba1                	and	a5,a5,8
    6598:	c399                	beqz	a5,659e <__swbuf_r+0x38>
    659a:	481c                	lw	a5,16(s0)
    659c:	ef85                	bnez	a5,65d4 <__swbuf_r+0x6e>
    659e:	85a2                	mv	a1,s0
    65a0:	8526                	mv	a0,s1
    65a2:	2051                	jal	6626 <__swsetup_r>
    65a4:	c905                	beqz	a0,65d4 <__swbuf_r+0x6e>
    65a6:	597d                	li	s2,-1
    65a8:	40f2                	lw	ra,28(sp)
    65aa:	4462                	lw	s0,24(sp)
    65ac:	44d2                	lw	s1,20(sp)
    65ae:	49b2                	lw	s3,12(sp)
    65b0:	854a                	mv	a0,s2
    65b2:	4942                	lw	s2,16(sp)
    65b4:	6105                	add	sp,sp,32
    65b6:	8082                	ret
    65b8:	67a9                	lui	a5,0xa
    65ba:	12c78793          	add	a5,a5,300 # a12c <__sf_fake_stdout>
    65be:	00f41463          	bne	s0,a5,65c6 <__swbuf_r+0x60>
    65c2:	4480                	lw	s0,8(s1)
    65c4:	b7e9                	j	658e <__swbuf_r+0x28>
    65c6:	67a9                	lui	a5,0xa
    65c8:	10c78793          	add	a5,a5,268 # a10c <__sf_fake_stderr>
    65cc:	fcf411e3          	bne	s0,a5,658e <__swbuf_r+0x28>
    65d0:	44c0                	lw	s0,12(s1)
    65d2:	bf75                	j	658e <__swbuf_r+0x28>
    65d4:	481c                	lw	a5,16(s0)
    65d6:	4008                	lw	a0,0(s0)
    65d8:	0ff97993          	zext.b	s3,s2
    65dc:	0ff97913          	zext.b	s2,s2
    65e0:	8d1d                	sub	a0,a0,a5
    65e2:	485c                	lw	a5,20(s0)
    65e4:	00f54763          	blt	a0,a5,65f2 <__swbuf_r+0x8c>
    65e8:	85a2                	mv	a1,s0
    65ea:	8526                	mv	a0,s1
    65ec:	79f000ef          	jal	758a <_fflush_r>
    65f0:	f95d                	bnez	a0,65a6 <__swbuf_r+0x40>
    65f2:	441c                	lw	a5,8(s0)
    65f4:	0505                	add	a0,a0,1
    65f6:	17fd                	add	a5,a5,-1
    65f8:	c41c                	sw	a5,8(s0)
    65fa:	401c                	lw	a5,0(s0)
    65fc:	00178713          	add	a4,a5,1
    6600:	c018                	sw	a4,0(s0)
    6602:	01378023          	sb	s3,0(a5)
    6606:	485c                	lw	a5,20(s0)
    6608:	00a78963          	beq	a5,a0,661a <__swbuf_r+0xb4>
    660c:	00c45783          	lhu	a5,12(s0)
    6610:	8b85                	and	a5,a5,1
    6612:	dbd9                	beqz	a5,65a8 <__swbuf_r+0x42>
    6614:	47a9                	li	a5,10
    6616:	f8f919e3          	bne	s2,a5,65a8 <__swbuf_r+0x42>
    661a:	85a2                	mv	a1,s0
    661c:	8526                	mv	a0,s1
    661e:	76d000ef          	jal	758a <_fflush_r>
    6622:	d159                	beqz	a0,65a8 <__swbuf_r+0x42>
    6624:	b749                	j	65a6 <__swbuf_r+0x40>

00006626 <__swsetup_r>:
    6626:	1141                	add	sp,sp,-16
    6628:	c226                	sw	s1,4(sp)
    662a:	9cc1a483          	lw	s1,-1588(gp) # 11501cc <_impure_ptr>
    662e:	c422                	sw	s0,8(sp)
    6630:	c04a                	sw	s2,0(sp)
    6632:	c606                	sw	ra,12(sp)
    6634:	892a                	mv	s2,a0
    6636:	842e                	mv	s0,a1
    6638:	c491                	beqz	s1,6644 <__swsetup_r+0x1e>
    663a:	4c9c                	lw	a5,24(s1)
    663c:	e781                	bnez	a5,6644 <__swsetup_r+0x1e>
    663e:	8526                	mv	a0,s1
    6640:	05c010ef          	jal	769c <__sinit>
    6644:	67a9                	lui	a5,0xa
    6646:	14c78793          	add	a5,a5,332 # a14c <__sf_fake_stdin>
    664a:	02f41463          	bne	s0,a5,6672 <__swsetup_r+0x4c>
    664e:	40c0                	lw	s0,4(s1)
    6650:	00c41783          	lh	a5,12(s0)
    6654:	0087f713          	and	a4,a5,8
    6658:	eb25                	bnez	a4,66c8 <__swsetup_r+0xa2>
    665a:	0107f713          	and	a4,a5,16
    665e:	eb05                	bnez	a4,668e <__swsetup_r+0x68>
    6660:	4725                	li	a4,9
    6662:	00e92023          	sw	a4,0(s2)
    6666:	0407e793          	or	a5,a5,64
    666a:	00f41623          	sh	a5,12(s0)
    666e:	557d                	li	a0,-1
    6670:	a859                	j	6706 <__swsetup_r+0xe0>
    6672:	67a9                	lui	a5,0xa
    6674:	12c78793          	add	a5,a5,300 # a12c <__sf_fake_stdout>
    6678:	00f41463          	bne	s0,a5,6680 <__swsetup_r+0x5a>
    667c:	4480                	lw	s0,8(s1)
    667e:	bfc9                	j	6650 <__swsetup_r+0x2a>
    6680:	67a9                	lui	a5,0xa
    6682:	10c78793          	add	a5,a5,268 # a10c <__sf_fake_stderr>
    6686:	fcf415e3          	bne	s0,a5,6650 <__swsetup_r+0x2a>
    668a:	44c0                	lw	s0,12(s1)
    668c:	b7d1                	j	6650 <__swsetup_r+0x2a>
    668e:	8b91                	and	a5,a5,4
    6690:	c795                	beqz	a5,66bc <__swsetup_r+0x96>
    6692:	584c                	lw	a1,52(s0)
    6694:	c991                	beqz	a1,66a8 <__swsetup_r+0x82>
    6696:	04440793          	add	a5,s0,68
    669a:	00f58563          	beq	a1,a5,66a4 <__swsetup_r+0x7e>
    669e:	854a                	mv	a0,s2
    66a0:	5aa020ef          	jal	8c4a <_free_r>
    66a4:	02042a23          	sw	zero,52(s0)
    66a8:	00c45783          	lhu	a5,12(s0)
    66ac:	00042223          	sw	zero,4(s0)
    66b0:	fdb7f793          	and	a5,a5,-37
    66b4:	00f41623          	sh	a5,12(s0)
    66b8:	481c                	lw	a5,16(s0)
    66ba:	c01c                	sw	a5,0(s0)
    66bc:	00c45783          	lhu	a5,12(s0)
    66c0:	0087e793          	or	a5,a5,8
    66c4:	00f41623          	sh	a5,12(s0)
    66c8:	481c                	lw	a5,16(s0)
    66ca:	ef89                	bnez	a5,66e4 <__swsetup_r+0xbe>
    66cc:	00c45783          	lhu	a5,12(s0)
    66d0:	20000713          	li	a4,512
    66d4:	2807f793          	and	a5,a5,640
    66d8:	00e78663          	beq	a5,a4,66e4 <__swsetup_r+0xbe>
    66dc:	85a2                	mv	a1,s0
    66de:	854a                	mv	a0,s2
    66e0:	119010ef          	jal	7ff8 <__smakebuf_r>
    66e4:	00c41783          	lh	a5,12(s0)
    66e8:	0017f713          	and	a4,a5,1
    66ec:	c31d                	beqz	a4,6712 <__swsetup_r+0xec>
    66ee:	4858                	lw	a4,20(s0)
    66f0:	00042423          	sw	zero,8(s0)
    66f4:	40e00733          	neg	a4,a4
    66f8:	cc18                	sw	a4,24(s0)
    66fa:	4818                	lw	a4,16(s0)
    66fc:	4501                	li	a0,0
    66fe:	e701                	bnez	a4,6706 <__swsetup_r+0xe0>
    6700:	0807f713          	and	a4,a5,128
    6704:	f32d                	bnez	a4,6666 <__swsetup_r+0x40>
    6706:	40b2                	lw	ra,12(sp)
    6708:	4422                	lw	s0,8(sp)
    670a:	4492                	lw	s1,4(sp)
    670c:	4902                	lw	s2,0(sp)
    670e:	0141                	add	sp,sp,16
    6710:	8082                	ret
    6712:	0027f713          	and	a4,a5,2
    6716:	4681                	li	a3,0
    6718:	e311                	bnez	a4,671c <__swsetup_r+0xf6>
    671a:	4854                	lw	a3,20(s0)
    671c:	c414                	sw	a3,8(s0)
    671e:	bff1                	j	66fa <__swsetup_r+0xd4>

00006720 <abort>:
    6720:	1141                	add	sp,sp,-16
    6722:	4519                	li	a0,6
    6724:	c606                	sw	ra,12(sp)
    6726:	301020ef          	jal	9226 <raise>
    672a:	4505                	li	a0,1
    672c:	597020ef          	jal	94c2 <_exit>

00006730 <quorem>:
    6730:	1101                	add	sp,sp,-32
    6732:	cc22                	sw	s0,24(sp)
    6734:	491c                	lw	a5,16(a0)
    6736:	4980                	lw	s0,16(a1)
    6738:	ce06                	sw	ra,28(sp)
    673a:	ca26                	sw	s1,20(sp)
    673c:	c84a                	sw	s2,16(sp)
    673e:	c64e                	sw	s3,12(sp)
    6740:	c452                	sw	s4,8(sp)
    6742:	c256                	sw	s5,4(sp)
    6744:	1087cc63          	blt	a5,s0,685c <quorem+0x12c>
    6748:	147d                	add	s0,s0,-1
    674a:	00241613          	sll	a2,s0,0x2
    674e:	01458a93          	add	s5,a1,20
    6752:	00ca8a33          	add	s4,s5,a2
    6756:	01450993          	add	s3,a0,20
    675a:	000a2783          	lw	a5,0(s4)
    675e:	964e                	add	a2,a2,s3
    6760:	4218                	lw	a4,0(a2)
    6762:	0785                	add	a5,a5,1
    6764:	892a                	mv	s2,a0
    6766:	02f754b3          	divu	s1,a4,a5
    676a:	06f76463          	bltu	a4,a5,67d2 <quorem+0xa2>
    676e:	6841                	lui	a6,0x10
    6770:	834e                	mv	t1,s3
    6772:	88d6                	mv	a7,s5
    6774:	4e01                	li	t3,0
    6776:	4e81                	li	t4,0
    6778:	187d                	add	a6,a6,-1 # ffff <__fast_load_addr__+0x5aef>
    677a:	0008a703          	lw	a4,0(a7)
    677e:	0891                	add	a7,a7,4
    6780:	0311                	add	t1,t1,4
    6782:	01077533          	and	a0,a4,a6
    6786:	8341                	srl	a4,a4,0x10
    6788:	02950533          	mul	a0,a0,s1
    678c:	02970733          	mul	a4,a4,s1
    6790:	9572                	add	a0,a0,t3
    6792:	01055793          	srl	a5,a0,0x10
    6796:	01057533          	and	a0,a0,a6
    679a:	973e                	add	a4,a4,a5
    679c:	ffc32783          	lw	a5,-4(t1)
    67a0:	01075e13          	srl	t3,a4,0x10
    67a4:	01077733          	and	a4,a4,a6
    67a8:	0107f6b3          	and	a3,a5,a6
    67ac:	8e89                	sub	a3,a3,a0
    67ae:	96f6                	add	a3,a3,t4
    67b0:	83c1                	srl	a5,a5,0x10
    67b2:	8f99                	sub	a5,a5,a4
    67b4:	4106d713          	sra	a4,a3,0x10
    67b8:	97ba                	add	a5,a5,a4
    67ba:	4107de93          	sra	t4,a5,0x10
    67be:	0106f6b3          	and	a3,a3,a6
    67c2:	07c2                	sll	a5,a5,0x10
    67c4:	8edd                	or	a3,a3,a5
    67c6:	fed32e23          	sw	a3,-4(t1)
    67ca:	fb1a78e3          	bgeu	s4,a7,677a <quorem+0x4a>
    67ce:	421c                	lw	a5,0(a2)
    67d0:	c7bd                	beqz	a5,683e <quorem+0x10e>
    67d2:	854a                	mv	a0,s2
    67d4:	7d1010ef          	jal	87a4 <__mcmp>
    67d8:	04054663          	bltz	a0,6824 <quorem+0xf4>
    67dc:	6641                	lui	a2,0x10
    67de:	85ce                	mv	a1,s3
    67e0:	86d6                	mv	a3,s5
    67e2:	4801                	li	a6,0
    67e4:	167d                	add	a2,a2,-1 # ffff <__fast_load_addr__+0x5aef>
    67e6:	4288                	lw	a0,0(a3)
    67e8:	419c                	lw	a5,0(a1)
    67ea:	0691                	add	a3,a3,4
    67ec:	00c578b3          	and	a7,a0,a2
    67f0:	00c7f733          	and	a4,a5,a2
    67f4:	41170733          	sub	a4,a4,a7
    67f8:	9742                	add	a4,a4,a6
    67fa:	8141                	srl	a0,a0,0x10
    67fc:	83c1                	srl	a5,a5,0x10
    67fe:	8f89                	sub	a5,a5,a0
    6800:	41075513          	sra	a0,a4,0x10
    6804:	97aa                	add	a5,a5,a0
    6806:	4107d813          	sra	a6,a5,0x10
    680a:	8f71                	and	a4,a4,a2
    680c:	07c2                	sll	a5,a5,0x10
    680e:	8f5d                	or	a4,a4,a5
    6810:	c198                	sw	a4,0(a1)
    6812:	0591                	add	a1,a1,4
    6814:	fcda79e3          	bgeu	s4,a3,67e6 <quorem+0xb6>
    6818:	00241793          	sll	a5,s0,0x2
    681c:	97ce                	add	a5,a5,s3
    681e:	4398                	lw	a4,0(a5)
    6820:	cb05                	beqz	a4,6850 <quorem+0x120>
    6822:	0485                	add	s1,s1,1
    6824:	8526                	mv	a0,s1
    6826:	40f2                	lw	ra,28(sp)
    6828:	4462                	lw	s0,24(sp)
    682a:	44d2                	lw	s1,20(sp)
    682c:	4942                	lw	s2,16(sp)
    682e:	49b2                	lw	s3,12(sp)
    6830:	4a22                	lw	s4,8(sp)
    6832:	4a92                	lw	s5,4(sp)
    6834:	6105                	add	sp,sp,32
    6836:	8082                	ret
    6838:	421c                	lw	a5,0(a2)
    683a:	e789                	bnez	a5,6844 <quorem+0x114>
    683c:	147d                	add	s0,s0,-1
    683e:	1671                	add	a2,a2,-4
    6840:	fec9ece3          	bltu	s3,a2,6838 <quorem+0x108>
    6844:	00892823          	sw	s0,16(s2)
    6848:	b769                	j	67d2 <quorem+0xa2>
    684a:	4398                	lw	a4,0(a5)
    684c:	e709                	bnez	a4,6856 <quorem+0x126>
    684e:	147d                	add	s0,s0,-1
    6850:	17f1                	add	a5,a5,-4
    6852:	fef9ece3          	bltu	s3,a5,684a <quorem+0x11a>
    6856:	00892823          	sw	s0,16(s2)
    685a:	b7e1                	j	6822 <quorem+0xf2>
    685c:	4501                	li	a0,0
    685e:	b7e1                	j	6826 <quorem+0xf6>

00006860 <_dtoa_r>:
    6860:	7171                	add	sp,sp,-176
    6862:	de3e                	sw	a5,60(sp)
    6864:	515c                	lw	a5,36(a0)
    6866:	d522                	sw	s0,168(sp)
    6868:	d14a                	sw	s2,160(sp)
    686a:	cd52                	sw	s4,152(sp)
    686c:	cb56                	sw	s5,148(sp)
    686e:	c95a                	sw	s6,144(sp)
    6870:	d706                	sw	ra,172(sp)
    6872:	d326                	sw	s1,164(sp)
    6874:	cf4e                	sw	s3,156(sp)
    6876:	c75e                	sw	s7,140(sp)
    6878:	c562                	sw	s8,136(sp)
    687a:	c366                	sw	s9,132(sp)
    687c:	c16a                	sw	s10,128(sp)
    687e:	deee                	sw	s11,124(sp)
    6880:	c62a                	sw	a0,12(sp)
    6882:	ce36                	sw	a3,28(sp)
    6884:	d23a                	sw	a4,36(sp)
    6886:	d446                	sw	a7,40(sp)
    6888:	8aae                	mv	s5,a1
    688a:	8432                	mv	s0,a2
    688c:	8942                	mv	s2,a6
    688e:	8a2e                	mv	s4,a1
    6890:	8b32                	mv	s6,a2
    6892:	eb95                	bnez	a5,68c6 <_dtoa_r+0x66>
    6894:	4541                	li	a0,16
    6896:	009010ef          	jal	809e <malloc>
    689a:	47b2                	lw	a5,12(sp)
    689c:	d3c8                	sw	a0,36(a5)
    689e:	ed01                	bnez	a0,68b6 <_dtoa_r+0x56>
    68a0:	66a9                	lui	a3,0xa
    68a2:	dac68693          	add	a3,a3,-596 # 9dac <s_wdgs+0x1b0>
    68a6:	4601                	li	a2,0
    68a8:	0ea00593          	li	a1,234
    68ac:	6529                	lui	a0,0xa
    68ae:	dc450513          	add	a0,a0,-572 # 9dc4 <s_wdgs+0x1c8>
    68b2:	cf3fd0ef          	jal	45a4 <__assert_func>
    68b6:	00052223          	sw	zero,4(a0)
    68ba:	00052423          	sw	zero,8(a0)
    68be:	00052023          	sw	zero,0(a0)
    68c2:	00052623          	sw	zero,12(a0)
    68c6:	47b2                	lw	a5,12(sp)
    68c8:	53dc                	lw	a5,36(a5)
    68ca:	438c                	lw	a1,0(a5)
    68cc:	cd91                	beqz	a1,68e8 <_dtoa_r+0x88>
    68ce:	43d8                	lw	a4,4(a5)
    68d0:	4532                	lw	a0,12(sp)
    68d2:	4785                	li	a5,1
    68d4:	00e797b3          	sll	a5,a5,a4
    68d8:	c59c                	sw	a5,8(a1)
    68da:	c1d8                	sw	a4,4(a1)
    68dc:	0cb010ef          	jal	81a6 <_Bfree>
    68e0:	47b2                	lw	a5,12(sp)
    68e2:	53dc                	lw	a5,36(a5)
    68e4:	0007a023          	sw	zero,0(a5)
    68e8:	04045563          	bgez	s0,6932 <_dtoa_r+0xd2>
    68ec:	4785                	li	a5,1
    68ee:	0406                	sll	s0,s0,0x1
    68f0:	00f92023          	sw	a5,0(s2)
    68f4:	00145b13          	srl	s6,s0,0x1
    68f8:	7ff007b7          	lui	a5,0x7ff00
    68fc:	00fb7733          	and	a4,s6,a5
    6900:	02f71c63          	bne	a4,a5,6938 <_dtoa_r+0xd8>
    6904:	5772                	lw	a4,60(sp)
    6906:	6789                	lui	a5,0x2
    6908:	0b32                	sll	s6,s6,0xc
    690a:	70f78793          	add	a5,a5,1807 # 270f <__extenddftf2+0xd>
    690e:	00cb5b13          	srl	s6,s6,0xc
    6912:	c31c                	sw	a5,0(a4)
    6914:	015b6b33          	or	s6,s6,s5
    6918:	2c0b00e3          	beqz	s6,73d8 <_dtoa_r+0xb78>
    691c:	5722                	lw	a4,40(sp)
    691e:	67a9                	lui	a5,0xa
    6920:	da878413          	add	s0,a5,-600 # 9da8 <s_wdgs+0x1ac>
    6924:	2c0704e3          	beqz	a4,73ec <_dtoa_r+0xb8c>
    6928:	67a9                	lui	a5,0xa
    692a:	dab78793          	add	a5,a5,-597 # 9dab <s_wdgs+0x1af>
    692e:	2bb0006f          	j	73e8 <_dtoa_r+0xb88>
    6932:	00092023          	sw	zero,0(s2)
    6936:	b7c9                	j	68f8 <_dtoa_r+0x98>
    6938:	4601                	li	a2,0
    693a:	4681                	li	a3,0
    693c:	8556                	mv	a0,s5
    693e:	85da                	mv	a1,s6
    6940:	8bd6                	mv	s7,s5
    6942:	dc56                	sw	s5,56(sp)
    6944:	d85a                	sw	s6,48(sp)
    6946:	91bfb0ef          	jal	2260 <__eqdf2>
    694a:	e105                	bnez	a0,696a <_dtoa_r+0x10a>
    694c:	5772                	lw	a4,60(sp)
    694e:	4785                	li	a5,1
    6950:	c31c                	sw	a5,0(a4)
    6952:	57a2                	lw	a5,40(sp)
    6954:	c791                	beqz	a5,6960 <_dtoa_r+0x100>
    6956:	5722                	lw	a4,40(sp)
    6958:	67a9                	lui	a5,0xa
    695a:	d4578793          	add	a5,a5,-699 # 9d45 <s_wdgs+0x149>
    695e:	c31c                	sw	a5,0(a4)
    6960:	67a9                	lui	a5,0xa
    6962:	d4478413          	add	s0,a5,-700 # 9d44 <s_wdgs+0x148>
    6966:	2870006f          	j	73ec <_dtoa_r+0xb8c>
    696a:	4532                	lw	a0,12(sp)
    696c:	10b8                	add	a4,sp,104
    696e:	10f4                	add	a3,sp,108
    6970:	865a                	mv	a2,s6
    6972:	85d6                	mv	a1,s5
    6974:	0c2020ef          	jal	8a36 <__d2b>
    6978:	014b5913          	srl	s2,s6,0x14
    697c:	cc2a                	sw	a0,24(sp)
    697e:	7ff97913          	and	s2,s2,2047
    6982:	59a6                	lw	s3,104(sp)
    6984:	12090163          	beqz	s2,6aa6 <_dtoa_r+0x246>
    6988:	57c2                	lw	a5,48(sp)
    698a:	3ff00737          	lui	a4,0x3ff00
    698e:	c0190913          	add	s2,s2,-1023
    6992:	07b2                	sll	a5,a5,0xc
    6994:	83b1                	srl	a5,a5,0xc
    6996:	8fd9                	or	a5,a5,a4
    6998:	c282                	sw	zero,68(sp)
    699a:	6729                	lui	a4,0xa
    699c:	2c872603          	lw	a2,712(a4) # a2c8 <_global_impure_ptr+0x50>
    69a0:	2cc72683          	lw	a3,716(a4)
    69a4:	855e                	mv	a0,s7
    69a6:	85be                	mv	a1,a5
    69a8:	94efb0ef          	jal	1af6 <__subdf3>
    69ac:	67a9                	lui	a5,0xa
    69ae:	2d07a603          	lw	a2,720(a5) # a2d0 <_global_impure_ptr+0x58>
    69b2:	2d47a683          	lw	a3,724(a5)
    69b6:	cd7fa0ef          	jal	168c <__muldf3>
    69ba:	67a9                	lui	a5,0xa
    69bc:	2d87a603          	lw	a2,728(a5) # a2d8 <_global_impure_ptr+0x60>
    69c0:	2dc7a683          	lw	a3,732(a5)
    69c4:	996fa0ef          	jal	b5a <__adddf3>
    69c8:	8baa                	mv	s7,a0
    69ca:	854a                	mv	a0,s2
    69cc:	8aae                	mv	s5,a1
    69ce:	acdfb0ef          	jal	249a <__floatsidf>
    69d2:	67a9                	lui	a5,0xa
    69d4:	2e07a603          	lw	a2,736(a5) # a2e0 <_global_impure_ptr+0x68>
    69d8:	2e47a683          	lw	a3,740(a5)
    69dc:	cb1fa0ef          	jal	168c <__muldf3>
    69e0:	862a                	mv	a2,a0
    69e2:	86ae                	mv	a3,a1
    69e4:	855e                	mv	a0,s7
    69e6:	85d6                	mv	a1,s5
    69e8:	972fa0ef          	jal	b5a <__adddf3>
    69ec:	8baa                	mv	s7,a0
    69ee:	8aae                	mv	s5,a1
    69f0:	a47fb0ef          	jal	2436 <__fixdfsi>
    69f4:	8c2a                	mv	s8,a0
    69f6:	4601                	li	a2,0
    69f8:	4681                	li	a3,0
    69fa:	855e                	mv	a0,s7
    69fc:	85d6                	mv	a1,s5
    69fe:	967fb0ef          	jal	2364 <__ledf2>
    6a02:	00055b63          	bgez	a0,6a18 <_dtoa_r+0x1b8>
    6a06:	8562                	mv	a0,s8
    6a08:	a93fb0ef          	jal	249a <__floatsidf>
    6a0c:	865e                	mv	a2,s7
    6a0e:	86d6                	mv	a3,s5
    6a10:	851fb0ef          	jal	2260 <__eqdf2>
    6a14:	c111                	beqz	a0,6a18 <_dtoa_r+0x1b8>
    6a16:	1c7d                	add	s8,s8,-1
    6a18:	4705                	li	a4,1
    6a1a:	47d9                	li	a5,22
    6a1c:	da3a                	sw	a4,52(sp)
    6a1e:	0387e263          	bltu	a5,s8,6a42 <_dtoa_r+0x1e2>
    6a22:	6729                	lui	a4,0xa
    6a24:	003c1793          	sll	a5,s8,0x3
    6a28:	1b070713          	add	a4,a4,432 # a1b0 <__mprec_tens>
    6a2c:	97ba                	add	a5,a5,a4
    6a2e:	4390                	lw	a2,0(a5)
    6a30:	43d4                	lw	a3,4(a5)
    6a32:	5562                	lw	a0,56(sp)
    6a34:	55c2                	lw	a1,48(sp)
    6a36:	92ffb0ef          	jal	2364 <__ledf2>
    6a3a:	00055363          	bgez	a0,6a40 <_dtoa_r+0x1e0>
    6a3e:	1c7d                	add	s8,s8,-1
    6a40:	da02                	sw	zero,52(sp)
    6a42:	412989b3          	sub	s3,s3,s2
    6a46:	fff98c93          	add	s9,s3,-1
    6a4a:	4b81                	li	s7,0
    6a4c:	000cd663          	bgez	s9,6a58 <_dtoa_r+0x1f8>
    6a50:	4b85                	li	s7,1
    6a52:	413b8bb3          	sub	s7,s7,s3
    6a56:	4c81                	li	s9,0
    6a58:	080c4863          	bltz	s8,6ae8 <_dtoa_r+0x288>
    6a5c:	9ce2                	add	s9,s9,s8
    6a5e:	d662                	sw	s8,44(sp)
    6a60:	4d01                	li	s10,0
    6a62:	4772                	lw	a4,28(sp)
    6a64:	47a5                	li	a5,9
    6a66:	0ee7e163          	bltu	a5,a4,6b48 <_dtoa_r+0x2e8>
    6a6a:	4795                	li	a5,5
    6a6c:	4905                	li	s2,1
    6a6e:	00e7d663          	bge	a5,a4,6a7a <_dtoa_r+0x21a>
    6a72:	ffc70793          	add	a5,a4,-4
    6a76:	ce3e                	sw	a5,28(sp)
    6a78:	4901                	li	s2,0
    6a7a:	4772                	lw	a4,28(sp)
    6a7c:	4791                	li	a5,4
    6a7e:	06f70b63          	beq	a4,a5,6af4 <_dtoa_r+0x294>
    6a82:	4795                	li	a5,5
    6a84:	0af70663          	beq	a4,a5,6b30 <_dtoa_r+0x2d0>
    6a88:	4789                	li	a5,2
    6a8a:	0af70163          	beq	a4,a5,6b2c <_dtoa_r+0x2cc>
    6a8e:	478d                	li	a5,3
    6a90:	d002                	sw	zero,32(sp)
    6a92:	0af70163          	beq	a4,a5,6b34 <_dtoa_r+0x2d4>
    6a96:	4785                	li	a5,1
    6a98:	d03e                	sw	a5,32(sp)
    6a9a:	57fd                	li	a5,-1
    6a9c:	c83e                	sw	a5,16(sp)
    6a9e:	5dfd                	li	s11,-1
    6aa0:	47c9                	li	a5,18
    6aa2:	d202                	sw	zero,36(sp)
    6aa4:	a8b9                	j	6b02 <_dtoa_r+0x2a2>
    6aa6:	5936                	lw	s2,108(sp)
    6aa8:	02000793          	li	a5,32
    6aac:	994e                	add	s2,s2,s3
    6aae:	43290713          	add	a4,s2,1074
    6ab2:	02e7d763          	bge	a5,a4,6ae0 <_dtoa_r+0x280>
    6ab6:	04000793          	li	a5,64
    6aba:	8f99                	sub	a5,a5,a4
    6abc:	41290713          	add	a4,s2,1042
    6ac0:	00fb17b3          	sll	a5,s6,a5
    6ac4:	00ead733          	srl	a4,s5,a4
    6ac8:	00e7e533          	or	a0,a5,a4
    6acc:	e9afb0ef          	jal	2166 <__floatunsidf>
    6ad0:	fe1007b7          	lui	a5,0xfe100
    6ad4:	4705                	li	a4,1
    6ad6:	8baa                	mv	s7,a0
    6ad8:	97ae                	add	a5,a5,a1
    6ada:	197d                	add	s2,s2,-1
    6adc:	c2ba                	sw	a4,68(sp)
    6ade:	bd75                	j	699a <_dtoa_r+0x13a>
    6ae0:	8f99                	sub	a5,a5,a4
    6ae2:	00fa9533          	sll	a0,s5,a5
    6ae6:	b7dd                	j	6acc <_dtoa_r+0x26c>
    6ae8:	418b8bb3          	sub	s7,s7,s8
    6aec:	41800d33          	neg	s10,s8
    6af0:	d602                	sw	zero,44(sp)
    6af2:	bf85                	j	6a62 <_dtoa_r+0x202>
    6af4:	4785                	li	a5,1
    6af6:	d03e                	sw	a5,32(sp)
    6af8:	5792                	lw	a5,36(sp)
    6afa:	04f05a63          	blez	a5,6b4e <_dtoa_r+0x2ee>
    6afe:	c83e                	sw	a5,16(sp)
    6b00:	8dbe                	mv	s11,a5
    6b02:	4732                	lw	a4,12(sp)
    6b04:	4581                	li	a1,0
    6b06:	5354                	lw	a3,36(a4)
    6b08:	4711                	li	a4,4
    6b0a:	01470613          	add	a2,a4,20
    6b0e:	04c7f663          	bgeu	a5,a2,6b5a <_dtoa_r+0x2fa>
    6b12:	4532                	lw	a0,12(sp)
    6b14:	c2cc                	sw	a1,4(a3)
    6b16:	5e6010ef          	jal	80fc <_Balloc>
    6b1a:	842a                	mv	s0,a0
    6b1c:	e131                	bnez	a0,6b60 <_dtoa_r+0x300>
    6b1e:	66a9                	lui	a3,0xa
    6b20:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    6b24:	4601                	li	a2,0
    6b26:	1aa00593          	li	a1,426
    6b2a:	b349                	j	68ac <_dtoa_r+0x4c>
    6b2c:	d002                	sw	zero,32(sp)
    6b2e:	b7e9                	j	6af8 <_dtoa_r+0x298>
    6b30:	4785                	li	a5,1
    6b32:	d03e                	sw	a5,32(sp)
    6b34:	5792                	lw	a5,36(sp)
    6b36:	97e2                	add	a5,a5,s8
    6b38:	c83e                	sw	a5,16(sp)
    6b3a:	00178d93          	add	s11,a5,1 # fe100001 <__share_mem_end__+0xfcf80001>
    6b3e:	87ee                	mv	a5,s11
    6b40:	fdb041e3          	bgtz	s11,6b02 <_dtoa_r+0x2a2>
    6b44:	4785                	li	a5,1
    6b46:	bf75                	j	6b02 <_dtoa_r+0x2a2>
    6b48:	4905                	li	s2,1
    6b4a:	ce02                	sw	zero,28(sp)
    6b4c:	b7a9                	j	6a96 <_dtoa_r+0x236>
    6b4e:	4785                	li	a5,1
    6b50:	4705                	li	a4,1
    6b52:	c83e                	sw	a5,16(sp)
    6b54:	4d85                	li	s11,1
    6b56:	d23a                	sw	a4,36(sp)
    6b58:	b76d                	j	6b02 <_dtoa_r+0x2a2>
    6b5a:	0585                	add	a1,a1,1
    6b5c:	0706                	sll	a4,a4,0x1
    6b5e:	b775                	j	6b0a <_dtoa_r+0x2aa>
    6b60:	47b2                	lw	a5,12(sp)
    6b62:	53dc                	lw	a5,36(a5)
    6b64:	c388                	sw	a0,0(a5)
    6b66:	47b9                	li	a5,14
    6b68:	11b7ed63          	bltu	a5,s11,6c82 <_dtoa_r+0x422>
    6b6c:	10090b63          	beqz	s2,6c82 <_dtoa_r+0x422>
    6b70:	1b805c63          	blez	s8,6d28 <_dtoa_r+0x4c8>
    6b74:	00fc7793          	and	a5,s8,15
    6b78:	6729                	lui	a4,0xa
    6b7a:	1b070713          	add	a4,a4,432 # a1b0 <__mprec_tens>
    6b7e:	078e                	sll	a5,a5,0x3
    6b80:	404c5993          	sra	s3,s8,0x4
    6b84:	97ba                	add	a5,a5,a4
    6b86:	6929                	lui	s2,0xa
    6b88:	0109f693          	and	a3,s3,16
    6b8c:	4398                	lw	a4,0(a5)
    6b8e:	43c4                	lw	s1,4(a5)
    6b90:	18890913          	add	s2,s2,392 # a188 <__mprec_bigtens>
    6b94:	4a89                	li	s5,2
    6b96:	c285                	beqz	a3,6bb6 <_dtoa_r+0x356>
    6b98:	02092603          	lw	a2,32(s2)
    6b9c:	02492683          	lw	a3,36(s2)
    6ba0:	5562                	lw	a0,56(sp)
    6ba2:	55c2                	lw	a1,48(sp)
    6ba4:	c0ba                	sw	a4,64(sp)
    6ba6:	00f9f993          	and	s3,s3,15
    6baa:	da2fa0ef          	jal	114c <__divdf3>
    6bae:	4706                	lw	a4,64(sp)
    6bb0:	8a2a                	mv	s4,a0
    6bb2:	8b2e                	mv	s6,a1
    6bb4:	4a8d                	li	s5,3
    6bb6:	14099763          	bnez	s3,6d04 <_dtoa_r+0x4a4>
    6bba:	8552                	mv	a0,s4
    6bbc:	863a                	mv	a2,a4
    6bbe:	86a6                	mv	a3,s1
    6bc0:	85da                	mv	a1,s6
    6bc2:	d8afa0ef          	jal	114c <__divdf3>
    6bc6:	8a2a                	mv	s4,a0
    6bc8:	8b2e                	mv	s6,a1
    6bca:	57d2                	lw	a5,52(sp)
    6bcc:	1a078d63          	beqz	a5,6d86 <_dtoa_r+0x526>
    6bd0:	67a9                	lui	a5,0xa
    6bd2:	2907a603          	lw	a2,656(a5) # a290 <_global_impure_ptr+0x18>
    6bd6:	2947a683          	lw	a3,660(a5)
    6bda:	8552                	mv	a0,s4
    6bdc:	85da                	mv	a1,s6
    6bde:	f86fb0ef          	jal	2364 <__ledf2>
    6be2:	1a055263          	bgez	a0,6d86 <_dtoa_r+0x526>
    6be6:	1a0d8363          	beqz	s11,6d8c <_dtoa_r+0x52c>
    6bea:	47c2                	lw	a5,16(sp)
    6bec:	08f05963          	blez	a5,6c7e <_dtoa_r+0x41e>
    6bf0:	67a9                	lui	a5,0xa
    6bf2:	2e87a603          	lw	a2,744(a5) # a2e8 <_global_impure_ptr+0x70>
    6bf6:	2ec7a683          	lw	a3,748(a5)
    6bfa:	8552                	mv	a0,s4
    6bfc:	85da                	mv	a1,s6
    6bfe:	a8ffa0ef          	jal	168c <__muldf3>
    6c02:	4742                	lw	a4,16(sp)
    6c04:	fffc0493          	add	s1,s8,-1
    6c08:	8a2a                	mv	s4,a0
    6c0a:	8b2e                	mv	s6,a1
    6c0c:	0a85                	add	s5,s5,1
    6c0e:	8556                	mv	a0,s5
    6c10:	c8ba                	sw	a4,80(sp)
    6c12:	c4d2                	sw	s4,72(sp)
    6c14:	c0da                	sw	s6,64(sp)
    6c16:	885fb0ef          	jal	249a <__floatsidf>
    6c1a:	8652                	mv	a2,s4
    6c1c:	86da                	mv	a3,s6
    6c1e:	a6ffa0ef          	jal	168c <__muldf3>
    6c22:	66a9                	lui	a3,0xa
    6c24:	2f06a603          	lw	a2,752(a3) # a2f0 <_global_impure_ptr+0x78>
    6c28:	2f46a683          	lw	a3,756(a3)
    6c2c:	89d2                	mv	s3,s4
    6c2e:	895a                	mv	s2,s6
    6c30:	f2bf90ef          	jal	b5a <__adddf3>
    6c34:	4746                	lw	a4,80(sp)
    6c36:	fcc008b7          	lui	a7,0xfcc00
    6c3a:	8b2a                	mv	s6,a0
    6c3c:	00b88a33          	add	s4,a7,a1
    6c40:	14071963          	bnez	a4,6d92 <_dtoa_r+0x532>
    6c44:	6729                	lui	a4,0xa
    6c46:	2f872603          	lw	a2,760(a4) # a2f8 <_global_impure_ptr+0x80>
    6c4a:	2fc72683          	lw	a3,764(a4)
    6c4e:	854e                	mv	a0,s3
    6c50:	85ca                	mv	a1,s2
    6c52:	ea5fa0ef          	jal	1af6 <__subdf3>
    6c56:	865a                	mv	a2,s6
    6c58:	86d2                	mv	a3,s4
    6c5a:	89aa                	mv	s3,a0
    6c5c:	892e                	mv	s2,a1
    6c5e:	e6cfb0ef          	jal	22ca <__gedf2>
    6c62:	58a04963          	bgtz	a0,71f4 <_dtoa_r+0x994>
    6c66:	800007b7          	lui	a5,0x80000
    6c6a:	0147c7b3          	xor	a5,a5,s4
    6c6e:	865a                	mv	a2,s6
    6c70:	86be                	mv	a3,a5
    6c72:	854e                	mv	a0,s3
    6c74:	85ca                	mv	a1,s2
    6c76:	eeefb0ef          	jal	2364 <__ledf2>
    6c7a:	04054b63          	bltz	a0,6cd0 <_dtoa_r+0x470>
    6c7e:	5a62                	lw	s4,56(sp)
    6c80:	5b42                	lw	s6,48(sp)
    6c82:	57b6                	lw	a5,108(sp)
    6c84:	3607ca63          	bltz	a5,6ff8 <_dtoa_r+0x798>
    6c88:	4739                	li	a4,14
    6c8a:	37874763          	blt	a4,s8,6ff8 <_dtoa_r+0x798>
    6c8e:	6729                	lui	a4,0xa
    6c90:	003c1793          	sll	a5,s8,0x3
    6c94:	1b070713          	add	a4,a4,432 # a1b0 <__mprec_tens>
    6c98:	97ba                	add	a5,a5,a4
    6c9a:	0047a803          	lw	a6,4(a5) # 80000004 <__share_mem_end__+0x7ee80004>
    6c9e:	439c                	lw	a5,0(a5)
    6ca0:	ca42                	sw	a6,20(sp)
    6ca2:	c83e                	sw	a5,16(sp)
    6ca4:	5792                	lw	a5,36(sp)
    6ca6:	2607d663          	bgez	a5,6f12 <_dtoa_r+0x6b2>
    6caa:	27b04463          	bgtz	s11,6f12 <_dtoa_r+0x6b2>
    6cae:	020d9163          	bnez	s11,6cd0 <_dtoa_r+0x470>
    6cb2:	67a9                	lui	a5,0xa
    6cb4:	2f87a603          	lw	a2,760(a5) # a2f8 <_global_impure_ptr+0x80>
    6cb8:	2fc7a683          	lw	a3,764(a5)
    6cbc:	4542                	lw	a0,16(sp)
    6cbe:	45d2                	lw	a1,20(sp)
    6cc0:	9cdfa0ef          	jal	168c <__muldf3>
    6cc4:	8652                	mv	a2,s4
    6cc6:	86da                	mv	a3,s6
    6cc8:	e02fb0ef          	jal	22ca <__gedf2>
    6ccc:	52054363          	bltz	a0,71f2 <_dtoa_r+0x992>
    6cd0:	4a81                	li	s5,0
    6cd2:	4901                	li	s2,0
    6cd4:	5792                	lw	a5,36(sp)
    6cd6:	8a22                	mv	s4,s0
    6cd8:	fff7c493          	not	s1,a5
    6cdc:	4b01                	li	s6,0
    6cde:	4532                	lw	a0,12(sp)
    6ce0:	85d6                	mv	a1,s5
    6ce2:	4c4010ef          	jal	81a6 <_Bfree>
    6ce6:	20090d63          	beqz	s2,6f00 <_dtoa_r+0x6a0>
    6cea:	000b0863          	beqz	s6,6cfa <_dtoa_r+0x49a>
    6cee:	012b0663          	beq	s6,s2,6cfa <_dtoa_r+0x49a>
    6cf2:	4532                	lw	a0,12(sp)
    6cf4:	85da                	mv	a1,s6
    6cf6:	4b0010ef          	jal	81a6 <_Bfree>
    6cfa:	4532                	lw	a0,12(sp)
    6cfc:	85ca                	mv	a1,s2
    6cfe:	4a8010ef          	jal	81a6 <_Bfree>
    6d02:	aafd                	j	6f00 <_dtoa_r+0x6a0>
    6d04:	0019f693          	and	a3,s3,1
    6d08:	ce81                	beqz	a3,6d20 <_dtoa_r+0x4c0>
    6d0a:	00092603          	lw	a2,0(s2)
    6d0e:	00492683          	lw	a3,4(s2)
    6d12:	853a                	mv	a0,a4
    6d14:	85a6                	mv	a1,s1
    6d16:	977fa0ef          	jal	168c <__muldf3>
    6d1a:	0a85                	add	s5,s5,1
    6d1c:	872a                	mv	a4,a0
    6d1e:	84ae                	mv	s1,a1
    6d20:	4019d993          	sra	s3,s3,0x1
    6d24:	0921                	add	s2,s2,8
    6d26:	bd41                	j	6bb6 <_dtoa_r+0x356>
    6d28:	4a89                	li	s5,2
    6d2a:	ea0c00e3          	beqz	s8,6bca <_dtoa_r+0x36a>
    6d2e:	41800933          	neg	s2,s8
    6d32:	00f97793          	and	a5,s2,15
    6d36:	6729                	lui	a4,0xa
    6d38:	1b070713          	add	a4,a4,432 # a1b0 <__mprec_tens>
    6d3c:	078e                	sll	a5,a5,0x3
    6d3e:	97ba                	add	a5,a5,a4
    6d40:	4390                	lw	a2,0(a5)
    6d42:	43d4                	lw	a3,4(a5)
    6d44:	5562                	lw	a0,56(sp)
    6d46:	55c2                	lw	a1,48(sp)
    6d48:	69a9                	lui	s3,0xa
    6d4a:	40495913          	sra	s2,s2,0x4
    6d4e:	93ffa0ef          	jal	168c <__muldf3>
    6d52:	8a2a                	mv	s4,a0
    6d54:	8b2e                	mv	s6,a1
    6d56:	18898993          	add	s3,s3,392 # a188 <__mprec_bigtens>
    6d5a:	4781                	li	a5,0
    6d5c:	00091663          	bnez	s2,6d68 <_dtoa_r+0x508>
    6d60:	e60785e3          	beqz	a5,6bca <_dtoa_r+0x36a>
    6d64:	8a2a                	mv	s4,a0
    6d66:	b58d                	j	6bc8 <_dtoa_r+0x368>
    6d68:	00197713          	and	a4,s2,1
    6d6c:	cb09                	beqz	a4,6d7e <_dtoa_r+0x51e>
    6d6e:	0009a603          	lw	a2,0(s3)
    6d72:	0049a683          	lw	a3,4(s3)
    6d76:	0a85                	add	s5,s5,1
    6d78:	915fa0ef          	jal	168c <__muldf3>
    6d7c:	4785                	li	a5,1
    6d7e:	40195913          	sra	s2,s2,0x1
    6d82:	09a1                	add	s3,s3,8
    6d84:	bfe1                	j	6d5c <_dtoa_r+0x4fc>
    6d86:	84e2                	mv	s1,s8
    6d88:	876e                	mv	a4,s11
    6d8a:	b551                	j	6c0e <_dtoa_r+0x3ae>
    6d8c:	84e2                	mv	s1,s8
    6d8e:	4701                	li	a4,0
    6d90:	bdbd                	j	6c0e <_dtoa_r+0x3ae>
    6d92:	fff70793          	add	a5,a4,-1
    6d96:	66a9                	lui	a3,0xa
    6d98:	1b068693          	add	a3,a3,432 # a1b0 <__mprec_tens>
    6d9c:	078e                	sll	a5,a5,0x3
    6d9e:	97b6                	add	a5,a5,a3
    6da0:	4390                	lw	a2,0(a5)
    6da2:	43d4                	lw	a3,4(a5)
    6da4:	00e407b3          	add	a5,s0,a4
    6da8:	c0be                	sw	a5,64(sp)
    6daa:	5782                	lw	a5,32(sp)
    6dac:	cbcd                	beqz	a5,6e5e <_dtoa_r+0x5fe>
    6dae:	67a9                	lui	a5,0xa
    6db0:	2887a503          	lw	a0,648(a5) # a288 <_global_impure_ptr+0x10>
    6db4:	28c7a583          	lw	a1,652(a5)
    6db8:	c4d2                	sw	s4,72(sp)
    6dba:	b92fa0ef          	jal	114c <__divdf3>
    6dbe:	865a                	mv	a2,s6
    6dc0:	86d2                	mv	a3,s4
    6dc2:	d35fa0ef          	jal	1af6 <__subdf3>
    6dc6:	67a9                	lui	a5,0xa
    6dc8:	2947a803          	lw	a6,660(a5) # a294 <_global_impure_ptr+0x1c>
    6dcc:	2907a783          	lw	a5,656(a5)
    6dd0:	8aaa                	mv	s5,a0
    6dd2:	cac2                	sw	a6,84(sp)
    6dd4:	c8be                	sw	a5,80(sp)
    6dd6:	67a9                	lui	a5,0xa
    6dd8:	2ec7a803          	lw	a6,748(a5) # a2ec <_global_impure_ptr+0x74>
    6ddc:	2e87a783          	lw	a5,744(a5)
    6de0:	8b2e                	mv	s6,a1
    6de2:	8a22                	mv	s4,s0
    6de4:	c4be                	sw	a5,72(sp)
    6de6:	c6c2                	sw	a6,76(sp)
    6de8:	85ca                	mv	a1,s2
    6dea:	854e                	mv	a0,s3
    6dec:	e4afb0ef          	jal	2436 <__fixdfsi>
    6df0:	ccaa                	sw	a0,88(sp)
    6df2:	ea8fb0ef          	jal	249a <__floatsidf>
    6df6:	862a                	mv	a2,a0
    6df8:	86ae                	mv	a3,a1
    6dfa:	854e                	mv	a0,s3
    6dfc:	85ca                	mv	a1,s2
    6dfe:	cf9fa0ef          	jal	1af6 <__subdf3>
    6e02:	47e6                	lw	a5,88(sp)
    6e04:	0a05                	add	s4,s4,1
    6e06:	8656                	mv	a2,s5
    6e08:	03078793          	add	a5,a5,48
    6e0c:	fefa0fa3          	sb	a5,-1(s4)
    6e10:	86da                	mv	a3,s6
    6e12:	892a                	mv	s2,a0
    6e14:	89ae                	mv	s3,a1
    6e16:	d4efb0ef          	jal	2364 <__ledf2>
    6e1a:	0e054363          	bltz	a0,6f00 <_dtoa_r+0x6a0>
    6e1e:	4546                	lw	a0,80(sp)
    6e20:	45d6                	lw	a1,84(sp)
    6e22:	864a                	mv	a2,s2
    6e24:	86ce                	mv	a3,s3
    6e26:	cd1fa0ef          	jal	1af6 <__subdf3>
    6e2a:	8656                	mv	a2,s5
    6e2c:	86da                	mv	a3,s6
    6e2e:	d36fb0ef          	jal	2364 <__ledf2>
    6e32:	16054e63          	bltz	a0,6fae <_dtoa_r+0x74e>
    6e36:	4786                	lw	a5,64(sp)
    6e38:	e4fa03e3          	beq	s4,a5,6c7e <_dtoa_r+0x41e>
    6e3c:	4626                	lw	a2,72(sp)
    6e3e:	46b6                	lw	a3,76(sp)
    6e40:	8556                	mv	a0,s5
    6e42:	85da                	mv	a1,s6
    6e44:	849fa0ef          	jal	168c <__muldf3>
    6e48:	4626                	lw	a2,72(sp)
    6e4a:	46b6                	lw	a3,76(sp)
    6e4c:	8aaa                	mv	s5,a0
    6e4e:	8b2e                	mv	s6,a1
    6e50:	854a                	mv	a0,s2
    6e52:	85ce                	mv	a1,s3
    6e54:	839fa0ef          	jal	168c <__muldf3>
    6e58:	89aa                	mv	s3,a0
    6e5a:	892e                	mv	s2,a1
    6e5c:	b771                	j	6de8 <_dtoa_r+0x588>
    6e5e:	85d2                	mv	a1,s4
    6e60:	82dfa0ef          	jal	168c <__muldf3>
    6e64:	4786                	lw	a5,64(sp)
    6e66:	8b2a                	mv	s6,a0
    6e68:	c8ae                	sw	a1,80(sp)
    6e6a:	c4be                	sw	a5,72(sp)
    6e6c:	67a9                	lui	a5,0xa
    6e6e:	2ec7a803          	lw	a6,748(a5) # a2ec <_global_impure_ptr+0x74>
    6e72:	2e87a783          	lw	a5,744(a5)
    6e76:	8aa2                	mv	s5,s0
    6e78:	cec2                	sw	a6,92(sp)
    6e7a:	ccbe                	sw	a5,88(sp)
    6e7c:	85ca                	mv	a1,s2
    6e7e:	854e                	mv	a0,s3
    6e80:	db6fb0ef          	jal	2436 <__fixdfsi>
    6e84:	8a2a                	mv	s4,a0
    6e86:	e14fb0ef          	jal	249a <__floatsidf>
    6e8a:	862a                	mv	a2,a0
    6e8c:	86ae                	mv	a3,a1
    6e8e:	854e                	mv	a0,s3
    6e90:	85ca                	mv	a1,s2
    6e92:	c65fa0ef          	jal	1af6 <__subdf3>
    6e96:	030a0793          	add	a5,s4,48
    6e9a:	00fa8023          	sb	a5,0(s5)
    6e9e:	4786                	lw	a5,64(sp)
    6ea0:	0a85                	add	s5,s5,1
    6ea2:	89aa                	mv	s3,a0
    6ea4:	892e                	mv	s2,a1
    6ea6:	04fa9f63          	bne	s5,a5,6f04 <_dtoa_r+0x6a4>
    6eaa:	6a29                	lui	s4,0xa
    6eac:	288a2603          	lw	a2,648(s4) # a288 <_global_impure_ptr+0x10>
    6eb0:	28ca2683          	lw	a3,652(s4)
    6eb4:	45c6                	lw	a1,80(sp)
    6eb6:	855a                	mv	a0,s6
    6eb8:	ca3f90ef          	jal	b5a <__adddf3>
    6ebc:	862a                	mv	a2,a0
    6ebe:	86ae                	mv	a3,a1
    6ec0:	854e                	mv	a0,s3
    6ec2:	85ca                	mv	a1,s2
    6ec4:	c06fb0ef          	jal	22ca <__gedf2>
    6ec8:	0ea04263          	bgtz	a0,6fac <_dtoa_r+0x74c>
    6ecc:	46c6                	lw	a3,80(sp)
    6ece:	288a2503          	lw	a0,648(s4)
    6ed2:	28ca2583          	lw	a1,652(s4)
    6ed6:	865a                	mv	a2,s6
    6ed8:	c1ffa0ef          	jal	1af6 <__subdf3>
    6edc:	862a                	mv	a2,a0
    6ede:	86ae                	mv	a3,a1
    6ee0:	854e                	mv	a0,s3
    6ee2:	85ca                	mv	a1,s2
    6ee4:	c80fb0ef          	jal	2364 <__ledf2>
    6ee8:	d8055be3          	bgez	a0,6c7e <_dtoa_r+0x41e>
    6eec:	03000793          	li	a5,48
    6ef0:	4a26                	lw	s4,72(sp)
    6ef2:	fffa0713          	add	a4,s4,-1
    6ef6:	c4ba                	sw	a4,72(sp)
    6ef8:	fffa4703          	lbu	a4,-1(s4)
    6efc:	fef70ae3          	beq	a4,a5,6ef0 <_dtoa_r+0x690>
    6f00:	8c26                	mv	s8,s1
    6f02:	a069                	j	6f8c <_dtoa_r+0x72c>
    6f04:	4666                	lw	a2,88(sp)
    6f06:	46f6                	lw	a3,92(sp)
    6f08:	f84fa0ef          	jal	168c <__muldf3>
    6f0c:	89aa                	mv	s3,a0
    6f0e:	892e                	mv	s2,a1
    6f10:	b7b5                	j	6e7c <_dtoa_r+0x61c>
    6f12:	66a9                	lui	a3,0xa
    6f14:	84da                	mv	s1,s6
    6f16:	2ec6ab83          	lw	s7,748(a3) # a2ec <_global_impure_ptr+0x74>
    6f1a:	2e86ab03          	lw	s6,744(a3)
    6f1e:	8952                	mv	s2,s4
    6f20:	00140c93          	add	s9,s0,1
    6f24:	9da2                	add	s11,s11,s0
    6f26:	4642                	lw	a2,16(sp)
    6f28:	46d2                	lw	a3,20(sp)
    6f2a:	854a                	mv	a0,s2
    6f2c:	85a6                	mv	a1,s1
    6f2e:	a1efa0ef          	jal	114c <__divdf3>
    6f32:	d04fb0ef          	jal	2436 <__fixdfsi>
    6f36:	8aaa                	mv	s5,a0
    6f38:	d62fb0ef          	jal	249a <__floatsidf>
    6f3c:	4642                	lw	a2,16(sp)
    6f3e:	46d2                	lw	a3,20(sp)
    6f40:	8a66                	mv	s4,s9
    6f42:	f4afa0ef          	jal	168c <__muldf3>
    6f46:	86ae                	mv	a3,a1
    6f48:	862a                	mv	a2,a0
    6f4a:	85a6                	mv	a1,s1
    6f4c:	854a                	mv	a0,s2
    6f4e:	ba9fa0ef          	jal	1af6 <__subdf3>
    6f52:	030a8693          	add	a3,s5,48
    6f56:	fedc8fa3          	sb	a3,-1(s9)
    6f5a:	099d9263          	bne	s11,s9,6fde <_dtoa_r+0x77e>
    6f5e:	862a                	mv	a2,a0
    6f60:	86ae                	mv	a3,a1
    6f62:	bf9f90ef          	jal	b5a <__adddf3>
    6f66:	4642                	lw	a2,16(sp)
    6f68:	46d2                	lw	a3,20(sp)
    6f6a:	8baa                	mv	s7,a0
    6f6c:	8b2e                	mv	s6,a1
    6f6e:	b5cfb0ef          	jal	22ca <__gedf2>
    6f72:	06a04463          	bgtz	a0,6fda <_dtoa_r+0x77a>
    6f76:	4642                	lw	a2,16(sp)
    6f78:	46d2                	lw	a3,20(sp)
    6f7a:	855e                	mv	a0,s7
    6f7c:	85da                	mv	a1,s6
    6f7e:	ae2fb0ef          	jal	2260 <__eqdf2>
    6f82:	e509                	bnez	a0,6f8c <_dtoa_r+0x72c>
    6f84:	001afa93          	and	s5,s5,1
    6f88:	040a9963          	bnez	s5,6fda <_dtoa_r+0x77a>
    6f8c:	45e2                	lw	a1,24(sp)
    6f8e:	4532                	lw	a0,12(sp)
    6f90:	0c05                	add	s8,s8,1
    6f92:	214010ef          	jal	81a6 <_Bfree>
    6f96:	57f2                	lw	a5,60(sp)
    6f98:	000a0023          	sb	zero,0(s4)
    6f9c:	0187a023          	sw	s8,0(a5)
    6fa0:	57a2                	lw	a5,40(sp)
    6fa2:	44078563          	beqz	a5,73ec <_dtoa_r+0xb8c>
    6fa6:	0147a023          	sw	s4,0(a5)
    6faa:	a189                	j	73ec <_dtoa_r+0xb8c>
    6fac:	8a56                	mv	s4,s5
    6fae:	87d2                	mv	a5,s4
    6fb0:	03900713          	li	a4,57
    6fb4:	8a3e                	mv	s4,a5
    6fb6:	fff7c683          	lbu	a3,-1(a5)
    6fba:	17fd                	add	a5,a5,-1
    6fbc:	00e69963          	bne	a3,a4,6fce <_dtoa_r+0x76e>
    6fc0:	fef41ae3          	bne	s0,a5,6fb4 <_dtoa_r+0x754>
    6fc4:	03000713          	li	a4,48
    6fc8:	0485                	add	s1,s1,1
    6fca:	00e40023          	sb	a4,0(s0)
    6fce:	0007c703          	lbu	a4,0(a5)
    6fd2:	0705                	add	a4,a4,1
    6fd4:	00e78023          	sb	a4,0(a5)
    6fd8:	b725                	j	6f00 <_dtoa_r+0x6a0>
    6fda:	84e2                	mv	s1,s8
    6fdc:	bfc9                	j	6fae <_dtoa_r+0x74e>
    6fde:	865a                	mv	a2,s6
    6fe0:	86de                	mv	a3,s7
    6fe2:	eaafa0ef          	jal	168c <__muldf3>
    6fe6:	4601                	li	a2,0
    6fe8:	4681                	li	a3,0
    6fea:	892a                	mv	s2,a0
    6fec:	84ae                	mv	s1,a1
    6fee:	0c85                	add	s9,s9,1
    6ff0:	a70fb0ef          	jal	2260 <__eqdf2>
    6ff4:	f90d                	bnez	a0,6f26 <_dtoa_r+0x6c6>
    6ff6:	bf59                	j	6f8c <_dtoa_r+0x72c>
    6ff8:	5702                	lw	a4,32(sp)
    6ffa:	1a070063          	beqz	a4,719a <_dtoa_r+0x93a>
    6ffe:	46f2                	lw	a3,28(sp)
    7000:	4705                	li	a4,1
    7002:	16d74363          	blt	a4,a3,7168 <_dtoa_r+0x908>
    7006:	4716                	lw	a4,68(sp)
    7008:	43378793          	add	a5,a5,1075
    700c:	e709                	bnez	a4,7016 <_dtoa_r+0x7b6>
    700e:	5726                	lw	a4,104(sp)
    7010:	03600793          	li	a5,54
    7014:	8f99                	sub	a5,a5,a4
    7016:	8aea                	mv	s5,s10
    7018:	89de                	mv	s3,s7
    701a:	4532                	lw	a0,12(sp)
    701c:	4585                	li	a1,1
    701e:	9bbe                	add	s7,s7,a5
    7020:	9cbe                	add	s9,s9,a5
    7022:	408010ef          	jal	842a <__i2b>
    7026:	892a                	mv	s2,a0
    7028:	00098e63          	beqz	s3,7044 <_dtoa_r+0x7e4>
    702c:	01905c63          	blez	s9,7044 <_dtoa_r+0x7e4>
    7030:	87ce                	mv	a5,s3
    7032:	013cd363          	bge	s9,s3,7038 <_dtoa_r+0x7d8>
    7036:	87e6                	mv	a5,s9
    7038:	40fb8bb3          	sub	s7,s7,a5
    703c:	40f989b3          	sub	s3,s3,a5
    7040:	40fc8cb3          	sub	s9,s9,a5
    7044:	040d0163          	beqz	s10,7086 <_dtoa_r+0x826>
    7048:	5782                	lw	a5,32(sp)
    704a:	14078c63          	beqz	a5,71a2 <_dtoa_r+0x942>
    704e:	020a8363          	beqz	s5,7074 <_dtoa_r+0x814>
    7052:	4532                	lw	a0,12(sp)
    7054:	85ca                	mv	a1,s2
    7056:	8656                	mv	a2,s5
    7058:	57e010ef          	jal	85d6 <__pow5mult>
    705c:	85aa                	mv	a1,a0
    705e:	4662                	lw	a2,24(sp)
    7060:	892a                	mv	s2,a0
    7062:	4532                	lw	a0,12(sp)
    7064:	3fa010ef          	jal	845e <__multiply>
    7068:	84aa                	mv	s1,a0
    706a:	45e2                	lw	a1,24(sp)
    706c:	4532                	lw	a0,12(sp)
    706e:	138010ef          	jal	81a6 <_Bfree>
    7072:	cc26                	sw	s1,24(sp)
    7074:	415d0633          	sub	a2,s10,s5
    7078:	015d0763          	beq	s10,s5,7086 <_dtoa_r+0x826>
    707c:	45e2                	lw	a1,24(sp)
    707e:	4532                	lw	a0,12(sp)
    7080:	556010ef          	jal	85d6 <__pow5mult>
    7084:	cc2a                	sw	a0,24(sp)
    7086:	4532                	lw	a0,12(sp)
    7088:	4585                	li	a1,1
    708a:	3a0010ef          	jal	842a <__i2b>
    708e:	57b2                	lw	a5,44(sp)
    7090:	8aaa                	mv	s5,a0
    7092:	36078d63          	beqz	a5,740c <_dtoa_r+0xbac>
    7096:	85aa                	mv	a1,a0
    7098:	4532                	lw	a0,12(sp)
    709a:	863e                	mv	a2,a5
    709c:	4d01                	li	s10,0
    709e:	538010ef          	jal	85d6 <__pow5mult>
    70a2:	4772                	lw	a4,28(sp)
    70a4:	4785                	li	a5,1
    70a6:	8aaa                	mv	s5,a0
    70a8:	02e7c363          	blt	a5,a4,70ce <_dtoa_r+0x86e>
    70ac:	4d01                	li	s10,0
    70ae:	000a1d63          	bnez	s4,70c8 <_dtoa_r+0x868>
    70b2:	00cb1793          	sll	a5,s6,0xc
    70b6:	eb89                	bnez	a5,70c8 <_dtoa_r+0x868>
    70b8:	014b5793          	srl	a5,s6,0x14
    70bc:	7ff7f793          	and	a5,a5,2047
    70c0:	c781                	beqz	a5,70c8 <_dtoa_r+0x868>
    70c2:	0b85                	add	s7,s7,1
    70c4:	0c85                	add	s9,s9,1
    70c6:	4d05                	li	s10,1
    70c8:	57b2                	lw	a5,44(sp)
    70ca:	4505                	li	a0,1
    70cc:	cf89                	beqz	a5,70e6 <_dtoa_r+0x886>
    70ce:	010aa783          	lw	a5,16(s5)
    70d2:	078d                	add	a5,a5,3
    70d4:	078a                	sll	a5,a5,0x2
    70d6:	97d6                	add	a5,a5,s5
    70d8:	43c8                	lw	a0,4(a5)
    70da:	2a0010ef          	jal	837a <__hi0bits>
    70de:	02000793          	li	a5,32
    70e2:	40a78533          	sub	a0,a5,a0
    70e6:	9566                	add	a0,a0,s9
    70e8:	897d                	and	a0,a0,31
    70ea:	c171                	beqz	a0,71ae <_dtoa_r+0x94e>
    70ec:	02000793          	li	a5,32
    70f0:	8f89                	sub	a5,a5,a0
    70f2:	4711                	li	a4,4
    70f4:	0af75963          	bge	a4,a5,71a6 <_dtoa_r+0x946>
    70f8:	47f1                	li	a5,28
    70fa:	8f89                	sub	a5,a5,a0
    70fc:	9bbe                	add	s7,s7,a5
    70fe:	99be                	add	s3,s3,a5
    7100:	9cbe                	add	s9,s9,a5
    7102:	01705863          	blez	s7,7112 <_dtoa_r+0x8b2>
    7106:	45e2                	lw	a1,24(sp)
    7108:	4532                	lw	a0,12(sp)
    710a:	865e                	mv	a2,s7
    710c:	59e010ef          	jal	86aa <__lshift>
    7110:	cc2a                	sw	a0,24(sp)
    7112:	01905863          	blez	s9,7122 <_dtoa_r+0x8c2>
    7116:	4532                	lw	a0,12(sp)
    7118:	85d6                	mv	a1,s5
    711a:	8666                	mv	a2,s9
    711c:	58e010ef          	jal	86aa <__lshift>
    7120:	8aaa                	mv	s5,a0
    7122:	57d2                	lw	a5,52(sp)
    7124:	c7d9                	beqz	a5,71b2 <_dtoa_r+0x952>
    7126:	4562                	lw	a0,24(sp)
    7128:	85d6                	mv	a1,s5
    712a:	67a010ef          	jal	87a4 <__mcmp>
    712e:	08055263          	bgez	a0,71b2 <_dtoa_r+0x952>
    7132:	45e2                	lw	a1,24(sp)
    7134:	4532                	lw	a0,12(sp)
    7136:	4681                	li	a3,0
    7138:	4629                	li	a2,10
    713a:	0c8010ef          	jal	8202 <__multadd>
    713e:	5782                	lw	a5,32(sp)
    7140:	cc2a                	sw	a0,24(sp)
    7142:	fffc0493          	add	s1,s8,-1
    7146:	2c078a63          	beqz	a5,741a <_dtoa_r+0xbba>
    714a:	4532                	lw	a0,12(sp)
    714c:	85ca                	mv	a1,s2
    714e:	4681                	li	a3,0
    7150:	4629                	li	a2,10
    7152:	0b0010ef          	jal	8202 <__multadd>
    7156:	47c2                	lw	a5,16(sp)
    7158:	892a                	mv	s2,a0
    715a:	0af04363          	bgtz	a5,7200 <_dtoa_r+0x9a0>
    715e:	4772                	lw	a4,28(sp)
    7160:	4789                	li	a5,2
    7162:	06e7c063          	blt	a5,a4,71c2 <_dtoa_r+0x962>
    7166:	a869                	j	7200 <_dtoa_r+0x9a0>
    7168:	fffd8a93          	add	s5,s11,-1 # 3fefffff <__share_mem_end__+0x3ed7ffff>
    716c:	015d4963          	blt	s10,s5,717e <_dtoa_r+0x91e>
    7170:	415d0ab3          	sub	s5,s10,s5
    7174:	000dcf63          	bltz	s11,7192 <_dtoa_r+0x932>
    7178:	89de                	mv	s3,s7
    717a:	87ee                	mv	a5,s11
    717c:	bd79                	j	701a <_dtoa_r+0x7ba>
    717e:	5732                	lw	a4,44(sp)
    7180:	41aa87b3          	sub	a5,s5,s10
    7184:	89de                	mv	s3,s7
    7186:	97ba                	add	a5,a5,a4
    7188:	d63e                	sw	a5,44(sp)
    718a:	8d56                	mv	s10,s5
    718c:	87ee                	mv	a5,s11
    718e:	4a81                	li	s5,0
    7190:	b569                	j	701a <_dtoa_r+0x7ba>
    7192:	41bb89b3          	sub	s3,s7,s11
    7196:	4781                	li	a5,0
    7198:	b549                	j	701a <_dtoa_r+0x7ba>
    719a:	8aea                	mv	s5,s10
    719c:	89de                	mv	s3,s7
    719e:	4901                	li	s2,0
    71a0:	b561                	j	7028 <_dtoa_r+0x7c8>
    71a2:	866a                	mv	a2,s10
    71a4:	bde1                	j	707c <_dtoa_r+0x81c>
    71a6:	f4e78ee3          	beq	a5,a4,7102 <_dtoa_r+0x8a2>
    71aa:	07f1                	add	a5,a5,28
    71ac:	bf81                	j	70fc <_dtoa_r+0x89c>
    71ae:	4781                	li	a5,0
    71b0:	bfed                	j	71aa <_dtoa_r+0x94a>
    71b2:	c86e                	sw	s11,16(sp)
    71b4:	84e2                	mv	s1,s8
    71b6:	05b04263          	bgtz	s11,71fa <_dtoa_r+0x99a>
    71ba:	4772                	lw	a4,28(sp)
    71bc:	4789                	li	a5,2
    71be:	02e7de63          	bge	a5,a4,71fa <_dtoa_r+0x99a>
    71c2:	47c2                	lw	a5,16(sp)
    71c4:	b00798e3          	bnez	a5,6cd4 <_dtoa_r+0x474>
    71c8:	4532                	lw	a0,12(sp)
    71ca:	85d6                	mv	a1,s5
    71cc:	4681                	li	a3,0
    71ce:	4615                	li	a2,5
    71d0:	032010ef          	jal	8202 <__multadd>
    71d4:	8aaa                	mv	s5,a0
    71d6:	85aa                	mv	a1,a0
    71d8:	4562                	lw	a0,24(sp)
    71da:	5ca010ef          	jal	87a4 <__mcmp>
    71de:	aea05be3          	blez	a0,6cd4 <_dtoa_r+0x474>
    71e2:	03100793          	li	a5,49
    71e6:	00140a13          	add	s4,s0,1
    71ea:	00f40023          	sb	a5,0(s0)
    71ee:	0485                	add	s1,s1,1
    71f0:	b4f5                	j	6cdc <_dtoa_r+0x47c>
    71f2:	84e2                	mv	s1,s8
    71f4:	4a81                	li	s5,0
    71f6:	4901                	li	s2,0
    71f8:	b7ed                	j	71e2 <_dtoa_r+0x982>
    71fa:	5782                	lw	a5,32(sp)
    71fc:	22078263          	beqz	a5,7420 <_dtoa_r+0xbc0>
    7200:	01305863          	blez	s3,7210 <_dtoa_r+0x9b0>
    7204:	4532                	lw	a0,12(sp)
    7206:	85ca                	mv	a1,s2
    7208:	864e                	mv	a2,s3
    720a:	4a0010ef          	jal	86aa <__lshift>
    720e:	892a                	mv	s2,a0
    7210:	854a                	mv	a0,s2
    7212:	020d0f63          	beqz	s10,7250 <_dtoa_r+0x9f0>
    7216:	00492583          	lw	a1,4(s2)
    721a:	4532                	lw	a0,12(sp)
    721c:	6e1000ef          	jal	80fc <_Balloc>
    7220:	89aa                	mv	s3,a0
    7222:	e909                	bnez	a0,7234 <_dtoa_r+0x9d4>
    7224:	66a9                	lui	a3,0xa
    7226:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    722a:	4601                	li	a2,0
    722c:	2ea00593          	li	a1,746
    7230:	e7cff06f          	j	68ac <_dtoa_r+0x4c>
    7234:	01092603          	lw	a2,16(s2)
    7238:	00c90593          	add	a1,s2,12
    723c:	0531                	add	a0,a0,12
    723e:	0609                	add	a2,a2,2
    7240:	060a                	sll	a2,a2,0x2
    7242:	fd3fa0ef          	jal	2214 <memcpy>
    7246:	4532                	lw	a0,12(sp)
    7248:	4605                	li	a2,1
    724a:	85ce                	mv	a1,s3
    724c:	45e010ef          	jal	86aa <__lshift>
    7250:	47c2                	lw	a5,16(sp)
    7252:	8b4a                	mv	s6,s2
    7254:	00140c13          	add	s8,s0,1
    7258:	97a2                	add	a5,a5,s0
    725a:	c83e                	sw	a5,16(sp)
    725c:	892a                	mv	s2,a0
    725e:	001a7993          	and	s3,s4,1
    7262:	4562                	lw	a0,24(sp)
    7264:	85d6                	mv	a1,s5
    7266:	fffc0d13          	add	s10,s8,-1
    726a:	cc6ff0ef          	jal	6730 <quorem>
    726e:	8caa                	mv	s9,a0
    7270:	03050d93          	add	s11,a0,48
    7274:	4562                	lw	a0,24(sp)
    7276:	85da                	mv	a1,s6
    7278:	52c010ef          	jal	87a4 <__mcmp>
    727c:	8baa                	mv	s7,a0
    727e:	4532                	lw	a0,12(sp)
    7280:	85d6                	mv	a1,s5
    7282:	864a                	mv	a2,s2
    7284:	556010ef          	jal	87da <__mdiff>
    7288:	4554                	lw	a3,12(a0)
    728a:	85aa                	mv	a1,a0
    728c:	4705                	li	a4,1
    728e:	e699                	bnez	a3,729c <_dtoa_r+0xa3c>
    7290:	d02a                	sw	a0,32(sp)
    7292:	4562                	lw	a0,24(sp)
    7294:	510010ef          	jal	87a4 <__mcmp>
    7298:	5582                	lw	a1,32(sp)
    729a:	872a                	mv	a4,a0
    729c:	4532                	lw	a0,12(sp)
    729e:	d03a                	sw	a4,32(sp)
    72a0:	8a62                	mv	s4,s8
    72a2:	705000ef          	jal	81a6 <_Bfree>
    72a6:	47f2                	lw	a5,28(sp)
    72a8:	5702                	lw	a4,32(sp)
    72aa:	00f766b3          	or	a3,a4,a5
    72ae:	0136e6b3          	or	a3,a3,s3
    72b2:	ee81                	bnez	a3,72ca <_dtoa_r+0xa6a>
    72b4:	03900713          	li	a4,57
    72b8:	04ed8763          	beq	s11,a4,7306 <_dtoa_r+0xaa6>
    72bc:	01705463          	blez	s7,72c4 <_dtoa_r+0xa64>
    72c0:	031c8d93          	add	s11,s9,49
    72c4:	01bd0023          	sb	s11,0(s10) # 3ff00000 <__share_mem_end__+0x3ed80000>
    72c8:	bc19                	j	6cde <_dtoa_r+0x47e>
    72ca:	000bc963          	bltz	s7,72dc <_dtoa_r+0xa7c>
    72ce:	47f2                	lw	a5,28(sp)
    72d0:	0177ebb3          	or	s7,a5,s7
    72d4:	013bebb3          	or	s7,s7,s3
    72d8:	040b9863          	bnez	s7,7328 <_dtoa_r+0xac8>
    72dc:	fee054e3          	blez	a4,72c4 <_dtoa_r+0xa64>
    72e0:	45e2                	lw	a1,24(sp)
    72e2:	4532                	lw	a0,12(sp)
    72e4:	4605                	li	a2,1
    72e6:	3c4010ef          	jal	86aa <__lshift>
    72ea:	85d6                	mv	a1,s5
    72ec:	cc2a                	sw	a0,24(sp)
    72ee:	4b6010ef          	jal	87a4 <__mcmp>
    72f2:	00a04663          	bgtz	a0,72fe <_dtoa_r+0xa9e>
    72f6:	f579                	bnez	a0,72c4 <_dtoa_r+0xa64>
    72f8:	001df713          	and	a4,s11,1
    72fc:	d761                	beqz	a4,72c4 <_dtoa_r+0xa64>
    72fe:	03900713          	li	a4,57
    7302:	faed9fe3          	bne	s11,a4,72c0 <_dtoa_r+0xa60>
    7306:	03900793          	li	a5,57
    730a:	00fd0023          	sb	a5,0(s10)
    730e:	87d2                	mv	a5,s4
    7310:	03900693          	li	a3,57
    7314:	8a3e                	mv	s4,a5
    7316:	fffa4703          	lbu	a4,-1(s4)
    731a:	17fd                	add	a5,a5,-1
    731c:	0ad70563          	beq	a4,a3,73c6 <_dtoa_r+0xb66>
    7320:	0705                	add	a4,a4,1
    7322:	00e78023          	sb	a4,0(a5)
    7326:	ba65                	j	6cde <_dtoa_r+0x47e>
    7328:	00e05b63          	blez	a4,733e <_dtoa_r+0xade>
    732c:	03900713          	li	a4,57
    7330:	fced8be3          	beq	s11,a4,7306 <_dtoa_r+0xaa6>
    7334:	001d8793          	add	a5,s11,1
    7338:	00fd0023          	sb	a5,0(s10)
    733c:	b24d                	j	6cde <_dtoa_r+0x47e>
    733e:	47c2                	lw	a5,16(sp)
    7340:	ffbc0fa3          	sb	s11,-1(s8)
    7344:	05878763          	beq	a5,s8,7392 <_dtoa_r+0xb32>
    7348:	45e2                	lw	a1,24(sp)
    734a:	4532                	lw	a0,12(sp)
    734c:	4681                	li	a3,0
    734e:	4629                	li	a2,10
    7350:	6b3000ef          	jal	8202 <__multadd>
    7354:	cc2a                	sw	a0,24(sp)
    7356:	4681                	li	a3,0
    7358:	4532                	lw	a0,12(sp)
    735a:	4629                	li	a2,10
    735c:	85da                	mv	a1,s6
    735e:	012b1863          	bne	s6,s2,736e <_dtoa_r+0xb0e>
    7362:	6a1000ef          	jal	8202 <__multadd>
    7366:	8b2a                	mv	s6,a0
    7368:	892a                	mv	s2,a0
    736a:	0c05                	add	s8,s8,1
    736c:	bddd                	j	7262 <_dtoa_r+0xa02>
    736e:	695000ef          	jal	8202 <__multadd>
    7372:	8b2a                	mv	s6,a0
    7374:	4532                	lw	a0,12(sp)
    7376:	85ca                	mv	a1,s2
    7378:	4681                	li	a3,0
    737a:	4629                	li	a2,10
    737c:	687000ef          	jal	8202 <__multadd>
    7380:	892a                	mv	s2,a0
    7382:	b7e5                	j	736a <_dtoa_r+0xb0a>
    7384:	47c2                	lw	a5,16(sp)
    7386:	4a05                	li	s4,1
    7388:	00f05363          	blez	a5,738e <_dtoa_r+0xb2e>
    738c:	8a3e                	mv	s4,a5
    738e:	9a22                	add	s4,s4,s0
    7390:	4b01                	li	s6,0
    7392:	45e2                	lw	a1,24(sp)
    7394:	4532                	lw	a0,12(sp)
    7396:	4605                	li	a2,1
    7398:	312010ef          	jal	86aa <__lshift>
    739c:	85d6                	mv	a1,s5
    739e:	cc2a                	sw	a0,24(sp)
    73a0:	404010ef          	jal	87a4 <__mcmp>
    73a4:	f6a045e3          	bgtz	a0,730e <_dtoa_r+0xaae>
    73a8:	e501                	bnez	a0,73b0 <_dtoa_r+0xb50>
    73aa:	001df793          	and	a5,s11,1
    73ae:	f3a5                	bnez	a5,730e <_dtoa_r+0xaae>
    73b0:	87d2                	mv	a5,s4
    73b2:	03000713          	li	a4,48
    73b6:	8a3e                	mv	s4,a5
    73b8:	fff7c683          	lbu	a3,-1(a5)
    73bc:	17fd                	add	a5,a5,-1
    73be:	fee68ce3          	beq	a3,a4,73b6 <_dtoa_r+0xb56>
    73c2:	91dff06f          	j	6cde <_dtoa_r+0x47e>
    73c6:	f4f417e3          	bne	s0,a5,7314 <_dtoa_r+0xab4>
    73ca:	03100793          	li	a5,49
    73ce:	0485                	add	s1,s1,1
    73d0:	00f40023          	sb	a5,0(s0)
    73d4:	90bff06f          	j	6cde <_dtoa_r+0x47e>
    73d8:	5722                	lw	a4,40(sp)
    73da:	67a9                	lui	a5,0xa
    73dc:	d9c78413          	add	s0,a5,-612 # 9d9c <s_wdgs+0x1a0>
    73e0:	c711                	beqz	a4,73ec <_dtoa_r+0xb8c>
    73e2:	67a9                	lui	a5,0xa
    73e4:	da478793          	add	a5,a5,-604 # 9da4 <s_wdgs+0x1a8>
    73e8:	5722                	lw	a4,40(sp)
    73ea:	c31c                	sw	a5,0(a4)
    73ec:	50ba                	lw	ra,172(sp)
    73ee:	8522                	mv	a0,s0
    73f0:	542a                	lw	s0,168(sp)
    73f2:	549a                	lw	s1,164(sp)
    73f4:	590a                	lw	s2,160(sp)
    73f6:	49fa                	lw	s3,156(sp)
    73f8:	4a6a                	lw	s4,152(sp)
    73fa:	4ada                	lw	s5,148(sp)
    73fc:	4b4a                	lw	s6,144(sp)
    73fe:	4bba                	lw	s7,140(sp)
    7400:	4c2a                	lw	s8,136(sp)
    7402:	4c9a                	lw	s9,132(sp)
    7404:	4d0a                	lw	s10,128(sp)
    7406:	5df6                	lw	s11,124(sp)
    7408:	614d                	add	sp,sp,176
    740a:	8082                	ret
    740c:	4772                	lw	a4,28(sp)
    740e:	4785                	li	a5,1
    7410:	c8e7dee3          	bge	a5,a4,70ac <_dtoa_r+0x84c>
    7414:	4d01                	li	s10,0
    7416:	4505                	li	a0,1
    7418:	b1f9                	j	70e6 <_dtoa_r+0x886>
    741a:	47c2                	lw	a5,16(sp)
    741c:	d8f05fe3          	blez	a5,71ba <_dtoa_r+0x95a>
    7420:	4981                	li	s3,0
    7422:	4562                	lw	a0,24(sp)
    7424:	85d6                	mv	a1,s5
    7426:	b0aff0ef          	jal	6730 <quorem>
    742a:	47c2                	lw	a5,16(sp)
    742c:	01340733          	add	a4,s0,s3
    7430:	03050d93          	add	s11,a0,48
    7434:	01b70023          	sb	s11,0(a4)
    7438:	0985                	add	s3,s3,1
    743a:	f4f9d5e3          	bge	s3,a5,7384 <_dtoa_r+0xb24>
    743e:	45e2                	lw	a1,24(sp)
    7440:	4532                	lw	a0,12(sp)
    7442:	4681                	li	a3,0
    7444:	4629                	li	a2,10
    7446:	5bd000ef          	jal	8202 <__multadd>
    744a:	cc2a                	sw	a0,24(sp)
    744c:	bfd9                	j	7422 <_dtoa_r+0xbc2>

0000744e <__sflush_r>:
    744e:	00c59783          	lh	a5,12(a1)
    7452:	1101                	add	sp,sp,-32
    7454:	cc22                	sw	s0,24(sp)
    7456:	ca26                	sw	s1,20(sp)
    7458:	ce06                	sw	ra,28(sp)
    745a:	c84a                	sw	s2,16(sp)
    745c:	c64e                	sw	s3,12(sp)
    745e:	0087f713          	and	a4,a5,8
    7462:	84aa                	mv	s1,a0
    7464:	842e                	mv	s0,a1
    7466:	e779                	bnez	a4,7534 <__sflush_r+0xe6>
    7468:	41d8                	lw	a4,4(a1)
    746a:	00e04563          	bgtz	a4,7474 <__sflush_r+0x26>
    746e:	41b8                	lw	a4,64(a1)
    7470:	0ae05b63          	blez	a4,7526 <__sflush_r+0xd8>
    7474:	5458                	lw	a4,44(s0)
    7476:	cb45                	beqz	a4,7526 <__sflush_r+0xd8>
    7478:	0004a903          	lw	s2,0(s1)
    747c:	01379693          	sll	a3,a5,0x13
    7480:	0004a023          	sw	zero,0(s1)
    7484:	500c                	lw	a1,32(s0)
    7486:	0606de63          	bgez	a3,7502 <__sflush_r+0xb4>
    748a:	4870                	lw	a2,84(s0)
    748c:	00c45783          	lhu	a5,12(s0)
    7490:	8b91                	and	a5,a5,4
    7492:	c799                	beqz	a5,74a0 <__sflush_r+0x52>
    7494:	405c                	lw	a5,4(s0)
    7496:	8e1d                	sub	a2,a2,a5
    7498:	585c                	lw	a5,52(s0)
    749a:	c399                	beqz	a5,74a0 <__sflush_r+0x52>
    749c:	403c                	lw	a5,64(s0)
    749e:	8e1d                	sub	a2,a2,a5
    74a0:	545c                	lw	a5,44(s0)
    74a2:	500c                	lw	a1,32(s0)
    74a4:	4681                	li	a3,0
    74a6:	8526                	mv	a0,s1
    74a8:	9782                	jalr	a5
    74aa:	577d                	li	a4,-1
    74ac:	00c45783          	lhu	a5,12(s0)
    74b0:	00e51d63          	bne	a0,a4,74ca <__sflush_r+0x7c>
    74b4:	4094                	lw	a3,0(s1)
    74b6:	4775                	li	a4,29
    74b8:	06d76963          	bltu	a4,a3,752a <__sflush_r+0xdc>
    74bc:	20400737          	lui	a4,0x20400
    74c0:	0705                	add	a4,a4,1 # 20400001 <__share_mem_end__+0x1f280001>
    74c2:	00d75733          	srl	a4,a4,a3
    74c6:	8b05                	and	a4,a4,1
    74c8:	c32d                	beqz	a4,752a <__sflush_r+0xdc>
    74ca:	4818                	lw	a4,16(s0)
    74cc:	00042223          	sw	zero,4(s0)
    74d0:	c018                	sw	a4,0(s0)
    74d2:	01379713          	sll	a4,a5,0x13
    74d6:	00075863          	bgez	a4,74e6 <__sflush_r+0x98>
    74da:	57fd                	li	a5,-1
    74dc:	00f51463          	bne	a0,a5,74e4 <__sflush_r+0x96>
    74e0:	409c                	lw	a5,0(s1)
    74e2:	e391                	bnez	a5,74e6 <__sflush_r+0x98>
    74e4:	c868                	sw	a0,84(s0)
    74e6:	584c                	lw	a1,52(s0)
    74e8:	0124a023          	sw	s2,0(s1)
    74ec:	cd8d                	beqz	a1,7526 <__sflush_r+0xd8>
    74ee:	04440793          	add	a5,s0,68
    74f2:	00f58563          	beq	a1,a5,74fc <__sflush_r+0xae>
    74f6:	8526                	mv	a0,s1
    74f8:	752010ef          	jal	8c4a <_free_r>
    74fc:	02042a23          	sw	zero,52(s0)
    7500:	a01d                	j	7526 <__sflush_r+0xd8>
    7502:	4601                	li	a2,0
    7504:	4685                	li	a3,1
    7506:	8526                	mv	a0,s1
    7508:	9702                	jalr	a4
    750a:	57fd                	li	a5,-1
    750c:	862a                	mv	a2,a0
    750e:	f6f51fe3          	bne	a0,a5,748c <__sflush_r+0x3e>
    7512:	409c                	lw	a5,0(s1)
    7514:	dfa5                	beqz	a5,748c <__sflush_r+0x3e>
    7516:	4775                	li	a4,29
    7518:	00e78563          	beq	a5,a4,7522 <__sflush_r+0xd4>
    751c:	4759                	li	a4,22
    751e:	04e79463          	bne	a5,a4,7566 <__sflush_r+0x118>
    7522:	0124a023          	sw	s2,0(s1)
    7526:	4501                	li	a0,0
    7528:	a0b1                	j	7574 <__sflush_r+0x126>
    752a:	0407e793          	or	a5,a5,64
    752e:	07c2                	sll	a5,a5,0x10
    7530:	87c1                	sra	a5,a5,0x10
    7532:	a835                	j	756e <__sflush_r+0x120>
    7534:	0105a983          	lw	s3,16(a1)
    7538:	fe0987e3          	beqz	s3,7526 <__sflush_r+0xd8>
    753c:	0005a903          	lw	s2,0(a1)
    7540:	8b8d                	and	a5,a5,3
    7542:	0135a023          	sw	s3,0(a1)
    7546:	41390933          	sub	s2,s2,s3
    754a:	4701                	li	a4,0
    754c:	e391                	bnez	a5,7550 <__sflush_r+0x102>
    754e:	49d8                	lw	a4,20(a1)
    7550:	c418                	sw	a4,8(s0)
    7552:	fd205ae3          	blez	s2,7526 <__sflush_r+0xd8>
    7556:	541c                	lw	a5,40(s0)
    7558:	500c                	lw	a1,32(s0)
    755a:	86ca                	mv	a3,s2
    755c:	864e                	mv	a2,s3
    755e:	8526                	mv	a0,s1
    7560:	9782                	jalr	a5
    7562:	02a04063          	bgtz	a0,7582 <__sflush_r+0x134>
    7566:	00c41783          	lh	a5,12(s0)
    756a:	0407e793          	or	a5,a5,64
    756e:	00f41623          	sh	a5,12(s0)
    7572:	557d                	li	a0,-1
    7574:	40f2                	lw	ra,28(sp)
    7576:	4462                	lw	s0,24(sp)
    7578:	44d2                	lw	s1,20(sp)
    757a:	4942                	lw	s2,16(sp)
    757c:	49b2                	lw	s3,12(sp)
    757e:	6105                	add	sp,sp,32
    7580:	8082                	ret
    7582:	99aa                	add	s3,s3,a0
    7584:	40a90933          	sub	s2,s2,a0
    7588:	b7e9                	j	7552 <__sflush_r+0x104>

0000758a <_fflush_r>:
    758a:	499c                	lw	a5,16(a1)
    758c:	cfa9                	beqz	a5,75e6 <_fflush_r+0x5c>
    758e:	1101                	add	sp,sp,-32
    7590:	cc22                	sw	s0,24(sp)
    7592:	ce06                	sw	ra,28(sp)
    7594:	842a                	mv	s0,a0
    7596:	c511                	beqz	a0,75a2 <_fflush_r+0x18>
    7598:	4d1c                	lw	a5,24(a0)
    759a:	e781                	bnez	a5,75a2 <_fflush_r+0x18>
    759c:	c62e                	sw	a1,12(sp)
    759e:	28fd                	jal	769c <__sinit>
    75a0:	45b2                	lw	a1,12(sp)
    75a2:	67a9                	lui	a5,0xa
    75a4:	14c78793          	add	a5,a5,332 # a14c <__sf_fake_stdin>
    75a8:	00f59c63          	bne	a1,a5,75c0 <_fflush_r+0x36>
    75ac:	404c                	lw	a1,4(s0)
    75ae:	00c59783          	lh	a5,12(a1)
    75b2:	c78d                	beqz	a5,75dc <_fflush_r+0x52>
    75b4:	8522                	mv	a0,s0
    75b6:	4462                	lw	s0,24(sp)
    75b8:	40f2                	lw	ra,28(sp)
    75ba:	6105                	add	sp,sp,32
    75bc:	e93ff06f          	j	744e <__sflush_r>
    75c0:	67a9                	lui	a5,0xa
    75c2:	12c78793          	add	a5,a5,300 # a12c <__sf_fake_stdout>
    75c6:	00f59463          	bne	a1,a5,75ce <_fflush_r+0x44>
    75ca:	440c                	lw	a1,8(s0)
    75cc:	b7cd                	j	75ae <_fflush_r+0x24>
    75ce:	67a9                	lui	a5,0xa
    75d0:	10c78793          	add	a5,a5,268 # a10c <__sf_fake_stderr>
    75d4:	fcf59de3          	bne	a1,a5,75ae <_fflush_r+0x24>
    75d8:	444c                	lw	a1,12(s0)
    75da:	bfd1                	j	75ae <_fflush_r+0x24>
    75dc:	40f2                	lw	ra,28(sp)
    75de:	4462                	lw	s0,24(sp)
    75e0:	4501                	li	a0,0
    75e2:	6105                	add	sp,sp,32
    75e4:	8082                	ret
    75e6:	4501                	li	a0,0
    75e8:	8082                	ret

000075ea <std>:
    75ea:	1141                	add	sp,sp,-16
    75ec:	c422                	sw	s0,8(sp)
    75ee:	c606                	sw	ra,12(sp)
    75f0:	842a                	mv	s0,a0
    75f2:	00b51623          	sh	a1,12(a0)
    75f6:	00c51723          	sh	a2,14(a0)
    75fa:	00052023          	sw	zero,0(a0)
    75fe:	00052223          	sw	zero,4(a0)
    7602:	00052423          	sw	zero,8(a0)
    7606:	06052223          	sw	zero,100(a0)
    760a:	00052823          	sw	zero,16(a0)
    760e:	00052a23          	sw	zero,20(a0)
    7612:	00052c23          	sw	zero,24(a0)
    7616:	4621                	li	a2,8
    7618:	4581                	li	a1,0
    761a:	05c50513          	add	a0,a0,92
    761e:	c0dfa0ef          	jal	222a <memset>
    7622:	67a5                	lui	a5,0x9
    7624:	26a78793          	add	a5,a5,618 # 926a <__sread>
    7628:	d05c                	sw	a5,36(s0)
    762a:	67a5                	lui	a5,0x9
    762c:	29a78793          	add	a5,a5,666 # 929a <__swrite>
    7630:	d41c                	sw	a5,40(s0)
    7632:	67a5                	lui	a5,0x9
    7634:	2e878793          	add	a5,a5,744 # 92e8 <__sseek>
    7638:	d45c                	sw	a5,44(s0)
    763a:	67a5                	lui	a5,0x9
    763c:	31e78793          	add	a5,a5,798 # 931e <__sclose>
    7640:	40b2                	lw	ra,12(sp)
    7642:	d000                	sw	s0,32(s0)
    7644:	d81c                	sw	a5,48(s0)
    7646:	4422                	lw	s0,8(sp)
    7648:	0141                	add	sp,sp,16
    764a:	8082                	ret

0000764c <_cleanup_r>:
    764c:	659d                	lui	a1,0x7
    764e:	58a58593          	add	a1,a1,1418 # 758a <_fflush_r>
    7652:	aa91                	j	77a6 <_fwalk_reent>

00007654 <__sfmoreglue>:
    7654:	1141                	add	sp,sp,-16
    7656:	c226                	sw	s1,4(sp)
    7658:	06800793          	li	a5,104
    765c:	fff58493          	add	s1,a1,-1
    7660:	02f484b3          	mul	s1,s1,a5
    7664:	c04a                	sw	s2,0(sp)
    7666:	892e                	mv	s2,a1
    7668:	c422                	sw	s0,8(sp)
    766a:	c606                	sw	ra,12(sp)
    766c:	07448593          	add	a1,s1,116
    7670:	67c010ef          	jal	8cec <_malloc_r>
    7674:	842a                	mv	s0,a0
    7676:	cd01                	beqz	a0,768e <__sfmoreglue+0x3a>
    7678:	00052023          	sw	zero,0(a0)
    767c:	01252223          	sw	s2,4(a0)
    7680:	0531                	add	a0,a0,12
    7682:	c408                	sw	a0,8(s0)
    7684:	06848613          	add	a2,s1,104
    7688:	4581                	li	a1,0
    768a:	ba1fa0ef          	jal	222a <memset>
    768e:	40b2                	lw	ra,12(sp)
    7690:	8522                	mv	a0,s0
    7692:	4422                	lw	s0,8(sp)
    7694:	4492                	lw	s1,4(sp)
    7696:	4902                	lw	s2,0(sp)
    7698:	0141                	add	sp,sp,16
    769a:	8082                	ret

0000769c <__sinit>:
    769c:	4d1c                	lw	a5,24(a0)
    769e:	e7a5                	bnez	a5,7706 <__sinit+0x6a>
    76a0:	1141                	add	sp,sp,-16
    76a2:	679d                	lui	a5,0x7
    76a4:	c422                	sw	s0,8(sp)
    76a6:	c606                	sw	ra,12(sp)
    76a8:	64c78793          	add	a5,a5,1612 # 764c <_cleanup_r>
    76ac:	d51c                	sw	a5,40(a0)
    76ae:	67a9                	lui	a5,0xa
    76b0:	2787a783          	lw	a5,632(a5) # a278 <_global_impure_ptr>
    76b4:	04052423          	sw	zero,72(a0)
    76b8:	04052623          	sw	zero,76(a0)
    76bc:	04052823          	sw	zero,80(a0)
    76c0:	842a                	mv	s0,a0
    76c2:	00f51463          	bne	a0,a5,76ca <__sinit+0x2e>
    76c6:	4785                	li	a5,1
    76c8:	cd1c                	sw	a5,24(a0)
    76ca:	8522                	mv	a0,s0
    76cc:	2835                	jal	7708 <__sfp>
    76ce:	c048                	sw	a0,4(s0)
    76d0:	8522                	mv	a0,s0
    76d2:	281d                	jal	7708 <__sfp>
    76d4:	c408                	sw	a0,8(s0)
    76d6:	8522                	mv	a0,s0
    76d8:	2805                	jal	7708 <__sfp>
    76da:	c448                	sw	a0,12(s0)
    76dc:	4048                	lw	a0,4(s0)
    76de:	4601                	li	a2,0
    76e0:	4591                	li	a1,4
    76e2:	f09ff0ef          	jal	75ea <std>
    76e6:	4408                	lw	a0,8(s0)
    76e8:	4605                	li	a2,1
    76ea:	45a5                	li	a1,9
    76ec:	effff0ef          	jal	75ea <std>
    76f0:	4448                	lw	a0,12(s0)
    76f2:	4609                	li	a2,2
    76f4:	45c9                	li	a1,18
    76f6:	ef5ff0ef          	jal	75ea <std>
    76fa:	4785                	li	a5,1
    76fc:	40b2                	lw	ra,12(sp)
    76fe:	cc1c                	sw	a5,24(s0)
    7700:	4422                	lw	s0,8(sp)
    7702:	0141                	add	sp,sp,16
    7704:	8082                	ret
    7706:	8082                	ret

00007708 <__sfp>:
    7708:	1141                	add	sp,sp,-16
    770a:	67a9                	lui	a5,0xa
    770c:	c226                	sw	s1,4(sp)
    770e:	2787a483          	lw	s1,632(a5) # a278 <_global_impure_ptr>
    7712:	c04a                	sw	s2,0(sp)
    7714:	c606                	sw	ra,12(sp)
    7716:	4c9c                	lw	a5,24(s1)
    7718:	c422                	sw	s0,8(sp)
    771a:	892a                	mv	s2,a0
    771c:	e399                	bnez	a5,7722 <__sfp+0x1a>
    771e:	8526                	mv	a0,s1
    7720:	3fb5                	jal	769c <__sinit>
    7722:	04848493          	add	s1,s1,72
    7726:	4480                	lw	s0,8(s1)
    7728:	40dc                	lw	a5,4(s1)
    772a:	17fd                	add	a5,a5,-1
    772c:	0007d663          	bgez	a5,7738 <__sfp+0x30>
    7730:	409c                	lw	a5,0(s1)
    7732:	cfb9                	beqz	a5,7790 <__sfp+0x88>
    7734:	4084                	lw	s1,0(s1)
    7736:	bfc5                	j	7726 <__sfp+0x1e>
    7738:	00c41703          	lh	a4,12(s0)
    773c:	e739                	bnez	a4,778a <__sfp+0x82>
    773e:	77c1                	lui	a5,0xffff0
    7740:	0785                	add	a5,a5,1 # ffff0001 <__share_mem_end__+0xfee70001>
    7742:	06042223          	sw	zero,100(s0)
    7746:	00042023          	sw	zero,0(s0)
    774a:	00042223          	sw	zero,4(s0)
    774e:	00042423          	sw	zero,8(s0)
    7752:	c45c                	sw	a5,12(s0)
    7754:	00042823          	sw	zero,16(s0)
    7758:	00042a23          	sw	zero,20(s0)
    775c:	00042c23          	sw	zero,24(s0)
    7760:	4621                	li	a2,8
    7762:	4581                	li	a1,0
    7764:	05c40513          	add	a0,s0,92
    7768:	ac3fa0ef          	jal	222a <memset>
    776c:	02042a23          	sw	zero,52(s0)
    7770:	02042c23          	sw	zero,56(s0)
    7774:	04042423          	sw	zero,72(s0)
    7778:	04042623          	sw	zero,76(s0)
    777c:	40b2                	lw	ra,12(sp)
    777e:	8522                	mv	a0,s0
    7780:	4422                	lw	s0,8(sp)
    7782:	4492                	lw	s1,4(sp)
    7784:	4902                	lw	s2,0(sp)
    7786:	0141                	add	sp,sp,16
    7788:	8082                	ret
    778a:	06840413          	add	s0,s0,104
    778e:	bf71                	j	772a <__sfp+0x22>
    7790:	4591                	li	a1,4
    7792:	854a                	mv	a0,s2
    7794:	ec1ff0ef          	jal	7654 <__sfmoreglue>
    7798:	c088                	sw	a0,0(s1)
    779a:	842a                	mv	s0,a0
    779c:	fd41                	bnez	a0,7734 <__sfp+0x2c>
    779e:	47b1                	li	a5,12
    77a0:	00f92023          	sw	a5,0(s2)
    77a4:	bfe1                	j	777c <__sfp+0x74>

000077a6 <_fwalk_reent>:
    77a6:	7179                	add	sp,sp,-48
    77a8:	d422                	sw	s0,40(sp)
    77aa:	d04a                	sw	s2,32(sp)
    77ac:	ce4e                	sw	s3,28(sp)
    77ae:	cc52                	sw	s4,24(sp)
    77b0:	c85a                	sw	s6,16(sp)
    77b2:	c65e                	sw	s7,12(sp)
    77b4:	d606                	sw	ra,44(sp)
    77b6:	d226                	sw	s1,36(sp)
    77b8:	ca56                	sw	s5,20(sp)
    77ba:	892a                	mv	s2,a0
    77bc:	8a2e                	mv	s4,a1
    77be:	04850413          	add	s0,a0,72
    77c2:	4981                	li	s3,0
    77c4:	4b05                	li	s6,1
    77c6:	5bfd                	li	s7,-1
    77c8:	4404                	lw	s1,8(s0)
    77ca:	00442a83          	lw	s5,4(s0)
    77ce:	1afd                	add	s5,s5,-1
    77d0:	020ad063          	bgez	s5,77f0 <_fwalk_reent+0x4a>
    77d4:	4000                	lw	s0,0(s0)
    77d6:	f86d                	bnez	s0,77c8 <_fwalk_reent+0x22>
    77d8:	50b2                	lw	ra,44(sp)
    77da:	5422                	lw	s0,40(sp)
    77dc:	5492                	lw	s1,36(sp)
    77de:	5902                	lw	s2,32(sp)
    77e0:	4a62                	lw	s4,24(sp)
    77e2:	4ad2                	lw	s5,20(sp)
    77e4:	4b42                	lw	s6,16(sp)
    77e6:	4bb2                	lw	s7,12(sp)
    77e8:	854e                	mv	a0,s3
    77ea:	49f2                	lw	s3,28(sp)
    77ec:	6145                	add	sp,sp,48
    77ee:	8082                	ret
    77f0:	00c4d783          	lhu	a5,12(s1)
    77f4:	00fb7b63          	bgeu	s6,a5,780a <_fwalk_reent+0x64>
    77f8:	00e49783          	lh	a5,14(s1)
    77fc:	01778763          	beq	a5,s7,780a <_fwalk_reent+0x64>
    7800:	85a6                	mv	a1,s1
    7802:	854a                	mv	a0,s2
    7804:	9a02                	jalr	s4
    7806:	00a9e9b3          	or	s3,s3,a0
    780a:	06848493          	add	s1,s1,104
    780e:	b7c1                	j	77ce <_fwalk_reent+0x28>

00007810 <rshift>:
    7810:	01052803          	lw	a6,16(a0)
    7814:	01450693          	add	a3,a0,20
    7818:	4055de13          	sra	t3,a1,0x5
    781c:	87b6                	mv	a5,a3
    781e:	070e5263          	bge	t3,a6,7882 <rshift+0x72>
    7822:	00281893          	sll	a7,a6,0x2
    7826:	002e1793          	sll	a5,t3,0x2
    782a:	89fd                	and	a1,a1,31
    782c:	98b6                	add	a7,a7,a3
    782e:	97b6                	add	a5,a5,a3
    7830:	e185                	bnez	a1,7850 <rshift+0x40>
    7832:	8636                	mv	a2,a3
    7834:	873e                	mv	a4,a5
    7836:	07176d63          	bltu	a4,a7,78b0 <rshift+0xa0>
    783a:	ffd78713          	add	a4,a5,-3
    783e:	4781                	li	a5,0
    7840:	00e8e663          	bltu	a7,a4,784c <rshift+0x3c>
    7844:	41c80833          	sub	a6,a6,t3
    7848:	00281793          	sll	a5,a6,0x2
    784c:	97b6                	add	a5,a5,a3
    784e:	a815                	j	7882 <rshift+0x72>
    7850:	4390                	lw	a2,0(a5)
    7852:	02000e93          	li	t4,32
    7856:	40be8eb3          	sub	t4,t4,a1
    785a:	00b65633          	srl	a2,a2,a1
    785e:	00478713          	add	a4,a5,4
    7862:	8f36                	mv	t5,a3
    7864:	03176863          	bltu	a4,a7,7894 <rshift+0x84>
    7868:	00178713          	add	a4,a5,1
    786c:	4781                	li	a5,0
    786e:	00e8e663          	bltu	a7,a4,787a <rshift+0x6a>
    7872:	41c807b3          	sub	a5,a6,t3
    7876:	078a                	sll	a5,a5,0x2
    7878:	17f1                	add	a5,a5,-4
    787a:	97b6                	add	a5,a5,a3
    787c:	c390                	sw	a2,0(a5)
    787e:	c211                	beqz	a2,7882 <rshift+0x72>
    7880:	0791                	add	a5,a5,4
    7882:	40d78733          	sub	a4,a5,a3
    7886:	8709                	sra	a4,a4,0x2
    7888:	c918                	sw	a4,16(a0)
    788a:	00d79463          	bne	a5,a3,7892 <rshift+0x82>
    788e:	00052a23          	sw	zero,20(a0)
    7892:	8082                	ret
    7894:	00072303          	lw	t1,0(a4)
    7898:	0f11                	add	t5,t5,4
    789a:	01d31333          	sll	t1,t1,t4
    789e:	00c36633          	or	a2,t1,a2
    78a2:	fecf2e23          	sw	a2,-4(t5)
    78a6:	4310                	lw	a2,0(a4)
    78a8:	0711                	add	a4,a4,4
    78aa:	00b65633          	srl	a2,a2,a1
    78ae:	bf5d                	j	7864 <rshift+0x54>
    78b0:	430c                	lw	a1,0(a4)
    78b2:	0711                	add	a4,a4,4
    78b4:	c20c                	sw	a1,0(a2)
    78b6:	0611                	add	a2,a2,4
    78b8:	bfbd                	j	7836 <rshift+0x26>

000078ba <__hexdig_fun>:
    78ba:	fd050713          	add	a4,a0,-48
    78be:	0ff77713          	zext.b	a4,a4
    78c2:	46a5                	li	a3,9
    78c4:	87aa                	mv	a5,a0
    78c6:	00e6e763          	bltu	a3,a4,78d4 <__hexdig_fun+0x1a>
    78ca:	fe050793          	add	a5,a0,-32
    78ce:	0ff7f513          	zext.b	a0,a5
    78d2:	8082                	ret
    78d4:	f9f50713          	add	a4,a0,-97
    78d8:	0ff77713          	zext.b	a4,a4
    78dc:	4695                	li	a3,5
    78de:	00e6e563          	bltu	a3,a4,78e8 <__hexdig_fun+0x2e>
    78e2:	fb950793          	add	a5,a0,-71
    78e6:	b7e5                	j	78ce <__hexdig_fun+0x14>
    78e8:	fbf50713          	add	a4,a0,-65
    78ec:	0ff77713          	zext.b	a4,a4
    78f0:	4501                	li	a0,0
    78f2:	fee6e0e3          	bltu	a3,a4,78d2 <__hexdig_fun+0x18>
    78f6:	fd978793          	add	a5,a5,-39
    78fa:	bfd1                	j	78ce <__hexdig_fun+0x14>

000078fc <__gethex>:
    78fc:	711d                	add	sp,sp,-96
    78fe:	c0da                	sw	s6,64(sp)
    7900:	8b3e                	mv	s6,a5
    7902:	67a9                	lui	a5,0xa
    7904:	16c7a783          	lw	a5,364(a5) # a16c <_C_numeric_locale>
    7908:	c22a                	sw	a0,4(sp)
    790a:	cca2                	sw	s0,88(sp)
    790c:	853e                	mv	a0,a5
    790e:	c6ce                	sw	s3,76(sp)
    7910:	c4d2                	sw	s4,72(sp)
    7912:	dc62                	sw	s8,56(sp)
    7914:	c43e                	sw	a5,8(sp)
    7916:	8c3a                	mv	s8,a4
    7918:	ce86                	sw	ra,92(sp)
    791a:	caa6                	sw	s1,84(sp)
    791c:	c8ca                	sw	s2,80(sp)
    791e:	c2d6                	sw	s5,68(sp)
    7920:	de5e                	sw	s7,60(sp)
    7922:	da66                	sw	s9,52(sp)
    7924:	d86a                	sw	s10,48(sp)
    7926:	d66e                	sw	s11,44(sp)
    7928:	c62e                	sw	a1,12(sp)
    792a:	89b2                	mv	s3,a2
    792c:	c836                	sw	a3,16(sp)
    792e:	e29fd0ef          	jal	5756 <strlen>
    7932:	47a2                	lw	a5,8(sp)
    7934:	8a2a                	mv	s4,a0
    7936:	03000713          	li	a4,48
    793a:	97aa                	add	a5,a5,a0
    793c:	fff7c783          	lbu	a5,-1(a5)
    7940:	ca3e                	sw	a5,20(sp)
    7942:	47b2                	lw	a5,12(sp)
    7944:	4380                	lw	s0,0(a5)
    7946:	00240793          	add	a5,s0,2
    794a:	893e                	mv	s2,a5
    794c:	0007c503          	lbu	a0,0(a5)
    7950:	0785                	add	a5,a5,1
    7952:	fee50ce3          	beq	a0,a4,794a <__gethex+0x4e>
    7956:	40890433          	sub	s0,s2,s0
    795a:	1479                	add	s0,s0,-2
    795c:	f5fff0ef          	jal	78ba <__hexdig_fun>
    7960:	e93d                	bnez	a0,79d6 <__gethex+0xda>
    7962:	45a2                	lw	a1,8(sp)
    7964:	8652                	mv	a2,s4
    7966:	854a                	mv	a0,s2
    7968:	1bd010ef          	jal	9324 <strncmp>
    796c:	84aa                	mv	s1,a0
    796e:	e169                	bnez	a0,7a30 <__gethex+0x134>
    7970:	01490cb3          	add	s9,s2,s4
    7974:	000cc503          	lbu	a0,0(s9)
    7978:	4b85                	li	s7,1
    797a:	f41ff0ef          	jal	78ba <__hexdig_fun>
    797e:	c525                	beqz	a0,79e6 <__gethex+0xea>
    7980:	8966                	mv	s2,s9
    7982:	03000793          	li	a5,48
    7986:	00094503          	lbu	a0,0(s2)
    798a:	00f50a63          	beq	a0,a5,799e <__gethex+0xa2>
    798e:	f2dff0ef          	jal	78ba <__hexdig_fun>
    7992:	00153b93          	seqz	s7,a0
    7996:	8de6                	mv	s11,s9
    7998:	4405                	li	s0,1
    799a:	8cca                	mv	s9,s2
    799c:	a021                	j	79a4 <__gethex+0xa8>
    799e:	0905                	add	s2,s2,1
    79a0:	b7dd                	j	7986 <__gethex+0x8a>
    79a2:	0c85                	add	s9,s9,1
    79a4:	000cc503          	lbu	a0,0(s9)
    79a8:	f13ff0ef          	jal	78ba <__hexdig_fun>
    79ac:	f97d                	bnez	a0,79a2 <__gethex+0xa6>
    79ae:	45a2                	lw	a1,8(sp)
    79b0:	8652                	mv	a2,s4
    79b2:	8566                	mv	a0,s9
    79b4:	171010ef          	jal	9324 <strncmp>
    79b8:	e505                	bnez	a0,79e0 <__gethex+0xe4>
    79ba:	000d9963          	bnez	s11,79cc <__gethex+0xd0>
    79be:	9cd2                	add	s9,s9,s4
    79c0:	8de6                	mv	s11,s9
    79c2:	000cc503          	lbu	a0,0(s9)
    79c6:	ef5ff0ef          	jal	78ba <__hexdig_fun>
    79ca:	e909                	bnez	a0,79dc <__gethex+0xe0>
    79cc:	419d8db3          	sub	s11,s11,s9
    79d0:	002d9493          	sll	s1,s11,0x2
    79d4:	a809                	j	79e6 <__gethex+0xea>
    79d6:	4b81                	li	s7,0
    79d8:	4d81                	li	s11,0
    79da:	b7c1                	j	799a <__gethex+0x9e>
    79dc:	0c85                	add	s9,s9,1
    79de:	b7d5                	j	79c2 <__gethex+0xc6>
    79e0:	4481                	li	s1,0
    79e2:	fe0d95e3          	bnez	s11,79cc <__gethex+0xd0>
    79e6:	000cc683          	lbu	a3,0(s9)
    79ea:	05000613          	li	a2,80
    79ee:	8ae6                	mv	s5,s9
    79f0:	0df6f693          	and	a3,a3,223
    79f4:	06c69e63          	bne	a3,a2,7a70 <__gethex+0x174>
    79f8:	001cc783          	lbu	a5,1(s9)
    79fc:	02b00693          	li	a3,43
    7a00:	02d78c63          	beq	a5,a3,7a38 <__gethex+0x13c>
    7a04:	02d00693          	li	a3,45
    7a08:	02d78c63          	beq	a5,a3,7a40 <__gethex+0x144>
    7a0c:	001c8a93          	add	s5,s9,1
    7a10:	4d01                	li	s10,0
    7a12:	000ac503          	lbu	a0,0(s5)
    7a16:	ea5ff0ef          	jal	78ba <__hexdig_fun>
    7a1a:	fff50613          	add	a2,a0,-1
    7a1e:	0ff67613          	zext.b	a2,a2
    7a22:	45e1                	li	a1,24
    7a24:	ff050d93          	add	s11,a0,-16
    7a28:	02c5f263          	bgeu	a1,a2,7a4c <__gethex+0x150>
    7a2c:	8ae6                	mv	s5,s9
    7a2e:	a089                	j	7a70 <__gethex+0x174>
    7a30:	8cca                	mv	s9,s2
    7a32:	4481                	li	s1,0
    7a34:	4b85                	li	s7,1
    7a36:	bf45                	j	79e6 <__gethex+0xea>
    7a38:	4d01                	li	s10,0
    7a3a:	002c8a93          	add	s5,s9,2
    7a3e:	bfd1                	j	7a12 <__gethex+0x116>
    7a40:	4d05                	li	s10,1
    7a42:	bfe5                	j	7a3a <__gethex+0x13e>
    7a44:	030d8db3          	mul	s11,s11,a6
    7a48:	9daa                	add	s11,s11,a0
    7a4a:	1dc1                	add	s11,s11,-16
    7a4c:	001ac503          	lbu	a0,1(s5)
    7a50:	0a85                	add	s5,s5,1
    7a52:	e69ff0ef          	jal	78ba <__hexdig_fun>
    7a56:	fff50613          	add	a2,a0,-1
    7a5a:	0ff67613          	zext.b	a2,a2
    7a5e:	45e1                	li	a1,24
    7a60:	4829                	li	a6,10
    7a62:	fec5f1e3          	bgeu	a1,a2,7a44 <__gethex+0x148>
    7a66:	000d0463          	beqz	s10,7a6e <__gethex+0x172>
    7a6a:	41b00db3          	neg	s11,s11
    7a6e:	94ee                	add	s1,s1,s11
    7a70:	47b2                	lw	a5,12(sp)
    7a72:	0157a023          	sw	s5,0(a5)
    7a76:	020b8563          	beqz	s7,7aa0 <__gethex+0x1a4>
    7a7a:	4919                	li	s2,6
    7a7c:	c011                	beqz	s0,7a80 <__gethex+0x184>
    7a7e:	4901                	li	s2,0
    7a80:	40f6                	lw	ra,92(sp)
    7a82:	4466                	lw	s0,88(sp)
    7a84:	44d6                	lw	s1,84(sp)
    7a86:	49b6                	lw	s3,76(sp)
    7a88:	4a26                	lw	s4,72(sp)
    7a8a:	4a96                	lw	s5,68(sp)
    7a8c:	4b06                	lw	s6,64(sp)
    7a8e:	5bf2                	lw	s7,60(sp)
    7a90:	5c62                	lw	s8,56(sp)
    7a92:	5cd2                	lw	s9,52(sp)
    7a94:	5d42                	lw	s10,48(sp)
    7a96:	5db2                	lw	s11,44(sp)
    7a98:	854a                	mv	a0,s2
    7a9a:	4946                	lw	s2,80(sp)
    7a9c:	6125                	add	sp,sp,96
    7a9e:	8082                	ret
    7aa0:	412c87b3          	sub	a5,s9,s2
    7aa4:	17fd                	add	a5,a5,-1
    7aa6:	4581                	li	a1,0
    7aa8:	469d                	li	a3,7
    7aaa:	02f6c163          	blt	a3,a5,7acc <__gethex+0x1d0>
    7aae:	4512                	lw	a0,4(sp)
    7ab0:	25b1                	jal	80fc <_Balloc>
    7ab2:	842a                	mv	s0,a0
    7ab4:	ed19                	bnez	a0,7ad2 <__gethex+0x1d6>
    7ab6:	66a9                	lui	a3,0xa
    7ab8:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    7abc:	4601                	li	a2,0
    7abe:	0de00593          	li	a1,222
    7ac2:	6529                	lui	a0,0xa
    7ac4:	e2450513          	add	a0,a0,-476 # 9e24 <s_wdgs+0x228>
    7ac8:	addfc0ef          	jal	45a4 <__assert_func>
    7acc:	0585                	add	a1,a1,1
    7ace:	8785                	sra	a5,a5,0x1
    7ad0:	bfe9                	j	7aaa <__gethex+0x1ae>
    7ad2:	4605                	li	a2,1
    7ad4:	01450b93          	add	s7,a0,20
    7ad8:	414607b3          	sub	a5,a2,s4
    7adc:	8dde                	mv	s11,s7
    7ade:	4d01                	li	s10,0
    7ae0:	4a81                	li	s5,0
    7ae2:	cc3e                	sw	a5,24(sp)
    7ae4:	07996f63          	bltu	s2,s9,7b62 <__gethex+0x266>
    7ae8:	004d8913          	add	s2,s11,4
    7aec:	41790933          	sub	s2,s2,s7
    7af0:	015da023          	sw	s5,0(s11)
    7af4:	40295913          	sra	s2,s2,0x2
    7af8:	01242823          	sw	s2,16(s0)
    7afc:	8556                	mv	a0,s5
    7afe:	07d000ef          	jal	837a <__hi0bits>
    7b02:	0009aa03          	lw	s4,0(s3)
    7b06:	0916                	sll	s2,s2,0x5
    7b08:	40a90933          	sub	s2,s2,a0
    7b0c:	0d2a5163          	bge	s4,s2,7bce <__gethex+0x2d2>
    7b10:	41490933          	sub	s2,s2,s4
    7b14:	85ca                	mv	a1,s2
    7b16:	8522                	mv	a0,s0
    7b18:	0b8010ef          	jal	8bd0 <__any_on>
    7b1c:	8d2a                	mv	s10,a0
    7b1e:	c10d                	beqz	a0,7b40 <__gethex+0x244>
    7b20:	fff90693          	add	a3,s2,-1
    7b24:	4056d713          	sra	a4,a3,0x5
    7b28:	070a                	sll	a4,a4,0x2
    7b2a:	975e                	add	a4,a4,s7
    7b2c:	4318                	lw	a4,0(a4)
    7b2e:	4785                	li	a5,1
    7b30:	00d797b3          	sll	a5,a5,a3
    7b34:	8ff9                	and	a5,a5,a4
    7b36:	4d05                	li	s10,1
    7b38:	c781                	beqz	a5,7b40 <__gethex+0x244>
    7b3a:	08dd4263          	blt	s10,a3,7bbe <__gethex+0x2c2>
    7b3e:	4d09                	li	s10,2
    7b40:	85ca                	mv	a1,s2
    7b42:	8522                	mv	a0,s0
    7b44:	ccdff0ef          	jal	7810 <rshift>
    7b48:	94ca                	add	s1,s1,s2
    7b4a:	0089a783          	lw	a5,8(s3)
    7b4e:	0a97d063          	bge	a5,s1,7bee <__gethex+0x2f2>
    7b52:	4512                	lw	a0,4(sp)
    7b54:	85a2                	mv	a1,s0
    7b56:	0a300913          	li	s2,163
    7b5a:	25b1                	jal	81a6 <_Bfree>
    7b5c:	000c2023          	sw	zero,0(s8)
    7b60:	b705                	j	7a80 <__gethex+0x184>
    7b62:	fffc8793          	add	a5,s9,-1
    7b66:	c63e                	sw	a5,12(sp)
    7b68:	fffcc603          	lbu	a2,-1(s9)
    7b6c:	47d2                	lw	a5,20(sp)
    7b6e:	02f60763          	beq	a2,a5,7b9c <__gethex+0x2a0>
    7b72:	02000793          	li	a5,32
    7b76:	00fd1763          	bne	s10,a5,7b84 <__gethex+0x288>
    7b7a:	015da023          	sw	s5,0(s11)
    7b7e:	4d01                	li	s10,0
    7b80:	0d91                	add	s11,s11,4
    7b82:	4a81                	li	s5,0
    7b84:	fffcc503          	lbu	a0,-1(s9)
    7b88:	d33ff0ef          	jal	78ba <__hexdig_fun>
    7b8c:	893d                	and	a0,a0,15
    7b8e:	01a51533          	sll	a0,a0,s10
    7b92:	48b2                	lw	a7,12(sp)
    7b94:	00aaeab3          	or	s5,s5,a0
    7b98:	0d11                	add	s10,s10,4
    7b9a:	a005                	j	7bba <__gethex+0x2be>
    7b9c:	4762                	lw	a4,24(sp)
    7b9e:	fffc8793          	add	a5,s9,-1
    7ba2:	00e788b3          	add	a7,a5,a4
    7ba6:	fd28e6e3          	bltu	a7,s2,7b72 <__gethex+0x276>
    7baa:	45a2                	lw	a1,8(sp)
    7bac:	8546                	mv	a0,a7
    7bae:	8652                	mv	a2,s4
    7bb0:	ce46                	sw	a7,28(sp)
    7bb2:	772010ef          	jal	9324 <strncmp>
    7bb6:	48f2                	lw	a7,28(sp)
    7bb8:	fd4d                	bnez	a0,7b72 <__gethex+0x276>
    7bba:	8cc6                	mv	s9,a7
    7bbc:	b725                	j	7ae4 <__gethex+0x1e8>
    7bbe:	ffe90593          	add	a1,s2,-2
    7bc2:	8522                	mv	a0,s0
    7bc4:	00c010ef          	jal	8bd0 <__any_on>
    7bc8:	d93d                	beqz	a0,7b3e <__gethex+0x242>
    7bca:	4d0d                	li	s10,3
    7bcc:	bf95                	j	7b40 <__gethex+0x244>
    7bce:	4d01                	li	s10,0
    7bd0:	f7495de3          	bge	s2,s4,7b4a <__gethex+0x24e>
    7bd4:	4512                	lw	a0,4(sp)
    7bd6:	412a0933          	sub	s2,s4,s2
    7bda:	85a2                	mv	a1,s0
    7bdc:	864a                	mv	a2,s2
    7bde:	2cd000ef          	jal	86aa <__lshift>
    7be2:	842a                	mv	s0,a0
    7be4:	412484b3          	sub	s1,s1,s2
    7be8:	01450b93          	add	s7,a0,20
    7bec:	bfb9                	j	7b4a <__gethex+0x24e>
    7bee:	0049a783          	lw	a5,4(s3)
    7bf2:	0ef4d363          	bge	s1,a5,7cd8 <__gethex+0x3dc>
    7bf6:	409784b3          	sub	s1,a5,s1
    7bfa:	0744c263          	blt	s1,s4,7c5e <__gethex+0x362>
    7bfe:	00c9a783          	lw	a5,12(s3)
    7c02:	4709                	li	a4,2
    7c04:	04e78763          	beq	a5,a4,7c52 <__gethex+0x356>
    7c08:	470d                	li	a4,3
    7c0a:	04e78763          	beq	a5,a4,7c58 <__gethex+0x35c>
    7c0e:	4705                	li	a4,1
    7c10:	02e79963          	bne	a5,a4,7c42 <__gethex+0x346>
    7c14:	029a1763          	bne	s4,s1,7c42 <__gethex+0x346>
    7c18:	00fa1f63          	bne	s4,a5,7c36 <__gethex+0x33a>
    7c1c:	0049a783          	lw	a5,4(s3)
    7c20:	4742                	lw	a4,16(sp)
    7c22:	06200913          	li	s2,98
    7c26:	c31c                	sw	a5,0(a4)
    7c28:	4785                	li	a5,1
    7c2a:	c81c                	sw	a5,16(s0)
    7c2c:	00fba023          	sw	a5,0(s7)
    7c30:	008c2023          	sw	s0,0(s8)
    7c34:	b5b1                	j	7a80 <__gethex+0x184>
    7c36:	fffa0593          	add	a1,s4,-1
    7c3a:	8522                	mv	a0,s0
    7c3c:	795000ef          	jal	8bd0 <__any_on>
    7c40:	fd71                	bnez	a0,7c1c <__gethex+0x320>
    7c42:	4512                	lw	a0,4(sp)
    7c44:	85a2                	mv	a1,s0
    7c46:	05000913          	li	s2,80
    7c4a:	2bb1                	jal	81a6 <_Bfree>
    7c4c:	000c2023          	sw	zero,0(s8)
    7c50:	bd05                	j	7a80 <__gethex+0x184>
    7c52:	fe0b18e3          	bnez	s6,7c42 <__gethex+0x346>
    7c56:	b7d9                	j	7c1c <__gethex+0x320>
    7c58:	fc0b12e3          	bnez	s6,7c1c <__gethex+0x320>
    7c5c:	b7dd                	j	7c42 <__gethex+0x346>
    7c5e:	fff48913          	add	s2,s1,-1
    7c62:	060d1963          	bnez	s10,7cd4 <__gethex+0x3d8>
    7c66:	00090763          	beqz	s2,7c74 <__gethex+0x378>
    7c6a:	85ca                	mv	a1,s2
    7c6c:	8522                	mv	a0,s0
    7c6e:	763000ef          	jal	8bd0 <__any_on>
    7c72:	8d2a                	mv	s10,a0
    7c74:	40595713          	sra	a4,s2,0x5
    7c78:	070a                	sll	a4,a4,0x2
    7c7a:	975e                	add	a4,a4,s7
    7c7c:	4318                	lw	a4,0(a4)
    7c7e:	4785                	li	a5,1
    7c80:	012797b3          	sll	a5,a5,s2
    7c84:	8ff9                	and	a5,a5,a4
    7c86:	c399                	beqz	a5,7c8c <__gethex+0x390>
    7c88:	002d6d13          	or	s10,s10,2
    7c8c:	85a6                	mv	a1,s1
    7c8e:	8522                	mv	a0,s0
    7c90:	409a0a33          	sub	s4,s4,s1
    7c94:	b7dff0ef          	jal	7810 <rshift>
    7c98:	0049a483          	lw	s1,4(s3)
    7c9c:	4909                	li	s2,2
    7c9e:	080d0863          	beqz	s10,7d2e <__gethex+0x432>
    7ca2:	00c9a783          	lw	a5,12(s3)
    7ca6:	4709                	li	a4,2
    7ca8:	02e78a63          	beq	a5,a4,7cdc <__gethex+0x3e0>
    7cac:	470d                	li	a4,3
    7cae:	02e78a63          	beq	a5,a4,7ce2 <__gethex+0x3e6>
    7cb2:	4705                	li	a4,1
    7cb4:	00e79d63          	bne	a5,a4,7cce <__gethex+0x3d2>
    7cb8:	002d7793          	and	a5,s10,2
    7cbc:	cb89                	beqz	a5,7cce <__gethex+0x3d2>
    7cbe:	000ba783          	lw	a5,0(s7)
    7cc2:	00fd6d33          	or	s10,s10,a5
    7cc6:	001d7d13          	and	s10,s10,1
    7cca:	000d1e63          	bnez	s10,7ce6 <__gethex+0x3ea>
    7cce:	01096913          	or	s2,s2,16
    7cd2:	a8b1                	j	7d2e <__gethex+0x432>
    7cd4:	4d05                	li	s10,1
    7cd6:	bf79                	j	7c74 <__gethex+0x378>
    7cd8:	4905                	li	s2,1
    7cda:	b7d1                	j	7c9e <__gethex+0x3a2>
    7cdc:	4785                	li	a5,1
    7cde:	41678b33          	sub	s6,a5,s6
    7ce2:	fe0b06e3          	beqz	s6,7cce <__gethex+0x3d2>
    7ce6:	01042d03          	lw	s10,16(s0)
    7cea:	01440793          	add	a5,s0,20
    7cee:	567d                	li	a2,-1
    7cf0:	002d1b13          	sll	s6,s10,0x2
    7cf4:	016786b3          	add	a3,a5,s6
    7cf8:	4398                	lw	a4,0(a5)
    7cfa:	02c70f63          	beq	a4,a2,7d38 <__gethex+0x43c>
    7cfe:	0705                	add	a4,a4,1
    7d00:	c398                	sw	a4,0(a5)
    7d02:	4709                	li	a4,2
    7d04:	01440793          	add	a5,s0,20
    7d08:	08e91363          	bne	s2,a4,7d8e <__gethex+0x492>
    7d0c:	0009a703          	lw	a4,0(s3)
    7d10:	177d                	add	a4,a4,-1
    7d12:	01471c63          	bne	a4,s4,7d2a <__gethex+0x42e>
    7d16:	405a5713          	sra	a4,s4,0x5
    7d1a:	070a                	sll	a4,a4,0x2
    7d1c:	97ba                	add	a5,a5,a4
    7d1e:	439c                	lw	a5,0(a5)
    7d20:	4705                	li	a4,1
    7d22:	01471733          	sll	a4,a4,s4
    7d26:	8ff9                	and	a5,a5,a4
    7d28:	efbd                	bnez	a5,7da6 <__gethex+0x4aa>
    7d2a:	02096913          	or	s2,s2,32
    7d2e:	47c2                	lw	a5,16(sp)
    7d30:	008c2023          	sw	s0,0(s8)
    7d34:	c384                	sw	s1,0(a5)
    7d36:	b3a9                	j	7a80 <__gethex+0x184>
    7d38:	0007a023          	sw	zero,0(a5)
    7d3c:	0791                	add	a5,a5,4
    7d3e:	fad7ede3          	bltu	a5,a3,7cf8 <__gethex+0x3fc>
    7d42:	441c                	lw	a5,8(s0)
    7d44:	02fd4b63          	blt	s10,a5,7d7a <__gethex+0x47e>
    7d48:	404c                	lw	a1,4(s0)
    7d4a:	4512                	lw	a0,4(sp)
    7d4c:	0585                	add	a1,a1,1
    7d4e:	267d                	jal	80fc <_Balloc>
    7d50:	8baa                	mv	s7,a0
    7d52:	e901                	bnez	a0,7d62 <__gethex+0x466>
    7d54:	66a9                	lui	a3,0xa
    7d56:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    7d5a:	4601                	li	a2,0
    7d5c:	08400593          	li	a1,132
    7d60:	b38d                	j	7ac2 <__gethex+0x1c6>
    7d62:	4810                	lw	a2,16(s0)
    7d64:	00c40593          	add	a1,s0,12
    7d68:	0531                	add	a0,a0,12
    7d6a:	0609                	add	a2,a2,2
    7d6c:	060a                	sll	a2,a2,0x2
    7d6e:	ca6fa0ef          	jal	2214 <memcpy>
    7d72:	4512                	lw	a0,4(sp)
    7d74:	85a2                	mv	a1,s0
    7d76:	845e                	mv	s0,s7
    7d78:	213d                	jal	81a6 <_Bfree>
    7d7a:	481c                	lw	a5,16(s0)
    7d7c:	00178713          	add	a4,a5,1
    7d80:	0791                	add	a5,a5,4
    7d82:	078a                	sll	a5,a5,0x2
    7d84:	c818                	sw	a4,16(s0)
    7d86:	97a2                	add	a5,a5,s0
    7d88:	4705                	li	a4,1
    7d8a:	c3d8                	sw	a4,4(a5)
    7d8c:	bf9d                	j	7d02 <__gethex+0x406>
    7d8e:	4818                	lw	a4,16(s0)
    7d90:	00ed5d63          	bge	s10,a4,7daa <__gethex+0x4ae>
    7d94:	4585                	li	a1,1
    7d96:	8522                	mv	a0,s0
    7d98:	a79ff0ef          	jal	7810 <rshift>
    7d9c:	0089a783          	lw	a5,8(s3)
    7da0:	0485                	add	s1,s1,1
    7da2:	da97c8e3          	blt	a5,s1,7b52 <__gethex+0x256>
    7da6:	4905                	li	s2,1
    7da8:	b749                	j	7d2a <__gethex+0x42e>
    7daa:	01fa7a13          	and	s4,s4,31
    7dae:	fe0a0ce3          	beqz	s4,7da6 <__gethex+0x4aa>
    7db2:	97da                	add	a5,a5,s6
    7db4:	ffc7a503          	lw	a0,-4(a5)
    7db8:	23c9                	jal	837a <__hi0bits>
    7dba:	02000793          	li	a5,32
    7dbe:	414787b3          	sub	a5,a5,s4
    7dc2:	fcf549e3          	blt	a0,a5,7d94 <__gethex+0x498>
    7dc6:	b7c5                	j	7da6 <__gethex+0x4aa>

00007dc8 <L_shift>:
    7dc8:	47a1                	li	a5,8
    7dca:	40c78633          	sub	a2,a5,a2
    7dce:	060a                	sll	a2,a2,0x2
    7dd0:	02000693          	li	a3,32
    7dd4:	8e91                	sub	a3,a3,a2
    7dd6:	415c                	lw	a5,4(a0)
    7dd8:	4118                	lw	a4,0(a0)
    7dda:	00d79833          	sll	a6,a5,a3
    7dde:	01076733          	or	a4,a4,a6
    7de2:	00c7d7b3          	srl	a5,a5,a2
    7de6:	c118                	sw	a4,0(a0)
    7de8:	c15c                	sw	a5,4(a0)
    7dea:	0511                	add	a0,a0,4
    7dec:	feb565e3          	bltu	a0,a1,7dd6 <L_shift+0xe>
    7df0:	8082                	ret

00007df2 <__match>:
    7df2:	411c                	lw	a5,0(a0)
    7df4:	4865                	li	a6,25
    7df6:	0005c603          	lbu	a2,0(a1)
    7dfa:	0585                	add	a1,a1,1
    7dfc:	0785                	add	a5,a5,1
    7dfe:	e601                	bnez	a2,7e06 <__match+0x14>
    7e00:	c11c                	sw	a5,0(a0)
    7e02:	4505                	li	a0,1
    7e04:	8082                	ret
    7e06:	0007c703          	lbu	a4,0(a5)
    7e0a:	fbf70693          	add	a3,a4,-65
    7e0e:	0ff6f693          	zext.b	a3,a3
    7e12:	00d86463          	bltu	a6,a3,7e1a <__match+0x28>
    7e16:	02070713          	add	a4,a4,32
    7e1a:	fcc70ee3          	beq	a4,a2,7df6 <__match+0x4>
    7e1e:	4501                	li	a0,0
    7e20:	8082                	ret

00007e22 <__hexnan>:
    7e22:	715d                	add	sp,sp,-80
    7e24:	dc52                	sw	s4,56(sp)
    7e26:	0005aa03          	lw	s4,0(a1)
    7e2a:	c2a6                	sw	s1,68(sp)
    7e2c:	de4e                	sw	s3,60(sp)
    7e2e:	405a5493          	sra	s1,s4,0x5
    7e32:	da56                	sw	s5,52(sp)
    7e34:	048a                	sll	s1,s1,0x2
    7e36:	c686                	sw	ra,76(sp)
    7e38:	c4a2                	sw	s0,72(sp)
    7e3a:	c0ca                	sw	s2,64(sp)
    7e3c:	d85a                	sw	s6,48(sp)
    7e3e:	d65e                	sw	s7,44(sp)
    7e40:	d462                	sw	s8,40(sp)
    7e42:	d266                	sw	s9,36(sp)
    7e44:	d06a                	sw	s10,32(sp)
    7e46:	ce6e                	sw	s11,28(sp)
    7e48:	01fa7a13          	and	s4,s4,31
    7e4c:	8aaa                	mv	s5,a0
    7e4e:	89b2                	mv	s3,a2
    7e50:	94b2                	add	s1,s1,a2
    7e52:	000a0363          	beqz	s4,7e58 <__hexnan+0x36>
    7e56:	0491                	add	s1,s1,4
    7e58:	000aa783          	lw	a5,0(s5)
    7e5c:	ffc48913          	add	s2,s1,-4
    7e60:	fe04ae23          	sw	zero,-4(s1)
    7e64:	8dca                	mv	s11,s2
    7e66:	844a                	mv	s0,s2
    7e68:	4601                	li	a2,0
    7e6a:	4b01                	li	s6,0
    7e6c:	4b81                	li	s7,0
    7e6e:	4c21                	li	s8,8
    7e70:	02000c93          	li	s9,32
    7e74:	4d1d                	li	s10,7
    7e76:	0017c683          	lbu	a3,1(a5)
    7e7a:	00178713          	add	a4,a5,1
    7e7e:	c03a                	sw	a4,0(sp)
    7e80:	cab1                	beqz	a3,7ed4 <__hexnan+0xb2>
    7e82:	8536                	mv	a0,a3
    7e84:	c632                	sw	a2,12(sp)
    7e86:	c43e                	sw	a5,8(sp)
    7e88:	c236                	sw	a3,4(sp)
    7e8a:	a31ff0ef          	jal	78ba <__hexdig_fun>
    7e8e:	4632                	lw	a2,12(sp)
    7e90:	e161                	bnez	a0,7f50 <__hexnan+0x12e>
    7e92:	4692                	lw	a3,4(sp)
    7e94:	47a2                	lw	a5,8(sp)
    7e96:	02dce863          	bltu	s9,a3,7ec6 <__hexnan+0xa4>
    7e9a:	037b5463          	bge	s6,s7,7ec2 <__hexnan+0xa0>
    7e9e:	01b47863          	bgeu	s0,s11,7eae <__hexnan+0x8c>
    7ea2:	00cd4663          	blt	s10,a2,7eae <__hexnan+0x8c>
    7ea6:	85ee                	mv	a1,s11
    7ea8:	8522                	mv	a0,s0
    7eaa:	f1fff0ef          	jal	7dc8 <L_shift>
    7eae:	4621                	li	a2,8
    7eb0:	0089f963          	bgeu	s3,s0,7ec2 <__hexnan+0xa0>
    7eb4:	ffc40d93          	add	s11,s0,-4
    7eb8:	fe042e23          	sw	zero,-4(s0)
    7ebc:	8b5e                	mv	s6,s7
    7ebe:	846e                	mv	s0,s11
    7ec0:	4601                	li	a2,0
    7ec2:	4782                	lw	a5,0(sp)
    7ec4:	bf4d                	j	7e76 <__hexnan+0x54>
    7ec6:	02900593          	li	a1,41
    7eca:	0cb69463          	bne	a3,a1,7f92 <__hexnan+0x170>
    7ece:	0789                	add	a5,a5,2
    7ed0:	00faa023          	sw	a5,0(s5)
    7ed4:	0a0b8f63          	beqz	s7,7f92 <__hexnan+0x170>
    7ed8:	01b47963          	bgeu	s0,s11,7eea <__hexnan+0xc8>
    7edc:	479d                	li	a5,7
    7ede:	00c7c663          	blt	a5,a2,7eea <__hexnan+0xc8>
    7ee2:	85ee                	mv	a1,s11
    7ee4:	8522                	mv	a0,s0
    7ee6:	ee3ff0ef          	jal	7dc8 <L_shift>
    7eea:	0889f363          	bgeu	s3,s0,7f70 <__hexnan+0x14e>
    7eee:	874e                	mv	a4,s3
    7ef0:	87a2                	mv	a5,s0
    7ef2:	4394                	lw	a3,0(a5)
    7ef4:	0791                	add	a5,a5,4
    7ef6:	c314                	sw	a3,0(a4)
    7ef8:	0711                	add	a4,a4,4
    7efa:	fef97ce3          	bgeu	s2,a5,7ef2 <__hexnan+0xd0>
    7efe:	00140713          	add	a4,s0,1
    7f02:	14f5                	add	s1,s1,-3
    7f04:	4791                	li	a5,4
    7f06:	00e4e763          	bltu	s1,a4,7f14 <__hexnan+0xf2>
    7f0a:	40890433          	sub	s0,s2,s0
    7f0e:	9871                	and	s0,s0,-4
    7f10:	00440793          	add	a5,s0,4
    7f14:	97ce                	add	a5,a5,s3
    7f16:	0007a023          	sw	zero,0(a5)
    7f1a:	0791                	add	a5,a5,4
    7f1c:	fef97de3          	bgeu	s2,a5,7f16 <__hexnan+0xf4>
    7f20:	00092783          	lw	a5,0(s2)
    7f24:	e791                	bnez	a5,7f30 <__hexnan+0x10e>
    7f26:	07391463          	bne	s2,s3,7f8e <__hexnan+0x16c>
    7f2a:	4785                	li	a5,1
    7f2c:	00f92023          	sw	a5,0(s2)
    7f30:	4515                	li	a0,5
    7f32:	40b6                	lw	ra,76(sp)
    7f34:	4426                	lw	s0,72(sp)
    7f36:	4496                	lw	s1,68(sp)
    7f38:	4906                	lw	s2,64(sp)
    7f3a:	59f2                	lw	s3,60(sp)
    7f3c:	5a62                	lw	s4,56(sp)
    7f3e:	5ad2                	lw	s5,52(sp)
    7f40:	5b42                	lw	s6,48(sp)
    7f42:	5bb2                	lw	s7,44(sp)
    7f44:	5c22                	lw	s8,40(sp)
    7f46:	5c92                	lw	s9,36(sp)
    7f48:	5d02                	lw	s10,32(sp)
    7f4a:	4df2                	lw	s11,28(sp)
    7f4c:	6161                	add	sp,sp,80
    7f4e:	8082                	ret
    7f50:	0605                	add	a2,a2,1
    7f52:	0b85                	add	s7,s7,1
    7f54:	00cc5863          	bge	s8,a2,7f64 <__hexnan+0x142>
    7f58:	f689f5e3          	bgeu	s3,s0,7ec2 <__hexnan+0xa0>
    7f5c:	fe042e23          	sw	zero,-4(s0)
    7f60:	4605                	li	a2,1
    7f62:	1471                	add	s0,s0,-4
    7f64:	401c                	lw	a5,0(s0)
    7f66:	893d                	and	a0,a0,15
    7f68:	0792                	sll	a5,a5,0x4
    7f6a:	8fc9                	or	a5,a5,a0
    7f6c:	c01c                	sw	a5,0(s0)
    7f6e:	bf91                	j	7ec2 <__hexnan+0xa0>
    7f70:	fa0a08e3          	beqz	s4,7f20 <__hexnan+0xfe>
    7f74:	02000793          	li	a5,32
    7f78:	414787b3          	sub	a5,a5,s4
    7f7c:	577d                	li	a4,-1
    7f7e:	00f75733          	srl	a4,a4,a5
    7f82:	ffc4a783          	lw	a5,-4(s1)
    7f86:	8ff9                	and	a5,a5,a4
    7f88:	fef4ae23          	sw	a5,-4(s1)
    7f8c:	bf51                	j	7f20 <__hexnan+0xfe>
    7f8e:	1971                	add	s2,s2,-4
    7f90:	bf41                	j	7f20 <__hexnan+0xfe>
    7f92:	4511                	li	a0,4
    7f94:	bf79                	j	7f32 <__hexnan+0x110>

00007f96 <_localeconv_r>:
    7f96:	95018513          	add	a0,gp,-1712 # 1150150 <__global_locale+0xf0>
    7f9a:	8082                	ret

00007f9c <__swhatbuf_r>:
    7f9c:	7159                	add	sp,sp,-112
    7f9e:	d4a2                	sw	s0,104(sp)
    7fa0:	842e                	mv	s0,a1
    7fa2:	00e59583          	lh	a1,14(a1)
    7fa6:	d2a6                	sw	s1,100(sp)
    7fa8:	d0ca                	sw	s2,96(sp)
    7faa:	d686                	sw	ra,108(sp)
    7fac:	84b2                	mv	s1,a2
    7fae:	8936                	mv	s2,a3
    7fb0:	0205d363          	bgez	a1,7fd6 <__swhatbuf_r+0x3a>
    7fb4:	00c45783          	lhu	a5,12(s0)
    7fb8:	0807f793          	and	a5,a5,128
    7fbc:	eb95                	bnez	a5,7ff0 <__swhatbuf_r+0x54>
    7fbe:	40000713          	li	a4,1024
    7fc2:	50b6                	lw	ra,108(sp)
    7fc4:	5426                	lw	s0,104(sp)
    7fc6:	00f92023          	sw	a5,0(s2)
    7fca:	c098                	sw	a4,0(s1)
    7fcc:	5906                	lw	s2,96(sp)
    7fce:	5496                	lw	s1,100(sp)
    7fd0:	4501                	li	a0,0
    7fd2:	6165                	add	sp,sp,112
    7fd4:	8082                	ret
    7fd6:	0030                	add	a2,sp,8
    7fd8:	3f2010ef          	jal	93ca <_fstat_r>
    7fdc:	fc054ce3          	bltz	a0,7fb4 <__swhatbuf_r+0x18>
    7fe0:	4732                	lw	a4,12(sp)
    7fe2:	67bd                	lui	a5,0xf
    7fe4:	8ff9                	and	a5,a5,a4
    7fe6:	7779                	lui	a4,0xffffe
    7fe8:	97ba                	add	a5,a5,a4
    7fea:	0017b793          	seqz	a5,a5
    7fee:	bfc1                	j	7fbe <__swhatbuf_r+0x22>
    7ff0:	4781                	li	a5,0
    7ff2:	04000713          	li	a4,64
    7ff6:	b7f1                	j	7fc2 <__swhatbuf_r+0x26>

00007ff8 <__smakebuf_r>:
    7ff8:	00c5d783          	lhu	a5,12(a1)
    7ffc:	7179                	add	sp,sp,-48
    7ffe:	d422                	sw	s0,40(sp)
    8000:	d606                	sw	ra,44(sp)
    8002:	d226                	sw	s1,36(sp)
    8004:	d04a                	sw	s2,32(sp)
    8006:	ce4e                	sw	s3,28(sp)
    8008:	8b89                	and	a5,a5,2
    800a:	842e                	mv	s0,a1
    800c:	cf91                	beqz	a5,8028 <__smakebuf_r+0x30>
    800e:	04740793          	add	a5,s0,71
    8012:	c01c                	sw	a5,0(s0)
    8014:	c81c                	sw	a5,16(s0)
    8016:	4785                	li	a5,1
    8018:	c85c                	sw	a5,20(s0)
    801a:	50b2                	lw	ra,44(sp)
    801c:	5422                	lw	s0,40(sp)
    801e:	5492                	lw	s1,36(sp)
    8020:	5902                	lw	s2,32(sp)
    8022:	49f2                	lw	s3,28(sp)
    8024:	6145                	add	sp,sp,48
    8026:	8082                	ret
    8028:	0074                	add	a3,sp,12
    802a:	0030                	add	a2,sp,8
    802c:	84aa                	mv	s1,a0
    802e:	f6fff0ef          	jal	7f9c <__swhatbuf_r>
    8032:	49a2                	lw	s3,8(sp)
    8034:	892a                	mv	s2,a0
    8036:	8526                	mv	a0,s1
    8038:	85ce                	mv	a1,s3
    803a:	4b3000ef          	jal	8cec <_malloc_r>
    803e:	ed01                	bnez	a0,8056 <__smakebuf_r+0x5e>
    8040:	00c41783          	lh	a5,12(s0)
    8044:	2007f713          	and	a4,a5,512
    8048:	fb69                	bnez	a4,801a <__smakebuf_r+0x22>
    804a:	9bf1                	and	a5,a5,-4
    804c:	0027e793          	or	a5,a5,2
    8050:	00f41623          	sh	a5,12(s0)
    8054:	bf6d                	j	800e <__smakebuf_r+0x16>
    8056:	679d                	lui	a5,0x7
    8058:	64c78793          	add	a5,a5,1612 # 764c <_cleanup_r>
    805c:	d49c                	sw	a5,40(s1)
    805e:	00c45783          	lhu	a5,12(s0)
    8062:	c008                	sw	a0,0(s0)
    8064:	c808                	sw	a0,16(s0)
    8066:	0807e793          	or	a5,a5,128
    806a:	00f41623          	sh	a5,12(s0)
    806e:	47b2                	lw	a5,12(sp)
    8070:	01342a23          	sw	s3,20(s0)
    8074:	cf91                	beqz	a5,8090 <__smakebuf_r+0x98>
    8076:	00e41583          	lh	a1,14(s0)
    807a:	8526                	mv	a0,s1
    807c:	37c010ef          	jal	93f8 <_isatty_r>
    8080:	c901                	beqz	a0,8090 <__smakebuf_r+0x98>
    8082:	00c45783          	lhu	a5,12(s0)
    8086:	9bf1                	and	a5,a5,-4
    8088:	0017e793          	or	a5,a5,1
    808c:	00f41623          	sh	a5,12(s0)
    8090:	00c45783          	lhu	a5,12(s0)
    8094:	0127e533          	or	a0,a5,s2
    8098:	00a41623          	sh	a0,12(s0)
    809c:	bfbd                	j	801a <__smakebuf_r+0x22>

0000809e <malloc>:
    809e:	85aa                	mv	a1,a0
    80a0:	9cc1a503          	lw	a0,-1588(gp) # 11501cc <_impure_ptr>
    80a4:	4490006f          	j	8cec <_malloc_r>

000080a8 <__ascii_mbtowc>:
    80a8:	e185                	bnez	a1,80c8 <__ascii_mbtowc+0x20>
    80aa:	1141                	add	sp,sp,-16
    80ac:	006c                	add	a1,sp,12
    80ae:	4501                	li	a0,0
    80b0:	ca11                	beqz	a2,80c4 <__ascii_mbtowc+0x1c>
    80b2:	5579                	li	a0,-2
    80b4:	ca81                	beqz	a3,80c4 <__ascii_mbtowc+0x1c>
    80b6:	00064783          	lbu	a5,0(a2)
    80ba:	c19c                	sw	a5,0(a1)
    80bc:	00064503          	lbu	a0,0(a2)
    80c0:	00a03533          	snez	a0,a0
    80c4:	0141                	add	sp,sp,16
    80c6:	8082                	ret
    80c8:	4501                	li	a0,0
    80ca:	ca19                	beqz	a2,80e0 <__ascii_mbtowc+0x38>
    80cc:	5579                	li	a0,-2
    80ce:	ca89                	beqz	a3,80e0 <__ascii_mbtowc+0x38>
    80d0:	00064783          	lbu	a5,0(a2)
    80d4:	c19c                	sw	a5,0(a1)
    80d6:	00064503          	lbu	a0,0(a2)
    80da:	00a03533          	snez	a0,a0
    80de:	8082                	ret
    80e0:	8082                	ret

000080e2 <memchr>:
    80e2:	0ff5f593          	zext.b	a1,a1
    80e6:	962a                	add	a2,a2,a0
    80e8:	00c51463          	bne	a0,a2,80f0 <memchr+0xe>
    80ec:	4501                	li	a0,0
    80ee:	8082                	ret
    80f0:	00054783          	lbu	a5,0(a0)
    80f4:	feb78de3          	beq	a5,a1,80ee <memchr+0xc>
    80f8:	0505                	add	a0,a0,1
    80fa:	b7fd                	j	80e8 <memchr+0x6>

000080fc <_Balloc>:
    80fc:	515c                	lw	a5,36(a0)
    80fe:	1141                	add	sp,sp,-16
    8100:	c422                	sw	s0,8(sp)
    8102:	c226                	sw	s1,4(sp)
    8104:	c606                	sw	ra,12(sp)
    8106:	c04a                	sw	s2,0(sp)
    8108:	842a                	mv	s0,a0
    810a:	84ae                	mv	s1,a1
    810c:	eb8d                	bnez	a5,813e <_Balloc+0x42>
    810e:	4541                	li	a0,16
    8110:	f8fff0ef          	jal	809e <malloc>
    8114:	d048                	sw	a0,36(s0)
    8116:	ed01                	bnez	a0,812e <_Balloc+0x32>
    8118:	66a9                	lui	a3,0xa
    811a:	6529                	lui	a0,0xa
    811c:	dac68693          	add	a3,a3,-596 # 9dac <s_wdgs+0x1b0>
    8120:	4601                	li	a2,0
    8122:	06600593          	li	a1,102
    8126:	e8850513          	add	a0,a0,-376 # 9e88 <s_wdgs+0x28c>
    812a:	c7afc0ef          	jal	45a4 <__assert_func>
    812e:	00052223          	sw	zero,4(a0)
    8132:	00052423          	sw	zero,8(a0)
    8136:	00052023          	sw	zero,0(a0)
    813a:	00052623          	sw	zero,12(a0)
    813e:	02442903          	lw	s2,36(s0)
    8142:	00c92783          	lw	a5,12(s2)
    8146:	c79d                	beqz	a5,8174 <_Balloc+0x78>
    8148:	505c                	lw	a5,36(s0)
    814a:	00249713          	sll	a4,s1,0x2
    814e:	47dc                	lw	a5,12(a5)
    8150:	97ba                	add	a5,a5,a4
    8152:	4388                	lw	a0,0(a5)
    8154:	e131                	bnez	a0,8198 <_Balloc+0x9c>
    8156:	4905                	li	s2,1
    8158:	00991933          	sll	s2,s2,s1
    815c:	00590613          	add	a2,s2,5
    8160:	060a                	sll	a2,a2,0x2
    8162:	4585                	li	a1,1
    8164:	8522                	mv	a0,s0
    8166:	2b1000ef          	jal	8c16 <_calloc_r>
    816a:	c105                	beqz	a0,818a <_Balloc+0x8e>
    816c:	c144                	sw	s1,4(a0)
    816e:	01252423          	sw	s2,8(a0)
    8172:	a02d                	j	819c <_Balloc+0xa0>
    8174:	02100613          	li	a2,33
    8178:	4591                	li	a1,4
    817a:	8522                	mv	a0,s0
    817c:	29b000ef          	jal	8c16 <_calloc_r>
    8180:	505c                	lw	a5,36(s0)
    8182:	00a92623          	sw	a0,12(s2)
    8186:	47dc                	lw	a5,12(a5)
    8188:	f3e1                	bnez	a5,8148 <_Balloc+0x4c>
    818a:	4501                	li	a0,0
    818c:	40b2                	lw	ra,12(sp)
    818e:	4422                	lw	s0,8(sp)
    8190:	4492                	lw	s1,4(sp)
    8192:	4902                	lw	s2,0(sp)
    8194:	0141                	add	sp,sp,16
    8196:	8082                	ret
    8198:	4118                	lw	a4,0(a0)
    819a:	c398                	sw	a4,0(a5)
    819c:	00052823          	sw	zero,16(a0)
    81a0:	00052623          	sw	zero,12(a0)
    81a4:	b7e5                	j	818c <_Balloc+0x90>

000081a6 <_Bfree>:
    81a6:	515c                	lw	a5,36(a0)
    81a8:	1141                	add	sp,sp,-16
    81aa:	c422                	sw	s0,8(sp)
    81ac:	c226                	sw	s1,4(sp)
    81ae:	c606                	sw	ra,12(sp)
    81b0:	84aa                	mv	s1,a0
    81b2:	842e                	mv	s0,a1
    81b4:	eb8d                	bnez	a5,81e6 <_Bfree+0x40>
    81b6:	4541                	li	a0,16
    81b8:	ee7ff0ef          	jal	809e <malloc>
    81bc:	d0c8                	sw	a0,36(s1)
    81be:	ed01                	bnez	a0,81d6 <_Bfree+0x30>
    81c0:	66a9                	lui	a3,0xa
    81c2:	6529                	lui	a0,0xa
    81c4:	dac68693          	add	a3,a3,-596 # 9dac <s_wdgs+0x1b0>
    81c8:	4601                	li	a2,0
    81ca:	08a00593          	li	a1,138
    81ce:	e8850513          	add	a0,a0,-376 # 9e88 <s_wdgs+0x28c>
    81d2:	bd2fc0ef          	jal	45a4 <__assert_func>
    81d6:	00052223          	sw	zero,4(a0)
    81da:	00052423          	sw	zero,8(a0)
    81de:	00052023          	sw	zero,0(a0)
    81e2:	00052623          	sw	zero,12(a0)
    81e6:	c809                	beqz	s0,81f8 <_Bfree+0x52>
    81e8:	50dc                	lw	a5,36(s1)
    81ea:	4058                	lw	a4,4(s0)
    81ec:	47dc                	lw	a5,12(a5)
    81ee:	070a                	sll	a4,a4,0x2
    81f0:	97ba                	add	a5,a5,a4
    81f2:	4398                	lw	a4,0(a5)
    81f4:	c018                	sw	a4,0(s0)
    81f6:	c380                	sw	s0,0(a5)
    81f8:	40b2                	lw	ra,12(sp)
    81fa:	4422                	lw	s0,8(sp)
    81fc:	4492                	lw	s1,4(sp)
    81fe:	0141                	add	sp,sp,16
    8200:	8082                	ret

00008202 <__multadd>:
    8202:	1101                	add	sp,sp,-32
    8204:	cc22                	sw	s0,24(sp)
    8206:	c84a                	sw	s2,16(sp)
    8208:	c64e                	sw	s3,12(sp)
    820a:	0105a903          	lw	s2,16(a1)
    820e:	842e                	mv	s0,a1
    8210:	89b6                	mv	s3,a3
    8212:	01458693          	add	a3,a1,20
    8216:	65c1                	lui	a1,0x10
    8218:	ca26                	sw	s1,20(sp)
    821a:	ce06                	sw	ra,28(sp)
    821c:	84aa                	mv	s1,a0
    821e:	c452                	sw	s4,8(sp)
    8220:	4501                	li	a0,0
    8222:	15fd                	add	a1,a1,-1 # ffff <__fast_load_addr__+0x5aef>
    8224:	429c                	lw	a5,0(a3)
    8226:	0505                	add	a0,a0,1
    8228:	00b7f733          	and	a4,a5,a1
    822c:	02c70733          	mul	a4,a4,a2
    8230:	83c1                	srl	a5,a5,0x10
    8232:	02c787b3          	mul	a5,a5,a2
    8236:	974e                	add	a4,a4,s3
    8238:	01075813          	srl	a6,a4,0x10
    823c:	8f6d                	and	a4,a4,a1
    823e:	97c2                	add	a5,a5,a6
    8240:	0107d993          	srl	s3,a5,0x10
    8244:	07c2                	sll	a5,a5,0x10
    8246:	97ba                	add	a5,a5,a4
    8248:	c29c                	sw	a5,0(a3)
    824a:	0691                	add	a3,a3,4
    824c:	fd254ce3          	blt	a0,s2,8224 <__multadd+0x22>
    8250:	04098d63          	beqz	s3,82aa <__multadd+0xa8>
    8254:	441c                	lw	a5,8(s0)
    8256:	04f94163          	blt	s2,a5,8298 <__multadd+0x96>
    825a:	404c                	lw	a1,4(s0)
    825c:	8526                	mv	a0,s1
    825e:	0585                	add	a1,a1,1
    8260:	e9dff0ef          	jal	80fc <_Balloc>
    8264:	8a2a                	mv	s4,a0
    8266:	ed01                	bnez	a0,827e <__multadd+0x7c>
    8268:	66a9                	lui	a3,0xa
    826a:	6529                	lui	a0,0xa
    826c:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    8270:	4601                	li	a2,0
    8272:	0b500593          	li	a1,181
    8276:	e8850513          	add	a0,a0,-376 # 9e88 <s_wdgs+0x28c>
    827a:	b2afc0ef          	jal	45a4 <__assert_func>
    827e:	4810                	lw	a2,16(s0)
    8280:	00c40593          	add	a1,s0,12
    8284:	0531                	add	a0,a0,12
    8286:	0609                	add	a2,a2,2
    8288:	060a                	sll	a2,a2,0x2
    828a:	f8bf90ef          	jal	2214 <memcpy>
    828e:	85a2                	mv	a1,s0
    8290:	8526                	mv	a0,s1
    8292:	f15ff0ef          	jal	81a6 <_Bfree>
    8296:	8452                	mv	s0,s4
    8298:	00490793          	add	a5,s2,4
    829c:	078a                	sll	a5,a5,0x2
    829e:	97a2                	add	a5,a5,s0
    82a0:	0137a223          	sw	s3,4(a5)
    82a4:	0905                	add	s2,s2,1
    82a6:	01242823          	sw	s2,16(s0)
    82aa:	40f2                	lw	ra,28(sp)
    82ac:	8522                	mv	a0,s0
    82ae:	4462                	lw	s0,24(sp)
    82b0:	44d2                	lw	s1,20(sp)
    82b2:	4942                	lw	s2,16(sp)
    82b4:	49b2                	lw	s3,12(sp)
    82b6:	4a22                	lw	s4,8(sp)
    82b8:	6105                	add	sp,sp,32
    82ba:	8082                	ret

000082bc <__s2b>:
    82bc:	1101                	add	sp,sp,-32
    82be:	c452                	sw	s4,8(sp)
    82c0:	00868793          	add	a5,a3,8
    82c4:	8a3a                	mv	s4,a4
    82c6:	4725                	li	a4,9
    82c8:	02e7c7b3          	div	a5,a5,a4
    82cc:	cc22                	sw	s0,24(sp)
    82ce:	ca26                	sw	s1,20(sp)
    82d0:	c84a                	sw	s2,16(sp)
    82d2:	c64e                	sw	s3,12(sp)
    82d4:	842e                	mv	s0,a1
    82d6:	ce06                	sw	ra,28(sp)
    82d8:	c256                	sw	s5,4(sp)
    82da:	892a                	mv	s2,a0
    82dc:	84b2                	mv	s1,a2
    82de:	89b6                	mv	s3,a3
    82e0:	4705                	li	a4,1
    82e2:	4581                	li	a1,0
    82e4:	02f74163          	blt	a4,a5,8306 <__s2b+0x4a>
    82e8:	854a                	mv	a0,s2
    82ea:	e13ff0ef          	jal	80fc <_Balloc>
    82ee:	ed19                	bnez	a0,830c <__s2b+0x50>
    82f0:	66a9                	lui	a3,0xa
    82f2:	6529                	lui	a0,0xa
    82f4:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    82f8:	4601                	li	a2,0
    82fa:	0ce00593          	li	a1,206
    82fe:	e8850513          	add	a0,a0,-376 # 9e88 <s_wdgs+0x28c>
    8302:	aa2fc0ef          	jal	45a4 <__assert_func>
    8306:	0706                	sll	a4,a4,0x1
    8308:	0585                	add	a1,a1,1
    830a:	bfe9                	j	82e4 <__s2b+0x28>
    830c:	4785                	li	a5,1
    830e:	c91c                	sw	a5,16(a0)
    8310:	01452a23          	sw	s4,20(a0)
    8314:	47a5                	li	a5,9
    8316:	0497d163          	bge	a5,s1,8358 <__s2b+0x9c>
    831a:	00940a93          	add	s5,s0,9
    831e:	8a56                	mv	s4,s5
    8320:	9426                	add	s0,s0,s1
    8322:	000a4683          	lbu	a3,0(s4)
    8326:	0a05                	add	s4,s4,1
    8328:	85aa                	mv	a1,a0
    832a:	fd068693          	add	a3,a3,-48
    832e:	4629                	li	a2,10
    8330:	854a                	mv	a0,s2
    8332:	ed1ff0ef          	jal	8202 <__multadd>
    8336:	fe8a16e3          	bne	s4,s0,8322 <__s2b+0x66>
    833a:	ff848413          	add	s0,s1,-8
    833e:	9456                	add	s0,s0,s5
    8340:	8a26                	mv	s4,s1
    8342:	013a4e63          	blt	s4,s3,835e <__s2b+0xa2>
    8346:	40f2                	lw	ra,28(sp)
    8348:	4462                	lw	s0,24(sp)
    834a:	44d2                	lw	s1,20(sp)
    834c:	4942                	lw	s2,16(sp)
    834e:	49b2                	lw	s3,12(sp)
    8350:	4a22                	lw	s4,8(sp)
    8352:	4a92                	lw	s5,4(sp)
    8354:	6105                	add	sp,sp,32
    8356:	8082                	ret
    8358:	0429                	add	s0,s0,10
    835a:	44a5                	li	s1,9
    835c:	b7d5                	j	8340 <__s2b+0x84>
    835e:	409a07b3          	sub	a5,s4,s1
    8362:	97a2                	add	a5,a5,s0
    8364:	0007c683          	lbu	a3,0(a5)
    8368:	85aa                	mv	a1,a0
    836a:	4629                	li	a2,10
    836c:	fd068693          	add	a3,a3,-48
    8370:	854a                	mv	a0,s2
    8372:	e91ff0ef          	jal	8202 <__multadd>
    8376:	0a05                	add	s4,s4,1
    8378:	b7e9                	j	8342 <__s2b+0x86>

0000837a <__hi0bits>:
    837a:	87aa                	mv	a5,a0
    837c:	6741                	lui	a4,0x10
    837e:	4501                	li	a0,0
    8380:	00e7f463          	bgeu	a5,a4,8388 <__hi0bits+0xe>
    8384:	07c2                	sll	a5,a5,0x10
    8386:	4541                	li	a0,16
    8388:	01000737          	lui	a4,0x1000
    838c:	00e7f463          	bgeu	a5,a4,8394 <__hi0bits+0x1a>
    8390:	0521                	add	a0,a0,8
    8392:	07a2                	sll	a5,a5,0x8
    8394:	10000737          	lui	a4,0x10000
    8398:	00e7f463          	bgeu	a5,a4,83a0 <__hi0bits+0x26>
    839c:	0511                	add	a0,a0,4
    839e:	0792                	sll	a5,a5,0x4
    83a0:	40000737          	lui	a4,0x40000
    83a4:	00e7f463          	bgeu	a5,a4,83ac <__hi0bits+0x32>
    83a8:	0509                	add	a0,a0,2
    83aa:	078a                	sll	a5,a5,0x2
    83ac:	0007c963          	bltz	a5,83be <__hi0bits+0x44>
    83b0:	00179713          	sll	a4,a5,0x1
    83b4:	0505                	add	a0,a0,1
    83b6:	00074463          	bltz	a4,83be <__hi0bits+0x44>
    83ba:	02000513          	li	a0,32
    83be:	8082                	ret

000083c0 <__lo0bits>:
    83c0:	411c                	lw	a5,0(a0)
    83c2:	872a                	mv	a4,a0
    83c4:	0077f693          	and	a3,a5,7
    83c8:	c285                	beqz	a3,83e8 <__lo0bits+0x28>
    83ca:	0017f693          	and	a3,a5,1
    83ce:	4501                	li	a0,0
    83d0:	eea1                	bnez	a3,8428 <__lo0bits+0x68>
    83d2:	0027f693          	and	a3,a5,2
    83d6:	c689                	beqz	a3,83e0 <__lo0bits+0x20>
    83d8:	8385                	srl	a5,a5,0x1
    83da:	c31c                	sw	a5,0(a4)
    83dc:	4505                	li	a0,1
    83de:	8082                	ret
    83e0:	8389                	srl	a5,a5,0x2
    83e2:	c31c                	sw	a5,0(a4)
    83e4:	4509                	li	a0,2
    83e6:	8082                	ret
    83e8:	01079693          	sll	a3,a5,0x10
    83ec:	82c1                	srl	a3,a3,0x10
    83ee:	4501                	li	a0,0
    83f0:	e299                	bnez	a3,83f6 <__lo0bits+0x36>
    83f2:	83c1                	srl	a5,a5,0x10
    83f4:	4541                	li	a0,16
    83f6:	0ff7f693          	zext.b	a3,a5
    83fa:	e299                	bnez	a3,8400 <__lo0bits+0x40>
    83fc:	0521                	add	a0,a0,8
    83fe:	83a1                	srl	a5,a5,0x8
    8400:	00f7f693          	and	a3,a5,15
    8404:	e299                	bnez	a3,840a <__lo0bits+0x4a>
    8406:	0511                	add	a0,a0,4
    8408:	8391                	srl	a5,a5,0x4
    840a:	0037f693          	and	a3,a5,3
    840e:	e299                	bnez	a3,8414 <__lo0bits+0x54>
    8410:	0509                	add	a0,a0,2
    8412:	8389                	srl	a5,a5,0x2
    8414:	0017f693          	and	a3,a5,1
    8418:	e681                	bnez	a3,8420 <__lo0bits+0x60>
    841a:	8385                	srl	a5,a5,0x1
    841c:	0505                	add	a0,a0,1
    841e:	c399                	beqz	a5,8424 <__lo0bits+0x64>
    8420:	c31c                	sw	a5,0(a4)
    8422:	8082                	ret
    8424:	02000513          	li	a0,32
    8428:	8082                	ret

0000842a <__i2b>:
    842a:	1141                	add	sp,sp,-16
    842c:	c422                	sw	s0,8(sp)
    842e:	842e                	mv	s0,a1
    8430:	4585                	li	a1,1
    8432:	c606                	sw	ra,12(sp)
    8434:	cc9ff0ef          	jal	80fc <_Balloc>
    8438:	ed01                	bnez	a0,8450 <__i2b+0x26>
    843a:	66a9                	lui	a3,0xa
    843c:	6529                	lui	a0,0xa
    843e:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    8442:	4601                	li	a2,0
    8444:	14000593          	li	a1,320
    8448:	e8850513          	add	a0,a0,-376 # 9e88 <s_wdgs+0x28c>
    844c:	958fc0ef          	jal	45a4 <__assert_func>
    8450:	40b2                	lw	ra,12(sp)
    8452:	c940                	sw	s0,20(a0)
    8454:	4422                	lw	s0,8(sp)
    8456:	4705                	li	a4,1
    8458:	c918                	sw	a4,16(a0)
    845a:	0141                	add	sp,sp,16
    845c:	8082                	ret

0000845e <__multiply>:
    845e:	4998                	lw	a4,16(a1)
    8460:	4a1c                	lw	a5,16(a2)
    8462:	1101                	add	sp,sp,-32
    8464:	cc22                	sw	s0,24(sp)
    8466:	c84a                	sw	s2,16(sp)
    8468:	ce06                	sw	ra,28(sp)
    846a:	ca26                	sw	s1,20(sp)
    846c:	c64e                	sw	s3,12(sp)
    846e:	c452                	sw	s4,8(sp)
    8470:	892e                	mv	s2,a1
    8472:	8432                	mv	s0,a2
    8474:	00f74463          	blt	a4,a5,847c <__multiply+0x1e>
    8478:	842e                	mv	s0,a1
    847a:	8932                	mv	s2,a2
    847c:	01042a03          	lw	s4,16(s0)
    8480:	01092983          	lw	s3,16(s2)
    8484:	441c                	lw	a5,8(s0)
    8486:	404c                	lw	a1,4(s0)
    8488:	013a04b3          	add	s1,s4,s3
    848c:	0097d363          	bge	a5,s1,8492 <__multiply+0x34>
    8490:	0585                	add	a1,a1,1
    8492:	c6bff0ef          	jal	80fc <_Balloc>
    8496:	ed01                	bnez	a0,84ae <__multiply+0x50>
    8498:	66a9                	lui	a3,0xa
    849a:	6529                	lui	a0,0xa
    849c:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    84a0:	4601                	li	a2,0
    84a2:	15d00593          	li	a1,349
    84a6:	e8850513          	add	a0,a0,-376 # 9e88 <s_wdgs+0x28c>
    84aa:	8fafc0ef          	jal	45a4 <__assert_func>
    84ae:	01450693          	add	a3,a0,20
    84b2:	00249813          	sll	a6,s1,0x2
    84b6:	9836                	add	a6,a6,a3
    84b8:	87b6                	mv	a5,a3
    84ba:	0507ea63          	bltu	a5,a6,850e <__multiply+0xb0>
    84be:	01440313          	add	t1,s0,20
    84c2:	002a1613          	sll	a2,s4,0x2
    84c6:	01490593          	add	a1,s2,20
    84ca:	00299893          	sll	a7,s3,0x2
    84ce:	961a                	add	a2,a2,t1
    84d0:	01540793          	add	a5,s0,21
    84d4:	98ae                	add	a7,a7,a1
    84d6:	4e11                	li	t3,4
    84d8:	00f66863          	bltu	a2,a5,84e8 <__multiply+0x8a>
    84dc:	40860433          	sub	s0,a2,s0
    84e0:	142d                	add	s0,s0,-21
    84e2:	9871                	and	s0,s0,-4
    84e4:	00440e13          	add	t3,s0,4
    84e8:	6ec1                	lui	t4,0x10
    84ea:	1efd                	add	t4,t4,-1 # ffff <__fast_load_addr__+0x5aef>
    84ec:	0315e563          	bltu	a1,a7,8516 <__multiply+0xb8>
    84f0:	00905663          	blez	s1,84fc <__multiply+0x9e>
    84f4:	ffc82783          	lw	a5,-4(a6)
    84f8:	1871                	add	a6,a6,-4
    84fa:	cfe1                	beqz	a5,85d2 <__multiply+0x174>
    84fc:	40f2                	lw	ra,28(sp)
    84fe:	4462                	lw	s0,24(sp)
    8500:	c904                	sw	s1,16(a0)
    8502:	4942                	lw	s2,16(sp)
    8504:	44d2                	lw	s1,20(sp)
    8506:	49b2                	lw	s3,12(sp)
    8508:	4a22                	lw	s4,8(sp)
    850a:	6105                	add	sp,sp,32
    850c:	8082                	ret
    850e:	0007a023          	sw	zero,0(a5)
    8512:	0791                	add	a5,a5,4
    8514:	b75d                	j	84ba <__multiply+0x5c>
    8516:	0005af03          	lw	t5,0(a1)
    851a:	01df7f33          	and	t5,t5,t4
    851e:	040f0963          	beqz	t5,8570 <__multiply+0x112>
    8522:	82b6                	mv	t0,a3
    8524:	8f9a                	mv	t6,t1
    8526:	4401                	li	s0,0
    8528:	000fa783          	lw	a5,0(t6)
    852c:	0002a383          	lw	t2,0(t0)
    8530:	0f91                	add	t6,t6,4
    8532:	01d7f733          	and	a4,a5,t4
    8536:	03e70733          	mul	a4,a4,t5
    853a:	83c1                	srl	a5,a5,0x10
    853c:	01d3f933          	and	s2,t2,t4
    8540:	0103d393          	srl	t2,t2,0x10
    8544:	0291                	add	t0,t0,4
    8546:	03e787b3          	mul	a5,a5,t5
    854a:	974a                	add	a4,a4,s2
    854c:	9722                	add	a4,a4,s0
    854e:	979e                	add	a5,a5,t2
    8550:	01075393          	srl	t2,a4,0x10
    8554:	979e                	add	a5,a5,t2
    8556:	0107d413          	srl	s0,a5,0x10
    855a:	01d77733          	and	a4,a4,t4
    855e:	07c2                	sll	a5,a5,0x10
    8560:	8fd9                	or	a5,a5,a4
    8562:	fef2ae23          	sw	a5,-4(t0)
    8566:	fccfe1e3          	bltu	t6,a2,8528 <__multiply+0xca>
    856a:	01c687b3          	add	a5,a3,t3
    856e:	c380                	sw	s0,0(a5)
    8570:	0025d383          	lhu	t2,2(a1)
    8574:	04038c63          	beqz	t2,85cc <__multiply+0x16e>
    8578:	429c                	lw	a5,0(a3)
    857a:	8f1a                	mv	t5,t1
    857c:	8fb6                	mv	t6,a3
    857e:	4281                	li	t0,0
    8580:	000f2703          	lw	a4,0(t5)
    8584:	002fd403          	lhu	s0,2(t6)
    8588:	01d7f7b3          	and	a5,a5,t4
    858c:	01d77733          	and	a4,a4,t4
    8590:	02770733          	mul	a4,a4,t2
    8594:	0f11                	add	t5,t5,4
    8596:	0f91                	add	t6,t6,4
    8598:	9722                	add	a4,a4,s0
    859a:	9716                	add	a4,a4,t0
    859c:	01071293          	sll	t0,a4,0x10
    85a0:	00f2e7b3          	or	a5,t0,a5
    85a4:	feffae23          	sw	a5,-4(t6)
    85a8:	ffef5783          	lhu	a5,-2(t5)
    85ac:	000fa283          	lw	t0,0(t6)
    85b0:	8341                	srl	a4,a4,0x10
    85b2:	027787b3          	mul	a5,a5,t2
    85b6:	01d2f2b3          	and	t0,t0,t4
    85ba:	9796                	add	a5,a5,t0
    85bc:	97ba                	add	a5,a5,a4
    85be:	0107d293          	srl	t0,a5,0x10
    85c2:	facf6fe3          	bltu	t5,a2,8580 <__multiply+0x122>
    85c6:	01c68733          	add	a4,a3,t3
    85ca:	c31c                	sw	a5,0(a4)
    85cc:	0591                	add	a1,a1,4
    85ce:	0691                	add	a3,a3,4
    85d0:	bf31                	j	84ec <__multiply+0x8e>
    85d2:	14fd                	add	s1,s1,-1
    85d4:	bf31                	j	84f0 <__multiply+0x92>

000085d6 <__pow5mult>:
    85d6:	1101                	add	sp,sp,-32
    85d8:	ca26                	sw	s1,20(sp)
    85da:	c84a                	sw	s2,16(sp)
    85dc:	c64e                	sw	s3,12(sp)
    85de:	ce06                	sw	ra,28(sp)
    85e0:	cc22                	sw	s0,24(sp)
    85e2:	c452                	sw	s4,8(sp)
    85e4:	00367793          	and	a5,a2,3
    85e8:	892a                	mv	s2,a0
    85ea:	84b2                	mv	s1,a2
    85ec:	89ae                	mv	s3,a1
    85ee:	cf81                	beqz	a5,8606 <__pow5mult+0x30>
    85f0:	6729                	lui	a4,0xa
    85f2:	17fd                	add	a5,a5,-1
    85f4:	17870713          	add	a4,a4,376 # a178 <p05.0>
    85f8:	078a                	sll	a5,a5,0x2
    85fa:	97ba                	add	a5,a5,a4
    85fc:	4390                	lw	a2,0(a5)
    85fe:	4681                	li	a3,0
    8600:	c03ff0ef          	jal	8202 <__multadd>
    8604:	89aa                	mv	s3,a0
    8606:	8489                	sra	s1,s1,0x2
    8608:	c8c1                	beqz	s1,8698 <__pow5mult+0xc2>
    860a:	02492783          	lw	a5,36(s2)
    860e:	eb95                	bnez	a5,8642 <__pow5mult+0x6c>
    8610:	4541                	li	a0,16
    8612:	a8dff0ef          	jal	809e <malloc>
    8616:	02a92223          	sw	a0,36(s2)
    861a:	ed01                	bnez	a0,8632 <__pow5mult+0x5c>
    861c:	66a9                	lui	a3,0xa
    861e:	6529                	lui	a0,0xa
    8620:	dac68693          	add	a3,a3,-596 # 9dac <s_wdgs+0x1b0>
    8624:	4601                	li	a2,0
    8626:	1ae00593          	li	a1,430
    862a:	e8850513          	add	a0,a0,-376 # 9e88 <s_wdgs+0x28c>
    862e:	f77fb0ef          	jal	45a4 <__assert_func>
    8632:	00052223          	sw	zero,4(a0)
    8636:	00052423          	sw	zero,8(a0)
    863a:	00052023          	sw	zero,0(a0)
    863e:	00052623          	sw	zero,12(a0)
    8642:	02492a03          	lw	s4,36(s2)
    8646:	008a2403          	lw	s0,8(s4)
    864a:	e819                	bnez	s0,8660 <__pow5mult+0x8a>
    864c:	27100593          	li	a1,625
    8650:	854a                	mv	a0,s2
    8652:	dd9ff0ef          	jal	842a <__i2b>
    8656:	00aa2423          	sw	a0,8(s4)
    865a:	842a                	mv	s0,a0
    865c:	00052023          	sw	zero,0(a0)
    8660:	0014f793          	and	a5,s1,1
    8664:	cf81                	beqz	a5,867c <__pow5mult+0xa6>
    8666:	85ce                	mv	a1,s3
    8668:	8622                	mv	a2,s0
    866a:	854a                	mv	a0,s2
    866c:	df3ff0ef          	jal	845e <__multiply>
    8670:	8a2a                	mv	s4,a0
    8672:	85ce                	mv	a1,s3
    8674:	854a                	mv	a0,s2
    8676:	b31ff0ef          	jal	81a6 <_Bfree>
    867a:	89d2                	mv	s3,s4
    867c:	8485                	sra	s1,s1,0x1
    867e:	cc89                	beqz	s1,8698 <__pow5mult+0xc2>
    8680:	4008                	lw	a0,0(s0)
    8682:	e909                	bnez	a0,8694 <__pow5mult+0xbe>
    8684:	8622                	mv	a2,s0
    8686:	85a2                	mv	a1,s0
    8688:	854a                	mv	a0,s2
    868a:	dd5ff0ef          	jal	845e <__multiply>
    868e:	c008                	sw	a0,0(s0)
    8690:	00052023          	sw	zero,0(a0)
    8694:	842a                	mv	s0,a0
    8696:	b7e9                	j	8660 <__pow5mult+0x8a>
    8698:	40f2                	lw	ra,28(sp)
    869a:	4462                	lw	s0,24(sp)
    869c:	44d2                	lw	s1,20(sp)
    869e:	4942                	lw	s2,16(sp)
    86a0:	4a22                	lw	s4,8(sp)
    86a2:	854e                	mv	a0,s3
    86a4:	49b2                	lw	s3,12(sp)
    86a6:	6105                	add	sp,sp,32
    86a8:	8082                	ret

000086aa <__lshift>:
    86aa:	1101                	add	sp,sp,-32
    86ac:	ca26                	sw	s1,20(sp)
    86ae:	84ae                	mv	s1,a1
    86b0:	c05a                	sw	s6,0(sp)
    86b2:	0104ab03          	lw	s6,16(s1)
    86b6:	c84a                	sw	s2,16(sp)
    86b8:	41cc                	lw	a1,4(a1)
    86ba:	40565913          	sra	s2,a2,0x5
    86be:	449c                	lw	a5,8(s1)
    86c0:	9b4a                	add	s6,s6,s2
    86c2:	cc22                	sw	s0,24(sp)
    86c4:	c64e                	sw	s3,12(sp)
    86c6:	c256                	sw	s5,4(sp)
    86c8:	ce06                	sw	ra,28(sp)
    86ca:	c452                	sw	s4,8(sp)
    86cc:	842a                	mv	s0,a0
    86ce:	89b2                	mv	s3,a2
    86d0:	001b0a93          	add	s5,s6,1
    86d4:	0357c263          	blt	a5,s5,86f8 <__lshift+0x4e>
    86d8:	8522                	mv	a0,s0
    86da:	a23ff0ef          	jal	80fc <_Balloc>
    86de:	8a2a                	mv	s4,a0
    86e0:	ed19                	bnez	a0,86fe <__lshift+0x54>
    86e2:	66a9                	lui	a3,0xa
    86e4:	6529                	lui	a0,0xa
    86e6:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    86ea:	4601                	li	a2,0
    86ec:	1d900593          	li	a1,473
    86f0:	e8850513          	add	a0,a0,-376 # 9e88 <s_wdgs+0x28c>
    86f4:	eb1fb0ef          	jal	45a4 <__assert_func>
    86f8:	0585                	add	a1,a1,1
    86fa:	0786                	sll	a5,a5,0x1
    86fc:	bfe1                	j	86d4 <__lshift+0x2a>
    86fe:	01450693          	add	a3,a0,20
    8702:	8736                	mv	a4,a3
    8704:	4781                	li	a5,0
    8706:	0927c363          	blt	a5,s2,878c <__lshift+0xe2>
    870a:	00095363          	bgez	s2,8710 <__lshift+0x66>
    870e:	4901                	li	s2,0
    8710:	4898                	lw	a4,16(s1)
    8712:	090a                	sll	s2,s2,0x2
    8714:	01448793          	add	a5,s1,20
    8718:	070a                	sll	a4,a4,0x2
    871a:	01f9f613          	and	a2,s3,31
    871e:	96ca                	add	a3,a3,s2
    8720:	973e                	add	a4,a4,a5
    8722:	ca35                	beqz	a2,8796 <__lshift+0xec>
    8724:	02000893          	li	a7,32
    8728:	40c888b3          	sub	a7,a7,a2
    872c:	8836                	mv	a6,a3
    872e:	4581                	li	a1,0
    8730:	4388                	lw	a0,0(a5)
    8732:	0811                	add	a6,a6,4
    8734:	00c51533          	sll	a0,a0,a2
    8738:	8dc9                	or	a1,a1,a0
    873a:	feb82e23          	sw	a1,-4(a6)
    873e:	438c                	lw	a1,0(a5)
    8740:	0791                	add	a5,a5,4
    8742:	0115d5b3          	srl	a1,a1,a7
    8746:	fee7e5e3          	bltu	a5,a4,8730 <__lshift+0x86>
    874a:	01548793          	add	a5,s1,21
    874e:	4611                	li	a2,4
    8750:	00f76763          	bltu	a4,a5,875e <__lshift+0xb4>
    8754:	8f05                	sub	a4,a4,s1
    8756:	172d                	add	a4,a4,-21
    8758:	9b71                	and	a4,a4,-4
    875a:	00470613          	add	a2,a4,4
    875e:	96b2                	add	a3,a3,a2
    8760:	c28c                	sw	a1,0(a3)
    8762:	c199                	beqz	a1,8768 <__lshift+0xbe>
    8764:	002b0a93          	add	s5,s6,2
    8768:	1afd                	add	s5,s5,-1
    876a:	015a2823          	sw	s5,16(s4)
    876e:	8522                	mv	a0,s0
    8770:	85a6                	mv	a1,s1
    8772:	a35ff0ef          	jal	81a6 <_Bfree>
    8776:	40f2                	lw	ra,28(sp)
    8778:	4462                	lw	s0,24(sp)
    877a:	44d2                	lw	s1,20(sp)
    877c:	4942                	lw	s2,16(sp)
    877e:	49b2                	lw	s3,12(sp)
    8780:	4a92                	lw	s5,4(sp)
    8782:	4b02                	lw	s6,0(sp)
    8784:	8552                	mv	a0,s4
    8786:	4a22                	lw	s4,8(sp)
    8788:	6105                	add	sp,sp,32
    878a:	8082                	ret
    878c:	00072023          	sw	zero,0(a4)
    8790:	0785                	add	a5,a5,1
    8792:	0711                	add	a4,a4,4
    8794:	bf8d                	j	8706 <__lshift+0x5c>
    8796:	4390                	lw	a2,0(a5)
    8798:	0791                	add	a5,a5,4
    879a:	c290                	sw	a2,0(a3)
    879c:	0691                	add	a3,a3,4
    879e:	fee7ece3          	bltu	a5,a4,8796 <__lshift+0xec>
    87a2:	b7d9                	j	8768 <__lshift+0xbe>

000087a4 <__mcmp>:
    87a4:	4914                	lw	a3,16(a0)
    87a6:	4998                	lw	a4,16(a1)
    87a8:	87aa                	mv	a5,a0
    87aa:	40e68533          	sub	a0,a3,a4
    87ae:	02e69563          	bne	a3,a4,87d8 <__mcmp+0x34>
    87b2:	070a                	sll	a4,a4,0x2
    87b4:	07d1                	add	a5,a5,20
    87b6:	05d1                	add	a1,a1,20
    87b8:	00e786b3          	add	a3,a5,a4
    87bc:	95ba                	add	a1,a1,a4
    87be:	16f1                	add	a3,a3,-4
    87c0:	15f1                	add	a1,a1,-4
    87c2:	4290                	lw	a2,0(a3)
    87c4:	4198                	lw	a4,0(a1)
    87c6:	00e60763          	beq	a2,a4,87d4 <__mcmp+0x30>
    87ca:	4505                	li	a0,1
    87cc:	00e67663          	bgeu	a2,a4,87d8 <__mcmp+0x34>
    87d0:	557d                	li	a0,-1
    87d2:	8082                	ret
    87d4:	fed7e5e3          	bltu	a5,a3,87be <__mcmp+0x1a>
    87d8:	8082                	ret

000087da <__mdiff>:
    87da:	1101                	add	sp,sp,-32
    87dc:	ca26                	sw	s1,20(sp)
    87de:	84ae                	mv	s1,a1
    87e0:	c84a                	sw	s2,16(sp)
    87e2:	85b2                	mv	a1,a2
    87e4:	892a                	mv	s2,a0
    87e6:	8526                	mv	a0,s1
    87e8:	cc22                	sw	s0,24(sp)
    87ea:	ce06                	sw	ra,28(sp)
    87ec:	c64e                	sw	s3,12(sp)
    87ee:	8432                	mv	s0,a2
    87f0:	fb5ff0ef          	jal	87a4 <__mcmp>
    87f4:	ed05                	bnez	a0,882c <__mdiff+0x52>
    87f6:	4581                	li	a1,0
    87f8:	854a                	mv	a0,s2
    87fa:	903ff0ef          	jal	80fc <_Balloc>
    87fe:	ed01                	bnez	a0,8816 <__mdiff+0x3c>
    8800:	66a9                	lui	a3,0xa
    8802:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    8806:	4601                	li	a2,0
    8808:	23200593          	li	a1,562
    880c:	6529                	lui	a0,0xa
    880e:	e8850513          	add	a0,a0,-376 # 9e88 <s_wdgs+0x28c>
    8812:	d93fb0ef          	jal	45a4 <__assert_func>
    8816:	4785                	li	a5,1
    8818:	c91c                	sw	a5,16(a0)
    881a:	00052a23          	sw	zero,20(a0)
    881e:	40f2                	lw	ra,28(sp)
    8820:	4462                	lw	s0,24(sp)
    8822:	44d2                	lw	s1,20(sp)
    8824:	4942                	lw	s2,16(sp)
    8826:	49b2                	lw	s3,12(sp)
    8828:	6105                	add	sp,sp,32
    882a:	8082                	ret
    882c:	4981                	li	s3,0
    882e:	00055663          	bgez	a0,883a <__mdiff+0x60>
    8832:	87a6                	mv	a5,s1
    8834:	4985                	li	s3,1
    8836:	84a2                	mv	s1,s0
    8838:	843e                	mv	s0,a5
    883a:	40cc                	lw	a1,4(s1)
    883c:	854a                	mv	a0,s2
    883e:	8bfff0ef          	jal	80fc <_Balloc>
    8842:	e901                	bnez	a0,8852 <__mdiff+0x78>
    8844:	66a9                	lui	a3,0xa
    8846:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    884a:	4601                	li	a2,0
    884c:	24000593          	li	a1,576
    8850:	bf75                	j	880c <__mdiff+0x32>
    8852:	0104a803          	lw	a6,16(s1)
    8856:	4818                	lw	a4,16(s0)
    8858:	01448893          	add	a7,s1,20
    885c:	00281613          	sll	a2,a6,0x2
    8860:	01440793          	add	a5,s0,20
    8864:	070a                	sll	a4,a4,0x2
    8866:	6ec1                	lui	t4,0x10
    8868:	01352623          	sw	s3,12(a0)
    886c:	9646                	add	a2,a2,a7
    886e:	97ba                	add	a5,a5,a4
    8870:	01450593          	add	a1,a0,20
    8874:	4e51                	li	t3,20
    8876:	4301                	li	t1,0
    8878:	1efd                	add	t4,t4,-1 # ffff <__fast_load_addr__+0x5aef>
    887a:	01c406b3          	add	a3,s0,t3
    887e:	01c48733          	add	a4,s1,t3
    8882:	0006af03          	lw	t5,0(a3)
    8886:	4318                	lw	a4,0(a4)
    8888:	01df7fb3          	and	t6,t5,t4
    888c:	01d776b3          	and	a3,a4,t4
    8890:	41f686b3          	sub	a3,a3,t6
    8894:	969a                	add	a3,a3,t1
    8896:	010f5f13          	srl	t5,t5,0x10
    889a:	8341                	srl	a4,a4,0x10
    889c:	4106d313          	sra	t1,a3,0x10
    88a0:	41e70733          	sub	a4,a4,t5
    88a4:	971a                	add	a4,a4,t1
    88a6:	41075313          	sra	t1,a4,0x10
    88aa:	01d6f6b3          	and	a3,a3,t4
    88ae:	0742                	sll	a4,a4,0x10
    88b0:	01c50f33          	add	t5,a0,t3
    88b4:	8ed9                	or	a3,a3,a4
    88b6:	0e11                	add	t3,t3,4
    88b8:	00df2023          	sw	a3,0(t5)
    88bc:	008e0733          	add	a4,t3,s0
    88c0:	faf76de3          	bltu	a4,a5,887a <__mdiff+0xa0>
    88c4:	01540693          	add	a3,s0,21
    88c8:	4711                	li	a4,4
    88ca:	00d7e763          	bltu	a5,a3,88d8 <__mdiff+0xfe>
    88ce:	8f81                	sub	a5,a5,s0
    88d0:	17ad                	add	a5,a5,-21
    88d2:	9bf1                	and	a5,a5,-4
    88d4:	00478713          	add	a4,a5,4
    88d8:	00e586b3          	add	a3,a1,a4
    88dc:	98ba                	add	a7,a7,a4
    88de:	6e41                	lui	t3,0x10
    88e0:	8eb6                	mv	t4,a3
    88e2:	85c6                	mv	a1,a7
    88e4:	1e7d                	add	t3,t3,-1 # ffff <__fast_load_addr__+0x5aef>
    88e6:	02c5e463          	bltu	a1,a2,890e <__mdiff+0x134>
    88ea:	ffd88793          	add	a5,a7,-3 # fcbffffd <__share_mem_end__+0xfba7fffd>
    88ee:	4701                	li	a4,0
    88f0:	00f66763          	bltu	a2,a5,88fe <__mdiff+0x124>
    88f4:	060d                	add	a2,a2,3
    88f6:	41160633          	sub	a2,a2,a7
    88fa:	ffc67713          	and	a4,a2,-4
    88fe:	00e687b3          	add	a5,a3,a4
    8902:	17f1                	add	a5,a5,-4
    8904:	4398                	lw	a4,0(a5)
    8906:	cb0d                	beqz	a4,8938 <__mdiff+0x15e>
    8908:	01052823          	sw	a6,16(a0)
    890c:	bf09                	j	881e <__mdiff+0x44>
    890e:	4198                	lw	a4,0(a1)
    8910:	8f1a                	mv	t5,t1
    8912:	0591                	add	a1,a1,4
    8914:	01c777b3          	and	a5,a4,t3
    8918:	979a                	add	a5,a5,t1
    891a:	87c1                	sra	a5,a5,0x10
    891c:	01075313          	srl	t1,a4,0x10
    8920:	979a                	add	a5,a5,t1
    8922:	977a                	add	a4,a4,t5
    8924:	4107d313          	sra	t1,a5,0x10
    8928:	01c77733          	and	a4,a4,t3
    892c:	07c2                	sll	a5,a5,0x10
    892e:	8f5d                	or	a4,a4,a5
    8930:	00eea023          	sw	a4,0(t4)
    8934:	0e91                	add	t4,t4,4
    8936:	bf45                	j	88e6 <__mdiff+0x10c>
    8938:	187d                	add	a6,a6,-1
    893a:	b7e1                	j	8902 <__mdiff+0x128>

0000893c <__ulp>:
    893c:	7ff007b7          	lui	a5,0x7ff00
    8940:	8dfd                	and	a1,a1,a5
    8942:	fcc007b7          	lui	a5,0xfcc00
    8946:	95be                	add	a1,a1,a5
    8948:	00b04d63          	bgtz	a1,8962 <__ulp+0x26>
    894c:	40b005b3          	neg	a1,a1
    8950:	4145d793          	sra	a5,a1,0x14
    8954:	474d                	li	a4,19
    8956:	00f74863          	blt	a4,a5,8966 <__ulp+0x2a>
    895a:	000805b7          	lui	a1,0x80
    895e:	40f5d5b3          	sra	a1,a1,a5
    8962:	4781                	li	a5,0
    8964:	a821                	j	897c <__ulp+0x40>
    8966:	fec78713          	add	a4,a5,-20 # fcbfffec <__share_mem_end__+0xfba7ffec>
    896a:	46f9                	li	a3,30
    896c:	4785                	li	a5,1
    896e:	00e6c663          	blt	a3,a4,897a <__ulp+0x3e>
    8972:	800007b7          	lui	a5,0x80000
    8976:	00e7d7b3          	srl	a5,a5,a4
    897a:	4581                	li	a1,0
    897c:	853e                	mv	a0,a5
    897e:	8082                	ret

00008980 <__b2d>:
    8980:	1101                	add	sp,sp,-32
    8982:	ca26                	sw	s1,20(sp)
    8984:	4904                	lw	s1,16(a0)
    8986:	c64e                	sw	s3,12(sp)
    8988:	01450993          	add	s3,a0,20
    898c:	048a                	sll	s1,s1,0x2
    898e:	94ce                	add	s1,s1,s3
    8990:	cc22                	sw	s0,24(sp)
    8992:	ffc4a403          	lw	s0,-4(s1)
    8996:	c84a                	sw	s2,16(sp)
    8998:	c452                	sw	s4,8(sp)
    899a:	8522                	mv	a0,s0
    899c:	8a2e                	mv	s4,a1
    899e:	ce06                	sw	ra,28(sp)
    89a0:	9dbff0ef          	jal	837a <__hi0bits>
    89a4:	02000793          	li	a5,32
    89a8:	8f89                	sub	a5,a5,a0
    89aa:	00fa2023          	sw	a5,0(s4)
    89ae:	47a9                	li	a5,10
    89b0:	ffc48913          	add	s2,s1,-4
    89b4:	02a7ce63          	blt	a5,a0,89f0 <__b2d+0x70>
    89b8:	46ad                	li	a3,11
    89ba:	8e89                	sub	a3,a3,a0
    89bc:	3ff007b7          	lui	a5,0x3ff00
    89c0:	00d45733          	srl	a4,s0,a3
    89c4:	8f5d                	or	a4,a4,a5
    89c6:	4781                	li	a5,0
    89c8:	0129f463          	bgeu	s3,s2,89d0 <__b2d+0x50>
    89cc:	ff84a783          	lw	a5,-8(s1)
    89d0:	0555                	add	a0,a0,21
    89d2:	00a41433          	sll	s0,s0,a0
    89d6:	00d7d7b3          	srl	a5,a5,a3
    89da:	8fc1                	or	a5,a5,s0
    89dc:	40f2                	lw	ra,28(sp)
    89de:	4462                	lw	s0,24(sp)
    89e0:	44d2                	lw	s1,20(sp)
    89e2:	4942                	lw	s2,16(sp)
    89e4:	49b2                	lw	s3,12(sp)
    89e6:	4a22                	lw	s4,8(sp)
    89e8:	853e                	mv	a0,a5
    89ea:	85ba                	mv	a1,a4
    89ec:	6105                	add	sp,sp,32
    89ee:	8082                	ret
    89f0:	4781                	li	a5,0
    89f2:	0129f663          	bgeu	s3,s2,89fe <__b2d+0x7e>
    89f6:	ff84a783          	lw	a5,-8(s1)
    89fa:	ff848913          	add	s2,s1,-8
    89fe:	1555                	add	a0,a0,-11
    8a00:	c51d                	beqz	a0,8a2e <__b2d+0xae>
    8a02:	02000613          	li	a2,32
    8a06:	8e09                	sub	a2,a2,a0
    8a08:	00c7d733          	srl	a4,a5,a2
    8a0c:	00a41433          	sll	s0,s0,a0
    8a10:	8c59                	or	s0,s0,a4
    8a12:	3ff00737          	lui	a4,0x3ff00
    8a16:	8f41                	or	a4,a4,s0
    8a18:	4681                	li	a3,0
    8a1a:	0129f463          	bgeu	s3,s2,8a22 <__b2d+0xa2>
    8a1e:	ffc92683          	lw	a3,-4(s2)
    8a22:	00a797b3          	sll	a5,a5,a0
    8a26:	00c6d6b3          	srl	a3,a3,a2
    8a2a:	8fd5                	or	a5,a5,a3
    8a2c:	bf45                	j	89dc <__b2d+0x5c>
    8a2e:	3ff00737          	lui	a4,0x3ff00
    8a32:	8f41                	or	a4,a4,s0
    8a34:	b765                	j	89dc <__b2d+0x5c>

00008a36 <__d2b>:
    8a36:	7179                	add	sp,sp,-48
    8a38:	d422                	sw	s0,40(sp)
    8a3a:	842e                	mv	s0,a1
    8a3c:	4585                	li	a1,1
    8a3e:	d226                	sw	s1,36(sp)
    8a40:	d04a                	sw	s2,32(sp)
    8a42:	ce4e                	sw	s3,28(sp)
    8a44:	d606                	sw	ra,44(sp)
    8a46:	cc52                	sw	s4,24(sp)
    8a48:	84b2                	mv	s1,a2
    8a4a:	89b6                	mv	s3,a3
    8a4c:	893a                	mv	s2,a4
    8a4e:	eaeff0ef          	jal	80fc <_Balloc>
    8a52:	ed01                	bnez	a0,8a6a <__d2b+0x34>
    8a54:	66a9                	lui	a3,0xa
    8a56:	6529                	lui	a0,0xa
    8a58:	e1068693          	add	a3,a3,-496 # 9e10 <s_wdgs+0x214>
    8a5c:	4601                	li	a2,0
    8a5e:	30a00593          	li	a1,778
    8a62:	e8850513          	add	a0,a0,-376 # 9e88 <s_wdgs+0x28c>
    8a66:	b3ffb0ef          	jal	45a4 <__assert_func>
    8a6a:	00100737          	lui	a4,0x100
    8a6e:	fff70793          	add	a5,a4,-1 # fffff <_stack+0x77fff>
    8a72:	8fe5                	and	a5,a5,s1
    8a74:	80d1                	srl	s1,s1,0x14
    8a76:	7ff4f493          	and	s1,s1,2047
    8a7a:	8a2a                	mv	s4,a0
    8a7c:	c091                	beqz	s1,8a80 <__d2b+0x4a>
    8a7e:	8fd9                	or	a5,a5,a4
    8a80:	c63e                	sw	a5,12(sp)
    8a82:	c035                	beqz	s0,8ae6 <__d2b+0xb0>
    8a84:	0028                	add	a0,sp,8
    8a86:	c422                	sw	s0,8(sp)
    8a88:	939ff0ef          	jal	83c0 <__lo0bits>
    8a8c:	4732                	lw	a4,12(sp)
    8a8e:	46a2                	lw	a3,8(sp)
    8a90:	c921                	beqz	a0,8ae0 <__d2b+0xaa>
    8a92:	02000793          	li	a5,32
    8a96:	8f89                	sub	a5,a5,a0
    8a98:	00f717b3          	sll	a5,a4,a5
    8a9c:	8fd5                	or	a5,a5,a3
    8a9e:	00a75733          	srl	a4,a4,a0
    8aa2:	00fa2a23          	sw	a5,20(s4)
    8aa6:	c63a                	sw	a4,12(sp)
    8aa8:	4432                	lw	s0,12(sp)
    8aaa:	008a2c23          	sw	s0,24(s4)
    8aae:	00803433          	snez	s0,s0
    8ab2:	0405                	add	s0,s0,1
    8ab4:	008a2823          	sw	s0,16(s4)
    8ab8:	c0a9                	beqz	s1,8afa <__d2b+0xc4>
    8aba:	bcd48493          	add	s1,s1,-1075
    8abe:	94aa                	add	s1,s1,a0
    8ac0:	0099a023          	sw	s1,0(s3)
    8ac4:	03500413          	li	s0,53
    8ac8:	8c09                	sub	s0,s0,a0
    8aca:	00892023          	sw	s0,0(s2)
    8ace:	50b2                	lw	ra,44(sp)
    8ad0:	5422                	lw	s0,40(sp)
    8ad2:	5492                	lw	s1,36(sp)
    8ad4:	5902                	lw	s2,32(sp)
    8ad6:	49f2                	lw	s3,28(sp)
    8ad8:	8552                	mv	a0,s4
    8ada:	4a62                	lw	s4,24(sp)
    8adc:	6145                	add	sp,sp,48
    8ade:	8082                	ret
    8ae0:	00da2a23          	sw	a3,20(s4)
    8ae4:	b7d1                	j	8aa8 <__d2b+0x72>
    8ae6:	0068                	add	a0,sp,12
    8ae8:	8d9ff0ef          	jal	83c0 <__lo0bits>
    8aec:	47b2                	lw	a5,12(sp)
    8aee:	02050513          	add	a0,a0,32
    8af2:	4405                	li	s0,1
    8af4:	00fa2a23          	sw	a5,20(s4)
    8af8:	bf75                	j	8ab4 <__d2b+0x7e>
    8afa:	bce50793          	add	a5,a0,-1074
    8afe:	00f9a023          	sw	a5,0(s3)
    8b02:	00241793          	sll	a5,s0,0x2
    8b06:	97d2                	add	a5,a5,s4
    8b08:	4b88                	lw	a0,16(a5)
    8b0a:	0416                	sll	s0,s0,0x5
    8b0c:	86fff0ef          	jal	837a <__hi0bits>
    8b10:	bf65                	j	8ac8 <__d2b+0x92>

00008b12 <__ratio>:
    8b12:	7179                	add	sp,sp,-48
    8b14:	d226                	sw	s1,36(sp)
    8b16:	84ae                	mv	s1,a1
    8b18:	002c                	add	a1,sp,8
    8b1a:	d606                	sw	ra,44(sp)
    8b1c:	d422                	sw	s0,40(sp)
    8b1e:	d04a                	sw	s2,32(sp)
    8b20:	ce4e                	sw	s3,28(sp)
    8b22:	cc52                	sw	s4,24(sp)
    8b24:	89aa                	mv	s3,a0
    8b26:	e5bff0ef          	jal	8980 <__b2d>
    8b2a:	892a                	mv	s2,a0
    8b2c:	842e                	mv	s0,a1
    8b2e:	8a2e                	mv	s4,a1
    8b30:	8526                	mv	a0,s1
    8b32:	006c                	add	a1,sp,12
    8b34:	e4dff0ef          	jal	8980 <__b2d>
    8b38:	4894                	lw	a3,16(s1)
    8b3a:	0109a783          	lw	a5,16(s3)
    8b3e:	872e                	mv	a4,a1
    8b40:	862e                	mv	a2,a1
    8b42:	8f95                	sub	a5,a5,a3
    8b44:	45b2                	lw	a1,12(sp)
    8b46:	46a2                	lw	a3,8(sp)
    8b48:	0796                	sll	a5,a5,0x5
    8b4a:	8e8d                	sub	a3,a3,a1
    8b4c:	97b6                	add	a5,a5,a3
    8b4e:	02f05463          	blez	a5,8b76 <__ratio+0x64>
    8b52:	07d2                	sll	a5,a5,0x14
    8b54:	00878a33          	add	s4,a5,s0
    8b58:	87b2                	mv	a5,a2
    8b5a:	85d2                	mv	a1,s4
    8b5c:	862a                	mv	a2,a0
    8b5e:	86be                	mv	a3,a5
    8b60:	854a                	mv	a0,s2
    8b62:	deaf80ef          	jal	114c <__divdf3>
    8b66:	50b2                	lw	ra,44(sp)
    8b68:	5422                	lw	s0,40(sp)
    8b6a:	5492                	lw	s1,36(sp)
    8b6c:	5902                	lw	s2,32(sp)
    8b6e:	49f2                	lw	s3,28(sp)
    8b70:	4a62                	lw	s4,24(sp)
    8b72:	6145                	add	sp,sp,48
    8b74:	8082                	ret
    8b76:	fff006b7          	lui	a3,0xfff00
    8b7a:	02d787b3          	mul	a5,a5,a3
    8b7e:	00e78633          	add	a2,a5,a4
    8b82:	bfd9                	j	8b58 <__ratio+0x46>

00008b84 <__copybits>:
    8b84:	fff58793          	add	a5,a1,-1 # 7ffff <__fast_load_addr__+0x75aef>
    8b88:	4a18                	lw	a4,16(a2)
    8b8a:	8795                	sra	a5,a5,0x5
    8b8c:	0785                	add	a5,a5,1 # 3ff00001 <__share_mem_end__+0x3ed80001>
    8b8e:	078a                	sll	a5,a5,0x2
    8b90:	01460693          	add	a3,a2,20
    8b94:	070a                	sll	a4,a4,0x2
    8b96:	97aa                	add	a5,a5,a0
    8b98:	9736                	add	a4,a4,a3
    8b9a:	85aa                	mv	a1,a0
    8b9c:	00e6ef63          	bltu	a3,a4,8bba <__copybits+0x36>
    8ba0:	01160693          	add	a3,a2,17
    8ba4:	4581                	li	a1,0
    8ba6:	00d76663          	bltu	a4,a3,8bb2 <__copybits+0x2e>
    8baa:	8f11                	sub	a4,a4,a2
    8bac:	173d                	add	a4,a4,-17
    8bae:	ffc77593          	and	a1,a4,-4
    8bb2:	952e                	add	a0,a0,a1
    8bb4:	00f56a63          	bltu	a0,a5,8bc8 <__copybits+0x44>
    8bb8:	8082                	ret
    8bba:	0006a803          	lw	a6,0(a3) # fff00000 <__share_mem_end__+0xfed80000>
    8bbe:	0691                	add	a3,a3,4
    8bc0:	0105a023          	sw	a6,0(a1)
    8bc4:	0591                	add	a1,a1,4
    8bc6:	bfd9                	j	8b9c <__copybits+0x18>
    8bc8:	00052023          	sw	zero,0(a0)
    8bcc:	0511                	add	a0,a0,4
    8bce:	b7dd                	j	8bb4 <__copybits+0x30>

00008bd0 <__any_on>:
    8bd0:	4914                	lw	a3,16(a0)
    8bd2:	4055d793          	sra	a5,a1,0x5
    8bd6:	01450713          	add	a4,a0,20
    8bda:	02f6c763          	blt	a3,a5,8c08 <__any_on+0x38>
    8bde:	00d7df63          	bge	a5,a3,8bfc <__any_on+0x2c>
    8be2:	89fd                	and	a1,a1,31
    8be4:	cd81                	beqz	a1,8bfc <__any_on+0x2c>
    8be6:	00279693          	sll	a3,a5,0x2
    8bea:	96ba                	add	a3,a3,a4
    8bec:	4290                	lw	a2,0(a3)
    8bee:	4505                	li	a0,1
    8bf0:	00b656b3          	srl	a3,a2,a1
    8bf4:	00b696b3          	sll	a3,a3,a1
    8bf8:	00d61e63          	bne	a2,a3,8c14 <__any_on+0x44>
    8bfc:	078a                	sll	a5,a5,0x2
    8bfe:	97ba                	add	a5,a5,a4
    8c00:	00f76663          	bltu	a4,a5,8c0c <__any_on+0x3c>
    8c04:	4501                	li	a0,0
    8c06:	8082                	ret
    8c08:	87b6                	mv	a5,a3
    8c0a:	bfcd                	j	8bfc <__any_on+0x2c>
    8c0c:	17f1                	add	a5,a5,-4
    8c0e:	4394                	lw	a3,0(a5)
    8c10:	dae5                	beqz	a3,8c00 <__any_on+0x30>
    8c12:	4505                	li	a0,1
    8c14:	8082                	ret

00008c16 <_calloc_r>:
    8c16:	02c5b733          	mulhu	a4,a1,a2
    8c1a:	1101                	add	sp,sp,-32
    8c1c:	ce06                	sw	ra,28(sp)
    8c1e:	cc22                	sw	s0,24(sp)
    8c20:	02c58633          	mul	a2,a1,a2
    8c24:	cb09                	beqz	a4,8c36 <_calloc_r+0x20>
    8c26:	4731                	li	a4,12
    8c28:	c118                	sw	a4,0(a0)
    8c2a:	4401                	li	s0,0
    8c2c:	40f2                	lw	ra,28(sp)
    8c2e:	8522                	mv	a0,s0
    8c30:	4462                	lw	s0,24(sp)
    8c32:	6105                	add	sp,sp,32
    8c34:	8082                	ret
    8c36:	85b2                	mv	a1,a2
    8c38:	c632                	sw	a2,12(sp)
    8c3a:	284d                	jal	8cec <_malloc_r>
    8c3c:	842a                	mv	s0,a0
    8c3e:	d57d                	beqz	a0,8c2c <_calloc_r+0x16>
    8c40:	4632                	lw	a2,12(sp)
    8c42:	4581                	li	a1,0
    8c44:	de6f90ef          	jal	222a <memset>
    8c48:	b7d5                	j	8c2c <_calloc_r+0x16>

00008c4a <_free_r>:
    8c4a:	c1c5                	beqz	a1,8cea <_free_r+0xa0>
    8c4c:	ffc5a783          	lw	a5,-4(a1)
    8c50:	1101                	add	sp,sp,-32
    8c52:	cc22                	sw	s0,24(sp)
    8c54:	ce06                	sw	ra,28(sp)
    8c56:	ffc58413          	add	s0,a1,-4
    8c5a:	0007d363          	bgez	a5,8c60 <_free_r+0x16>
    8c5e:	943e                	add	s0,s0,a5
    8c60:	c62a                	sw	a0,12(sp)
    8c62:	7ee000ef          	jal	9450 <__malloc_lock>
    8c66:	9ec1a783          	lw	a5,-1556(gp) # 11501ec <__malloc_free_list>
    8c6a:	4532                	lw	a0,12(sp)
    8c6c:	eb91                	bnez	a5,8c80 <_free_r+0x36>
    8c6e:	00042223          	sw	zero,4(s0)
    8c72:	9e81a623          	sw	s0,-1556(gp) # 11501ec <__malloc_free_list>
    8c76:	4462                	lw	s0,24(sp)
    8c78:	40f2                	lw	ra,28(sp)
    8c7a:	6105                	add	sp,sp,32
    8c7c:	7d60006f          	j	9452 <__malloc_unlock>
    8c80:	00f47d63          	bgeu	s0,a5,8c9a <_free_r+0x50>
    8c84:	4010                	lw	a2,0(s0)
    8c86:	00c406b3          	add	a3,s0,a2
    8c8a:	00d79663          	bne	a5,a3,8c96 <_free_r+0x4c>
    8c8e:	4394                	lw	a3,0(a5)
    8c90:	43dc                	lw	a5,4(a5)
    8c92:	96b2                	add	a3,a3,a2
    8c94:	c014                	sw	a3,0(s0)
    8c96:	c05c                	sw	a5,4(s0)
    8c98:	bfe9                	j	8c72 <_free_r+0x28>
    8c9a:	873e                	mv	a4,a5
    8c9c:	43dc                	lw	a5,4(a5)
    8c9e:	c399                	beqz	a5,8ca4 <_free_r+0x5a>
    8ca0:	fef47de3          	bgeu	s0,a5,8c9a <_free_r+0x50>
    8ca4:	4314                	lw	a3,0(a4)
    8ca6:	00d70633          	add	a2,a4,a3
    8caa:	00861f63          	bne	a2,s0,8cc8 <_free_r+0x7e>
    8cae:	4010                	lw	a2,0(s0)
    8cb0:	96b2                	add	a3,a3,a2
    8cb2:	c314                	sw	a3,0(a4)
    8cb4:	00d70633          	add	a2,a4,a3
    8cb8:	fac79fe3          	bne	a5,a2,8c76 <_free_r+0x2c>
    8cbc:	4390                	lw	a2,0(a5)
    8cbe:	43dc                	lw	a5,4(a5)
    8cc0:	96b2                	add	a3,a3,a2
    8cc2:	c314                	sw	a3,0(a4)
    8cc4:	c35c                	sw	a5,4(a4)
    8cc6:	bf45                	j	8c76 <_free_r+0x2c>
    8cc8:	00c47563          	bgeu	s0,a2,8cd2 <_free_r+0x88>
    8ccc:	47b1                	li	a5,12
    8cce:	c11c                	sw	a5,0(a0)
    8cd0:	b75d                	j	8c76 <_free_r+0x2c>
    8cd2:	4010                	lw	a2,0(s0)
    8cd4:	00c406b3          	add	a3,s0,a2
    8cd8:	00d79663          	bne	a5,a3,8ce4 <_free_r+0x9a>
    8cdc:	4394                	lw	a3,0(a5)
    8cde:	43dc                	lw	a5,4(a5)
    8ce0:	96b2                	add	a3,a3,a2
    8ce2:	c014                	sw	a3,0(s0)
    8ce4:	c05c                	sw	a5,4(s0)
    8ce6:	c340                	sw	s0,4(a4)
    8ce8:	b779                	j	8c76 <_free_r+0x2c>
    8cea:	8082                	ret

00008cec <_malloc_r>:
    8cec:	1101                	add	sp,sp,-32
    8cee:	ca26                	sw	s1,20(sp)
    8cf0:	00358493          	add	s1,a1,3
    8cf4:	98f1                	and	s1,s1,-4
    8cf6:	c84a                	sw	s2,16(sp)
    8cf8:	ce06                	sw	ra,28(sp)
    8cfa:	cc22                	sw	s0,24(sp)
    8cfc:	c64e                	sw	s3,12(sp)
    8cfe:	04a1                	add	s1,s1,8
    8d00:	47b1                	li	a5,12
    8d02:	892a                	mv	s2,a0
    8d04:	04f4f063          	bgeu	s1,a5,8d44 <_malloc_r+0x58>
    8d08:	44b1                	li	s1,12
    8d0a:	02b4ef63          	bltu	s1,a1,8d48 <_malloc_r+0x5c>
    8d0e:	854a                	mv	a0,s2
    8d10:	740000ef          	jal	9450 <__malloc_lock>
    8d14:	9ec1a703          	lw	a4,-1556(gp) # 11501ec <__malloc_free_list>
    8d18:	843a                	mv	s0,a4
    8d1a:	e031                	bnez	s0,8d5e <_malloc_r+0x72>
    8d1c:	9e81a783          	lw	a5,-1560(gp) # 11501e8 <__malloc_sbrk_start>
    8d20:	e791                	bnez	a5,8d2c <_malloc_r+0x40>
    8d22:	4581                	li	a1,0
    8d24:	854a                	mv	a0,s2
    8d26:	2995                	jal	919a <_sbrk_r>
    8d28:	9ea1a423          	sw	a0,-1560(gp) # 11501e8 <__malloc_sbrk_start>
    8d2c:	85a6                	mv	a1,s1
    8d2e:	854a                	mv	a0,s2
    8d30:	21ad                	jal	919a <_sbrk_r>
    8d32:	59fd                	li	s3,-1
    8d34:	07351963          	bne	a0,s3,8da6 <_malloc_r+0xba>
    8d38:	47b1                	li	a5,12
    8d3a:	00f92023          	sw	a5,0(s2)
    8d3e:	854a                	mv	a0,s2
    8d40:	2f09                	jal	9452 <__malloc_unlock>
    8d42:	a031                	j	8d4e <_malloc_r+0x62>
    8d44:	fc04d3e3          	bgez	s1,8d0a <_malloc_r+0x1e>
    8d48:	47b1                	li	a5,12
    8d4a:	00f92023          	sw	a5,0(s2)
    8d4e:	4501                	li	a0,0
    8d50:	40f2                	lw	ra,28(sp)
    8d52:	4462                	lw	s0,24(sp)
    8d54:	44d2                	lw	s1,20(sp)
    8d56:	4942                	lw	s2,16(sp)
    8d58:	49b2                	lw	s3,12(sp)
    8d5a:	6105                	add	sp,sp,32
    8d5c:	8082                	ret
    8d5e:	401c                	lw	a5,0(s0)
    8d60:	8f85                	sub	a5,a5,s1
    8d62:	0207cf63          	bltz	a5,8da0 <_malloc_r+0xb4>
    8d66:	462d                	li	a2,11
    8d68:	00f67663          	bgeu	a2,a5,8d74 <_malloc_r+0x88>
    8d6c:	c01c                	sw	a5,0(s0)
    8d6e:	943e                	add	s0,s0,a5
    8d70:	c004                	sw	s1,0(s0)
    8d72:	a031                	j	8d7e <_malloc_r+0x92>
    8d74:	405c                	lw	a5,4(s0)
    8d76:	02871363          	bne	a4,s0,8d9c <_malloc_r+0xb0>
    8d7a:	9ef1a623          	sw	a5,-1556(gp) # 11501ec <__malloc_free_list>
    8d7e:	854a                	mv	a0,s2
    8d80:	2dc9                	jal	9452 <__malloc_unlock>
    8d82:	00b40513          	add	a0,s0,11
    8d86:	00440793          	add	a5,s0,4
    8d8a:	9961                	and	a0,a0,-8
    8d8c:	40f50733          	sub	a4,a0,a5
    8d90:	fcf500e3          	beq	a0,a5,8d50 <_malloc_r+0x64>
    8d94:	943a                	add	s0,s0,a4
    8d96:	8f89                	sub	a5,a5,a0
    8d98:	c01c                	sw	a5,0(s0)
    8d9a:	bf5d                	j	8d50 <_malloc_r+0x64>
    8d9c:	c35c                	sw	a5,4(a4)
    8d9e:	b7c5                	j	8d7e <_malloc_r+0x92>
    8da0:	8722                	mv	a4,s0
    8da2:	4040                	lw	s0,4(s0)
    8da4:	bf9d                	j	8d1a <_malloc_r+0x2e>
    8da6:	00350413          	add	s0,a0,3
    8daa:	9871                	and	s0,s0,-4
    8dac:	fc8502e3          	beq	a0,s0,8d70 <_malloc_r+0x84>
    8db0:	40a405b3          	sub	a1,s0,a0
    8db4:	854a                	mv	a0,s2
    8db6:	26d5                	jal	919a <_sbrk_r>
    8db8:	fb351ce3          	bne	a0,s3,8d70 <_malloc_r+0x84>
    8dbc:	bfb5                	j	8d38 <_malloc_r+0x4c>

00008dbe <_realloc_r>:
    8dbe:	1101                	add	sp,sp,-32
    8dc0:	cc22                	sw	s0,24(sp)
    8dc2:	ce06                	sw	ra,28(sp)
    8dc4:	ca26                	sw	s1,20(sp)
    8dc6:	c84a                	sw	s2,16(sp)
    8dc8:	c64e                	sw	s3,12(sp)
    8dca:	c452                	sw	s4,8(sp)
    8dcc:	8432                	mv	s0,a2
    8dce:	e999                	bnez	a1,8de4 <_realloc_r+0x26>
    8dd0:	4462                	lw	s0,24(sp)
    8dd2:	40f2                	lw	ra,28(sp)
    8dd4:	44d2                	lw	s1,20(sp)
    8dd6:	4942                	lw	s2,16(sp)
    8dd8:	49b2                	lw	s3,12(sp)
    8dda:	4a22                	lw	s4,8(sp)
    8ddc:	85b2                	mv	a1,a2
    8dde:	6105                	add	sp,sp,32
    8de0:	f0dff06f          	j	8cec <_malloc_r>
    8de4:	ee09                	bnez	a2,8dfe <_realloc_r+0x40>
    8de6:	e65ff0ef          	jal	8c4a <_free_r>
    8dea:	4481                	li	s1,0
    8dec:	40f2                	lw	ra,28(sp)
    8dee:	4462                	lw	s0,24(sp)
    8df0:	4942                	lw	s2,16(sp)
    8df2:	49b2                	lw	s3,12(sp)
    8df4:	4a22                	lw	s4,8(sp)
    8df6:	8526                	mv	a0,s1
    8df8:	44d2                	lw	s1,20(sp)
    8dfa:	6105                	add	sp,sp,32
    8dfc:	8082                	ret
    8dfe:	8a2a                	mv	s4,a0
    8e00:	84ae                	mv	s1,a1
    8e02:	2d89                	jal	9454 <_malloc_usable_size_r>
    8e04:	892a                	mv	s2,a0
    8e06:	00856663          	bltu	a0,s0,8e12 <_realloc_r+0x54>
    8e0a:	00155793          	srl	a5,a0,0x1
    8e0e:	fc87efe3          	bltu	a5,s0,8dec <_realloc_r+0x2e>
    8e12:	85a2                	mv	a1,s0
    8e14:	8552                	mv	a0,s4
    8e16:	ed7ff0ef          	jal	8cec <_malloc_r>
    8e1a:	89aa                	mv	s3,a0
    8e1c:	e119                	bnez	a0,8e22 <_realloc_r+0x64>
    8e1e:	84ce                	mv	s1,s3
    8e20:	b7f1                	j	8dec <_realloc_r+0x2e>
    8e22:	8622                	mv	a2,s0
    8e24:	00897363          	bgeu	s2,s0,8e2a <_realloc_r+0x6c>
    8e28:	864a                	mv	a2,s2
    8e2a:	85a6                	mv	a1,s1
    8e2c:	854e                	mv	a0,s3
    8e2e:	be6f90ef          	jal	2214 <memcpy>
    8e32:	85a6                	mv	a1,s1
    8e34:	8552                	mv	a0,s4
    8e36:	e15ff0ef          	jal	8c4a <_free_r>
    8e3a:	b7d5                	j	8e1e <_realloc_r+0x60>

00008e3c <__ssputs_r>:
    8e3c:	1101                	add	sp,sp,-32
    8e3e:	c84a                	sw	s2,16(sp)
    8e40:	0085a903          	lw	s2,8(a1)
    8e44:	cc22                	sw	s0,24(sp)
    8e46:	c64e                	sw	s3,12(sp)
    8e48:	c256                	sw	s5,4(sp)
    8e4a:	c05a                	sw	s6,0(sp)
    8e4c:	ce06                	sw	ra,28(sp)
    8e4e:	ca26                	sw	s1,20(sp)
    8e50:	c452                	sw	s4,8(sp)
    8e52:	0005aa83          	lw	s5,0(a1)
    8e56:	842e                	mv	s0,a1
    8e58:	8b32                	mv	s6,a2
    8e5a:	89b6                	mv	s3,a3
    8e5c:	0726e963          	bltu	a3,s2,8ece <__ssputs_r+0x92>
    8e60:	00c59783          	lh	a5,12(a1)
    8e64:	4807f713          	and	a4,a5,1152
    8e68:	c32d                	beqz	a4,8eca <__ssputs_r+0x8e>
    8e6a:	4858                	lw	a4,20(s0)
    8e6c:	448d                	li	s1,3
    8e6e:	498c                	lw	a1,16(a1)
    8e70:	02e484b3          	mul	s1,s1,a4
    8e74:	4709                	li	a4,2
    8e76:	40ba8ab3          	sub	s5,s5,a1
    8e7a:	8a2a                	mv	s4,a0
    8e7c:	02e4c4b3          	div	s1,s1,a4
    8e80:	00168713          	add	a4,a3,1
    8e84:	9756                	add	a4,a4,s5
    8e86:	00e4f363          	bgeu	s1,a4,8e8c <__ssputs_r+0x50>
    8e8a:	84ba                	mv	s1,a4
    8e8c:	4007f793          	and	a5,a5,1024
    8e90:	c7bd                	beqz	a5,8efe <__ssputs_r+0xc2>
    8e92:	85a6                	mv	a1,s1
    8e94:	8552                	mv	a0,s4
    8e96:	e57ff0ef          	jal	8cec <_malloc_r>
    8e9a:	892a                	mv	s2,a0
    8e9c:	c93d                	beqz	a0,8f12 <__ssputs_r+0xd6>
    8e9e:	480c                	lw	a1,16(s0)
    8ea0:	8656                	mv	a2,s5
    8ea2:	b72f90ef          	jal	2214 <memcpy>
    8ea6:	00c45783          	lhu	a5,12(s0)
    8eaa:	b7f7f793          	and	a5,a5,-1153
    8eae:	0807e793          	or	a5,a5,128
    8eb2:	00f41623          	sh	a5,12(s0)
    8eb6:	01242823          	sw	s2,16(s0)
    8eba:	c844                	sw	s1,20(s0)
    8ebc:	9956                	add	s2,s2,s5
    8ebe:	415484b3          	sub	s1,s1,s5
    8ec2:	01242023          	sw	s2,0(s0)
    8ec6:	c404                	sw	s1,8(s0)
    8ec8:	894e                	mv	s2,s3
    8eca:	0129f363          	bgeu	s3,s2,8ed0 <__ssputs_r+0x94>
    8ece:	894e                	mv	s2,s3
    8ed0:	4008                	lw	a0,0(s0)
    8ed2:	864a                	mv	a2,s2
    8ed4:	85da                	mv	a1,s6
    8ed6:	b64f90ef          	jal	223a <memmove>
    8eda:	441c                	lw	a5,8(s0)
    8edc:	4501                	li	a0,0
    8ede:	412787b3          	sub	a5,a5,s2
    8ee2:	c41c                	sw	a5,8(s0)
    8ee4:	401c                	lw	a5,0(s0)
    8ee6:	97ca                	add	a5,a5,s2
    8ee8:	c01c                	sw	a5,0(s0)
    8eea:	40f2                	lw	ra,28(sp)
    8eec:	4462                	lw	s0,24(sp)
    8eee:	44d2                	lw	s1,20(sp)
    8ef0:	4942                	lw	s2,16(sp)
    8ef2:	49b2                	lw	s3,12(sp)
    8ef4:	4a22                	lw	s4,8(sp)
    8ef6:	4a92                	lw	s5,4(sp)
    8ef8:	4b02                	lw	s6,0(sp)
    8efa:	6105                	add	sp,sp,32
    8efc:	8082                	ret
    8efe:	8626                	mv	a2,s1
    8f00:	8552                	mv	a0,s4
    8f02:	ebdff0ef          	jal	8dbe <_realloc_r>
    8f06:	892a                	mv	s2,a0
    8f08:	f55d                	bnez	a0,8eb6 <__ssputs_r+0x7a>
    8f0a:	480c                	lw	a1,16(s0)
    8f0c:	8552                	mv	a0,s4
    8f0e:	d3dff0ef          	jal	8c4a <_free_r>
    8f12:	47b1                	li	a5,12
    8f14:	00fa2023          	sw	a5,0(s4)
    8f18:	00c45783          	lhu	a5,12(s0)
    8f1c:	557d                	li	a0,-1
    8f1e:	0407e793          	or	a5,a5,64
    8f22:	00f41623          	sh	a5,12(s0)
    8f26:	b7d1                	j	8eea <__ssputs_r+0xae>

00008f28 <_svfiprintf_r>:
    8f28:	00c5d783          	lhu	a5,12(a1)
    8f2c:	7171                	add	sp,sp,-176
    8f2e:	d522                	sw	s0,168(sp)
    8f30:	d326                	sw	s1,164(sp)
    8f32:	d14a                	sw	s2,160(sp)
    8f34:	cd52                	sw	s4,152(sp)
    8f36:	d706                	sw	ra,172(sp)
    8f38:	cf4e                	sw	s3,156(sp)
    8f3a:	cb56                	sw	s5,148(sp)
    8f3c:	c95a                	sw	s6,144(sp)
    8f3e:	c75e                	sw	s7,140(sp)
    8f40:	c562                	sw	s8,136(sp)
    8f42:	c366                	sw	s9,132(sp)
    8f44:	c16a                	sw	s10,128(sp)
    8f46:	deee                	sw	s11,124(sp)
    8f48:	0807f793          	and	a5,a5,128
    8f4c:	8a2a                	mv	s4,a0
    8f4e:	892e                	mv	s2,a1
    8f50:	84b2                	mv	s1,a2
    8f52:	8436                	mv	s0,a3
    8f54:	c3b9                	beqz	a5,8f9a <_svfiprintf_r+0x72>
    8f56:	499c                	lw	a5,16(a1)
    8f58:	e3a9                	bnez	a5,8f9a <_svfiprintf_r+0x72>
    8f5a:	04000593          	li	a1,64
    8f5e:	d8fff0ef          	jal	8cec <_malloc_r>
    8f62:	00a92023          	sw	a0,0(s2)
    8f66:	00a92823          	sw	a0,16(s2)
    8f6a:	e505                	bnez	a0,8f92 <_svfiprintf_r+0x6a>
    8f6c:	47b1                	li	a5,12
    8f6e:	00fa2023          	sw	a5,0(s4)
    8f72:	557d                	li	a0,-1
    8f74:	50ba                	lw	ra,172(sp)
    8f76:	542a                	lw	s0,168(sp)
    8f78:	549a                	lw	s1,164(sp)
    8f7a:	590a                	lw	s2,160(sp)
    8f7c:	49fa                	lw	s3,156(sp)
    8f7e:	4a6a                	lw	s4,152(sp)
    8f80:	4ada                	lw	s5,148(sp)
    8f82:	4b4a                	lw	s6,144(sp)
    8f84:	4bba                	lw	s7,140(sp)
    8f86:	4c2a                	lw	s8,136(sp)
    8f88:	4c9a                	lw	s9,132(sp)
    8f8a:	4d0a                	lw	s10,128(sp)
    8f8c:	5df6                	lw	s11,124(sp)
    8f8e:	614d                	add	sp,sp,176
    8f90:	8082                	ret
    8f92:	04000793          	li	a5,64
    8f96:	00f92a23          	sw	a5,20(s2)
    8f9a:	02000793          	li	a5,32
    8f9e:	02f104a3          	sb	a5,41(sp)
    8fa2:	6a91                	lui	s5,0x4
    8fa4:	03000793          	li	a5,48
    8fa8:	d202                	sw	zero,36(sp)
    8faa:	02f10523          	sb	a5,42(sp)
    8fae:	c622                	sw	s0,12(sp)
    8fb0:	02500c93          	li	s9,37
    8fb4:	6b29                	lui	s6,0xa
    8fb6:	6ba9                	lui	s7,0xa
    8fb8:	6d29                	lui	s10,0xa
    8fba:	6c25                	lui	s8,0x9
    8fbc:	794a8a93          	add	s5,s5,1940 # 4794 <_printf_float>
    8fc0:	8426                	mv	s0,s1
    8fc2:	00044783          	lbu	a5,0(s0)
    8fc6:	c399                	beqz	a5,8fcc <_svfiprintf_r+0xa4>
    8fc8:	0b979063          	bne	a5,s9,9068 <_svfiprintf_r+0x140>
    8fcc:	40940db3          	sub	s11,s0,s1
    8fd0:	00940e63          	beq	s0,s1,8fec <_svfiprintf_r+0xc4>
    8fd4:	86ee                	mv	a3,s11
    8fd6:	8626                	mv	a2,s1
    8fd8:	85ca                	mv	a1,s2
    8fda:	8552                	mv	a0,s4
    8fdc:	e61ff0ef          	jal	8e3c <__ssputs_r>
    8fe0:	57fd                	li	a5,-1
    8fe2:	18f50b63          	beq	a0,a5,9178 <_svfiprintf_r+0x250>
    8fe6:	5792                	lw	a5,36(sp)
    8fe8:	97ee                	add	a5,a5,s11
    8fea:	d23e                	sw	a5,36(sp)
    8fec:	00044783          	lbu	a5,0(s0)
    8ff0:	18078463          	beqz	a5,9178 <_svfiprintf_r+0x250>
    8ff4:	57fd                	li	a5,-1
    8ff6:	00140493          	add	s1,s0,1
    8ffa:	c802                	sw	zero,16(sp)
    8ffc:	ce02                	sw	zero,28(sp)
    8ffe:	ca3e                	sw	a5,20(sp)
    9000:	cc02                	sw	zero,24(sp)
    9002:	040109a3          	sb	zero,83(sp)
    9006:	d482                	sw	zero,104(sp)
    9008:	4d85                	li	s11,1
    900a:	0004c583          	lbu	a1,0(s1)
    900e:	4615                	li	a2,5
    9010:	d70b0513          	add	a0,s6,-656 # 9d70 <s_wdgs+0x174>
    9014:	8ceff0ef          	jal	80e2 <memchr>
    9018:	47c2                	lw	a5,16(sp)
    901a:	00148413          	add	s0,s1,1
    901e:	e539                	bnez	a0,906c <_svfiprintf_r+0x144>
    9020:	0107f713          	and	a4,a5,16
    9024:	c709                	beqz	a4,902e <_svfiprintf_r+0x106>
    9026:	02000713          	li	a4,32
    902a:	04e109a3          	sb	a4,83(sp)
    902e:	0087f713          	and	a4,a5,8
    9032:	c709                	beqz	a4,903c <_svfiprintf_r+0x114>
    9034:	02b00713          	li	a4,43
    9038:	04e109a3          	sb	a4,83(sp)
    903c:	0004c683          	lbu	a3,0(s1)
    9040:	02a00713          	li	a4,42
    9044:	02e68d63          	beq	a3,a4,907e <_svfiprintf_r+0x156>
    9048:	47f2                	lw	a5,28(sp)
    904a:	8426                	mv	s0,s1
    904c:	4681                	li	a3,0
    904e:	4625                	li	a2,9
    9050:	4529                	li	a0,10
    9052:	00044703          	lbu	a4,0(s0)
    9056:	00140593          	add	a1,s0,1
    905a:	fd070713          	add	a4,a4,-48
    905e:	06e67663          	bgeu	a2,a4,90ca <_svfiprintf_r+0x1a2>
    9062:	c695                	beqz	a3,908e <_svfiprintf_r+0x166>
    9064:	ce3e                	sw	a5,28(sp)
    9066:	a025                	j	908e <_svfiprintf_r+0x166>
    9068:	0405                	add	s0,s0,1
    906a:	bfa1                	j	8fc2 <_svfiprintf_r+0x9a>
    906c:	d70b0713          	add	a4,s6,-656
    9070:	8d19                	sub	a0,a0,a4
    9072:	00ad9533          	sll	a0,s11,a0
    9076:	8fc9                	or	a5,a5,a0
    9078:	c83e                	sw	a5,16(sp)
    907a:	84a2                	mv	s1,s0
    907c:	b779                	j	900a <_svfiprintf_r+0xe2>
    907e:	4732                	lw	a4,12(sp)
    9080:	00470693          	add	a3,a4,4
    9084:	4318                	lw	a4,0(a4)
    9086:	c636                	sw	a3,12(sp)
    9088:	02074a63          	bltz	a4,90bc <_svfiprintf_r+0x194>
    908c:	ce3a                	sw	a4,28(sp)
    908e:	00044703          	lbu	a4,0(s0)
    9092:	02e00793          	li	a5,46
    9096:	04f71f63          	bne	a4,a5,90f4 <_svfiprintf_r+0x1cc>
    909a:	00144703          	lbu	a4,1(s0)
    909e:	02a00793          	li	a5,42
    90a2:	02f71a63          	bne	a4,a5,90d6 <_svfiprintf_r+0x1ae>
    90a6:	47b2                	lw	a5,12(sp)
    90a8:	0409                	add	s0,s0,2
    90aa:	00478713          	add	a4,a5,4
    90ae:	439c                	lw	a5,0(a5)
    90b0:	c63a                	sw	a4,12(sp)
    90b2:	0007d363          	bgez	a5,90b8 <_svfiprintf_r+0x190>
    90b6:	57fd                	li	a5,-1
    90b8:	ca3e                	sw	a5,20(sp)
    90ba:	a82d                	j	90f4 <_svfiprintf_r+0x1cc>
    90bc:	40e00733          	neg	a4,a4
    90c0:	0027e793          	or	a5,a5,2
    90c4:	ce3a                	sw	a4,28(sp)
    90c6:	c83e                	sw	a5,16(sp)
    90c8:	b7d9                	j	908e <_svfiprintf_r+0x166>
    90ca:	02a787b3          	mul	a5,a5,a0
    90ce:	842e                	mv	s0,a1
    90d0:	4685                	li	a3,1
    90d2:	97ba                	add	a5,a5,a4
    90d4:	bfbd                	j	9052 <_svfiprintf_r+0x12a>
    90d6:	0405                	add	s0,s0,1
    90d8:	ca02                	sw	zero,20(sp)
    90da:	4681                	li	a3,0
    90dc:	4781                	li	a5,0
    90de:	4625                	li	a2,9
    90e0:	4529                	li	a0,10
    90e2:	00044703          	lbu	a4,0(s0)
    90e6:	00140593          	add	a1,s0,1
    90ea:	fd070713          	add	a4,a4,-48
    90ee:	04e67f63          	bgeu	a2,a4,914c <_svfiprintf_r+0x224>
    90f2:	f2f9                	bnez	a3,90b8 <_svfiprintf_r+0x190>
    90f4:	00044583          	lbu	a1,0(s0)
    90f8:	460d                	li	a2,3
    90fa:	d78b8513          	add	a0,s7,-648 # 9d78 <s_wdgs+0x17c>
    90fe:	fe5fe0ef          	jal	80e2 <memchr>
    9102:	cd01                	beqz	a0,911a <_svfiprintf_r+0x1f2>
    9104:	d78b8793          	add	a5,s7,-648
    9108:	8d1d                	sub	a0,a0,a5
    910a:	47c2                	lw	a5,16(sp)
    910c:	04000713          	li	a4,64
    9110:	00a71733          	sll	a4,a4,a0
    9114:	8fd9                	or	a5,a5,a4
    9116:	0405                	add	s0,s0,1
    9118:	c83e                	sw	a5,16(sp)
    911a:	00044583          	lbu	a1,0(s0)
    911e:	4619                	li	a2,6
    9120:	d7cd0513          	add	a0,s10,-644 # 9d7c <s_wdgs+0x180>
    9124:	00140493          	add	s1,s0,1
    9128:	02b10423          	sb	a1,40(sp)
    912c:	fb7fe0ef          	jal	80e2 <memchr>
    9130:	cd21                	beqz	a0,9188 <_svfiprintf_r+0x260>
    9132:	020a9763          	bnez	s5,9160 <_svfiprintf_r+0x238>
    9136:	4742                	lw	a4,16(sp)
    9138:	47b2                	lw	a5,12(sp)
    913a:	10077713          	and	a4,a4,256
    913e:	cf09                	beqz	a4,9158 <_svfiprintf_r+0x230>
    9140:	0791                	add	a5,a5,4
    9142:	c63e                	sw	a5,12(sp)
    9144:	5792                	lw	a5,36(sp)
    9146:	97ce                	add	a5,a5,s3
    9148:	d23e                	sw	a5,36(sp)
    914a:	bd9d                	j	8fc0 <_svfiprintf_r+0x98>
    914c:	02a787b3          	mul	a5,a5,a0
    9150:	842e                	mv	s0,a1
    9152:	4685                	li	a3,1
    9154:	97ba                	add	a5,a5,a4
    9156:	b771                	j	90e2 <_svfiprintf_r+0x1ba>
    9158:	079d                	add	a5,a5,7
    915a:	9be1                	and	a5,a5,-8
    915c:	07a1                	add	a5,a5,8
    915e:	b7d5                	j	9142 <_svfiprintf_r+0x21a>
    9160:	0078                	add	a4,sp,12
    9162:	e3cc0693          	add	a3,s8,-452 # 8e3c <__ssputs_r>
    9166:	864a                	mv	a2,s2
    9168:	080c                	add	a1,sp,16
    916a:	8552                	mv	a0,s4
    916c:	e28fb0ef          	jal	4794 <_printf_float>
    9170:	57fd                	li	a5,-1
    9172:	89aa                	mv	s3,a0
    9174:	fcf518e3          	bne	a0,a5,9144 <_svfiprintf_r+0x21c>
    9178:	00c95783          	lhu	a5,12(s2)
    917c:	0407f793          	and	a5,a5,64
    9180:	de0799e3          	bnez	a5,8f72 <_svfiprintf_r+0x4a>
    9184:	5512                	lw	a0,36(sp)
    9186:	b3fd                	j	8f74 <_svfiprintf_r+0x4c>
    9188:	0078                	add	a4,sp,12
    918a:	e3cc0693          	add	a3,s8,-452
    918e:	864a                	mv	a2,s2
    9190:	080c                	add	a1,sp,16
    9192:	8552                	mv	a0,s4
    9194:	bbffb0ef          	jal	4d52 <_printf_i>
    9198:	bfe1                	j	9170 <_svfiprintf_r+0x248>

0000919a <_sbrk_r>:
    919a:	1141                	add	sp,sp,-16
    919c:	c422                	sw	s0,8(sp)
    919e:	c226                	sw	s1,4(sp)
    91a0:	842a                	mv	s0,a0
    91a2:	852e                	mv	a0,a1
    91a4:	c606                	sw	ra,12(sp)
    91a6:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    91aa:	a8cfb0ef          	jal	4436 <_sbrk>
    91ae:	57fd                	li	a5,-1
    91b0:	00f51663          	bne	a0,a5,91bc <_sbrk_r+0x22>
    91b4:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    91b8:	c391                	beqz	a5,91bc <_sbrk_r+0x22>
    91ba:	c01c                	sw	a5,0(s0)
    91bc:	40b2                	lw	ra,12(sp)
    91be:	4422                	lw	s0,8(sp)
    91c0:	4492                	lw	s1,4(sp)
    91c2:	0141                	add	sp,sp,16
    91c4:	8082                	ret

000091c6 <_raise_r>:
    91c6:	1101                	add	sp,sp,-32
    91c8:	cc22                	sw	s0,24(sp)
    91ca:	ce06                	sw	ra,28(sp)
    91cc:	47fd                	li	a5,31
    91ce:	842a                	mv	s0,a0
    91d0:	00b7f963          	bgeu	a5,a1,91e2 <_raise_r+0x1c>
    91d4:	47d9                	li	a5,22
    91d6:	c11c                	sw	a5,0(a0)
    91d8:	557d                	li	a0,-1
    91da:	40f2                	lw	ra,28(sp)
    91dc:	4462                	lw	s0,24(sp)
    91de:	6105                	add	sp,sp,32
    91e0:	8082                	ret
    91e2:	417c                	lw	a5,68(a0)
    91e4:	862e                	mv	a2,a1
    91e6:	c791                	beqz	a5,91f2 <_raise_r+0x2c>
    91e8:	00259713          	sll	a4,a1,0x2
    91ec:	97ba                	add	a5,a5,a4
    91ee:	4398                	lw	a4,0(a5)
    91f0:	eb19                	bnez	a4,9206 <_raise_r+0x40>
    91f2:	8522                	mv	a0,s0
    91f4:	c632                	sw	a2,12(sp)
    91f6:	209d                	jal	925c <_getpid_r>
    91f8:	85aa                	mv	a1,a0
    91fa:	8522                	mv	a0,s0
    91fc:	4462                	lw	s0,24(sp)
    91fe:	4632                	lw	a2,12(sp)
    9200:	40f2                	lw	ra,28(sp)
    9202:	6105                	add	sp,sp,32
    9204:	a035                	j	9230 <_kill_r>
    9206:	4685                	li	a3,1
    9208:	00d70d63          	beq	a4,a3,9222 <_raise_r+0x5c>
    920c:	56fd                	li	a3,-1
    920e:	00d71663          	bne	a4,a3,921a <_raise_r+0x54>
    9212:	47d9                	li	a5,22
    9214:	c11c                	sw	a5,0(a0)
    9216:	4505                	li	a0,1
    9218:	b7c9                	j	91da <_raise_r+0x14>
    921a:	0007a023          	sw	zero,0(a5)
    921e:	852e                	mv	a0,a1
    9220:	9702                	jalr	a4
    9222:	4501                	li	a0,0
    9224:	bf5d                	j	91da <_raise_r+0x14>

00009226 <raise>:
    9226:	85aa                	mv	a1,a0
    9228:	9cc1a503          	lw	a0,-1588(gp) # 11501cc <_impure_ptr>
    922c:	f9bff06f          	j	91c6 <_raise_r>

00009230 <_kill_r>:
    9230:	1141                	add	sp,sp,-16
    9232:	c422                	sw	s0,8(sp)
    9234:	c226                	sw	s1,4(sp)
    9236:	842a                	mv	s0,a0
    9238:	852e                	mv	a0,a1
    923a:	85b2                	mv	a1,a2
    923c:	c606                	sw	ra,12(sp)
    923e:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    9242:	24d9                	jal	9508 <_kill>
    9244:	57fd                	li	a5,-1
    9246:	00f51663          	bne	a0,a5,9252 <_kill_r+0x22>
    924a:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    924e:	c391                	beqz	a5,9252 <_kill_r+0x22>
    9250:	c01c                	sw	a5,0(s0)
    9252:	40b2                	lw	ra,12(sp)
    9254:	4422                	lw	s0,8(sp)
    9256:	4492                	lw	s1,4(sp)
    9258:	0141                	add	sp,sp,16
    925a:	8082                	ret

0000925c <_getpid_r>:
    925c:	a461                	j	94e4 <_getpid>

0000925e <nan>:
    925e:	67a9                	lui	a5,0xa
    9260:	3007a503          	lw	a0,768(a5) # a300 <_global_impure_ptr+0x88>
    9264:	3047a583          	lw	a1,772(a5)
    9268:	8082                	ret

0000926a <__sread>:
    926a:	1141                	add	sp,sp,-16
    926c:	c422                	sw	s0,8(sp)
    926e:	842e                	mv	s0,a1
    9270:	00e59583          	lh	a1,14(a1)
    9274:	c606                	sw	ra,12(sp)
    9276:	2acd                	jal	9468 <_read_r>
    9278:	00054963          	bltz	a0,928a <__sread+0x20>
    927c:	487c                	lw	a5,84(s0)
    927e:	97aa                	add	a5,a5,a0
    9280:	c87c                	sw	a5,84(s0)
    9282:	40b2                	lw	ra,12(sp)
    9284:	4422                	lw	s0,8(sp)
    9286:	0141                	add	sp,sp,16
    9288:	8082                	ret
    928a:	00c45783          	lhu	a5,12(s0)
    928e:	777d                	lui	a4,0xfffff
    9290:	177d                	add	a4,a4,-1 # ffffefff <__share_mem_end__+0xfee7efff>
    9292:	8ff9                	and	a5,a5,a4
    9294:	00f41623          	sh	a5,12(s0)
    9298:	b7ed                	j	9282 <__sread+0x18>

0000929a <__swrite>:
    929a:	00c5d783          	lhu	a5,12(a1)
    929e:	1101                	add	sp,sp,-32
    92a0:	cc22                	sw	s0,24(sp)
    92a2:	ca26                	sw	s1,20(sp)
    92a4:	c84a                	sw	s2,16(sp)
    92a6:	c64e                	sw	s3,12(sp)
    92a8:	ce06                	sw	ra,28(sp)
    92aa:	1007f793          	and	a5,a5,256
    92ae:	84aa                	mv	s1,a0
    92b0:	842e                	mv	s0,a1
    92b2:	8932                	mv	s2,a2
    92b4:	89b6                	mv	s3,a3
    92b6:	c791                	beqz	a5,92c2 <__swrite+0x28>
    92b8:	00e59583          	lh	a1,14(a1)
    92bc:	4689                	li	a3,2
    92be:	4601                	li	a2,0
    92c0:	228d                	jal	9422 <_lseek_r>
    92c2:	00c45783          	lhu	a5,12(s0)
    92c6:	777d                	lui	a4,0xfffff
    92c8:	177d                	add	a4,a4,-1 # ffffefff <__share_mem_end__+0xfee7efff>
    92ca:	8ff9                	and	a5,a5,a4
    92cc:	00e41583          	lh	a1,14(s0)
    92d0:	00f41623          	sh	a5,12(s0)
    92d4:	4462                	lw	s0,24(sp)
    92d6:	40f2                	lw	ra,28(sp)
    92d8:	86ce                	mv	a3,s3
    92da:	864a                	mv	a2,s2
    92dc:	49b2                	lw	s3,12(sp)
    92de:	4942                	lw	s2,16(sp)
    92e0:	8526                	mv	a0,s1
    92e2:	44d2                	lw	s1,20(sp)
    92e4:	6105                	add	sp,sp,32
    92e6:	a069                	j	9370 <_write_r>

000092e8 <__sseek>:
    92e8:	1141                	add	sp,sp,-16
    92ea:	c422                	sw	s0,8(sp)
    92ec:	842e                	mv	s0,a1
    92ee:	00e59583          	lh	a1,14(a1)
    92f2:	c606                	sw	ra,12(sp)
    92f4:	223d                	jal	9422 <_lseek_r>
    92f6:	577d                	li	a4,-1
    92f8:	00c45783          	lhu	a5,12(s0)
    92fc:	00e51b63          	bne	a0,a4,9312 <__sseek+0x2a>
    9300:	777d                	lui	a4,0xfffff
    9302:	177d                	add	a4,a4,-1 # ffffefff <__share_mem_end__+0xfee7efff>
    9304:	8ff9                	and	a5,a5,a4
    9306:	00f41623          	sh	a5,12(s0)
    930a:	40b2                	lw	ra,12(sp)
    930c:	4422                	lw	s0,8(sp)
    930e:	0141                	add	sp,sp,16
    9310:	8082                	ret
    9312:	6705                	lui	a4,0x1
    9314:	8fd9                	or	a5,a5,a4
    9316:	00f41623          	sh	a5,12(s0)
    931a:	c868                	sw	a0,84(s0)
    931c:	b7fd                	j	930a <__sseek+0x22>

0000931e <__sclose>:
    931e:	00e59583          	lh	a1,14(a1)
    9322:	a8bd                	j	93a0 <_close_r>

00009324 <strncmp>:
    9324:	c605                	beqz	a2,934c <strncmp+0x28>
    9326:	167d                	add	a2,a2,-1
    9328:	4701                	li	a4,0
    932a:	00e507b3          	add	a5,a0,a4
    932e:	00e586b3          	add	a3,a1,a4
    9332:	0007c783          	lbu	a5,0(a5)
    9336:	0006c683          	lbu	a3,0(a3)
    933a:	00d79663          	bne	a5,a3,9346 <strncmp+0x22>
    933e:	00c70463          	beq	a4,a2,9346 <strncmp+0x22>
    9342:	0705                	add	a4,a4,1 # 1001 <__adddf3+0x4a7>
    9344:	f3fd                	bnez	a5,932a <strncmp+0x6>
    9346:	40d78533          	sub	a0,a5,a3
    934a:	8082                	ret
    934c:	4501                	li	a0,0
    934e:	8082                	ret

00009350 <__ascii_wctomb>:
    9350:	cd91                	beqz	a1,936c <__ascii_wctomb+0x1c>
    9352:	0ff00793          	li	a5,255
    9356:	00c7f763          	bgeu	a5,a2,9364 <__ascii_wctomb+0x14>
    935a:	08a00793          	li	a5,138
    935e:	c11c                	sw	a5,0(a0)
    9360:	557d                	li	a0,-1
    9362:	8082                	ret
    9364:	00c58023          	sb	a2,0(a1)
    9368:	4505                	li	a0,1
    936a:	8082                	ret
    936c:	4501                	li	a0,0
    936e:	8082                	ret

00009370 <_write_r>:
    9370:	1141                	add	sp,sp,-16
    9372:	c422                	sw	s0,8(sp)
    9374:	c226                	sw	s1,4(sp)
    9376:	842a                	mv	s0,a0
    9378:	852e                	mv	a0,a1
    937a:	85b2                	mv	a1,a2
    937c:	8636                	mv	a2,a3
    937e:	c606                	sw	ra,12(sp)
    9380:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    9384:	972fb0ef          	jal	44f6 <_write>
    9388:	57fd                	li	a5,-1
    938a:	00f51663          	bne	a0,a5,9396 <_write_r+0x26>
    938e:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    9392:	c391                	beqz	a5,9396 <_write_r+0x26>
    9394:	c01c                	sw	a5,0(s0)
    9396:	40b2                	lw	ra,12(sp)
    9398:	4422                	lw	s0,8(sp)
    939a:	4492                	lw	s1,4(sp)
    939c:	0141                	add	sp,sp,16
    939e:	8082                	ret

000093a0 <_close_r>:
    93a0:	1141                	add	sp,sp,-16
    93a2:	c422                	sw	s0,8(sp)
    93a4:	c226                	sw	s1,4(sp)
    93a6:	842a                	mv	s0,a0
    93a8:	852e                	mv	a0,a1
    93aa:	c606                	sw	ra,12(sp)
    93ac:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    93b0:	20e5                	jal	9498 <_close>
    93b2:	57fd                	li	a5,-1
    93b4:	00f51663          	bne	a0,a5,93c0 <_close_r+0x20>
    93b8:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    93bc:	c391                	beqz	a5,93c0 <_close_r+0x20>
    93be:	c01c                	sw	a5,0(s0)
    93c0:	40b2                	lw	ra,12(sp)
    93c2:	4422                	lw	s0,8(sp)
    93c4:	4492                	lw	s1,4(sp)
    93c6:	0141                	add	sp,sp,16
    93c8:	8082                	ret

000093ca <_fstat_r>:
    93ca:	1141                	add	sp,sp,-16
    93cc:	c422                	sw	s0,8(sp)
    93ce:	c226                	sw	s1,4(sp)
    93d0:	842a                	mv	s0,a0
    93d2:	852e                	mv	a0,a1
    93d4:	85b2                	mv	a1,a2
    93d6:	c606                	sw	ra,12(sp)
    93d8:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    93dc:	9b4fb0ef          	jal	4590 <_fstat>
    93e0:	57fd                	li	a5,-1
    93e2:	00f51663          	bne	a0,a5,93ee <_fstat_r+0x24>
    93e6:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    93ea:	c391                	beqz	a5,93ee <_fstat_r+0x24>
    93ec:	c01c                	sw	a5,0(s0)
    93ee:	40b2                	lw	ra,12(sp)
    93f0:	4422                	lw	s0,8(sp)
    93f2:	4492                	lw	s1,4(sp)
    93f4:	0141                	add	sp,sp,16
    93f6:	8082                	ret

000093f8 <_isatty_r>:
    93f8:	1141                	add	sp,sp,-16
    93fa:	c422                	sw	s0,8(sp)
    93fc:	c226                	sw	s1,4(sp)
    93fe:	842a                	mv	s0,a0
    9400:	852e                	mv	a0,a1
    9402:	c606                	sw	ra,12(sp)
    9404:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    9408:	20c5                	jal	94e8 <_isatty>
    940a:	57fd                	li	a5,-1
    940c:	00f51663          	bne	a0,a5,9418 <_isatty_r+0x20>
    9410:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    9414:	c391                	beqz	a5,9418 <_isatty_r+0x20>
    9416:	c01c                	sw	a5,0(s0)
    9418:	40b2                	lw	ra,12(sp)
    941a:	4422                	lw	s0,8(sp)
    941c:	4492                	lw	s1,4(sp)
    941e:	0141                	add	sp,sp,16
    9420:	8082                	ret

00009422 <_lseek_r>:
    9422:	1141                	add	sp,sp,-16
    9424:	c422                	sw	s0,8(sp)
    9426:	c226                	sw	s1,4(sp)
    9428:	842a                	mv	s0,a0
    942a:	852e                	mv	a0,a1
    942c:	85b2                	mv	a1,a2
    942e:	8636                	mv	a2,a3
    9430:	c606                	sw	ra,12(sp)
    9432:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    9436:	20dd                	jal	951c <_lseek>
    9438:	57fd                	li	a5,-1
    943a:	00f51663          	bne	a0,a5,9446 <_lseek_r+0x24>
    943e:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    9442:	c391                	beqz	a5,9446 <_lseek_r+0x24>
    9444:	c01c                	sw	a5,0(s0)
    9446:	40b2                	lw	ra,12(sp)
    9448:	4422                	lw	s0,8(sp)
    944a:	4492                	lw	s1,4(sp)
    944c:	0141                	add	sp,sp,16
    944e:	8082                	ret

00009450 <__malloc_lock>:
    9450:	8082                	ret

00009452 <__malloc_unlock>:
    9452:	8082                	ret

00009454 <_malloc_usable_size_r>:
    9454:	ffc5a783          	lw	a5,-4(a1)
    9458:	ffc78513          	add	a0,a5,-4
    945c:	0007d563          	bgez	a5,9466 <_malloc_usable_size_r+0x12>
    9460:	95aa                	add	a1,a1,a0
    9462:	419c                	lw	a5,0(a1)
    9464:	953e                	add	a0,a0,a5
    9466:	8082                	ret

00009468 <_read_r>:
    9468:	1141                	add	sp,sp,-16
    946a:	c422                	sw	s0,8(sp)
    946c:	c226                	sw	s1,4(sp)
    946e:	842a                	mv	s0,a0
    9470:	852e                	mv	a0,a1
    9472:	85b2                	mv	a1,a2
    9474:	8636                	mv	a2,a3
    9476:	c606                	sw	ra,12(sp)
    9478:	9e01a823          	sw	zero,-1552(gp) # 11501f0 <errno>
    947c:	8eefb0ef          	jal	456a <_read>
    9480:	57fd                	li	a5,-1
    9482:	00f51663          	bne	a0,a5,948e <_read_r+0x26>
    9486:	9f01a783          	lw	a5,-1552(gp) # 11501f0 <errno>
    948a:	c391                	beqz	a5,948e <_read_r+0x26>
    948c:	c01c                	sw	a5,0(s0)
    948e:	40b2                	lw	ra,12(sp)
    9490:	4422                	lw	s0,8(sp)
    9492:	4492                	lw	s1,4(sp)
    9494:	0141                	add	sp,sp,16
    9496:	8082                	ret

00009498 <_close>:
    9498:	1141                	add	sp,sp,-16
    949a:	c606                	sw	ra,12(sp)
    949c:	c422                	sw	s0,8(sp)
    949e:	03900893          	li	a7,57
    94a2:	00000073          	ecall
    94a6:	842a                	mv	s0,a0
    94a8:	00055863          	bgez	a0,94b8 <_close+0x20>
    94ac:	40800433          	neg	s0,s0
    94b0:	92afb0ef          	jal	45da <__errno>
    94b4:	c100                	sw	s0,0(a0)
    94b6:	547d                	li	s0,-1
    94b8:	40b2                	lw	ra,12(sp)
    94ba:	8522                	mv	a0,s0
    94bc:	4422                	lw	s0,8(sp)
    94be:	0141                	add	sp,sp,16
    94c0:	8082                	ret

000094c2 <_exit>:
    94c2:	05d00893          	li	a7,93
    94c6:	00000073          	ecall
    94ca:	00055c63          	bgez	a0,94e2 <_exit+0x20>
    94ce:	1141                	add	sp,sp,-16
    94d0:	c422                	sw	s0,8(sp)
    94d2:	842a                	mv	s0,a0
    94d4:	c606                	sw	ra,12(sp)
    94d6:	40800433          	neg	s0,s0
    94da:	900fb0ef          	jal	45da <__errno>
    94de:	c100                	sw	s0,0(a0)
    94e0:	a001                	j	94e0 <_exit+0x1e>
    94e2:	a001                	j	94e2 <_exit+0x20>

000094e4 <_getpid>:
    94e4:	4505                	li	a0,1
    94e6:	8082                	ret

000094e8 <_isatty>:
    94e8:	7159                	add	sp,sp,-112
    94ea:	002c                	add	a1,sp,8
    94ec:	d686                	sw	ra,108(sp)
    94ee:	8a2fb0ef          	jal	4590 <_fstat>
    94f2:	57fd                	li	a5,-1
    94f4:	00f50863          	beq	a0,a5,9504 <_isatty+0x1c>
    94f8:	4532                	lw	a0,12(sp)
    94fa:	8135                	srl	a0,a0,0xd
    94fc:	8905                	and	a0,a0,1
    94fe:	50b6                	lw	ra,108(sp)
    9500:	6165                	add	sp,sp,112
    9502:	8082                	ret
    9504:	4501                	li	a0,0
    9506:	bfe5                	j	94fe <_isatty+0x16>

00009508 <_kill>:
    9508:	1141                	add	sp,sp,-16
    950a:	c606                	sw	ra,12(sp)
    950c:	8cefb0ef          	jal	45da <__errno>
    9510:	40b2                	lw	ra,12(sp)
    9512:	47d9                	li	a5,22
    9514:	c11c                	sw	a5,0(a0)
    9516:	557d                	li	a0,-1
    9518:	0141                	add	sp,sp,16
    951a:	8082                	ret

0000951c <_lseek>:
    951c:	1141                	add	sp,sp,-16
    951e:	c606                	sw	ra,12(sp)
    9520:	c422                	sw	s0,8(sp)
    9522:	03e00893          	li	a7,62
    9526:	00000073          	ecall
    952a:	842a                	mv	s0,a0
    952c:	00055863          	bgez	a0,953c <_lseek+0x20>
    9530:	40800433          	neg	s0,s0
    9534:	8a6fb0ef          	jal	45da <__errno>
    9538:	c100                	sw	s0,0(a0)
    953a:	547d                	li	s0,-1
    953c:	40b2                	lw	ra,12(sp)
    953e:	8522                	mv	a0,s0
    9540:	4422                	lw	s0,8(sp)
    9542:	0141                	add	sp,sp,16
    9544:	8082                	ret
    9546:	0000                	unimp
    9548:	6e6e                	.insn	2, 0x6e6e
    954a:	7070                	.insn	2, 0x7070
    954c:	7070                	.insn	2, 0x7070
    954e:	7272                	.insn	2, 0x7272
    9550:	7272                	.insn	2, 0x7272
    9552:	7474                	.insn	2, 0x7474
    9554:	7474                	.insn	2, 0x7474
    9556:	7676                	.insn	2, 0x7676
    9558:	7876                	.insn	2, 0x7876
    955a:	7878                	.insn	2, 0x7878
    955c:	7a78                	.insn	2, 0x7a78
    955e:	7a7a                	.insn	2, 0x7a7a
    9560:	7c7a                	.insn	2, 0x7c7a
    9562:	7c7c                	.insn	2, 0x7c7c
    9564:	7e7e                	.insn	2, 0x7e7e
    9566:	7e7e                	.insn	2, 0x7e7e
    9568:	3d3d                	jal	93a6 <_close_r+0x6>
    956a:	3d3d                	jal	93a8 <_close_r+0x8>
    956c:	3d3d                	jal	93aa <_close_r+0xa>
    956e:	3d3d                	jal	93ac <_close_r+0xc>
    9570:	3d3d                	jal	93ae <_close_r+0xe>
    9572:	3d3d                	jal	93b0 <_close_r+0x10>
    9574:	3d3d                	jal	93b2 <_close_r+0x12>
    9576:	3d3d                	jal	93b4 <_close_r+0x14>
    9578:	3d3d                	jal	93b6 <_close_r+0x16>
    957a:	3d3d                	jal	93b8 <_close_r+0x18>
    957c:	3d3d                	jal	93ba <_close_r+0x1a>
    957e:	3d3d                	jal	93bc <_close_r+0x1c>
    9580:	3d3d                	jal	93be <_close_r+0x1e>
    9582:	3d3d                	jal	93c0 <_close_r+0x20>
    9584:	3d3d                	jal	93c2 <_close_r+0x22>
    9586:	000a                	c.slli	zero,0x2
    9588:	7068                	.insn	2, 0x7068
    958a:	366d                	jal	9134 <_svfiprintf_r+0x20c>
    958c:	65303537          	lui	a0,0x65303
    9590:	6b76                	.insn	2, 0x6b76
    9592:	696d                	lui	s2,0x1b
    9594:	696e                	.insn	2, 0x696e
    9596:	0000                	unimp
    9598:	2520                	.insn	2, 0x2520
    959a:	6c632073          	csrs	0x6c6,t1
    959e:	206b636f          	jal	t1,bf7a4 <_stack+0x377a4>
    95a2:	6d6d7573          	csrrc	a0,0x6d6,26
    95a6:	7261                	lui	tp,0xffff8
    95a8:	0a79                	add	s4,s4,30
    95aa:	0000                	unimp
    95ac:	30757063          	bgeu	a0,t2,98ac <_lseek+0x390>
    95b0:	093a                	sll	s2,s2,0xe
    95b2:	2009                	jal	95b4 <_lseek+0x98>
    95b4:	6c25                	lui	s8,0x9
    95b6:	4875                	li	a6,29
    95b8:	0a7a                	sll	s4,s4,0x1e
    95ba:	0000                	unimp
    95bc:	31757063          	bgeu	a0,s7,98bc <_lseek+0x3a0>
    95c0:	093a                	sll	s2,s2,0xe
    95c2:	2009                	jal	95c4 <_lseek+0xa8>
    95c4:	6c25                	lui	s8,0x9
    95c6:	4875                	li	a6,29
    95c8:	0a7a                	sll	s4,s4,0x1e
    95ca:	0000                	unimp
    95cc:	7861                	lui	a6,0xffff8
    95ce:	3069                	jal	8e58 <__ssputs_r+0x1c>
    95d0:	093a                	sll	s2,s2,0xe
    95d2:	2009                	jal	95d4 <_lseek+0xb8>
    95d4:	6c25                	lui	s8,0x9
    95d6:	4875                	li	a6,29
    95d8:	0a7a                	sll	s4,s4,0x1e
    95da:	0000                	unimp
    95dc:	7861                	lui	a6,0xffff8
    95de:	3169                	jal	9268 <nan+0xa>
    95e0:	093a                	sll	s2,s2,0xe
    95e2:	2009                	jal	95e4 <_lseek+0xc8>
    95e4:	6c25                	lui	s8,0x9
    95e6:	4875                	li	a6,29
    95e8:	0a7a                	sll	s4,s4,0x1e
    95ea:	0000                	unimp
    95ec:	7861                	lui	a6,0xffff8
    95ee:	3269                	jal	8f78 <_svfiprintf_r+0x50>
    95f0:	093a                	sll	s2,s2,0xe
    95f2:	2009                	jal	95f4 <_lseek+0xd8>
    95f4:	6c25                	lui	s8,0x9
    95f6:	4875                	li	a6,29
    95f8:	0a7a                	sll	s4,s4,0x1e
    95fa:	0000                	unimp
    95fc:	6861                	lui	a6,0x18
    95fe:	3a62                	.insn	2, 0x3a62
    9600:	0909                	add	s2,s2,2 # 1b002 <__fast_load_addr__+0x10af2>
    9602:	2520                	.insn	2, 0x2520
    9604:	756c                	.insn	2, 0x756c
    9606:	7a48                	.insn	2, 0x7a48
    9608:	000a                	c.slli	zero,0x2
    960a:	0000                	unimp
    960c:	636d                	lui	t1,0x1b
    960e:	7468                	.insn	2, 0x7468
    9610:	726d                	lui	tp,0xffffb
    9612:	3a30                	.insn	2, 0x3a30
    9614:	2009                	jal	9616 <_lseek+0xfa>
    9616:	6c25                	lui	s8,0x9
    9618:	4875                	li	a6,29
    961a:	0a7a                	sll	s4,s4,0x1e
    961c:	0000                	unimp
    961e:	0000                	unimp
    9620:	636d                	lui	t1,0x1b
    9622:	7468                	.insn	2, 0x7468
    9624:	726d                	lui	tp,0xffffb
    9626:	3a31                	jal	8f42 <_svfiprintf_r+0x1a>
    9628:	2009                	jal	962a <_lseek+0x10e>
    962a:	6c25                	lui	s8,0x9
    962c:	4875                	li	a6,29
    962e:	0a7a                	sll	s4,s4,0x1e
    9630:	0000                	unimp
    9632:	0000                	unimp
    9634:	7078                	.insn	2, 0x7078
    9636:	3069                	jal	8ec0 <__ssputs_r+0x84>
    9638:	093a                	sll	s2,s2,0xe
    963a:	2009                	jal	963c <_lseek+0x120>
    963c:	6c25                	lui	s8,0x9
    963e:	4875                	li	a6,29
    9640:	0a7a                	sll	s4,s4,0x1e
    9642:	0000                	unimp
    9644:	7078                	.insn	2, 0x7078
    9646:	3169                	jal	92d0 <__swrite+0x36>
    9648:	093a                	sll	s2,s2,0xe
    964a:	2009                	jal	964c <_lseek+0x130>
    964c:	6c25                	lui	s8,0x9
    964e:	4875                	li	a6,29
    9650:	0a7a                	sll	s4,s4,0x1e
    9652:	0000                	unimp
    9654:	6566                	.insn	2, 0x6566
    9656:	636d                	lui	t1,0x1b
    9658:	093a                	sll	s2,s2,0xe
    965a:	2009                	jal	965c <_lseek+0x140>
    965c:	6c25                	lui	s8,0x9
    965e:	4875                	li	a6,29
    9660:	0a7a                	sll	s4,s4,0x1e
    9662:	0000                	unimp
    9664:	2e31                	jal	9980 <_lseek+0x464>
    9666:	3031                	jal	8e72 <__ssputs_r+0x36>
    9668:	302e                	.insn	2, 0x302e
    966a:	0000                	unimp
    966c:	7068                	.insn	2, 0x7068
    966e:	5f6d                	li	t5,-5
    9670:	3a6b6473          	csrrs	s0,0x3a6,22
    9674:	2520                	.insn	2, 0x2520
    9676:	00000a73          	.insn	4, 0x0a73
    967a:	0000                	unimp
    967c:	7325                	lui	t1,0xfffe9
    967e:	0000                	unimp
    9680:	2d0a                	.insn	2, 0x2d0a
    9682:	2d2d                	jal	9cbc <s_wdgs+0xc0>
    9684:	2d2d                	jal	9cbe <s_wdgs+0xc2>
    9686:	2d2d                	jal	9cc0 <s_wdgs+0xc4>
    9688:	2d2d                	jal	9cc2 <s_wdgs+0xc6>
    968a:	2d2d                	jal	9cc4 <s_wdgs+0xc8>
    968c:	2d2d                	jal	9cc6 <s_wdgs+0xca>
    968e:	2d2d                	jal	9cc8 <s_wdgs+0xcc>
    9690:	2d2d                	jal	9cca <s_wdgs+0xce>
    9692:	2d2d                	jal	9ccc <s_wdgs+0xd0>
    9694:	2d2d                	jal	9cce <s_wdgs+0xd2>
    9696:	2d2d                	jal	9cd0 <s_wdgs+0xd4>
    9698:	2d2d                	jal	9cd2 <s_wdgs+0xd6>
    969a:	2d2d                	jal	9cd4 <s_wdgs+0xd8>
    969c:	2d2d                	jal	9cd6 <s_wdgs+0xda>
    969e:	2d2d                	jal	9cd8 <s_wdgs+0xdc>
    96a0:	2d2d                	jal	9cda <s_wdgs+0xde>
    96a2:	2d2d                	jal	9cdc <s_wdgs+0xe0>
    96a4:	2d2d                	jal	9cde <s_wdgs+0xe2>
    96a6:	2d2d                	jal	9ce0 <s_wdgs+0xe4>
    96a8:	2d2d                	jal	9ce2 <s_wdgs+0xe6>
    96aa:	2d2d                	jal	9ce4 <s_wdgs+0xe8>
    96ac:	2d2d                	jal	9ce6 <s_wdgs+0xea>
    96ae:	2d2d                	jal	9ce8 <s_wdgs+0xec>
    96b0:	2d2d                	jal	9cea <s_wdgs+0xee>
    96b2:	2d2d                	jal	9cec <s_wdgs+0xf0>
    96b4:	2d2d                	jal	9cee <s_wdgs+0xf2>
    96b6:	2d2d                	jal	9cf0 <s_wdgs+0xf4>
    96b8:	2d2d                	jal	9cf2 <s_wdgs+0xf6>
    96ba:	2d2d                	jal	9cf4 <s_wdgs+0xf8>
    96bc:	2d2d                	jal	9cf6 <s_wdgs+0xfa>
    96be:	2d2d                	jal	9cf8 <s_wdgs+0xfc>
    96c0:	2d2d                	jal	9cfa <s_wdgs+0xfe>
    96c2:	2d2d                	jal	9cfc <s_wdgs+0x100>
    96c4:	2d2d                	jal	9cfe <s_wdgs+0x102>
    96c6:	0a2d                	add	s4,s4,11
    96c8:	2424                	.insn	2, 0x2424
    96ca:	205c                	.insn	2, 0x205c
    96cc:	2020                	.insn	2, 0x2020
    96ce:	2424                	.insn	2, 0x2424
    96d0:	205c                	.insn	2, 0x205c
    96d2:	2424                	.insn	2, 0x2424
    96d4:	2424                	.insn	2, 0x2424
    96d6:	2424                	.insn	2, 0x2424
    96d8:	5c24                	lw	s1,120(s0)
    96da:	2020                	.insn	2, 0x2020
    96dc:	2424                	.insn	2, 0x2424
    96de:	205c                	.insn	2, 0x205c
    96e0:	2020                	.insn	2, 0x2020
    96e2:	2020                	.insn	2, 0x2020
    96e4:	2420                	.insn	2, 0x2420
    96e6:	5c24                	lw	s1,120(s0)
    96e8:	2420                	.insn	2, 0x2420
    96ea:	5c24                	lw	s1,120(s0)
    96ec:	240a                	.insn	2, 0x240a
    96ee:	2024                	.insn	2, 0x2024
    96f0:	207c                	.insn	2, 0x207c
    96f2:	2420                	.insn	2, 0x2420
    96f4:	2024                	.insn	2, 0x2024
    96f6:	247c                	.insn	2, 0x247c
    96f8:	2024                	.insn	2, 0x2024
    96fa:	5f20                	lw	s0,120(a4)
    96fc:	245f 5c24 2420      	.insn	6, 0x24205c24245f
    9702:	2424                	.insn	2, 0x2424
    9704:	205c                	.insn	2, 0x205c
    9706:	2020                	.insn	2, 0x2020
    9708:	2420                	.insn	2, 0x2420
    970a:	2424                	.insn	2, 0x2424
    970c:	7c20                	.insn	2, 0x7c20
    970e:	5f5c                	lw	a5,60(a4)
    9710:	7c5f 240a 2024      	.insn	6, 0x2024240a7c5f
    9716:	207c                	.insn	2, 0x207c
    9718:	2420                	.insn	2, 0x2420
    971a:	2024                	.insn	2, 0x2024
    971c:	247c                	.insn	2, 0x247c
    971e:	2024                	.insn	2, 0x2024
    9720:	207c                	.insn	2, 0x207c
    9722:	2420                	.insn	2, 0x2420
    9724:	2024                	.insn	2, 0x2024
    9726:	247c                	.insn	2, 0x247c
    9728:	2424                	.insn	2, 0x2424
    972a:	5c24                	lw	s1,120(s0)
    972c:	2020                	.insn	2, 0x2020
    972e:	2424                	.insn	2, 0x2424
    9730:	2424                	.insn	2, 0x2424
    9732:	7c20                	.insn	2, 0x7c20
    9734:	2424                	.insn	2, 0x2424
    9736:	205c                	.insn	2, 0x205c
    9738:	2420                	.insn	2, 0x2420
    973a:	2424                	.insn	2, 0x2424
    973c:	2424                	.insn	2, 0x2424
    973e:	2424                	.insn	2, 0x2424
    9740:	205c                	.insn	2, 0x205c
    9742:	2420                	.insn	2, 0x2420
    9744:	2424                	.insn	2, 0x2424
    9746:	2424                	.insn	2, 0x2424
    9748:	5c24                	lw	s1,120(s0)
    974a:	2020                	.insn	2, 0x2020
    974c:	2420                	.insn	2, 0x2420
    974e:	2424                	.insn	2, 0x2424
    9750:	2424                	.insn	2, 0x2424
    9752:	5c24                	lw	s1,120(s0)
    9754:	240a                	.insn	2, 0x240a
    9756:	2424                	.insn	2, 0x2424
    9758:	2424                	.insn	2, 0x2424
    975a:	2424                	.insn	2, 0x2424
    975c:	2024                	.insn	2, 0x2024
    975e:	247c                	.insn	2, 0x247c
    9760:	2424                	.insn	2, 0x2424
    9762:	2424                	.insn	2, 0x2424
    9764:	2424                	.insn	2, 0x2424
    9766:	2020                	.insn	2, 0x2020
    9768:	247c                	.insn	2, 0x247c
    976a:	5c24                	lw	s1,120(s0)
    976c:	2424                	.insn	2, 0x2424
    976e:	245c                	.insn	2, 0x245c
    9770:	2024                	.insn	2, 0x2024
    9772:	2424                	.insn	2, 0x2424
    9774:	7c20                	.insn	2, 0x7c20
    9776:	2424                	.insn	2, 0x2424
    9778:	7c20                	.insn	2, 0x7c20
    977a:	2424                	.insn	2, 0x2424
    977c:	2020                	.insn	2, 0x2020
    977e:	5f5f 5f5f 7c5f      	.insn	6, 0x7c5f5f5f5f5f
    9784:	2424                	.insn	2, 0x2424
    9786:	2020                	.insn	2, 0x2020
    9788:	5f5f 2424 205c      	.insn	6, 0x205c24245f5f
    978e:	2424                	.insn	2, 0x2424
    9790:	2020                	.insn	2, 0x2020
    9792:	5f5f 2424 0a5c      	.insn	6, 0x0a5c24245f5f
    9798:	2424                	.insn	2, 0x2424
    979a:	2020                	.insn	2, 0x2020
    979c:	5f5f 2424 7c20      	.insn	6, 0x7c2024245f5f
    97a2:	2424                	.insn	2, 0x2424
    97a4:	2020                	.insn	2, 0x2020
    97a6:	5f5f 5f5f 202f      	.insn	6, 0x202f5f5f5f5f
    97ac:	2424                	.insn	2, 0x2424
    97ae:	5c20                	lw	s0,120(s0)
    97b0:	2424                	.insn	2, 0x2424
    97b2:	2024                	.insn	2, 0x2024
    97b4:	2420                	.insn	2, 0x2420
    97b6:	2024                	.insn	2, 0x2024
    97b8:	247c                	.insn	2, 0x247c
    97ba:	2024                	.insn	2, 0x2024
    97bc:	247c                	.insn	2, 0x247c
    97be:	2024                	.insn	2, 0x2024
    97c0:	2020202f          	amoxor.w	zero,sp,(zero)
    97c4:	2020                	.insn	2, 0x2020
    97c6:	2420                	.insn	2, 0x2420
    97c8:	2024                	.insn	2, 0x2024
    97ca:	207c                	.insn	2, 0x207c
    97cc:	5c20                	lw	s0,120(s0)
    97ce:	5f5f 247c 2024      	.insn	6, 0x2024247c5f5f
    97d4:	2420202f          	amoxor.w.aq	zero,sp,(zero)
    97d8:	2024                	.insn	2, 0x2024
    97da:	0a7c                	add	a5,sp,284
    97dc:	2424                	.insn	2, 0x2424
    97de:	7c20                	.insn	2, 0x7c20
    97e0:	2020                	.insn	2, 0x2020
    97e2:	2424                	.insn	2, 0x2424
    97e4:	7c20                	.insn	2, 0x7c20
    97e6:	2424                	.insn	2, 0x2424
    97e8:	7c20                	.insn	2, 0x7c20
    97ea:	2020                	.insn	2, 0x2020
    97ec:	2020                	.insn	2, 0x2020
    97ee:	2020                	.insn	2, 0x2020
    97f0:	2424                	.insn	2, 0x2424
    97f2:	7c20                	.insn	2, 0x7c20
    97f4:	245c                	.insn	2, 0x245c
    97f6:	2020                	.insn	2, 0x2020
    97f8:	2024242f          	amoxor.w	s0,sp,(s0)
    97fc:	247c                	.insn	2, 0x247c
    97fe:	2024                	.insn	2, 0x2024
    9800:	247c                	.insn	2, 0x247c
    9802:	2024                	.insn	2, 0x2024
    9804:	207c                	.insn	2, 0x207c
    9806:	2020                	.insn	2, 0x2020
    9808:	2020                	.insn	2, 0x2020
    980a:	2420                	.insn	2, 0x2420
    980c:	2024                	.insn	2, 0x2024
    980e:	207c                	.insn	2, 0x207c
    9810:	2020                	.insn	2, 0x2020
    9812:	2020                	.insn	2, 0x2020
    9814:	2420                	.insn	2, 0x2420
    9816:	2024                	.insn	2, 0x2024
    9818:	207c                	.insn	2, 0x207c
    981a:	2420                	.insn	2, 0x2420
    981c:	2024                	.insn	2, 0x2024
    981e:	0a7c                	add	a5,sp,284
    9820:	2424                	.insn	2, 0x2424
    9822:	7c20                	.insn	2, 0x7c20
    9824:	2020                	.insn	2, 0x2020
    9826:	2424                	.insn	2, 0x2424
    9828:	7c20                	.insn	2, 0x7c20
    982a:	2424                	.insn	2, 0x2424
    982c:	7c20                	.insn	2, 0x7c20
    982e:	2020                	.insn	2, 0x2020
    9830:	2020                	.insn	2, 0x2020
    9832:	2020                	.insn	2, 0x2020
    9834:	2424                	.insn	2, 0x2424
    9836:	7c20                	.insn	2, 0x7c20
    9838:	5c20                	lw	s0,120(s0)
    983a:	2f5f 2420 2024      	.insn	6, 0x202424202f5f
    9840:	247c                	.insn	2, 0x247c
    9842:	2024                	.insn	2, 0x2024
    9844:	5c7c                	lw	a5,124(s0)
    9846:	2424                	.insn	2, 0x2424
    9848:	2424                	.insn	2, 0x2424
    984a:	2424                	.insn	2, 0x2424
    984c:	5c24                	lw	s1,120(s0)
    984e:	2420                	.insn	2, 0x2420
    9850:	2024                	.insn	2, 0x2024
    9852:	207c                	.insn	2, 0x207c
    9854:	2020                	.insn	2, 0x2020
    9856:	2020                	.insn	2, 0x2020
    9858:	5c20                	lw	s0,120(s0)
    985a:	2424                	.insn	2, 0x2424
    985c:	2424                	.insn	2, 0x2424
    985e:	2424                	.insn	2, 0x2424
    9860:	2020                	.insn	2, 0x2020
    9862:	0a7c                	add	a5,sp,284
    9864:	5f5c                	lw	a5,60(a4)
    9866:	7c5f 2020 5f5c      	.insn	6, 0x5f5c20207c5f
    986c:	7c5f 5f5c 7c5f      	.insn	6, 0x7c5f5f5c7c5f
    9872:	2020                	.insn	2, 0x2020
    9874:	2020                	.insn	2, 0x2020
    9876:	2020                	.insn	2, 0x2020
    9878:	5f5c                	lw	a5,60(a4)
    987a:	7c5f 2020 2020      	.insn	6, 0x202020207c5f
    9880:	5c20                	lw	s0,120(s0)
    9882:	5f5f 5c7c 5f5f      	.insn	6, 0x5f5f5c7c5f5f
    9888:	207c                	.insn	2, 0x207c
    988a:	5f5c                	lw	a5,60(a4)
    988c:	5f5f 5f5f 5f5f      	.insn	6, 0x5f5f5f5f5f5f
    9892:	5c7c                	lw	a5,124(s0)
    9894:	5f5f 207c 2020      	.insn	6, 0x2020207c5f5f
    989a:	2020                	.insn	2, 0x2020
    989c:	2020                	.insn	2, 0x2020
    989e:	5f5c                	lw	a5,60(a4)
    98a0:	5f5f 5f5f 2f5f      	.insn	6, 0x2f5f5f5f5f5f
    98a6:	2d0a                	.insn	2, 0x2d0a
    98a8:	2d2d                	jal	9ee2 <s_wdgs+0x2e6>
    98aa:	2d2d                	jal	9ee4 <s_wdgs+0x2e8>
    98ac:	2d2d                	jal	9ee6 <s_wdgs+0x2ea>
    98ae:	2d2d                	jal	9ee8 <s_wdgs+0x2ec>
    98b0:	2d2d                	jal	9eea <s_wdgs+0x2ee>
    98b2:	2d2d                	jal	9eec <s_wdgs+0x2f0>
    98b4:	2d2d                	jal	9eee <s_wdgs+0x2f2>
    98b6:	2d2d                	jal	9ef0 <s_wdgs+0x2f4>
    98b8:	2d2d                	jal	9ef2 <s_wdgs+0x2f6>
    98ba:	2d2d                	jal	9ef4 <s_wdgs+0x2f8>
    98bc:	2d2d                	jal	9ef6 <s_wdgs+0x2fa>
    98be:	2d2d                	jal	9ef8 <s_wdgs+0x2fc>
    98c0:	2d2d                	jal	9efa <s_wdgs+0x2fe>
    98c2:	2d2d                	jal	9efc <s_wdgs+0x300>
    98c4:	2d2d                	jal	9efe <s_wdgs+0x302>
    98c6:	2d2d                	jal	9f00 <s_wdgs+0x304>
    98c8:	2d2d                	jal	9f02 <s_wdgs+0x306>
    98ca:	2d2d                	jal	9f04 <s_wdgs+0x308>
    98cc:	2d2d                	jal	9f06 <s_wdgs+0x30a>
    98ce:	2d2d                	jal	9f08 <s_wdgs+0x30c>
    98d0:	2d2d                	jal	9f0a <s_wdgs+0x30e>
    98d2:	2d2d                	jal	9f0c <s_wdgs+0x310>
    98d4:	2d2d                	jal	9f0e <s_wdgs+0x312>
    98d6:	2d2d                	jal	9f10 <s_wdgs+0x314>
    98d8:	2d2d                	jal	9f12 <s_wdgs+0x316>
    98da:	2d2d                	jal	9f14 <s_wdgs+0x318>
    98dc:	2d2d                	jal	9f16 <s_wdgs+0x31a>
    98de:	2d2d                	jal	9f18 <s_wdgs+0x31c>
    98e0:	2d2d                	jal	9f1a <s_wdgs+0x31e>
    98e2:	2d2d                	jal	9f1c <s_wdgs+0x320>
    98e4:	2d2d                	jal	9f1e <s_wdgs+0x322>
    98e6:	2d2d                	jal	9f20 <s_wdgs+0x324>
    98e8:	2d2d                	jal	9f22 <s_wdgs+0x326>
    98ea:	2d2d                	jal	9f24 <s_wdgs+0x328>
    98ec:	0a2d                	add	s4,s4,11
    98ee:	0000                	unimp
    98f0:	204b4c43          	.insn	4, 0x204b4c43
    98f4:	7369                	lui	t1,0xffffa
    98f6:	6c20                	.insn	2, 0x6c20
    98f8:	202c776f          	jal	a4,d0afa <_stack+0x48afa>
    98fc:	6c70                	.insn	2, 0x6c70
    98fe:	6165                	add	sp,sp,112
    9900:	70206573          	csrrs	a0,0x702,0
    9904:	7265776f          	jal	a4,6102a <__fast_load_addr__+0x56b1a>
    9908:	6320                	.insn	2, 0x6320
    990a:	6379                	lui	t1,0x1e
    990c:	656c                	.insn	2, 0x656c
    990e:	7420                	.insn	2, 0x7420
    9910:	6568                	.insn	2, 0x6568
    9912:	6220                	.insn	2, 0x6220
    9914:	6472616f          	jal	sp,3075a <__fast_load_addr__+0x2624a>
    9918:	000a                	c.slli	zero,0x2
    991a:	0000                	unimp
    991c:	20414453          	.insn	4, 0x20414453
    9920:	7369                	lui	t1,0xffffa
    9922:	6c20                	.insn	2, 0x6c20
    9924:	202c776f          	jal	a4,d0b26 <_stack+0x48b26>
    9928:	7274                	.insn	2, 0x7274
    992a:	2079                	jal	99b8 <_lseek+0x49c>
    992c:	6f74                	.insn	2, 0x6f74
    992e:	6920                	.insn	2, 0x6920
    9930:	65757373          	csrrc	t1,hviprio2h,10
    9934:	4920                	lw	s0,80(a0)
    9936:	4332                	lw	t1,12(sp)
    9938:	6220                	.insn	2, 0x6220
    993a:	7375                	lui	t1,0xffffd
    993c:	6320                	.insn	2, 0x6320
    993e:	656c                	.insn	2, 0x656c
    9940:	7261                	lui	tp,0xffff8
    9942:	000a                	c.slli	zero,0x2
    9944:	3249                	jal	92c6 <__swrite+0x2c>
    9946:	75622043          	.insn	4, 0x75622043
    994a:	73692073          	csrs	mhpmevent22h,s2
    994e:	7220                	.insn	2, 0x7220
    9950:	6165                	add	sp,sp,112
    9952:	7964                	.insn	2, 0x7964
    9954:	000a                	c.slli	zero,0x2
    9956:	0000                	unimp
    9958:	3249                	jal	92da <__swrite+0x40>
    995a:	75622043          	.insn	4, 0x75622043
    995e:	73692073          	csrs	mhpmevent22h,s2
    9962:	6320                	.insn	2, 0x6320
    9964:	656c                	.insn	2, 0x656c
    9966:	7261                	lui	tp,0xffff8
    9968:	6465                	lui	s0,0x19
    996a:	000a                	c.slli	zero,0x2
    996c:	6166                	.insn	2, 0x6166
    996e:	6c69                	lui	s8,0x1a
    9970:	6465                	lui	s0,0x19
    9972:	7420                	.insn	2, 0x7420
    9974:	6e69206f          	j	9c05a <_stack+0x1405a>
    9978:	7469                	lui	s0,0xffffa
    997a:	6169                	add	sp,sp,208
    997c:	696c                	.insn	2, 0x696c
    997e:	657a                	.insn	2, 0x657a
    9980:	6920                	.insn	2, 0x6920
    9982:	6332                	.insn	2, 0x6332
    9984:	3020                	.insn	2, 0x3020
    9986:	2578                	.insn	2, 0x2578
    9988:	786c                	.insn	2, 0x786c
    998a:	000a                	c.slli	zero,0x2
    998c:	6c28                	.insn	2, 0x6c28
    998e:	6e65                	lui	t3,0x19
    9990:	20687467          	.insn	4, 0x20687467
    9994:	2026                	.insn	2, 0x2026
    9996:	6c28                	.insn	2, 0x6c28
    9998:	6e65                	lui	t3,0x19
    999a:	20687467          	.insn	4, 0x20687467
    999e:	202d                	jal	99c8 <_lseek+0x4ac>
    99a0:	5531                	li	a0,-20
    99a2:	2929                	jal	9dbc <s_wdgs+0x1c0>
    99a4:	3d20                	.insn	2, 0x3d20
    99a6:	203d                	jal	99d4 <_lseek+0x4b8>
    99a8:	5530                	lw	a2,104(a0)
    99aa:	0000                	unimp
    99ac:	3a46                	.insn	2, 0x3a46
    99ae:	4d50482f          	.insn	4, 0x4d50482f
    99b2:	4d5f 5543 732f      	.insn	6, 0x732f55434d5f
    99b8:	6b64                	.insn	2, 0x6b64
    99ba:	655f 766e 6d2d      	.insn	6, 0x6d2d766e655f
    99c0:	6961                	lui	s2,0x18
    99c2:	2f6e                	.insn	2, 0x2f6e
    99c4:	7068                	.insn	2, 0x7068
    99c6:	5f6d                	li	t5,-5
    99c8:	2f6b6473          	csrrs	s0,0x2f6,22
    99cc:	6f62                	.insn	2, 0x6f62
    99ce:	7261                	lui	tp,0xffff8
    99d0:	7364                	.insn	2, 0x7364
    99d2:	6d70682f          	.insn	4, 0x6d70682f
    99d6:	3736                	.insn	2, 0x3736
    99d8:	3035                	jal	9204 <_raise_r+0x3e>
    99da:	7665                	lui	a2,0xffff9
    99dc:	6e696d6b          	.insn	4, 0x6e696d6b
    99e0:	2f69                	jal	a17a <p05.0+0x2>
    99e2:	6f62                	.insn	2, 0x6f62
    99e4:	7261                	lui	tp,0xffff8
    99e6:	2e64                	.insn	2, 0x2e64
    99e8:	00000063          	beqz	zero,99e8 <_lseek+0x4cc>
    99ec:	7328                	.insn	2, 0x7328
    99ee:	6174                	.insn	2, 0x6174
    99f0:	7472                	.insn	2, 0x7472
    99f2:	615f 6464 2072      	.insn	6, 0x20726464615f
    99f8:	2026                	.insn	2, 0x2026
    99fa:	6c28                	.insn	2, 0x6c28
    99fc:	6e65                	lui	t3,0x19
    99fe:	20687467          	.insn	4, 0x20687467
    9a02:	202d                	jal	9a2c <_lseek+0x510>
    9a04:	5531                	li	a0,-20
    9a06:	2929                	jal	9e20 <s_wdgs+0x224>
    9a08:	3d20                	.insn	2, 0x3d20
    9a0a:	203d                	jal	9a38 <_lseek+0x51c>
    9a0c:	5530                	lw	a2,104(a0)
    9a0e:	0000                	unimp
    9a10:	6146                	.insn	2, 0x6146
    9a12:	6c69                	lui	s8,0x1a
    9a14:	6465                	lui	s0,0x19
    9a16:	7420                	.insn	2, 0x7420
    9a18:	6573206f          	j	3c86e <__fast_load_addr__+0x3235e>
    9a1c:	2074                	.insn	2, 0x2074
    9a1e:	6c70                	.insn	2, 0x6c70
    9a20:	306c                	.insn	2, 0x306c
    9a22:	635f 6b6c 2030      	.insn	6, 0x20306b6c635f
    9a28:	6f74                	.insn	2, 0x6f74
    9a2a:	2520                	.insn	2, 0x2520
    9a2c:	646c                	.insn	2, 0x646c
    9a2e:	7a48                	.insn	2, 0x7a48
    9a30:	000a                	c.slli	zero,0x2
	...
    9a3a:	0000                	unimp
    9a3c:	e360                	.insn	2, 0xe360
    9a3e:	4176                	lw	sp,92(sp)
    9a40:	0000                	unimp
    9a42:	0000                	unimp
    9a44:	0000                	unimp
    9a46:	4170                	lw	a2,68(a0)
    9a48:	0000                	unimp
    9a4a:	0000                	unimp
    9a4c:	0000                	unimp
    9a4e:	3fe0                	.insn	2, 0x3fe0
    9a50:	15c4                	add	s1,sp,740
    9a52:	0000                	unimp
    9a54:	1678                	add	a4,sp,812
    9a56:	0000                	unimp
    9a58:	15ce                	sll	a1,a1,0x33
    9a5a:	0000                	unimp
    9a5c:	1678                	add	a4,sp,812
    9a5e:	0000                	unimp
    9a60:	15d2                	sll	a1,a1,0x34
    9a62:	0000                	unimp
    9a64:	1678                	add	a4,sp,812
    9a66:	0000                	unimp
    9a68:	15ce                	sll	a1,a1,0x33
    9a6a:	0000                	unimp
    9a6c:	15c4                	add	s1,sp,740
    9a6e:	0000                	unimp
    9a70:	15c4                	add	s1,sp,740
    9a72:	0000                	unimp
    9a74:	15d2                	sll	a1,a1,0x34
    9a76:	0000                	unimp
    9a78:	15ce                	sll	a1,a1,0x33
    9a7a:	0000                	unimp
    9a7c:	15aa                	sll	a1,a1,0x2a
    9a7e:	0000                	unimp
    9a80:	15aa                	sll	a1,a1,0x2a
    9a82:	0000                	unimp
    9a84:	15aa                	sll	a1,a1,0x2a
    9a86:	0000                	unimp
    9a88:	15d2                	sll	a1,a1,0x34
	...

00009a8c <__clz_tab>:
    9a8c:	0100 0202 0303 0303 0404 0404 0404 0404     ................
    9a9c:	0505 0505 0505 0505 0505 0505 0505 0505     ................
    9aac:	0606 0606 0606 0606 0606 0606 0606 0606     ................
    9abc:	0606 0606 0606 0606 0606 0606 0606 0606     ................
    9acc:	0707 0707 0707 0707 0707 0707 0707 0707     ................
    9adc:	0707 0707 0707 0707 0707 0707 0707 0707     ................
    9aec:	0707 0707 0707 0707 0707 0707 0707 0707     ................
    9afc:	0707 0707 0707 0707 0707 0707 0707 0707     ................
    9b0c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b1c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b2c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b3c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b4c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b5c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b6c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b7c:	0808 0808 0808 0808 0808 0808 0808 0808     ................
    9b8c:	2f68 0000 2f68 0000 2f68 0000 2f68 0000     h/..h/..h/..h/..
    9b9c:	2f68 0000 2f68 0000 2f68 0000 2f68 0000     h/..h/..h/..h/..
    9bac:	2f68 0000 2f68 0000 2f68 0000 2f68 0000     h/..h/..h/..h/..
    9bbc:	2f68 0000 2f68 0000 2f68 0000 2f68 0000     h/..h/..h/..h/..

00009bcc <__func__.0>:
    9bcc:	6f62 7261 5f64 6e69 7469 705f 706d 0000     board_init_pmp..

00009bdc <s_adc_clk_mux_node>:
    9bdc:	0007 0000 0030 0000 0031 0000 0032 0000     ....0...1...2...

00009bec <s_i2s_clk_mux_node>:
    9bec:	0007 0000 0033 0000 0034 0000 0035 0000     ....3...4...5...

00009bfc <s_wdgs>:
    9bfc:	0000 f009 4000 f009 8000 f009 c000 f009     .....@..........
    9c0c:	364c 0000 3654 0000 365e 0000 3668 0000     L6..T6..^6..h6..
    9c1c:	3676 0000 3682 0000 368a 0000 3692 0000     v6...6...6...6..
    9c2c:	369a 0000 36a2 0000 36aa 0000 36b2 0000     .6...6...6...6..
    9c3c:	3670 0000 36ee 0000 36fa 0000 3708 0000     p6...6...6...7..
    9c4c:	372a 0000 374c 0000 376e 0000 3790 0000     *7..L7..n7...7..
    9c5c:	379e 0000 3d8a 0000 3d5e 0000 3d68 0000     .7...=..^=..h=..
    9c6c:	3d72 0000 3d7c 0000 4002 0000 400a 0000     r=..|=...@...@..
    9c7c:	4012 0000 401a 0000 4022 0000 402a 0000     .@...@.."@..*@..
    9c8c:	4032 0000 403a 0000 4042 0000 404a 0000     2@..:@..B@..J@..
    9c9c:	4052 0000 405a 0000 4062 0000 406a 0000     R@..Z@..b@..j@..
    9cac:	4072 0000 407a 0000 4174 0000 417c 0000     r@..z@..tA..|A..
    9cbc:	4184 0000 418c 0000 4194 0000 419c 0000     .A...A...A...A..
    9ccc:	41a4 0000 41ac 0000 41b4 0000 41bc 0000     .A...A...A...A..
    9cdc:	41c4 0000 41cc 0000 41d4 0000 41dc 0000     .A...A...A...A..
    9cec:	41e4 0000 41ec 0000 202c 7566 636e 6974     .A...A.., functi
    9cfc:	6e6f 203a 0000 0000 7361 6573 7472 6f69     on: ....assertio
    9d0c:	206e 2522 2273 6620 6961 656c 3a64 6620     n "%s" failed: f
    9d1c:	6c69 2065 2522 2273 202c 696c 656e 2520     ile "%s", line %
    9d2c:	2564 2573 0a73 0000 4e49 0046 6e69 0066     d%s%s...INF.inf.
    9d3c:	414e 004e 616e 006e 0030 0000 3130 3332     NAN.nan.0...0123
    9d4c:	3534 3736 3938 4241 4443 4645 0000 0000     456789ABCDEF....
    9d5c:	3130 3332 3534 3736 3938 6261 6463 6665     0123456789abcdef
    9d6c:	0000 0000 2d23 2b30 0020 0000 6c68 004c     ....#-0+ ...hlL.
    9d7c:	6665 4567 4746 0000 2565 646c 0000 0000     efgEFG..e%ld....
    9d8c:	666e 0000 6e69 7469 0079 0000 6e61 0000     nf..inity...an..
    9d9c:	6e49 6966 696e 7974 0000 0000 614e 004e     Infinity....NaN.
    9dac:	4552 4e45 2054 616d 6c6c 636f 7320 6375     REENT malloc suc
    9dbc:	6563 6465 6465 0000 682f 6d6f 2f65 7562     ceeded../home/bu
    9dcc:	6c69 6564 2f72 6572 6f70 2f73 6972 6373     ilder/repos/risc
    9ddc:	2d76 6e67 2d75 6f74 6c6f 6863 6961 2f6e     v-gnu-toolchain/
    9dec:	656e 6c77 6269 6e2f 7765 696c 2f62 696c     newlib/newlib/li
    9dfc:	6362 732f 6474 696c 2f62 7464 616f 632e     bc/stdlib/dtoa.c
    9e0c:	0000 0000 6142 6c6c 636f 7320 6375 6563     ....Balloc succe
    9e1c:	6465 6465 0000 0000 682f 6d6f 2f65 7562     eded..../home/bu
    9e2c:	6c69 6564 2f72 6572 6f70 2f73 6972 6373     ilder/repos/risc
    9e3c:	2d76 6e67 2d75 6f74 6c6f 6863 6961 2f6e     v-gnu-toolchain/
    9e4c:	656e 6c77 6269 6e2f 7765 696c 2f62 696c     newlib/newlib/li
    9e5c:	6362 732f 6474 696c 2f62 6467 6f74 2d61     bc/stdlib/gdtoa-
    9e6c:	6567 6874 7865 632e 0000 0000 002e 0000     gethex.c........
    9e7c:	0043 0000 4f50 4953 0058 0000 682f 6d6f     C...POSIX.../hom
    9e8c:	2f65 7562 6c69 6564 2f72 6572 6f70 2f73     e/builder/repos/
    9e9c:	6972 6373 2d76 6e67 2d75 6f74 6c6f 6863     riscv-gnu-toolch
    9eac:	6961 2f6e 656e 6c77 6269 6e2f 7765 696c     ain/newlib/newli
    9ebc:	2f62 696c 6362 732f 6474 696c 2f62 706d     b/libc/stdlib/mp
    9ecc:	6572 2e63 0063 0000 4db6 0000 4dcc 0000     rec.c....M...M..
    9edc:	4d90 0000 4d90 0000 4d90 0000 4d90 0000     .M...M...M...M..
    9eec:	4dcc 0000 4d90 0000 4d90 0000 4d90 0000     .M...M...M...M..
    9efc:	4d90 0000 4f0a 0000 4e08 0000 4eb2 0000     .M...O...N...N..
    9f0c:	4d90 0000 4d90 0000 4f3a 0000 4d90 0000     .M...M..:O...M..
    9f1c:	4e08 0000 4d90 0000 4d90 0000 4eba 0000     .N...M...M...N..
    9f2c:	5480 0000 533e 0000 533e 0000 533e 0000     .T..>S..>S..>S..
    9f3c:	54de 0000 54b6 0000 533e 0000 533e 0000     .T...T..>S..>S..
    9f4c:	548a 0000 533e 0000 533e 0000 533e 0000     .T..>S..>S..>S..
    9f5c:	533e 0000 5446 0000 5436 0000 533e 0000     >S..FT..6T..>S..
    9f6c:	5436 0000 54ca 0000 533e 0000 53dc 0000     6T...T..>S...S..
    9f7c:	541c 0000 541c 0000 541c 0000 541c 0000     .T...T...T...T..
    9f8c:	541c 0000 541c 0000 541c 0000 541c 0000     .T...T...T...T..
    9f9c:	541c 0000 5912 0000 58fe 0000 5928 0000     .T...Y...X..(Y..
    9fac:	592e 0000 5912 0000                         .Y...Y..

00009fb4 <fpinan.0>:
    9fb4:	0034 0000 fbce ffff 03cb 0000 0001 0000     4...............
    9fc4:	0000 0000                                   ....

00009fc8 <fpi.1>:
    9fc8:	0035 0000 fbce ffff 03cb 0000 0001 0000     5...............
	...

00009fe0 <tinytens>:
    9fe0:	89bc 97d8 d2b2 3c9c a733 d5a8 f623 3949     .......<3...#.I9
    9ff0:	a73d 44f4 0ffd 32a5 979d cf8c ba08 255b     =..D...2......[%
    a000:	6f43 64ac 0628 1168                         Co.d(.h.

0000a008 <_ctype_>:
    a008:	2000 2020 2020 2020 2020 2828 2828 2028     .         ((((( 
    a018:	2020 2020 2020 2020 2020 2020 2020 2020                     
    a028:	8820 1010 1010 1010 1010 1010 1010 1010      ...............
    a038:	0410 0404 0404 0404 0404 1004 1010 1010     ................
    a048:	1010 4141 4141 4141 0101 0101 0101 0101     ..AAAAAA........
    a058:	0101 0101 0101 0101 0101 0101 1010 1010     ................
    a068:	1010 4242 4242 4242 0202 0202 0202 0202     ..BBBBBB........
    a078:	0202 0202 0202 0202 0202 0202 1010 1010     ................
    a088:	0020 0000 0000 0000 0000 0000 0000 0000      ...............
	...

0000a10c <__sf_fake_stderr>:
	...

0000a12c <__sf_fake_stdout>:
	...

0000a14c <__sf_fake_stdin>:
	...

0000a16c <_C_numeric_locale>:
    a16c:	9e78 0000 9d00 0000 01d0 0115               x...........

0000a178 <p05.0>:
    a178:	0005 0000 0019 0000 007d 0000 0000 0000     ........}.......

0000a188 <__mprec_bigtens>:
    a188:	8000 37e0 c379 4341 6e17 b505 b8b5 4693     ...7y.AC.n.....F
    a198:	f9f5 e93f 4f03 4d38 1d32 f930 7748 5a82     ..?..O8M2.0.Hw.Z
    a1a8:	bf3c 7f73 4fdd 7515                         <.s..O.u

0000a1b0 <__mprec_tens>:
    a1b0:	0000 0000 0000 3ff0 0000 0000 0000 4024     .......?......$@
    a1c0:	0000 0000 0000 4059 0000 0000 4000 408f     ......Y@.....@.@
    a1d0:	0000 0000 8800 40c3 0000 0000 6a00 40f8     .......@.....j.@
    a1e0:	0000 0000 8480 412e 0000 0000 12d0 4163     .......A......cA
    a1f0:	0000 0000 d784 4197 0000 0000 cd65 41cd     .......A....e..A
    a200:	0000 2000 a05f 4202 0000 e800 4876 4237     ... _..B....vH7B
    a210:	0000 a200 1a94 426d 0000 e540 309c 42a2     ......mB..@..0.B
    a220:	0000 1e90 bcc4 42d6 0000 2634 6bf5 430c     .......B..4&.k.C
    a230:	8000 37e0 c379 4341 a000 85d8 3457 4376     ...7y.AC....W4vC
    a240:	c800 674e c16d 43ab 3d00 6091 58e4 43e1     ..Ngm..C.=.`.X.C
    a250:	8c40 78b5 af1d 4415 ef50 d6e2 1ae4 444b     @..x...DP.....KD
    a260:	d592 064d f0cf 4480 4af6 c7e1 2d02 44b5     ..M....D.J...-.D
    a270:	9db4 79d9 7843 44ea                         ...yCx.D

0000a278 <_global_impure_ptr>:
    a278:	0000 0115 0000 0000 ffff ffff ffff 7fef     ................
    a288:	0000 0000 0000 3fe0 0000 0000 0000 3ff0     .......?.......?
    a298:	0000 0000 0000 4000 0000 ffc0 ffff 41df     .......@.......A
    a2a8:	3595 94a0 ffff 3fdf e535 35af 0000 3fe0     .5.....?5..5...?
    a2b8:	3595 94a0 ffff 3fcf 0000 0000 0000 3950     .5.....?......P9
    a2c8:	0000 0000 0000 3ff8 4361 636f 87a7 3fd2     .......?aCoc...?
    a2d8:	c8b3 8b60 8a28 3fc6 79fb 509f 4413 3fd3     ..`.(..?.y.P.D.?
    a2e8:	0000 0000 0000 4024 0000 0000 0000 401c     ......$@.......@
    a2f8:	0000 0000 0000 4014 0000 0000 0000 7ff8     .......@........
    a308:	0000 7fc0 0000 0000                         ........
