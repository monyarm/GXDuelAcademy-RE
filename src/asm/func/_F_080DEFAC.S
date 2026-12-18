.file "_F_080DEFAC.S"
.thumb
F_080DEFAC:
    push	{r4, r5, lr}
    add	r5, r2, #0
    add	r4, r3, #0
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    ldr	r2, =TextState
    ldr	r1, =0x000003FF
    add	r0, r1, #0
    and	r5, r0
    lsl	r5, r5, #2
    ldr	r0, =0xFFFFF003
    ldrh	r3, [r2, #10]
    and	r0, r3
    orr	r0, r5
    strh	r0, [r2, #10]
    lsl	r4, r4, #16
    lsr	r1, r4, #16
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #4
    ldrb	r3, [r2, #11]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #11]
    lsr	r4, r4, #20
    movs	r0, #63
    and	r4, r0
    sub	r0, #127
    ldrb	r1, [r2, #12]
    and	r0, r1
    orr	r0, r4
    strb	r0, [r2, #12]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
