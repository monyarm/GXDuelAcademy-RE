.file "_F_0807F350.S"
.thumb
F_0807F350:
    push	{r4, r5, lr}
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bls	.L_skip
    lsr	r0, r1, #30
    add	r0, #1
    lsl	r1, r0, #2
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r1, #8
.L_skip_2:
    add	r5, r1, #0
    ldr	r2, =UnkRam_02028240
    ldrh	r3, [r2, #0]
    add	r4, r2, #0
    cmp	r3, #0
    beq	.L_skip_3
    cmp	r3, #1
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    strh	r3, [r2, #8]
    ldrb	r0, [r2, #6]
    cmp	r0, #2
    beq	.L_skip_6
    cmp	r0, #2
    bgt	.L_skip_7
    cmp	r0, #1
    beq	.L_skip_8
    b	.L_skip_9
.L_skip_7:
    cmp	r0, #3
    bne	.L_skip_9
    strh	r3, [r2, #8]
    ldrh	r0, [r2, #2]
    cmp	r0, #80
    bne	.L_skip_10
    movs	r0, #2
    ldrb	r1, [r2, #10]
    orr	r0, r1
    b	.L_skip_11
.L_skip_6:
    movs	r0, #48
    strh	r0, [r2, #8]
    b	.L_skip_9
.L_skip_8:
    movs	r0, #80
    strh	r0, [r2, #8]
    ldrh	r0, [r2, #2]
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #2
    ldrb	r1, [r2, #10]
    orr	r0, r1
    b	.L_skip_11
.L_skip_10:
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r2, #10]
    and	r0, r1
.L_skip_11:
    strb	r0, [r2, #10]
.L_skip_9:
    ldrh	r2, [r4, #8]
    ldrh	r1, [r4, #2]
    sub	r0, r2, r1
    strh	r0, [r4, #8]
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_12
    movs	r0, #0
    b	.L_skip_13
.L_skip_12:
    ldrh	r0, [r4, #8]
    add	r1, r5, #0
    bl	F_080F240C
.L_skip_13:
    strh	r0, [r4, #4]
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
    b	.L_skip_5
.L_skip_4:
    ldrh	r3, [r2, #8]
    lsl	r0, r3, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    bne	.L_skip_14
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #10]
    and	r0, r1
    strb	r0, [r2, #10]
    strh	r4, [r2, #0]
    movs	r0, #1
    b	.L_return
.L_skip_14:
    cmp	r0, #0
    bge	.L_skip_15
    ldrh	r4, [r2, #2]
    sub	r0, r4, r1
    strh	r0, [r2, #2]
    add	r0, r3, r1
    strh	r0, [r2, #8]
    ldrh	r0, [r2, #4]
    add	r0, #1
    b	.L_skip_16
.L_skip_15:
    ldrh	r4, [r2, #2]
    add	r0, r4, r1
    strh	r0, [r2, #2]
    sub	r0, r3, r1
    strh	r0, [r2, #8]
    ldrh	r0, [r2, #4]
    sub	r0, #1
.L_skip_16:
    strh	r0, [r2, #4]
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    ldr	r1, =UnkRam_02028240
    strb	r0, [r1, #6]
    bl	F_0807F350
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
