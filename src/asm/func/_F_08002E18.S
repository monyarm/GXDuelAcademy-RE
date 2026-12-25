.file "_F_08002E18.S"
.thumb
F_08002E18:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #68
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    ldr	r1, =card_stats
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsr	r0, r1, #29
    mov	r8, r0
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r4, r0, #20
    add	r7, r4, #0
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r6, r1, #17
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #16
    str	r1, [sp, #0]
    movs	r1, #130
    add	r2, r5, #0
    movs	r3, #2
    bl	ShowCardPicture
    cmp	r4, #21
    beq	.L_skip
    cmp	r4, #21
    bgt	.L_skip_2
    cmp	r4, #1
    bge	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r0, #128
    lsl	r0, r0, #5
    ldr	r3, =scene_card_info_monster_card_frame
    movs	r1, #80
    movs	r2, #202
    bl	DrawPicture
    ldr	r4, =PLTT + 0xA0
    add	r0, r5, #0
    bl	GetCardFramePalette
    add	r1, r0, #0
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r0, r5, #0
    bl	F_08002AB8
    ldr	r0, =OBJ_PLTT + 0xE0
    mov	r4, r8
    sub	r4, #1
    lsl	r1, r4, #5
    ldr	r2, =icon_attribute_small_light_pal
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x7C40
    lsl	r4, r4, #7
    ldr	r1, =icon_attribute_small_light
    add	r4, r4, r1
    add	r1, r4, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x20
    ldr	r1, =ui_system_debug_font + 0x20
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r0, r5, #0
    bl	HasVariableAtkDef
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    add	r0, r5, #0
    bl	DrawCardDetailStatTexts
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r7, #22
    beq	.L_skip_10
    b	.L_skip_4
.L_skip:
    movs	r0, #128
    lsl	r0, r0, #5
    ldr	r3, =scene_card_info_spell_trap_card_frame
    movs	r1, #80
    movs	r2, #202
    bl	DrawPicture
    ldr	r4, =PLTT + 0xA0
    add	r0, r5, #0
.L_skip_9:
    bl	GetCardFramePalette
    add	r1, r0, #0
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r0, r5, #0
    bl	F_08002AB8
    ldr	r0, =OBJ_PLTT + 0xE0
    ldr	r1, =icon_attribute_small_trap_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x7C40
    ldr	r1, =icon_attribute_small_trap
    b	.L_skip_11
    .ltorg
.L_skip_10:
    movs	r0, #128
    lsl	r0, r0, #5
    ldr	r3, =scene_card_info_spell_trap_card_frame
    movs	r1, #80
    movs	r2, #202
    bl	DrawPicture
    ldr	r4, =PLTT + 0xA0
    add	r0, r5, #0
    bl	GetCardFramePalette
    add	r1, r0, #0
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r0, r5, #0
    bl	F_08002AB8
    ldr	r0, =OBJ_PLTT + 0xE0
    ldr	r1, =icon_attribute_small_spell_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x7C40
    ldr	r1, =icon_attribute_small_spell
.L_skip_11:
    movs	r2, #128
    bl	LoadDataInWordChuncks
    cmp	r6, #0
    beq	.L_skip_4
    ldr	r0, =OBJ_PLTT + 0x100
    ldr	r1, =ui_duel_subtype_marks_pal_main
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x7CC0
    sub	r1, r6, #1
    lsl	r1, r1, #5
    ldr	r2, =ui_duel_subtype_marks
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    mov	r0, r9
    mov	r1, sl
    bl	DrawCardDetailStats
    b	.L_skip_4
.L_skip_6:
    mov	r0, r9
    mov	r1, sl
    bl	DrawCardDetailStats
.L_skip_4:
    add	sp, #68
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
