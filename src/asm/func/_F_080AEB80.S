.file "_F_080AEB80.S"
.thumb
F_080AEB80:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r1, r0
    movs	r0, #30
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip
    add	r0, r4, #0
    movs	r1, #7
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r6, r0, #12
    add	r0, r4, #0
    movs	r1, #7
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #12
    add	r4, r0, #0
    add	r4, #32
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_2
    add	r6, #120
    b	.L_skip_2
    .ltorg
.L_skip:
    add	r0, r4, #0
    movs	r1, #14
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #12
    add	r6, r0, #0
    add	r6, #8
    add	r0, r4, #0
    movs	r1, #14
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #12
    add	r4, r0, #0
    add	r4, #32
.L_skip_2:
    lsl	r4, r4, #16
    add	r0, r6, #0
    orr	r0, r4
    movs	r5, #128
    lsl	r5, r5, #8
    movs	r2, #219
    lsl	r2, r2, #5
    add	r1, r5, #0
    bl	AddOamEntry
    add	r0, r6, #0
    add	r0, #8
    orr	r0, r4
    ldr	r2, =0x00001B65
    add	r1, r5, #0
    bl	AddOamEntry
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
