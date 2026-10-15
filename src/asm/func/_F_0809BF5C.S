.file "_F_0809BF5C.S"
.thumb
    push	{r4, lr}
    ldr	r4, =UnkRam_03002EF0
    movs	r1, #240
    lsl	r1, r1, #1
    add	r0, r4, #0
    bl	CallsFastClearMemory
    add	r0, r4, #0
    movs	r1, #2
    movs	r2, #0
    bl	F_08001D90
    movs	r0, #32
    bl	F_080013B0
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
