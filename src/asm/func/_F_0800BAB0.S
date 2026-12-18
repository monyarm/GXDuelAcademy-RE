.file "_F_0800BAB0.S"
.thumb
F_0800BAB0:
    push	{lr}
    add	r3, r1, #0
    lsl	r0, r0, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    movs	r1, #1
    and	r3, r1
    lsl	r3, r3, #15
    movs	r1, #240
    lsl	r1, r1, #12
    and	r1, r0
    lsr	r1, r1, #5
    orr	r3, r1
    movs	r0, #0
    movs	r1, #0
    movs	r2, #0
    bl	InitEffectDialogue
    ldr	r2, =DuelState
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    add	r1, r2, #0
    add	r1, #32
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
