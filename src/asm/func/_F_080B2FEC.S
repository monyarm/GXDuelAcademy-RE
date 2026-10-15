.file "_F_080B2FEC.S"
.thumb
    push	{r4, r5, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #29
    movs	r1, #2
    movs	r2, #1
    movs	r3, #12
    bl	F_080DF004
    ldr	r0, [r4, #0]
    lsl	r0, r0, #21
    lsr	r1, r0, #21
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bgt	.L_skip
    cmp	r1, #0
    beq	.L_skip
    ldr	r0, =CardListScreen
    ldr	r1, =0x00001810
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    movs	r0, #4
    movs	r1, #3
    add	r2, r4, #0
    bl	CallFunctionBxR3
.L_skip:
    add	r0, r5, #0
    movs	r1, #0
    bl	F_080E0A84
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
