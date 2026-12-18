.file "effectBindMonster.S"
.thumb
EffectBindMonster:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_NIGHTMARE_WHEEL
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABF0
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r4, #15
    ldrb	r2, [r5, #8]
    and	r4, r2
    cmp	r4, #1
    bne	.L_skip_2
    ldrb	r1, [r5, #9]
    add	r0, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r0, [r5, #0]
    and	r4, r0
    movs	r0, #74
    cmp	r4, #0
    beq	.L_skip_3
    ldr	r0, =0x0000804A
.L_skip_3:
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    ldrb	r2, [r5, #9]
    movs	r3, #3
    bl	DrawDialogueText
.L_skip_2:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
