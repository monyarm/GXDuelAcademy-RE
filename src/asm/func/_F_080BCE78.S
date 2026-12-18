.file "_F_080BCE78.S"
.thumb
F_080BCE78:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    cmp	r5, #0
    beq	.L_skip
    ldrh	r2, [r5, #18]
    lsr	r7, r2, #9
    sub	r1, r7, #1
    movs	r4, #204
    lsl	r4, r4, #1
    add	r0, r5, r4
    movs	r6, #1
    ldrb	r0, [r0, #0]
    and	r6, r0
    cmp	r6, #0
    bne	.L_skip_2
    movs	r2, #166
    lsl	r2, r2, #1
    add	r0, r5, r2
    strh	r6, [r0, #0]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r4, r5, r0
    ldrh	r0, [r4, #0]
    add	r0, #1
    bl	BiosMod
    strh	r0, [r4, #0]
    movs	r1, #165
    lsl	r1, r1, #1
    add	r2, r5, r1
    ldrh	r1, [r2, #0]
    sub	r0, r7, #2
    cmp	r1, r0
    bcs	.L_skip_3
    add	r0, r1, #1
    strh	r0, [r2, #0]
    strh	r6, [r5, #24]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #128
    lsl	r0, r0, #2
    strh	r0, [r5, #24]
.L_skip_4:
    movs	r2, #204
    lsl	r2, r2, #1
    add	r1, r5, r2
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
.L_skip_2:
    ldrh	r0, [r5, #24]
    lsr	r1, r0, #8
    cmp	r1, #0
    beq	.L_skip_5
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    movs	r3, #0
    movs	r4, #168
    lsl	r4, r4, #1
    add	r0, r5, r4
    ldrh	r0, [r0, #0]
    add	r2, r0, r2
    cmp	r2, #15
    ble	.L_skip_6
.L_loop:
    sub	r2, #16
    add	r3, #1
    cmp	r2, #15
    bgt	.L_loop
.L_skip_6:
    sub	r1, r1, r3
    cmp	r1, #0
    bge	.L_skip_7
    movs	r1, #0
.L_skip_7:
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r5, #24]
    add	r0, r3, #0
    bl	F_080BBD10
    ldrh	r1, [r5, #24]
    lsr	r0, r1, #8
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #0
    b	.L_return
.L_skip_5:
    movs	r0, #0
    strh	r0, [r5, #20]
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
