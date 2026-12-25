.file "_F_080BB140.S"
.thumb
F_080BB140:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r1, r5, #0
    mul	r1, r0
    ldr	r0, =CardListData
    add	r7, r1, r0
    movs	r0, #94
    mov	r9, r0
    cmp	r5, #0
    beq	.L_skip
    mov	r8, r2
    ldr	r1, =0x000070BC
    add	r0, r7, r1
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #1
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip:
    ldr	r3, =0x000070BE
    add	r1, r7, r3
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r6, #0
.L_loop:
    lsl	r1, r6, #3
    ldr	r0, =tutorial_cards
    add	r4, r1, r0
    cmp	r5, #0
    beq	.L_skip_2
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r8, r0
    bne	.L_skip_3
.L_skip_2:
    ldrh	r0, [r4, #2]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r5, #0
    bne	.L_skip_4
    add	r0, r1, #0
    bl	AddCopyToCardList
    b	.L_skip_3
    .ltorg
.L_skip_4:
    movs	r0, #1
    ldrb	r4, [r4, #4]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_5
    str	r1, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	AddCardToList
    b	.L_skip_3
.L_skip_5:
    str	r1, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #0
    add	r3, r5, #0
    bl	AddCardToList
.L_skip_3:
    add	r6, #1
    cmp	r6, r9
    blt	.L_loop
    add	r0, r5, #0
    bl	RegroupCardList
    ldr	r2, =0x000070C0
    add	r0, r7, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    add	r0, r1, #0
    lsl	r0, r0, #1
    ldr	r3, =0x000070A8
    add	r2, r7, r3
    add	r2, r2, r0
    ldrh	r2, [r2, #0]
    add	r0, r5, #0
    movs	r3, #0
    bl	SortCardListByKey
    add	sp, #4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
