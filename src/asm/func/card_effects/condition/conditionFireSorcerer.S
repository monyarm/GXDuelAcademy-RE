.file "conditionFireSorcerer.S"
.thumb
ConditionFireSorcerer:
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
    cmp	r0, #1
    bls	.L_skip_3
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_3:
    bx	lr
