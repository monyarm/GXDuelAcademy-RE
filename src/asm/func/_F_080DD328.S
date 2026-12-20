.file "_F_080DD328.S"
.thumb
F_080DD328:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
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
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    cmp	r0, #0
    blt	.L_skip_4
    cmp	r0, #3
    bgt	.L_skip_4
    cmp	r0, #2
    blt	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    add	r0, r4, #0
    bl	GetToonClass
    cmp	r0, #2
    bgt	.L_skip_6
    cmp	r0, #1
    blt	.L_skip_6
    b	.L_skip_5
.L_skip_6:
    ldr	r0, =card_number_to_id
    lsl	r1, r4, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_CHAOS_SORCERER
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_8
    b	.L_skip_5
.L_skip_8:
    ldr	r0, =CARD_ORD_5222
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_5
.L_skip_9:
    cmp	r1, r0
    bgt	.L_skip_10
    ldr	r0, =0x00001117
    cmp	r1, r0
    bne	.L_skip_11
    b	.L_skip_5
.L_skip_11:
    cmp	r1, r0
    bgt	.L_skip_12
    ldr	r0, =CARD_HARPIE_LADY_SISTERS
    cmp	r1, r0
    bne	.L_skip_13
    b	.L_skip_5
.L_skip_13:
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #6
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =0x00000FE9
    b	.L_skip_16
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_RED_EYES_BLACK_METAL_DRAGON
    cmp	r1, r0
    bne	.L_skip_17
    b	.L_skip_5
.L_skip_17:
    cmp	r1, r0
    bgt	.L_skip_18
    ldr	r0, =0x0000111C
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_5
.L_skip_19:
    add	r0, #18
    b	.L_skip_16
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_VALKYRION_THE_MAGNA_WARRIOR
    cmp	r1, r0
    bne	.L_skip_20
    b	.L_skip_5
.L_skip_20:
    add	r0, #95
    b	.L_skip_16
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_LAVA_GOLEM
    cmp	r1, r0
    bne	.L_skip_21
    b	.L_skip_5
.L_skip_21:
    cmp	r1, r0
    bgt	.L_skip_22
    sub	r0, #241
    cmp	r1, r0
    bgt	.L_skip_23
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_24
    b	.L_skip_5
.L_skip_24:
    sub	r0, #21
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r0, =CARD_GRADIUS_OPTION
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_5
.L_skip_25:
    add	r0, #56
    b	.L_skip_16
    .ltorg
.L_skip_22:
    ldr	r0, =CARD_EXODIA_NECROSS
    cmp	r1, r0
    bgt	.L_skip_26
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_5
    sub	r0, #169
    b	.L_skip_16
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_DARK_MAGICIAN_KNIGHT
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #21
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =0x000017D4
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_27
    sub	r0, #124
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_28
    sub	r0, #108
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_29
    sub	r0, #33
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #25
    b	.L_skip_16
    .ltorg
.L_skip_29:
    ldr	r0, =0x00001725
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #4
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    ldr	r0, =0x000017C2
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_30
    sub	r0, #86
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #28
    b	.L_skip_16
    .ltorg
.L_skip_30:
    ldr	r0, =0x000017C6
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #3
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_ANCIENT_GEAR_BEAST
    cmp	r1, r0
    bgt	.L_skip_31
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_5
    sub	r0, #64
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_32
    sub	r0, #144
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #59
    b	.L_skip_16
    .ltorg
.L_skip_32:
    ldr	r0, =0x00001895
.L_skip_15:
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_2
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    movs	r0, #199
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_33
    sub	r0, #44
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #5
.L_skip_16:
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_2
.L_skip_33:
    ldr	r0, =CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #30
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_5:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
