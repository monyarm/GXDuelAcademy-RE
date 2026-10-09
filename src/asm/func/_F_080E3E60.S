.file "_F_080E3E60.S"
.thumb
    push	{lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #11
    ldr	r1, =0x06010000
    add	r0, r0, r1
    movs	r1, #32
    bl	FastClearMemory
    pop	{r0}
    bx	r0
    .ltorg
