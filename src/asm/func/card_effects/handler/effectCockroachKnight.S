.file "effectCockroachKnight.S"
.thumb
EffectCockroachKnight:
    push	{r4, r5, lr}
    add	r1, r0, #0
    movs	r0, #30
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #8
    bne	.L_skip
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r1, [r1, #0]
    lsl	r4, r1, #23
    lsr	r1, r4, #24
    ldr	r5, =PlayerDuelData
    add	r3, r1, #0
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    add	r4, r1, #0
    movs	r2, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r3, r5
    ldrh	r3, [r3, #36]
    lsl	r3, r3, #17
    lsr	r3, r3, #17
    movs	r2, #1
    bl	F_0801859C
.L_skip:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
