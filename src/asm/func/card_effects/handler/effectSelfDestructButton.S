.file "effectSelfDestructButton.S"
.thumb
EffectSelfDestructButton:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrb	r2, [r4, #0]
    movs	r7, #1
    add	r0, r7, #0
    and	r0, r2
    movs	r3, #42
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r3, =0x0000802A
.L_skip_2:
    ldr	r6, =PlayerDuelData
    lsl	r2, r2, #31
    lsr	r0, r2, #31
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    lsr	r2, r2, #31
    add	r0, r2, #0
    mul	r0, r5
    add	r0, r0, r6
    ldrh	r2, [r0, #2]
    add	r0, r3, #0
    bl	DrawDialogueNumber
    ldrb	r2, [r4, #0]
    add	r0, r7, #0
    and	r0, r2
    movs	r3, #42
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r3, =0x0000802A
.L_skip_3:
    lsl	r2, r2, #31
    lsr	r0, r2, #31
    sub	r0, r7, r0
    mul	r0, r5
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    lsr	r2, r2, #31
    sub	r2, r7, r2
    add	r0, r2, #0
    mul	r0, r5
    add	r0, r0, r6
    ldrh	r2, [r0, #2]
    add	r0, r3, #0
    bl	DrawDialogueNumber
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
