.file "effectAxeOfDespair.S"
.thumb
EffectAxeOfDespair:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #256
    add	r6, r0, #0
    movs	r0, #30
    ldrb	r2, [r6, #1]
    and	r0, r2
    cmp	r0, #8
    beq	.L_skip
    add	r0, r6, #0
    bl	EffectEquip
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_2
.L_skip:
    ldr	r1, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r1, r2
    ldrb	r5, [r0, #0]
    cmp	r5, #126
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r5, #126
    bgt	.L_skip_5
    cmp	r5, #125
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r5, #127
    beq	.L_skip_9
    cmp	r5, #128
    beq	.L_skip_10
    b	.L_skip_8
.L_skip_10:
    ldrb	r1, [r6, #0]
    movs	r4, #1
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_8
.L_skip_11:
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r3, r3, #24
    movs	r1, #255
    movs	r2, #3
    bl	F_08010FA4
    cmp	r0, #0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    mov	r7, sp
    ldr	r2, =str_5_s_7_has_been_sent_to_the_graveyard_wil_2
    mov	ip, r2
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_14
    ldr	r1, =BaseMemoryAddr
    add	r0, r4, #0
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r4, =card_name_offsets_jp
    ldr	r3, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r2, r5, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_15
    .ltorg
.L_skip_14:
    ldr	r4, =card_name_offsets - 0x4
    ldr	r3, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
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
.L_skip_15:
    add	r2, r1, r0
    add	r0, r7, #0
    mov	r1, ip
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_13
    movs	r0, #248
    lsl	r0, r0, #3
    add	r1, r1, r0
    ldr	r0, =0xFFFFFC03
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
.L_loop:
    movs	r0, #126
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r0, r6, #0
    bl	CostTributeMonster
    cmp	r0, #0
    beq	.L_loop
    movs	r0, #125
    b	.L_skip_2
.L_skip_7:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r4, r6, #23
    lsr	r1, r4, #24
    ldr	r5, =PlayerDuelData
    add	r3, r1, #0
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    add	r4, r1, #0
    movs	r2, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r3, r5
    ldrh	r3, [r3, #36]
    lsl	r3, r3, #17
    lsr	r3, r3, #17
    movs	r2, #1
    bl	F_0801859C
.L_skip_13:
    movs	r0, #100
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #0
.L_skip_2:
    add	sp, #256
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
