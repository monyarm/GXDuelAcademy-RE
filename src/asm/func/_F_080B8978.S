.file "_F_080B8978.S"
.thumb
F_080B8978:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r4, r0, r2
    add	r5, r6, #0
    bl	F_080B8454
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    cmp	r5, #6
    bgt	.L_skip
    cmp	r5, #4
    blt	.L_skip
    add	r0, r5, #6
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip:
    ldr	r2, =0x000070C0
    add	r3, r4, r2
    movs	r1, #255
    and	r1, r6
    lsl	r1, r1, #12
    ldr	r0, [r3, #0]
    ldr	r2, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r6, =CardListScreen
    ldr	r4, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r4, r4, r0
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r2, =0x00001806
    add	r0, r0, r2
    ldr	r1, =0xFFFFFC03
    ldrh	r2, [r0, #0]
    and	r1, r2
    strh	r1, [r0, #0]
    bl	F_080B84CC
    movs	r0, #0
    add	r1, r5, #0
    bl	F_080AE458
    ldr	r0, [r4, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_2
    ldr	r0, =CardListScreen_scroll + 0x4
    add	r1, r6, r0
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    bl	F_080AE8F4
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    bl	F_080B31B4
    b	.L_skip_4
.L_skip_2:
    ldr	r2, =CardListScreen_scroll
    add	r1, r6, r2
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    bl	F_080AE6A0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    bl	F_080B3150
.L_skip_4:
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_1818_0
    add	r1, r1, r0
    movs	r0, #62
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    bl	ShowCardAtCursor
    movs	r0, #2
    bl	F_080B8B58
.L_skip_6:
    movs	r0, #0
    bl	PlaySfx
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
