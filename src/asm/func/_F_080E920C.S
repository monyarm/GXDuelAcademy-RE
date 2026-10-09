.file "_F_080E920C.S"
.thumb
    push	{r4, lr}
    movs	r4, #0
    bl	F_080E84C0
    bl	F_080E845C
    ldr	r0, =0x0202B0C0
    ldrh	r0, [r0, #4]
    cmp	r0, #60
    bls	.L_skip
    movs	r4, #1
.L_skip:
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
