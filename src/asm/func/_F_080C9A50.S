.file "_F_080C9A50.S"
.thumb
F_080C9A50:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    movs	r5, #0
    ldr	r6, =TimedDuelScreen
    cmp	r4, #0
    bne	.L_skip
    movs	r0, #60
    ldrh	r1, [r6, #14]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip:
    add	r7, r6, #0
    ldrb	r0, [r7, #10]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    add	r0, r5, #0
    bl	F_080C99AC
    cmp	r4, #0
    beq	.L_skip_2
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #5
    movs	r1, #15
    bl	F_080AE0C0
    ldrb	r7, [r7, #10]
    lsl	r0, r7, #28
    lsr	r0, r0, #28
    bl	F_080C9638
.L_skip_2:
    ldrb	r6, [r6, #10]
    lsl	r1, r6, #28
    lsr	r1, r1, #28
    add	r0, r5, #0
    bl	F_080C95EC
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
