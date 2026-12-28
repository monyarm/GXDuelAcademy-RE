.file "effectCut5541.S"
.thumb
EffectCut5541:
@ used only by cut card 5541 (Reversal Quiz); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r9, r0
    movs	r0, #8
    mov	r1, r9
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip_3
    ldr	r2, =Duelist
    mov	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #31
    lsr	r1, r3, #31
    ldr	r0, =DUELIST_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    lsr	r0, r3, #31
    movs	r1, #10
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_3:
    ldr	r6, =Duelist
    mov	r1, r9
    ldrb	r1, [r1, #0]
    mov	r8, r1
    mov	r2, r8
    lsl	r3, r2, #31
    lsr	r0, r3, #31
    ldr	r4, =DUELIST_SIZE
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r6
    ldr	r5, =Duelist_deck
    add	r1, r1, r5
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r3, r3, #31
    add	r1, r3, #0
    mul	r1, r4
    add	r1, r1, r6
    add	r1, r1, r5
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
    movs	r5, #0
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    mov	r1, r8
    cmp	r0, #21
    beq	.L_skip_5
    cmp	r0, #22
    bne	.L_skip_6
    ldr	r2, =TargetSelect - Duelist + TargetSelect_answers
    add	r0, r6, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bne	.L_skip_7
    b	.L_skip_8
    .ltorg
.L_skip_5:
    ldr	r2, =TargetSelect - Duelist + TargetSelect_answers
    add	r0, r6, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #2
    bne	.L_skip_7
    b	.L_skip_8
    .ltorg
.L_skip_6:
    ldr	r2, =TargetSelect - Duelist + TargetSelect_answers
    add	r0, r6, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_7
.L_skip_8:
    movs	r5, #1
.L_skip_7:
    lsl	r1, r1, #31
    lsr	r0, r1, #31
    add	r1, r0, #0
    ldr	r4, =DUELIST_SIZE
    mul	r1, r4
    add	r1, r1, r6
    ldr	r2, =Duelist_deck
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    bl	QueueShowDeckTopCard
    cmp	r5, #0
    beq	.L_skip_2
    mov	r0, r9
    ldrb	r3, [r0, #0]
    lsl	r1, r3, #31
    lsr	r0, r1, #31
    mul	r0, r4
    add	r0, r0, r6
    ldr	r2, [r0, #0]
    lsr	r1, r1, #31
    movs	r7, #1
    sub	r1, r7, r1
    add	r0, r1, #0
    mul	r0, r4
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    sub	r6, r2, r0
    cmp	r6, #0
    ble	.L_skip_9
    add	r0, r7, #0
    and	r0, r3
    movs	r1, #42
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r1, =ACTION_PLAYER_1 | ACTION_DAMAGE
.L_skip_10:
    lsl	r0, r6, #16
    lsr	r5, r0, #16
    lsr	r4, r6, #16
    add	r0, r1, #0
    add	r1, r5, #0
    add	r2, r4, #0
    bl	QueueActionParams
    add	r0, r7, #0
    mov	r1, r9
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #41
    cmp	r0, #0
    bne	.L_skip_11
    ldr	r1, =ACTION_PLAYER_1 | ACTION_GAIN_LP
.L_skip_11:
    add	r0, r1, #0
    add	r1, r5, #0
    add	r2, r4, #0
    bl	QueueActionParams
.L_skip_9:
    cmp	r6, #0
    bge	.L_skip_2
    neg	r6, r6
    movs	r5, #1
    add	r0, r5, #0
    mov	r2, r9
    ldrb	r2, [r2, #0]
    and	r0, r2
    movs	r1, #41
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r1, =ACTION_PLAYER_1 | ACTION_GAIN_LP
.L_skip_12:
    lsl	r0, r6, #16
    lsr	r4, r0, #16
    lsr	r6, r6, #16
    add	r0, r1, #0
    add	r1, r4, #0
    add	r2, r6, #0
    bl	QueueActionParams
    add	r0, r5, #0
    mov	r1, r9
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #42
    cmp	r0, #0
    bne	.L_skip_13
    ldr	r1, =ACTION_PLAYER_1 | ACTION_DAMAGE
.L_skip_13:
    add	r0, r1, #0
    add	r1, r4, #0
    add	r2, r6, #0
    bl	QueueActionParams
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
