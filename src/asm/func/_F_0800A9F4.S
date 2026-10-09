.file "_F_0800A9F4.S"
.thumb
    push	{r4, lr}
    ldr	r4, =0x02019F00
    ldrh	r0, [r4, #8]
    ldrh	r1, [r4, #10]
    cmp	r0, #255
    beq	.L_skip
    bl	F_0808FA20
    cmp	r0, #0
    beq	.L_return
.L_skip:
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
