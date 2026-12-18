.file "_F_080D2D44.S"
.thumb
F_080D2D44:
    push	{r4, lr}
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r0, r0, r2
    sub	r1, #4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r4, r0, #24
    cmp	r4, #0
    beq	.L_skip_2
    sub	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    b	.L_skip_3
    .ltorg
.L_skip_2:
    bl	F_080B8454
    movs	r1, #9
    cmp	r0, #0
    beq	.L_skip_4
    movs	r1, #6
.L_skip_4:
    add	r4, r1, #0
.L_skip_3:
    add	r0, r4, #0
    bl	F_080B8978
    movs	r0, #0
    bl	F_080E6D88
.L_skip:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r0, r0, r2
    sub	r1, #4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r4, r0, #24
    bl	F_080B8454
    cmp	r0, #0
    beq	.L_skip_6
    cmp	r4, #5
    ble	.L_skip_7
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    cmp	r4, #8
    bgt	.L_skip_8
.L_skip_7:
    add	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    b	.L_skip_9
.L_skip_8:
    movs	r4, #0
.L_skip_9:
    add	r0, r4, #0
    bl	F_080B8978
    movs	r0, #0
    bl	F_080E6D88
.L_skip_5:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #129
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    bl	F_080D2B94
    movs	r0, #1
    bl	F_080E6D88
.L_skip_10:
    movs	r0, #2
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_11
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_11:
    movs	r0, #2
    bl	F_080E6D88
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
