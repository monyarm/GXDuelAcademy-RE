.file "_F_0803B424.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r4, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip
    bl	CleanupCardActions
    ldrb	r0, [r4, #9]
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    movs	r1, #4
    bl	SendCardToGraveyard
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
