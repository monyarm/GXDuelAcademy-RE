.file "_F_080B49C8.S"
.thumb
F_080B49C8:
    push	{r4, lr}
    ldr	r4, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #4
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =CardListData
    ldr	r2, =0x0000E189
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #25
    lsr	r1, r1, #28
    add	r3, r0, #0
    cmp	r1, #1
    beq	.L_skip_4
    cmp	r1, #3
    beq	.L_skip_5
    b	.L_skip_3
    .ltorg
.L_skip_4:
    ldr	r0, =0x0000E18A
    add	r1, r3, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #56
    bne	.L_skip_5
    movs	r0, #0
    bl	F_080B9D58
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_5:
    ldr	r1, =0x0000E188
    add	r0, r3, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r1, r2
    add	r1, r1, r3
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    add	r1, r0, #0
    movs	r0, #23
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #29
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    ldr	r1, =0x00001821
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    movs	r2, #128
    lsl	r2, r2, #8
    add	r1, r2, #0
    orr	r1, r0
    movs	r0, #3
.L_skip_6:
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
