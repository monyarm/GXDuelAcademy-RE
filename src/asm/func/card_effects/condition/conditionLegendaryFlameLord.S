.file "conditionLegendaryFlameLord.S"
.thumb
ConditionLegendaryFlameLord:
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r0, #0]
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
    add	r1, #59
    ldrb	r1, [r1, #0]
    cmp	r1, #2
    bls	.L_skip_4
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return_2:
    bx	lr
