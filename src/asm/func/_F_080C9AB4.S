.file "_F_080C9AB4.S"
.thumb
F_080C9AB4:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r5, r0, #0
    movs	r7, #0
    ldr	r6, =TimedDuelScreen
    cmp	r5, #0
    bne	.L_skip
    movs	r0, #60
    ldrh	r1, [r6, #14]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip:
    add	r4, r6, #0
    ldrb	r0, [r4, #10]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    movs	r0, #12
    bl	F_080C99FC
    ldrb	r1, [r4, #10]
    lsl	r2, r1, #28
    lsr	r2, r2, #28
    movs	r0, #0
    movs	r1, #12
    bl	F_080C95B4
    cmp	r5, #0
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
    ldrh	r4, [r4, #10]
    lsl	r0, r4, #20
    lsr	r0, r0, #24
    bl	F_080C9668
.L_skip_2:
    ldrb	r6, [r6, #10]
    lsl	r0, r6, #28
    lsr	r0, r0, #28
    add	r1, r7, #0
    bl	F_080C96AC
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
