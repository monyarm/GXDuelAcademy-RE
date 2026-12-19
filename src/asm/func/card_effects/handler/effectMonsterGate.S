.file "effectMonsterGate.S"
.thumb
EffectMonsterGate:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #128
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r5, #8]
    and	r0, r4
    strb	r0, [r5, #8]
    movs	r7, #0
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r1
    mov	r4, sl
    mul	r4, r0
    add	r0, r4, #0
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    add	r1, r2, #0
    cmp	r7, r0
    bge	.L_skip_5
    ldr	r4, =PlayerDuelData
    mov	r9, r4
    mov	r8, sl
.L_loop:
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r7, r0
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    movs	r1, #127
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r6, #7
    mov	r2, r8
    mul	r2, r1
    add	r1, r2, #0
    add	r0, r0, r1
    mov	r1, r9
    add	r4, r0, r1
    ldrh	r2, [r4, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_6
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #17
    bl	F_080DCE18
    cmp	r0, #0
    bne	.L_skip_6
    ldrb	r4, [r5, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r6, #0
    bl	F_0806DCC0
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    add	r7, #1
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    ldr	r4, =PlayerDuelData
    add	r0, r0, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    add	r1, r2, #0
    cmp	r7, r0
    blt	.L_loop
.L_skip_5:
    movs	r0, #1
    and	r0, r1
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r1, =0x00008024
.L_skip_8:
    add	r0, r1, #0
    bl	F_080220D4
    b	.L_skip_2
    .ltorg
.L_skip_3:
    bl	CleanupCardActions
    movs	r7, #0
    ldr	r0, =PlayerDuelData
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    ldr	r4, =UnkRam_02024AF4 - PlayerDuelData
    add	r0, r0, r4
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    ldrb	r4, [r5, #9]
    cmp	r1, r4
    beq	.L_skip_9
    mov	r8, r3
    add	r6, r0, #0
.L_loop_2:
    lsl	r0, r2, #31
    lsr	r1, r0, #31
    mov	r2, r8
    mul	r2, r1
    add	r1, r2, #0
    add	r1, r7, r1
    add	r1, r1, r6
    ldrb	r4, [r1, #0]
    lsr	r0, r0, #31
    add	r1, r4, #0
    bl	F_0801AAD4
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #1
    bl	SendCardToGraveyard
    add	r7, #1
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r7, r0
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    ldrb	r4, [r5, #9]
    cmp	r0, r4
    bne	.L_loop_2
.L_skip_9:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrb	r2, [r5, #9]
    movs	r0, #127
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
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_DUST_SPIRIT
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #9
    cmp	r1, r0
    blt	.L_skip_12
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_TSUKUYOMI
    cmp	r1, r0
    bne	.L_skip_12
.L_skip_10:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
.L_loop_3:
    lsr	r0, r0, #31
    ldrb	r1, [r5, #9]
    bl	F_0801AAD4
    ldrb	r0, [r5, #9]
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    movs	r1, #1
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	CheckPlayerCanActivateEffects
    cmp	r0, #0
    bne	.L_skip_13
    ldrb	r4, [r5, #0]
    lsl	r0, r4, #31
    b	.L_loop_3
.L_skip_13:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_14
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    b	.L_loop_3
.L_skip_14:
    bl	ProcessCardActions
    ldrb	r4, [r5, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldrb	r1, [r5, #9]
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #10
    b	.L_return
.L_skip_7:
    add	r0, r5, #0
    add	r1, r6, #0
    bl	F_08051650
    movs	r0, #127
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
