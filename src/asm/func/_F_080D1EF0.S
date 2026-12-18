.file "_F_080D1EF0.S"
.thumb
F_080D1EF0:
    push	{lr}
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #4
    movs	r1, #3
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r0, =ShopState
    add	r0, #118
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #2
    beq	.L_skip_2
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =0x008B00E0
    add	r2, #18
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #0
    bl	F_080E2DF4
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =0x008B006B
    add	r2, #18
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r3, #128
    lsl	r3, r3, #5
    movs	r1, #0
    bl	F_080E347C
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
