.file "_F_0808919C.S"
.thumb
.balign 4
F_0808919C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r4, .L_data_1
    add	sp, r4
    ldr	r1, .L_data_2
    movs	r6, #0
    movs	r5, #0
    ldr	r2, .L_data_3
    add	r0, r1, r2
    ldr	r2, .L_data_4
    mov	r9, r2
    ldr	r2, .L_data_5
    mov	r8, r2
    ldr	r2, .L_data_6
    mov	ip, r2
    ldrh	r2, [r0, #0]
    cmp	r6, r2
    bge	.L_loc_4
    add	r3, r0, #0
    add	r4, r1, #0
.L_loc_2:
    ldr	r2, [r4, #0]
    lsl	r0, r2, #11
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_loc_3
    mov	r1, sp
    add	r1, r1, r6
    add	r1, #4
    lsr	r0, r2, #11
    strb	r0, [r1, #0]
    add	r6, #1
.L_loc_3:
    add	r4, #4
    add	r5, #1
    ldrh	r0, [r3, #0]
    cmp	r5, r0
    blt	.L_loc_2
.L_loc_4:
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
    ldr	r1, .L_data_7
    mul	r1, r2
    add	r0, r0, r1
    add	r0, ip
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldrh	r3, [r0, #0]
    ldr	r0, .L_data_8
    cmp	r3, r0
    beq	.L_loc_8
    cmp	r3, r0
    ble	.L_loc_5
    ldr	r0, .L_data_9
    cmp	r3, r0
    beq	.L_loc_8
    cmp	r3, r0
    blt	.L_loc_6
    add	r0, #35
    cmp	r3, r0
    bgt	.L_loc_6
    sub	r0, #1
    cmp	r3, r0
    blt	.L_loc_6
    b	.L_loc_8
.L_data_1:
    .word 0xFFFFFCFC
.L_data_2:
    .word CardListData
.L_data_3:
    .word CardListHalf_unk_70BE_0
.L_data_4:
    .word EffectContext
.L_data_5:
    .word card_number_to_id
.L_data_6:
    .word Duelist
.L_data_7:
    .word DUELIST_SIZE
.L_data_8:
    .word CARD_FUSION_GATE
.L_data_9:
    .word CARD_POWER_BOND
.L_loc_5:
    ldr	r0, .L_data_10
    cmp	r3, r0
    beq	.L_loc_8
    add	r0, #30
    cmp	r3, r0
    beq	.L_loc_8
.L_loc_6:
    ldr	r0, .L_data_11
    add	r0, r9
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r5, r0, #24
    ldr	r1, .L_data_12
    ldr	r2, .L_data_13
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    cmp	r0, #0
    bge	.L_loc_7
    ldr	r2, .L_data_14
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_7
    sub	r2, #57
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r5, r0, #24
.L_loc_7:
    ldr	r4, .L_data_15
    ldr	r3, .L_data_16
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, .L_data_17
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, .L_data_18
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_loc_8
    ldr	r0, .L_data_19
    movs	r1, #171
    lsl	r1, r1, #1
    ldr	r2, .L_data_20
    movs	r3, #1
    bl	AgbAssert
.L_loc_8:
    ldr	r4, .L_data_15
    ldr	r3, .L_data_16
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, .L_data_17
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, .L_data_18
    cmp	r1, r0
    beq	.L_loc_13
    cmp	r1, r0
    bgt	.L_loc_11
    ldr	r0, .L_data_21
    cmp	r1, r0
    beq	.L_loc_12
    cmp	r1, r0
    bgt	.L_loc_9
    sub	r0, #30
    b	.L_loc_10
.L_data_10:
    .word CARD_POLYMERIZATION
.L_data_11:
    .word 0x0000078C
.L_data_12:
    .word UnkRam_02020630
.L_data_13:
    .word 0x00000351
.L_data_14:
    .word 0x000005DD
.L_data_15:
    .word card_number_to_id
.L_data_16:
    .word Duelist
.L_data_17:
    .word DUELIST_SIZE
.L_data_18:
    .word CARD_ELEMENTAL_BURST
.L_data_19:
    .word str_duel_visual_list_d_list_selcard_c
.L_data_20:
    .word str_duel_visual_list_d_list_selcard_c + 0x24
.L_data_21:
    .word CARD_ORD_4867
.L_loc_9:
    ldr	r0, .L_data_22
.L_loc_10:
    cmp	r1, r0
    beq	.L_loc_12
    b	.L_loc_15
.L_data_22:
    .word CARD_FUSION_GATE
.L_loc_11:
    ldr	r0, .L_data_23
    cmp	r1, r0
    beq	.L_loc_12
    cmp	r1, r0
    blt	.L_loc_15
    add	r0, #35
    cmp	r1, r0
    bgt	.L_loc_15
    sub	r0, #1
    cmp	r1, r0
    blt	.L_loc_15
    ldr	r0, .L_data_24
    ldr	r1, .L_data_25
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r1, sp, #4
    add	r2, r6, #0
    bl	ValidateTargetListStrictCond
    b	.L_loc_14
.L_data_23:
    .word CARD_POWER_BOND
.L_data_24:
    .word EffectContext
.L_data_25:
    .word PromptState_unk_808
.L_loc_12:
    ldr	r0, .L_data_26
    ldr	r2, .L_data_27
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    add	r1, sp, #4
    add	r2, r6, #0
    bl	ValidateTargetListStrict
    b	.L_loc_14
    .hword 0x0000
.L_data_26:
    .word EffectContext
.L_data_27:
    .word PromptState_unk_808
.L_loc_13:
    add	r0, sp, #4
    add	r1, r6, #0
    bl	F_080376F4
.L_loc_14:
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    b	.L_loc_16
.L_loc_15:
    ldr	r0, .L_data_28
    movs	r1, #182
    lsl	r1, r1, #1
    ldr	r2, .L_data_29
    movs	r3, #1
    bl	AgbAssert
.L_loc_16:
    cmp	r7, #0
    beq	.L_loc_17
    b	.L_loc_24
.L_loc_17:
    ldr	r4, .L_data_30
    ldr	r3, .L_data_31
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, .L_data_32
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r1, r0, #17
    lsr	r0, r1, #16
    add	r0, r0, r4
    ldrh	r4, [r0, #0]
    ldr	r0, .L_data_33
    mov	ip, r3
    cmp	r4, r0
    beq	.L_loc_22
    cmp	r4, r0
    bgt	.L_loc_20
    ldr	r0, .L_data_34
    cmp	r4, r0
    beq	.L_loc_21
    cmp	r4, r0
    bgt	.L_loc_18
    sub	r0, #30
    b	.L_loc_19
    .hword 0x0000
.L_data_28:
    .word str_duel_visual_list_d_list_selcard_c
.L_data_29:
    .word str_duel_visual_list_d_list_selcard_c + 0x24
.L_data_30:
    .word card_number_to_id
.L_data_31:
    .word Duelist
.L_data_32:
    .word DUELIST_SIZE
.L_data_33:
    .word CARD_ELEMENTAL_BURST
.L_data_34:
    .word CARD_ORD_4867
.L_loc_18:
    ldr	r0, .L_data_35
.L_loc_19:
    cmp	r4, r0
    beq	.L_loc_21
    b	.L_loc_23
.L_data_35:
    .word CARD_FUSION_GATE
.L_loc_20:
    ldr	r0, .L_data_36
    cmp	r4, r0
    beq	.L_loc_21
    cmp	r4, r0
    blt	.L_loc_23
    add	r0, #35
    cmp	r4, r0
    bgt	.L_loc_23
    sub	r0, #1
    cmp	r4, r0
    blt	.L_loc_23
.L_loc_21:
    ldr	r4, .L_data_37
    ldr	r0, .L_data_38
    ldr	r1, .L_data_39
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
    ldr	r2, .L_data_40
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
    b	.L_loc_23
.L_data_36:
    .word CARD_POWER_BOND
.L_data_37:
    .word str_incorrect_fusion_material_for_5_s_7_sele
.L_data_38:
    .word EffectContext
.L_data_39:
    .word PromptState_unk_808
.L_data_40:
    .word DUELIST_SIZE
.L_loc_22:
    ldr	r4, .L_data_41
    lsr	r0, r1, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, sp, #4
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    add	r5, sp, #516
    ldr	r0, .L_data_42
    add	r2, r4, r0
    add	r0, r5, #0
    add	r1, sp, #4
    bl	ReplaceStringInTemplate2
    ldr	r1, .L_data_43
    add	r2, r4, r1
    add	r0, sp, #4
    add	r1, r5, #0
    bl	ReplaceStringInTemplate2
    ldr	r0, .L_data_44
    add	r2, r4, r0
    add	r0, r5, #0
    add	r1, sp, #4
    bl	ReplaceStringInTemplate2
    ldr	r1, .L_data_45
    add	r4, r4, r1
    add	r0, sp, #4
    add	r1, r5, #0
    add	r2, r4, #0
    bl	ReplaceStringInTemplate2
.L_loc_23:
    ldr	r0, .L_data_46
    ldr	r1, .L_data_47
    movs	r2, #144
    lsl	r2, r2, #1
    movs	r3, #0
    str	r3, [sp, #0]
    movs	r3, #5
    bl	F_0800457C
    ldr	r0, .L_data_48
    movs	r1, #0
    add	r2, sp, #4
    bl	F_080046C4
    ldr	r1, .L_data_49
    ldr	r2, .L_data_50
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_loc_25
.L_data_41:
    .word str_you_did_not_correctly_pay_the_activation
.L_data_42:
    .word 0x0000115A
.L_data_43:
    .word CARD_GIGA_TECH_WOLF
.L_data_44:
    .word CARD_CYBER_STEIN
.L_data_45:
    .word CARD_MAGICIAN_OF_FAITH
.L_data_46:
    .word UnkRam_0203B4F0
.L_data_47:
    .word ScreenWork
.L_data_48:
    .word 0x000A0014
.L_data_49:
    .word CardListScreen
.L_data_50:
    .word CardListScreen_unk_18EE_0
.L_loc_24:
    movs	r0, #1
.L_loc_25:
    movs	r3, #193
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
