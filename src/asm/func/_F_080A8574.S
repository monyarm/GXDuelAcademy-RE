.file "_F_080A8574.S"
.thumb
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #7
    bls	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r1, #0
    ldr	r5, =ScreenWork
    cmp	r1, r2
    bge	.L_skip_2
    add	r4, r5, #4
    sub	r3, r2, #1
.L_loop:
    add	r0, r1, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #24
    asr	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_3
    cmp	r1, r3
    beq	.L_skip_4
    add	r1, #1
.L_skip_3:
    add	r1, #1
    cmp	r1, r2
    blt	.L_loop
.L_skip_2:
    add	r0, r5, #4
    add	r0, r2, r0
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #24
    asr	r0, r0, #24
    cmp	r0, #0
    blt	.L_skip_5
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #3
    b	.L_return
.L_skip_5:
    movs	r0, #2
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
