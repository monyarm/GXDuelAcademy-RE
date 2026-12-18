.file "_F_08079200.S"
.thumb
F_08079200:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r0
    add	r5, r1, #0
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r3
    ldrh	r1, [r4, #36]
    lsl	r0, r1, #17
    lsr	r6, r0, #17
    add	r0, r6, #0
    bl	F_080DCE58
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r1, r4, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r2, [r1, #0]
    ldr	r1, =CARD_YZ_TANK_DRAGON
    add	r3, r0, #0
    cmp	r2, r1
    ble	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =CARD_XZ_TANK_CANNON
    cmp	r2, r0
    blt	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    ldr	r0, =CARD_WOODLAND_SPRITE
    cmp	r2, r0
    bgt	.L_skip_6
    sub	r0, #1
    cmp	r2, r0
    blt	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    movs	r0, #141
    lsl	r0, r0, #5
    cmp	r2, r0
    bne	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    cmp	r2, r0
    bgt	.L_skip_9
    sub	r0, #140
    cmp	r2, r0
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    cmp	r2, r0
    bgt	.L_skip_12
    ldr	r0, =CARD_RED_EYES_B_DRAGON
    cmp	r2, r0
    bne	.L_skip_13
    b	.L_skip_11
.L_skip_13:
    cmp	r2, r0
    bgt	.L_skip_14
    sub	r0, #66
    b	.L_skip_15
    .ltorg
.L_skip_14:
    ldr	r0, =0x00000FFF
    b	.L_skip_15
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_MONSTER_EYE
    cmp	r2, r0
    bne	.L_skip_16
    b	.L_skip_2
.L_skip_16:
    cmp	r2, r0
    bgt	.L_skip_17
    sub	r0, #11
    cmp	r2, r0
    bne	.L_skip_18
    b	.L_skip_11
.L_skip_18:
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_BLAST_JUGGLER
    cmp	r2, r0
    bne	.L_skip_20
    b	.L_skip_2
.L_skip_20:
    add	r0, #3
    b	.L_skip_15
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_HANNIBAL_NECROMANCER
    cmp	r2, r0
    bgt	.L_skip_21
    sub	r0, #1
    cmp	r2, r0
    blt	.L_skip_22
    b	.L_skip_2
.L_skip_22:
    sub	r0, #12
    cmp	r2, r0
    bne	.L_skip_23
    b	.L_skip_2
.L_skip_23:
    cmp	r2, r0
    bgt	.L_skip_24
    sub	r0, #219
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r0, =0x00001284
    b	.L_skip_15
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_KARATE_MAN
    cmp	r2, r0
    bne	.L_skip_25
    b	.L_skip_2
.L_skip_25:
    cmp	r2, r0
    bgt	.L_skip_26
    sub	r0, #162
    b	.L_skip_15
    .ltorg
.L_skip_26:
    ldr	r0, =0x0000138A
    b	.L_skip_15
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_TOON_CANNON_SOLDIER
    cmp	r2, r0
    bne	.L_skip_27
    b	.L_skip_2
.L_skip_27:
    cmp	r2, r0
    bgt	.L_skip_28
    sub	r0, #230
    cmp	r2, r0
    bne	.L_skip_29
    b	.L_skip_2
.L_skip_29:
    cmp	r2, r0
    bgt	.L_skip_30
    sub	r0, #42
    cmp	r2, r0
    bne	.L_skip_31
    b	.L_skip_2
.L_skip_31:
    cmp	r2, r0
    bgt	.L_skip_32
    sub	r0, #10
    b	.L_skip_15
    .ltorg
.L_skip_32:
    ldr	r0, =0x00001457
    b	.L_skip_15
    .ltorg
.L_skip_30:
    ldr	r0, =CARD_THROWSTONE_UNIT
    cmp	r2, r0
    bne	.L_skip_33
    b	.L_skip_2
.L_skip_33:
    cmp	r2, r0
    bgt	.L_skip_34
    sub	r0, #67
    b	.L_skip_15
    .ltorg
.L_skip_34:
    ldr	r0, =CARD_EXILED_FORCE
    cmp	r2, r0
    bne	.L_skip_35
    b	.L_skip_2
.L_skip_35:
    add	r0, #17
    b	.L_skip_15
    .ltorg
.L_skip_28:
    ldr	r0, =CARD_XYZ_DRAGON_CANNON
    cmp	r2, r0
    bgt	.L_skip_36
    sub	r0, #1
    cmp	r2, r0
    blt	.L_skip_37
    b	.L_skip_2
.L_skip_37:
    sub	r0, #39
    cmp	r2, r0
    bne	.L_skip_38
    b	.L_skip_2
.L_skip_38:
    cmp	r2, r0
    bge	.L_skip_39
    b	.L_skip_19
.L_skip_39:
    add	r0, #37
    b	.L_skip_40
    .ltorg
.L_skip_36:
    ldr	r0, =CARD_ZOMBIE_TIGER
    cmp	r2, r0
    bne	.L_skip_41
    b	.L_skip_2
.L_skip_41:
    cmp	r2, r0
    bgt	.L_skip_42
    sub	r0, #3
    b	.L_skip_15
    .ltorg
.L_skip_42:
    ldr	r0, =CARD_WICKED_PLANT_TOKEN
    cmp	r2, r0
    bne	.L_skip_43
    b	.L_skip_2
.L_skip_43:
    add	r0, #11
    b	.L_skip_15
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_SAND_GAMBLER
    cmp	r2, r0
    bne	.L_skip_44
    b	.L_skip_2
.L_skip_44:
    cmp	r2, r0
    bgt	.L_skip_45
    sub	r0, #249
    cmp	r2, r0
    bgt	.L_skip_46
    sub	r0, #1
    cmp	r2, r0
    blt	.L_skip_47
    b	.L_skip_2
.L_skip_47:
    sub	r0, #126
    cmp	r2, r0
    bne	.L_skip_48
    b	.L_skip_2
.L_skip_48:
    cmp	r2, r0
    bgt	.L_skip_49
    sub	r0, #7
    cmp	r2, r0
    bge	.L_skip_50
    b	.L_skip_19
.L_skip_50:
    add	r0, #1
    cmp	r2, r0
    bgt	.L_skip_51
    b	.L_skip_2
.L_skip_51:
    add	r0, #4
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_49:
    ldr	r0, =CARD_TRIBE_INFECTING_VIRUS
    cmp	r2, r0
    bne	.L_skip_52
    b	.L_skip_2
.L_skip_52:
    cmp	r2, r0
    bgt	.L_skip_53
    sub	r0, #2
.L_skip_40:
    cmp	r2, r0
    ble	.L_skip_54
    b	.L_skip_19
.L_skip_54:
    sub	r0, #1
    cmp	r2, r0
    bge	.L_skip_55
    b	.L_skip_19
.L_skip_55:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_53:
    movs	r0, #177
    lsl	r0, r0, #5
    b	.L_skip_15
.L_skip_46:
    ldr	r0, =CARD_ANTI_AIRCRAFT_FLOWER
    cmp	r2, r0
    bne	.L_skip_56
    b	.L_skip_2
.L_skip_56:
    cmp	r2, r0
    bgt	.L_skip_57
    sub	r0, #55
    cmp	r2, r0
    bne	.L_skip_58
    b	.L_skip_2
.L_skip_58:
    cmp	r2, r0
    bgt	.L_skip_59
    sub	r0, #2
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_59:
    ldr	r0, =0x000016E4
    b	.L_skip_15
    .ltorg
.L_skip_57:
    ldr	r0, =CARD_BLOWBACK_DRAGON
    cmp	r2, r0
    bne	.L_skip_60
    b	.L_skip_2
.L_skip_60:
    cmp	r2, r0
    bgt	.L_skip_61
    sub	r0, #69
    b	.L_skip_15
    .ltorg
.L_skip_61:
    ldr	r0, =CARD_LADY_NINJA_YAE
    cmp	r2, r0
    bne	.L_skip_62
    b	.L_skip_2
.L_skip_62:
    add	r0, #4
    b	.L_skip_15
    .ltorg
.L_skip_45:
    ldr	r0, =CARD_ABARE_USHIONI
    cmp	r2, r0
    bne	.L_skip_63
    b	.L_skip_2
.L_skip_63:
    cmp	r2, r0
    bgt	.L_skip_64
    sub	r0, #78
    cmp	r2, r0
    bgt	.L_skip_65
    sub	r0, #1
    cmp	r2, r0
    blt	.L_skip_66
    b	.L_skip_2
.L_skip_66:
    sub	r0, #67
    cmp	r2, r0
    bne	.L_skip_67
    b	.L_skip_2
.L_skip_67:
    cmp	r2, r0
    bgt	.L_skip_68
    sub	r0, #66
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_68:
    ldr	r0, =0x000017E1
    b	.L_skip_15
    .ltorg
.L_skip_65:
    ldr	r0, =CARD_CASTLE_GATE
    cmp	r2, r0
    bne	.L_skip_69
    b	.L_skip_2
.L_skip_69:
    cmp	r2, r0
    bgt	.L_skip_70
    sub	r0, #26
    b	.L_skip_15
    .ltorg
.L_skip_70:
    ldr	r0, =0x0000186A
    b	.L_skip_15
    .ltorg
.L_skip_64:
    ldr	r0, =CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS
    cmp	r2, r0
    bne	.L_skip_71
    b	.L_skip_2
.L_skip_71:
    cmp	r2, r0
    bgt	.L_skip_72
    sub	r0, #78
    cmp	r2, r0
    bne	.L_skip_73
    b	.L_skip_2
.L_skip_73:
    cmp	r2, r0
    bgt	.L_skip_74
    sub	r0, #34
    b	.L_skip_15
    .ltorg
.L_skip_74:
    ldr	r0, =CARD_RESHEF_THE_DARK_BEING
    cmp	r2, r0
    bne	.L_skip_75
    b	.L_skip_2
.L_skip_75:
    add	r0, #3
    b	.L_skip_15
    .ltorg
.L_skip_72:
    ldr	r0, =CARD_WINGED_KURIBOH_LV10
    cmp	r2, r0
    bne	.L_skip_76
    b	.L_skip_2
.L_skip_76:
    cmp	r2, r0
    bgt	.L_skip_77
    sub	r0, #22
.L_skip_15:
    cmp	r2, r0
    bne	.L_skip_78
    b	.L_skip_2
.L_skip_78:
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_77:
    ldr	r0, =CARD_B_E_S_CRYSTAL_CORE
    cmp	r2, r0
    bne	.L_skip_79
    b	.L_skip_2
.L_skip_79:
    add	r0, #11
    cmp	r2, r0
    beq	.L_skip_80
    b	.L_skip_19
.L_skip_80:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r7, #0
    movs	r4, #0
    lsl	r0, r6, #1
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001114
    cmp	r1, r0
    beq	.L_skip_81
    cmp	r1, r0
    bgt	.L_skip_82
    ldr	r0, =CARD_RED_EYES_B_DRAGON
    cmp	r1, r0
    beq	.L_skip_83
    b	.L_skip_84
    .ltorg
.L_skip_82:
    ldr	r0, =CARD_ZOA
    cmp	r1, r0
    beq	.L_skip_85
    b	.L_skip_84
    .ltorg
.L_skip_81:
    ldr	r7, =0x00001117
    ldr	r4, =0x00001232
    b	.L_skip_84
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_83:
    ldr	r7, =0x0000128C
    b	.L_skip_86
    .ltorg
.L_skip_85:
    ldr	r7, =0x0000112E
.L_skip_86:
    ldr	r4, =0x00001238
.L_skip_84:
    cmp	r7, #0
    beq	.L_skip_19
    cmp	r4, #0
    beq	.L_skip_19
    bl	F_0802D130
    cmp	r0, #0
    beq	.L_skip_19
    mov	r0, r8
    bl	CheckPlayerCanActivateEffects
    cmp	r0, #0
    beq	.L_skip_19
    add	r1, r4, #0
    add	r0, r5, #0
    movs	r2, #1
    movs	r3, #2
    bl	F_0801231C
    cmp	r0, #0
    beq	.L_skip_19
    movs	r4, #0
    ldr	r3, =PlayerDuelData
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r5
    add	r0, r2, r3
    ldrh	r0, [r0, #28]
    lsl	r1, r0, #19
    lsr	r0, r1, #25
    cmp	r4, r0
    bge	.L_skip_19
    ldr	r0, =card_number_to_id
    mov	r8, r0
    add	r6, r3, #0
    mov	ip, r5
    add	r5, r1, #0
    ldr	r1, =0x000028A4
    add	r0, r6, r1
    add	r3, r2, r0
.L_loop:
    ldrb	r2, [r3, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    beq	.L_skip_2
    add	r3, #1
    add	r4, #1
    lsr	r0, r5, #25
    cmp	r4, r0
    blt	.L_loop
    b	.L_skip_19
    .ltorg
.L_skip_2:
    movs	r0, #1
    b	.L_return
.L_skip_19:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
