.file "_F_080009DC.S"
.thumb
F_080009DC:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    ldr	r0, =SysState
    movs	r1, #236
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    movs	r6, #0
    movs	r4, #12
    ldrh	r0, [r5, #12]
    and	r4, r0
    cmp	r5, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #8
    ldrb	r1, [r5, #25]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    cmp	r4, #4
    bne	.L_skip_4
    ldr	r0, =REG_MOSAIC
    strh	r6, [r0, #0]
    movs	r0, #1
    ldrh	r1, [r5, #12]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #30
    lsr	r2, r0, #29
    ldr	r1, =REG_BG0CNT
    add	r2, r2, r1
    lsr	r0, r0, #29
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    bl	F_08000328
.L_skip_4:
    movs	r0, #12
    strh	r0, [r5, #10]
    movs	r0, #8
    ldrb	r1, [r5, #25]
    orr	r0, r1
    strb	r0, [r5, #25]
.L_skip_2:
    cmp	r4, #0
    beq	.L_skip_5
    cmp	r4, #4
    bne	.L_skip_5
    ldrh	r0, [r5, #10]
    sub	r0, #1
    strh	r0, [r5, #10]
    lsl	r0, r0, #16
    asr	r3, r0, #16
    cmp	r3, #0
    beq	.L_skip_6
    cmp	r3, #6
    ble	.L_skip_7
    movs	r1, #10
    ldrsh	r0, [r5, r1]
    movs	r1, #12
    sub	r1, r1, r0
    b	.L_skip_8
.L_skip_7:
    movs	r0, #10
    ldrsh	r1, [r5, r0]
.L_skip_8:
    lsl	r0, r1, #4
    sub	r0, r0, r1
    movs	r1, #6
    bl	BiosDiv
    add	r4, r0, #0
    cmp	r4, #15
    bls	.L_skip_9
    movs	r4, #15
.L_skip_9:
    ldrh	r1, [r5, #10]
    cmp	r1, #6
    bne	.L_skip_10
    bl	F_08000328
    add	r0, r7, #0
    bl	F_0800040C
.L_skip_10:
    movs	r0, #1
    ldrh	r1, [r5, #12]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    lsl	r0, r4, #4
    orr	r0, r4
    b	.L_skip_12
.L_skip_11:
    lsl	r0, r4, #8
    lsl	r1, r4, #12
    orr	r0, r1
.L_skip_12:
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldr	r0, =REG_MOSAIC
    strh	r1, [r0, #0]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #1
    ldrh	r1, [r5, #12]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #30
    lsr	r1, r0, #29
    ldr	r2, =REG_BG0CNT
    add	r1, r1, r2
    lsr	r0, r0, #29
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    ldr	r0, =0x0000FFBF
    and	r0, r2
    strh	r0, [r1, #0]
.L_skip_14:
    ldr	r0, =REG_MOSAIC
    strh	r3, [r0, #0]
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r0, r7, #0
    bl	F_0800040C
.L_skip_15:
    movs	r6, #1
.L_skip_13:
    cmp	r6, #1
    bne	.L_skip_16
    movs	r0, #0
    strh	r0, [r5, #10]
    sub	r0, #9
    ldrb	r1, [r5, #25]
    and	r0, r1
    strb	r0, [r5, #25]
.L_skip_16:
    add	r0, r6, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
