.file "_F_080A7A0C.S"
.thumb
F_080A7A0C:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    movs	r7, #0
    ldr	r0, =0x00000544
    add	r5, r6, r0
    ldrb	r1, [r5, #0]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #64
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip:
    ldr	r1, =0x0000053E
    add	r4, r6, r1
    ldrh	r0, [r4, #0]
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
    b	.L_skip_5
.L_skip_4:
    movs	r0, #240
    ldrb	r1, [r6, #16]
    and	r0, r1
    cmp	r0, #32
    beq	.L_skip_7
    cmp	r0, #48
    bne	.L_skip_8
.L_skip_7:
    bl	F_080A4B1C
    bl	F_080A5D10
.L_skip_8:
    movs	r0, #0
    strh	r0, [r6, #8]
    ldr	r0, =0x0000053E
    add	r1, r6, r0
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    b	.L_skip_9
    .ltorg
.L_skip_2:
    movs	r0, #240
    ldrb	r1, [r6, #16]
    and	r0, r1
    cmp	r0, #32
    beq	.L_skip_10
    cmp	r0, #48
    bne	.L_skip_11
.L_skip_10:
    bl	F_080A4828
    cmp	r0, #1
    bne	.L_skip_9
    bl	F_080A490C
    b	.L_skip_12
.L_skip_11:
    cmp	r0, #16
    bne	.L_skip_9
    bl	F_080A4160
    b	.L_skip_12
.L_skip_6:
    bl	F_080A4C98
    bl	F_080A50D0
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    strb	r0, [r5, #0]
.L_skip_12:
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
    b	.L_skip_9
.L_skip_5:
    movs	r7, #1
.L_skip_9:
    ldr	r0, =0x00000544
    add	r1, r6, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    bl	F_080A5078
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    bl	F_080A4E98
.L_skip_14:
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
