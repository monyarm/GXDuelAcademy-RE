.file "_F_080AE458.S"
.thumb
F_080AE458:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r4, r2, #0
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    cmp	r2, #1
    beq	.L_skip
    cmp	r2, #1
    bgt	.L_skip_2
    cmp	r2, #0
    beq	.L_skip_3
    b	.L_return
.L_skip_2:
    cmp	r2, #2
    beq	.L_skip_4
    cmp	r2, #3
    beq	.L_skip_5
    b	.L_return
.L_skip_3:
    ldr	r4, =ui_deck_buttons_filters
    ldr	r6, =CardListScreen
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r5, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r5, r1
    movs	r1, #120
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #40
    bne	.L_skip_7
    ldr	r6, =CardListScreen
    cmp	r3, #1
    bhi	.L_skip_8
    ldr	r4, =ui_deck_buttons_sort_order
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r6, =CardListScreen
    cmp	r3, #0
    bne	.L_skip_8
    cmp	r1, #24
    bne	.L_skip_9
    ldr	r1, =CardListData_unk_E188_0
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r1, =CardListData_unk_E188_0
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_11
    ldr	r0, =CardListScreen_related_shown
    add	r1, r6, r0
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r3, #17
    cmp	r0, #0
    beq	.L_skip_8
    movs	r3, #19
    b	.L_skip_8
    .ltorg
.L_skip_11:
    ldr	r1, =CardListScreen_related_shown
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_12
    movs	r3, #18
    b	.L_skip_8
    .ltorg
.L_skip_12:
    ldr	r0, =0x00001821
    add	r1, r6, r0
    movs	r0, #192
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #192
    bne	.L_skip_8
.L_skip_10:
    movs	r3, #16
.L_skip_8:
    ldr	r4, =ui_deck_buttons_menu
    b	.L_skip_6
    .ltorg
.L_skip_4:
    ldr	r4, =ui_deck_buttons_deck_parts
    ldr	r6, =CardListScreen
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r4, =ui_deck_buttons_sort_keys
    ldr	r6, =CardListScreen
    cmp	r3, #11
    bne	.L_skip_6
    movs	r3, #10
.L_skip_6:
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #8
    add	r4, r4, r0
    ldr	r1, =CardListScreen_related_shown
    add	r3, r6, r1
    ldrb	r2, [r3, #0]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    add	r1, #1
    movs	r0, #1
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #3
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r1, #2
    and	r0, r1
    lsl	r0, r0, #5
    add	r0, #20
    lsl	r0, r0, #5
    ldr	r1, =OBJ_VRAM
    add	r0, r0, r1
    add	r1, r4, #0
    movs	r2, #12
    movs	r3, #2
    bl	LoadTiles2D
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
