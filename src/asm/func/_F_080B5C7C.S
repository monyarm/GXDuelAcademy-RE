.file "_F_080B5C7C.S"
.thumb
F_080B5C7C:
    push	{lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r1, =card_stats
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip
    cmp	r0, #21
    blt	.L_skip
    movs	r0, #224
    lsl	r0, r0, #12
    and	r2, r0
    lsr	r0, r2, #17
    cmp	r0, #6
    bne	.L_skip_2
    add	r0, r3, #0
    bl	F_080B5C4C
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r3, #0
    bl	F_080B5C64
    b	.L_return
.L_skip:
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #192
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #18
    cmp	r0, #2
    beq	.L_skip_3
    cmp	r0, #3
    bne	.L_skip_4
    add	r0, r3, #0
    bl	F_080B5C34
    b	.L_return
.L_skip_3:
    add	r0, r3, #0
    bl	F_080B5C1C
    b	.L_return
.L_skip_4:
    add	r0, r3, #0
    bl	F_080B5C64
.L_return:
    pop	{r1}
    bx	r1
