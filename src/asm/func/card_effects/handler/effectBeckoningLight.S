.file "effectBeckoningLight.S"
.thumb
EffectBeckoningLight:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r2, [r6, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r3, =0x000007C6
    add	r0, r0, r3
    ldrb	r2, [r0, #0]
    cmp	r2, #127
    beq	.L_skip_3
    cmp	r2, #127
    bgt	.L_skip_4
    cmp	r2, #126
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r2, #128
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    add	r0, r6, #0
    bl	ConditionBeckoningLight
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r7, =PlayerDuelData
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    bge	.L_skip_9
    movs	r1, #1
    mov	r8, r1
.L_loop:
    lsl	r1, r3, #31
    lsr	r0, r1, #31
    mul	r0, r5
    add	r0, r4, r0
    ldr	r3, =UnkRam_02024A74 - PlayerDuelData
    add	r2, r7, r3
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    mov	r2, r8
    orr	r1, r2
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    add	r4, #1
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop
.L_skip_9:
    bl	ProcessCardActions
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    ldr	r2, =PlayerDuelData
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    add	r0, r6, #0
    bl	F_080516C8
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_3:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r1, r3, #24
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	F_0805AEB0
    ldrb	r2, [r6, #10]
    lsl	r1, r2, #8
    ldrb	r6, [r6, #9]
    orr	r1, r6
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r3, [r2, #31]
    and	r0, r3
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_6:
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r4, r0
    bge	.L_skip_10
    ldr	r5, =DuelState
.L_loop_2:
    ldr	r0, [r5, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #4
    bl	SendCardToGraveyard
    add	r5, #4
    add	r4, #1
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_10:
    bl	ProcessCardActions
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
