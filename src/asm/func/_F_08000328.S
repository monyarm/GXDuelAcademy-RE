.file "_F_08000328.S"
.thumb
F_08000328:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    movs	r1, #236
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_return
    movs	r0, #1
    ldrh	r2, [r4, #12]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldrb	r5, [r4, #0]
    lsl	r0, r5, #30
    lsr	r0, r0, #29
    ldr	r1, =REG_BG0CNT
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    movs	r2, #248
    lsl	r2, r2, #5
    and	r2, r0
    lsl	r2, r2, #3
    ldrh	r1, [r4, #4]
    lsr	r0, r1, #6
    lsl	r0, r0, #1
    movs	r1, #192
    lsl	r1, r1, #19
    add	r0, r0, r1
    add	r3, r2, r0
    ldrh	r2, [r4, #0]
    lsr	r0, r2, #2
    ldrb	r5, [r4, #4]
    lsl	r2, r5, #26
    lsr	r1, r2, #25
    add	r0, r0, r1
    add	r0, #9
    ldrb	r5, [r4, #2]
    lsl	r1, r5, #12
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r1, #0
    lsr	r2, r2, #25
    add	r2, #14
    cmp	r1, r2
    bcs	.L_skip_2
.L_loop:
    strh	r5, [r3, #0]
    add	r3, #2
    add	r1, #1
    ldrb	r2, [r4, #4]
    lsl	r0, r2, #26
    lsr	r0, r0, #25
    add	r0, #14
    cmp	r1, r0
    bcc	.L_loop
.L_skip_2:
    ldrb	r5, [r4, #0]
    lsl	r0, r5, #30
    lsr	r0, r0, #29
    ldr	r1, =REG_BG0CNT
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #12
    and	r0, r1
    lsl	r0, r0, #12
    ldrh	r2, [r4, #0]
    lsr	r1, r2, #2
    add	r1, #4
    lsl	r1, r1, #5
    movs	r2, #192
    lsl	r2, r2, #19
    add	r1, r1, r2
    add	r0, r0, r1
    ldrb	r5, [r4, #4]
    lsl	r1, r5, #26
    lsr	r1, r1, #20
    add	r1, #160
    bl	CallsFastClearMemory
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r4, #25]
    and	r0, r1
    strb	r0, [r4, #25]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r6, #0
    movs	r5, #2
.L_loop_2:
    ldrh	r2, [r4, #0]
    lsr	r0, r2, #2
    add	r0, r0, r5
    lsl	r0, r0, #5
    ldr	r1, =OBJ_VRAM
    add	r0, r0, r1
    ldrb	r2, [r4, #4]
    lsl	r1, r2, #26
    lsr	r1, r1, #21
    add	r1, #64
    bl	CallsFastClearMemory
    add	r5, #32
    add	r6, #1
    cmp	r6, #1
    bls	.L_loop_2
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
