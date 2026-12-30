.file "crt0.S"
.arm
@ stays asm: startup and interrupt dispatcher (processor modes, stacks, return from interrupt)
@ Reset entry (the header branches here): set the IRQ and system stacks,
@ install IrqHandler in the BIOS IRQ vector, call the game's main loop
@ (AgbMain, Thumb) and restart if it ever returns.
Crt0Start:
    mov	r0, #0x12                @ IRQ mode
    msr	cpsr_fc, r0
    ldr	sp, .L_sp_irq
    mov	r0, #0x1F                @ system mode
    msr	cpsr_fc, r0
    ldr	sp, .L_sp_sys
    ldr	r1, .L_irq_vector
    add	r0, pc, #24              @ IrqHandler
    str	r0, [r1]
    ldr	r1, .L_main
    mov	lr, pc
    bx	r1
    b	Crt0Start
.L_sp_sys:
    .word STACK_SYS_TOP
.L_sp_irq:
    .word STACK_IRQ_TOP

@ IRQ dispatcher: find the first raised interrupt in priority order
@ (Serial, HBlank, VBlank, VCount, timers, DMA, keypad, cartridge: the bit
@ tests below), acknowledge it, and call
@ its handler from the table at 0x03000000 (one word per test, in order)
@ in system mode with IRQs re-enabled.
IrqHandler:
    mov	r3, #0x04000000
    add	r3, r3, #0x200           @ REG_IE
    ldr	r2, [r3]
    mov	r1, r2, lsl #16
    mov	r1, r1, lsr #16
    mrs	r0, spsr
    stmfd	sp!, {r0, r1, r3, lr}
    and	r1, r2, r2, lsr #16      @ IE & IF
    mov	r2, #0
    ands	r0, r1, #0x80
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x02
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x01
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x04
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x08
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x10
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x20
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x40
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x100
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x200
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x400
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x800
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x1000
    bne	.L_found
    add	r2, r2, #4
    ands	r0, r1, #0x2000
.L_hang:
    bne	.L_hang
.L_found:
    strh	r0, [r3, #2]             @ acknowledge in REG_IF
    mov	r1, #0x2680
    strh	r1, [r3]                 @ REG_IE while the handler runs
    mrs	r3, cpsr
    bic	r3, r3, #0xDF
    orr	r3, r3, #0x1F            @ system mode, IRQs on
    msr	cpsr_fc, r3
    ldr	r1, .L_irq_table
    add	r1, r1, r2
    ldr	r0, [r1]
    stmfd	sp!, {lr}
    add	lr, pc, #0
    bx	r0
    ldmfd	sp!, {lr}
    mrs	r3, cpsr
    bic	r3, r3, #0xDF
    orr	r3, r3, #0x92            @ back to IRQ mode, IRQs off
    msr	cpsr_fc, r3
    ldmfd	sp!, {r0, r1, r3, lr}
    strh	r1, [r3]                 @ restore REG_IE
    msr	spsr_fc, r0
    bx	lr
    nop
IrqHandlerEnd:
    nop
.L_irq_vector:
    .word INTR_VECTOR
.L_main:
    .word AgbMain+1
.L_irq_table:
    .word IrqHandlerTable
