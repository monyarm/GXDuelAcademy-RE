.file "_F_0800360C.S"
.thumb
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
    ldr	r1, =VRAM + 0x1800
    mov	sl, r1
    movs	r2, #175
    lsl	r2, r2, #1
    mov	r9, r2
    mov	r0, sp
    movs	r1, #64
    bl	FastClearMemory
    ldr	r0, =card_stats
    lsl	r5, r6, #2
    add	r4, r5, r0
    ldr	r1, [r4, #0]
    movs	r7, #248
    lsl	r7, r7, #17
    add	r0, r1, #0
    and	r0, r7
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip
    cmp	r0, #21
    blt	.L_skip
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r1, r1, #17
    cmp	r1, #0
    beq	.L_skip_2
    ldr	r0, =type_ptr_table_main + 0x80
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    mov	r0, sp
    bl	F_080E1E20
.L_skip_2:
    ldr	r0, [r4, #0]
    and	r0, r7
    lsr	r0, r0, #20
    movs	r1, #3
    mov	r8, r1
    str	r5, [sp, #128]
    cmp	r0, #22
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r2, #4
    mov	r8, r2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r2, =type_ptr_table_main
    ldr	r4, =card_stats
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
    bl	F_080E1E20
    ldr	r0, [r4, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #18
    str	r5, [sp, #128]
    cmp	r0, #1
    beq	.L_skip_5
    cmp	r0, #1
    bgt	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    cmp	r0, #2
    beq	.L_skip_7
    cmp	r0, #3
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r4, #0
    add	r0, r6, #0
    bl	F_080DCDC0
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r1, =str_toon
    mov	r0, sp
    bl	F_080E1E20
    movs	r4, #1
.L_skip_10:
    add	r0, r6, #0
    bl	F_080DCE18
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r1, =str_spirit
    mov	r0, sp
    bl	F_080E1E20
    movs	r4, #1
.L_skip_11:
    add	r0, r6, #0
    bl	F_080DCE58
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r1, =str_union
    mov	r0, sp
    bl	F_080E1E20
    movs	r4, #1
.L_skip_12:
    cmp	r4, #0
    beq	.L_skip_13
    b	.L_skip_4
.L_skip_13:
    ldr	r1, =str_effect
    b	.L_skip_14
    .ltorg
.L_skip_7:
    ldr	r1, =card_number_to_id
    lsl	r0, r6, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_XYZ_DRAGON_CANNON
    cmp	r1, r0
    beq	.L_skip_15
    cmp	r1, r0
    bgt	.L_skip_16
    sub	r0, #218
    cmp	r1, r0
    beq	.L_skip_15
    cmp	r1, r0
    bgt	.L_skip_17
    ldr	r0, =CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET
    cmp	r1, r0
    beq	.L_skip_15
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #45
    cmp	r1, r0
    beq	.L_skip_15
    add	r0, #16
    b	.L_skip_19
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_ORD_5302
    cmp	r1, r0
    beq	.L_skip_15
    cmp	r1, r0
    bgt	.L_skip_20
    ldr	r0, =0x0000138B
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =0x000014C7
    b	.L_skip_19
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_F_G_D
    cmp	r1, r0
    bgt	.L_skip_21
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_15
    sub	r0, #117
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_ORD_5528
    cmp	r1, r0
    beq	.L_skip_15
    add	r0, #25
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_MOKEY_MOKEY_KING
    cmp	r1, r0
    bgt	.L_skip_23
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_15
    ldr	r0, =CARD_DARK_PALADIN
    cmp	r1, r0
    beq	.L_skip_15
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #2
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r0, =CARD_DARK_FLARE_KNIGHT
    cmp	r1, r0
    beq	.L_skip_15
    ldr	r0, =0x000017EE
.L_skip_19:
    cmp	r1, r0
    beq	.L_skip_15
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bgt	.L_skip_26
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_15
    sub	r0, #79
.L_skip_22:
    cmp	r1, r0
    bgt	.L_skip_25
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_25
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_UFOROID_FIGHTER
    cmp	r1, r0
    blt	.L_skip_25
    add	r0, #2
    cmp	r1, r0
    ble	.L_skip_15
    add	r0, #70
    cmp	r1, r0
    bne	.L_skip_25
.L_skip_15:
    ldr	r1, =str_fus_ef
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    ldr	r1, =str_fusion
    b	.L_skip_14
    .ltorg
.L_skip_9:
    ldr	r0, =card_number_to_id
    lsl	r1, r6, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_DARK_MASTER_ZORC
    cmp	r1, r0
    bgt	.L_skip_27
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_28
    sub	r0, #181
    cmp	r1, r0
    beq	.L_skip_28
    cmp	r1, r0
    bgt	.L_skip_29
    ldr	r0, =0x00001281
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    ldr	r0, =0x00001641
.L_skip_30:
    cmp	r1, r0
    beq	.L_skip_28
    b	.L_skip_31
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_ELEMENTAL_MISTRESS_DORIADO
    cmp	r1, r0
    bgt	.L_skip_31
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_31
.L_skip_28:
    ldr	r1, =str_rit_ef
.L_skip_14:
    mov	r0, sp
    bl	F_080E1E20
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    ldr	r1, =str_ritual
    mov	r0, sp
    bl	F_080E1E20
.L_skip_4:
    ldr	r6, =TextState
    ldr	r5, =rom_game_code + 0x2
    ldrh	r0, [r5, #0]
    lsr	r1, r0, #8
    movs	r7, #74
    eor	r1, r7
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
    ble	.L_skip_32
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
.L_skip_32:
    ldrh	r5, [r5, #0]
    lsr	r0, r5, #8
    movs	r4, #2
    cmp	r0, r7
    bne	.L_skip_33
    movs	r4, #3
.L_skip_33:
    ldr	r2, =font_desc_glyphs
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
    ldr	r0, =VRAM + 0x6BC0
    mov	r1, r8
    bl	F_080E0A84
    movs	r1, #0
    ldr	r2, =card_desc_offsets - 0x4
    mov	ip, r2
    ldr	r0, =card_descriptions
    mov	r8, r0
    movs	r7, #128
    lsl	r7, r7, #9
.L_loop_2:
    movs	r4, #0
    lsl	r0, r1, #16
    add	r6, r1, #1
    lsr	r5, r0, #11
    movs	r3, #224
    lsl	r3, r3, #12
.L_loop:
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
    ble	.L_loop
    add	r1, r6, #0
    cmp	r1, #1
    ble	.L_loop_2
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
    .ltorg
