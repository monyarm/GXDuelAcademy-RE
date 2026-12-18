.file "_F_0800B17C.S"
.thumb
F_0800B17C:
    push	{r4, lr}
    ldr	r4, =DuelState
    ldr	r0, [r4, #8]
    add	r0, #1
    bl	F_0808E2DC
    cmp	r0, #0
    beq	.L_return
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
