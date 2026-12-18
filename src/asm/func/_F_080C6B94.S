.file "_F_080C6B94.S"
.thumb
F_080C6B94:
    push	{lr}
    bl	F_080C6A18
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #2
    bl	F_080E6D88
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
