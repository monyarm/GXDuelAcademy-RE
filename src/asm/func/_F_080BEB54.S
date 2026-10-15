.file "_F_080BEB54.S"
.thumb
    push	{r4, r5, lr}
    ldr	r5, =ScreenWork
    add	r0, r5, #0
    add	r0, #32
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #26
    ldrh	r2, [r5, #32]
    lsl	r1, r2, #22
    lsr	r1, r1, #28
    movs	r2, #1
    bl	F_080DC880
    add	r4, r0, #0
    str	r4, [r5, #28]
    movs	r1, #7
    bl	FastModulo
    sub	r4, r4, r0
    str	r4, [r5, #28]
    add	r1, r4, #0
    add	r1, #34
    ldr	r0, [r5, #24]
    cmp	r0, r1
    bls	.L_skip
    add	r0, r4, #7
    str	r0, [r5, #28]
.L_skip:
    ldr	r0, [r5, #28]
    add	r1, r5, #0
    add	r1, #36
    bl	F_080DCA00
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
