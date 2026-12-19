.file "_F_0800F898.S"
.thumb
F_0800F898:
    push	{lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	FindCardEffect
    add	r2, r0, #0
    cmp	r2, #0
    bge	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, =card_effect_table
    lsl	r1, r2, #3
    sub	r1, r1, r2
    lsl	r1, r1, #2
    add	r0, #8
    add	r1, r1, r0
    ldr	r0, [r1, #0]
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
