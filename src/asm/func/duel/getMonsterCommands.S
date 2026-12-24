.file "getMonsterCommands.S"
.thumb
GetMonsterCommands:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #32
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    movs	r5, #0
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r3
    ldrh	r0, [r2, #36]
    lsl	r1, r0, #17
    cmp	r6, #255
    bne	.L_skip
    movs	r0, #0
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r4, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r3, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_3
    cmp	r0, #2
    bgt	.L_skip_4
    cmp	r0, #1
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    cmp	r0, #3
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    cmp	r0, #4
    beq	.L_skip_3
    b	.L_skip_6
.L_skip_5:
    ldr	r0, =card_number_to_id
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_BLAST_JUGGLER
    cmp	r1, r0
    beq	.L_skip_9
    ldr	r0, =CARD_ORD_6101
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_11
    b	.L_skip_6
.L_skip_11:
    movs	r0, #0
    add	r1, r6, #0
    movs	r2, #2
    bl	CanActivateOnEvent
    b	.L_skip_12
.L_skip_10:
    ldr	r2, =EffectContext
    ldr	r0, =EffectContext_respond_to
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #2
    beq	.L_skip_13
    b	.L_skip_6
.L_skip_13:
    ldr	r1, =EffectContext_unk_7BC_0
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    movs	r1, #255
    lsl	r1, r1, #10
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_6
.L_skip_14:
    ldr	r4, =EffectContext_respond_to + 0x18
    add	r1, r2, r4
    add	r0, r3, #0
    movs	r2, #0
    add	r3, r6, #0
    bl	CanActivateAsCard
.L_skip_12:
    cmp	r0, #0
    bne	.L_skip_15
    b	.L_skip_6
.L_skip_15:
    movs	r5, #128
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =Duelist
    mov	r8, r0
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r8
    movs	r4, #2
    mov	r9, r4
    mov	r0, r9
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_16
    add	r0, r7, #0
    mov	r1, r9
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    add	r0, r6, #0
    bl	CanChangePosition
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_16
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    add	r4, r1, #0
    add	r4, #51
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_17
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_18
    movs	r0, #8
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r0, #4
.L_skip_19:
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
    b	.L_skip_16
.L_skip_17:
    movs	r0, #16
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
    ldr	r0, =CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET
    movs	r1, #14
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #33
    bl	CountCardInZones
    cmp	r0, #0
    beq	.L_skip_20
    ldr	r0, =0x0000FFEF
    and	r5, r0
.L_skip_20:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #26
    cmp	r0, #0
    blt	.L_skip_21
    movs	r0, #4
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_21:
    ldr	r0, =Duelist_cannot_draw
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #25
    lsr	r1, r1, #29
    mov	r0, r9
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r0, =0x0000FFEF
    and	r5, r0
.L_skip_16:
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_22
    b	.L_skip_6
.L_skip_22:
    movs	r0, #0
    add	r1, r6, #0
    bl	F_08079200
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_23
    movs	r0, #8
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_24
    ldr	r0, =EffectContext + EffectContext_respond_to + 0x18
    add	r1, r6, #0
    bl	CanActivateInResponse
    cmp	r0, #0
    beq	.L_skip_24
    movs	r0, #128
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_24:
    movs	r0, #4
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_25
    ldr	r2, =EffectContext + EffectContext_respond_to
    movs	r0, #0
    add	r1, r6, #0
    bl	F_0803123C
    cmp	r0, #0
    beq	.L_skip_25
    movs	r0, #128
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_25:
    movs	r0, #2
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_23
    movs	r0, #0
    add	r1, r6, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_26
    movs	r0, #128
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_26:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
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
    cmp	r1, r0
    beq	.L_skip_27
    cmp	r1, r0
    bgt	.L_skip_28
    ldr	r0, =CARD_RED_EYES_B_DRAGON
    cmp	r1, r0
    beq	.L_skip_27
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    ldr	r0, =CARD_ZOA
    cmp	r1, r0
    bne	.L_skip_23
.L_skip_27:
    movs	r0, #128
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_23:
    add	r0, r6, #0
    bl	CanFlipFaceDownAtLocation
    cmp	r0, #0
    bne	.L_skip_29
    b	.L_skip_6
.L_skip_29:
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_30
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_30
    b	.L_skip_6
.L_skip_30:
    add	r0, r6, #0
    movs	r1, #19
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_31
    b	.L_skip_6
.L_skip_31:
    ldr	r0, =0x0000135D
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #128
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    add	r0, r6, #0
    movs	r1, #10
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_32
    movs	r0, #2
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_32
    movs	r4, #128
    lsl	r4, r4, #1
    add	r0, r4, #0
    orr	r5, r0
    ldr	r0, =BattleState
    ldr	r0, [r0, #0]
    movs	r1, #255
    lsl	r1, r1, #13
    and	r0, r1
    cmp	r0, r1
    beq	.L_skip_32
    ldr	r0, =0x00001469
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    beq	.L_skip_32
    movs	r5, #0
.L_skip_32:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_INJECTION_FAIRY_LILY
    cmp	r1, r0
    beq	.L_skip_33
    ldr	r0, =CARD_WINGED_KURIBOH_LV10
    cmp	r1, r0
    bne	.L_skip_34
.L_skip_33:
    movs	r0, #8
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_35
    ldr	r0, =EffectContext + EffectContext_respond_to + 0x18
    add	r1, r6, #0
    bl	CanActivateInResponse
    cmp	r0, #0
    beq	.L_skip_35
    movs	r0, #128
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_35:
    movs	r0, #4
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_34
    ldr	r2, =EffectContext + EffectContext_respond_to
    movs	r0, #0
    add	r1, r6, #0
    bl	F_0803123C
    cmp	r0, #0
    beq	.L_skip_34
    movs	r0, #128
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_34:
    ldr	r2, =EffectContext
    ldr	r1, =EffectContext_unk_7BC_0
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    movs	r1, #255
    lsl	r1, r1, #10
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r4, =EffectContext_respond_to
    add	r0, r2, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #19
    bne	.L_skip_6
    ldr	r0, =0x0000FEFF
    and	r5, r0
.L_skip_6:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DARK_PALADIN
    cmp	r1, r0
    beq	.L_skip_36
    cmp	r1, r0
    bgt	.L_skip_37
    ldr	r0, =CARD_MARYOKUTAI
    cmp	r1, r0
    beq	.L_skip_36
    b	.L_skip_38
    .ltorg
.L_skip_37:
    ldr	r0, =CARD_A_TEAM_TRAP_DISPOSAL_UNIT
    cmp	r1, r0
    bne	.L_skip_38
.L_skip_36:
    movs	r0, #8
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_38
    ldr	r0, =EffectContext + EffectContext_respond_to + 0x18
    add	r1, r6, #0
    bl	CanActivateInResponse
    cmp	r0, #0
    beq	.L_skip_38
    movs	r0, #128
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_38:
    movs	r0, #2
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_39
    ldr	r0, =0x0000FFFB
    and	r5, r0
    sub	r0, #4
    and	r5, r0
    sub	r0, #8
    and	r5, r0
    sub	r0, #16
    and	r5, r0
    sub	r0, #224
    and	r5, r0
.L_skip_39:
    ldr	r1, =0x000014B2
    add	r0, r6, #0
    movs	r2, #1
    movs	r3, #8
    bl	CountLinkedCardsNamed
    cmp	r0, #0
    beq	.L_skip_40
    ldr	r0, =0x0000FFC3
    and	r5, r0
.L_skip_40:
    add	r0, r5, #0
.L_skip_2:
    add	sp, #32
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
