.file "checkChosenFusionMaterials.S"
.thumb
CheckChosenFusionMaterials:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r4, =0xFFFFFCFC
    add	sp, r4
    ldr	r1, =CardListData
    movs	r6, #0
    movs	r5, #0
    ldr	r2, =CardListHalf_count
    add	r0, r1, r2
    ldr	r2, =EffectContext
    mov	r9, r2
    ldr	r2, =card_number_to_id
    mov	r8, r2
    ldr	r2, =Duelist
    mov	ip, r2
    ldrh	r2, [r0, #0]
    cmp	r6, r2
    bge	.L_skip
    add	r3, r0, #0
    add	r4, r1, #0
.L_loop:
    ldr	r2, [r4, #0]
    lsl	r0, r2, #11
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_skip_2
    mov	r1, sp
    add	r1, r1, r6
    add	r1, #4
    lsr	r0, r2, #11
    strb	r0, [r1, #0]
    add	r6, #1
.L_skip_2:
    add	r4, #4
    add	r5, #1
    ldrh	r0, [r3, #0]
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    movs	r0, #251
    lsl	r0, r0, #3
    add	r0, r9
    ldrb	r5, [r0, #0]
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, ip
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r3, [r0, #0]
    ldr	r0, =CARD_FUSION_GATE
    cmp	r3, r0
    beq	.L_skip_3
    cmp	r3, r0
    ble	.L_skip_4
    ldr	r0, =CARD_POWER_BOND
    cmp	r3, r0
    beq	.L_skip_3
    cmp	r3, r0
    blt	.L_skip_5
    add	r0, #35
    cmp	r3, r0
    bgt	.L_skip_5
    sub	r0, #1
    cmp	r3, r0
    blt	.L_skip_5
    b	.L_skip_3
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_POLYMERIZATION
    cmp	r3, r0
    beq	.L_skip_3
    add	r0, #30
    cmp	r3, r0
    beq	.L_skip_3
.L_skip_5:
    ldr	r0, =EffectContext_respond_to
    add	r0, r9
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r5, r0, #24
    ldr	r1, =DuelEngine
    ldr	r2, =0x00000351
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    cmp	r0, #0
    bge	.L_skip_6
    ldr	r2, =0x000005DD
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_6
    sub	r2, #57
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r5, r0, #24
.L_skip_6:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_ELEMENTAL_BURST
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_3
    ldr	r0, =str_duel_visual_list_d_list_selcard_c
    movs	r1, #171
    lsl	r1, r1, #1
    ldr	r2, =str_item_15 - 0x4
    movs	r3, #1
    bl	AgbAssert
.L_skip_3:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ELEMENTAL_BURST
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    ldr	r0, =CARD_ORD_4867
    cmp	r1, r0
    beq	.L_skip_9
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #30
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =0x0000149C
.L_skip_11:
    cmp	r1, r0
    beq	.L_skip_9
    b	.L_skip_12
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_POWER_BOND
    cmp	r1, r0
    beq	.L_skip_9
    cmp	r1, r0
    blt	.L_skip_12
    add	r0, #35
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_12
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_unk_808
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r1, sp, #4
    add	r2, r6, #0
    bl	ValidateTargetListStrictCond
    b	.L_skip_13
    .ltorg
.L_skip_9:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_unk_808
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    add	r1, sp, #4
    add	r2, r6, #0
    bl	ValidateTargetListStrict
    b	.L_skip_13
    .ltorg
.L_skip_7:
    add	r0, sp, #4
    add	r1, r6, #0
    bl	CoversFourElements
.L_skip_13:
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    b	.L_skip_14
.L_skip_12:
    ldr	r0, =str_duel_visual_list_d_list_selcard_c
    movs	r1, #182
    lsl	r1, r1, #1
    ldr	r2, =str_item_15 - 0x4
    movs	r3, #1
    bl	AgbAssert
.L_skip_14:
    cmp	r7, #0
    beq	.L_skip_15
    b	.L_skip_16
.L_skip_15:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r1, r0, #17
    lsr	r0, r1, #16
    add	r0, r0, r4
    ldrh	r4, [r0, #0]
    ldr	r0, =CARD_ELEMENTAL_BURST
    mov	ip, r3
    cmp	r4, r0
    beq	.L_skip_17
    cmp	r4, r0
    bgt	.L_skip_18
    ldr	r0, =CARD_ORD_4867
    cmp	r4, r0
    beq	.L_skip_19
    cmp	r4, r0
    bgt	.L_skip_20
    sub	r0, #30
    b	.L_skip_21
    .ltorg
.L_skip_20:
    ldr	r0, =0x0000149C
.L_skip_21:
    cmp	r4, r0
    beq	.L_skip_19
    b	.L_skip_22
    .ltorg
.L_skip_18:
    ldr	r0, =CARD_POWER_BOND
    cmp	r4, r0
    beq	.L_skip_19
    cmp	r4, r0
    blt	.L_skip_22
    add	r0, #35
    cmp	r4, r0
    bgt	.L_skip_22
    sub	r0, #1
    cmp	r4, r0
    blt	.L_skip_22
.L_skip_19:
    ldr	r4, =str_incorrect_fusion_material_for_5_s_7_sele
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_unk_808
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, sp, #4
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    b	.L_skip_22
    .ltorg
.L_skip_17:
    ldr	r4, =str_you_did_not_correctly_pay_the_activation
    lsr	r0, r1, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, sp, #4
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    add	r5, sp, #516
.ifndef REGION_JP
    ldr	r0, =0x00001166
    add	r2, r4, r0
    add	r0, r5, #0
    add	r1, sp, #4
    bl	ReplaceStringInTemplate2
    ldr	r1, =0x00001154
    add	r2, r4, r1
    add	r0, sp, #4
    add	r1, r5, #0
    bl	ReplaceStringInTemplate2
.endif
    ldr	r0, =0x0000115A
    add	r2, r4, r0
    add	r0, r5, #0
    add	r1, sp, #4
    bl	ReplaceStringInTemplate2
.ifdef REGION_JP
    ldr	r1, =0x00001142
    add	r2, r4, r1
    add	r0, sp, #4
    add	r1, r5, #0
    bl	ReplaceStringInTemplate2
    ldr	r0, =0x0000114A
    add	r2, r4, r0
    add	r0, r5, #0
    add	r1, sp, #4
    bl	ReplaceStringInTemplate2
    ldr	r1, =0x00001152
.else
    movs	r1, #139
    lsl	r1, r1, #5
.endif
    add	r4, r4, r1
    add	r0, sp, #4
    add	r1, r5, #0
    add	r2, r4, #0
    bl	ReplaceStringInTemplate2
.L_skip_22:
    ldr	r0, =CardListTextBox
    ldr	r1, =ScreenWork
    movs	r2, #144
    lsl	r2, r2, #1
    movs	r3, #0
    str	r3, [sp, #0]
    movs	r3, #5
    bl	InitTextBox
    ldr	r0, =0x000A0014
    movs	r1, #0
    add	r2, sp, #4
    bl	ShowTextBoxFitted
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_text_box_shown
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_skip_23
    .ltorg
.L_skip_16:
    movs	r0, #1
.L_skip_23:
    movs	r3, #193
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
