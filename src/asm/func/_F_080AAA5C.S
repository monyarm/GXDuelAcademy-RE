.file "_F_080AAA5C.S"
.thumb
F_080AAA5C:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r1, r6, #0
    mul	r1, r0
    ldr	r0, =CardListData
    add	r5, r1, r0
    ldr	r0, =0x000070BC
    add	r1, r5, r0
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_180C_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #28
    add	r0, r6, #0
    bl	F_080AA968
.L_skip:
    movs	r1, #150
    lsl	r1, r1, #5
    add	r0, r5, r1
    movs	r1, #20
    bl	FastClearMemory
    movs	r4, #0
    b	.L_skip_2
    .ltorg
.L_loop:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	GetCardListCard
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r4, #16
    lsr	r2, r2, #16
    add	r0, r5, #0
    bl	F_080AA648
    add	r4, #1
.L_skip_2:
    ldr	r1, =0x000070BE
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
