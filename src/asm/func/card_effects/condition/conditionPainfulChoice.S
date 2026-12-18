.file "conditionPainfulChoice.S"
.thumb
ConditionPainfulChoice:
    movs	r3, #0
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #4
    bls	.L_skip
    movs	r3, #1
.L_skip:
    add	r0, r3, #0
    bx	lr
    .ltorg
