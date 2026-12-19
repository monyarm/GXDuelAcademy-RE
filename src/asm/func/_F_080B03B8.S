.file "_F_080B03B8.S"
.thumb
F_080B03B8:
    push	{r4, r5, r6, lr}
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6}
    sub	sp, #8
    add	r4, r0, #0
    mov	r8, r1
    mov	r9, r2
    ldr	r6, [sp, #32]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    mov	r0, r8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    mov	r1, r9
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    lsl	r6, r6, #16
    lsr	r6, r6, #16
    str	r3, [sp, #4]
    bl	F_080B01AC
    ldr	r5, =CardListData
    ldr	r0, =0x0000E189
    add	r2, r5, r0
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =2 * CARD_LIST_HALF_SIZE
    add	r1, r5, r2
    movs	r0, #1
    and	r4, r0
    lsl	r4, r4, #2
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    orr	r0, r4
    strb	r0, [r1, #0]
    str	r6, [sp, #0]
    movs	r0, #0
    mov	r1, r8
    mov	r2, r9
    ldr	r3, [sp, #4]
    bl	F_080ABD30
    ldr	r3, =CARD_LIST_HALF_SIZE + CardListHalf_unk_70BC_0
    add	r5, r5, r3
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #5
    orr	r0, r1
    strb	r0, [r5, #0]
    ldr	r2, =CardListScreen
    ldr	r0, =BaseMemoryAddr
    ldr	r3, =0x00004CE8
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    ldr	r0, =CardListScreen_unk_1903_0
    add	r2, r2, r0
    lsr	r1, r1, #30
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	F_080BA09C
    movs	r0, #1
    add	sp, #8
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
