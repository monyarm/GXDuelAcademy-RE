.file "onAttackNegated.S"
.thumb
OnAttackNegated:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r5, r0, #0
    movs	r0, #0
    str	r0, [sp, #0]
    ldr	r4, =Duelist
    movs	r0, #127
    and	r0, r5
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r2, #128
    add	r0, r5, #0
    and	r0, r2
    asr	r0, r0, #7
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r3, r3, r0
    add	r3, r3, r4
    ldr	r0, [r3, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    mov	sl, r2
    ldr	r1, =card_number_to_id
    ldrh	r3, [r3, #36]
    lsl	r0, r3, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MATAZA_THE_ZAPPER
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    ldr	r0, =CARD_HAYABUSA_KNIGHT
    cmp	r1, r0
    beq	.L_skip
    add	r0, #203
    cmp	r1, r0
    beq	.L_skip
    lsl	r7, r5, #16
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_MASTER_MONK
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_MERMAID_KNIGHT
    cmp	r1, r0
    beq	.L_skip_5
    lsl	r7, r5, #16
    b	.L_skip_3
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_CYBER_TWIN_DRAGON
    lsl	r7, r5, #16
    cmp	r1, r0
    bne	.L_skip_3
.L_skip:
    add	r0, r5, #0
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    lsl	r7, r5, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #60
    mov	r1, sl
    cmp	r1, #0
    beq	.L_skip_6
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_6:
    lsr	r1, r7, #16
    movs	r2, #14
    bl	QueueActionParams
    movs	r2, #1
    str	r2, [sp, #0]
    b	.L_skip_3
    .ltorg
.L_skip_5:
    add	r0, r5, #0
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    lsl	r7, r5, #16
    cmp	r0, #0
    beq	.L_skip_3
    bl	IsUmiInEffect
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #60
    mov	r3, sl
    cmp	r3, #0
    beq	.L_skip_7
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_7:
    lsr	r1, r7, #16
    movs	r2, #14
    bl	QueueActionParams
    movs	r0, #1
    str	r0, [sp, #0]
.L_skip_3:
    ldr	r1, =CARD_ORD_5729
    add	r0, r5, #0
    movs	r2, #1
    movs	r3, #2
    bl	CountLinkedCardsNamed
    cmp	r0, #0
    beq	.L_skip_8
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mov	ip, r2
    mov	r3, ip
    mul	r3, r0
    add	r0, r3, #0
    add	r0, r1, r0
    ldr	r2, =Duelist
    add	r0, r0, r2
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    movs	r3, #0
    mov	r9, r3
    cmp	r0, #0
    beq	.L_skip_8
    str	r1, [sp, #4]
    mov	r8, r1
.L_loop:
    add	r0, r5, #0
    movs	r1, #128
    and	r0, r1
    asr	r0, r0, #7
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r8
    ldr	r1, =Duelist
    add	r1, #64
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    str	r0, [sp, #8]
    movs	r6, #0
    ldr	r2, =card_number_to_id
    add	r0, r4, #0
    movs	r3, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    movs	r3, #128
    and	r0, r3
    asr	r0, r0, #7
    mov	r3, ip
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldr	r1, =CARD_ORD_5729
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_9
    movs	r0, #2
    ldr	r1, [sp, #8]
    asr	r0, r1
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    add	r0, r4, #0
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    neg	r1, r0
    orr	r1, r0
    lsr	r6, r1, #31
.L_skip_10:
    add	r0, r4, #0
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    movs	r6, #0
.L_skip_9:
    cmp	r6, #0
    beq	.L_skip_11
    movs	r2, #1
    str	r2, [sp, #0]
    movs	r0, #60
    mov	r3, sl
    cmp	r3, #0
    beq	.L_skip_12
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_12:
    add	r1, r4, #0
    movs	r2, #14
    bl	QueueActionParams
.L_skip_11:
    movs	r0, #2
    add	r8, r0
    movs	r1, #1
    add	r9, r1
    add	r0, r5, #0
    movs	r2, #128
    and	r0, r2
    asr	r0, r0, #7
    ldr	r3, =DUELIST_SIZE
    mov	ip, r3
    mov	r1, ip
    mul	r1, r0
    add	r0, r1, #0
    ldr	r2, [sp, #4]
    add	r0, r2, r0
    ldr	r3, =Duelist
    add	r0, r0, r3
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r9, r0
    blt	.L_loop
.L_skip_8:
    ldr	r0, [sp, #0]
    cmp	r0, #0
    bne	.L_skip_13
    movs	r0, #98
    mov	r1, sl
    cmp	r1, #0
    beq	.L_skip_14
    ldr	r0, =0x00008062
.L_skip_14:
    lsr	r1, r7, #16
    bl	QueueActionParam
    b	.L_skip_15
    .ltorg
.L_skip_13:
    movs	r0, #60
    mov	r2, sl
    cmp	r2, #0
    beq	.L_skip_16
    ldr	r0, =ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG
.L_skip_16:
    lsr	r1, r7, #16
    movs	r2, #13
    bl	QueueActionParams
.L_skip_15:
    movs	r0, #59
    mov	r3, sl
    cmp	r3, #0
    beq	.L_skip_17
    ldr	r0, =ACTION_PLAYER_1 | ACTION_SET_CARD_FLAG
.L_skip_17:
    lsr	r1, r7, #16
    movs	r2, #8
    bl	QueueActionParams
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
