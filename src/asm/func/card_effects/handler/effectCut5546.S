.file "effectCut5546.S"
.thumb
EffectCut5546:
@ used only by cut card 5546 (Disturbance Strategy); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    mov	r8, r1
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r5, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r0
    add	r1, r4, r5
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r6, r0, #1
    orr	r6, r2
    bl	CleanupCardActions
    cmp	r6, #0
    beq	.L_skip_2
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r0, r5, r1
    add	r4, r4, r0
    add	r5, r6, #0
.L_loop:
    ldrb	r0, [r4, #0]
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #16
    bl	SendCardToGraveyard
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_skip_2:
    bl	ProcessCardActions
    movs	r0, #36
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_3
    ldr	r0, =0x00008024
.L_skip_3:
    bl	F_080220D4
    mov	r0, r8
    add	r1, r6, #0
    bl	F_0801B28C
.L_skip:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
