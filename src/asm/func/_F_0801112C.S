.file "_F_0801112C.S"
.thumb
F_0801112C:
    push	{lr}
    add	r2, r0, #0
    lsl	r1, r1, #16
    ldr	r0, =card_stats
    lsr	r1, r1, #14
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #2
    beq	.L_skip_2
.L_skip:
    add	r0, r2, #0
    bl	F_08011120
    movs	r1, #1
    neg	r1, r1
    cmp	r0, r1
    beq	.L_skip_3
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
