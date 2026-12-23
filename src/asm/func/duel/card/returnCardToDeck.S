.file "returnCardToDeck.S"
.thumb
ReturnCardToDeck:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r7, r1, #0
    add	r4, r2, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r3, r3, #16
    lsr	r6, r3, #16
    bl	CleanupCardActions
    movs	r0, #1
    and	r0, r5
    lsl	r0, r0, #15
    cmp	r4, #0
    beq	.L_skip
    movs	r1, #16
    b	.L_skip_2
.L_skip:
    movs	r1, #32
.L_skip_2:
    orr	r1, r0
    add	r0, r7, #0
    add	r2, r6, #0
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
