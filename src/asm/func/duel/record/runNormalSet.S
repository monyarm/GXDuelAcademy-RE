.file "runNormalSet.S"
.thumb
RunNormalSet:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #24
    ldr	r4, =MonsterRecord
    ldrb	r1, [r4, #3]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r9, r0
    ldr	r1, [r4, #4]
    lsr	r1, r1, #11
    movs	r0, #15
    ldrb	r2, [r4, #8]
    and	r0, r2
    lsl	r0, r0, #21
    orr	r0, r1
    lsl	r1, r0, #24
    lsr	r5, r1, #24
    lsl	r1, r0, #16
    lsr	r6, r1, #24
    lsr	r0, r0, #16
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r8, r0
    add	r7, r4, #0
    add	r7, #94
    ldrh	r3, [r7, #0]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    bl	CleanupCardActions
    cmp	r5, #255
    beq	.L_skip_7
    add	r0, r5, #0
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_7:
    cmp	r6, #255
    beq	.L_skip_8
    add	r0, r6, #0
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_8:
    mov	r0, r8
    cmp	r0, #255
    beq	.L_skip_9
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
.L_skip_9:
    bl	ProcessCardActions
    ldrb	r0, [r4, #2]
    mov	r2, r9
    lsl	r1, r2, #15
    ldrb	r3, [r4, #3]
    lsr	r2, r3, #1
    movs	r3, #63
    and	r2, r3
    lsl	r2, r2, #4
    orr	r1, r2
    ldrb	r3, [r4, #5]
    lsl	r2, r3, #30
    lsr	r2, r2, #31
    lsl	r2, r2, #3
    orr	r1, r2
    movs	r2, #4
    and	r2, r3
    orr	r1, r2
    bl	ActionMoveCard
    movs	r0, #59
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_10
    ldr	r0, =0x0000803B
.L_skip_10:
    ldrb	r1, [r4, #2]
    movs	r2, #8
    bl	QueueActionParams
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_080185D4
    b	.L_skip_11
.L_skip_5:
    ldrb	r2, [r4, #5]
    lsl	r0, r2, #30
    cmp	r0, #0
    blt	.L_skip_12
    ldrb	r2, [r4, #2]
    movs	r0, #0
    movs	r1, #9
    bl	TriggerCardEffectEvent
    ldr	r0, =0xFFFFE03F
    ldrh	r3, [r7, #0]
    and	r0, r3
    movs	r2, #160
    lsl	r2, r2, #2
    add	r1, r2, #0
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldrb	r1, [r4, #2]
    movs	r0, #85
    movs	r2, #1
    bl	QueueActionParams
    add	r1, r4, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	.L_skip_14
.L_skip_6:
    ldrb	r1, [r4, #2]
    ldrb	r3, [r7, #0]
    lsl	r2, r3, #26
    lsr	r2, r2, #28
    add	r0, r4, #0
    add	r0, #92
    ldrh	r3, [r0, #0]
    mov	r0, r9
    bl	FinishSummon
    cmp	r0, #0
    bne	.L_skip_15
    movs	r0, #0
    b	.L_skip_16
.L_skip_15:
    add	r1, r4, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
.L_skip_14:
    strb	r0, [r1, #0]
.L_skip_11:
    ldrh	r2, [r7, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
.L_skip_13:
    orr	r0, r1
    strh	r0, [r7, #0]
    movs	r0, #0
    b	.L_skip_16
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_skip_16:
    add	sp, #24
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
