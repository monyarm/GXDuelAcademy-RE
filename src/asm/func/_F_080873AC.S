.file "_F_080873AC.S"
.thumb
F_080873AC:
    push	{lr}
    ldr	r2, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =0x0000180D
    add	r3, r2, r0
    ldrb	r1, [r3, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #5
    neg	r0, r0
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r3, #0]
    ldr	r3, =0x0000180E
    add	r1, r2, r3
    ldr	r0, =0xFFFFFE03
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_180C_0
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_unk_180C_11_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #1
    bl	F_080860B8
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
