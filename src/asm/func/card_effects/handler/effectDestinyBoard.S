.file "effectDestinyBoard.S"
.thumb
EffectDestinyBoard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #30
    ldrb	r2, [r6, #1]
    and	r0, r2
    cmp	r0, #12
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldrh	r3, [r6, #0]
    lsl	r4, r3, #23
    lsr	r2, r4, #24
    ldr	r0, =Duelist
    mov	sl, r0
    add	r0, r2, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r5, #128
    lsr	r2, r2, #7
    ldr	r3, =DUELIST_SIZE
    mov	r9, r3
    mov	r0, r9
    mul	r0, r2
    add	r1, r1, r0
    add	r1, sl
    add	r1, #58
    mov	r8, r1
    ldrb	r0, [r1, #0]
    ldr	r1, =0x00001497
    add	r7, r0, r1
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r2, [r0, #0]
    cmp	r2, #127
    beq	.L_skip_5
    cmp	r2, #127
    bgt	.L_skip_6
    cmp	r2, #126
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    cmp	r2, #128
    beq	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    ldrb	r3, [r6, #0]
    lsl	r4, r3, #31
    lsr	r4, r4, #31
    mov	r8, r7
    mov	r0, r8
    bl	CardIdToNumber
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_0801112C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_2
.L_skip_10:
    ldrb	r4, [r6, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r5, r3
    lsr	r1, r5, #7
    mov	r3, r9
    mul	r3, r1
    add	r1, r3, #0
    add	r2, r2, r1
    add	r2, sl
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    add	r2, r7, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    cmp	r0, #1
    beq	.L_skip_12
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_13
.L_skip_12:
    movs	r0, #0
    bl	GetCardListLocation
    ldr	r3, =DuelState
    movs	r1, #255
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, [r3, #36]
    ldr	r2, =0xFFF807FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #36]
    movs	r0, #126
    b	.L_skip_14
    .ltorg
.L_skip_13:
    ldr	r4, .L_pool_1
    mov	r0, r8
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_14
.L_pool_1:
    .word str_select_5_s_7_in_the_list_to_place_on_the
.L_skip_5:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r3, =card_number_to_id
    lsr	r1, r4, #24
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r1, r4, #24
    and	r5, r1
    lsr	r1, r5, #7
    mov	r4, r9
    mul	r4, r1
    add	r1, r4, #0
    add	r2, r2, r1
    add	r2, sl
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r3
    ldrh	r2, [r1, #0]
    movs	r1, #18
    add	r3, r7, #0
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_skip_14
    .ltorg
.L_skip_8:
    ldr	r0, =DuelState
    ldr	r4, [r0, #36]
    lsl	r4, r4, #13
    lsr	r4, r4, #24
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	F_08011120
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #31
    movs	r5, #1
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #63
    and	r2, r0
    lsl	r2, r2, #4
    movs	r0, #160
    lsl	r0, r0, #5
    orr	r2, r0
    orr	r1, r2
    movs	r3, #8
    orr	r1, r3
    add	r0, r4, #0
    bl	F_080188AC
    mov	r4, r8
    ldrb	r1, [r4, #0]
    add	r1, #2
    movs	r0, #18
    bl	QueueActionParam
    ldrb	r0, [r6, #0]
    and	r5, r0
    movs	r0, #64
    cmp	r5, #0
    beq	.L_skip_15
    ldr	r0, =0x00008040
.L_skip_15:
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    bl	QueueActionParam
    movs	r0, #10
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    movs	r0, #66
    bl	QueueActionParam
    movs	r0, #18
    movs	r1, #1
    bl	QueueActionParam
.L_skip_2:
    movs	r0, #0
.L_skip_14:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
