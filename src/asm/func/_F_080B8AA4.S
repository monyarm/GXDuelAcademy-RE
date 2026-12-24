.file "_F_080B8AA4.S"
.thumb
F_080B8AA4:
    push	{r4, r5, lr}
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r5, r0, r2
    ldr	r2, =0x000070C0
    add	r0, r5, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r4, r0, #24
    bl	F_080B8454
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    cmp	r4, #6
    bgt	.L_skip
    cmp	r4, #4
    blt	.L_skip
    add	r4, #6
.L_skip:
    ldr	r1, =deck_edit_columns + 4
    ldr	r2, =0x000070C0
    add	r0, r5, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    add	r2, #6
    movs	r0, #144
    lsl	r0, r0, #14
    orr	r2, r0
    movs	r0, #0
    add	r1, r4, #0
    bl	DrawNameBubble
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
