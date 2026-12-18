.file "_F_0806E634.S"
.thumb
F_0806E634:
    push	{r4, lr}
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r0
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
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
    bl	F_080DCDC0
    cmp	r0, #2
    bgt	.L_skip_5
    cmp	r0, #1
    blt	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_MAGICIAN_KNIGHT
    cmp	r1, r0
    bne	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    cmp	r1, r0
    bgt	.L_skip_7
    ldr	r0, =CARD_ORD_5222
    cmp	r1, r0
    bne	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =CARD_METALZOA
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_10
    ldr	r0, =CARD_HARPIE_LADY_SISTERS
    cmp	r1, r0
    beq	.L_skip_2
    ldr	r0, =0x00001117
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_RED_EYES_BLACK_METAL_DRAGON
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #254
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_GARUDA_THE_WIND_SPIRIT
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #4
    cmp	r1, r0
    bge	.L_skip_2
    sub	r0, #21
    b	.L_skip_11
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_GRADIUS_OPTION
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    blt	.L_skip_13
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #2
    b	.L_skip_14
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_SPIRIT_OF_THE_PHARAOH
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #189
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_16
    sub	r0, #2
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #4
.L_skip_14:
    cmp	r1, r0
    blt	.L_skip_13
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #116
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_MEGAROCK_DRAGON
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #240
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #208
    b	.L_skip_11
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #47
.L_skip_11:
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_WINGED_KURIBOH_LV10
    cmp	r1, r0
    bne	.L_skip_13
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
