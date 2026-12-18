.file "_F_080DEF70.S"
.thumb
F_080DEF70:
    push	{r4, r5, lr}
    add	r4, r2, #0
    add	r5, r3, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    bl	F_080DEE70
    ldr	r1, =TextState
    movs	r0, #1
    and	r4, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #16]
    and	r0, r2
    orr	r0, r4
    strb	r0, [r1, #16]
    movs	r0, #31
    and	r5, r0
    lsl	r5, r5, #2
    movs	r0, #125
    neg	r0, r0
    ldrb	r2, [r1, #15]
    and	r0, r2
    orr	r0, r5
    strb	r0, [r1, #15]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
