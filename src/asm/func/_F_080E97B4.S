.file "_F_080E97B4.S"
.thumb
F_080E97B4:
    push	{r4, r5, r6, lr}
    ldr	r6, =TimedDuelScreen
    ldrh	r1, [r6, #26]
    lsl	r0, r1, #21
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
.L_loop:
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r0, #2
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    b	.L_return
.L_skip_3:
    bl	F_080EA41C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_return
.L_skip_6:
    ldr	r5, =lesson_topic_values
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r4, [r6, #23]
    lsl	r2, r4, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r4, r4, #24
    lsr	r4, r4, #28
    movs	r1, #15
    ldrb	r2, [r6, #24]
    and	r1, r2
    lsl	r1, r1, #4
    orr	r1, r4
    bl	F_080E971C
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, r0, r5
    ldrh	r4, [r0, #0]
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r3, [r6, #23]
    lsl	r2, r3, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    cmp	r0, #1
    bne	.L_skip_7
    add	r0, r4, #0
    bl	F_080BB444
    ldr	r0, =F_080BB568+1
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #4
    add	r1, r4, #0
    bl	F_08006DD8
    ldr	r0, =SysState
    movs	r1, #129
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
.L_skip_8:
    str	r0, [r6, #32]
    ldr	r3, =TimedDuelScreen
    ldrh	r2, [r3, #26]
    lsl	r1, r2, #21
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFFF87F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #26]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, [r6, #32]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_return
.L_skip_9:
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r4, [r6, #23]
    lsl	r2, r4, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r4, r4, #24
    lsr	r4, r4, #28
    movs	r5, #15
    add	r1, r5, #0
    ldrb	r2, [r6, #24]
    and	r1, r2
    lsl	r1, r1, #4
    orr	r1, r4
    bl	F_080E971C
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r3, =0x00005FD4
    add	r0, r0, r3
    movs	r1, #2
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    bl	F_080E95CC
    bl	F_080E9654
    movs	r1, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r6, #22]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #22]
    bl	F_080E9768
    bl	F_080EB160
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r3, [r6, #23]
    lsl	r2, r3, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    bl	F_080C8A08
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r3, [r6, #23]
    lsl	r2, r3, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    ldrh	r2, [r6, #24]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    bl	F_080EA92C
    ldr	r1, =REG_BG2VOFS
    movs	r0, #0
    strh	r0, [r1, #0]
    ldrb	r2, [r6, #23]
    lsr	r0, r2, #4
    ldrb	r3, [r6, #24]
    and	r5, r3
    lsl	r5, r5, #4
    orr	r5, r0
    add	r4, r5, #1
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    lsl	r2, r2, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r5, #0
    bl	F_080E971C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_080EAD10
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrh	r2, [r6, #26]
    lsl	r1, r2, #21
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFFF87F
    and	r0, r2
    orr	r0, r1
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    bl	F_080E96D4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r6, #25]
    and	r0, r1
    strb	r0, [r6, #25]
    ldr	r0, =0xFFFFF87F
    ldrh	r2, [r6, #26]
    and	r0, r2
.L_skip_10:
    strh	r0, [r6, #26]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
