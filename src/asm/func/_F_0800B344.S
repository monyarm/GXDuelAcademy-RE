.file "_F_0800B344.S"
.thumb
F_0800B344:
    push	{r4, lr}
    ldr	r4, =DuelState
    ldr	r2, [r4, #8]
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #127
    and	r1, r2
    lsr	r2, r2, #16
    movs	r3, #1
    and	r2, r3
    bl	F_08009FA8
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
