.file "effectGravekeepersSpy.S"
.thumb
EffectGravekeepersSpy:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r2, [r7, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r5, [r0, #0]
    cmp	r5, #128
    bne	.L_skip
    add	r0, r7, #0
    bl	ConditionGraveyardHasMonster
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #15
    ldrb	r1, [r7, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldrb	r6, [r7, #9]
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r6, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r5, r6
    lsr	r2, r5, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #12
    bne	.L_skip
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    add	r1, r6, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #120
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
