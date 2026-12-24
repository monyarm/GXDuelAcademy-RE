.file "banishRocksToSummon.S"
.thumb
BanishRocksToSummon:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    ldr	r4, =Duelist
    ldr	r0, =0x0000566A
    add	r5, r4, r0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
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
    b	.L_skip_4
.L_skip_3:
    add	r0, r6, #0
    bl	CanSummonMegarockDragon
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =0xFFFFFE1F
    ldrh	r1, [r5, #0]
    and	r0, r1
    strh	r0, [r5, #0]
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip:
    cmp	r6, #0
    bne	.L_skip_7
    ldr	r0, =str_select_card_in_the_list_to_remove_from_t
    bl	AskQuestion
.L_skip_7:
    ldr	r2, =Duelist
    ldr	r0, =0x0000566A
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_5:
    cmp	r6, #0
    beq	.L_skip_8
.L_skip_6:
    ldr	r2, =0x00005669
    add	r1, r4, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r1, =0x000018B4
    movs	r0, #0
    movs	r2, #0
    bl	CountEffectCandidates
    add	r1, r0, #0
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r2, r4, #0
    movs	r3, #3
    bl	InitCardListScreen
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
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	CleanupCardActions
    movs	r5, #0
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    bge	.L_skip_9
    ldr	r4, =DuelState
    add	r7, r4, #0
.L_loop:
    ldr	r0, [r4, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldr	r2, [r7, #28]
    lsl	r2, r2, #15
    lsr	r2, r2, #24
    movs	r1, #2
    bl	SendCardToGraveyard
    add	r4, #4
    add	r5, #1
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    blt	.L_loop
.L_skip_9:
    bl	ProcessCardActions
    movs	r3, #61
    cmp	r6, #0
    beq	.L_skip_10
    ldr	r3, =0x0000803D
.L_skip_10:
    ldr	r0, =DuelState
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #21
    lsr	r2, r2, #22
    add	r0, r3, #0
    bl	QueueActionParams
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
