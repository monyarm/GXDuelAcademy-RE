.file "runDuelOverlay.S"
.thumb
RunDuelOverlay:
    push	{r4, r5, r6, lr}
    movs	r4, #0
    bl	IsDuelTimed
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =Duelist
    ldr	r0, [r0, #4]
    cmp	r0, #0
    bne	.L_skip
    movs	r4, #1
.L_skip:
    ldr	r1, =DuelState
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    add	r5, r1, #0
    cmp	r0, #9
    bls	.L_skip_2
    bl	.L_F_08006DD2
.L_skip_2:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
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
.L_case:
    bl	UpdateDuelDisplay
    bl	.L_F_08006DD2
.L_case_2:
    ldrb	r1, [r5, #30]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_3
    cmp	r0, #1
    bgt	.L_skip_4
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
.L_skip_4:
    cmp	r0, #2
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_5:
    bl	UpdateDuelDisplay
    bl	FadeOutDuelDisplay
    cmp	r0, #0
    bne	.L_skip_8
    bl	.L_F_08006DD2
.L_skip_8:
    ldr	r3, =Duelist
    ldrh	r0, [r5, #30]
    lsl	r2, r0, #19
    lsr	r1, r2, #24
    movs	r4, #127
    add	r0, r4, #0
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
    lsr	r0, r0, #17
    ldr	r2, =ScreenWork
    ldr	r3, =SpecialWinScreen
    movs	r1, #0
    bl	OpenCardDetailScreen
    ldrh	r1, [r5, #30]
    lsl	r0, r1, #19
    lsr	r0, r0, #24
    and	r4, r0
    sub	r4, #100
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    cmp	r4, #26
    bhi	.L_skip_9
    ldr	r1, =CardDetailScreen
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_9:
    ldr	r1, =CardDetailScreen
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_10
    .ltorg
.L_skip_3:
    bl	RunCardDetailScreen
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_11
    bl	.L_F_08006DD2
.L_skip_11:
    bl	BgResetOffsets
    b	.L_skip_10
.L_skip_7:
    bl	ReloadDuelField
    cmp	r0, #0
    bne	.L_skip_10
    bl	.L_F_08006DD2
.L_skip_10:
    ldrb	r2, [r5, #30]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #30]
    bl	.L_F_08006DD2
.L_skip_6:
    bl	UpdateDuelDisplay
    bl	FadeInDuelDisplay
    cmp	r0, #0
    bne	.L_skip_12
    bl	.L_F_08006DD2
.L_skip_12:
    b	.L_skip_13
.L_case_3:
    ldrb	r0, [r5, #31]
    lsr	r2, r0, #6
    add	r1, r5, #0
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #2
    orr	r0, r2
    cmp	r0, #6
    bls	.L_skip_14
    bl	.L_F_08006DD2
.L_skip_14:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_2:
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
.L_case_11:
    bl	UpdateDuelDisplay
    bl	FadeOutDuelDisplay
    cmp	r0, #0
    bne	.L_skip_15
    bl	.L_F_08006DD2
.L_skip_15:
    bl	LoadDuelCardList
    ldr	r4, =DuelState
    ldrb	r6, [r4, #31]
    lsr	r0, r6, #6
    add	r5, r4, #0
    add	r5, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r4, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    bl	.L_F_08006DD0
    .ltorg
.L_case_12:
    bl	FadeInListInDuel
    cmp	r0, #0
    bne	.L_skip_16
    bl	.L_F_08006DD2
.L_skip_16:
    ldr	r4, =DuelState
    ldrb	r6, [r4, #31]
    lsr	r0, r6, #6
    add	r5, r4, #0
    add	r5, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r4, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    bl	.L_F_08006DD0
    .ltorg
.L_case_13:
    bl	RunListInDuel
    cmp	r0, #0
    bne	.L_skip_17
    cmp	r4, #0
    bne	.L_skip_17
    bl	.L_F_08006DD2
.L_skip_17:
    ldr	r4, =DuelState
    ldrb	r6, [r4, #31]
    lsr	r0, r6, #6
    add	r5, r4, #0
    add	r5, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r4, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    bl	.L_F_08006DD0
    .ltorg
.L_case_14:
    bl	CloseListInDuel
    cmp	r0, #0
    bne	.L_skip_18
    bl	.L_F_08006DD2
.L_skip_18:
    bl	BgResetOffsets
    ldr	r4, =DuelState
    ldrb	r6, [r4, #31]
    lsr	r0, r6, #6
    add	r5, r4, #0
    add	r5, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r4, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    bl	.L_F_08006DD0
    .ltorg
.L_case_15:
    bl	ReloadDuelField
    cmp	r0, #0
    bne	.L_skip_19
    bl	.L_F_08006DD2
.L_skip_19:
    ldr	r4, =DuelState
    ldrb	r6, [r4, #31]
    lsr	r0, r6, #6
    add	r5, r4, #0
    add	r5, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r4, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    bl	.L_F_08006DD0
    .ltorg
.L_case_16:
    bl	UpdateDuelDisplay
    bl	FadeInDuelDisplay
    cmp	r0, #0
    bne	.L_skip_20
    bl	.L_F_08006DD2
.L_skip_20:
    ldr	r6, =DuelState
    ldrb	r5, [r6, #31]
    movs	r0, #32
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #0]
    and	r0, r1
    strb	r0, [r6, #0]
    bl	.L_F_08006DD2
    .ltorg
.L_case_17:
    bl	LookAtField
    cmp	r0, #0
    bne	.L_skip_23
    cmp	r4, #0
    bne	.L_skip_23
    bl	.L_F_08006DD2
.L_skip_23:
    ldr	r4, =DuelState
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r4, #31]
    and	r0, r2
    strb	r0, [r4, #31]
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	InitCardListScreen
    movs	r0, #63
    ldrb	r1, [r4, #31]
    and	r0, r1
    strb	r0, [r4, #31]
    add	r4, #32
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    bl	.L_F_08006DD2
    .ltorg
.L_case_4:
    movs	r1, #133
    lsl	r1, r1, #3
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #4
    bls	.L_skip_24
    bl	.L_F_08006DD2
.L_skip_24:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_3:
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
.L_case_18:
    ldr	r2, =REG_BLDY
    ldr	r3, =DuelFieldState
    ldrh	r1, [r3, #6]
    add	r0, r1, #1
    strh	r0, [r3, #6]
    strh	r1, [r2, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #8
    bhi	.L_skip_25
    bl	.L_F_08006DD2
.L_skip_25:
    movs	r0, #0
    strh	r0, [r3, #6]
    movs	r2, #133
    lsl	r2, r2, #3
    add	r3, r5, r2
    b	.L_skip_26
    .ltorg
.L_case_19:
    bl	FadeInChainLines
    cmp	r0, #0
    bne	.L_skip_27
    bl	.L_F_08006DD2
.L_skip_27:
    ldr	r2, =DuelState
    movs	r0, #133
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_20:
    bl	WaitForChainLines
    cmp	r0, #0
    bne	.L_skip_29
    b	.L_F_08006DD2
.L_skip_29:
    ldr	r2, =DuelState
    movs	r1, #133
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    b	.L_skip_28
    .ltorg
.L_case_21:
    bl	FadeOutChainLines
    cmp	r0, #0
    bne	.L_skip_30
    b	.L_F_08006DD2
.L_skip_30:
    ldr	r2, =DuelState
    movs	r0, #133
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    b	.L_skip_28
    .ltorg
.L_case_22:
    ldr	r3, =REG_BLDY
    ldr	r4, =DuelFieldState
    ldrh	r2, [r4, #6]
    add	r1, r2, #1
    strh	r1, [r4, #6]
    movs	r0, #8
    sub	r0, r0, r2
    strh	r0, [r3, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #8
    bhi	.L_skip_31
    b	.L_F_08006DD2
.L_skip_31:
    movs	r0, #0
    strh	r0, [r4, #6]
    b	.L_skip_32
    .ltorg
.L_case_5:
    ldr	r1, =0x00000434
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #4
    bls	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_4:
    .word .L_case_23
    .word .L_case_24
    .word .L_case_25
    .word .L_case_26
    .word .L_case_27
.L_case_23:
    bl	UpdateDuelDisplay
    bl	FadeOutDuelDisplay
    cmp	r0, #0
    bne	.L_skip_35
    b	.L_F_08006DD2
.L_skip_35:
    ldr	r4, =DuelState
    ldr	r2, =DuelState_settings_card
    add	r0, r4, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #20
    add	r2, #4
    add	r1, r4, r2
    ldr	r1, [r1, #0]
    movs	r2, #1
    bl	OpenActivationSettings
    ldr	r0, =DuelState_settings_step
    add	r4, r4, r0
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    b	.L_skip_36
    .ltorg
.L_case_24:
    bl	FadeInActivationSettingsInDuel
    cmp	r0, #0
    bne	.L_skip_37
    b	.L_F_08006DD2
.L_skip_37:
    ldr	r2, =DuelState
    ldr	r1, =DuelState_settings_step
    add	r2, r2, r1
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_25:
    bl	RunActivationSettingsInDuel
    cmp	r0, #0
    bne	.L_skip_38
    cmp	r4, #0
    bne	.L_skip_38
    b	.L_F_08006DD2
.L_skip_38:
    ldr	r2, =DuelState
    ldr	r0, =DuelState_settings_step
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_26:
    movs	r0, #1
    bl	CloseActivationSettingsInDuel
    cmp	r0, #0
    bne	.L_skip_39
    b	.L_F_08006DD2
.L_skip_39:
    bl	BgResetOffsets
    ldr	r2, =DuelState
    ldr	r1, =DuelState_settings_step
    add	r2, r2, r1
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    b	.L_skip_28
    .ltorg
.L_case_27:
    bl	ReloadDuelField
    cmp	r0, #0
    bne	.L_skip_40
    b	.L_F_08006DD2
.L_skip_40:
    ldr	r2, =DuelState
    ldr	r0, =DuelState_settings_step
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r2, =0x00000436
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #4
    cmp	r0, #4
    bls	.L_skip_41
    b	.L_skip_34
.L_skip_41:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_5
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_5:
    .word .L_case_28
    .word .L_case_29
    .word .L_case_30
    .word .L_case_31
    .word .L_case_32
.L_case_28:
    bl	UpdateDuelDisplay
    bl	FadeOutDuelDisplay
    cmp	r0, #0
    bne	.L_skip_42
    b	.L_F_08006DD2
.L_skip_42:
    bl	OpenSettingsInDuel
    ldr	r2, =DuelState
    ldr	r0, =0x00000436
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsr	r1, r3, #4
    add	r1, #1
    lsl	r1, r1, #4
    movs	r0, #15
    b	.L_skip_28
    .ltorg
.L_case_29:
    bl	FadeInSettingsInDuel
    cmp	r0, #0
    bne	.L_skip_43
    b	.L_F_08006DD2
.L_skip_43:
    ldr	r2, =DuelState
    ldr	r1, =0x00000436
    add	r2, r2, r1
    ldrb	r3, [r2, #0]
    lsr	r1, r3, #4
    add	r1, #1
    lsl	r1, r1, #4
    movs	r0, #15
    b	.L_skip_28
    .ltorg
.L_case_30:
    bl	RunSettingsInDuel
    cmp	r0, #0
    bne	.L_skip_44
    cmp	r4, #0
    bne	.L_skip_44
    b	.L_F_08006DD2
.L_skip_44:
    ldr	r2, =DuelState
    ldr	r0, =0x00000436
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsr	r1, r3, #4
    add	r1, #1
    lsl	r1, r1, #4
    movs	r0, #15
    b	.L_skip_28
    .ltorg
.L_case_31:
    bl	CloseSettingsInDuel
    cmp	r0, #0
    bne	.L_skip_45
    b	.L_F_08006DD2
.L_skip_45:
    ldr	r2, =DuelState
    ldr	r1, =0x00000436
    add	r2, r2, r1
    ldrb	r3, [r2, #0]
    lsr	r1, r3, #4
    add	r1, #1
    lsl	r1, r1, #4
    movs	r0, #15
    b	.L_skip_28
    .ltorg
.L_case_32:
    bl	ReloadDuelField
    cmp	r0, #0
    bne	.L_skip_46
    b	.L_F_08006DD2
.L_skip_46:
    ldr	r2, =DuelState
    ldr	r0, =0x00000436
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsr	r1, r3, #4
    add	r1, #1
    lsl	r1, r1, #4
    movs	r0, #15
    b	.L_skip_28
    .ltorg
.L_case_7:
    ldr	r2, =0x00000437
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #4
    bls	.L_skip_47
    b	.L_case_8
.L_skip_47:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_6
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_6:
    .word .L_case_33
    .word .L_case_34
    .word .L_case_35
    .word .L_case_36
    .word .L_case_37
.L_case_33:
    bl	StartDuelSetup
    ldr	r2, =DuelState
    ldr	r0, =0x00000437
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    b	.L_skip_28
    .ltorg
.L_case_34:
    bl	ShowDuelSettingPrompt
    cmp	r0, #0
    bne	.L_skip_48
    b	.L_F_08006DD2
.L_skip_48:
    ldr	r2, =DuelState
    ldr	r1, =0x00000437
    add	r2, r2, r1
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_35:
    bl	F_0800C090
    cmp	r0, #0
    bne	.L_skip_49
    b	.L_F_08006DD2
.L_skip_49:
    ldr	r0, =DuelState
    ldr	r2, =0x00000437
    add	r3, r0, r2
    ldrb	r2, [r3, #0]
    movs	r0, #240
    and	r0, r2
    cmp	r0, #80
    bne	.L_skip_26
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #0]
.L_skip_26:
    ldrb	r2, [r3, #0]
    lsl	r1, r2, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    b	.L_F_08006DD2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_36:
    bl	F_0800DB10
    cmp	r0, #0
    bne	.L_skip_32
    b	.L_F_08006DD2
.L_skip_32:
    bl	UpdateDuelDisplay
.L_skip_13:
    ldr	r1, =DuelState
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_F_08006DD2
    .ltorg
.L_case_37:
    bl	FadeOutDuelSetup
    cmp	r0, #0
    bne	.L_skip_50
    b	.L_F_08006DD2
.L_skip_50:
    ldr	r1, =Duelist
    ldr	r0, =0x00005630
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_F_08006DD2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    movs	r1, #135
    lsl	r1, r1, #3
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    cmp	r0, #4
    bls	.L_skip_51
    b	.L_skip_34
.L_skip_51:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_7
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_7:
    .word .L_case_38
    .word .L_case_39
    .word .L_case_40
    .word .L_case_41
    .word .L_case_42
.L_case_38:
    bl	UpdateDuelDisplay
    bl	FadeOutDuelDisplay
    cmp	r0, #0
    bne	.L_skip_52
    b	.L_F_08006DD2
.L_skip_52:
    bl	OpenResultsInDuel
    b	.L_skip_53
.L_case_39:
    bl	FadeInResultsInDuel
    cmp	r0, #0
    bne	.L_skip_54
    b	.L_F_08006DD2
.L_skip_54:
    ldr	r2, =DuelState
    movs	r1, #135
    lsl	r1, r1, #3
    add	r2, r2, r1
    b	.L_skip_55
    .ltorg
.L_case_40:
    bl	RunResultsInDuel
    cmp	r0, #0
    bne	.L_skip_53
    cmp	r4, #0
    bne	.L_skip_56
    b	.L_F_08006DD2
.L_skip_56:
    b	.L_skip_53
.L_case_41:
    bl	CloseResultsInDuel
    cmp	r0, #0
    bne	.L_skip_57
    b	.L_F_08006DD2
.L_skip_57:
    ldr	r2, =DuelState
    movs	r1, #135
    lsl	r1, r1, #3
    add	r2, r2, r1
    b	.L_skip_55
    .ltorg
.L_case_42:
    bl	ReloadDuelField
    cmp	r0, #0
    bne	.L_skip_53
    b	.L_F_08006DD2
.L_skip_53:
    ldr	r2, =DuelState
    movs	r0, #135
    lsl	r0, r0, #3
    add	r2, r2, r0
.L_skip_55:
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #26
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #61
    neg	r0, r0
.L_skip_28:
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_F_08006DD2
    .ltorg
.L_case_9:
    movs	r2, #135
    lsl	r2, r2, #3
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #28
    cmp	r0, #4
    bls	.L_skip_58
    b	.L_F_08006DD2
.L_skip_58:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_8
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_8:
    .word .L_case_43
    .word .L_case_44
    .word .L_case_45
    .word .L_case_46
    .word .L_case_47
.L_case_43:
    bl	FadeOutDuelDisplay
    cmp	r0, #0
    bne	.L_skip_59
    b	.L_F_08006DD2
.L_skip_59:
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r5, #0
    str	r5, [r0, #0]
    ldr	r4, =REG_IME
    strh	r5, [r4, #0]
    ldr	r2, =REG_IE
    ldrh	r3, [r2, #0]
    ldr	r1, =0x0000FFFD
    add	r0, r1, #0
    and	r0, r3
    strh	r0, [r2, #0]
    movs	r3, #1
    strh	r3, [r4, #0]
    strh	r5, [r4, #0]
    ldrh	r0, [r2, #0]
    and	r1, r0
    strh	r1, [r2, #0]
    ldr	r0, =IrqHandlerTable
    str	r5, [r0, #4]
    strh	r3, [r4, #0]
    bl	BgResetOffsets
    bl	F_08029430
    b	.L_skip_60
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_44:
    bl	LoadLinkErrorStep
    cmp	r0, #0
    bne	.L_skip_61
    b	.L_F_08006DD2
.L_skip_61:
    ldr	r2, =DuelState
    movs	r1, #135
    lsl	r1, r1, #3
    add	r2, r2, r1
    b	.L_skip_62
    .ltorg
.L_case_45:
    bl	FadeInLinkError
    b	.L_skip_63
.L_case_46:
    bl	WaitOnLinkError
    cmp	r0, #0
    bne	.L_skip_64
    b	.L_F_08006DD2
.L_skip_64:
    ldr	r2, =DuelState
    movs	r1, #135
    lsl	r1, r1, #3
    add	r2, r2, r1
    b	.L_skip_62
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_47:
    bl	FadeOutLinkError
.L_skip_63:
    cmp	r0, #0
    bne	.L_skip_60
    b	.L_F_08006DD2
.L_skip_60:
    ldr	r2, =DuelState
    movs	r0, #135
    lsl	r0, r0, #3
    add	r2, r2, r0
.L_skip_62:
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFFC3F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_F_08006DD2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_10:
    add	r0, r5, #0
    ldrb	r1, [r0, #31]
    lsr	r2, r1, #6
    add	r0, #32
    movs	r1, #3
    ldrb	r0, [r0, #0]
    and	r1, r0
    lsl	r0, r1, #2
    orr	r0, r2
    cmp	r0, #4
    bls	.L_skip_65
    b	.L_skip_34
.L_skip_65:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_9
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_9:
    .word .L_case_48
    .word .L_case_49
    .word .L_case_50
    .word .L_case_51
    .word .L_case_52
.L_case_48:
    bl	UpdateDuelDisplay
    ldr	r3, =DuelState
    ldr	r0, =~DuelState_later_step_MASK
    ldrh	r2, [r3, #32]
    and	r0, r2
    strh	r0, [r3, #32]
    ldrb	r6, [r3, #31]
    lsr	r0, r6, #6
    add	r5, r3, #0
    add	r5, #32
    movs	r4, #3
    add	r1, r4, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r4
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r3, #31]
    lsr	r1, r1, #2
    and	r1, r4
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    b	.L_F_08006DD0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_49:
    .hword 0xF7FF
    .hword 0xFAD6, 0x4E15   @ @	<UNDEFINED> instruction: 0xfad64e15
    ldrh	r2, [r6, #32]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFC03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #32]
    lsl	r0, r0, #18
    lsr	r0, r0, #24
    cmp	r0, #29
    bhi	.L_skip_66
    b	.L_F_08006DD2
.L_skip_66:
    ldrb	r5, [r6, #31]
.L_skip_22:
    lsr	r0, r5, #6
    add	r4, r6, #0
    add	r4, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r5
    orr	r0, r2
    strb	r0, [r6, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r4, #0]
.L_skip_36:
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_F_08006DD2
    ldr	r7, [sp, #0]
    lsl	r1, r0, #8
    .ltorg
.L_case_50:
    .hword 0xF7FF
    .hword 0xFAA4, 0x2001   @ @	<UNDEFINED> instruction: 0xfaa42001
    bl	FadeOut
    cmp	r0, #0
    bne	.L_skip_67
    b	.L_F_08006DD2
.L_skip_67:
    ldr	r1, =DuelFieldState
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #0
    str	r1, [r0, #0]
    bl	SetUpPuzzleField
    ldr	r4, =DuelState
    ldrb	r6, [r4, #31]
    lsr	r0, r6, #6
    add	r5, r4, #0
    add	r5, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r4, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    b	.L_F_08006DD0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_51:
    bl	ShowAfterAFewTurns
    cmp	r0, #0
    beq	.L_F_08006DD2
    ldr	r4, =DuelState
    ldrb	r6, [r4, #31]
    lsr	r0, r6, #6
    add	r5, r4, #0
    add	r5, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r4, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    b	.L_F_08006DD0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_52:
    bl	ReloadDuelField
    cmp	r0, #0
    beq	.L_F_08006DD2
    ldr	r4, =DuelState
    ldrb	r6, [r4, #31]
    lsr	r0, r6, #6
    add	r5, r4, #0
    add	r5, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r4, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    b	.L_F_08006DD0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    bl	UpdateDuelDisplay
    bl	FadeInDuelDisplay
    cmp	r0, #0
    beq	.L_F_08006DD2
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
.L_F_08006DD0:
    strb	r0, [r5, #0]
.L_F_08006DD2:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
