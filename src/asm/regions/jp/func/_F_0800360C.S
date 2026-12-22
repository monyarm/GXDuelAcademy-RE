.file "_F_0800360C.S"
.thumb
.balign 4
F_0800360C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #132
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r0, #6
    mov	r8, r0
    ldr	r1, .L_data_1
    mov	sl, r1
    movs	r2, #175
    lsl	r2, r2, #1
    mov	r9, r2
    mov	r0, sp
    movs	r1, #64
    bl	FastClearMemory
    ldr	r0, .L_data_2
    lsl	r5, r6, #2
    add	r4, r5, r0
    ldr	r1, [r4, #0]
    movs	r7, #248
    lsl	r7, r7, #17
    add	r0, r1, #0
    and	r0, r7
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_loc_4
    cmp	r0, #21
    blt	.L_loc_4
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r1, r1, #17
    cmp	r1, #0
    beq	.L_loc_2
    ldr	r0, .L_data_3
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    mov	r0, sp
    bl	StrCat
.L_loc_2:
    ldr	r0, [r4, #0]
    and	r0, r7
    lsr	r0, r0, #20
    movs	r1, #3
    mov	r8, r1
    str	r5, [sp, #128]
    cmp	r0, #22
    beq	.L_loc_3
    b	.L_loc_32
.L_loc_3:
    movs	r2, #4
    mov	r8, r2
    b	.L_loc_32
    .hword 0x0000
.L_data_1:
    .word 0x06001800
.L_data_2:
    .word card_stats
.L_data_3:
    .word 0x0980298C
.L_loc_4:
    ldr	r2, .L_data_4
    ldr	r4, .L_data_5
    lsl	r5, r6, #2
    add	r4, r5, r4
    ldr	r0, [r4, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #18
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    mov	r0, sp
    bl	StrCat
    ldr	r0, [r4, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #18
    str	r5, [sp, #128]
    cmp	r0, #1
    beq	.L_loc_7
    cmp	r0, #1
    bgt	.L_loc_5
    b	.L_loc_32
.L_loc_5:
    cmp	r0, #2
    beq	.L_loc_12
    cmp	r0, #3
    bne	.L_loc_6
    b	.L_loc_25
.L_loc_6:
    b	.L_loc_32
    .hword 0x0000
.L_data_4:
    .word type_ptr_table_main
.L_data_5:
    .word card_stats
.L_loc_7:
    movs	r4, #0
    add	r0, r6, #0
    bl	GetToonClass
    cmp	r0, #0
    beq	.L_loc_8
    ldr	r1, .L_data_6
    mov	r0, sp
    bl	StrCat
    movs	r4, #1
.L_loc_8:
    add	r0, r6, #0
    bl	IsSpiritMonster
    cmp	r0, #0
    beq	.L_loc_9
    ldr	r1, .L_data_7
    mov	r0, sp
    bl	StrCat
    movs	r4, #1
.L_loc_9:
    add	r0, r6, #0
    bl	IsUnionMonster
    cmp	r0, #0
    beq	.L_loc_10
    ldr	r1, .L_data_8
    mov	r0, sp
    bl	StrCat
    movs	r4, #1
.L_loc_10:
    cmp	r4, #0
    beq	.L_loc_11
    b	.L_loc_32
.L_loc_11:
    ldr	r1, .L_data_9
    b	.L_loc_30
.L_data_6:
    .word str_toon
.L_data_7:
    .word str_spirit
.L_data_8:
    .word str_union
.L_data_9:
    .word str_effect
.L_loc_12:
    ldr	r1, .L_data_10
    lsl	r0, r6, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, .L_data_11
    cmp	r1, r0
    beq	.L_loc_23
    cmp	r1, r0
    bgt	.L_loc_17
    sub	r0, #218
    cmp	r1, r0
    beq	.L_loc_23
    cmp	r1, r0
    bgt	.L_loc_15
    ldr	r0, .L_data_12
    cmp	r1, r0
    beq	.L_loc_23
    cmp	r1, r0
    bgt	.L_loc_13
    sub	r0, #45
    cmp	r1, r0
    beq	.L_loc_23
    add	r0, #16
    b	.L_loc_19
.L_data_10:
    .word card_number_to_id
.L_data_11:
    .word MapScreen_unk_15B4
.L_data_12:
    .word CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET
.L_loc_13:
    ldr	r0, .L_data_13
    cmp	r1, r0
    beq	.L_loc_23
    cmp	r1, r0
    bgt	.L_loc_14
    ldr	r0, .L_data_14
    b	.L_loc_19
    .hword 0x0000
.L_data_13:
    .word CARD_ORD_5302
.L_data_14:
    .word CARD_ALLIGATOR_S_SWORD_DRAGON
.L_loc_14:
    ldr	r0, .L_data_15
    b	.L_loc_19
.L_data_15:
    .word CARD_ORD_5319
.L_loc_15:
    ldr	r0, .L_data_16
    cmp	r1, r0
    bgt	.L_loc_16
    sub	r0, #1
    cmp	r1, r0
    bge	.L_loc_23
    sub	r0, #117
    b	.L_loc_21
.L_data_16:
    .word CARD_F_G_D
.L_loc_16:
    ldr	r0, .L_data_17
    cmp	r1, r0
    beq	.L_loc_23
    add	r0, #25
    b	.L_loc_19
    .hword 0x0000   @ pad
.L_data_17:
    .word CARD_ORD_5528
.L_loc_17:
    ldr	r0, .L_data_18
    cmp	r1, r0
    bgt	.L_loc_20
    sub	r0, #1
    cmp	r1, r0
    bge	.L_loc_23
    ldr	r0, .L_data_19
    cmp	r1, r0
    beq	.L_loc_23
    cmp	r1, r0
    bgt	.L_loc_18
    sub	r0, #2
    b	.L_loc_21
    .hword 0x0000
.L_data_18:
    .word CARD_MOKEY_MOKEY_KING
.L_data_19:
    .word CARD_DARK_PALADIN
.L_loc_18:
    ldr	r0, .L_data_20
    cmp	r1, r0
    beq	.L_loc_23
    ldr	r0, .L_data_21
.L_loc_19:
    cmp	r1, r0
    beq	.L_loc_23
    b	.L_loc_24
    .hword 0x0000
.L_data_20:
    .word CARD_DARK_FLARE_KNIGHT
.L_data_21:
    .word CARD_OJAMA_KING
.L_loc_20:
    ldr	r0, .L_data_22
    cmp	r1, r0
    bgt	.L_loc_22
    sub	r0, #1
    cmp	r1, r0
    bge	.L_loc_23
    sub	r0, #79
.L_loc_21:
    cmp	r1, r0
    bgt	.L_loc_24
    sub	r0, #1
    cmp	r1, r0
    blt	.L_loc_24
    b	.L_loc_23
    .hword 0x0000   @ pad
.L_data_22:
    .word CARD_ELEMENTAL_HERO_THUNDER_GIANT
.L_loc_22:
    ldr	r0, .L_data_23
    cmp	r1, r0
    blt	.L_loc_24
    add	r0, #2
    cmp	r1, r0
    ble	.L_loc_23
    add	r0, #70
    cmp	r1, r0
    bne	.L_loc_24
.L_loc_23:
    ldr	r1, .L_data_24
    b	.L_loc_30
    .hword 0x0000
.L_data_23:
    .word CARD_UFOROID_FIGHTER
.L_data_24:
    .word str_fus_ef
.L_loc_24:
    ldr	r1, .L_data_25
    b	.L_loc_30
.L_data_25:
    .word str_fusion
.L_loc_25:
    ldr	r0, .L_data_26
    lsl	r1, r6, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, .L_data_27
    cmp	r1, r0
    bgt	.L_loc_28
    sub	r0, #1
    cmp	r1, r0
    bge	.L_loc_29
    sub	r0, #181
    cmp	r1, r0
    beq	.L_loc_29
    cmp	r1, r0
    bgt	.L_loc_26
    ldr	r0, .L_data_28
    b	.L_loc_27
    .hword 0x0000
.L_data_26:
    .word card_number_to_id
.L_data_27:
    .word CARD_DARK_MASTER_ZORC
.L_data_28:
    .word CARD_RELINQUISHED
.L_loc_26:
    ldr	r0, .L_data_29
.L_loc_27:
    cmp	r1, r0
    beq	.L_loc_29
    b	.L_loc_31
.L_data_29:
    .word CARD_SHINATO_KING_OF_A_HIGHER_PLANE
.L_loc_28:
    ldr	r0, .L_data_30
    cmp	r1, r0
    bgt	.L_loc_31
    sub	r0, #1
    cmp	r1, r0
    blt	.L_loc_31
.L_loc_29:
    ldr	r1, .L_data_31
.L_loc_30:
    mov	r0, sp
    bl	StrCat
    b	.L_loc_32
    .hword 0x0000
.L_data_30:
    .word CARD_ELEMENTAL_MISTRESS_DORIADO
.L_data_31:
    .word str_rit_ef
.L_loc_31:
    ldr	r1, .L_data_32
    mov	r0, sp
    bl	StrCat
.L_loc_32:
    ldr	r6, .L_data_33
    ldr	r7, .L_data_34
    movs	r1, #7
    ldrb	r0, [r7, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #8]
    and	r0, r2
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r6, #8]
    mov	r0, sp
    bl	StringLength
    add	r4, r0, #0
    bl	F_080DE6B8
    mul	r0, r4
    cmp	r0, #120
    ble	.L_loc_33
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
.L_loc_33:
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #29
    movs	r4, #2
    cmp	r0, #0
    bne	.L_loc_34
    movs	r4, #3
.L_loc_34:
    ldr	r2, .L_data_35
    ldrb	r0, [r6, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    str	r0, [r6, #4]
    movs	r0, #18
    movs	r1, #2
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    movs	r0, #2
    add	r1, r4, #0
    movs	r2, #8
    mov	r3, sp
    bl	F_080E03B8
    ldr	r0, .L_data_36
    mov	r1, r8
    bl	F_080E0A84
    movs	r1, #0
    ldr	r2, .L_data_37
    mov	ip, r2
    ldr	r0, .L_data_38
    mov	r8, r0
    movs	r7, #128
    lsl	r7, r7, #9
.L_loc_35:
    movs	r4, #0
    lsl	r0, r1, #16
    add	r6, r1, #1
    lsr	r5, r0, #11
    movs	r3, #224
    lsl	r3, r3, #12
.L_loc_36:
    lsr	r0, r3, #16
    add	r0, r0, r5
    lsl	r0, r0, #1
    add	r0, sl
    mov	r2, r9
    add	r1, r2, #1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    strh	r2, [r0, #0]
    add	r3, r3, r7
    add	r4, #1
    cmp	r4, #17
    ble	.L_loc_36
    add	r1, r6, #0
    cmp	r1, #1
    ble	.L_loc_35
    ldr	r0, [sp, #128]
    add	r0, ip
    ldr	r0, [r0, #0]
    add	r0, r8
    bl	F_08003588
    add	sp, #132
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_32:
    .word str_ritual
.L_data_33:
    .word TextState
.L_data_34:
    .word SaveData
.L_data_35:
    .word font_desc_glyphs
.L_data_36:
    .word 0x06006BC0
.L_data_37:
    .word card_desc_offsets
.L_data_38:
    .word card_descriptions
