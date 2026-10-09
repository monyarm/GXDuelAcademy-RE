.file "_F_080BE61C.S"
.thumb
    push	{lr}
    movs	r2, #13
    mul	r0, r2
    add	r0, #17
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #2
    sub	r2, r2, r1
    add	r2, #48
    lsl	r2, r2, #16
    orr	r0, r2
    ldr	r2, =0x0000A684
    movs	r1, #0
    bl	F_080E2DF4
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
