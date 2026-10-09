.file "_F_08045AEC.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    bl	F_08034D00
    cmp	r0, #0
    beq	.L_skip
    bl	CleanupCardActions
    ldrh	r0, [r4, #4]
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #66
    orr	r1, r2
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
