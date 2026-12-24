.file "runCardCommand.S"
.thumb
RunCardCommand:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r1, =DuelState
    ldrh	r2, [r1, #24]
    lsl	r0, r2, #23
    lsr	r0, r0, #28
    sub	r0, #2
    add	r5, r1, #0
    cmp	r0, #10
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
.L_case_3:
    ldrb	r1, [r5, #27]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    lsr	r1, r1, #2
    movs	r0, #1
    ldrb	r3, [r5, #28]
    and	r0, r3
    lsl	r0, r0, #6
    orr	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    cmp	r0, #15
    beq	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    ldr	r4, =card_stats
    ldr	r3, =Duelist
    ldr	r2, [r5, #28]
    lsl	r2, r2, #15
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_6
    movs	r0, #0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r2, =EffectContext + EffectContext_respond_to
    movs	r0, #0
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	SetSelectedMonster
    b	.L_return
.L_case_4:
    movs	r0, #1
.L_skip_7:
    movs	r1, #0
    bl	F_08077544
    b	.L_return
.L_case_10:
    ldrb	r0, [r5, #27]
    lsr	r1, r0, #2
    movs	r0, #1
    ldrb	r5, [r5, #28]
    and	r0, r5
    lsl	r0, r0, #6
    orr	r0, r1
    cmp	r0, #11
    beq	.L_skip_9
    cmp	r0, #15
    beq	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    movs	r0, #1
    movs	r1, #1
    bl	F_08077544
    b	.L_return
.L_skip_9:
    bl	RunDragonCannonFusion
    b	.L_return
.L_case:
    ldrb	r2, [r5, #27]
    lsr	r1, r2, #2
    movs	r0, #1
    ldrb	r3, [r5, #28]
    and	r0, r3
    lsl	r0, r0, #6
    orr	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    ldrh	r5, [r5, #24]
    lsl	r0, r5, #23
    lsr	r0, r0, #28
    bl	ChangeSelectedPosition
    b	.L_return
.L_case_2:
    ldrb	r0, [r5, #27]
    lsr	r1, r0, #2
    movs	r0, #1
    ldrb	r5, [r5, #28]
    and	r0, r5
    lsl	r0, r0, #6
    orr	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    b	.L_skip_2
.L_skip_12:
    bl	FlipSummonSelected
    b	.L_return
.L_case_6:
    ldr	r3, =BattleState
    ldr	r0, [r5, #28]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    lsl	r0, r0, #13
    ldr	r1, [r3, #0]
    ldr	r2, =0xFFE01FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    ldr	r2, =Duelist
    ldr	r1, =0x00005632
    add	r2, r2, r1
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFF807F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_2
    .ltorg
.L_case_7:
    .hword 0x4A07
    ldr	r3, =0x00005634
    add	r4, r2, r3
    ldr	r3, [r4, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r3
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_13
    .hword 0x0000
    movs	r2, #80
    lsl	r2, r0, #8
    .ltorg
.L_case_5:
    .hword 0x7EEA
    lsr	r1, r2, #2
    movs	r0, #1
    ldrb	r3, [r5, #28]
    and	r0, r3
    lsl	r0, r0, #6
    orr	r0, r1
    cmp	r0, #5
    beq	.L_skip_14
    cmp	r0, #5
    bgt	.L_skip_15
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    b	.L_skip_2
.L_skip_15:
    cmp	r0, #10
    beq	.L_skip_14
    cmp	r0, #15
    beq	.L_skip_18
    b	.L_skip_2
.L_skip_18:
    ldr	r3, =card_stats
    ldr	r0, =Duelist
    mov	r9, r0
    ldr	r0, [r5, #28]
    lsl	r4, r0, #15
    lsr	r1, r4, #24
    movs	r2, #127
    mov	r8, r2
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_19
    ldr	r3, =card_number_to_id
    add	r1, r2, #0
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_THUNDER_DRAGON
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_20
    b	.L_skip_2
.L_skip_20:
    add	r1, r2, #0
    movs	r0, #0
    movs	r2, #255
    bl	MoveCardToGraveyard
    ldr	r0, [r5, #28]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    movs	r1, #128
    lsl	r1, r1, #14
    b	.L_skip_21
    .ltorg
.L_skip_19:
    ldr	r2, =EffectContext + EffectContext_respond_to
    movs	r0, #1
.L_skip_8:
    movs	r1, #0
    bl	F_08077FA8
    b	.L_return
    .ltorg
.L_skip_14:
    ldr	r3, =Duelist
    mov	r9, r3
    ldr	r0, [r5, #28]
    lsl	r3, r0, #15
    lsr	r1, r3, #24
    movs	r0, #127
    mov	r8, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_22
    add	r1, r2, #0
    movs	r0, #58
    bl	QueueActionParam
.L_skip_22:
    ldr	r0, [r5, #28]
    lsl	r4, r0, #15
    lsr	r1, r4, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r9
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_23
    ldr	r3, =EffectContext
    ldr	r1, =EffectContext_respond_to
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    lsl	r0, r0, #25
    add	r1, r2, #0
    movs	r2, #192
    lsl	r2, r2, #16
    orr	r1, r2
    orr	r0, r1
    movs	r1, #242
    lsl	r1, r1, #3
    add	r2, r3, r1
    add	r1, #2
    add	r3, r3, r1
    ldrh	r3, [r3, #0]
    lsl	r1, r3, #16
    ldrh	r2, [r2, #0]
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r3, =EffectContext
    ldr	r2, =EffectContext_respond_to
    add	r0, r3, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    lsl	r0, r0, #25
    lsr	r1, r4, #24
    movs	r2, #128
    lsl	r2, r2, #15
    orr	r1, r2
    orr	r0, r1
    movs	r1, #242
    lsl	r1, r1, #3
    add	r2, r3, r1
    add	r1, #2
    add	r3, r3, r1
    ldrh	r3, [r3, #0]
    lsl	r1, r3, #16
    ldrh	r2, [r2, #0]
    orr	r1, r2
    bl	TriggerCardEffectEventAtLocation
.L_skip_24:
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #1
    bhi	.L_skip_25
    b	.L_skip_2
.L_skip_25:
    ldr	r3, =Duelist_skip_turn
    add	r1, r1, r3
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldr	r2, [r5, #28]
    lsl	r2, r2, #15
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_4372
    add	r6, r3, #0
    cmp	r1, r0
    beq	.L_skip_26
    cmp	r1, r0
    bgt	.L_skip_27
    ldr	r0, =CARD_RED_EYES_B_DRAGON
    cmp	r1, r0
    beq	.L_skip_26
    b	.L_skip_28
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_ZOA
    cmp	r1, r0
    beq	.L_skip_26
    b	.L_skip_28
.L_skip_26:
    movs	r3, #0
    mov	sl, r3
    ldr	r2, [r5, #28]
    lsl	r2, r2, #15
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r4, [r0, #0]
    ldr	r0, =CARD_ORD_4372
    cmp	r4, r0
    beq	.L_skip_29
    cmp	r4, r0
    bgt	.L_skip_30
    ldr	r0, =CARD_RED_EYES_B_DRAGON
    cmp	r4, r0
    beq	.L_skip_31
    b	.L_skip_32
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    ldr	r0, =CARD_ZOA
    cmp	r4, r0
    beq	.L_skip_33
    b	.L_skip_32
    .ltorg
.L_skip_29:
    ldr	r0, =0x00001117
    mov	sl, r0
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    ldr	r1, =0x0000128C
    mov	sl, r1
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    ldr	r2, =0x0000112E
    mov	sl, r2
.L_skip_32:
    mov	r3, sl
    cmp	r3, #0
    bne	.L_skip_34
    ldr	r0, =0x00005669
    add	r1, r6, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x00005668
    add	r2, r6, r3
    b	.L_skip_35
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    movs	r3, #0
    ldrh	r0, [r6, #28]
    lsl	r1, r0, #19
    lsr	r0, r1, #25
    cmp	r3, r0
    bge	.L_skip_36
    movs	r2, #127
    mov	ip, r2
    movs	r0, #128
    mov	r8, r0
    ldr	r2, =DUELIST_SIZE
    mov	r9, r2
    add	r7, r1, #0
.L_loop:
    ldr	r0, =Duelist + Duelist_deck
    add	r4, r3, r0
    ldrb	r2, [r4, #0]
    mov	r0, ip
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, sl
    bne	.L_skip_37
    b	.L_skip_38
.L_skip_37:
    add	r3, #1
    lsr	r0, r7, #25
    cmp	r3, r0
    blt	.L_loop
.L_skip_36:
    ldr	r2, =0x00005669
    add	r1, r6, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0x00005668
    add	r2, r6, r0
    b	.L_skip_35
    .ltorg
.L_skip_28:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_respond_to
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    lsl	r0, r0, #25
    ldr	r1, [r5, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r2, #192
    lsl	r2, r2, #15
    orr	r1, r2
.L_skip_21:
    orr	r0, r1
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_2
    .ltorg
.L_case_9:
    bl	UseFusionGate
    b	.L_return
.L_case_8:
    ldr	r4, =Duelist
    ldr	r2, =0x00005668
    add	r5, r4, r2
    ldr	r0, [r5, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_39
    cmp	r0, #1
    beq	.L_skip_40
    b	.L_return
    .ltorg
.L_skip_39:
    ldr	r0, =str_will_you_surrender
    bl	AskYesOrNoQuestion
    ldr	r2, [r5, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_40:
    ldr	r0, .L_pool_1
    ldr	r3, =0x00000816
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_41
    movs	r0, #0
    str	r0, [r4, #0]
    movs	r0, #40
    movs	r1, #1
    movs	r2, #0
    bl	QueueActionParams
.L_skip_41:
    ldr	r0, =0x00005669
    add	r1, r4, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, [r5, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r5, #0]
    b	.L_return
    .hword 0x0000
.L_pool_1:
    .word PromptState
    .ltorg
.L_skip_38:
    ldr	r3, [r5, #28]
    lsl	r3, r3, #15
    lsr	r1, r3, #24
    add	r2, r1, #0
    mov	r0, ip
    and	r0, r2
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    mov	r0, r8
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r2, r2, r0
    add	r2, r2, r6
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    movs	r0, #0
    bl	TributeCard
    ldrb	r1, [r4, #0]
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    ldr	r0, =0x00005669
    add	r1, r6, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x00005668
    add	r2, r6, r3
    b	.L_skip_35
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r2, =Duelist
.L_skip_13:
    ldr	r0, =0x00005669
    add	r1, r2, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0x00005668
    add	r2, r2, r0
.L_skip_35:
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r2, #0]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
