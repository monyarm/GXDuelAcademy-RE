.file "_F_080B0314.S"
.thumb
F_080B0314:
    push	{r4, r5, lr}
    add	r5, r0, #0
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    bl	F_080B01AC
    ldr	r4, =CardListData
    ldr	r0, =0x0000E189
    add	r2, r4, r0
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r2, r4, r3
    movs	r0, #1
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #0
    bl	F_080AB14C
    ldr	r0, =CARD_LIST_HALF_SIZE + CardListHalf_unk_70BC_0
    add	r4, r4, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #5
    orr	r0, r1
    strb	r0, [r4, #0]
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
    cmp	r5, #0
    beq	.L_skip
    movs	r0, #7
    bl	F_080B9D58
.L_skip:
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
