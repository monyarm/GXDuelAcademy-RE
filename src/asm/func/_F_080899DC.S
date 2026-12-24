.file "_F_080899DC.S"
.thumb
F_080899DC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    movs	r0, #0
    str	r0, [sp, #0]
    ldr	r0, =SysState
    ldr	r1, =SysState_duel
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #6
    bls	.L_skip
    bl	.L_F_0808A40A
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    ldr	r2, =0x00002007
    mov	r9, r2
    movs	r0, #10
    add	r1, r7, #0
    ldr	r3, =str_practical_exam_1_battle
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    ldr	r3, =str_practical_exam_1_battle
    bl	DrawText
    add	r7, #24
    ldr	r3, =Duelist
    ldr	r4, =DUELIST_SIZE + Duelist_battle_damage
    add	r0, r3, r4
    ldr	r5, [r0, #0]
    mov	r8, r5
    movs	r0, #200
    mul	r5, r0
    movs	r1, #250
    lsl	r1, r1, #5
    add	r0, r5, #0
    bl	__divsi3
    add	r5, r0, #0
    cmp	r5, #200
    ble	.L_skip_2
    movs	r5, #200
.L_skip_2:
    ldr	r0, =str_practical_exam_1_battle
.ifdef REGION_JP
    ldr	r1, =0xFFFFFE0A
.else
    ldr	r1, =0xFFFFFDA8
.endif
    add	r4, r0, r1
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #12
    movs	r6, #206
    ldr	r2, =str_points
    mov	sl, r2
    movs	r0, #206
    add	r1, r7, #0
    movs	r2, #7
    mov	r3, sl
    bl	DrawText
    mov	r0, sl
    bl	StringLength
    ldr	r3, =TextState
    ldrb	r3, [r3, #8]
    lsl	r1, r3, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    ldr	r4, =font_desc_width + 8
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    mul	r0, r1
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    movs	r3, #200
    bl	DrawSjisNumber
    movs	r0, #200
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    ldr	r3, =str_item_15
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r5, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    add	r1, r6, #0
    sub	r1, #8
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r1, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    ldr	r3, =str_item_14
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, r9
    mov	r3, r8
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #2
    mov	r3, r8
    bl	DrawSjisNumber
    add	r7, #14
    ldr	r0, [sp, #0]
    add	r0, r0, r5
    str	r0, [sp, #0]
    ldr	r1, =Duelist
    ldr	r2, =0x00002B1A
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    mov	r8, r0
    lsl	r0, r0, #2
    add	r0, r8
    lsl	r5, r0, #1
    cmp	r5, #100
    ble	.L_skip_3
    movs	r5, #100
.L_skip_3:
    ldr	r3, =str_practical_exam_1_battle
.ifdef REGION_JP
    ldr	r0, =0xFFFFFE3E
.else
    ldr	r0, =0xFFFFFDEA
.endif
    add	r4, r3, r0
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #12
    movs	r6, #206
    movs	r0, #206
    add	r1, r7, #0
    movs	r2, #7
    mov	r3, sl
    bl	DrawText
    mov	r0, sl
    bl	StringLength
    ldr	r2, =TextState
    ldrb	r2, [r2, #8]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    ldr	r3, =font_desc_width + 8
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    mul	r0, r1
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    movs	r3, #100
    bl	DrawSjisNumber
    movs	r0, #100
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    ldr	r3, =str_item_15
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r5, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    add	r1, r6, #0
    sub	r1, #8
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r1, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    ldr	r3, =str_item_14
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, r9
    movs	r3, #10
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #8
    movs	r3, #10
    bl	DrawSjisNumber
    movs	r0, #10
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    ldr	r4, =str_item_13
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	DrawText
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    ldr	r4, =TextState
    ldrb	r4, [r4, #8]
    lsl	r0, r4, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    ldr	r1, =font_desc_width + 8
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #1
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, r9
    mov	r3, r8
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #2
    mov	r3, r8
    bl	DrawSjisNumber
    ldr	r2, [sp, #0]
    add	r2, r2, r5
    str	r2, [sp, #0]
    b	.L_F_0808A40A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r3, =0x00002007
    mov	sl, r3
    ldr	r4, =str_practical_exam_2_spells
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #24
    ldr	r0, =Duelist
    ldrh	r0, [r0, #20]
    lsl	r0, r0, #18
    lsr	r5, r0, #25
    mov	r8, r5
    lsl	r0, r5, #4
    sub	r0, r0, r5
    lsl	r5, r0, #1
    movs	r0, #150
    lsl	r0, r0, #1
    mov	r9, r0
    cmp	r5, r9
    ble	.L_skip_4
    mov	r5, r9
.L_skip_4:
.ifdef REGION_JP
    ldr	r1, =0xFFFFFEE8
.else
    ldr	r1, =0xFFFFFECE
.endif
    add	r4, r4, r1
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #12
    movs	r6, #206
    ldr	r4, =str_points
    movs	r0, #206
    add	r1, r7, #0
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    add	r0, r4, #0
    bl	StringLength
    ldr	r3, =TextState
    ldrb	r3, [r3, #8]
    lsl	r1, r3, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    ldr	r4, =font_desc_width + 8
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    mul	r0, r1
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    mov	r3, r9
    bl	DrawSjisNumber
    mov	r0, r9
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    ldr	r3, =str_item_15
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r5, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    add	r1, r6, #0
    sub	r1, #8
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r1, r0
    ldr	r3, =str_item_14
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    movs	r3, #30
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #8
    movs	r3, #30
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r4, =0x00002007
    mov	sl, r4
    ldr	r4, =str_practical_exam_3_traps
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #24
    ldr	r0, =Duelist
    ldr	r0, [r0, #20]
    lsl	r0, r0, #11
    lsr	r5, r0, #25
    mov	r8, r5
    lsl	r0, r5, #4
    sub	r0, r0, r5
    lsl	r5, r0, #1
    movs	r0, #150
    lsl	r0, r0, #1
    mov	r9, r0
    cmp	r5, r9
    ble	.L_skip_6
    mov	r5, r9
.L_skip_6:
.ifdef REGION_JP
    ldr	r1, =0xFFFFFEEE
.else
    ldr	r1, =0xFFFFFECC
.endif
    add	r4, r4, r1
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #12
    movs	r6, #206
    ldr	r4, =str_points
    movs	r0, #206
    add	r1, r7, #0
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    add	r0, r4, #0
    bl	StringLength
    ldr	r3, =TextState
    ldrb	r3, [r3, #8]
    lsl	r1, r3, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    ldr	r4, =font_desc_width + 8
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    mul	r0, r1
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    mov	r3, r9
    bl	DrawSjisNumber
    mov	r0, r9
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    ldr	r3, =str_item_15
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r5, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    add	r1, r6, #0
    sub	r1, #8
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r1, r0
    ldr	r3, =str_item_14
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    movs	r3, #30
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #8
    movs	r3, #30
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r4, =0x00002007
    mov	sl, r4
    ldr	r4, =str_practical_exam_4_damage
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #24
    ldr	r0, =Duelist
    ldr	r2, =DUELIST_SIZE + Duelist_total_damage
    add	r1, r0, r2
    ldr	r3, =DUELIST_SIZE + Duelist_battle_damage
    add	r0, r0, r3
    ldr	r1, [r1, #0]
    ldr	r0, [r0, #0]
    sub	r1, r1, r0
    mov	r8, r1
    cmp	r1, #0
    bge	.L_skip_7
    movs	r0, #0
    mov	r8, r0
.L_skip_7:
    mov	r1, r8
    lsl	r0, r1, #2
    add	r0, r8
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r5, r1, #2
    movs	r1, #250
    lsl	r1, r1, #5
    add	r0, r5, #0
    bl	__divsi3
    add	r5, r0, #0
    movs	r2, #150
    lsl	r2, r2, #1
    mov	r9, r2
    cmp	r5, r9
    ble	.L_skip_8
    mov	r5, r9
.L_skip_8:
.ifdef REGION_JP
    sub	r4, #202
.else
    sub	r4, #248
.endif
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #12
    movs	r6, #206
    ldr	r4, =str_points
    movs	r0, #206
    add	r1, r7, #0
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    add	r0, r4, #0
    bl	StringLength
    ldr	r2, =font_desc_width
    ldr	r1, =TextState
    ldrb	r1, [r1, #8]
    lsl	r1, r1, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r2, #8
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    mul	r0, r1
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    mov	r3, r9
    bl	DrawSjisNumber
    mov	r0, r9
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    ldr	r3, =str_item_15
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r5, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    add	r1, r6, #0
    sub	r1, #8
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r1, r0
    ldr	r3, =str_item_14
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    b	.L_skip_9
    .ltorg
.L_case_5:
    ldr	r4, =0x00002007
    mov	sl, r4
    ldr	r4, =str_practical_exam_5_fusion
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #24
    ldr	r0, =Duelist
    ldrh	r0, [r0, #22]
    lsl	r0, r0, #20
    lsr	r5, r0, #25
    mov	r8, r5
    movs	r0, #50
    mul	r5, r0
    add	r0, #250
    mov	r9, r0
    cmp	r5, r9
    ble	.L_skip_10
    mov	r5, r9
.L_skip_10:
.ifdef REGION_JP
    ldr	r1, =0xFFFFFEDE
.else
    ldr	r1, =0xFFFFFEB0
.endif
    add	r4, r4, r1
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #12
    movs	r6, #206
    ldr	r4, =str_points
    movs	r0, #206
    add	r1, r7, #0
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    add	r0, r4, #0
    bl	StringLength
    ldr	r3, =TextState
    ldrb	r3, [r3, #8]
    lsl	r1, r3, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    ldr	r4, =font_desc_width + 8
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    mul	r0, r1
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    mov	r3, r9
    bl	DrawSjisNumber
    mov	r0, r9
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    ldr	r3, =str_item_15
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r5, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    add	r1, r6, #0
    sub	r1, #8
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r1, r0
    ldr	r3, =str_item_14
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    movs	r3, #50
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #8
    movs	r3, #50
.L_skip_5:
    bl	DrawSjisNumber
    movs	r0, #30
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    ldr	r4, =str_item_13
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    ldr	r1, =TextState
    ldrb	r1, [r1, #8]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    ldr	r2, =font_desc_width + 8
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #1
    sub	r6, r6, r0
.L_skip_9:
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    mov	r3, r8
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #2
    mov	r3, r8
    bl	DrawSjisNumber
    ldr	r3, [sp, #0]
    add	r3, r3, r5
    str	r3, [sp, #0]
    b	.L_F_0808A40A
    .ltorg
.L_case_6:
    ldr	r4, =0x00002007
    mov	sl, r4
    ldr	r4, =str_practical_exam_6_ritual
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #24
    ldr	r1, =Duelist
    ldrb	r0, [r1, #23]
    lsr	r2, r0, #4
    movs	r0, #7
    ldrb	r1, [r1, #24]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r0, r2
    mov	r8, r0
    lsl	r0, r0, #4
    mov	r1, r8
    sub	r0, r0, r1
    lsl	r5, r0, #2
    movs	r2, #150
    lsl	r2, r2, #1
    mov	r9, r2
    cmp	r5, r9
    ble	.L_skip_11
    mov	r5, r9
.L_skip_11:
.ifdef REGION_JP
    ldr	r3, =0xFFFFFEE2
.else
    ldr	r3, =0xFFFFFEAA
.endif
    add	r4, r4, r3
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #12
    movs	r6, #206
    ldr	r4, =str_points
    movs	r0, #206
    add	r1, r7, #0
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    add	r0, r4, #0
    bl	StringLength
    ldr	r4, =TextState
    ldrb	r4, [r4, #8]
    lsl	r1, r4, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    ldr	r2, =font_desc_width + 8
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    mul	r0, r1
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    mov	r3, r9
    bl	DrawSjisNumber
    mov	r0, r9
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    ldr	r3, =str_item_15
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r5, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    add	r1, r6, #0
    sub	r1, #8
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r1, r0
    ldr	r3, =str_item_14
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    movs	r3, #60
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #8
    movs	r3, #60
    b	.L_skip_12
    .ltorg
.L_case_7:
    ldr	r1, =0x00002007
    mov	sl, r1
    ldr	r4, =str_practical_exam_7_special_summon
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #24
    ldr	r0, =Duelist
    ldrh	r0, [r0, #24]
    lsl	r0, r0, #22
    lsr	r5, r0, #25
    mov	r8, r5
    lsl	r0, r5, #4
    sub	r0, r0, r5
    lsl	r5, r0, #1
    movs	r2, #150
    lsl	r2, r2, #1
    mov	r9, r2
    cmp	r5, r9
    ble	.L_skip_13
    mov	r5, r9
.L_skip_13:
.ifdef REGION_JP
    ldr	r3, =0xFFFFFEE6
.else
    ldr	r3, =0xFFFFFEA4
.endif
    add	r4, r4, r3
    movs	r0, #10
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #12
    movs	r6, #206
    ldr	r4, =str_points
    movs	r0, #206
    add	r1, r7, #0
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    add	r0, r4, #0
    bl	StringLength
    ldr	r4, =TextState
    ldrb	r4, [r4, #8]
    lsl	r1, r4, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    ldr	r2, =font_desc_width + 8
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    mul	r0, r1
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    mov	r3, r9
    bl	DrawSjisNumber
    mov	r0, r9
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    ldr	r3, =str_item_15
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r5, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    add	r1, r6, #0
    sub	r1, #8
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r1, r0
    ldr	r3, =str_item_14
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    sub	r6, #24
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    movs	r3, #30
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #8
    movs	r3, #30
.L_skip_12:
    bl	DrawSjisNumber
    movs	r0, #30
    movs	r1, #10
    bl	GetTextLinesHeight
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r6, r6, r0
    ldr	r4, =str_item_13
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    add	r3, r4, #0
    bl	DrawText
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    ldr	r3, =TextState
    ldrb	r3, [r3, #8]
    lsl	r0, r3, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    ldr	r4, =font_desc_width + 8
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #1
    sub	r6, r6, r0
    add	r0, r6, #0
    add	r1, r7, #0
    mov	r2, sl
    mov	r3, r8
    bl	DrawSjisNumber
    add	r0, r6, #0
    add	r1, r7, #0
    movs	r2, #2
    mov	r3, r8
    bl	DrawSjisNumber
    ldr	r0, [sp, #0]
    add	r0, r0, r5
    str	r0, [sp, #0]
.L_F_0808A40A:
    ldr	r0, [sp, #0]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
