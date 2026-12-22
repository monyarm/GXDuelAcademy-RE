.file "_F_0807081C.S"
.thumb
.balign 4
F_0807081C:
    push	{r4, r5, r6, lr}
    sub	sp, #64
    ldr	r1, .L_data_1
    ldr	r2, .L_data_2
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #5
    bls	.L_loc_2
    b	.L_loc_25
.L_loc_2:
    lsl	r0, r0, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_1:
    .word Duelist
.L_data_2:
    .word 0x00005668
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_3
    .word .L_loc_4
    .word .L_loc_6
    .word .L_loc_7
    .word .L_loc_9
    .word .L_loc_22
.L_loc_3:
    ldr	r0, .L_data_5
    bl	AskYesOrNoQuestion
    b	.L_loc_23
.L_data_5:
    .word str_will_you_special_summon_a_monster_to_the
.L_loc_4:
    ldr	r0, .L_data_6
    ldr	r1, .L_data_7
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_loc_5
    ldr	r2, .L_data_8
    add	r1, r5, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_loc_5:
    ldr	r0, .L_data_9
    bl	AskQuestion
    b	.L_loc_23
    .hword 0x0000
.L_data_6:
    .word PromptState
.L_data_7:
    .word PromptState_answer
.L_data_8:
    .word 0x00005669
.L_data_9:
    .word str_select_fusion_monster_in_the_list_to_spe
