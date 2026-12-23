.file "_F_080D3C80.S"
.thumb
F_080D3C80:
    push	{r4, r5, r6, lr}
    ldr	r3, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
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
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r5, r0, #0
    ldr	r6, =CardListScreen
    ldr	r0, =CardListScreen_menu_entries
    add	r4, r6, r0
    ldr	r0, =0x00002018
    str	r0, [r4, #0]
    add	r0, r5, #0
    bl	ShouldConfirmActivation
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, [r4, #0]
    movs	r1, #128
    lsl	r1, r1, #5
    orr	r0, r1
    str	r0, [r4, #0]
.L_skip:
    cmp	r5, #0
    bne	.L_skip_2
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFFFEFEF
    and	r0, r1
    str	r0, [r4, #0]
.L_skip_2:
    movs	r1, #193
    lsl	r1, r1, #5
    add	r5, r6, r1
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #27
    ldr	r3, [r4, #0]
    add	r1, r3, #0
    lsr	r1, r0
    movs	r0, #1
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_3
    movs	r2, #0
    add	r1, r3, #0
    add	r3, r5, #0
    movs	r6, #32
    neg	r6, r6
    movs	r4, #1
    movs	r5, #31
.L_loop:
    add	r0, r1, #0
    lsr	r0, r2
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_4
    and	r2, r5
    add	r0, r6, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r3, #0]
    b	.L_skip_3
    .ltorg
.L_skip_4:
    add	r2, #1
    cmp	r2, #15
    ble	.L_loop
.L_skip_3:
    bl	LoadCardListMenuPictures
    ldr	r0, =CardListScreen
    movs	r2, #193
    lsl	r2, r2, #5
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    movs	r0, #1
    bl	F_080AE458
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
