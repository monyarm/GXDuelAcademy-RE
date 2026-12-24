.file "_F_08076CD0.S"
.thumb
F_08076CD0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	sl, r2
    ldr	r0, =CARD_THE_RELIABLE_GUARDIAN
    cmp	r7, r0
    bgt	.L_skip
    sub	r0, #1
    cmp	r7, r0
    bge	.L_skip_2
    sub	r0, #90
    cmp	r7, r0
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =CARD_LIMITER_REMOVAL
    cmp	r7, r0
    beq	.L_skip_2
    cmp	r7, r0
    bgt	.L_skip_4
    sub	r0, #220
    cmp	r7, r0
    beq	.L_skip_5
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_THE_BIG_MARCH_OF_ANIMALS
    cmp	r7, r0
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r3, =Duelist
    ldr	r1, =0x0000562C
    add	r0, r3, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r3, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #3
    bls	.L_skip_8
    b	.L_skip_7
.L_skip_8:
    ldr	r0, [r6, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #136
    lsl	r1, r1, #10
    cmp	r0, r1
    beq	.L_skip_9
    b	.L_skip_7
.L_skip_9:
    ldrb	r2, [r6, #6]
    add	r0, r2, #0
    cmp	r0, #255
    beq	.L_skip_5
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
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_5
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    movs	r0, #5
    bl	F_080086EC
    ldr	r0, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    add	r0, r5, #0
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #5
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    movs	r0, #1
    bl	FindEmptySpellTrapZone
    add	r1, r0, #0
    movs	r4, #63
    and	r1, r4
    lsl	r1, r1, #4
    ldr	r0, =0x00009408
    orr	r1, r0
    add	r0, r5, #0
    bl	ActionMoveCard
    movs	r0, #1
    bl	PayForChainEnergy
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    and	r4, r0
    lsl	r4, r4, #25
    ldr	r0, =0x80200000
    orr	r5, r0
    orr	r4, r5
    ldrh	r0, [r6, #6]
    lsl	r1, r0, #16
    ldrh	r6, [r6, #4]
    orr	r1, r6
    add	r0, r4, #0
    b	.L_skip_10
    .ltorg
.L_skip_5:
    add	r0, r7, #0
    bl	CardIdToNumber
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	HasZoneForSpellTrap
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =Duelist
    mov	r9, r1
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r9
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    movs	r4, #0
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    ldr	r2, =DUELIST_SIZE + Duelist_deck_count
    add	r2, r9
    movs	r0, #63
    ldrb	r3, [r2, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    bge	.L_skip_3
    mov	r8, r9
.L_loop_2:
    ldr	r0, =DUELIST_SIZE + Duelist_hand
    add	r0, r8
    add	r0, r4, r0
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    bne	.L_skip_11
    add	r0, r6, #0
    movs	r1, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	CanActivateAsCard
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #1
    add	r1, r5, #0
    movs	r2, #0
    bl	CanPayLifePoints
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_loop
.L_skip_11:
    add	r4, #1
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    ldr	r2, =Duelist + DUELIST_SIZE + Duelist_deck_count
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_3:
    movs	r4, #0
    ldr	r3, =Duelist
    mov	r9, r3
    movs	r0, #127
    mov	r8, r0
.L_loop_3:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_field + 0xB
    add	r0, r9
    add	r0, r4, r0
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    add	r1, r5, #0
    mov	r2, r8
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_14
    b	.L_skip_13
.L_skip_14:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    ldr	r3, =card_number_to_id
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    beq	.L_skip_15
    b	.L_skip_13
.L_skip_15:
    add	r0, r5, #0
    movs	r1, #33
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_16
    b	.L_skip_13
.L_skip_16:
    mov	r0, sl
    cmp	r0, #0
    beq	.L_skip_17
    add	r0, r6, #0
    add	r1, r5, #0
    bl	CanActivateInResponse
    b	.L_skip_18
    .ltorg
.L_skip_17:
    add	r0, r6, #0
    movs	r1, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	CanActivateAsCard
.L_skip_18:
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r0, r5, #0
    mov	r1, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r2, r8
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_19
    cmp	r2, #5
    beq	.L_skip_20
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_21
    b	.L_skip_13
.L_skip_20:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_21
    movs	r3, #0
.L_skip_21:
    cmp	r3, #0
    beq	.L_skip_13
    mov	r2, sl
    cmp	r2, #0
    beq	.L_skip_22
    ldr	r0, =0x00008026
    bl	QueueAction
.L_skip_22:
    add	r0, r5, #0
    mov	r3, r8
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_23
    cmp	r1, #5
    bne	.L_skip_24
    add	r1, r5, #0
    ldr	r0, =0x0000803A
    bl	QueueActionParam
    movs	r0, #7
    bl	F_080086EC
    ldr	r0, =SysState + SysState_duel_kind
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    add	r0, r5, #0
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #7
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    add	r1, r5, #0
    ldr	r0, =0x00008001
    bl	QueueActionParam
    movs	r0, #6
    bl	F_080086EC
    ldr	r1, =SysState + SysState_duel_kind
    ldrh	r1, [r1, #0]
    lsl	r4, r1, #22
    lsr	r4, r4, #26
    add	r0, r5, #0
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #6
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_skip_24:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    lsl	r0, r0, #25
    ldr	r1, =0x80400000
    orr	r5, r1
    orr	r0, r5
    ldrh	r2, [r6, #6]
    lsl	r1, r2, #16
    ldrh	r6, [r6, #4]
    orr	r1, r6
.L_skip_10:
    bl	TriggerCardEffectEventAtLocation
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    add	r4, #1
    cmp	r4, #9
    bgt	.L_skip_7
    b	.L_loop_3
.L_skip_7:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
