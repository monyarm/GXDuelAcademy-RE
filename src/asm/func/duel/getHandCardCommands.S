.file "getHandCardCommands.S"
.thumb
GetHandCardCommands:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #32
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    movs	r5, #0
    ldr	r4, =Duelist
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r7, r0, #17
    movs	r2, #4
    add	r0, r3, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =EffectContext + EffectContext_respond_to
    movs	r0, #0
    add	r1, r6, #0
    bl	F_0803123C
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #8
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =EffectContext + EffectContext_respond_to + 0x18
    add	r1, r6, #0
    bl	CanActivateInResponse
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_2:
    movs	r0, #128
    b	.L_skip_5
    .ltorg
.L_skip_3:
    movs	r0, #0
    b	.L_skip_5
.L_skip_4:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_6
    cmp	r0, #4
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    ldr	r1, =card_stats
    lsl	r0, r7, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_8
    cmp	r0, #22
    bne	.L_skip_9
    movs	r0, #0
    add	r1, r7, #0
    bl	HasZoneForSpellTrap
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_7
.L_skip_10:
    movs	r0, #0
    add	r1, r6, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_11
    movs	r5, #128
.L_skip_11:
    movs	r0, #32
    orr	r5, r0
    ldr	r1, =card_number_to_id
    lsl	r0, r7, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SPIRIT_MESSAGE_I
    cmp	r1, r0
    bge	.L_skip_12
    b	.L_skip_7
.L_skip_12:
    add	r0, #3
    cmp	r1, r0
    ble	.L_skip_13
    ldr	r0, =CARD_THE_SECOND_SARCOPHAGUS
    cmp	r1, r0
    ble	.L_skip_14
    b	.L_skip_7
.L_skip_14:
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_13
    b	.L_skip_7
.L_skip_13:
    ldr	r0, =0x0000FFDF
    and	r5, r0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #0
    add	r1, r7, #0
    bl	HasZoneForSpellTrap
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_15
    b	.L_skip_7
.L_skip_15:
    movs	r5, #32
    b	.L_skip_7
.L_skip_9:
    ldr	r0, =Duelist_normal_summon_used
    add	r1, r4, r0
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_16
    movs	r0, #0
    add	r1, r6, #0
    bl	GetNormalSummonWays
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #6
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    movs	r5, #64
.L_skip_17:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    movs	r0, #32
    orr	r5, r0
.L_skip_16:
    ldr	r3, =card_number_to_id
    ldr	r4, =Duelist
    movs	r1, #127
    mov	ip, r1
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_ORD_6104
    cmp	r2, r0
    beq	.L_skip_18
    cmp	r2, r0
    bgt	.L_skip_19
    ldr	r0, =CARD_SWIFT_GAIA_THE_FIERCE_KNIGHT
    cmp	r2, r0
    beq	.L_skip_20
    b	.L_skip_21
    .ltorg
.L_skip_19:
    ldr	r0, =CARD_ORD_6179
    cmp	r2, r0
    beq	.L_skip_18
    b	.L_skip_21
    .ltorg
.L_skip_20:
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, ip
    and	r0, r1
    cmp	r0, #15
    bne	.L_skip_21
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, #1
    bne	.L_skip_21
    ldr	r0, =Duelist_normal_summon_used
    add	r1, r4, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_21
    movs	r0, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    ble	.L_skip_21
    movs	r0, #64
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =0x0000FFBF
    and	r5, r0
.L_skip_21:
    movs	r0, #0
    bl	CanPlayerNormalSummon
    cmp	r0, #0
    bne	.L_skip_22
    ldr	r0, =0x0000FFBF
    and	r5, r0
.L_skip_22:
    movs	r0, #0
    add	r1, r6, #0
    bl	CanSpecialSummonFromHand
    cmp	r0, #0
    beq	.L_skip_23
    movs	r1, #128
    lsl	r1, r1, #5
    add	r0, r1, #0
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_23:
    movs	r0, #0
    bl	CanPlayerSpecialSummon
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r0, =0x0000EFFF
    and	r5, r0
.L_skip_24:
    ldr	r1, =card_number_to_id
    lsl	r0, r7, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_THUNDER_DRAGON
    cmp	r1, r0
    beq	.L_skip_25
    cmp	r1, r0
    bgt	.L_skip_26
    ldr	r0, =CARD_ORD_4078
    cmp	r1, r0
    beq	.L_skip_27
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    ldr	r0, =CARD_THE_FIEND_MEGACYBER
    cmp	r1, r0
    beq	.L_skip_29
    b	.L_skip_28
    .ltorg
.L_skip_27:
    movs	r0, #0
    add	r1, r7, #0
    bl	HasZoneForSpellTrap
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_28
    movs	r0, #0
    add	r1, r6, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_28
    movs	r0, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    ble	.L_skip_28
    ldr	r1, =Duelist
    ldr	r2, =Duelist_normal_summon_used
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_28
    movs	r0, #128
    b	.L_skip_30
    .ltorg
.L_skip_25:
    movs	r0, #0
    add	r1, r6, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_28
    movs	r0, #128
    b	.L_skip_30
.L_skip_29:
    movs	r0, #0
    bl	CountMonsters
    add	r4, r0, #0
    add	r4, #1
    movs	r0, #1
    bl	CountMonsters
    cmp	r4, r0
    bge	.L_skip_28
    movs	r0, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    ble	.L_skip_28
    movs	r1, #128
    lsl	r1, r1, #5
    add	r0, r1, #0
.L_skip_30:
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_28:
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
    beq	.L_skip_7
    ldr	r0, =0x0000FFDF
    and	r5, r0
    movs	r0, #64
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #32
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_7:
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_31
    ldr	r0, =card_stats
    lsl	r1, r7, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_31
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #5
    bne	.L_skip_31
    movs	r0, #0
    add	r1, r7, #0
    bl	HasZoneForSpellTrap
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_31
    movs	r0, #0
    add	r1, r6, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_31
    movs	r0, #128
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
.L_skip_31:
    movs	r0, #1
    bl	F_08059434
    cmp	r0, #0
    beq	.L_skip_32
    ldr	r0, =0x0000FFDF
    and	r5, r0
    sub	r0, #32
    and	r5, r0
    ldr	r0, =0x0000EFFF
    and	r5, r0
.L_skip_32:
    movs	r0, #0
    add	r1, r6, #0
    movs	r2, #0
    bl	CanPayLifePoints
    cmp	r0, #0
    bne	.L_skip_33
    ldr	r0, =0x0000FF7F
    and	r5, r0
    add	r0, #96
    and	r5, r0
    sub	r0, #32
    and	r5, r0
    ldr	r0, =0x0000EFFF
    and	r5, r0
.L_skip_33:
    add	r0, r5, #0
.L_skip_5:
    add	sp, #32
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
