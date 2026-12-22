.file "calculateDP.S"
.thumb
.balign 4
CalculateDP:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    movs	r7, #0
    movs	r5, #0
    movs	r0, #0
    bl	F_08089794
    ldr	r0, .L_data_1
    mov	r8, r0
    ldr	r0, .L_data_2
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, #64
    bne	.L_loc_2
    ldr	r0, .L_data_3
    ldr	r7, [r0, #0]
    ldr	r5, .L_data_4
    ldr	r4, .L_data_5
    movs	r0, #10
    movs	r1, #2
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #10
    movs	r1, #2
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #206
    movs	r1, #14
    add	r2, r5, #0
    add	r3, r7, #0
    bl	F_080E089C
    movs	r0, #206
    movs	r1, #14
    movs	r2, #1
    add	r3, r7, #0
    bl	F_080E089C
    bl	F_080897FC
    bl	F_08089850
    ldr	r2, .L_data_6
    ldr	r1, .L_data_7
    add	r4, r4, r1
    movs	r0, #2
    movs	r1, #8
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #8
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #192
    movs	r1, #20
    add	r2, r5, #0
    add	r3, r7, #0
    bl	F_080E089C
    movs	r0, #192
    movs	r1, #20
    movs	r2, #1
    add	r3, r7, #0
    bl	F_080E089C
    bl	F_080898CC
    add	r0, r7, #0
    bl	IncrementDP
    movs	r0, #28
    b	.L_loc_25
    .hword 0x0000
.L_data_1:
    .word SysState
.L_data_2:
    .word SysState_unk_20A
.L_data_3:
    .word Duelist
.L_data_4:
    .word 0x00002007
.L_data_5:
    .word str_remaining_lp
.L_data_6:
    .word 0x00002001
.L_data_7:
    .word 0xFFFFFE44
.L_loc_2:
    ldr	r2, .L_data_8
    ldr	r4, .L_data_9
    movs	r0, #10
    movs	r1, #2
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #10
    movs	r1, #2
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r6, #14
    ldr	r0, .L_data_10
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    sub	r0, #1
    cmp	r0, #4
    bhi	.L_loc_9
    lsl	r0, r0, #2
    ldr	r1, .L_data_11
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_8:
    .word 0x00002007
.L_data_9:
    .word str_victory_conditions_2
.L_data_10:
    .word 0x00000209
.L_data_11:
    .word .L_data_12
.L_data_12:
    .word .L_loc_3
    .word .L_loc_4
    .word .L_loc_5
    .word .L_loc_6
    .word .L_loc_7
.L_loc_3:
    ldr	r3, .L_data_13
    movs	r0, #30
    add	r1, r6, #0
    movs	r2, #7
    bl	F_080E03B8
    add	r7, #100
    b	.L_loc_9
.L_data_13:
    .word str_your_opponent_has_0_lp
.L_loc_4:
    ldr	r3, .L_data_14
    movs	r0, #30
    add	r1, r6, #0
    movs	r2, #7
    bl	F_080E03B8
    movs	r2, #250
    lsl	r2, r2, #1
    b	.L_loc_8
    .hword 0x0000   @ pad
.L_data_14:
    .word str_your_opponent_s_deck_is_empty
.L_loc_5:
    ldr	r0, .L_data_15
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r0, #250
    lsl	r0, r0, #1
    add	r7, r7, r0
    b	.L_loc_9
    .hword 0x0000   @ pad
.L_data_15:
    .word CARD_EXODIA_THE_FORBIDDEN_ONE
.L_loc_6:
    ldr	r0, .L_data_16
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r1, .L_data_17
    add	r7, r7, r1
    b	.L_loc_9
.L_data_16:
    .word CARD_DESTINY_BOARD
.L_data_17:
    .word 0x00000BB8
.L_loc_7:
    ldr	r0, .L_data_18
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r2, #250
    lsl	r2, r2, #2
.L_loc_8:
    add	r7, r7, r2
.L_loc_9:
    cmp	r5, #0
    beq	.L_loc_12
    ldr	r0, .L_data_19
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_10
    ldr	r1, .L_data_20
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_10
    ldr	r1, .L_data_21
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_22
    b	.L_loc_11
    .hword 0x0000
.L_data_18:
    .word CARD_FINAL_COUNTDOWN
.L_data_19:
    .word rom_game_code + 0x2
.L_data_20:
    .word SaveData
.L_data_21:
    .word card_name_offsets_jp
.L_data_22:
    .word card_names_jp
.L_loc_10:
    ldr	r1, .L_data_23
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, .L_data_24
.L_loc_11:
    add	r3, r1, r0
    movs	r0, #30
    add	r1, r6, #0
    movs	r2, #7
    bl	F_080E03B8
.L_loc_12:
    ldr	r0, .L_data_25
    mov	r9, r0
    movs	r0, #206
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r7, #0
    bl	F_080E089C
    movs	r0, #206
    add	r1, r6, #0
    movs	r2, #1
    add	r3, r7, #0
    bl	F_080E089C
    add	r6, #14
    ldr	r1, .L_data_26
    mov	sl, r1
    ldr	r2, .L_data_27
    add	r2, sl
    mov	r8, r2
    ldr	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_loc_13
    movs	r1, #100
    bl	__udivsi3
    add	r4, r0, #0
    add	r7, r7, r4
    ldr	r5, .L_data_28
    movs	r0, #10
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r6, #12
    movs	r0, #206
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	F_080E089C
    movs	r0, #206
    add	r1, r6, #0
    movs	r2, #1
    add	r3, r4, #0
    bl	F_080E089C
    add	r0, r4, #0
    movs	r1, #10
    bl	F_08089990
    movs	r1, #198
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r4, r1, r0
    ldr	r3, .L_data_29
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #7
    bl	F_080E03B8
    sub	r4, #24
    mov	r0, r8
    ldr	r3, [r0, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r9
    bl	F_080E089C
    mov	r1, r8
    ldr	r3, [r1, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #2
    bl	F_080E089C
    add	r6, #14
.L_loc_13:
    ldr	r2, .L_data_30
    add	r2, sl
    mov	r8, r2
    ldr	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_loc_14
    movs	r1, #100
    bl	__udivsi3
    add	r4, r0, #0
    add	r7, r7, r4
    ldr	r5, .L_data_31
    movs	r0, #10
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r6, #12
    movs	r0, #206
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	F_080E089C
    movs	r0, #206
    add	r1, r6, #0
    movs	r2, #1
    add	r3, r4, #0
    bl	F_080E089C
    add	r0, r4, #0
    movs	r1, #10
    bl	F_08089990
    movs	r1, #198
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r4, r1, r0
    ldr	r3, .L_data_29
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #7
    bl	F_080E03B8
    sub	r4, #24
    mov	r0, r8
    ldr	r3, [r0, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r9
    bl	F_080E089C
    mov	r1, r8
    ldr	r3, [r1, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #2
    bl	F_080E089C
    add	r6, #14
.L_loc_14:
    ldr	r2, .L_data_32
    add	r2, sl
    mov	r8, r2
    ldrh	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_loc_15
    movs	r0, #50
    ldrh	r1, [r2, #0]
    add	r5, r1, #0
    mul	r5, r0
    ldr	r4, .L_data_33
    movs	r0, #10
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r6, #12
    movs	r0, #206
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	F_080E089C
    movs	r0, #206
    add	r1, r6, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	F_080E089C
    add	r0, r5, #0
    movs	r1, #10
    bl	F_08089990
    movs	r1, #198
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r4, r1, r0
    ldr	r3, .L_data_29
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #7
    bl	F_080E03B8
    sub	r4, #24
    mov	r2, r8
    ldrh	r3, [r2, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r9
    bl	F_080E089C
    mov	r0, r8
    ldrh	r3, [r0, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #2
    bl	F_080E089C
    add	r6, #14
    add	r7, r7, r5
.L_loc_15:
    ldr	r4, .L_data_34
    add	r4, sl
    ldrh	r0, [r4, #0]
    sub	r0, #6
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #34
    bhi	.L_loc_16
    b	.L_loc_24
.L_loc_16:
    ldr	r5, .L_data_35
    movs	r0, #10
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	F_080E03B8
    movs	r0, #10
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    ldrh	r3, [r4, #0]
    add	r3, #1
    ldr	r0, .L_data_36
    cmp	r3, r0
    ble	.L_loc_17
    add	r3, r0, #0
.L_loc_17:
    movs	r0, #100
    add	r1, r6, #0
    mov	r2, r9
    bl	F_080E089C
    ldrh	r3, [r4, #0]
    add	r3, #1
    movs	r0, #100
    add	r1, r6, #0
    movs	r2, #1
    bl	F_080E089C
    add	r6, #12
    ldrh	r0, [r4, #0]
    cmp	r0, #9
    bhi	.L_loc_22
    lsl	r0, r0, #2
    ldr	r1, .L_data_37
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_23:
    .word card_name_offsets
.L_data_24:
    .word card_names
.L_data_25:
    .word 0x00002007
.L_data_26:
    .word Duelist
.L_data_27:
    .word 0x00002B10
.L_data_28:
    .word str_total_damage_dealt_to_opponent
.L_data_29:
    .word str_item_16
.L_data_30:
    .word 0x00002B14
.L_data_31:
    .word str_total_damage_dealt_in_battle
.L_data_32:
    .word 0x00002B1A
.L_data_33:
    .word str_of_monsters_destroyed_in_battle
.L_data_34:
    .word 0x0000562C
.L_data_35:
    .word str_of_turns
.L_data_36:
    .word SysState_unk_3E7_0
.L_data_37:
    .word .L_data_38
.L_data_38:
    .word .L_loc_18
    .word .L_loc_18
    .word .L_loc_19
    .word .L_loc_19
    .word .L_loc_20
    .word .L_loc_20
    .word .L_loc_20
    .word .L_loc_20
    .word .L_loc_20
    .word .L_loc_20
.L_loc_18:
    lsl	r0, r7, #2
    add	r0, r0, r7
    lsl	r7, r0, #1
    ldr	r1, .L_data_39
    mov	r0, sp
    bl	StrCopy
    ldr	r1, .L_data_40
    b	.L_loc_21
    .hword 0x0000
.L_data_39:
    .word str_victory_conditions_2 + 0xa
.L_data_40:
    .word str_item_16 + 0x4
.L_loc_19:
    lsl	r0, r7, #2
    add	r7, r0, r7
    ldr	r1, .L_data_41
    mov	r0, sp
    bl	StrCopy
    ldr	r1, .L_data_42
    b	.L_loc_21
.L_data_41:
    .word str_victory_conditions_2 + 0xa
.L_data_42:
    .word str_item_16 + 0xc
.L_loc_20:
    lsl	r7, r7, #1
    ldr	r1, .L_data_43
    mov	r0, sp
    bl	StrCopy
    ldr	r1, .L_data_44
.L_loc_21:
    mov	r0, sp
    bl	StrCat
    mov	r0, sp
    bl	GetTextWidth
    movs	r4, #216
    sub	r0, r4, r0
    ldr	r2, .L_data_45
    add	r1, r6, #0
    mov	r3, sp
    bl	F_080E03B8
    mov	r0, sp
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #1
    mov	r3, sp
    bl	F_080E03B8
    b	.L_loc_23
.L_data_43:
    .word str_victory_conditions_2 + 0xa
.L_data_44:
    .word str_item_16 + 0x14
.L_data_45:
    .word 0x00002007
.L_loc_22:
    cmp	r0, #40
    bls	.L_loc_23
    lsr	r7, r7, #1
    add	r1, r5, #0
    add	r1, #90
    mov	r0, sp
    bl	StrCopy
    ldr	r1, [pc, #132] @ pool at L_08008B4A8
    mov	r0, sp
    bl	StrCat
    mov	r0, sp
    bl	GetTextWidth
    movs	r4, #216
    sub	r0, r4, r0
    add	r1, r6, #0
    mov	r2, r9
    mov	r3, sp
    bl	F_080E03B8
    mov	r0, sp
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #2
    mov	r3, sp
    bl	F_080E03B8
.L_loc_23:
    add	r6, #14
.L_loc_24:
    bl	F_080897FC
    bl	F_08089850
    ldr	r2, [pc, #80] @ pool at L_08008B4A8 + 0x4
    ldr	r4, [pc, #80] @ pool at L_08008B4A8 + 0x8
    movs	r0, #2
    movs	r1, #8
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #8
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r2, [pc, #60] @ pool at L_08008B4A8 + 0xc
    movs	r0, #192
    movs	r1, #20
    add	r3, r7, #0
    bl	F_080E089C
    movs	r0, #192
    movs	r1, #20
    movs	r2, #1
    add	r3, r7, #0
    bl	F_080E089C
    bl	F_080898CC
    add	r0, r7, #0
    bl	IncrementDP
    add	r0, r6, #0
.L_loc_25:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
