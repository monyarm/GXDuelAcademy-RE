.file "_F_080B86A8.S"
.thumb
F_080B86A8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r0, r0, r2
    sub	r1, #4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r4, r0, #24
    movs	r3, #3
    movs	r2, #2
    ldr	r1, =deck_edit_columns + 4
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    sub	r0, #2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_related_shown
    add	r1, r1, r0
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    cmp	r5, #0
    beq	.L_skip
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    movs	r1, #6
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    movs	r2, #1
.L_skip:
    cmp	r4, #0
    bne	.L_skip_2
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #2
    ldr	r1, =deck_edit_boxes + 80
    add	r7, r0, r1
    mov	r0, r8
    sub	r0, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #2
    ldr	r1, =deck_edit_boxes
    add	r7, r0, r1
.L_skip_3:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #28
    movs	r5, #0
    cmp	r0, #0
    beq	.L_return
    lsl	r6, r2, #10
    movs	r1, #128
    lsl	r1, r1, #5
    add	r0, r1, #0
    orr	r6, r0
    add	r4, r7, #4
    lsl	r0, r3, #1
    add	r0, r0, r3
    movs	r1, #232
    lsl	r1, r1, #2
    add	r1, r1, r0
    mov	r9, r1
.L_loop:
    ldr	r1, [r4, #0]
    lsl	r0, r1, #20
    lsr	r0, r0, #28
    add	r0, r8
    lsl	r1, r1, #16
    lsr	r1, r1, #28
    add	r1, #14
    lsl	r1, r1, #16
    orr	r0, r1
    ldrh	r1, [r4, #2]
    ldrb	r2, [r4, #0]
    add	r2, r9
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	AddOamEntry
    add	r4, #4
    add	r5, #1
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    blt	.L_loop
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
