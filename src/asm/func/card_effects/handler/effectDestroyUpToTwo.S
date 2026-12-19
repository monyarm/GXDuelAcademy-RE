.file "effectDestroyUpToTwo.S"
.thumb
EffectDestroyUpToTwo:
@ name: low confidence, shared by Blast Juggler; Mobius the Frost Monarch
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    ldrb	r2, [r5, #8]
    lsl	r0, r2, #28
    movs	r6, #0
    cmp	r0, #0
    beq	.L_skip_2
.L_loop:
    add	r0, r5, #0
    add	r0, #9
    add	r4, r0, r6
    ldrb	r1, [r4, #0]
    add	r0, r5, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_3
    ldrb	r0, [r4, #0]
    ldrb	r3, [r5, #0]
    lsl	r1, r3, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
.L_skip_3:
    add	r6, #1
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r6, r0
    bge	.L_skip_2
    cmp	r6, #1
    ble	.L_loop
.L_skip_2:
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
