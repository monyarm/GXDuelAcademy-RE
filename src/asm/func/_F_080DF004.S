.file "_F_080DF004.S"
.thumb
F_080DF004:
    push	{r4, r5, lr}
    add	r4, r2, #0
    add	r5, r3, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    bl	F_080DEE70
    ldr	r2, =TextState
    movs	r1, #1
    ldrb	r0, [r2, #16]
    orr	r0, r1
    and	r4, r1
    lsl	r4, r4, #1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    orr	r0, r4
    strb	r0, [r2, #16]
    movs	r0, #31
    and	r5, r0
    lsl	r5, r5, #2
    movs	r0, #125
    neg	r0, r0
    ldrb	r1, [r2, #15]
    and	r0, r1
    orr	r0, r5
    strb	r0, [r2, #15]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
    push	{r4, lr}
    ldr	r4, [sp, #12]
    bl	F_080DEFAC
    ldr	r1, =TextState
    movs	r0, #31
    and	r4, r0
    lsl	r4, r4, #2
    movs	r0, #125
    neg	r0, r0
    ldrb	r2, [r1, #15]
    and	r0, r2
    orr	r0, r4
    strb	r0, [r1, #15]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
