.file "conditionCut4657.S"
.thumb
ConditionCut4657:
@ used only by cut card 4657 (Kunai with Chain); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #10
    cmp	r0, r1
    bne	.L_skip
    ldrb	r4, [r5, #4]
    ldrh	r0, [r5, #4]
    lsr	r6, r0, #8
    add	r0, r4, #0
    add	r1, r6, #0
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r6, #0
    bl	F_0800E8D0
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    cmp	r0, r4
    bne	.L_skip_2
.L_skip:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #1
    movs	r2, #0
    bl	F_08010C10
    cmp	r0, #0
    bgt	.L_skip_2
    movs	r0, #0
    b	.L_return
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
