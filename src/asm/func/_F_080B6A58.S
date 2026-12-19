.file "_F_080B6A58.S"
.thumb
F_080B6A58:
    push	{r4, r5, r6, r7, lr}
    ldr	r7, =CardListScreen
    ldr	r0, =CardListScreen_unk_1901
    add	r5, r7, r0
    ldrb	r4, [r5, #0]
    cmp	r4, #3
    bgt	.L_skip
    cmp	r4, #1
    blt	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    cmp	r4, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r4, #4
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_5
.L_skip_4:
    movs	r0, #4
    bl	F_080B8B58
    ldr	r1, =CardListScreen_unk_1818_0
    add	r6, r7, r1
    movs	r0, #63
    neg	r0, r0
    ldrb	r2, [r6, #0]
    and	r0, r2
    movs	r1, #14
    orr	r0, r1
    strb	r0, [r6, #0]
    ldr	r1, =UnkRam_0203B520
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    ldr	r1, =CardListScreen_unk_1902_0
    add	r0, r7, r1
    strb	r4, [r0, #0]
    ldr	r2, =CardListScreen_unk_18EA_0
    add	r1, r7, r2
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_18E4_0
    add	r1, r7, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    movs	r5, #2
    neg	r5, r5
    and	r0, r5
    strb	r0, [r1, #0]
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #112
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #63
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #31
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r1, #128
    lsl	r1, r1, #5
    add	r0, r7, r1
    movs	r4, #224
    lsl	r4, r4, #2
    add	r1, r4, #0
    bl	FastClearMemory
    ldr	r0, =VRAM + 0x1000
    add	r1, r4, #0
    bl	FastClearMemory
    ldrb	r2, [r6, #0]
    and	r5, r2
    strb	r5, [r6, #0]
    ldr	r0, =SysState
    movs	r3, #242
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldr	r1, =F_080B6898+1
    str	r1, [r0, #0]
    ldr	r3, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r3, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r0, r2
    lsr	r1, r1, #28
    mul	r1, r2
    add	r1, r1, r3
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #18
    add	r1, r1, r3
    add	r0, r0, r1
    bl	DrawCardDescriptionPopup
    b	.L_skip_5
    .ltorg
.L_skip_3:
    ldr	r0, =SysState
    movs	r3, #242
    lsl	r3, r3, #1
    add	r1, r0, r3
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r0, =F_080B6898+1
    str	r0, [r1, #0]
    b	.L_skip_5
    .ltorg
.L_skip_7:
    ldr	r1, =UnkRam_0203B520
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r1, #0
    strb	r1, [r5, #0]
    ldr	r3, =CardListScreen_unk_1902_0
    add	r0, r7, r3
    strb	r1, [r0, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