.L_loc_6:
    ldr	r2, .L_data_10
    movs	r0, #0
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    ldr	r3, .L_data_11
    ldr	r2, .L_data_12
    add	r1, r3, r2
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, .L_data_13
    add	r1, r3, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r2, .L_data_14
    ldr	r0, [r2, #4]
    ldr	r1, .L_data_15
    orr	r0, r1
    str	r0, [r2, #4]
    movs	r0, #15
    ldrb	r1, [r2, #8]
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r2, .L_data_16
    add	r3, r3, r2
    b	.L_loc_20
.L_data_10:
    .word CARD_XY_DRAGON_CANNON
.L_data_11:
    .word Duelist
.L_data_12:
    .word 0x0000566A
.L_data_13:
    .word 0x0000566C
.L_data_14:
    .word MonsterRecord
.L_data_15:
    .word DuelState_unk_24_11_MASK
.L_data_16:
    .word 0x00005668
.L_loc_7:
    ldr	r0, .L_data_17
    ldr	r2, [r0, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, .L_data_18
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    ldr	r2, .L_data_19
    add	r1, r5, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #28
    bl	F_0806E32C
    cmp	r0, #0
    ble	.L_loc_8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r2, .L_data_20
    add	r1, r5, r2
    strh	r0, [r1, #0]
    ldr	r4, .L_data_21
    ldrh	r0, [r1, #0]
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    ldr	r0, .L_data_22
    add	r3, r5, r0
    b	.L_loc_20
.L_data_17:
    .word DuelState
.L_data_18:
    .word DUELIST_SIZE
.L_data_19:
    .word 0x0000566A
.L_data_20:
    .word 0x0000566C
.L_data_21:
    .word str_select_5_s_7_to_remove_from_the_field
.L_data_22:
    .word 0x00005668
.L_loc_8:
    ldr	r1, .L_data_23
    add	r2, r5, r1
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_24
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    b	.L_loc_24
.L_data_23:
    .word 0x00005668
.L_data_24:
    .word 0xFFFE01FF
.L_loc_9:
    movs	r0, #254
    bl	F_08009094
    cmp	r0, #0
    bne	.L_loc_10
    b	.L_loc_26
.L_loc_10:
    ldr	r3, .L_data_25
    ldr	r2, .L_data_26
    add	r0, r3, r2
    ldrb	r6, [r0, #0]
    movs	r1, #127
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r6, #7
    ldr	r1, .L_data_27
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    ldr	r2, .L_data_28
    add	r1, r3, r2
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    beq	.L_loc_11
    b	.L_loc_21
.L_loc_11:
    ldr	r1, .L_data_29
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_loc_14
    cmp	r0, #1
    bgt	.L_loc_12
    cmp	r0, #0
    beq	.L_loc_13
    b	.L_loc_18
    .hword 0x0000
.L_data_25:
    .word Duelist
.L_data_26:
    .word 0x00005668
.L_data_27:
    .word DUELIST_SIZE
.L_data_28:
    .word 0x0000566C
.L_data_29:
    .word 0x0000566A
.L_loc_12:
    cmp	r0, #2
    beq	.L_loc_15
    b	.L_loc_18
.L_loc_13:
    ldr	r3, .L_data_30
    movs	r2, #255
    lsl	r2, r2, #8
    add	r0, r2, #0
    add	r1, r6, #0
    orr	r1, r0
    ldr	r0, .L_data_31
    orr	r1, r0
    lsl	r4, r1, #11
    ldr	r0, [r3, #4]
    ldr	r2, .L_data_32
    and	r0, r2
    orr	r0, r4
    str	r0, [r3, #4]
    lsr	r1, r1, #21
    movs	r0, #15
    and	r1, r0
    sub	r0, #31
    b	.L_loc_17
.L_data_30:
    .word MonsterRecord
.L_data_31:
    .word DuelState_unk_8_16_MASK
.L_data_32:
    .word DuelState_unk_24_0_MASK
.L_loc_14:
    ldr	r3, .L_data_33
    ldr	r4, [r3, #4]
    lsr	r1, r4, #11
    movs	r5, #15
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r0, r6, #8
    orr	r1, r0
    ldr	r0, .L_data_34
    b	.L_loc_16
.L_data_33:
    .word MonsterRecord
.L_data_34:
    .word DuelState_unk_8_16_MASK
.L_loc_15:
    ldr	r3, .L_data_35
    ldr	r4, [r3, #4]
    movs	r5, #15
    lsl	r1, r4, #5
    lsr	r1, r1, #16
    movs	r0, #255
    lsl	r0, r0, #8
    add	r2, r0, #0
    add	r0, r6, #0
    orr	r0, r2
    lsl	r0, r0, #16
.L_loc_16:
    orr	r1, r0
    lsl	r2, r1, #11
    ldr	r0, .L_data_36
    and	r0, r4
    orr	r0, r2
    str	r0, [r3, #4]
    lsr	r1, r1, #21
    and	r1, r5
    movs	r0, #16
    neg	r0, r0
.L_loc_17:
    ldrb	r2, [r3, #8]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #8]
.L_loc_18:
    add	r1, r6, #0
    movs	r0, #1
    bl	QueueActionParam
    ldr	r3, .L_data_35
    ldr	r4, [r3, #4]
    lsr	r0, r4, #11
    movs	r5, #15
    add	r1, r5, #0
    ldrb	r2, [r3, #8]
    and	r1, r2
    lsl	r1, r1, #21
    orr	r1, r0
    movs	r0, #255
    lsl	r0, r0, #24
    orr	r1, r0
    lsl	r2, r1, #11
    ldr	r0, .L_data_36
    and	r0, r4
    orr	r0, r2
    str	r0, [r3, #4]
    lsr	r1, r1, #21
    movs	r4, #15
    and	r1, r5
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r3, #8]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #8]
    ldr	r5, .L_data_37
    ldr	r0, .L_data_38
    add	r3, r5, r0
    ldrb	r2, [r3, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    and	r1, r4
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #2
    bhi	.L_loc_19
    ldr	r1, .L_data_39
    add	r3, r5, r1
    ldr	r2, [r3, #0]
    lsl	r0, r2, #15
    lsr	r0, r0, #24
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #9
    ldr	r1, .L_data_40
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    b	.L_loc_26
    .hword 0x0000
.L_data_35:
    .word MonsterRecord
.L_data_36:
    .word DuelState_unk_24_0_MASK
.L_data_37:
    .word Duelist
.L_data_38:
    .word 0x0000566A
.L_data_39:
    .word 0x00005668
.L_data_40:
    .word 0xFFFE01FF
.L_loc_19:
    ldr	r2, .L_data_41
    add	r3, r5, r2
.L_loc_20:
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, .L_data_42
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_loc_26
.L_data_41:
    .word 0x00005668
.L_data_42:
    .word 0xFFFE01FF
.L_loc_21:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loc_26
.L_loc_22:
    ldr	r5, .L_data_43
    ldr	r0, [r5, #4]
    lsr	r0, r0, #11
    movs	r6, #15
    add	r4, r6, #0
    ldrb	r1, [r5, #8]
    and	r4, r1
    lsl	r4, r4, #21
    orr	r4, r0
    ldr	r0, .L_data_44
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    lsl	r2, r4, #11
    ldr	r0, [r5, #4]
    ldr	r1, .L_data_45
    and	r0, r1
    orr	r0, r2
    str	r0, [r5, #4]
    lsr	r4, r4, #21
    and	r4, r6
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    orr	r0, r4
    strb	r0, [r5, #8]
.L_loc_23:
    ldr	r2, .L_data_46
    ldr	r0, .L_data_47
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, .L_data_48
    and	r0, r3
.L_loc_24:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_loc_26
    .hword 0x0000
.L_data_43:
    .word MonsterRecord
.L_data_44:
    .word DuelState
.L_data_45:
    .word DuelState_unk_24_0_MASK
.L_data_46:
    .word Duelist
.L_data_47:
    .word 0x00005668
.L_data_48:
    .word 0xFFFE01FF
.L_loc_25:
    ldr	r2, .L_data_49
    add	r1, r1, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_loc_26:
    add	sp, #64
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad
.L_data_49:
    .word 0x00005669
