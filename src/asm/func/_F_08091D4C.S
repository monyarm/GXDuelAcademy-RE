.file "_F_08091D4C.S"
.thumb
    push	{lr}
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    lsl	r1, r1, #24
    lsr	r3, r1, #24
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #149
    strb	r2, [r1, #0]
    add	r0, #150
    strb	r3, [r0, #0]
    ldr	r1, =BaseMemoryAddr
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_08091AB0
    b	.L_return
    .ltorg
.L_skip:
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_08090EC4
.L_return:
    pop	{r1}
    bx	r1
