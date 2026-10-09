.file "_F_080E2BF4.S"
.thumb
    push	{lr}
    movs	r0, #0
    movs	r1, #128
    bl	F_080E2B98
    ldr	r2, =0x03000040
    movs	r0, #222
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r0, r1
    movs	r3, #0
    movs	r1, #128
    strb	r1, [r0, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0x00000401
    add	r0, r0, r1
    strb	r3, [r0, #0]
    pop	{r0}
    bx	r0
    .ltorg
