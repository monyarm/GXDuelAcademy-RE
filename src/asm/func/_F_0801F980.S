.file "_F_0801F980.S"
.thumb
F_0801F980:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r7, r0, #0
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
    movs	r0, #1
    sub	r5, r0, r7
    add	r0, r5, #0
    bl	CountMonsters
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =card_number_to_id
    lsl	r1, r4, #1
    add	r1, r1, r0
    ldr	r0, =CARD_ZOMBYRA_THE_DARK
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r1, =0x00001619
    add	r0, r6, #0
    movs	r2, #1
    movs	r3, #16
    bl	CountLinkedCardsNamed
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_3
.L_skip_4:
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =card_number_to_id
    lsl	r1, r4, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_SERVANT_OF_CATABOLISM
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_7
    b	.L_skip_5
.L_skip_7:
    ldr	r0, =CARD_JINZO_7
    cmp	r1, r0
    bne	.L_skip_8
    b	.L_skip_5
.L_skip_8:
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #35
    cmp	r1, r0
    bne	.L_skip_10
    b	.L_skip_5
.L_skip_10:
    cmp	r1, r0
    blt	.L_skip_11
    add	r0, #11
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =CARD_QUEENS_DOUBLE
    cmp	r1, r0
    bne	.L_skip_13
    b	.L_skip_5
.L_skip_13:
    cmp	r1, r0
    bgt	.L_skip_14
    sub	r0, #147
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_5
.L_skip_15:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =CARD_GEAR_GOLEM_THE_MOVING_FORTRESS
    cmp	r1, r0
    beq	.L_skip_16
    add	r0, #246
    cmp	r1, r0
    beq	.L_skip_17
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_DRILLAGO
    cmp	r1, r0
    beq	.L_skip_18
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #188
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    blt	.L_skip_11
    add	r0, #154
.L_skip_12:
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_11
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =CARD_AMPHIBIOUS_BUGROTH_MK_3
    cmp	r1, r0
    beq	.L_skip_20
    cmp	r1, r0
    bgt	.L_skip_21
    sub	r0, #4
    cmp	r1, r0
    beq	.L_skip_22
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_RAGING_FLAME_SPRITE
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #64
    cmp	r1, r0
    beq	.L_skip_23
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    add	r0, r6, #0
    movs	r1, #14
    bl	TestCardFlagAt
    b	.L_skip_24
.L_skip_17:
    add	r0, r5, #0
    bl	HasNoLightDarkOrWindMonster
    b	.L_skip_24
.L_skip_18:
    add	r0, r5, #0
    bl	HasOnlyStrongFaceUpMonsters
    b	.L_skip_24
.L_skip_22:
    add	r0, r5, #0
    bl	HasOnlyDefenseMonsters
    b	.L_skip_24
.L_skip_20:
    bl	IsUmiInEffect
    b	.L_skip_24
.L_skip_23:
    add	r0, r7, #0
    bl	OpponentHasOnlyDefenders
.L_skip_24:
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_11:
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
    lsr	r0, r0, #17
    bl	GetToonClass
    cmp	r0, #1
    blt	.L_skip_25
    cmp	r0, #2
    ble	.L_skip_26
    cmp	r0, #3
    beq	.L_skip_27
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    movs	r0, #1
    sub	r0, r0, r7
    b	.L_skip_28
.L_skip_27:
    ldr	r0, =0x000012BE
    movs	r4, #1
    add	r2, r4, #0
    lsl	r2, r7
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #14
    str	r1, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    beq	.L_skip_25
    sub	r0, r4, r7
.L_skip_28:
    bl	HasFaceUpToonMonster
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_25
.L_skip_5:
    movs	r0, #1
    b	.L_skip_29
    .ltorg
.L_skip_25:
    ldr	r7, =Duelist
    movs	r1, #127
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r2, r0, #4
    movs	r0, #128
    and	r0, r6
    asr	r1, r0, #7
    ldr	r6, =DUELIST_SIZE
    add	r0, r1, #0
    mul	r0, r6
    add	r0, r2, r0
    add	r0, r0, r7
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_3
    mov	ip, r2
    movs	r0, #128
    mov	sl, r0
    add	r5, r1, #0
    mov	r3, ip
    mov	r9, r6
    ldr	r1, =card_number_to_id
    mov	r8, r1
.L_loop:
    mov	r0, r9
    mul	r0, r5
    add	r0, r3, r0
    ldr	r1, =Duelist
    add	r1, #64
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #1
    beq	.L_skip_30
    cmp	r0, #4
    beq	.L_skip_31
    b	.L_skip_32
    .ltorg
.L_skip_30:
    add	r0, r2, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, sl
    and	r2, r0
    asr	r0, r2, #7
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_ORD_5725
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_32
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    add	r0, r2, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, sl
    and	r2, r0
    asr	r0, r2, #7
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_OVERPOWERING_EYE
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_5
.L_skip_32:
    add	r3, #2
    add	r4, #1
    ldr	r7, =Duelist
    ldr	r6, =DUELIST_SIZE
    add	r0, r5, #0
    mul	r0, r6
    add	r0, ip
    add	r0, r0, r7
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop
.L_skip_3:
    movs	r0, #0
.L_skip_29:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
