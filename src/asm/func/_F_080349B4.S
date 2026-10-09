.file "_F_080349B4.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    bl	F_08030304
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =0x0000149E
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #4
    ble	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
