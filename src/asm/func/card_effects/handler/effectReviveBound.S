.file "effectReviveBound.S"
.thumb
EffectReviveBound:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r2, [r6, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r4, [r0, #0]
    cmp	r4, #10
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r4, #128
    beq	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    add	r0, r6, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r4, #0
    and	r0, r2
    lsr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    movs	r0, #15
    ldrb	r1, [r6, #8]
    and	r0, r1
    cmp	r0, #1
    beq	.L_skip_10
    b	.L_skip_8
.L_skip_10:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bgt	.L_skip_11
    b	.L_skip_8
.L_skip_11:
    ldrb	r5, [r6, #9]
    add	r0, r5, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r4
    lsr	r0, r0, #7
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #13
    bne	.L_skip_8
    ldr	r3, =card_number_to_id
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r4, r2
    lsr	r0, r4, #7
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_MIRACLE_RESTORING
    cmp	r2, r0
    beq	.L_skip_12
    cmp	r2, r0
    bgt	.L_skip_13
    ldr	r0, =CARD_CALL_OF_THE_HAUNTED
    cmp	r2, r0
    beq	.L_skip_14
    cmp	r2, r0
    bgt	.L_skip_15
    sub	r0, #23
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_CATHEDRAL_OF_NOBLES
    cmp	r2, r0
    beq	.L_skip_12
    ldr	r0, =0x000015E6
.L_skip_16:
    cmp	r2, r0
    beq	.L_skip_14
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_RE_FUSION
    cmp	r2, r0
    bgt	.L_skip_17
    sub	r0, #1
    cmp	r2, r0
    bge	.L_skip_12
    sub	r0, #201
    cmp	r2, r0
    beq	.L_skip_18
    b	.L_skip_8
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_BATTERY_CHARGER
    cmp	r2, r0
    beq	.L_skip_12
    add	r0, #91
    cmp	r2, r0
    beq	.L_skip_12
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r1, #16
    str	r1, [sp, #0]
    add	r1, r5, #0
    movs	r2, #0
    b	.L_skip_19
.L_skip_18:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r1, #16
    str	r1, [sp, #0]
    add	r1, r5, #0
    movs	r2, #1
.L_skip_19:
    movs	r3, #1
    bl	RecordMonsterSummon
    movs	r0, #127
    b	.L_skip_20
.L_skip_12:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #16
    bl	RecordMonsterSet
    movs	r0, #127
    b	.L_skip_20
.L_skip_8:
    movs	r0, #10
    b	.L_skip_20
.L_skip_4:
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r4, [r0, #0]
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r4, r0
    beq	.L_skip_21
    cmp	r4, r0
    bgt	.L_skip_22
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r4, r0
    beq	.L_skip_21
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    ldr	r0, =CARD_RE_FUSION
    cmp	r4, r0
    bgt	.L_skip_2
    sub	r0, #1
    cmp	r4, r0
    blt	.L_skip_2
.L_skip_21:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	F_080184C0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r4, [r0, #0]
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r4, r0
    beq	.L_skip_23
    cmp	r4, r0
    bgt	.L_skip_24
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r4, r0
    beq	.L_skip_23
    add	r0, #23
    cmp	r4, r0
    beq	.L_skip_25
    b	.L_skip_2
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_SOUL_RESURRECTION
    cmp	r4, r0
    beq	.L_skip_25
    cmp	r4, r0
    blt	.L_skip_2
    add	r0, #202
    cmp	r4, r0
    bgt	.L_skip_2
    sub	r0, #1
    cmp	r4, r0
    blt	.L_skip_2
.L_skip_23:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    ldrb	r2, [r6, #9]
    bl	F_0801A600
    b	.L_skip_2
    .ltorg
.L_skip_25:
    movs	r0, #1
    ldrb	r2, [r6, #0]
    and	r0, r2
    movs	r4, #74
    cmp	r0, #0
    beq	.L_skip_26
    ldr	r4, =0x0000804A
.L_skip_26:
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    ldrb	r2, [r6, #9]
    add	r0, r4, #0
    movs	r3, #3
    bl	DrawDialogueText
.L_skip_2:
    movs	r0, #0
.L_skip_20:
    add	sp, #4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
