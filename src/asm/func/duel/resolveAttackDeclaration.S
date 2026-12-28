.file "resolveAttackDeclaration.S"
.thumb
ResolveAttackDeclaration:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r5, r0, #0
    ldr	r7, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r0, r7, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #17
    lsr	r1, r0, #24
    cmp	r1, #10
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, #10
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r1, #20
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_5
.L_loop:
    add	r0, r5, #0
    add	r1, r3, #0
    bl	QueueHighlightCard
    b	.L_skip_8
.L_skip_4:
    ldr	r2, =CARD_GRAVEKEEPERS_SERVANT
    mov	r8, r2
    movs	r2, #1
    sub	r0, r2, r5
    lsl	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #135
    lsl	r0, r0, #1
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    mov	r0, r8
    movs	r1, #255
    movs	r3, #32
    bl	CountCardInZones
    add	r6, r0, #0
    cmp	r6, #0
    ble	.L_skip_9
    movs	r4, #0
    ldr	r3, =card_number_to_id
    mov	sl, r3
    mov	r9, r7
    mov	r7, r8
.L_loop_2:
    add	r0, r5, #0
    movs	r1, #5
    add	r2, r4, #0
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_10
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    beq	.L_loop
.L_skip_10:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
.L_skip_8:
    ldr	r4, =Duelist
    ldr	r0, =DUELIST_SIZE
    mul	r0, r5
    add	r0, r0, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, r6
    bge	.L_skip_11
    movs	r2, #98
    cmp	r5, #0
    beq	.L_skip_12
    ldr	r2, =0x00008062
.L_skip_12:
    ldr	r0, =BattleState
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
    ldr	r0, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r2, r4, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r4, r2
    b	.L_skip_13
    .ltorg
.L_loop_3:
    add	r0, r5, #0
    add	r1, r3, #0
    bl	QueueHighlightCard
    b	.L_skip_14
.L_skip_11:
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #1
    bl	MillCards
.L_skip_9:
    movs	r7, #153
    lsl	r7, r7, #5
    movs	r0, #135
    lsl	r0, r0, #1
    str	r0, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    add	r0, r7, #0
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    add	r6, r0, #0
    cmp	r6, #0
    ble	.L_skip_15
    movs	r4, #0
    lsl	r0, r6, #5
    mov	r8, r0
    ldr	r1, =card_number_to_id
    mov	sl, r1
    ldr	r2, =Duelist
    mov	r9, r2
