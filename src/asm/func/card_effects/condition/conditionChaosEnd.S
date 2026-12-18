.file "conditionChaosEnd.S"
.thumb
ConditionChaosEnd:
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    cmp	r0, #6
    bls	.L_skip_10
    movs	r0, #1
    b	.L_return_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #0
.L_return_4:
    bx	lr
