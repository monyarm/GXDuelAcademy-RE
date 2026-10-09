.file "_F_080E1934.S"
.thumb
    push	{r4, r5, lr}
    ldr	r2, =0x03000040
    movs	r0, #186
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #222
    lsl	r1, r1, #1
    add	r4, r2, r1
    ldr	r1, [r4, #0]
    movs	r5, #128
    lsl	r5, r5, #3
    add	r2, r5, #0
    bl	F_080E1D84
    movs	r0, #0
    movs	r1, #128
    bl	F_080E2B98
    ldr	r0, [r4, #0]
    ldr	r1, =0x00000401
    add	r0, r0, r1
    movs	r1, #0
    strb	r1, [r0, #0]
    ldr	r0, [r4, #0]
    add	r0, r0, r5
    strb	r1, [r0, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
