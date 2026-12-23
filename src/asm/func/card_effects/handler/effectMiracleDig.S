.file "effectMiracleDig.S"
.thumb
EffectMiracleDig:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r2, [r6, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r5, =EffectContext
    ldr	r0, =EffectContext_handler_step
    add	r4, r5, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #126
    beq	.L_skip_2
    cmp	r0, #126
    bgt	.L_skip_3
    cmp	r0, #125
    beq	.L_skip_4
    b	.L_skip
    .ltorg
.L_skip_3:
    cmp	r0, #127
    beq	.L_skip_5
    cmp	r0, #128
    bne	.L_skip
    add	r0, r6, #0
    bl	ConditionMiracleDig
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =EffectContext_unk_7C7
    add	r0, r5, r1
    movs	r1, #3
    strb	r1, [r0, #0]
    ldrb	r0, [r4, #0]
    sub	r0, #1
    strb	r0, [r4, #0]
.L_skip_5:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r1, =0x0000149E
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =str_select_removed_card_in_the_list_to_retur
    bl	AskQuestion
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_2:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r2, [r1, #0]
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    bl	MoveCardToGraveyard
    ldr	r2, =0x000007C7
    add	r1, r5, r2
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_6:
    movs	r0, #10
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
