.file "effectCut6101.S"
.thumb
EffectCut6101:
@ used only by cut card 6101 (Dark Mimic LV1); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    add	r2, r1, #0
    ldr	r0, [r6, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #140
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #127
    beq	.L_skip_2
    cmp	r5, #128
    bne	.L_skip_3
    add	r0, r6, #0
    add	r1, r2, #0
    bl	ConditionGraveyardHasMonster
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #15
    ldrb	r1, [r6, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_3
    ldr	r4, =PlayerDuelData
    ldrb	r2, [r6, #9]
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r5, r2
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
    beq	.L_skip_4
    cmp	r3, #15
    bne	.L_skip_3
.L_skip_4:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r6, #9]
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x0000803B
.L_skip_5:
    ldrb	r1, [r6, #9]
    add	r0, r2, #0
    movs	r2, #14
    bl	DrawDialogueNumber
    movs	r0, #10
    b	.L_return
    .ltorg
.L_skip:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r1, #1
    bl	F_0801B28C
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
