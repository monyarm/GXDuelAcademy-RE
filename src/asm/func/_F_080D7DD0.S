.file "_F_080D7DD0.S"
.thumb
    push	{lr}
    bl	F_080D7CBC
    movs	r0, #1
    bl	F_080D9D68
    ldr	r0, =0x0203B540
    add	r0, #223
    movs	r1, #1
    strb	r1, [r0, #0]
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
