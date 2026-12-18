.file "effectMetamorphosis.S"
.thumb
EffectMetamorphosis:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    ldrb	r6, [r4, #9]
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r5, [r0, #0]
    cmp	r5, #127
    beq	.L_skip_2
    cmp	r5, #128
    bne	.L_skip
    add	r0, r4, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r6, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r6, r5
    asr	r2, r6, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #11
    bne	.L_skip
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r6, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #120
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
