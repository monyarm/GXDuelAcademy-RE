.file "_F_080BA818.S"
.thumb
    push	{lr}
    ldr	r0, =0x00280010
    movs	r2, #146
    lsl	r2, r2, #3
    movs	r1, #192
    bl	F_080E30D8
    bl	F_080BA76C
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
