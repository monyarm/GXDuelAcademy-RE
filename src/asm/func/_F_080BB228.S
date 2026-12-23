.file "_F_080BB228.S"
.thumb
F_080BB228:
    push	{r4, r5, r6, lr}
    ldr	r1, =CardListQueue
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =tutorial_scripts
    ldr	r3, =Tutorial
    ldrh	r2, [r3, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    ldr	r1, [r3, #0]
    lsl	r1, r1, #15
    lsr	r0, r1, #24
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldrh	r6, [r0, #2]
    lsr	r0, r1, #24
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldrh	r4, [r0, #4]
    lsr	r0, r1, #24
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldrh	r5, [r0, #6]
    lsr	r1, r1, #24
    lsl	r1, r1, #3
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #6
    bhi	.L_case_3
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    add	r0, r5, #0
    bl	FindHelpText
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    add	r0, r5, #0
    bl	FindHelpText
    add	r2, r0, #0
    lsr	r2, r2, #16
    movs	r0, #37
    add	r1, r4, #0
    add	r3, r6, #0
    bl	PushCardListCommand
    b	.L_case_7
.L_case_2:
    movs	r0, #38
    add	r1, r6, #0
    add	r2, r5, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_case_7
.L_case_4:
    add	r2, r3, #0
    ldrb	r0, [r2, #16]
    add	r1, r0, #0
    cmp	r1, #0
    beq	.L_skip_2
    cmp	r1, #1
    beq	.L_skip_3
    b	.L_case_7
.L_skip_2:
    add	r0, #1
    strb	r0, [r2, #16]
    strb	r1, [r2, #18]
    b	.L_skip_4
.L_skip_3:
    ldrb	r0, [r3, #18]
    add	r1, r0, #1
    strb	r1, [r3, #18]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, r5
    bhi	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    movs	r0, #0
    strb	r0, [r3, #16]
    strb	r0, [r3, #18]
    b	.L_case_7
.L_case_5:
    ldr	r2, =CardListScreen
    ldr	r1, =CardListScreen_unk_18DE_0
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    ldr	r0, =CardListScreen_unk_1804_0
    add	r1, r2, r0
    movs	r3, #1
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    ldr	r0, =CardListScreen_unk_1808_0
    add	r1, r2, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_case_7
    b	.L_skip_4
    .ltorg
.L_case_6:
    add	r0, r6, #0
    bl	PlaySfx
    b	.L_case_7
.L_case_3:
    sub	r0, r6, #1
    cmp	r0, #23
    bhi	.L_case_9
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_10
    .word .L_case_10
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_10
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_11
    .word .L_case_11
.L_case_10:
    movs	r0, #1
    bl	PlaySfx
    b	.L_case_9
.L_case_8:
    movs	r0, #2
    bl	PlaySfx
    b	.L_case_9
.L_case_11:
    ldr	r3, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r1, r2
    add	r1, r1, r3
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_case_9:
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_case_7:
    ldr	r3, =Tutorial
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
