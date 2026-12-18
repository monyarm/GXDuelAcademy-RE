.file "_F_080AF19C.S"
.thumb
F_080AF19C:
    push	{r4, r5, r6, lr}
    ldr	r1, =CardListScreen
    ldr	r2, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001806
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r4, r0, #24
    add	r3, #6
    add	r0, r1, r3
    movs	r3, #30
    ldrb	r0, [r0, #0]
    and	r3, r0
    add	r5, r1, #0
    add	r6, r2, #0
    cmp	r3, #2
    beq	.L_skip
    cmp	r3, #6
    bne	.L_skip_2
    add	r0, r4, #0
    movs	r1, #9
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    movs	r1, #14
    b	.L_skip_3
.L_skip:
    add	r0, r4, #0
    movs	r1, #7
.L_skip_3:
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r1, =0x0000180C
    add	r0, r5, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_4
    cmp	r1, #6
    bne	.L_skip_5
    cmp	r2, #7
    ble	.L_skip_6
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r2, #12
    ble	.L_skip_6
    b	.L_skip_7
.L_skip_4:
    cmp	r2, #5
    bgt	.L_skip_7
.L_skip_6:
    ldr	r3, =0x0000E188
    add	r0, r6, r3
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r5
    add	r2, r4, #1
    ldr	r0, =0x00001806
    add	r1, r1, r0
    movs	r0, #255
    and	r2, r0
    lsl	r2, r2, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    movs	r0, #3
    bl	F_080B8B58
    bl	F_080B9B90
    movs	r0, #0
    bl	F_080E6D88
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #3
    bl	F_080E6D88
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
