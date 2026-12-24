.file "_F_08077078.S"
.thumb
F_08077078:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    str	r1, [sp, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    ldr	r0, =CARD_MYSTICAL_SPACE_TYPHOON
    cmp	r8, r0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    mov	r0, r8
    bl	CardIdToNumber
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #1
    bl	HasZoneForSpellTrap
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r4, #0
    ldr	r0, =Duelist
    mov	r9, r0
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
    bge	.L_skip_2
    mov	r7, r9
    movs	r0, #63
    mov	sl, r0
.L_loop:
    ldr	r1, =DUELIST_SIZE + Duelist_hand
    add	r0, r7, r1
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
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, r8
    bne	.L_skip_4
    add	r0, r6, #0
    ldr	r1, [sp, #0]
    movs	r2, #1
    add	r3, r5, #0
    bl	CanActivateAsCard
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #1
    add	r1, r5, #0
    movs	r2, #0
    bl	CanPayLifePoints
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =0x00008026
    bl	QueueAction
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
    mov	r0, sl
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0x00009408
    orr	r1, r0
    add	r0, r5, #0
    bl	ActionMoveCard
    movs	r0, #1
    bl	PayForChainEnergy
    ldr	r1, [r6, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #26
    mov	r0, sl
    and	r0, r1
    lsl	r0, r0, #25
    ldr	r1, =0x80200000
    orr	r5, r1
    orr	r0, r5
    ldrh	r2, [r6, #6]
    lsl	r1, r2, #16
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r4, #1
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    mov	r0, sl
    ldr	r3, =Duelist + DUELIST_SIZE + Duelist_deck_count
    ldrb	r3, [r3, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    movs	r4, #5
    ldr	r7, =Duelist
    ldr	r0, =card_number_to_id
    mov	r9, r0
.L_loop_2:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_field + 0xB
    add	r0, r7, r1
    add	r0, r4, r0
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_6
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, r8
    bne	.L_skip_6
    add	r0, r6, #0
    ldr	r1, [sp, #0]
    movs	r2, #1
    add	r3, r5, #0
    bl	CanActivateAsCard
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =0x00008026
    bl	QueueAction
    ldr	r0, =0x0000803A
    add	r1, r5, #0
    bl	QueueActionParam
    movs	r0, #7
    bl	F_080086EC
    ldr	r0, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r0, r0, r2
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
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    lsl	r0, r0, #25
    ldr	r1, =0x80400000
    orr	r1, r5
    orr	r0, r1
    ldrh	r3, [r6, #6]
    lsl	r1, r3, #16
.L_skip_5:
    ldrh	r6, [r6, #4]
    orr	r1, r6
    bl	TriggerCardEffectEventAtLocation
    movs	r0, #1
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    add	r4, #1
    cmp	r4, #9
    ble	.L_loop_2
    movs	r0, #0
.L_skip_7:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
