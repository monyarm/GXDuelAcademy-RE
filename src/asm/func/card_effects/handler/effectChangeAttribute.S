.file "effectChangeAttribute.S"
.thumb
EffectChangeAttribute:
    push	{r4, r5, lr}
    add	r5, r0, #0
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r3, #61
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =0x0000803D
.L_skip:
    ldrh	r0, [r5, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    ldrb	r2, [r5, #9]
    add	r0, r3, #0
    bl	DrawDialogueNumber
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r5, [r5, #0]
    lsl	r5, r5, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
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
    ldr	r1, =CARD_HOMUNCULUS_THE_ALCHEMIC_BEING
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    lsr	r0, r5, #24
    bl	F_08018850
.L_skip_2:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
