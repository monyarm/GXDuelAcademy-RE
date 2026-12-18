.file "_F_080BD0E4.S"
.thumb
F_080BD0E4:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r3, #204
    lsl	r3, r3, #1
    add	r2, r4, r3
    movs	r1, #1
    ldrb	r5, [r2, #0]
    and	r1, r5
    cmp	r1, #0
    bne	.L_skip_2
    sub	r3, #76
    add	r0, r4, r3
    strh	r1, [r0, #0]
    movs	r5, #164
    lsl	r5, r5, #1
    add	r0, r4, r5
    strh	r1, [r0, #0]
    sub	r3, #2
    add	r0, r4, r3
    strh	r1, [r0, #0]
    ldrh	r5, [r4, #18]
    lsr	r0, r5, #8
    sub	r0, #2
    lsl	r0, r0, #8
    strh	r0, [r4, #24]
    movs	r0, #1
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_2:
    ldrh	r0, [r4, #24]
    lsr	r1, r0, #8
    cmp	r1, #0
    beq	.L_skip_3
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    movs	r3, #0
    movs	r5, #168
    lsl	r5, r5, #1
    add	r0, r4, r5
    ldrh	r0, [r0, #0]
    add	r2, r0, r2
    cmp	r2, #15
    ble	.L_skip_4
.L_loop:
    sub	r2, #16
    add	r3, #1
    cmp	r2, #15
    bgt	.L_loop
.L_skip_4:
    sub	r1, r1, r3
    cmp	r1, #0
    bge	.L_skip_5
    movs	r1, #0
.L_skip_5:
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r4, #24]
    add	r0, r3, #0
    bl	F_080BBD10
    ldrh	r1, [r4, #24]
    lsr	r0, r1, #8
    cmp	r0, #0
    bne	.L_skip_6
.L_skip_3:
    movs	r3, #204
    lsl	r3, r3, #1
    add	r1, r4, r3
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #7
.L_skip_7:
    strh	r0, [r4, #20]
    movs	r0, #1
    b	.L_return
.L_skip_6:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
