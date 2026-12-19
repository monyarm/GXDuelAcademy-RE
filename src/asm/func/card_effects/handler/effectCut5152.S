.file "effectCut5152.S"
.thumb
EffectCut5152:
@ used only by cut card 5152 (Monster Recovery); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldr	r7, =PlayerDuelData
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r6, r0, #1
    orr	r6, r2
    add	r0, r5, #0
    add	r1, r3, #0
    bl	ConditionHandNotEmpty
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r5, #9]
    add	r0, r5, #0
    bl	CanTargetCut5152
    cmp	r0, #0
    beq	.L_skip
    bl	CleanupCardActions
    ldrb	r0, [r5, #9]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #16
    bl	SendCardToGraveyard
    movs	r4, #0
    cmp	r4, r6
    bge	.L_skip_2
    ldr	r0, =UnkRam_02024A74 - PlayerDuelData
    add	r7, r7, r0
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #16
    bl	SendCardToGraveyard
    add	r4, #1
    cmp	r4, r6
    blt	.L_loop
.L_skip_2:
    bl	ProcessCardActions
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =0x00008024
.L_skip_3:
    add	r0, r1, #0
    bl	F_080220D4
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r6, #0
    bl	F_0801B28C
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
