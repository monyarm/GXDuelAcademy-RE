.file "_F_0800BF0C.S"
.thumb
F_0800BF0C:
    push	{lr}
    bl	F_0808CEF8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r1, =DuelState
    ldr	r0, =DuelState_unk_434_0
    add	r1, r1, r0
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    bx	lr
    .ltorg
