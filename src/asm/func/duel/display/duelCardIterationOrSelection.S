.file "duelCardIterationOrSelection.S"
.thumb
DuelCardIterationOrSelection:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r2, =CardListScreen
    ldr	r1, =CardListScreen_text_box_shown
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    lsr	r3, r0, #4
    ldr	r0, =CardListScreen_unk_18F0_2
    add	r1, r2, r0
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #12
    orr	r0, r3
    lsl	r0, r0, #16
    movs	r1, #1
    lsr	r3, r0, #29
    mov	sl, r3
    lsr	r0, r0, #28
    mov	r8, r0
    and	r0, r1
    mov	r8, r0
    ldr	r1, =CardListScreen_related
    add	r0, r2, r1
    ldr	r6, [r0, #0]
    ldr	r3, =CardListScreen_related_index
    add	r2, r2, r3
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    ldrb	r3, [r6, #2]
    lsr	r1, r3, #4
    cmp	r0, r1
    bge	.L_skip
    mov	r9, r2
    mov	r0, r8
    add	r0, #1
    str	r0, [sp, #0]
.L_loop:
    mov	r1, r9
    ldrb	r3, [r1, #0]
    lsl	r2, r3, #28
    lsr	r1, r2, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    sub	r0, #31
    and	r0, r3
    orr	r0, r1
    mov	r1, r9
    strb	r0, [r1, #0]
    lsr	r2, r2, #26
    add	r0, r6, #4
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r5, r0, #0
    movs	r4, #1
    ldr	r2, [sp, #0]
    and	r4, r2
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FindCardInList
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r7, r0, #0
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r1, r4, #0
    mul	r1, r0
    lsl	r0, r7, #2
    ldr	r3, =CardListData
    add	r0, r0, r3
    add	r4, r1, r0
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #6
    bne	.L_skip_2
    ldrb	r2, [r6, #2]
    lsr	r1, r2, #4
    movs	r3, #15
    and	r1, r3
    movs	r0, #16
    neg	r0, r0
    mov	r2, r9
    ldrb	r2, [r2, #0]
    and	r0, r2
    orr	r0, r1
    mov	r3, r9
    strb	r0, [r3, #0]
.L_skip_2:
    mov	r0, r8
    mov	r1, sl
    add	r2, r5, #0
    bl	F_080AB5D0
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r4, #0
    bl	F_080AF904
    ldr	r1, =CardListData + 0xE188
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    add	r1, r7, #0
    bl	F_080AFE70
    add	r0, r4, #0
    bl	CardDisplayRenderer
    movs	r0, #3
    bl	SetCardMotion
    mov	r0, sl
    mov	r1, r8
    add	r2, r5, #0
    bl	MoveCardToOtherList
    movs	r0, #5
    bl	PlaySfx
    movs	r0, #1
    b	.L_skip_4
    .ltorg
.L_skip_3:
    mov	r2, r9
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    ldrb	r3, [r6, #2]
    lsr	r1, r3, #4
    cmp	r0, r1
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_skip_4:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
