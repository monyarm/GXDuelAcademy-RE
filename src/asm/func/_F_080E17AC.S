.file "_F_080E17AC.S"
.thumb
    push	{lr}
    ldr	r0, =konami_code
    movs	r1, #10
    bl	F_080E1768
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
