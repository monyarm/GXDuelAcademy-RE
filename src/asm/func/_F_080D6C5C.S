.file "_F_080D6C5C.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    lsl	r2, r2, #16
    ldr	r0, =0x006100BF
    lsr	r2, r2, #4
    ldr	r3, =0x00000494
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #128
    bl	F_080E2DF4
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
