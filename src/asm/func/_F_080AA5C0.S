.file "_F_080AA5C0.S"
.thumb
F_080AA5C0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r1, r7, #0
    mul	r1, r0
    ldr	r0, =CardListData
    add	r6, r1, r0
    movs	r5, #0
    lsl	r2, r3, #1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r0, r6, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bge	.L_skip
    lsl	r1, r3, #2
    add	r1, r1, r3
    mov	r8, r2
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r4, r0, #5
.L_loop:
    ldr	r1, =0x000012E8
    add	r0, r6, r1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    add	r0, r7, #0
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, r9
    bne	.L_skip_2
    add	r0, r5, #0
    b	.L_return
    .ltorg
.L_skip_2:
    add	r4, #2
    add	r5, #1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r0, r6, r1
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    movs	r0, #1
    neg	r0, r0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
