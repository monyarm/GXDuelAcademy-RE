.file "_F_08077FA8.S"
.thumb
F_08077FA8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r2, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r6, r0, r1
    ldr	r4, [r6, #0]
    lsl	r3, r4, #15
    lsr	r2, r3, #24
    add	r7, r0, #0
    cmp	r2, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r2, #1
    bgt	.L_skip_3
    cmp	r2, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r2, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_5
.L_skip_4:
    ldr	r4, =DuelState
    ldrb	r2, [r4, #27]
    lsl	r0, r2, #30
    lsr	r0, r0, #31
    bl	FindEmptySpellTrapZone
    ldr	r3, =0x0000566C
    add	r3, r3, r7
    mov	sl, r3
    strh	r0, [r3, #0]
    ldr	r0, =card_stats
    mov	r9, r0
    ldr	r0, [r4, #28]
    lsl	r3, r0, #15
    lsr	r1, r3, #24
    movs	r2, #127
    mov	ip, r2
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, =DUELIST_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_8
    add	r1, r2, #0
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r9
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #2
    bne	.L_skip_8
    bl	CleanupCardActions
    ldr	r3, =0x0000561A
    add	r1, r7, r3
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_9
    movs	r1, #65
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_9:
    bl	ProcessCardActions
    movs	r0, #10
    mov	r1, sl
    strh	r0, [r1, #0]
    ldr	r0, [r4, #28]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    ldrb	r4, [r4, #27]
    lsl	r1, r4, #30
    movs	r2, #1
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    mov	r3, r8
    and	r2, r3
    lsl	r2, r2, #3
    movs	r3, #160
    lsl	r3, r3, #6
    orr	r2, r3
    orr	r1, r2
    bl	ActionMoveCard
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r1, =DuelState
    ldr	r0, [r1, #28]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    ldrb	r1, [r1, #27]
    lsl	r1, r1, #30
    movs	r4, #1
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    ldr	r3, =Duelist
    ldr	r2, =0x0000566C
    add	r3, r3, r2
    movs	r2, #63
    ldrh	r3, [r3, #0]
    and	r2, r3
    lsl	r2, r2, #4
    movs	r3, #160
    lsl	r3, r3, #5
    orr	r2, r3
    orr	r1, r2
    mov	r3, r8
    and	r4, r3
    lsl	r4, r4, #3
    orr	r1, r4
    bl	ActionMoveCard
.L_skip_10:
    ldr	r0, =DuelState
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    bl	PayForChainEnergy
    ldr	r2, =Duelist
    ldr	r0, =0x00005668
    add	r2, r2, r0
    b	.L_skip_11
    .ltorg
.L_skip_2:
    lsr	r0, r3, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #9
    ldr	r1, =0xFFFE01FF
    and	r1, r4
    orr	r1, r0
    str	r1, [r6, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    ldrb	r6, [r6, #27]
    lsl	r0, r6, #30
    lsr	r0, r0, #31
    add	r1, r3, #0
    bl	QueueHighlightCard
    b	.L_skip_12
.L_skip_7:
    mov	r1, r8
    cmp	r1, #0
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    ldr	r6, =DuelState
    ldr	r2, [r6, #28]
    lsl	r2, r2, #15
    lsr	r1, r2, #24
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r2, r1, #0
    movs	r1, #127
    and	r1, r2
    movs	r2, #29
    bl	TestCardFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
    movs	r4, #0
    ldr	r2, =card_number_to_id
    mov	r9, r2
    mov	r8, r7
    ldr	r7, =0x00001379
.L_loop_2:
    ldrb	r3, [r6, #27]
    lsl	r0, r3, #30
    lsr	r0, r0, #31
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
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, r7
    beq	.L_loop
.L_skip_16:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
.L_skip_12:
    ldr	r0, =DuelState
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #3
    bl	InflictDamage
.L_skip_15:
    mov	r0, sl
    cmp	r0, #0
    bne	.L_skip_17
    cmp	r5, #0
    bne	.L_skip_17
    ldr	r1, =DuelState
    ldrb	r3, [r1, #27]
    lsl	r0, r3, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #31
    ldr	r1, [r1, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r2, #128
    lsl	r2, r2, #14
    orr	r1, r2
    orr	r0, r1
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_18
    .ltorg
.L_skip_17:
    ldr	r2, =DuelState
    ldrb	r1, [r2, #27]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #31
    ldr	r1, [r5, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #26
    lsl	r1, r1, #25
    orr	r0, r1
    ldr	r1, [r2, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r2, #128
    lsl	r2, r2, #14
    orr	r1, r2
    orr	r0, r1
    ldrh	r2, [r5, #6]
    lsl	r1, r2, #16
    ldrh	r5, [r5, #4]
    orr	r1, r5
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_18
    .ltorg
.L_skip_14:
    ldr	r0, =DuelState
    ldr	r0, [r0, #28]
    lsl	r0, r0, #15
    lsr	r5, r0, #24
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r4, r0, #17
    add	r0, r4, #0
    bl	FindCardEffect
    ldr	r2, =card_effect_table
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r2, #8
    add	r1, r1, r2
    ldr	r3, [r1, #0]
    ldr	r2, =SaveData
    movs	r0, #32
    ldrb	r1, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    beq	.L_skip_19
    sub	r0, r4, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r0, r2, #0
    add	r0, #8
    add	r1, r1, r0
    ldr	r3, [r1, #0]
.L_skip_19:
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DESTINY_BOARD
    cmp	r1, r0
    beq	.L_skip_20
    cmp	r1, r0
    bgt	.L_skip_21
    ldr	r0, =CARD_SEVEN_TOOLS_OF_THE_BANDIT
    cmp	r1, r0
    bgt	.L_skip_22
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_23
    sub	r0, #7
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #2
    b	.L_skip_25
    .ltorg
.L_skip_22:
    ldr	r0, =0x0000131C
    b	.L_skip_26
    .ltorg
.L_skip_21:
    ldr	r0, =CARD_ORD_5441
    cmp	r1, r0
    beq	.L_skip_23
    cmp	r1, r0
    bgt	.L_skip_27
    sub	r0, #178
    cmp	r1, r0
    bgt	.L_skip_24
    sub	r0, #1
.L_skip_25:
    cmp	r1, r0
    blt	.L_skip_24
    b	.L_skip_23
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_ANTI_SPELL
    cmp	r1, r0
    beq	.L_skip_23
    cmp	r1, r0
    bgt	.L_skip_28
    sub	r0, #10
.L_skip_26:
    cmp	r1, r0
    beq	.L_skip_23
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    ldr	r0, =CARD_TRAP_JAMMER
    cmp	r1, r0
    bne	.L_skip_24
.L_skip_23:
    movs	r3, #1
    neg	r3, r3
    b	.L_skip_24
    .ltorg
.L_skip_20:
    movs	r0, #32
    orr	r3, r0
.L_skip_24:
    lsl	r4, r5, #16
    lsr	r6, r4, #16
    lsl	r2, r3, #16
    lsr	r2, r2, #16
    lsr	r3, r3, #16
    movs	r0, #91
    add	r1, r6, #0
    bl	QueueActionParams3
    ldr	r7, =card_stats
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
    lsl	r2, r0, #17
    lsr	r0, r2, #15
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_29
    lsr	r0, r2, #15
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #5
    beq	.L_skip_29
    movs	r0, #59
    add	r1, r6, #0
    movs	r2, #30
    bl	QueueActionParams
.L_skip_29:
    ldr	r0, =DuelState
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsr	r2, r4, #16
    movs	r1, #10
    bl	TriggerCardEffectEvent
.L_skip_18:
    ldr	r2, =Duelist
    ldr	r1, =0x00005668
    add	r2, r2, r1
.L_skip_11:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_5:
    add	r2, r7, #0
    ldr	r3, =0x0000562E
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #1
    bls	.L_skip_30
    ldr	r0, =DuelState
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldr	r0, =0x00002AA6
    add	r1, r1, r0
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_30:
    ldr	r3, =0x00005669
    add	r1, r7, r3
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
