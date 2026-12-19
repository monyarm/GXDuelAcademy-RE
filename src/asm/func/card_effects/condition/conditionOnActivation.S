.file "conditionOnActivation.S"
.thumb
ConditionOnActivation:
@ name: low confidence, shared by #4826; #5263; #5441; Anti Raigeki; Armor Break; Call of the Grave
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r2, r0, #0
    add	r4, r1, #0
    cmp	r4, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldrb	r1, [r4, #0]
    movs	r6, #1
    ldrb	r0, [r2, #0]
    add	r5, r6, #0
    and	r5, r1
    add	r3, r6, #0
    and	r3, r0
    mov	r7, sp
    strb	r1, [r7, #0]
    mov	sl, r0
    cmp	r5, r3
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldrh	r2, [r2, #0]
    lsl	r2, r2, #23
    lsr	r1, r2, #24
    movs	r0, #127
    mov	r8, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r7, #128
    mov	r9, r7
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ROYAL_COMMAND
    ldr	r2, =PlayerDuelData
    mov	ip, r2
    cmp	r1, r0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r1, r0
    bgt	.L_skip_6
    ldr	r0, =CARD_CALL_OF_THE_GRAVE
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #28
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    add	r0, #27
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_2
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_ANTI_RAIGEKI
    cmp	r1, r0
    beq	.L_skip_12
    add	r0, #37
    cmp	r1, r0
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    b	.L_skip_2
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_TRAP_JAMMER
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    cmp	r1, r0
    bgt	.L_skip_17
    ldr	r0, =CARD_ORD_5263
    cmp	r1, r0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    add	r0, #178
    cmp	r1, r0
    bne	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_SPELL_STOPPING_STATUTE
    cmp	r1, r0
    bne	.L_skip_22
    b	.L_skip_23
.L_skip_22:
    cmp	r1, r0
    bgt	.L_skip_24
    ldr	r0, =CARD_ARMOR_BREAK
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_ROYAL_SURRENDER
    cmp	r1, r0
    bne	.L_skip_27
    b	.L_skip_28
.L_skip_27:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r3, #0
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r7, =card_number_to_id
    add	r0, r0, r7
    ldr	r1, =0x000010F6
    b	.L_skip_29
    .ltorg
.L_skip_7:
    movs	r3, #0
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =0x000012EA
    b	.L_skip_29
    .ltorg
.L_skip_12:
    movs	r3, #0
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldr	r1, =0x000010F7
    b	.L_skip_29
    .ltorg
.L_skip_14:
    movs	r3, #0
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r7, =card_number_to_id
    add	r0, r0, r7
    ldr	r1, =0x00001246
.L_skip_29:
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_30
    movs	r3, #1
.L_skip_30:
    add	r0, r3, #0
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_POT_OF_GREED
    cmp	r1, r0
    bne	.L_skip_32
    b	.L_skip_33
.L_skip_32:
    cmp	r1, r0
    bgt	.L_skip_34
    sub	r0, #32
    cmp	r1, r0
    bne	.L_skip_35
    b	.L_skip_33
.L_skip_35:
    cmp	r1, r0
    bgt	.L_skip_36
    movs	r0, #136
    lsl	r0, r0, #5
    cmp	r1, r0
    ble	.L_skip_37
    b	.L_skip_2
.L_skip_37:
    sub	r0, #8
    b	.L_skip_38
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    ldr	r0, =0x000012E9
.L_loop_2:
    cmp	r1, r0
    ble	.L_skip_39
    b	.L_skip_2
.L_skip_39:
    sub	r0, #1
.L_skip_38:
    cmp	r1, r0
    bge	.L_skip_40
    b	.L_skip_2
.L_skip_40:
    b	.L_skip_33
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    ldr	r0, =CARD_DELINQUENT_DUO
    cmp	r1, r0
    bgt	.L_skip_41
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_42
    b	.L_skip_33
.L_skip_42:
    sub	r0, #42
    cmp	r1, r0
    bne	.L_skip_43
    b	.L_skip_33
.L_skip_43:
    add	r0, #13
.L_loop:
    cmp	r1, r0
    bne	.L_skip_44
    b	.L_skip_33
.L_skip_44:
    b	.L_skip_2
    .ltorg
.L_skip_41:
    ldr	r0, =0x0000132F
    b	.L_loop
    .ltorg
.L_skip_5:
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCED4
    cmp	r0, #0
    beq	.L_skip_45
    b	.L_skip_33
.L_skip_45:
    b	.L_skip_2
.L_skip_19:
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_4902
    cmp	r1, r0
    bne	.L_skip_46
    b	.L_skip_33
.L_skip_46:
    cmp	r1, r0
    bgt	.L_skip_47
    sub	r0, #55
    cmp	r1, r0
    bgt	.L_skip_48
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_49
    b	.L_skip_33
.L_skip_49:
    sub	r0, #188
    cmp	r1, r0
    bne	.L_skip_50
    b	.L_skip_33
.L_skip_50:
    cmp	r1, r0
    bgt	.L_skip_51
    ldr	r0, =CARD_LEGENDARY_SWORD
    cmp	r1, r0
    bge	.L_skip_52
    b	.L_skip_2
.L_skip_52:
    add	r0, #16
    cmp	r1, r0
    bgt	.L_skip_53
    b	.L_skip_33
.L_skip_53:
    add	r0, #11
    cmp	r1, r0
    ble	.L_skip_54
    b	.L_skip_2
.L_skip_54:
    sub	r0, #9
    b	.L_skip_38
    .ltorg
.L_skip_51:
    ldr	r0, =CARD_MEGAMORPH
    cmp	r1, r0
    bne	.L_skip_55
    b	.L_skip_33
.L_skip_55:
    cmp	r1, r0
    bgt	.L_skip_56
    sub	r0, #3
    b	.L_loop
    .ltorg
.L_skip_56:
    ldr	r0, =0x000012C6
    cmp	r1, r0
    bne	.L_skip_57
    b	.L_skip_33
.L_skip_57:
    add	r0, #36
    b	.L_loop
    .ltorg
.L_skip_48:
    ldr	r0, =CARD_ORD_4878
    cmp	r1, r0
    bgt	.L_skip_58
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_59
    b	.L_skip_33
.L_skip_59:
    sub	r0, #17
    cmp	r1, r0
    bne	.L_skip_60
    b	.L_skip_33
.L_skip_60:
    cmp	r1, r0
    bgt	.L_skip_61
    sub	r0, #4
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_61:
    ldr	r0, =0x0000130A
    b	.L_loop_2
    .ltorg
.L_skip_58:
    ldr	r0, =CARD_ORD_4890
    cmp	r1, r0
    bne	.L_skip_62
    b	.L_skip_33
.L_skip_62:
    cmp	r1, r0
    bgt	.L_skip_63
    sub	r0, #2
    b	.L_loop
    .ltorg
.L_skip_63:
    ldr	r0, =0x00001322
    b	.L_loop
    .ltorg
.L_skip_47:
    ldr	r0, =CARD_ORD_5118
    cmp	r1, r0
    bne	.L_skip_64
    b	.L_skip_33
.L_skip_64:
    cmp	r1, r0
    bgt	.L_skip_65
    sub	r0, #108
    cmp	r1, r0
    bne	.L_skip_66
    b	.L_skip_33
.L_skip_66:
    cmp	r1, r0
    bgt	.L_skip_67
    sub	r0, #47
    cmp	r1, r0
    bne	.L_skip_68
    b	.L_skip_33
.L_skip_68:
    cmp	r1, r0
    bgt	.L_skip_69
    sub	r0, #57
    b	.L_loop_2
    .ltorg
.L_skip_69:
    ldr	r0, =0x00001366
    b	.L_loop
    .ltorg
.L_skip_67:
    ldr	r0, =CARD_MASK_OF_BRUTALITY
    cmp	r1, r0
    bgt	.L_skip_70
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_71
    b	.L_skip_33
.L_skip_71:
    sub	r0, #8
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_70:
    ldr	r0, =0x000013F6
    b	.L_loop
    .ltorg
.L_skip_65:
    ldr	r0, =CARD_DARK_MAGICIAN_S_TOME_OF_BLACK_MAGIC
    cmp	r1, r0
    bne	.L_skip_72
    b	.L_skip_33
.L_skip_72:
    cmp	r1, r0
    bgt	.L_skip_73
    sub	r0, #57
    cmp	r1, r0
    bne	.L_skip_74
    b	.L_skip_33
.L_skip_74:
    cmp	r1, r0
    bgt	.L_skip_75
    sub	r0, #38
    b	.L_loop
    .ltorg
.L_skip_75:
    ldr	r0, =CARD_OFFERINGS_TO_THE_DOOMED
    cmp	r1, r0
    ble	.L_skip_76
    b	.L_skip_2
.L_skip_76:
    sub	r0, #3
    b	.L_skip_38
    .ltorg
.L_skip_73:
    ldr	r0, =CARD_ORD_5279
    cmp	r1, r0
    bne	.L_skip_77
    b	.L_skip_33
.L_skip_77:
    cmp	r1, r0
    bgt	.L_skip_78
    sub	r0, #9
    cmp	r1, r0
    bne	.L_skip_79
    b	.L_skip_33
.L_skip_79:
    add	r0, #7
    b	.L_loop
    .ltorg
.L_skip_78:
    ldr	r0, =CARD_FUHMA_SHURIKEN
    cmp	r1, r0
    bne	.L_skip_80
    b	.L_skip_33
.L_skip_80:
    ldr	r0, =0x0000192D
    b	.L_loop
    .ltorg
.L_skip_21:
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r3, =card_number_to_id
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MYSTICAL_SPACE_TYPHOON
    cmp	r1, r0
    bne	.L_skip_81
    b	.L_skip_33
.L_skip_81:
    cmp	r1, r0
    bgt	.L_skip_82
    sub	r0, #71
    cmp	r1, r0
    bne	.L_skip_83
    b	.L_skip_33
.L_skip_83:
    add	r0, #5
    b	.L_loop
    .ltorg
.L_skip_82:
    ldr	r0, =0x0000134C
    cmp	r1, r0
    bge	.L_skip_84
    b	.L_skip_2
.L_skip_84:
    add	r0, #1
    cmp	r1, r0
    bgt	.L_skip_85
    b	.L_skip_33
.L_skip_85:
    add	r0, #47
    b	.L_loop
    .ltorg
.L_skip_16:
    add	r1, r6, #0
    mov	r0, sl
    and	r1, r0
    add	r0, r6, #0
    mov	r2, sp
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r1, r0
    bne	.L_skip_86
    b	.L_skip_2
.L_skip_86:
    ldr	r3, =card_stats
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_87
    b	.L_skip_2
.L_skip_87:
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r1, ip
    movs	r0, #28
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip_88
    b	.L_skip_2
.L_skip_88:
    b	.L_skip_33
    .ltorg
.L_skip_26:
    ldr	r5, =card_stats
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_89
    b	.L_skip_2
.L_skip_89:
    lsr	r1, r3, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #3
    bne	.L_skip_2
    b	.L_skip_33
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    add	r1, r6, #0
    mov	r3, sl
    and	r1, r3
    add	r0, r6, #0
    mov	r2, sp
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r1, r0
    beq	.L_skip_2
    ldr	r5, =card_stats
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_2
    lsr	r1, r3, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    b	.L_skip_90
    .ltorg
.L_skip_28:
    cmp	r3, r5
    beq	.L_skip_2
    ldr	r5, =card_stats
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    bne	.L_skip_2
    lsr	r1, r3, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    ldr	r3, =PlayerDuelData
    add	r1, r1, r3
.L_skip_90:
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #4
    bne	.L_skip_2
.L_skip_33:
    movs	r0, #1
    b	.L_skip_31
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_31:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
