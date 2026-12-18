.file "_F_08000C7C.S"
.thumb
F_08000C7C:
    push	{r4, r5, r6, lr}
    ldr	r1, =SysState
    movs	r2, #236
    lsl	r2, r2, #1
    add	r0, r1, r2
    ldr	r4, [r0, #0]
    movs	r6, #0
    add	r2, r1, #0
    cmp	r4, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    ldrb	r1, [r4, #24]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_6
    cmp	r0, #3
    beq	.L_skip_7
    b	.L_skip_5
.L_skip_4:
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    ldrb	r0, [r4, #7]
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #0
    bl	F_080E6D88
    ldrb	r0, [r4, #7]
    sub	r0, #1
    strb	r0, [r4, #7]
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #25]
    and	r0, r1
    strb	r0, [r4, #25]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #24]
    and	r0, r2
    movs	r1, #1
    b	.L_skip_9
.L_skip_8:
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldrb	r0, [r4, #6]
    sub	r0, #1
    ldrb	r1, [r4, #7]
    cmp	r1, r0
    bge	.L_skip_10
    movs	r0, #0
    bl	F_080E6D88
    ldrb	r0, [r4, #7]
    add	r0, #1
    strb	r0, [r4, #7]
    movs	r0, #16
    ldrb	r2, [r4, #25]
    orr	r0, r2
    strb	r0, [r4, #25]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #24]
    and	r0, r3
    movs	r1, #1
    b	.L_skip_9
.L_skip_10:
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r2, r1
    ldrh	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #1
    bl	F_080E6D88
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #24]
    and	r0, r2
    movs	r1, #2
    b	.L_skip_9
.L_skip_11:
    movs	r2, #2
    add	r0, r2, #0
    ldrh	r3, [r4, #12]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #2
    bl	F_080E6D88
    ldrb	r0, [r4, #6]
    strb	r0, [r4, #7]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #24]
    and	r0, r1
    movs	r1, #2
    b	.L_skip_9
.L_skip_2:
    ldrb	r0, [r4, #7]
    bl	F_080009DC
    cmp	r0, #1
    bne	.L_skip_5
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #24]
    and	r0, r2
    strb	r0, [r4, #24]
    b	.L_skip_5
.L_skip_6:
    movs	r0, #16
    neg	r0, r0
    and	r0, r1
    movs	r1, #3
.L_skip_9:
    orr	r0, r1
    strb	r0, [r4, #24]
    b	.L_skip_5
.L_skip_7:
    bl	F_08000328
    ldrb	r6, [r4, #7]
    add	r6, #1
.L_skip_5:
    bl	F_080005D4
    ldrh	r2, [r4, #24]
    lsl	r0, r2, #22
    lsr	r0, r0, #26
    add	r0, #1
    ldr	r1, =BaseMemoryAddr
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #30
    add	r1, r1, r0
    movs	r0, #63
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r3, =0xFFFFFC0F
    add	r0, r3, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #24]
    lsl	r0, r0, #22
    lsr	r0, r0, #26
    cmp	r0, #35
    bls	.L_skip_12
    add	r5, r3, #0
.L_loop:
    ldrh	r2, [r4, #24]
    lsl	r0, r2, #22
    lsr	r0, r0, #26
    sub	r0, #36
    movs	r1, #63
    and	r0, r1
    lsl	r0, r0, #4
    and	r2, r5
    orr	r2, r0
    strh	r2, [r4, #24]
    bl	F_080002DC
    ldrh	r3, [r4, #24]
    lsl	r0, r3, #22
    lsr	r0, r0, #26
    cmp	r0, #35
    bhi	.L_loop
.L_skip_12:
    add	r0, r6, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
