.file "_F_0800AEE4.S"
.thumb
    push	{r4, lr}
    ldr	r4, =0x02019F00
    ldr	r2, [r4, #8]
    movs	r0, #192
    lsl	r0, r0, #8
    and	r0, r2
    lsr	r0, r0, #14
    movs	r1, #224
    lsl	r1, r1, #6
    and	r1, r2
    lsr	r1, r1, #11
    movs	r3, #224
    lsl	r3, r3, #3
    and	r2, r3
    lsr	r2, r2, #8
    bl	F_0808E964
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
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
