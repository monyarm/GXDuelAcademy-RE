.file "_F_08009EC0.S"
.thumb
    push	{r4, lr}
    ldr	r4, =PlayerDuelData
    ldr	r1, [r4, #0]
    movs	r0, #0
    bl	F_08099BD0
    ldr	r0, =0x00002B08
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    movs	r0, #1
    bl	F_08099BD0
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
