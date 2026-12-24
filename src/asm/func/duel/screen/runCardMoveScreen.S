.file "runCardMoveScreen.S"
.thumb
RunCardMoveScreen:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    ldr	r7, =DuelState
    ldrb	r1, [r7, #16]
    lsl	r0, r1, #31
    lsr	r6, r0, #31
    lsr	r4, r1, #1
    ldrb	r0, [r7, #17]
    lsl	r1, r0, #26
    lsr	r3, r1, #26
    lsr	r1, r0, #7
    str	r1, [sp, #4]
    lsl	r0, r0, #25
    lsr	r0, r0, #31
    str	r0, [sp, #8]
    ldrb	r1, [r7, #20]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r8, r0
    lsr	r5, r1, #1
    ldrb	r0, [r7, #21]
    lsl	r1, r0, #26
    lsr	r1, r1, #26
    mov	r9, r1
    lsr	r2, r0, #7
    str	r2, [sp, #12]
    lsl	r0, r0, #25
    lsr	r0, r0, #31
    mov	sl, r0
    movs	r2, #0
    ldrb	r0, [r7, #14]
    mov	ip, r7
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_case_8
    .ltorg
.L_skip_3:
    cmp	r0, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_case_8
.L_skip_4:
    cmp	r4, #17
    bhi	.L_case_2
    lsl	r0, r4, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_5
    .word .L_case_2
    .word .L_case_6
.L_case:
    ldr	r1, =Duelist
    ldr	r0, =DUELIST_SIZE
    mul	r0, r6
    add	r0, r0, r1
    ldr	r1, =0x00002AEA
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    add	r1, r4, r3
    asr	r0, r1
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_case_3
    movs	r2, #1
.L_case_3:
    cmp	r2, #0
    beq	.L_skip_7
    add	r0, r6, #0
    add	r1, r3, #0
    bl	DrawClosedZone
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    add	r1, r4, r3
    movs	r0, #255
    str	r0, [sp, #0]
    add	r0, r6, #0
    ldr	r2, [sp, #4]
    ldr	r3, [sp, #8]
    bl	DrawCardInZone
    b	.L_case_5
.L_case_4:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	CountPileCards
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_8
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #1
    movs	r3, #1
    bl	DrawPile
    b	.L_case_5
.L_skip_8:
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	DrawPile
    b	.L_case_5
.L_case_6:
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    movs	r0, #17
    neg	r0, r0
    mov	r2, ip
    ldrb	r2, [r2, #1]
    and	r0, r2
    mov	r4, ip
    strb	r0, [r4, #1]
    b	.L_skip_9
.L_case_5:
    ldr	r1, =DuelFieldState
    ldr	r0, =0x0000FFFD
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_9
    .ltorg
.L_skip_2:
    lsl	r1, r6, #7
    movs	r2, #127
    and	r4, r2
    orr	r1, r4
    lsl	r3, r3, #8
    mov	r4, r8
    lsl	r0, r4, #7
    and	r5, r2
    orr	r0, r5
    mov	r4, r9
    lsl	r2, r4, #8
    orr	r1, r3
    orr	r0, r2
    cmp	r1, r0
    bne	.L_skip_10
    bl	ShowCardTurn
    b	.L_skip_11
.L_skip_10:
    bl	ShowCardTravel
.L_skip_11:
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r0, [r7, #14]
    add	r0, #1
    strb	r0, [r7, #14]
    b	.L_skip_9
.L_skip_6:
    cmp	r5, #14
    bhi	.L_case_8
    lsl	r0, r5, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_2:
    .word .L_case_7
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_7
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_7
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
.L_case_7:
    mov	r1, r8
    lsl	r0, r1, #7
    orr	r0, r5
    mov	r2, r9
    lsl	r1, r2, #8
    orr	r0, r1
    bl	GetCardAtPlace
    mov	r4, r9
    add	r1, r5, r4
    str	r0, [sp, #0]
    mov	r0, r8
    ldr	r2, [sp, #12]
    mov	r3, sl
    bl	DrawCardInZone
    b	.L_case_8
.L_case_9:
    ldr	r0, =DuelState
    ldrh	r0, [r0, #12]
    cmp	r0, #0
    beq	.L_case_8
    mov	r0, r8
    add	r1, r5, #0
    bl	CountPileCards
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_case_8
    mov	r0, r8
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #0
    bl	DrawPile
.L_case_8:
    ldr	r1, =DuelState
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r1, #1]
    and	r0, r2
    strb	r0, [r1, #1]
.L_skip_9:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
