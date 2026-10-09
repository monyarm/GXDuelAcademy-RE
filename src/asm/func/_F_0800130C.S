.file "_F_0800130C.S"
.thumb
    push	{lr}
    movs	r0, #128
    lsl	r0, r0, #19
    movs	r1, #0
    strh	r1, [r0, #0]
    ldr	r0, =F_080E94E8+1
    bl	F_080E17E0
    movs	r0, #0
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
