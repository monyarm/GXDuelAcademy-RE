.file "_F_080866B0.S"
.thumb
F_080866B0:
    push	{r4, r5, lr}
    ldr	r4, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #7
    beq	.L_skip
    cmp	r0, #7
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r0, #8
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r5, r0, r2
    movs	r0, #2
    ldrh	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x0000180D
    add	r3, r4, r2
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r3, #0]
    add	r2, #1
    add	r1, r4, r2
    ldr	r0, =0xFFFFFE03
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_180C_0
    add	r2, r4, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_unk_180C_11_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #2
    ldrb	r1, [r3, #0]
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_5:
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =0x0000180D
    add	r3, r4, r2
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r3, #0]
    add	r2, #1
    add	r1, r4, r2
    ldr	r0, =0xFFFFFE03
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_180C_0
    add	r2, r4, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_unk_180C_11_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #4
    ldrb	r1, [r3, #0]
    orr	r0, r1
    strb	r0, [r3, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, .L_pool_1
    movs	r2, #163
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r1, =CardListScreen_unk_18EC
    add	r0, r4, r1
    ldrh	r1, [r0, #0]
    movs	r0, #18
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_return
.L_pool_1:
    .word SysState
    .ltorg
.L_skip:
    ldr	r0, =SysState
    movs	r2, #163
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    movs	r0, #15
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
