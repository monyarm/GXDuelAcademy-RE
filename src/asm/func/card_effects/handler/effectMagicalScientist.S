.file "effectMagicalScientist.S"
.thumb
EffectMagicalScientist:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    add	r7, r0, #0
    mov	r8, r1
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r2, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #127
    beq	.L_skip_3
    cmp	r6, #127
    bgt	.L_skip_4
    cmp	r6, #126
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r6, #128
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r1, [r7, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r6, r3
    lsr	r3, r6, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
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
    cmp	r0, #0
    bne	.L_skip_8
    add	r0, r7, #0
    mov	r1, r8
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip_2
.L_skip_8:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r3, =PlayerDuelData
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	F_08072ECC
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #126
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_2
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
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
    b	.L_skip_10
    .ltorg
.L_skip_6:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r4, =DuelState
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    str	r2, [sp, #0]
    movs	r2, #0
    movs	r3, #1
    bl	RecordMonsterSummon
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r1, r7, #23
    lsr	r1, r1, #24
    ldr	r2, [r4, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r3, #4
    bl	F_0801A5BC
    movs	r0, #125
    b	.L_skip_10
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_10:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
