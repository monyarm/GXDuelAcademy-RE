.file "effectBanishAfterBattle.S"
.thumb
EffectBanishAfterBattle:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r5, r0, #0
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #100
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r6, #128
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r2, #1
    mov	ip, r2
    mov	r0, ip
    ldrb	r3, [r5, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =PromptState
    add	r1, #80
    add	r0, r0, r1
    mov	r2, ip
    strh	r2, [r0, #0]
    movs	r0, #100
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r4, =card_number_to_id
    ldrh	r3, [r5, #0]
    lsl	r7, r3, #23
    lsr	r1, r7, #24
    movs	r0, #127
    mov	r9, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r7, #24
    add	r0, r6, #0
    and	r0, r2
    lsr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_D_D_CRAZY_BEAST
    add	r2, r3, #0
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    ldr	r0, =CARD_DIMENSIONAL_WARRIOR
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_D_D_WARRIOR_LADY
    cmp	r1, r0
    beq	.L_skip_9
    add	r0, #213
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    movs	r0, #100
    b	.L_skip_6
    .ltorg
.L_skip_9:
    mov	sl, sp
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_10
    ldr	r1, =BaseMemoryAddr
    mov	r0, ip
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r2, =card_name_offsets_jp
    lsr	r1, r7, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r7, #24
    and	r6, r0
    lsr	r0, r6, #7
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r4, =card_name_offsets - 0x4
    ldr	r3, =PlayerDuelData
    lsl	r2, r2, #23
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
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_11:
    add	r2, r1, r0
    mov	r0, sl
    ldr	r1, =str_will_you_remove_this_card_5_s_7_and_your
    bl	ReplaceStringInTemplate2
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    ldrh	r2, [r5, #4]
    lsr	r0, r0, #24
    cmp	r0, r2
    bne	.L_skip_12
    add	r6, sp, #256
    mov	r7, sp
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_13
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r4, =card_name_offsets_jp
    ldr	r3, =PlayerDuelData
    ldrh	r2, [r5, #6]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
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
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r4, =card_name_offsets - 0x4
    ldr	r3, =PlayerDuelData
    ldrh	r2, [r5, #6]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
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
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_14:
    add	r2, r1, r0
    add	r0, r6, #0
    add	r1, r7, #0
    bl	ReplaceStringInTemplate2
    b	.L_skip_15
    .ltorg
.L_skip_12:
    add	r6, sp, #256
    mov	r7, sp
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_16
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r4, =card_name_offsets_jp
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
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
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r4, =card_name_offsets - 0x4
    ldr	r3, =PlayerDuelData
    ldrh	r2, [r5, #4]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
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
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_17:
    add	r2, r1, r0
    add	r0, r6, #0
    add	r1, r7, #0
    bl	ReplaceStringInTemplate2
.L_skip_15:
    add	r0, sp, #256
    bl	AskYesOrNoQuestion
    movs	r0, #100
    b	.L_skip_6
    .ltorg
.L_skip_2:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_18
    b	.L_skip_4
.L_skip_18:
    bl	CleanupCardActions
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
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
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_D_D_WARRIOR_LADY
    cmp	r1, r0
    beq	.L_skip_19
    cmp	r1, r0
    bgt	.L_skip_20
    ldr	r0, =CARD_DIMENSIONAL_WARRIOR
    cmp	r1, r0
    beq	.L_skip_19
    b	.L_skip_21
    .ltorg
.L_skip_20:
    ldr	r0, =CARD_D_D_ASSAILANT
    cmp	r1, r0
    bne	.L_skip_21
.L_skip_19:
    ldr	r4, =PlayerDuelData
    ldrh	r2, [r5, #4]
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_22
    cmp	r3, #17
    bne	.L_skip_21
.L_skip_22:
    ldrh	r0, [r5, #4]
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #2
    orr	r1, r2
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
.L_skip_21:
    ldr	r4, =PlayerDuelData
    ldrh	r2, [r5, #6]
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_23
    cmp	r3, #17
    bne	.L_skip_24
.L_skip_23:
    ldrh	r0, [r5, #6]
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #2
    orr	r1, r2
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
.L_skip_24:
    bl	ProcessCardActions
    movs	r0, #10
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_skip_6:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
