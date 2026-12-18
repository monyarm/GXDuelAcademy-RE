.file "_F_080D17EC.S"
.thumb
F_080D17EC:
    push	{lr}
    bl	F_080D1F54
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return_2:
    pop	{r1}
    bx	r1
    .hword 0x0000
