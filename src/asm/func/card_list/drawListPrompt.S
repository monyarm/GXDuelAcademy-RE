.file "drawListPrompt.S"
.thumb
DrawListPrompt:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #260
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r0, #10
    mov	r9, r0
    movs	r6, #0
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r2, r0, r2
    ldr	r4, =0x000070C0
    add	r0, r2, r4
    ldrh	r0, [r0, #0]
    lsl	r3, r0, #20
    sub	r1, #6
    add	r0, r2, r1
    lsr	r1, r3, #20
    ldrh	r0, [r0, #0]
    cmp	r1, r0
.L_loop:
    bcs	.L_skip
    lsr	r0, r3, #18
    add	r4, r2, r0
    b	.L_skip_2
    .ltorg
.L_skip:
    add	r4, r2, #0
    cmp	r0, #0
    bne	.L_skip_2
    movs	r4, #0
.L_skip_2:
    cmp	r4, #0
    beq	.L_skip_4
    ldr	r3, =Duelist
    ldr	r2, [r4, #0]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r6, r0, #24
.L_skip_4:
    ldr	r0, =CardListParams
    ldrh	r7, [r0, #8]
    ldr	r2, =CardListParams_purpose_MASK
    and	r2, r7
    add	r3, r0, #0
    cmp	r2, #0
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r4, #0
    bne	.L_skip_7
    movs	r5, #1
.L_skip_7:
    ldr	r1, =CardListScreen
    ldr	r4, =CardListScreen_rows_blended
    add	r1, r1, r4
    movs	r0, #62
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #18
    bne	.L_skip_8
    movs	r5, #1
.L_skip_8:
    cmp	r5, #0
    bne	.L_skip_9
    b	.L_skip_6
.L_skip_9:
    movs	r0, #10
    mov	r8, r0
    movs	r1, #11
    mov	r9, r1
    add	r1, r3, #0
    add	r1, #44
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    cmp	r2, #7
    bne	.L_skip_10
    ldr	r5, =str_select_card_order
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, [r3, #0]
    lsl	r2, r0, #11
    ldrh	r0, [r3, #0]
    lsl	r4, r0, #21
    lsr	r1, r2, #22
    lsr	r0, r4, #22
    cmp	r1, r0
    bcc	.L_skip_12
    cmp	r1, r0
    bne	.L_skip_13
.L_skip_12:
    ldr	r5, =str_select
    b	.L_skip_11
    .ltorg
.L_skip_13:
    lsl	r0, r7, #20
    lsr	r0, r0, #20
    sub	r0, #3
    cmp	r0, #6
    bls	.L_skip_15
    b	.L_case_4
.L_skip_15:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case_3:
    add	r4, sp, #4
    ldr	r5, =str_6_d_7_more_fusion_material_required
    ldr	r0, [r3, #0]
    lsl	r2, r0, #11
    ldrh	r3, [r3, #0]
    lsl	r3, r3, #21
.L_skip_14:
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    cmp	r1, r0
    bcc	.L_skip_16
    sub	r2, r1, r0
    b	.L_skip_17
    .ltorg
.L_skip_16:
    movs	r2, #0
.L_skip_17:
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #1
    bl	PutNumberInText
    add	r5, sp, #132
    ldr	r6, =str_6_d_7_more_fusion_material_required
.L_loop_2:
    ldr	r1, =CardListParams
    ldr	r0, [r1, #0]
    lsl	r2, r0, #11
    ldrh	r1, [r1, #0]
    lsl	r3, r1, #21
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    add	r4, r5, #0
    cmp	r1, r0
    bcc	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    b	.L_skip_20
    .ltorg
.L_case_2:
    add	r4, sp, #4
    ldr	r5, =str_6_d_7_more_stars_required
    ldr	r0, [r3, #0]
    lsl	r2, r0, #11
    ldrh	r3, [r3, #0]
    lsl	r3, r3, #21
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    cmp	r1, r0
    bcc	.L_skip_21
    sub	r2, r1, r0
    b	.L_skip_22
    .ltorg
.L_skip_21:
    movs	r2, #0
.L_skip_22:
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #1
    bl	PutNumberInText
    add	r5, sp, #132
    ldr	r6, =str_6_d_7_more_stars_required
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    add	r4, sp, #4
    ldr	r5, =str_remove_6_d_7_more
    ldr	r0, [r3, #0]
    lsl	r2, r0, #11
    ldrh	r3, [r3, #0]
    lsl	r3, r3, #21
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    cmp	r1, r0
    bcc	.L_skip_23
    sub	r2, r1, r0
    b	.L_skip_24
    .ltorg
.L_skip_23:
    movs	r2, #0
.L_skip_24:
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #1
    bl	PutNumberInText
    add	r5, sp, #132
    ldr	r6, =str_remove_6_d_7_more
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    add	r4, sp, #4
    ldr	r5, =str_add_6_d_7_more
    ldr	r0, [r3, #0]
    lsl	r2, r0, #11
    ldrh	r3, [r3, #0]
    lsl	r3, r3, #21
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    cmp	r1, r0
    bcc	.L_skip_25
    sub	r2, r1, r0
    b	.L_skip_26
    .ltorg
.L_skip_25:
    movs	r2, #0
.L_skip_26:
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #1
    bl	PutNumberInText
    add	r5, sp, #132
    ldr	r6, =str_add_6_d_7_more
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r2, [r3, #0]
    ldr	r0, =0x001FF800
    and	r0, r2
    movs	r1, #128
.L_skip_27:
    lsl	r1, r1, #4
    cmp	r0, r1
.L_loop_3:
    beq	.L_skip_28
    add	r4, sp, #4
    ldr	r5, =str_you_can_still_select_6_d_7_cards
    lsl	r2, r2, #11
    ldrh	r3, [r3, #0]
    lsl	r3, r3, #21
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    cmp	r1, r0
    bcc	.L_skip_29
    sub	r2, r1, r0
    b	.L_skip_30
    .ltorg
.L_skip_29:
    movs	r2, #0
.L_skip_30:
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #1
    bl	PutNumberInText
    add	r5, sp, #132
    ldr	r6, =str_you_can_still_select_6_d_7_cards
.L_loop_4:
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r2, [r3, #0]
    ldr	r0, =0x001FF800
    and	r0, r2
    movs	r1, #128
    lsl	r1, r1, #4
    cmp	r0, r1
    bne	.L_skip_33
.L_skip_28:
    ldr	r5, =str_select_card
.L_skip_11:
    add	r0, sp, #4
    add	r1, r5, #0
    bl	StrCopy
    add	r4, sp, #132
    add	r0, r4, #0
    add	r1, r5, #0
    bl	StrCopy
    b	.L_skip_34
    .ltorg
.L_skip_33:
    add	r4, sp, #4
    ldr	r5, =str_select_remaining_6_d_7_cards
    lsl	r2, r2, #11
    ldrh	r3, [r3, #0]
    lsl	r3, r3, #21
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    cmp	r1, r0
    bcc	.L_skip_35
    sub	r2, r1, r0
.L_skip_31:
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    movs	r2, #0
.L_skip_36:
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #1
    bl	PutNumberInText
    add	r5, sp, #132
    ldr	r6, =str_select_remaining_6_d_7_cards
.L_skip_32:
    ldr	r1, =CardListParams
    ldr	r0, [r1, #0]
    lsl	r2, r0, #11
    ldrh	r1, [r1, #0]
    lsl	r3, r1, #21
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    add	r4, r5, #0
    cmp	r1, r0
    bcc	.L_skip_20
.L_skip_19:
    sub	r2, r1, r0
    b	.L_skip_37
    .ltorg
.L_skip_20:
    movs	r2, #0
.L_skip_37:
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r3, #0
    bl	PutNumberInText
    b	.L_skip_34
.L_skip_6:
    add	r0, r6, #0
    bl	GetCardPileName
    add	r5, r0, #0
    cmp	r5, #0
    beq	.L_skip_38
    add	r0, sp, #4
    add	r1, r5, #0
    bl	StrCopy
    add	r4, sp, #132
    add	r0, r4, #0
    add	r1, r5, #0
    bl	StrCopy
    add	r0, r6, #0
    bl	GetCardPileColor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
.L_skip_34:
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #29
    movs	r1, #2
    bl	InitTextCanvas
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    mov	r2, r9
    orr	r2, r0
    mov	r9, r2
    movs	r0, #1
    movs	r1, #2
    add	r3, r4, #0
    bl	DrawText
.L_skip_3:
    movs	r0, #1
    movs	r1, #2
    mov	r2, r8
    add	r3, sp, #4
    bl	DrawText
    ldr	r0, =VRAM + 0x80C0
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r1, =CardListScreen + 0x800
    movs	r2, #6
    movs	r0, #28
.L_loop_5:
    strh	r2, [r1, #0]
    add	r2, #1
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop_5
    add	r1, #6
    movs	r0, #28
.L_loop_6:
    strh	r2, [r1, #0]
    add	r2, #1
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop_6
    bl	DrawChoicesLeft
    ldr	r0, =SysState
    movs	r4, #242
    lsl	r4, r4, #1
    add	r1, r0, r4
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_38
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_skip_38:
    add	sp, #260
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
