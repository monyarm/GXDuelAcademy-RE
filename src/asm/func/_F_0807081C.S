.file "_F_0807081C.S"
.thumb
F_0807081C:
    push	{r4, r5, r6, lr}
    sub	sp, #64
    ldr	r1, .L_pool
    ldr	r2, .L_pool_2
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, .L_pool_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word Duelist
.L_pool_2:
    .word 0x00005668
.L_pool_3:
    .word .L_jumptable
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r0, .L_pool_4
    bl	AskYesOrNoQuestion
    b	.L_skip_3
.L_pool_4:
    .word str_will_you_special_summon_a_monster_to_the
.L_case_2:
    ldr	r0, .L_pool_5
    ldr	r1, .L_pool_6
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
.ifdef REGION_JP
    bne	.L_jp
.else
    bne	.L_skip_4
.endif
    ldr	r2, .L_pool_7
    add	r1, r5, r2
.ifdef REGION_JP
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_jp:
    ldr	r0, .L_skip_4
    bl	AskQuestion
    b	.L_skip_3
.else
    b	.L_skip_5
.endif
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_5:
    .word PromptState
.L_pool_6:
    .word 0x00000816
.L_pool_7:
    .word 0x00005669
.L_skip_4:
.ifndef REGION_JP
    ldr	r0, .L_pool_8
    bl	AskQuestion
    b	.L_skip_3
.endif
.L_pool_8:
    .word str_select_fusion_monster_in_the_list_to_spe
