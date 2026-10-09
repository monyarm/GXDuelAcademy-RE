.file "_F_080E7104.S"
.thumb
    push	{r4, lr}
    movs	r0, #0
    bl	F_080E14A4
    ldr	r4, =0x0202B0C0
    add	r0, r4, #0
    movs	r1, #4
    bl	FastClearMemory
    movs	r0, #1
    strh	r0, [r4, #0]
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
