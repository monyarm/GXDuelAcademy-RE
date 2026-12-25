.file "drawChosenCardInfo.S"
.thumb
DrawChosenCardInfo:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r2, r0, #0
    movs	r0, #0
    str	r0, [sp, #8]
    cmp	r2, #0
    bne	.L_skip
    movs	r1, #0
    str	r1, [sp, #0]
    b	.L_skip_2
.L_skip:
    ldr	r0, [r2, #0]
    lsl	r1, r0, #21
    lsr	r1, r1, #21
    str	r1, [sp, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    str	r0, [sp, #4]
.L_skip_2:
    ldr	r0, =card_total_number
    ldr	r4, [sp, #0]
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bhi	.L_skip_3
    cmp	r4, #0
    bne	.L_skip_4
.L_skip_3:
    ldr	r6, =CardListScreen + 0x800
    movs	r4, #224
    lsl	r4, r4, #2
    add	r6, r6, r4
    movs	r5, #192
    lsl	r5, r5, #1
    add	r0, r6, #0
    add	r1, r5, #0
    bl	FastClearMemory
    movs	r0, #144
    lsl	r0, r0, #3
    add	r6, r6, r0
    add	r6, r6, r4
    add	r0, r6, #0
    add	r1, r5, #0
    bl	FastClearMemory
    movs	r0, #0
    movs	r1, #0
    bl	SetListRowHBlank
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r0, r2, #0
    bl	DrawEntryName
    ldr	r0, =CardListData
    ldr	r4, =0x0000E189
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #5
    bne	.L_skip_6
    movs	r2, #0
    movs	r1, #127
    ldr	r6, [sp, #4]
    and	r1, r6
    add	r0, r1, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_7
    movs	r2, #1
.L_skip_7:
    str	r2, [sp, #8]
    ldr	r4, =Duelist
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r0, #128
    ldr	r1, [sp, #4]
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r3, r2, r4
    add	r0, r3, #0
    add	r0, #48
    ldrb	r5, [r0, #0]
    lsl	r0, r5, #27
    lsr	r7, r0, #27
    ldr	r1, =card_stats
    ldr	r6, [sp, #0]
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    mov	r8, r0
    lsr	r5, r5, #5
    mov	r9, r5
    add	r3, #49
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    mov	sl, r0
    add	r0, r4, #0
    add	r0, #40
    add	r0, r2, r0
    ldrh	r5, [r0, #0]
    add	r4, #44
    add	r2, r2, r4
    ldrh	r6, [r2, #0]
    b	.L_skip_8
    .ltorg
.L_skip_6:
    ldr	r1, =card_stats
    ldr	r2, [sp, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r7, r0, #20
    movs	r0, #224
    lsl	r0, r0, #12
    and	r0, r2
    lsr	r0, r0, #17
    mov	r8, r0
    lsr	r4, r2, #29
    mov	r9, r4
    movs	r0, #240
    lsl	r0, r0, #21
    and	r0, r2
    lsr	r0, r0, #25
    mov	sl, r0
    lsl	r1, r2, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r5, r0, #1
    ldr	r1, =0x000001FF
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r6, r0, #1
.L_skip_8:
    cmp	r7, #21
    beq	.L_skip_9
    cmp	r7, #22
    beq	.L_skip_10
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_bg_maps + 0xC9E
    add	r2, r1, r0
    ldr	r0, =0x000090A6
    strh	r0, [r2, #0]
    ldr	r2, =CardListScreen_bg_maps + 0xCDE
    add	r1, r1, r2
    add	r0, #1
    strh	r0, [r1, #0]
    ldr	r0, [sp, #0]
    bl	HasVariableAtkDef
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_11
.L_loop:
    b	.L_skip_12
.L_skip_11:
    ldr	r0, [sp, #0]
.L_loop_2:
    bl	FindStatText
    ldr	r2, =card_stat_text
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldrb	r4, [r1, #2]
    cmp	r4, #63
    beq	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    b	.L_skip_15
    .ltorg
.L_skip_9:
    ldr	r6, =icon_attribute_large_trap_pal
    ldr	r0, =PLTT + 0xC0
    add	r1, r6, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r6, =icon_attribute_large_trap
    ldr	r0, =VRAM + 0x91C0
    add	r1, r6, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    mov	r6, r8
    cmp	r6, #0
    beq	.L_skip_16
    ldr	r0, =PLTT + 0xE0
    ldr	r1, =icon_spell_trap_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    mov	r0, r8
    sub	r0, #1
    lsl	r0, r0, #7
    ldr	r1, =icon_spell_trap_counter
    add	r6, r0, r1
    ldr	r0, =VRAM + 0x9240
    add	r1, r6, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r0, =VRAM + 0x9240
    movs	r1, #128
    bl	FastClearMemory
.L_skip_17:
    ldr	r6, =CardListScreen + 0xC9E
    add	r0, r6, #0
    movs	r1, #30
    bl	FastClearMemory
    add	r6, #64
    add	r0, r6, #0
    movs	r1, #30
    bl	FastClearMemory
    ldr	r0, =0xFFFFFEF8
    add	r6, r6, r0
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r6, =icon_attribute_large_spell_pal
    ldr	r0, =PLTT + 0xC0
    add	r1, r6, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r6, =icon_attribute_large_spell
    ldr	r0, =VRAM + 0x91C0
    add	r1, r6, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_19
    ldr	r0, =PLTT + 0xE0
    ldr	r1, =icon_spell_trap_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    mov	r0, r8
    sub	r0, #1
    lsl	r0, r0, #7
    ldr	r1, =icon_spell_trap_counter
    add	r6, r0, r1
    ldr	r0, =VRAM + 0x9240
    add	r1, r6, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =VRAM + 0x9240
    movs	r1, #128
    bl	FastClearMemory
.L_skip_20:
    ldr	r6, =CardListScreen + 0xC9E
    add	r0, r6, #0
    movs	r1, #30
    bl	FastClearMemory
    add	r6, #64
    add	r0, r6, #0
    movs	r1, #30
    bl	FastClearMemory
    ldr	r2, =0xFFFFFEF8
    add	r6, r6, r2
.L_skip_18:
    add	r0, r6, #0
    movs	r1, #32
    bl	FastClearMemory
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r5, =0x0000FFFF
.L_skip_14:
    ldrb	r1, [r1, #10]
    cmp	r1, #63
    bne	.L_skip_12
    ldr	r6, =0x0000FFFF
.L_skip_12:
    ldr	r4, =CardListScreen + 0xCA0
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #4
    movs	r3, #0
    bl	WriteNumberToMap
    add	r0, r4, #0
    add	r0, #64
    add	r1, r6, #0
    movs	r2, #4
    movs	r3, #0
    bl	WriteNumberToMap
    mov	r0, r9
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsl	r1, r0, #5
    ldr	r0, =icon_attribute_large_light_pal
    add	r6, r1, r0
    ldr	r0, =PLTT + 0xC0
    add	r1, r6, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    mov	r6, r9
    lsl	r1, r6, #7
    ldr	r0, =icon_attribute_large_light
    add	r6, r1, r0
    ldr	r0, =VRAM + 0x91C0
    add	r1, r6, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    sub	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r7, #5
    ldr	r0, =icon_palettes
    add	r6, r1, r0
    ldr	r0, =PLTT + 0xE0
    add	r1, r6, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    lsl	r1, r7, #7
    ldr	r0, =dragon_icon
    add	r6, r1, r0
    ldr	r0, =VRAM + 0x9240
    add	r1, r6, #0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    movs	r2, #0
    ldr	r1, =0x000090A5
    sub	r4, #202
    movs	r0, #0
.L_loop_3:
    cmp	r2, sl
    bge	.L_skip_22
    strh	r1, [r4, #0]
    b	.L_skip_23
    .ltorg
.L_skip_22:
    strh	r0, [r4, #0]
.L_skip_23:
    add	r4, #2
    add	r2, #1
    cmp	r2, #15
    ble	.L_loop_3
    ldr	r6, =0x00000255
    add	r0, r6, #0
    ldr	r1, [sp, #0]
    bl	DrawMonsterKindMark
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_25
    add	r6, #2
.L_skip_25:
    ldr	r1, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r1, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #40
    bne	.L_skip_26
    add	r0, r6, #0
    ldr	r1, [sp, #4]
    bl	DrawListEntryMarks
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, r6, r0
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_26:
    ldr	r0, =0x0000025A
    cmp	r6, r0
    bhi	.L_skip_21
    lsl	r5, r6, #1
    ldr	r0, =CardListScreen + 0x800
    add	r5, r5, r0
    movs	r0, #31
    and	r6, r0
    movs	r4, #32
    sub	r4, r4, r6
    lsl	r4, r4, #1
    add	r0, r5, #0
    add	r1, r4, #0
    bl	FastClearMemory
    add	r5, #64
    add	r0, r5, #0
.L_skip_24:
    add	r1, r4, #0
    bl	FastClearMemory
.L_skip_21:
    ldr	r1, [sp, #8]
    cmp	r1, #0
    beq	.L_skip_27
    ldr	r0, =CardListScreen + 0xBCC
    movs	r1, #8
    bl	FastClearMemory
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r0, =CardListScreen + 0xBCC
    ldr	r1, [sp, #0]
    movs	r2, #4
    movs	r3, #1
    bl	WriteNumberToMap
.L_skip_28:
    movs	r2, #0
    ldr	r0, =CardListScreen
    movs	r3, #0
    ldr	r4, =CardListScreen_bg_maps + 0xC0C
    add	r1, r0, r4
    ldr	r6, =CardListScreen_bg_maps + 0xC4C
    add	r0, r0, r6
.L_loop_4:
    strh	r3, [r1, #0]
    strh	r3, [r0, #0]
    sub	r1, #2
    sub	r0, #2
    add	r2, #1
    cmp	r2, #5
    ble	.L_loop_4
    bl	MoveCardNameToBg
    movs	r2, #0
    ldr	r3, =CardListScreen + 0x800
    movs	r0, #192
    lsl	r0, r0, #7
    add	r5, r0, #0
    movs	r1, #224
    lsl	r1, r1, #7
    add	r4, r1, #0
.L_loop_5:
    ldr	r0, =0x0000024A
    add	r1, r2, r0
    lsl	r1, r1, #1
    add	r1, r1, r3
    add	r0, r2, #0
    add	r0, #142
    orr	r0, r5
    strh	r0, [r1, #0]
    ldr	r0, =0x0000026A
    add	r1, r2, r0
    lsl	r1, r1, #1
    add	r1, r1, r3
    add	r0, r2, #0
    add	r0, #144
    orr	r0, r5
    strh	r0, [r1, #0]
    movs	r0, #147
    lsl	r0, r0, #2
    add	r1, r2, r0
    lsl	r1, r1, #1
    add	r1, r1, r3
    add	r0, r2, #0
    add	r0, #146
    orr	r0, r4
    strh	r0, [r1, #0]
    movs	r0, #155
    lsl	r0, r0, #2
    add	r1, r2, r0
    lsl	r1, r1, #1
    add	r1, r1, r3
    add	r0, r2, #0
    add	r0, #148
    orr	r0, r4
    strh	r0, [r1, #0]
    add	r2, #1
    cmp	r2, #1
    ble	.L_loop_5
.L_skip_5:
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_29
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_skip_29:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
