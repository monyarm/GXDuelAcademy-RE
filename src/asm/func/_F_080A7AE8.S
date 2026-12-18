.file "_F_080A7AE8.S"
.thumb
F_080A7AE8:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    ldrh	r0, [r4, #12]
    lsr	r3, r0, #8
    ldrb	r2, [r4, #12]
    add	r2, #1
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    lsl	r1, r3, #8
    orr	r0, r1
    strh	r0, [r4, #12]
    cmp	r2, r3
    bcs	.L_skip
    ldr	r0, =0x0000053C
    add	r1, r4, r0
    movs	r0, #4
    strh	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_skip:
    bl	F_080A550C
.L_skip_2:
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
