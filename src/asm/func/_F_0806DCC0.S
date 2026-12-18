.file "_F_0806DCC0.S"
.thumb
F_0806DCC0:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    add	r6, r0, #0
    add	r5, r1, #0
    ldr	r3, =card_stats
    ldr	r4, =PlayerDuelData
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip
    cmp	r0, #21
    blt	.L_skip
    b	.L_skip_2
.L_skip:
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #18
    cmp	r0, #3
    bgt	.L_skip_3
    cmp	r0, #2
    blt	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r3, =card_number_to_id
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r4, [r0, #0]
    ldr	r0, =CARD_DARK_MAGICIAN_KNIGHT
    cmp	r4, r0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    cmp	r4, r0
    ble	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    ldr	r0, =CARD_ORD_5097
    cmp	r4, r0
    bne	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    cmp	r4, r0
    bgt	.L_skip_8
    ldr	r0, =0x00001117
    cmp	r4, r0
    bne	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    cmp	r4, r0
    bgt	.L_skip_10
    ldr	r0, =CARD_HARPIE_LADY_SISTERS
    cmp	r4, r0
    bne	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    cmp	r4, r0
    bgt	.L_skip_12
    sub	r0, #6
    cmp	r4, r0
    ble	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    sub	r0, #1
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =0x00000FE9
    b	.L_skip_16
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_TOON_SUMMONED_SKULL
    cmp	r4, r0
    bgt	.L_skip_17
    sub	r0, #2
    cmp	r4, r0
    blt	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    ldr	r0, =0x0000111C
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =0x000012A5
    b	.L_skip_20
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_LAVA_GOLEM
    cmp	r4, r0
    bne	.L_skip_21
    b	.L_skip_2
.L_skip_21:
    cmp	r4, r0
    bgt	.L_skip_22
    sub	r0, #82
    cmp	r4, r0
    bne	.L_skip_23
    b	.L_skip_2
.L_skip_23:
    cmp	r4, r0
    bgt	.L_skip_24
    sub	r0, #32
    cmp	r4, r0
    ble	.L_skip_25
    b	.L_skip_14
.L_skip_25:
    sub	r0, #9
    cmp	r4, r0
    bge	.L_skip_26
    b	.L_skip_14
.L_skip_26:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r0, =0x0000154A
.L_skip_20:
    cmp	r4, r0
    beq	.L_skip_19
    b	.L_skip_14
    .ltorg
.L_skip_22:
    ldr	r0, =CARD_DARK_PALADIN
    cmp	r4, r0
    beq	.L_skip_2
    cmp	r4, r0
    bgt	.L_skip_27
    sub	r0, #126
    cmp	r4, r0
    ble	.L_skip_28
    b	.L_skip_14
.L_skip_28:
    sub	r0, #1
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r4, r0
    bgt	.L_skip_14
    sub	r0, #2
.L_skip_15:
    cmp	r4, r0
    blt	.L_skip_14
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_GEARFRIED_THE_SWORDMASTER
    cmp	r4, r0
    beq	.L_skip_2
    cmp	r4, r0
    bgt	.L_skip_29
    ldr	r0, =CARD_ARCHLORD_ZERATO
    cmp	r4, r0
    beq	.L_skip_2
    cmp	r4, r0
    bgt	.L_skip_30
    sub	r0, #108
    cmp	r4, r0
    beq	.L_skip_2
    cmp	r4, r0
    bgt	.L_skip_31
    sub	r0, #88
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    ldr	r0, =0x00001725
    cmp	r4, r0
    beq	.L_skip_2
    add	r0, #4
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    ldr	r0, =0x000017D4
    cmp	r4, r0
    beq	.L_skip_2
    cmp	r4, r0
    bgt	.L_skip_32
    sub	r0, #76
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    ldr	r0, =0x000017DB
    cmp	r4, r0
    beq	.L_skip_2
    add	r0, #59
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r4, r0
    bgt	.L_skip_33
    sub	r0, #1
    cmp	r4, r0
    bge	.L_skip_2
    sub	r0, #29
    cmp	r4, r0
    blt	.L_skip_14
    add	r0, #1
    cmp	r4, r0
    ble	.L_skip_2
    add	r0, #8
    b	.L_skip_16
    .ltorg
.L_skip_33:
    ldr	r0, =CARD_WINGED_KURIBOH_LV10
    cmp	r4, r0
    beq	.L_skip_2
    cmp	r4, r0
    bgt	.L_skip_34
    sub	r0, #38
    cmp	r4, r0
    beq	.L_skip_2
    add	r0, #37
    b	.L_skip_16
    .ltorg
.L_skip_34:
    ldr	r0, =0x00001938
    cmp	r4, r0
    beq	.L_skip_2
    add	r0, #11
.L_skip_16:
    cmp	r4, r0
    bne	.L_skip_14
.L_skip_2:
    movs	r0, #0
    b	.L_skip_35
    .ltorg
.L_skip_19:
    ldr	r0, =0x000012BE
    movs	r3, #1
    add	r2, r3, #0
    lsl	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    str	r3, [sp, #4]
    movs	r1, #255
    movs	r3, #32
    bl	ShowConfirmationPrompt
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_35
    .ltorg
.L_skip_14:
    movs	r0, #1
.L_skip_35:
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
