.file "_F_080E6F38.S"
.thumb
    push	{lr}
    bl	F_080E6EA8
    bl	F_080E6F18
    ldr	r0, =BaseMemoryAddr
    movs	r1, #224
    lsl	r1, r1, #20
    ldr	r2, =0x00006188
    bl	F_080F2398
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
