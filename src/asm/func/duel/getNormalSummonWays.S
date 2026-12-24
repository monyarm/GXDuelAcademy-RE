.file "getNormalSummonWays.S"
.thumb
GetNormalSummonWays:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r6, r1, #0
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r4, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    cmp	r0, #3
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    cmp	r0, #2
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    add	r0, r4, #0
    bl	GetToonClass
    cmp	r0, #2
    bgt	.L_skip_5
    cmp	r0, #1
    blt	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    ldr	r0, =card_number_to_id
    lsl	r1, r4, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    ldr	r0, =CARD_ORD_5222
    cmp	r1, r0
    bne	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =CARD_ORD_4380
    cmp	r1, r0
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    cmp	r1, r0
    bgt	.L_skip_12
    ldr	r0, =CARD_HARPIE_LADY_SISTERS
    cmp	r1, r0
    bne	.L_skip_13
    b	.L_skip_2
.L_skip_13:
    ldr	r0, =0x00001117
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_RED_EYES_BLACK_METAL_DRAGON
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_2
.L_skip_15:
    cmp	r1, r0
    bgt	.L_skip_16
    ldr	r0, =0x0000112E
    b	.L_skip_14
    .ltorg
.L_skip_16:
    ldr	r0, =0x0000138A
    b	.L_skip_14
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_GARUDA_THE_WIND_SPIRIT
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_18
    b	.L_skip_2
.L_skip_18:
    sub	r0, #21
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_GRADIUS_OPTION
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_2
.L_skip_19:
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #33
    cmp	r1, r0
    beq	.L_skip_21
    b	.L_skip_22
    .ltorg
.L_skip_20:
    ldr	r0, =0x00001578
    b	.L_skip_14
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_RARE_METAL_DRAGON
    cmp	r1, r0
    bne	.L_skip_23
    b	.L_skip_2
.L_skip_23:
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #249
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_2
.L_skip_25:
    cmp	r1, r0
    bgt	.L_skip_26
    sub	r0, #79
    cmp	r1, r0
    bne	.L_skip_27
    b	.L_skip_2
.L_skip_27:
    cmp	r1, r0
    blt	.L_skip_22
    add	r0, #77
    cmp	r1, r0
    bgt	.L_skip_22
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_22
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_ARCHLORD_ZERATO
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_2
.L_skip_28:
    cmp	r1, r0
    bgt	.L_skip_29
    sub	r0, #116
    b	.L_skip_14
    .ltorg
.L_skip_29:
    ldr	r0, =0x00001788
    b	.L_skip_14
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    bne	.L_skip_30
    b	.L_skip_2
.L_skip_30:
    cmp	r1, r0
    bgt	.L_skip_31
    sub	r0, #73
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_32
    sub	r0, #162
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    ldr	r0, =0x00001894
    b	.L_skip_14
    .ltorg
.L_skip_31:
    ldr	r0, =CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_33
    sub	r0, #47
.L_skip_14:
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    ldr	r0, =CARD_WINGED_KURIBOH_LV10
    cmp	r1, r0
    bne	.L_skip_22
    b	.L_skip_2
    .ltorg
.L_skip_21:
    add	r0, r5, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    ble	.L_skip_2
    add	r0, r5, #0
    bl	CountMonsters
    cmp	r0, #0
    bgt	.L_skip_34
    b	.L_skip_35
.L_skip_11:
    add	r0, r5, #0
    bl	HasAllThreeCutCards
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r5, #0
    bl	CanPlayerNormalSummon
    lsl	r0, r0, #16
    b	.L_skip_34
.L_skip_22:
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #0
    blt	.L_skip_36
    cmp	r0, #4
    ble	.L_skip_37
    cmp	r0, #6
    bgt	.L_skip_36
    add	r0, r5, #0
    movs	r1, #255
    movs	r2, #1
    movs	r3, #255
    bl	CountOtherTributableMonsters
    cmp	r0, #0
    ble	.L_skip_2
    b	.L_skip_38
    .ltorg
.L_skip_37:
    add	r0, r5, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    ble	.L_skip_2
.L_skip_35:
    add	r0, r5, #0
    bl	CanPlayerNormalSummon
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_34
    movs	r0, #3
    b	.L_return
.L_skip_36:
    add	r0, r5, #0
    movs	r1, #255
    movs	r2, #1
    movs	r3, #255
    bl	CountOtherTributableMonsters
    cmp	r0, #1
    ble	.L_skip_2
.L_skip_38:
    add	r0, r5, #0
    bl	CanPlayerNormalSummon
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_39
.L_skip_34:
    movs	r0, #1
    b	.L_return
.L_skip_39:
    movs	r0, #5
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
