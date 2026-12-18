.file "_F_08029430.S"
.thumb
F_08029430:
    push	{lr}
    bl	F_080DC470
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r0}
    bx	r0
    .ltorg