.L_loop_4:
    add	r0, r5, #0
    movs	r1, #5
    add	r2, r4, #0
    bl	GetCardLocationAtSlot
    add	r3, r0, #0
    cmp	r3, #255
    beq	.L_skip_16
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    beq	.L_loop_3
.L_skip_16:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_4
.L_skip_14:
    ldr	r4, =Duelist
    ldr	r0, =DUELIST_SIZE
    add	r1, r5, #0
    mul	r1, r0
    add	r1, r1, r4
    mov	r3, r8
    sub	r0, r3, r6
    lsl	r0, r0, #2
    add	r0, r0, r6
    lsl	r2, r0, #2
    ldr	r0, [r1, #0]
    cmp	r0, r2
    bcs	.L_skip_17
    movs	r2, #98
    cmp	r5, #0
    beq	.L_skip_18
    ldr	r2, =0x00008062
.L_skip_18:
    ldr	r0, =BattleState
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
    ldr	r0, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r2, r4, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r4, r2
    b	.L_skip_13
    .ltorg
.L_skip_17:
    add	r0, r5, #0
    add	r1, r2, #0
    bl	PayLifePoints
.L_skip_15:
    ldr	r3, =card_number_to_id
    ldr	r0, =Duelist
    mov	r8, r0
    ldr	r7, =BattleState
    ldr	r0, [r7, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mov	r9, r2
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_TOON_SUMMONED_SKULL
    add	r6, r7, #0
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_20
    ldr	r0, =CARD_JIRAI_GUMO
    cmp	r1, r0
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    add	r0, #184
    cmp	r1, r0
    beq	.L_skip_23
    b	.L_skip_24
    .ltorg
.L_skip_19:
    movs	r0, #149
    lsl	r0, r0, #5
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    cmp	r1, r0
    bgt	.L_skip_27
    sub	r0, #17
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_26
.L_skip_28:
    b	.L_skip_24
.L_skip_27:
    ldr	r0, =CARD_BLUE_EYES_TOON_DRAGON
    cmp	r1, r0
    beq	.L_skip_20
    b	.L_skip_24
.L_skip_20:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #13
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_29
    b	.L_skip_5
.L_skip_29:
    ldr	r4, =Duelist
    ldr	r0, =DUELIST_SIZE
    mul	r0, r5
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    ldr	r0, =0x000001F3
    cmp	r1, r0
    bhi	.L_skip_30
    movs	r0, #98
    cmp	r5, #0
    beq	.L_skip_31
    ldr	r0, =0x00008062
.L_skip_31:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    ldr	r3, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r2, r4, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r4, r0
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    b	.L_skip_32
    .ltorg
.L_skip_30:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r0, #59
    movs	r2, #13
    bl	QueueActionParams
    movs	r1, #250
    lsl	r1, r1, #1
    b	.L_skip_33
.L_skip_23:
    lsr	r0, r4, #24
    movs	r1, #13
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_34
    b	.L_skip_5
.L_skip_34:
    mov	r0, r9
    mul	r0, r5
    add	r0, r8
    ldr	r1, [r0, #0]
    ldr	r0, =0x000003E7
    cmp	r1, r0
    bhi	.L_skip_35
    movs	r0, #98
    cmp	r5, #0
    beq	.L_skip_36
    ldr	r0, =0x00008062
.L_skip_36:
    ldr	r1, [r7, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    ldr	r2, =0x00005630
    add	r2, r8
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r1, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r1, r8
.L_skip_13:
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r3, [r1, #0]
    and	r0, r3
.L_skip_32:
    strh	r0, [r1, #0]
    movs	r0, #0
    b	.L_skip_37
    .ltorg
.L_skip_35:
    ldr	r1, [r7, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r0, #59
    movs	r2, #13
    bl	QueueActionParams
    movs	r1, #250
    lsl	r1, r1, #2
.L_skip_33:
    add	r0, r5, #0
    bl	PayLifePoints
    b	.L_skip_5
.L_skip_26:
    add	r4, r6, #0
    ldr	r0, [r4, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #13
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r3, [r4, #0]
    lsl	r3, r3, #11
    lsr	r1, r3, #24
    add	r3, r1, #0
    add	r0, r5, #0
    movs	r2, #3
    bl	CountOtherTributableMonsters
    cmp	r0, #0
    bne	.L_skip_38
    movs	r0, #98
    cmp	r5, #0
    beq	.L_skip_39
    ldr	r0, =0x00008062
.L_skip_39:
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	QueueActionParam
    ldr	r2, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, =~TargetSelect_phase_step_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r1, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r2, r1
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r3, [r2, #0]
    and	r0, r3
    b	.L_skip_40
    .ltorg
.L_skip_38:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r0, #59
    movs	r2, #13
    bl	QueueActionParams
    ldr	r3, [r6, #0]
.L_loop_5:
    lsl	r3, r3, #11
    lsr	r1, r3, #24
    add	r3, r1, #0
    add	r0, r5, #0
    movs	r2, #3
    bl	RequestTribute
    b	.L_skip_5
.L_skip_22:
    lsr	r0, r4, #24
    movs	r1, #13
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_24
    add	r0, r5, #0
    movs	r1, #21
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    ldr	r1, [r7, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r0, #59
    movs	r2, #13
    bl	QueueActionParams
    ldr	r2, =TargetSelect - Duelist + TargetSelect_phase_substep
    add	r2, r8
    ldr	r0, =~TargetSelect_phase_substep_MASK
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #160
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
.L_skip_40:
    strh	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_37
    .ltorg
.L_skip_2:
    ldr	r0, =BattleState
    ldr	r3, [r0, #0]
    b	.L_loop_5
    .ltorg
.L_skip_7:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_answers
    add	r0, r7, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r0, =DUELIST_SIZE
    mul	r0, r5
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    bl	HalveLifePoints
    add	r1, r0, #0
    add	r0, r5, #0
    bl	PayLifePoints
.L_skip_24:
    ldr	r0, =BattleState
    ldr	r1, [r0, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r0, #59
    movs	r2, #13
    bl	QueueActionParams
.L_skip_5:
    movs	r0, #1
.L_skip_37:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
    movs	r0, #1
    bx	lr
