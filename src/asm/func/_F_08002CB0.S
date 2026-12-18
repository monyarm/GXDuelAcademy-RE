.file "_F_08002CB0.S"
.thumb
F_08002CB0:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    ldr	r4, =stat_font + 10 * 8
    add	r0, r4, #0
    movs	r1, #26
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
    add	r0, r4, #0
    add	r0, #8
    movs	r1, #34
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
    add	r0, r4, #0
    add	r0, #16
    movs	r1, #64
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
    add	r4, #24
    add	r0, r4, #0
    movs	r1, #72
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
    lsl	r4, r7, #2
    add	r4, r4, r7
    lsl	r4, r4, #2
    ldr	r0, =card_stat_text + 2
    add	r4, r4, r0
    add	r0, r4, #0
    bl	StringLength
    add	r6, r0, #0
    sub	r0, r6, #1
    add	r4, r4, r0
    movs	r5, #0
    cmp	r5, r6
    bge	.L_skip
.L_loop:
    ldrb	r0, [r4, #0]
    cmp	r0, #63
    beq	.L_skip_2
    cmp	r0, #88
    beq	.L_skip_3
    sub	r0, #48
    movs	r1, #10
    bl	F_080F24A4
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r0, #14
    b	.L_skip_4
.L_skip_3:
    movs	r0, #15
.L_skip_4:
    lsl	r0, r0, #3
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r5, #2
    movs	r1, #54
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
    sub	r4, #1
    add	r5, #1
    cmp	r5, r6
    blt	.L_loop
.L_skip:
    lsl	r4, r7, #2
    add	r4, r4, r7
    lsl	r4, r4, #2
    ldr	r0, =card_stat_text + 10
    add	r4, r4, r0
    add	r0, r4, #0
    bl	StringLength
    add	r6, r0, #0
    sub	r0, r6, #1
    add	r4, r4, r0
    add	r4, r4, r0
    movs	r5, #0
    cmp	r5, r6
    bge	.L_return
.L_loop_2:
    ldrb	r0, [r4, #0]
    cmp	r0, #63
    beq	.L_skip_5
    cmp	r0, #88
    beq	.L_skip_6
    sub	r0, #48
    movs	r1, #10
    bl	F_080F24A4
    b	.L_skip_7
    .ltorg
.L_skip_5:
    movs	r0, #14
    b	.L_skip_7
.L_skip_6:
    movs	r0, #15
.L_skip_7:
    lsl	r0, r0, #3
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r5, #2
    movs	r1, #92
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
    sub	r4, #1
    add	r5, #1
    cmp	r5, r6
    blt	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