.L_case_3:
    ldr	r2, .L_pool_9
    movs	r0, #0
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    ldr	r3, .L_pool_10
    ldr	r2, .L_pool_11
    add	r1, r3, r2
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, .L_pool_12
    add	r1, r3, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r2, .L_pool_13
    ldr	r0, [r2, #4]
    ldr	r1, .L_pool_14
    orr	r0, r1
    str	r0, [r2, #4]
    movs	r0, #15
    ldrb	r1, [r2, #8]
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r2, .L_pool_15
    add	r3, r3, r2
    b	.L_skip_6
.L_pool_9:
    .word 0x000015B1
.L_pool_10:
    .word Duelist
.L_pool_11:
    .word 0x0000566A
.L_pool_12:
    .word 0x0000566C
.L_pool_13:
    .word MonsterRecord
.L_pool_14:
    .word 0xFFFFF800
.L_pool_15:
    .word 0x00005668
.L_case_4:
    ldr	r0, .L_pool_16
    ldr	r2, [r0, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, .L_pool_17
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    ldr	r2, .L_pool_18
    add	r1, r5, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #28
    bl	GetDragonCannonMaterial
    cmp	r0, #0
    ble	.L_skip_7
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    ldr	r2, .L_pool_19
    add	r1, r5, r2
    strh	r0, [r1, #0]
    ldr	r4, .L_pool_20
    ldrh	r0, [r1, #0]
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    ldr	r0, .L_pool_21
    add	r3, r5, r0
    b	.L_skip_6
.L_pool_16:
    .word DuelState
.L_pool_17:
    .word 0x00002B08
.L_pool_18:
    .word 0x0000566A
.L_pool_19:
    .word 0x0000566C
.L_pool_20:
    .word str_select_5_s_7_to_remove_from_the_field
.L_pool_21:
    .word 0x00005668
.L_skip_7:
    ldr	r1, .L_pool_22
    add	r2, r5, r1
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_23
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    b	.L_skip_8
.L_pool_22:
    .word 0x00005668
.L_pool_23:
    .word 0xFFFE01FF
.L_case_5:
.ifdef REGION_JP
    movs	r0, #254
.else
    .hword 0x20FE
.endif
    bl	PickFieldLocation
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    ldr	r3, .L_pool_24
    ldr	r2, .L_pool_25
    add	r0, r3, r2
    ldrb	r6, [r0, #0]
    movs	r1, #127
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r6, #7
    ldr	r1, .L_pool_26
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    ldr	r2, .L_pool_27
    add	r1, r3, r2
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    beq	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    ldr	r1, .L_pool_28
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_13
    cmp	r0, #1
    bgt	.L_skip_14
    cmp	r0, #0
    beq	.L_skip_15
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_24:
    .word Duelist
.L_pool_25:
    .word 0x00005668
.L_pool_26:
    .word 0x00002B08
.L_pool_27:
    .word 0x0000566C
.L_pool_28:
    .word 0x0000566A
.L_skip_14:
    cmp	r0, #2
    beq	.L_skip_17
    b	.L_skip_16
.L_skip_15:
    ldr	r3, .L_pool_29
    movs	r2, #255
    lsl	r2, r2, #8
    add	r0, r2, #0
    add	r1, r6, #0
    orr	r1, r0
    ldr	r0, .L_pool_30
    orr	r1, r0
    lsl	r4, r1, #11
    ldr	r0, [r3, #4]
    ldr	r2, .L_pool_31
    and	r0, r2
    orr	r0, r4
    str	r0, [r3, #4]
    lsr	r1, r1, #21
    movs	r0, #15
    and	r1, r0
    sub	r0, #31
    b	.L_skip_18
.L_pool_29:
    .word MonsterRecord
.L_pool_30:
    .word 0xFFFF0000
.L_pool_31:
    .word 0x000007FF
.L_skip_13:
    ldr	r3, .L_pool_32
    ldr	r4, [r3, #4]
    lsr	r1, r4, #11
    movs	r5, #15
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r0, r6, #8
    orr	r1, r0
    ldr	r0, .L_pool_33
    b	.L_skip_19
.L_pool_32:
    .word MonsterRecord
.L_pool_33:
    .word 0xFFFF0000
.L_skip_17:
.ifdef REGION_JP
    ldr	r3, .L_pool_34
.else
    ldr	r3, [pc, #176]
.endif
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
.L_skip_19:
    orr	r1, r0
    lsl	r2, r1, #11
    ldr	r0, .L_pool_35
    and	r0, r4
    orr	r0, r2
    str	r0, [r3, #4]
    lsr	r1, r1, #21
    and	r1, r5
    movs	r0, #16
    neg	r0, r0
.L_skip_18:
    ldrb	r2, [r3, #8]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #8]
.L_skip_16:
    add	r1, r6, #0
    movs	r0, #1
    bl	QueueActionParam
    ldr	r3, .L_pool_34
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
    ldr	r0, .L_pool_35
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
    ldr	r5, .L_pool_36
    ldr	r0, .L_pool_37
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
    bhi	.L_skip_20
    ldr	r1, .L_pool_38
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
    ldr	r1, .L_pool_39
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_34:
    .word MonsterRecord
.L_pool_35:
    .word 0x000007FF
.L_pool_36:
    .word Duelist
.L_pool_37:
    .word 0x0000566A
.L_pool_38:
    .word 0x00005668
.L_pool_39:
    .word 0xFFFE01FF
.L_skip_20:
.ifdef REGION_JP
    ldr	r2, .L_jp_2
.else
    ldr	r2, [pc, #24]
.endif
    add	r3, r5, r2
.L_skip_6:
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, .L_pool_40
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_10
.L_jp_2:
.ifdef REGION_JP
    .word 0x00005668
.else
    ldrsb	r0, [r5, r1]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.endif
.L_pool_40:
    .word 0xFFFE01FF
.L_skip_12:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_10
.L_case_6:
    ldr	r5, .L_pool_41
    ldr	r0, [r5, #4]
    lsr	r0, r0, #11
    movs	r6, #15
    add	r4, r6, #0
    ldrb	r1, [r5, #8]
    and	r4, r1
    lsl	r4, r4, #21
    orr	r4, r0
    ldr	r0, .L_pool_42
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    lsl	r2, r4, #11
    ldr	r0, [r5, #4]
    ldr	r1, .L_pool_43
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
.L_skip_3:
    ldr	r2, .L_pool_44
    ldr	r0, .L_pool_45
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, .L_pool_46
    and	r0, r3
.L_skip_8:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_41:
    .word MonsterRecord
.L_pool_42:
    .word DuelState
.L_pool_43:
    .word 0x000007FF
.L_pool_44:
    .word Duelist
.L_pool_45:
    .word 0x00005668
.L_pool_46:
    .word 0xFFFE01FF
.L_skip_2:
.ifdef REGION_JP
    ldr	r2, .L_jp_3
.else
    ldr	r2, [pc, #20]
.endif
    add	r1, r1, r2
.L_skip_5:
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_10:
    add	sp, #64
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_jp_3:
.ifdef REGION_JP
    .word 0x00005669
.else
    ldrsb	r1, [r5, r1]
    .hword 0x0000   @ pad to 4-byte boundary
.endif
