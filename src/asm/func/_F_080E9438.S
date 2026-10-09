.file "_F_080E9438.S"
.thumb
    push	{lr}
    bl	F_080E14CC
    ldr	r1, =0x03000040
    ldr	r0, =0x00000202
    add	r1, r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
