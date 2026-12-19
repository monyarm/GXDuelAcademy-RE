.file "_F_080B23E0.S"
.thumb
F_080B23E0:
    push	{r4, r5, lr}
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1901
    add	r3, r0, r1
    ldrb	r2, [r3, #0]
    add	r5, r0, #0
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #1
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =UnkRam_0203B520
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r0, =0x00001818
    add	r1, r5, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r1, =0x00001902
    add	r0, r5, r1
    strb	r2, [r0, #0]
    ldrb	r0, [r3, #0]
    add	r0, #1
    strb	r0, [r3, #0]
    movs	r0, #8
    bl	F_080B0EB4
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r2, =0x00001902
    add	r4, r5, r2
    ldrb	r0, [r4, #0]
    cmp	r0, #8
    bls	.L_skip_4
    sub	r2, #224
    add	r1, r5, r2
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r4, =0x00001818
    add	r0, r5, r4
    movs	r1, #63
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #22
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r2, =CardListData
    ldr	r4, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r4
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    ldr	r3, =CARD_LIST_HALF_SIZE
    mul	r0, r3
    add	r0, r0, r2
    ldr	r4, =0x000070C0
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    lsr	r1, r1, #28
    mul	r1, r3
    add	r0, r0, r1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r2, r2, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r2, =0x00001818
    add	r0, r5, r2
    movs	r1, #63
    neg	r1, r1
    ldrb	r4, [r0, #0]
    and	r1, r4
    movs	r2, #18
.L_skip_6:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_7:
    ldr	r1, =UnkRam_0203B520
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r4, =0x00001901
    add	r0, r5, r4
    movs	r1, #0
    strb	r1, [r0, #0]
    ldr	r2, =0x00001902
    add	r0, r5, r2
    strb	r1, [r0, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #8
    ldrb	r1, [r4, #0]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_080B0EB4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
