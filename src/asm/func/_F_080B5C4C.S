.file "_F_080B5C4C.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r0, =0x097EDE50
    movs	r1, #21
    bl	F_080B5B64
    pop	{r1}
    bx	r1
    .ltorg
