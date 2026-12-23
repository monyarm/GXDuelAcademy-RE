.file "effectBazooTheSoulEater.S"
.thumb
EffectBazooTheSoulEater:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #256
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #127
    beq	.L_skip_3
    cmp	r6, #127
    bgt	.L_skip_4
    cmp	r6, #126
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r6, #128
    beq	.L_skip_8
    b	.L_skip_7
.L_skip_8:
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    bl	F_08018850
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r6, r3
    lsr	r3, r6, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bgt	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    ldr	r1, =str_select_up_to_6_d_7_cards_in_the_list_to
    mov	r0, sp
    movs	r2, #3
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    and	r1, r6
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
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #3
    add	r2, r4, #0
    movs	r3, #3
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
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    bl	CleanupCardActions
    movs	r4, #0
    b	.L_skip_11
.L_loop:
    ldr	r1, =DuelState
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    movs	r1, #2
    movs	r2, #255
    bl	SendCardToGraveyard
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    movs	r3, #13
    bl	QueueLinkCardOrZone
    add	r4, #1
.L_skip_11:
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r4, r0
    blt	.L_loop
    bl	ProcessCardActions
    movs	r0, #125
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r4, #1
    add	r0, r4, #0
    ldrb	r1, [r7, #0]
    and	r0, r1
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r2, =0x0000803C
.L_skip_12:
    ldrh	r0, [r7, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	QueueActionParams
    add	r0, r4, #0
    ldrb	r1, [r7, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r2, =0x00008001
.L_skip_13:
    ldrh	r7, [r7, #0]
    lsl	r1, r7, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
.L_skip_2:
    movs	r0, #0
.L_skip_10:
    add	sp, #256
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
