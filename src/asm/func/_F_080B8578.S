.file "_F_080B8578.S"
.thumb
F_080B8578:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r3, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r2, r0, r3
    movs	r0, #150
    lsl	r0, r0, #5
    add	r4, r2, r0
    movs	r1, #4
    mov	r8, r1
    movs	r7, #10
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =0x0000E189
    add	r1, r3, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #24
    beq	.L_skip
    ldr	r0, =0x000070BC
    add	r1, r2, r0
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_2
.L_skip:
    ldr	r1, =0x000012D4
    add	r4, r2, r1
.L_skip_2:
    bl	F_080B8454
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    sub	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    movs	r7, #7
.L_skip_3:
    movs	r5, #0
    cmp	r5, r7
    bge	.L_return
    ldr	r6, =deck_edit_columns + 4
.L_loop:
    ldrh	r0, [r6, #0]
    add	r0, #11
    movs	r1, #19
    cmp	r5, r8
    bge	.L_skip_4
    movs	r1, #22
.L_skip_4:
    ldrh	r2, [r4, #0]
    bl	F_080AD4B8
    add	r4, #2
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
