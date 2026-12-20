.file "effectPainfulChoice.S"
.thumb
EffectPainfulChoice:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r2, r1, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    sub	r0, #124
    cmp	r0, #4
    bls	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case_5:
    add	r0, r5, #0
    add	r1, r2, #0
    bl	ConditionPainfulChoice
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_5_cards_in_the_deck
    bl	AskQuestion
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r0, #2
    movs	r1, #0
    bl	ClearZoneEffects
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #5
    add	r2, r4, #0
    movs	r3, #1
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #126
    b	.L_return
    .ltorg
.L_case_3:
    movs	r4, #0
    ldr	r3, =UnkRam_02020622
    ldr	r2, =DuelState
.L_loop:
    add	r1, r4, r3
    ldr	r0, [r2, #36]
    lsr	r0, r0, #11
    strb	r0, [r1, #0]
    add	r2, #4
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r2, =UnkRam_02020622
    movs	r1, #15
    movs	r3, #3
    bl	ApplyTargetSelectRequest
    movs	r0, #124
    b	.L_return
    .ltorg
.L_case:
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r7, =UnkRam_02020622
    ldr	r6, =UnkRam_020278A6
.L_loop_2:
    add	r0, r4, r7
    ldrb	r0, [r0, #0]
    ldrh	r1, [r6, #0]
    cmp	r0, r1
    bne	.L_skip_5
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #4
    bl	SendCardToGraveyard
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #1
    bl	SendCardToGraveyard
.L_skip_6:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_2
    bl	ProcessCardActions
    movs	r0, #100
    b	.L_return
.L_skip_4:
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, =0x00008024
.L_skip_7:
    add	r0, r1, #0
    bl	QueueAction
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
