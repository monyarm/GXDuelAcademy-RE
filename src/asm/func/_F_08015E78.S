.file "_F_08015E78.S"
.thumb
F_08015E78:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #28
    movs	r0, #0
    mov	sl, r0
    ldr	r1, =UnkRam_020214E0
    ldr	r2, =UnkRam_02022244 - UnkRam_020214E0
    add	r0, r1, r2
    b	.L_skip
    .ltorg
.L_loop_2:
    ldr	r3, =0x00000964
    add	r0, r1, r3
    add	r0, sl
    ldrb	r7, [r0, #0]
    mov	r4, sl
    lsl	r0, r4, #1
    ldr	r2, =0x00000B64
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    mov	r8, r0
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r7, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r7, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #5
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    cmp	r3, #5
    bgt	.L_skip_4
    cmp	r3, #0
    beq	.L_skip_5
    mov	r3, sl
    add	r3, #1
    str	r3, [sp, #20]
    b	.L_skip_6
    .ltorg
.L_skip_4:
    cmp	r3, #10
    bne	.L_skip_7
    b	.L_skip_3
.L_skip_7:
    mov	r4, sl
    add	r4, #1
    str	r4, [sp, #20]
    b	.L_skip_6
.L_skip_5:
    add	r0, r1, #0
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r5, #0
    mov	r1, sl
    add	r1, #1
    str	r1, [sp, #20]
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_6
.L_skip_8:
    lsl	r2, r5, #1
    movs	r1, #127
    and	r1, r7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r2, r2, r0
    lsr	r1, r7, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r0, #64
    add	r2, r2, r0
    ldrb	r6, [r2, #0]
    ldrh	r2, [r2, #0]
    lsr	r0, r2, #8
    movs	r2, #0
    mov	r9, r2
    mov	sl, r2
    sub	r0, #1
    cmp	r0, #7
    bls	.L_skip_9
    b	.L_case_3
.L_skip_9:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
    .word .L_case
    .word .L_case_3
    .word .L_case
.L_case_2:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r6
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r3, [r2, #36]
    lsl	r0, r3, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_NIGHTMARE_WHEEL
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_11
    ldr	r0, =CARD_SHADOW_SPELL
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_12
    ldr	r0, =0x00001103
    b	.L_skip_13
    .ltorg
.L_skip_12:
    ldr	r0, =0x0000137D
.L_skip_13:
    cmp	r1, r0
    beq	.L_skip_14
    b	.L_case_3
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_SOUL_RESURRECTION
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_15
    ldr	r0, =CARD_GRADIUS_OPTION
    cmp	r1, r0
    beq	.L_skip_16
    b	.L_case_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_NINJITSU_ART_OF_DECOY
    cmp	r1, r0
    bne	.L_case_3
.L_skip_14:
    ldr	r0, =0x00004040
    mov	r4, r8
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #1
    mov	sl, r0
    b	.L_case_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    add	r0, r6, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_case_3
    b	.L_case
.L_skip_16:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #31
    mov	r9, r0
.L_case_3:
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_17
.L_case:
    add	r0, r6, #0
    movs	r1, #65
    movs	r2, #255
    bl	SendCardToGraveyard
    b	.L_skip_18
.L_skip_17:
    mov	r2, sl
    cmp	r2, #0
    beq	.L_skip_18
    add	r0, r6, #0
    add	r1, r7, #0
    bl	F_0801985C
.L_skip_18:
    add	r5, #1
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r7, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    bge	.L_skip_19
    b	.L_skip_8
.L_skip_19:
    b	.L_skip_6
    .ltorg
.L_skip_3:
    add	r0, r7, #0
    mov	r1, sp
    bl	F_080113E4
    add	r4, r0, #0
    movs	r6, #0
    mov	r3, sl
    add	r3, #1
    str	r3, [sp, #20]
    cmp	r6, r4
    bge	.L_skip_20
    ldr	r0, =card_number_to_id
    mov	r9, r0
    ldr	r5, =PlayerDuelData
.L_loop:
    mov	r1, sp
    add	r3, r1, r6
    ldrb	r1, [r3, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_MASK_OF_DISPEL
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_21
    ldrb	r2, [r3, #0]
    add	r0, r2, #0
    movs	r1, #65
    bl	SendCardToGraveyard
.L_skip_21:
    add	r6, #1
    cmp	r6, r4
    blt	.L_loop
.L_skip_20:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r7, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r3
    add	r1, r2, #0
    add	r1, #60
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    bne	.L_skip_22
    b	.L_skip_6
.L_skip_22:
    add	r4, r0, #0
    add	r5, r4, #0
    ldr	r1, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BIG_BANG_SHOT
    cmp	r1, r0
    bne	.L_skip_23
    b	.L_skip_24
.L_skip_23:
    cmp	r1, r0
    bgt	.L_skip_25
    ldr	r0, =CARD_CALL_OF_THE_HAUNTED
    cmp	r1, r0
    beq	.L_skip_26
    cmp	r1, r0
    bgt	.L_skip_27
    sub	r0, #23
    cmp	r1, r0
    beq	.L_skip_28
    b	.L_skip_6
    .ltorg
.L_skip_27:
    ldr	r0, =0x000015E6
    b	.L_skip_29
    .ltorg
.L_skip_25:
    ldr	r0, =CARD_SOUL_RESURRECTION
    cmp	r1, r0
    beq	.L_skip_26
    cmp	r1, r0
    bgt	.L_skip_30
    sub	r0, #79
.L_skip_29:
    cmp	r1, r0
    beq	.L_skip_26
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    ldr	r0, =CARD_RE_FUSION
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_6
    ldr	r0, =0x00004040
    mov	r2, r8
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_6
    add	r0, r7, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    add	r2, r7, #0
    add	r0, r5, #0
    movs	r1, #66
    bl	SendCardToGraveyard
    b	.L_skip_6
    .ltorg
.L_skip_28:
    ldr	r0, =0x00004040
    mov	r3, r8
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_6
    add	r0, r7, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    add	r2, r7, #0
    add	r0, r4, #0
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    movs	r0, #63
    mov	r4, r8
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_6
    add	r0, r7, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    cmp	r5, #255
    beq	.L_skip_6
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_6
    add	r2, r7, #0
    add	r0, r5, #0
.L_skip_31:
    movs	r1, #65
    bl	SendCardToGraveyard
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    movs	r0, #63
    mov	r1, r8
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_6
    add	r0, r7, #0
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    add	r2, r7, #0
    add	r0, r5, #0
    movs	r1, #2
    bl	SendCardToGraveyard
.L_skip_6:
    ldr	r2, [sp, #20]
    mov	sl, r2
    ldr	r1, =UnkRam_020214E0
    ldr	r3, =UnkRam_02022244 - UnkRam_020214E0
    add	r0, r1, r3
.L_skip:
    mov	r9, r1
    ldrb	r0, [r0, #0]
    cmp	sl, r0
    bge	.L_skip_32
    b	.L_loop_2
.L_skip_32:
    movs	r4, #0
    mov	sl, r4
    mov	r1, r9
    ldr	r0, =UnkRam_02022244 - UnkRam_020214E0
    add	r0, r9
    b	.L_skip_33
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_14:
    ldr	r7, =0x00000964
    add	r0, r1, r7
    add	r0, sl
    ldrb	r0, [r0, #0]
    mov	r8, r0
    ldr	r3, =card_number_to_id
    ldr	r2, =PlayerDuelData
    movs	r7, #127
    mov	r4, r8
    and	r4, r7
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #4
    movs	r5, #128
    mov	r1, r8
    and	r5, r1
    asr	r1, r5, #7
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_DARK_MAGICIAN_OF_CHAOS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_34
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    lsl	r0, r5, #24
    lsr	r0, r0, #31
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r2
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_35
    cmp	r1, #5
    bgt	.L_skip_36
    cmp	r1, #0
    beq	.L_skip_35
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    cmp	r1, #10
    beq	.L_skip_35
    cmp	r1, #17
    bne	.L_skip_34
.L_skip_35:
    ldr	r0, =0x00000964
    add	r0, r9
    add	r0, sl
    ldrb	r2, [r0, #0]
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
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_34
    mov	r4, sl
    lsl	r1, r4, #1
    ldr	r0, =0x00000B64
    add	r0, r9
    add	r2, r1, r0
    ldrh	r1, [r2, #0]
    cmp	r1, #0
    beq	.L_skip_34
    ldr	r0, =0x0000FFC0
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_34:
    movs	r2, #127
    mov	r0, r8
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r7, r8
    lsr	r0, r7, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r7, r0, #12
    lsr	r0, r7, #24
    and	r2, r0
    cmp	r2, #5
    beq	.L_skip_37
    cmp	r2, #5
    bgt	.L_skip_38
    cmp	r2, #0
    beq	.L_skip_37
    b	.L_skip_39
    .ltorg
.L_skip_38:
    cmp	r2, #10
    beq	.L_skip_37
    cmp	r2, #13
    bne	.L_skip_40
    b	.L_skip_41
.L_skip_40:
    b	.L_skip_39
.L_skip_37:
    movs	r6, #127
    mov	r5, r8
    and	r5, r6
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r0, r0, #4
    mov	r2, r8
    lsr	r1, r2, #7
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r7
    add	r0, r0, r1
    ldr	r3, =PlayerDuelData
    add	r2, r0, r3
    ldrh	r4, [r2, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SPIRIT_MESSAGE_L
    cmp	r1, r0
    bgt	.L_skip_42
    sub	r0, #3
    cmp	r1, r0
    bge	.L_skip_43
    ldr	r0, =CARD_TOON_WORLD
    cmp	r1, r0
    beq	.L_skip_44
    ldr	r0, =CARD_DESTINY_BOARD
    cmp	r1, r0
    beq	.L_skip_43
    b	.L_skip_39
    .ltorg
.L_skip_42:
    ldr	r0, =CARD_THE_FIRST_SARCOPHAGUS
    cmp	r1, r0
    bgt	.L_skip_45
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_46
    b	.L_skip_47
.L_skip_46:
    sub	r0, #41
    cmp	r1, r0
    bne	.L_skip_48
    b	.L_skip_49
.L_skip_48:
    b	.L_skip_39
    .ltorg
.L_skip_45:
    ldr	r0, =CARD_PYRAMID_OF_LIGHT
    cmp	r1, r0
    bne	.L_skip_50
    b	.L_skip_51
.L_skip_50:
    b	.L_skip_39
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_44:
    mov	r0, r8
    movs	r1, #33
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_52
    mov	r0, r8
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_52
    b	.L_skip_39
.L_skip_52:
    movs	r6, #0
    ldr	r7, =PlayerDuelData
.L_loop_4:
    movs	r5, #0
    add	r2, r6, #1
    mov	r9, r2
    movs	r3, #11
    mul	r6, r3
.L_loop_3:
    add	r1, r5, r6
    ldr	r4, =TargetSelect - PlayerDuelData
    add	r0, r7, r4
    add	r1, r1, r0
    ldrb	r4, [r1, #0]
    cmp	r4, #255
    beq	.L_skip_53
    movs	r2, #127
    and	r2, r4
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_53
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_53
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCDC0
    cmp	r0, #0
    ble	.L_skip_53
    mov	r0, r8
    lsl	r2, r0, #16
    add	r0, r4, #0
    movs	r1, #65
    lsr	r2, r2, #16
    bl	SendCardToGraveyard
.L_skip_53:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_3
    mov	r6, r9
    cmp	r6, #1
    ble	.L_loop_4
    b	.L_skip_39
    .ltorg
.L_skip_43:
    movs	r2, #127
    mov	r3, r8
    and	r3, r2
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #4
    mov	r4, r8
    lsr	r1, r4, #7
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r5
    add	r0, r0, r1
    ldr	r7, =PlayerDuelData
    add	r0, r0, r7
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r2, r0
    cmp	r2, #5
    beq	.L_skip_54
    cmp	r2, #10
    beq	.L_skip_54
    b	.L_skip_39
.L_skip_54:
    movs	r6, #5
    ldr	r4, =PlayerDuelData
    movs	r7, #128
    mov	r9, r5
    add	r5, r3, #0
.L_loop_5:
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r7
    asr	r0, r0, #7
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #11
    mul	r0, r1
    add	r0, r6, r0
    ldr	r3, =TargetSelect - PlayerDuelData
    add	r1, r4, r3
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_55
    add	r2, r3, #0
    movs	r0, #127
    and	r2, r0
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_55
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r7
    asr	r0, r0, #7
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_DESTINY_BOARD
    cmp	r2, r0
    beq	.L_skip_56
    cmp	r2, r0
    blt	.L_skip_55
    add	r0, #50
    cmp	r2, r0
    bgt	.L_skip_55
    sub	r0, #3
    cmp	r2, r0
    blt	.L_skip_55
.L_skip_56:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_55
    mov	r0, r8
    lsl	r2, r0, #16
    add	r0, r3, #0
    movs	r1, #1
    lsr	r2, r2, #16
    bl	SendCardToGraveyard
.L_skip_55:
    add	r6, #1
    cmp	r6, #9
    ble	.L_loop_5
    b	.L_skip_39
    .ltorg
.L_skip_47:
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r6, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_57
    cmp	r1, #10
    beq	.L_skip_57
    b	.L_skip_39
.L_skip_57:
    movs	r6, #5
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    movs	r4, #128
.L_loop_6:
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r4
    asr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #11
    mul	r0, r1
    add	r0, r6, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_58
    add	r2, r3, #0
    movs	r0, #127
    and	r2, r0
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_58
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r4
    asr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_THE_FIRST_SARCOPHAGUS
    cmp	r2, r0
    bgt	.L_skip_58
    sub	r0, #2
    cmp	r2, r0
    blt	.L_skip_58
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_58
    mov	r0, r8
    lsl	r2, r0, #16
    add	r0, r3, #0
    movs	r1, #1
    lsr	r2, r2, #16
    bl	SendCardToGraveyard
.L_skip_58:
    add	r6, #1
    cmp	r6, #9
    ble	.L_loop_6
    b	.L_skip_39
    .ltorg
.L_skip_51:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_59
    b	.L_skip_39
.L_skip_59:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    movs	r4, #128
.L_loop_7:
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r4
    asr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #11
    mul	r0, r1
    add	r0, r6, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_60
    add	r2, r3, #0
    movs	r0, #127
    and	r2, r0
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_60
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r4
    asr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_SPHINX_TELEIA
    cmp	r2, r0
    bgt	.L_skip_60
    sub	r0, #1
    cmp	r2, r0
    blt	.L_skip_60
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_60
    mov	r0, r8
    lsl	r2, r0, #16
    add	r0, r3, #0
    movs	r1, #66
    lsr	r2, r2, #16
    bl	SendCardToGraveyard
.L_skip_60:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop_7
    b	.L_skip_39
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_49:
    movs	r7, #1
    movs	r5, #0
.L_loop_9:
    movs	r6, #0
    add	r1, r5, #1
    mov	r9, r1
    cmp	r7, #0
    beq	.L_skip_61
    ldr	r2, =PlayerDuelData
    mov	ip, r2
    movs	r0, #11
    add	r1, r5, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, ip
    add	r4, r1, r0
.L_loop_8:
    ldrb	r2, [r4, #0]
    cmp	r2, #255
    beq	.L_skip_62
    movs	r3, #127
    and	r3, r2
    add	r0, r3, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_62
    cmp	r2, r8
    beq	.L_skip_62
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_62
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r3, =card_number_to_id
    add	r0, r0, r3
    ldr	r1, =CARD_KOZAKY
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_62
    movs	r7, #0
.L_skip_62:
    add	r4, #1
    add	r6, #1
    cmp	r6, #4
    bgt	.L_skip_61
    cmp	r7, #0
    bne	.L_loop_8
.L_skip_61:
    mov	r5, r9
    cmp	r5, #1
    bgt	.L_skip_63
    cmp	r7, #0
    bne	.L_loop_9
.L_skip_63:
    cmp	r7, #0
    bne	.L_skip_64
    b	.L_skip_39
.L_skip_64:
    movs	r4, #0
    mov	sl, r4
    ldr	r6, =PlayerDuelData
    ldr	r7, =card_number_to_id
.L_loop_11:
    movs	r5, #0
.L_loop_10:
    movs	r0, #11
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_65
    movs	r2, #127
    and	r2, r4
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_65
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r3, #128
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r6
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_65
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldr	r1, =CARD_GIANT_KOZAKY
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_65
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r1, r3, #8
    ldr	r2, =0x00004041
    add	r0, r2, #0
    orr	r1, r0
    add	r2, r4, #0
    add	r0, r2, #0
    bl	SendCardToGraveyard
.L_skip_65:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_10
    movs	r3, #1
    add	sl, r3
    mov	r4, sl
    cmp	r4, #1
    ble	.L_loop_11
    b	.L_skip_39
    .ltorg
.L_skip_41:
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_EXODIA_THE_FORBIDDEN_ONE
    cmp	r1, r0
    ble	.L_skip_66
    b	.L_skip_39
.L_skip_66:
    sub	r0, #4
    cmp	r1, r0
    bge	.L_skip_67
    b	.L_skip_39
.L_skip_67:
    movs	r6, #0
    movs	r5, #0
    ldr	r2, =PlayerDuelData
    mov	r9, r2
    movs	r4, #127
    mov	ip, r4
    movs	r4, #128
    add	r2, r7, #0
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    b	.L_skip_68
    .ltorg
.L_loop_12:
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r3
    add	r0, r5, r0
    ldr	r7, =PlayerDuelData
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, r8
    beq	.L_skip_69
    add	r0, r2, #0
    mov	r7, ip
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r2, r4
    asr	r0, r2, #7
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    ldr	r2, =0xFFFFF049
    add	r0, r0, r2
    cmp	r0, #4
    bhi	.L_skip_69
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case_4:
    movs	r0, #1
    b	.L_skip_70
.L_case_5:
    movs	r0, #2
    b	.L_skip_70
.L_case_6:
    movs	r0, #4
    b	.L_skip_70
.L_case_7:
    movs	r0, #8
    b	.L_skip_70
.L_case_8:
    movs	r0, #16
.L_skip_70:
    orr	r6, r0
.L_skip_69:
    add	r5, #1
    ldr	r3, =PlayerDuelData
    mov	r9, r3
    movs	r4, #127
    mov	ip, r4
    mov	r0, r8
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r7, r8
    lsr	r0, r7, #7
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #48]
    lsl	r2, r0, #12
    movs	r4, #128
    lsr	r0, r2, #31
.L_skip_68:
    mul	r0, r3
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_12
    cmp	r6, #31
    beq	.L_skip_39
    movs	r0, #0
    mov	sl, r0
    ldr	r5, =PlayerDuelData
    movs	r7, #127
    movs	r4, #128
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    ldr	r3, =card_number_to_id
.L_loop_13:
    ldr	r0, [sp, #16]
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r2, [sp, #16]
    and	r2, r4
    asr	r0, r2, #7
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #11
    mul	r0, r1
    add	r0, sl
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    str	r0, [sp, #16]
    cmp	r0, #255
    beq	.L_skip_71
    add	r2, r0, #0
    and	r2, r7
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_71
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    ldr	r0, [sp, #16]
    and	r0, r4
    asr	r0, r0, #7
    mul	r0, r6
    add	r1, r1, r0
    add	r2, r1, r5
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_71
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_EXODIA_NECROSS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_71
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    lsl	r1, r1, #15
    ldr	r2, =0x00004001
    add	r0, r2, #0
    orr	r1, r0
    ldr	r2, [sp, #16]
    add	r0, r2, #0
    str	r3, [sp, #24]
    bl	SendCardToGraveyard
    ldr	r3, [sp, #24]
.L_skip_71:
    movs	r0, #1
    add	sl, r0
    mov	r1, sl
    cmp	r1, #4
    ble	.L_loop_13
.L_skip_39:
    movs	r2, #1
    add	sl, r2
    ldr	r1, =UnkRam_020214E0
    ldr	r3, =UnkRam_02022244 - UnkRam_020214E0
    add	r0, r1, r3
    mov	r9, r1
.L_skip_33:
    ldrb	r0, [r0, #0]
    cmp	sl, r0
    bge	.L_skip_72
    b	.L_loop_14
.L_skip_72:
    movs	r7, #0
    movs	r4, #0
    mov	sl, r4
    ldr	r0, =0x00001332
    mov	r8, r0
.L_loop_16:
    movs	r5, #0
    mov	r1, sl
    add	r1, #1
    str	r1, [sp, #20]
    cmp	r7, #0
    bne	.L_skip_73
    ldr	r4, =PlayerDuelData
    ldr	r6, =card_number_to_id
.L_loop_15:
    movs	r0, #11
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r5, r0
    ldr	r3, =TargetSelect - PlayerDuelData
    add	r1, r4, r3
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_74
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_74
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r1, r0, r4
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_74
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    cmp	r0, r8
    bne	.L_skip_74
    add	r0, r3, #0
    bl	F_08015D88
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_74
    movs	r7, #1
.L_skip_74:
    add	r5, #1
    cmp	r5, #4
    bgt	.L_skip_73
    cmp	r7, #0
    beq	.L_loop_15
.L_skip_73:
    ldr	r4, [sp, #20]
    mov	sl, r4
    cmp	r4, #1
    bgt	.L_skip_75
    cmp	r7, #0
    beq	.L_loop_16
.L_skip_75:
    cmp	r7, #0
    beq	.L_skip_76
    movs	r7, #0
    mov	sl, r7
    ldr	r0, =UnkRam_020214E0
    ldr	r2, =UnkRam_02022244 - UnkRam_020214E0
    add	r1, r0, r2
    mov	r9, r0
    ldrb	r3, [r1, #0]
    cmp	sl, r3
    bge	.L_skip_76
    ldr	r6, =0x0000FFFE
    add	r5, r1, #0
    ldr	r2, =0x00000B64
    add	r2, r9
    movs	r4, #1
    movs	r3, #2
.L_loop_17:
    ldrh	r1, [r2, #0]
    add	r0, r1, #0
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_77
    and	r1, r6
    orr	r1, r3
    strh	r1, [r2, #0]
.L_skip_77:
    add	r2, #2
    movs	r0, #1
    add	sl, r0
    ldrb	r1, [r5, #0]
    cmp	sl, r1
    blt	.L_loop_17
.L_skip_76:
    add	sp, #28
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
