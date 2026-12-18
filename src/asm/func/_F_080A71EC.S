.file "_F_080A71EC.S"
.thumb
F_080A71EC:
    push	{r4, r5, r6, r7, lr}
    movs	r7, #0
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    ldr	r2, =0x00000544
    add	r6, r4, r2
    movs	r0, #64
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    ldrb	r0, [r4, #12]
    add	r0, #1
    bl	F_080A56B4
    movs	r0, #30
    strh	r0, [r4, #8]
    movs	r0, #64
    ldrb	r2, [r6, #0]
    orr	r0, r2
    strb	r0, [r6, #0]
.L_skip_11:
    ldr	r0, =0x0000053E
    add	r5, r4, r0
    ldrh	r0, [r5, #0]
    cmp	r0, #1
    beq	.L_skip_12
    cmp	r0, #1
    bgt	.L_skip_13
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_skip_15
    .ltorg
.L_skip_13:
    cmp	r0, #2
    beq	.L_skip_16
    cmp	r0, #3
    beq	.L_skip_17
    b	.L_skip_15
.L_skip_14:
    bl	F_080A57F0
    cmp	r0, #1
    bne	.L_skip_18
    movs	r0, #30
    strh	r0, [r4, #8]
    b	.L_skip_19
.L_skip_12:
    ldrh	r0, [r4, #8]
    sub	r0, #1
    strh	r0, [r4, #8]
    lsl	r0, r0, #16
    cmp	r0, #0
    ble	.L_skip_20
    movs	r1, #18
    ldrsh	r6, [r4, r1]
    movs	r2, #8
    ldrsh	r0, [r4, r2]
    movs	r5, #30
    sub	r0, r5, r0
    movs	r2, #20
    ldrsh	r1, [r4, r2]
    mul	r0, r1
    movs	r1, #30
    bl	BiosDiv
    cmp	r6, r0
    ble	.L_skip_21
    ldrh	r0, [r4, #18]
    b	.L_skip_22
.L_skip_21:
    movs	r1, #8
    ldrsh	r0, [r4, r1]
    sub	r0, r5, r0
    movs	r2, #20
    ldrsh	r1, [r4, r2]
    mul	r0, r1
    movs	r1, #30
    bl	BiosDiv
.L_skip_22:
    strh	r0, [r4, #18]
    bl	F_080A55B0
    strh	r6, [r4, #18]
    b	.L_skip_18
.L_skip_20:
    ldrh	r0, [r4, #20]
    strh	r0, [r4, #18]
    movs	r0, #128
    ldrb	r1, [r6, #0]
    orr	r0, r1
    strb	r0, [r6, #0]
    b	.L_skip_19
.L_skip_16:
    bl	F_080A5838
    cmp	r0, #1
    bne	.L_skip_18
.L_skip_19:
    ldrh	r0, [r5, #0]
    add	r0, #1
    strh	r0, [r5, #0]
    b	.L_skip_18
.L_skip_17:
    bl	F_080A5880
    cmp	r0, #1
    bne	.L_skip_18
.L_skip_15:
    movs	r7, #1
.L_skip_18:
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
