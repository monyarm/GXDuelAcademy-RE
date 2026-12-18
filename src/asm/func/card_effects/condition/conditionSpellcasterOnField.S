.file "conditionSpellcasterOnField.S"
.thumb
ConditionSpellcasterOnField:
@ name: low confidence, shared by Fire Darts; Magical Explosion
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return_2:
    bx	lr
