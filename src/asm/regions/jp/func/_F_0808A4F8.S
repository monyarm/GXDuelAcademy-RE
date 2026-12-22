.file "_F_0808A4F8.S"
.thumb
.balign 4
F_0808A4F8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #256
    movs	r7, #2
    movs	r0, #1
    bl	F_08089794
    ldr	r2, .L_data_1
    ldr	r0, .L_data_2
    add	r1, r2, r0
    movs	r0, #224
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_2
    ldr	r0, .L_data_3
    add	r1, r2, r0
    movs	r0, #254
    lsl	r0, r0, #6
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_2
    ldr	r0, .L_data_4
    add	r1, r2, r0
    movs	r0, #66
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_2
    ldr	r0, .L_data_5
    add	r1, r2, r0
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_2
    ldr	r0, .L_data_6
    add	r1, r2, r0
    movs	r0, #254
    lsl	r0, r0, #5
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_2
    b	.L_loc_15
.L_loc_2:
    ldr	r2, .L_data_7
    ldr	r4, .L_data_8
    movs	r0, #10
    add	r1, r7, #0
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r7, #14
    ldr	r5, .L_data_1
    ldr	r2, .L_data_2
    add	r1, r5, r2
    movs	r0, #224
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_3
    ldr	r0, .L_data_9
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
.L_loc_3:
    movs	r4, #0
    ldr	r0, .L_data_3
    add	r1, r5, r0
    ldrh	r2, [r1, #0]
    lsl	r0, r2, #18
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_loc_5
    add	r6, r1, #0
.L_loc_4:
    ldr	r1, .L_data_10
    add	r0, r5, r1
    add	r0, r4, r0
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, .L_data_11
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #34
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
    add	r4, #1
    ldrh	r2, [r6, #0]
    lsl	r0, r2, #18
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loc_4
.L_loc_5:
    ldr	r6, .L_data_1
    ldr	r0, .L_data_4
    add	r4, r6, r0
    movs	r0, #2
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_6
    ldr	r0, .L_data_12
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
.L_loc_6:
    movs	r5, #64
    add	r0, r5, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_loc_7
    ldr	r0, .L_data_13
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
.L_loc_7:
    ldr	r2, .L_data_5
    add	r1, r6, r2
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_8
    ldr	r0, .L_data_14
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
.L_loc_8:
    ldr	r0, .L_data_6
    add	r4, r6, r0
    movs	r0, #4
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_9
    ldr	r0, .L_data_15
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
.L_loc_9:
    add	r0, r5, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_loc_10
    ldr	r0, .L_data_16
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
.L_loc_10:
    movs	r0, #128
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_loc_11
    ldr	r0, .L_data_17
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
.L_loc_11:
    ldr	r0, .L_data_18
    add	r4, r6, r0
    movs	r0, #7
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_12
    ldr	r0, .L_data_19
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
.L_loc_12:
    movs	r0, #8
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_loc_13
    ldr	r0, .L_data_20
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
.L_loc_13:
    movs	r0, #16
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_loc_14
    ldr	r0, .L_data_21
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #14
.L_loc_14:
    add	r7, #4
.L_loc_15:
    ldr	r0, .L_data_1
    mov	r8, r0
    ldr	r6, .L_data_22
    add	r6, r8
    ldr	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_loc_16
    ldr	r5, .L_data_7
    ldr	r4, .L_data_23
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r7, #14
    ldr	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    add	r2, r5, #0
    bl	F_080E089C
    ldr	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    movs	r2, #1
    bl	F_080E089C
    add	r7, #16
.L_loc_16:
    ldr	r6, .L_data_24
    add	r6, r8
    ldr	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_loc_17
    ldr	r5, .L_data_7
    ldr	r4, .L_data_25
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r7, #14
    ldr	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    add	r2, r5, #0
    bl	F_080E089C
    ldr	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    movs	r2, #1
    bl	F_080E089C
    add	r7, #16
.L_loc_17:
    ldr	r6, .L_data_26
    add	r6, r8
    ldrh	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_loc_18
    ldr	r5, .L_data_7
    ldr	r4, .L_data_27
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r7, #14
    ldrh	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    add	r2, r5, #0
    bl	F_080E089C
    ldrh	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    movs	r2, #1
    bl	F_080E089C
    add	r7, #16
.L_loc_18:
    ldr	r6, .L_data_28
    add	r6, r8
    ldrh	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_loc_19
    ldr	r5, .L_data_7
    ldr	r4, .L_data_29
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r7, #14
    ldrh	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    add	r2, r5, #0
    bl	F_080E089C
    ldrh	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    movs	r2, #1
    bl	F_080E089C
    add	r7, #16
.L_loc_19:
    ldr	r1, .L_data_6
    add	r1, r8
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_20
    b	.L_loc_26
.L_loc_20:
    mov	r4, sp
    ldr	r0, .L_data_30
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_22
    ldr	r1, .L_data_31
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_22
    ldr	r0, .L_data_32
    bl	CardIdToNumber
    b	.L_loc_21
.L_data_1:
    .word Duelist
.L_data_2:
    .word Duelist_unk_2AEA_0
.L_data_3:
    .word Duelist_unk_2AA8_0
.L_data_4:
    .word Duelist_unk_2AEB_0
.L_data_5:
    .word Duelist_unk_2AEE_0
.L_data_6:
    .word Duelist_unk_2AF0_0
.L_data_7:
    .word 0x00002007
.L_data_8:
    .word str_effects_that_can_be_used_during_turn
.L_data_9:
    .word CARD_ORD_4667
.L_data_10:
    .word Duelist_unk_2AAA
.L_data_11:
    .word DUELIST_SIZE
.L_data_12:
    .word CARD_WABOKU
.L_data_13:
    .word CARD_ORD_5267
.L_data_14:
    .word CARD_ORD_5550
.L_data_15:
    .word CARD_BURST_STREAM_OF_DESTRUCTION
.L_data_16:
    .word CARD_MOKEY_MOKEY_SMACKDOWN
.L_data_17:
    .word CARD_THREATENING_ROAR
.L_data_18:
    .word 0x00002AF1
.L_data_19:
    .word CARD_ORD_6284
.L_data_20:
    .word CARD_WINGED_KURIBOH
.L_data_21:
    .word CARD_KAMINOTE_BLOW
.L_data_22:
    .word 0x00002B10
.L_data_23:
    .word str_total_damage_dealt_to_opponent
.L_data_24:
    .word 0x00002B14
.L_data_25:
    .word str_total_damage_dealt_in_battle
.L_data_26:
    .word 0x00002B18
.L_data_27:
    .word str_of_opponent_s_monsters_destroyed
.L_data_28:
    .word 0x00002B1A
.L_data_29:
    .word str_of_monsters_destroyed_in_battle
.L_data_30:
    .word rom_game_code + 0x2
.L_data_31:
    .word SaveData
.L_data_32:
    .word CARD_FINAL_COUNTDOWN
.L_loc_21:
    ldr	r1, .L_data_33
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_34
    b	.L_loc_23
    .hword 0x0000
.L_data_33:
    .word card_name_offsets_jp
.L_data_34:
    .word card_names_jp
.L_loc_22:
    ldr	r0, .L_data_35
    bl	CardIdToNumber
    ldr	r1, .L_data_36
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_37
.L_loc_23:
    add	r1, r1, r0
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, .L_data_38
    mov	r0, sp
    bl	StrCat
    ldr	r5, .L_data_39
    mov	r0, sp
    add	r1, r5, #0
    bl	StrCat
    ldr	r1, .L_data_40
    mov	r0, sp
    bl	StrCat
    ldr	r6, .L_data_41
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r6, #0
    mov	r3, sp
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    mov	r3, sp
    bl	F_080E03B8
    add	r7, #14
    movs	r1, #202
    mov	r8, r1
    ldr	r1, .L_data_42
    ldr	r2, .L_data_43
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #4
    ldr	r0, .L_data_44
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r0, r2
    cmp	r0, #1
    bhi	.L_loc_24
    add	r5, #18
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r1, r8
    sub	r1, r1, r0
    mov	r8, r1
    b	.L_loc_25
.L_data_35:
    .word CARD_FINAL_COUNTDOWN
.L_data_36:
    .word card_name_offsets
.L_data_37:
    .word card_names
.L_data_38:
    .word str_item_12
.L_data_39:
    .word ui_you
.L_data_40:
    .word str_item_11
.L_data_41:
    .word 0x00002007
.L_data_42:
    .word Duelist
.L_data_43:
    .word Duelist_unk_2AEF_0
.L_data_44:
    .word Duelist_unk_2AF0_0
.L_loc_24:
    add	r5, #30
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r2, r8
    sub	r2, r2, r0
    mov	r8, r2
.L_loc_25:
    ldr	r2, .L_data_45
    ldr	r5, .L_data_46
    ldr	r0, .L_data_47
    add	r6, r5, r0
    ldrb	r1, [r6, #0]
    lsr	r0, r1, #4
    ldr	r1, .L_data_48
    add	r5, r5, r1
    movs	r4, #1
    add	r3, r4, #0
    ldrb	r1, [r5, #0]
    and	r3, r1
    lsl	r3, r3, #4
    orr	r3, r0
    mov	r0, r8
    add	r1, r7, #0
    bl	F_080E089C
    ldrb	r6, [r6, #0]
    lsr	r0, r6, #4
    ldrb	r5, [r5, #0]
    and	r4, r5
    lsl	r4, r4, #4
    orr	r4, r0
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #1
    add	r3, r4, #0
    bl	F_080E089C
    add	r7, #16
.L_loc_26:
    ldr	r1, .L_data_46
    ldr	r2, .L_data_49
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_27
    b	.L_loc_32
.L_loc_27:
    mov	r4, sp
    ldr	r0, .L_data_50
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_28
    ldr	r1, .L_data_51
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_28
    ldr	r0, .L_data_52
    bl	CardIdToNumber
    ldr	r1, .L_data_53
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_54
    b	.L_loc_29
    .hword 0x0000
.L_data_45:
    .word 0x00002007
.L_data_46:
    .word Duelist
.L_data_47:
    .word Duelist_unk_2AEF_0
.L_data_48:
    .word Duelist_unk_2AF0_0
.L_data_49:
    .word 0x000055F8
.L_data_50:
    .word rom_game_code + 0x2
.L_data_51:
    .word SaveData
.L_data_52:
    .word CARD_FINAL_COUNTDOWN
.L_data_53:
    .word card_name_offsets_jp
.L_data_54:
    .word card_names_jp
.L_loc_28:
    ldr	r0, .L_data_55
    bl	CardIdToNumber
    ldr	r1, .L_data_56
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_57
.L_loc_29:
    add	r1, r1, r0
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, .L_data_58
    mov	r0, sp
    bl	StrCat
    ldr	r5, .L_data_59
    mov	r0, sp
    add	r1, r5, #0
    bl	StrCat
    ldr	r1, .L_data_60
    mov	r0, sp
    bl	StrCat
    ldr	r6, .L_data_61
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r6, #0
    mov	r3, sp
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    mov	r3, sp
    bl	F_080E03B8
    add	r7, #14
    movs	r0, #202
    mov	r8, r0
    ldr	r1, .L_data_62
    ldr	r2, .L_data_63
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #4
    ldr	r0, .L_data_64
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r0, r2
    cmp	r0, #1
    bhi	.L_loc_30
    add	r5, #24
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r1, r8
    sub	r1, r1, r0
    mov	r8, r1
    b	.L_loc_31
.L_data_55:
    .word CARD_FINAL_COUNTDOWN
.L_data_56:
    .word card_name_offsets
.L_data_57:
    .word card_names
.L_data_58:
    .word str_item_12
.L_data_59:
    .word ui_opponent
.L_data_60:
    .word str_item_11
.L_data_61:
    .word 0x00002007
.L_data_62:
    .word Duelist
.L_data_63:
    .word 0x000055F7
.L_data_64:
    .word 0x000055F8
.L_loc_30:
    add	r5, #36
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r2, r8
    sub	r2, r2, r0
    mov	r8, r2
.L_loc_31:
    ldr	r2, .L_data_65
    ldr	r5, .L_data_66
    ldr	r0, .L_data_67
    add	r6, r5, r0
    ldrb	r1, [r6, #0]
    lsr	r0, r1, #4
    ldr	r1, .L_data_68
    add	r5, r5, r1
    movs	r4, #1
    add	r3, r4, #0
    ldrb	r1, [r5, #0]
    and	r3, r1
    lsl	r3, r3, #4
    orr	r3, r0
    mov	r0, r8
    add	r1, r7, #0
    bl	F_080E089C
    ldrb	r6, [r6, #0]
    lsr	r0, r6, #4
    ldrb	r5, [r5, #0]
    and	r4, r5
    lsl	r4, r4, #4
    orr	r4, r0
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080E089C
    add	r7, #16
.L_loc_32:
    ldr	r1, .L_data_66
    ldr	r2, .L_data_69
    add	r1, r1, r2
    movs	r0, #224
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_33
    b	.L_loc_38
.L_loc_33:
    mov	r4, sp
    ldr	r0, .L_data_70
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_34
    ldr	r1, .L_data_71
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_34
    ldr	r0, .L_data_72
    bl	CardIdToNumber
    ldr	r1, .L_data_73
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_74
    b	.L_loc_35
    .hword 0x0000
.L_data_65:
    .word 0x00002007
.L_data_66:
    .word Duelist
.L_data_67:
    .word 0x000055F7
.L_data_68:
    .word 0x000055F8
.L_data_69:
    .word Duelist_unk_2AEA_0
.L_data_70:
    .word rom_game_code + 0x2
.L_data_71:
    .word SaveData
.L_data_72:
    .word CARD_ORD_4667
.L_data_73:
    .word card_name_offsets_jp
.L_data_74:
    .word card_names_jp
.L_loc_34:
    ldr	r0, .L_data_75
    bl	CardIdToNumber
    ldr	r1, .L_data_76
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_77
.L_loc_35:
    add	r1, r1, r0
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, .L_data_78
    mov	r0, sp
    bl	StrCat
    ldr	r5, .L_data_79
    mov	r0, sp
    add	r1, r5, #0
    bl	StrCat
    ldr	r1, .L_data_80
    mov	r0, sp
    bl	StrCat
    ldr	r6, .L_data_81
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r6, #0
    mov	r3, sp
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    mov	r3, sp
    bl	F_080E03B8
    add	r7, #14
    movs	r0, #202
    mov	r8, r0
    ldr	r0, .L_data_82
    ldr	r1, .L_data_83
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #1
    bhi	.L_loc_36
    add	r5, #18
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r2, r8
    sub	r2, r2, r0
    mov	r8, r2
    b	.L_loc_37
    .hword 0x0000
.L_data_75:
    .word CARD_ORD_4667
.L_data_76:
    .word card_name_offsets
.L_data_77:
    .word card_names
.L_data_78:
    .word str_item_12
.L_data_79:
    .word ui_you
.L_data_80:
    .word str_item_11
.L_data_81:
    .word 0x00002007
.L_data_82:
    .word Duelist
.L_data_83:
    .word Duelist_unk_2AEA_0
.L_loc_36:
    add	r5, #30
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r1, r8
    sub	r1, r1, r0
    mov	r8, r1
.L_loc_37:
    ldr	r2, .L_data_84
    ldr	r4, .L_data_85
    ldr	r0, .L_data_86
    add	r4, r4, r0
    ldrb	r1, [r4, #0]
    lsr	r3, r1, #5
    mov	r0, r8
    add	r1, r7, #0
    bl	F_080E089C
    ldrb	r4, [r4, #0]
    lsr	r3, r4, #5
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #1
    bl	F_080E089C
    add	r7, #16
.L_loc_38:
    ldr	r1, .L_data_85
    ldr	r2, .L_data_87
    add	r1, r1, r2
    movs	r0, #224
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_39
    b	.L_loc_44
.L_loc_39:
    mov	r4, sp
    ldr	r0, .L_data_88
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_40
    ldr	r1, .L_data_89
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_40
    ldr	r0, .L_data_90
    bl	CardIdToNumber
    ldr	r1, .L_data_91
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_92
    b	.L_loc_41
.L_data_84:
    .word 0x00002007
.L_data_85:
    .word Duelist
.L_data_86:
    .word Duelist_unk_2AEA_0
.L_data_87:
    .word 0x000055F2
.L_data_88:
    .word rom_game_code + 0x2
.L_data_89:
    .word SaveData
.L_data_90:
    .word CARD_ORD_4667
.L_data_91:
    .word card_name_offsets_jp
.L_data_92:
    .word card_names_jp
.L_loc_40:
    ldr	r0, .L_data_93
    bl	CardIdToNumber
    ldr	r1, .L_data_94
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_95
.L_loc_41:
    add	r1, r1, r0
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, .L_data_96
    mov	r0, sp
    bl	StrCat
    ldr	r5, .L_data_97
    mov	r0, sp
    add	r1, r5, #0
    bl	StrCat
    ldr	r1, .L_data_98
    mov	r0, sp
    bl	StrCat
    ldr	r6, .L_data_99
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r6, #0
    mov	r3, sp
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    mov	r3, sp
    bl	F_080E03B8
    add	r7, #14
    movs	r0, #202
    mov	r8, r0
    ldr	r0, .L_data_100
    ldr	r1, .L_data_101
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #1
    bhi	.L_loc_42
    add	r5, #24
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r2, r8
    sub	r2, r2, r0
    mov	r8, r2
    b	.L_loc_43
    .hword 0x0000
.L_data_93:
    .word CARD_ORD_4667
.L_data_94:
    .word card_name_offsets
.L_data_95:
    .word card_names
.L_data_96:
    .word str_item_12
.L_data_97:
    .word ui_opponent
.L_data_98:
    .word str_item_11
.L_data_99:
    .word 0x00002007
.L_data_100:
    .word Duelist
.L_data_101:
    .word 0x000055F2
.L_loc_42:
    add	r5, #36
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r1, r8
    sub	r1, r1, r0
    mov	r8, r1
.L_loc_43:
    ldr	r2, .L_data_102
    ldr	r4, .L_data_103
    ldr	r0, .L_data_104
    add	r4, r4, r0
    ldrb	r1, [r4, #0]
    lsr	r3, r1, #5
    mov	r0, r8
    add	r1, r7, #0
    bl	F_080E089C
    ldrb	r4, [r4, #0]
    lsr	r3, r4, #5
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #2
    bl	F_080E089C
    add	r7, #16
.L_loc_44:
    bl	F_080897FC
    add	r0, r7, #0
    add	sp, #256
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_data_102:
    .word 0x00002007
.L_data_103:
    .word Duelist
.L_data_104:
    .word 0x000055F2
