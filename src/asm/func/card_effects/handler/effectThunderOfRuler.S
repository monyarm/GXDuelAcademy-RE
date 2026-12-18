.file "effectThunderOfRuler.S"
.thumb
EffectThunderOfRuler:
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    sub	r0, #98
    add	r1, r1, r0
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_4:
    movs	r0, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
