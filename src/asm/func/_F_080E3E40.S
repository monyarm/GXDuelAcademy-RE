.file "_F_080E3E40.S"
.thumb
    push	{lr}
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r0, r0, #11
    ldr	r2, =0x06010000
    add	r0, r0, r2
    lsr	r1, r1, #11
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
