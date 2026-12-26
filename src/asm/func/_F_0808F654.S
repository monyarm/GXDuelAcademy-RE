.file "_F_0808F654.S"
.thumb
F_0808F654:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    ldr	r4, =Duelist
    movs	r3, #127
    and	r3, r7
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r5, r0, #17
    sub	r3, #100
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    cmp	r3, #26
    bhi	.L_skip
    ldr	r1, =token_records_lookup
    lsr	r0, r0, #13
    sub	r0, #16
    add	r0, r0, r1
    ldrb	r0, [r0, #8]
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =card_stats
    lsl	r1, r5, #2
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    lsr	r0, r0, #29
.L_skip_2:
    str	r0, [sp, #0]
    movs	r2, #127
    and	r2, r7
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_3
    ldr	r3, =token_records_lookup
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #13
    sub	r0, #16
    add	r0, r0, r3
    ldrh	r0, [r0, #8]
    lsr	r0, r0, #8
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r1, =card_stats
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
.L_skip_4:
    add	r6, r0, #0
    movs	r2, #127
    and	r2, r7
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_5
    ldr	r3, =token_records_lookup
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #13
    sub	r0, #16
    add	r0, r0, r3
    ldrh	r0, [r0, #10]
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r1, =card_stats
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
.L_skip_6:
    mov	sl, r0
    movs	r0, #127
    and	r0, r7
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bls	.L_skip_7
    ldr	r1, =card_stats
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #0
.L_skip_8:
    mov	r8, r0
    movs	r0, #127
    and	r0, r7
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_9
    ldr	r1, =0x00000246
    add	r0, r5, #0
    movs	r2, #10
    bl	RenderCardSpriteToVram
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r1, =0x00000246
    add	r0, r5, #0
    movs	r2, #10
    bl	BlitCardSpriteDirect
.L_skip_10:
    cmp	r6, #22
    bgt	.L_skip_11
    cmp	r6, #21
    blt	.L_skip_11
    movs	r1, #225
    lsl	r1, r1, #1
    ldr	r2, =scene_card_info_spell_trap_card_frame
    movs	r0, #224
    bl	F_0808F434
    b	.L_skip_12
    .ltorg
.L_skip_11:
    movs	r1, #225
    lsl	r1, r1, #1
    ldr	r2, =scene_card_info_monster_card_frame
    movs	r0, #224
    bl	F_0808F434
.L_skip_12:
    movs	r0, #127
    and	r0, r7
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_13
    ldr	r0, =OBJ_PLTT + 0x1C0
    ldr	r1, =card_frame_palettes_token
    movs	r2, #32
    bl	LoadDataInWordChuncks
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r4, =OBJ_PLTT + 0x1C0
    add	r0, r5, #0
    bl	GetCardFramePalette
    add	r1, r0, #0
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_skip_14:
    add	r0, r7, #0
    bl	F_0808F0DC
    cmp	r6, #21
    beq	.L_skip_15
    cmp	r6, #21
    bgt	.L_skip_16
    cmp	r6, #1
    bge	.L_skip_17
    b	.L_skip_18
.L_skip_17:
    ldr	r0, =OBJ_PLTT + 0x1E0
    mov	r9, r0
    ldr	r4, [sp, #0]
    sub	r4, #1
    lsl	r5, r4, #5
    ldr	r0, =icon_attribute_small_light_pal
    add	r5, r5, r0
    mov	r0, r9
    add	r1, r5, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r6, =0x00060006
    movs	r1, #235
    lsl	r1, r1, #1
    mov	r8, r1
    lsl	r4, r4, #7
    ldr	r0, =icon_attribute_small_light
    add	r4, r4, r0
    add	r0, r6, #0
    add	r2, r4, #0
    movs	r3, #15
    bl	DrawTileSquare
    add	r0, r7, #0
    bl	DrawOriginalStats
    mov	r0, r9
    add	r1, r5, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r0, r6, #0
    mov	r1, r8
    add	r2, r4, #0
    movs	r3, #15
    bl	DrawTileSquare
    movs	r4, #0
    cmp	r4, sl
    bge	.L_skip_18
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    cmp	r6, #22
    beq	.L_skip_20
    b	.L_skip_18
.L_skip_15:
    ldr	r0, =OBJ_PLTT + 0x1E0
    ldr	r1, =icon_attribute_small_trap_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x00060006
    movs	r1, #235
    lsl	r1, r1, #1
    ldr	r2, =icon_attribute_small_trap
    movs	r3, #15
    bl	DrawTileSquare
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_18
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =OBJ_PLTT + 0x1E0
    ldr	r1, =icon_attribute_small_spell_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x00060006
    movs	r1, #235
    lsl	r1, r1, #1
    ldr	r2, =icon_attribute_small_spell
    movs	r3, #15
    bl	DrawTileSquare
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_18
.L_skip_21:
    ldr	r0, =OBJ_PLTT + 0xE0
    ldr	r1, =ui_duel_subtype_marks_pal_main
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =0x00050050
    movs	r1, #129
    lsl	r1, r1, #2
    mov	r2, r8
    sub	r2, #1
    lsl	r2, r2, #5
    ldr	r3, =ui_duel_subtype_marks
    add	r2, r2, r3
    movs	r3, #7
    bl	DrawObjTile8bpp
    b	.L_skip_18
    .ltorg
.L_skip_19:
    movs	r0, #8
    mov	r1, sl
    cmp	r1, #10
    bls	.L_skip_22
    movs	r0, #7
.L_skip_22:
    add	r1, r4, #0
    mul	r1, r0
    movs	r0, #85
    sub	r0, r0, r1
    movs	r1, #192
    lsl	r1, r1, #11
    orr	r0, r1
    movs	r1, #129
    lsl	r1, r1, #2
    ldr	r2, =ui_duel_small_icons + 0x20
    movs	r3, #0
    bl	DrawObjTile8bpp
    add	r4, #1
    cmp	r4, sl
    blt	.L_skip_19
.L_skip_18:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
