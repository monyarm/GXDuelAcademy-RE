.file "effectTheCreator.S"
.thumb
EffectTheCreator:
    push	{r4, r5, lr}
    add	r4, r0, #0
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
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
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
    cmp	r0, #0
    beq	.L_skip
    ldrh	r1, [r4, #0]
    movs	r0, #255
    lsl	r0, r0, #1
    and	r0, r1
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x0000803C
.L_skip_3:
    lsl	r1, r1, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	DrawDialogueNumber
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #1
    movs	r2, #0
    movs	r3, #0
    bl	F_08026AA4
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #15
    ldrb	r2, [r4, #8]
    and	r0, r2
    cmp	r0, #1
    bne	.L_skip
    ldr	r3, =PlayerDuelData
    ldrb	r2, [r4, #9]
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r5, r0
    cmp	r5, #13
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    movs	r2, #1
    movs	r3, #16
    bl	RecordMonsterSet
    movs	r0, #10
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
