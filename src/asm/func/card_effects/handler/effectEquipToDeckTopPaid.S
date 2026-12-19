.file "effectEquipToDeckTopPaid.S"
.thumb
EffectEquipToDeckTopPaid:
@ name: low confidence, shared by Horn of Light; Malevolent Nuzzler; Rod of the Mind's Eye
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r4, r0, #0
    movs	r0, #30
    ldrb	r2, [r4, #1]
    and	r0, r2
    cmp	r0, #8
    beq	.L_skip
    add	r0, r4, #0
    bl	EffectEquip
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #127
    beq	.L_skip_3
    cmp	r6, #128
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r5
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    ldr	r0, =0x000001F3
    mov	ip, r2
    cmp	r1, r0
    bhi	.L_skip_6
    b	.L_skip_5
.L_skip_6:
    mov	r7, sp
    ldr	r2, =str_5_s_7_has_been_sent_to_the_graveyard_wil
    mov	r8, r2
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_7
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r3, =card_name_offsets_jp
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r6, r2
    lsr	r0, r6, #7
    mul	r0, r5
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_8
    .ltorg
.L_skip_7:
    ldr	r3, =card_name_offsets - 0x4
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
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
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_8:
    add	r2, r1, r0
    add	r0, r7, #0
    mov	r1, r8
    bl	ReplaceStringInTemplate2
    add	r4, sp, #256
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r4, #0
    mov	r1, sp
    bl	F_080E1FF0
    add	r0, r4, #0
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABD0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r4, r4, #23
    lsr	r1, r4, #24
    ldr	r5, =PlayerDuelData
    add	r2, r1, #0
    and	r2, r6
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
.L_skip_9:
    movs	r0, #100
    b	.L_skip_2
    .ltorg
.L_skip_5:
    movs	r0, #0
.L_skip_2:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
