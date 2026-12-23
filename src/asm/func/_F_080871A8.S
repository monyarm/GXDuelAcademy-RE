.file "_F_080871A8.S"
.thumb
F_080871A8:
    push	{r4, lr}
    ldr	r4, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #8
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =0x0000180D
    add	r2, r4, r0
    ldrb	r1, [r2, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #5
    neg	r0, r0
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =0x0000180E
    add	r1, r4, r2
    ldr	r0, =0xFFFFFE03
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_180C_0
    add	r4, r4, r0
    ldr	r0, [r4, #0]
    ldr	r1, =~CardListScreen_unk_180C_11_MASK
    and	r0, r1
    str	r0, [r4, #0]
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #1
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #2
    bl	PlaySfx
    b	.L_skip_5
.L_skip_2:
    ldr	r1, =0x000018EC
    add	r0, r4, r1
    ldrh	r1, [r0, #0]
    movs	r0, #18
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_skip_5:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
