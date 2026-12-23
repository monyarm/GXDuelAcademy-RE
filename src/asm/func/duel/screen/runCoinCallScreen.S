.file "runCoinCallScreen.S"
.thumb
RunCoinCallScreen:
    push	{r4, lr}
    ldr	r4, =DuelState
    ldr	r2, [r4, #8]
    movs	r0, #224
    lsl	r0, r0, #6
    and	r0, r2
    lsr	r0, r0, #11
    movs	r1, #224
    lsl	r1, r1, #3
    and	r1, r2
    lsr	r1, r1, #8
    movs	r3, #1
    and	r2, r3
    bl	F_0808E630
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
