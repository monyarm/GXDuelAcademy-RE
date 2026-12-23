.file "runLifePointsScreen.S"
.thumb
RunLifePointsScreen:
    push	{r4, r5, lr}
    ldr	r0, =ActionQueue
    ldrh	r1, [r0, #0]
    lsr	r2, r1, #15
    ldr	r4, =DuelState
    ldr	r3, [r4, #8]
    movs	r5, #0
    ldr	r0, =0x00000FFF
    and	r0, r1
    cmp	r0, #41
    bne	.L_skip
    movs	r5, #1
.L_skip:
    add	r0, r2, #0
    add	r1, r3, #0
    add	r2, r5, #0
    bl	F_0808EF0C
    cmp	r0, #0
    beq	.L_return
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
