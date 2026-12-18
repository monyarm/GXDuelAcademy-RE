.file "_F_08090B64.S"
.thumb
F_08090B64:
    push	{r4, r5, r6, lr}
    add	r5, r1, #0
    lsl	r2, r2, #16
    movs	r6, #0
    cmp	r2, #0
    beq	.L_skip
    ldr	r4, =stat_font + 12 * 8
    add	r0, r4, #0
    movs	r1, #26
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
    add	r4, #8
    add	r0, r4, #0
    movs	r1, #34
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r4, =stat_font + 10 * 8
    add	r0, r4, #0
    movs	r1, #26
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
    add	r4, #8
    add	r0, r4, #0
    movs	r1, #34
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
.L_skip_2:
    cmp	r6, #0
    beq	.L_skip_3
    cmp	r5, #0
    beq	.L_skip_4
.L_skip_3:
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    lsl	r0, r0, #3
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r6, #2
    movs	r1, #58
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
.L_skip_4:
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F2574
    add	r5, r0, #0
    add	r6, #1
    cmp	r5, #0
    bne	.L_skip_2
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
