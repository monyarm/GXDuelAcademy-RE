.file "switchControl.S"
.thumb
SwitchControl:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r4, =Duelist
    movs	r5, #127
    add	r0, r6, #0
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r3, #128
    add	r0, r6, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r7, r0, #23
    ldr	r0, =DUELIST_SIZE
    mul	r0, r7
    add	r2, r2, r0
    add	r4, r2, r4
    ldr	r0, [r4, #48]
    lsl	r0, r0, #12
    lsr	r2, r0, #24
    and	r3, r2
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    mov	r9, r3
    add	r0, r2, #0
    and	r5, r0
    movs	r0, #1
    sub	r0, r0, r3
    bl	FindFreeMonsterZone
    mov	sl, r0
    cmp	r6, #255
    beq	.L_skip
    cmp	r5, #0
    bne	.L_skip
    movs	r0, #1
    neg	r0, r0
    cmp	sl, r0
    beq	.L_skip
    ldr	r0, =card_number_to_id
    ldrh	r2, [r4, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_MATAZA_THE_ZAPPER
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_2
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    add	r0, r7, #0
    add	r1, r6, #0
    bl	QueueShowSummonFromHand
.L_skip:
    movs	r0, #0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r7, #1
    mov	r3, r9
    sub	r3, r7, r3
    str	r3, [sp, #0]
    add	r1, r3, #0
    and	r1, r7
    lsl	r1, r1, #15
    movs	r0, #63
    mov	r2, sl
    and	r0, r2
    lsl	r0, r0, #4
    orr	r1, r0
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    add	r4, r0, #0
    lsl	r2, r4, #2
    add	r2, r2, r4
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r5, r0, #23
    ldr	r0, =DUELIST_SIZE
    mul	r0, r5
    add	r2, r2, r0
    add	r2, r2, r3
    mov	r8, r2
    mov	r0, r8
    add	r0, #51
    ldrb	r3, [r0, #0]
    lsl	r2, r3, #27
    lsr	r2, r2, #31
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #3
    orr	r1, r0
    lsl	r3, r3, #26
    lsr	r3, r3, #31
    add	r0, r7, #0
    and	r0, r3
    lsl	r0, r0, #2
    orr	r1, r0
    add	r0, r6, #0
    bl	ActionMoveCard
    add	r0, r4, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_4
    add	r0, r7, #0
    mov	r3, sl
    lsl	r0, r3
    b	.L_skip_3
    .ltorg
.L_skip_4:
    ldr	r0, =card_number_to_id
    mov	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r2, [r1, #0]
    ldr	r0, =CARD_ORD_4490
    cmp	r2, r0
    beq	.L_skip_5
    add	r0, #63
    cmp	r2, r0
    beq	.L_skip_6
    b	.L_skip_7
    .ltorg
.L_skip_5:
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #14
    bl	TestCardFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_7
    add	r0, r5, #0
    add	r1, r6, #0
    bl	QueueShowSummonFromHand
    movs	r0, #60
    mov	r3, r9
    cmp	r3, #0
    beq	.L_skip_8
    ldr	r0, =0x0000803C
.L_skip_8:
    add	r1, r6, #0
    movs	r2, #14
    bl	QueueActionParams
    movs	r1, #250
    lsl	r1, r1, #3
    ldr	r0, [sp, #0]
    bl	InflictDamage
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #14
    bl	TestCardFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_7
    add	r0, r5, #0
    add	r1, r6, #0
    bl	QueueShowSummonFromHand
    movs	r0, #60
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_9
    ldr	r0, =0x0000803C
.L_skip_9:
    add	r1, r6, #0
    movs	r2, #14
    bl	QueueActionParams
    ldr	r1, =0x00000BB8
    mov	r0, r9
    bl	InflictDamage
.L_skip_7:
    movs	r0, #1
    mov	r2, sl
    lsl	r0, r2
.L_skip_3:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
