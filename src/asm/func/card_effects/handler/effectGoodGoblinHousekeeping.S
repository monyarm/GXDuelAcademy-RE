.file "effectGoodGoblinHousekeeping.S"
.thumb
EffectGoodGoblinHousekeeping:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #256
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #126
    beq	.L_skip_3
    cmp	r0, #126
    bgt	.L_skip_4
    cmp	r0, #125
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r0, #127
    beq	.L_skip_7
    cmp	r0, #128
    beq	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    add	r0, r4, #0
    bl	ConditionCanDraw
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    movs	r0, #1
    mov	ip, r0
    movs	r5, #0
    ldr	r3, =Duelist
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r0, r0, r3
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    mov	r8, r1
    cmp	r5, r0
    bge	.L_skip_10
    ldr	r1, =card_number_to_id
    mov	r9, r1
    add	r6, r3, #0
    mov	r0, r8
    lsl	r3, r0, #31
    add	r4, r2, #0
    ldr	r1, =0x00002924
    add	r7, r6, r1
.L_loop:
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r7
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r5, r1
    add	r1, r1, r7
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    add	r2, r2, r6
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =CARD_GOOD_GOBLIN_HOUSEKEEPING
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_11
    movs	r2, #1
    add	ip, r2
.L_skip_11:
    add	r5, #1
    lsr	r0, r3, #31
    mul	r0, r4
    add	r0, r0, r6
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip_10:
    mov	r1, r8
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r1, ip
    bl	DrawCards
    movs	r0, #127
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r1, =str_select_6_d_7_cards_in_your_hand_to_retur
    mov	r0, sp
    movs	r2, #1
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #126
    b	.L_skip_12
    .ltorg
.L_skip_3:
    movs	r0, #5
    movs	r1, #0
    bl	ClearZoneEffects
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #1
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
    movs	r0, #125
    b	.L_skip_12
    .ltorg
.L_skip_6:
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldr	r5, =Duelist
    ldrh	r4, [r4, #0]
    lsl	r4, r4, #23
    lsr	r3, r4, #24
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    lsr	r4, r4, #24
    movs	r2, #128
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =DUELIST_SIZE
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r3, r5
    ldrh	r3, [r3, #36]
    lsl	r3, r3, #17
    lsr	r3, r3, #17
    movs	r2, #0
    bl	ReturnCardToDeck
    movs	r0, #10
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_12:
    add	sp, #256
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
