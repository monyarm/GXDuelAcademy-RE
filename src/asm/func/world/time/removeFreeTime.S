.file "removeFreeTime.S"
.thumb
RemoveFreeTime:
    push	{r4, lr}
    lsl	r2, r1, #1
    add	r2, r0, r2
    add	r3, r1, #0
    cmp	r1, #15
    bhi	.L_skip
    ldrh	r0, [r2, #2]
    strh	r0, [r2, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r4, =CARD_CATAPULT_TURTLE
    cmp	r0, r4
    beq	.L_skip
.L_loop:
    add	r2, #2
    add	r1, #1
    add	r3, #1
    cmp	r3, #15
    bhi	.L_skip
    ldrh	r0, [r2, #2]
    strh	r0, [r2, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, r4
    bne	.L_loop
.L_skip:
    add	r0, r1, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
