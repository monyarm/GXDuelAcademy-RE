.file "_F_080C8A08.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #5
    ldr	r0, =0x06004B40
    add	r1, r1, r0
    ldr	r0, =0x06012000
    movs	r2, #128
    lsl	r2, r2, #4
    bl	LoadDataInWordChuncks
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
