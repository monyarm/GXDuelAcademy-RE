.file "_F_080AA968.S"
.thumb
F_080AA968:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    ldr	r0, =CARD_LIST_HALF_SIZE
    ldr	r2, [sp, #0]
    add	r1, r2, #0
    mul	r1, r0
    ldr	r0, =CardListData
    add	r1, r1, r0
    mov	r9, r1
    movs	r0, #150
    lsl	r0, r0, #5
    add	r0, r9
    movs	r1, #20
    bl	FastClearMemory
    movs	r0, #0
    str	r0, [sp, #4]
    ldr	r0, =0x000070BE
    add	r0, r9
    ldr	r1, [sp, #4]
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bge	.L_skip
    mov	r8, r9
.L_loop:
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #4]
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    mov	r2, r8
    ldr	r0, [r2, #0]
    lsl	r0, r0, #13
    lsr	r7, r0, #24
    ldrb	r1, [r2, #2]
    lsl	r0, r1, #27
    lsr	r5, r0, #30
    add	r4, r5, #0
    mov	r2, sl
    cmp	r2, #2
    beq	.L_skip_2
    cmp	r2, #2
    bgt	.L_skip_3
    cmp	r2, #1
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    mov	r0, sl
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    add	r0, r6, #0
    bl	IsFusionMonster
    cmp	r0, #0
    bne	.L_skip_7
    cmp	r5, r7
    beq	.L_skip_7
    b	.L_skip_5
.L_skip_2:
    add	r0, r6, #0
    bl	IsFusionMonster
    cmp	r0, #0
    bne	.L_skip_7
    cmp	r4, #0
    beq	.L_skip_7
    b	.L_skip_5
.L_skip_6:
    add	r0, r6, #0
    bl	IsFusionMonster
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, [sp, #4]
    lsl	r2, r1, #16
    lsr	r2, r2, #16
    mov	r0, r9
    add	r1, r6, #0
    bl	F_080AA7C8
    b	.L_skip_7
.L_skip_5:
    ldr	r0, [sp, #4]
    lsl	r2, r0, #16
    lsr	r2, r2, #16
    mov	r0, r9
    add	r1, r6, #0
    bl	F_080AA648
.L_skip_7:
    movs	r1, #4
    add	r8, r1
    ldr	r2, [sp, #4]
    add	r2, #1
    str	r2, [sp, #4]
    ldr	r0, =0x000070BE
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    blt	.L_loop
.L_skip:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
