.file "conditionTurnFaceDown.S"
.thumb
ConditionTurnFaceDown:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r6, r1, #0
    ldr	r2, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r2, r1
    ldrb	r3, [r0, #0]
    lsl	r1, r3, #30
    ldrb	r5, [r4, #0]
    lsl	r0, r5, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    add	r5, r2, #0
    cmp	r1, r0
    bne	.L_skip
    lsl	r0, r3, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_2
    cmp	r0, #4
    bne	.L_skip
.L_skip_2:
    ldrh	r0, [r4, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip
    lsr	r0, r3, #24
    movs	r1, #19
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r6, #0
    bl	ConditionFaceUpMonster
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
