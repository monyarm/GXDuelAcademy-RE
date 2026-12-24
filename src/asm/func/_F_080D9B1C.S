.file "_F_080D9B1C.S"
.thumb
F_080D9B1C:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r3, r2, #0
    lsl	r1, r1, #16
    movs	r5, #0
    cmp	r1, #0
    bne	.L_skip
    ldr	r0, =ShopState
    add	r0, #216
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, r2
    beq	.L_skip_2
.L_skip:
    ldr	r4, =ShopState
    add	r2, r4, #0
    add	r2, #216
    movs	r0, #15
    and	r3, r0
    lsl	r1, r3, #1
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    movs	r1, #33
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    add	r0, r4, #0
    add	r0, #220
    strb	r5, [r0, #0]
    bl	GetRandomBlinkTime
    add	r1, r4, #0
    add	r1, #218
    strh	r0, [r1, #0]
    movs	r5, #1
.L_skip_2:
    ldr	r2, =ShopState
    add	r1, r2, #0
    add	r1, #216
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r4, r2, #0
    cmp	r0, #0
    beq	.L_skip_3
    add	r2, #221
    ldrb	r0, [r2, #0]
    add	r1, r0, #1
    strb	r1, [r2, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #15
    bls	.L_skip_4
    movs	r0, #0
    strb	r0, [r2, #0]
.L_skip_4:
    movs	r5, #1
.L_skip_3:
    add	r6, r4, #0
    add	r6, #216
    ldrb	r3, [r6, #0]
    movs	r0, #32
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_5
    add	r2, r4, #0
    add	r2, #220
    ldrb	r0, [r2, #0]
    add	r1, r0, #1
    strb	r1, [r2, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #7
    bls	.L_skip_6
    movs	r0, #33
    neg	r0, r0
    and	r0, r3
    strb	r0, [r6, #0]
    movs	r0, #0
    strb	r0, [r2, #0]
    bl	GetRandomBlinkTime
    add	r1, r4, #0
    add	r1, #218
    strh	r0, [r1, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #30
    and	r0, r3
    cmp	r0, #2
    beq	.L_skip_7
    add	r1, r4, #0
    add	r1, #218
    ldrh	r0, [r1, #0]
    sub	r0, #1
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
    movs	r0, #32
    orr	r0, r3
    strb	r0, [r6, #0]
.L_skip_8:
    movs	r5, #1
.L_skip_7:
    cmp	r5, #0
    beq	.L_return
.L_skip_6:
    add	r0, r4, #0
    add	r0, #216
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    add	r1, r4, #0
    add	r1, #220
    ldrb	r1, [r1, #0]
    add	r2, r4, #0
    add	r2, #221
    ldrb	r2, [r2, #0]
    bl	F_080D99E0
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
