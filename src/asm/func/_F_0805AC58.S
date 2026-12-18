.file "_F_0805AC58.S"
.thumb
F_0805AC58:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldr	r2, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r2
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ARCHLORD_ZERATO
    add	r6, r2, #0
    cmp	r1, r0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, r0
    bgt	.L_skip_3
    ldr	r0, =CARD_XY_DRAGON_CANNON
    cmp	r1, r0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #171
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #9
    cmp	r1, r0
    blt	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    ldr	r0, =CARD_ORD_5097
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    cmp	r1, r0
    bgt	.L_skip_10
    ldr	r0, =0x00001117
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =0x000014B5
    b	.L_skip_12
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_LAVA_GOLEM
    cmp	r1, r0
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #82
    cmp	r1, r0
    bne	.L_skip_16
    b	.L_skip_2
.L_skip_16:
    add	r0, #75
    b	.L_skip_12
    .ltorg
.L_skip_15:
    ldr	r0, =0x0000157E
    b	.L_skip_17
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #2
    cmp	r1, r0
    blt	.L_skip_19
    b	.L_skip_2
.L_skip_19:
    sub	r0, #73
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_21
    b	.L_skip_5
.L_skip_21:
    sub	r0, #69
.L_skip_12:
    cmp	r1, r0
    bne	.L_skip_22
    b	.L_skip_5
.L_skip_22:
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =0x000015FC
    b	.L_skip_11
    .ltorg
.L_skip_18:
    ldr	r0, =0x000016EC
    cmp	r1, r0
    bne	.L_skip_24
    b	.L_skip_2
.L_skip_24:
    cmp	r1, r0
    bgt	.L_skip_25
    sub	r0, #112
    cmp	r1, r0
    bne	.L_skip_26
    b	.L_skip_2
.L_skip_26:
    add	r0, #24
    b	.L_skip_11
    .ltorg
.L_skip_25:
    ldr	r0, =0x00001725
    cmp	r1, r0
    bne	.L_skip_27
    b	.L_skip_2
.L_skip_27:
    add	r0, #4
    b	.L_skip_11
    .ltorg
.L_skip_3:
    ldr	r0, =0x00001895
    cmp	r1, r0
    bgt	.L_skip_28
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_2
    sub	r0, #204
    cmp	r1, r0
    bgt	.L_skip_29
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_5
    sub	r0, #63
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_30
    sub	r0, #28
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    ldr	r0, =0x000017C2
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #4
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    ldr	r0, =0x00001816
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_31
    sub	r0, #66
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #7
    b	.L_skip_11
    .ltorg
.L_skip_31:
    movs	r0, #193
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #75
    b	.L_skip_11
.L_skip_28:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_skip_32
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_2
    sub	r0, #20
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_33
    sub	r0, #8
.L_skip_17:
    cmp	r1, r0
    bgt	.L_skip_23
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_23
    b	.L_skip_2
    .ltorg
.L_skip_33:
    ldr	r0, =0x000018B9
    b	.L_skip_11
    .ltorg
.L_skip_32:
    ldr	r0, =CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_34
    sub	r0, #8
.L_skip_11:
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    ldr	r0, =CARD_WINGED_KURIBOH_LV10
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #61
    cmp	r1, r0
    bne	.L_skip_23
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r3, #127
    add	r0, r4, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #13
    bne	.L_skip_23
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_14:
    add	r0, r5, #0
    mul	r0, r3
    add	r0, r0, r6
    ldr	r1, =0x00002AA5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    blt	.L_skip_2
.L_skip_23:
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_35
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    add	r0, r4, #0
    movs	r1, #1
    bl	F_0800E158
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
