.file "_F_080D9794.S"
.thumb
F_080D9794:
    push	{r4, lr}
    bl	F_080BD608
    add	r3, r0, #0
    cmp	r3, #0
    beq	.L_skip
    ldr	r1, =ShopState
    add	r1, #216
    movs	r0, #64
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r2, =ShopState
    add	r1, r2, #0
    add	r1, #216
    movs	r0, #65
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    add	r1, #5
    strb	r3, [r1, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    sub	r1, #1
    ldrb	r1, [r1, #0]
    movs	r2, #0
    bl	F_080D99E0
.L_skip_2:
    bl	DialogUpdateAndCheckBusy
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r2, =ShopState
    add	r1, r2, #0
    add	r1, #216
    movs	r0, #65
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    add	r3, r2, #0
    add	r3, #221
    movs	r1, #0
    strb	r1, [r3, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    add	r1, r2, #0
    add	r1, #220
    ldrb	r1, [r1, #0]
    movs	r2, #0
    bl	F_080D99E0
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
