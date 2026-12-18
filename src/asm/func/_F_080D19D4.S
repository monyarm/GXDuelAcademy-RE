.file "_F_080D19D4.S"
.thumb
F_080D19D4:
    push	{r4, r5, lr}
    ldr	r1, =D_097F3570
    ldr	r5, =UnkRam_0203B630
    ldr	r0, =0x000017AD
    add	r4, r5, r0
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r0, [r4, #0]
    add	r0, #1
    movs	r2, #0
    strb	r0, [r4, #0]
    ldr	r3, =0x000017A7
    add	r1, r5, r3
    movs	r0, #1
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0x000017A8
    add	r1, r5, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r1, =0x000017AA
    add	r0, r5, r1
    strh	r2, [r0, #0]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
