.file "effectSpellCounterTribute.S"
.thumb
EffectSpellCounterTribute:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #126
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r6, #126
    bgt	.L_skip_5
    cmp	r6, #125
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_2
    .ltorg
.L_skip_5:
    cmp	r6, #127
    beq	.L_skip_8
    cmp	r6, #128
    beq	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    ldrh	r1, [r7, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    mov	r8, r1
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    add	r1, r6, #0
    and	r1, r3
    lsr	r1, r1, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r2, r2, r1
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    ldr	r0, =str_there_is_no_card_you_can_special_summon
    bl	AskQuestion
    b	.L_skip_2
    .ltorg
.L_skip_10:
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r6, r2
    lsr	r0, r6, #7
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	F_08072ECC
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #126
    b	.L_return
.L_skip_12:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_8:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    and	r1, r6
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
    ldrh	r2, [r1, #0]
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_4:
    ldr	r0, =DuelState
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	F_08022084
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r4, =DuelState
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    ldr	r5, =PlayerDuelData
    ldr	r2, [r4, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r3, #127
    add	r1, r2, #0
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #12
    bne	.L_skip_13
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r1, =0x00008024
.L_skip_14:
    add	r0, r1, #0
    bl	F_080220D4
.L_skip_13:
    movs	r0, #100
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
