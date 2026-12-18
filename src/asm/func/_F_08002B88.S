.file "_F_08002B88.S"
.thumb
F_08002B88:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    ldr	r4, =stat_font + 10 * 8
    add	r0, r4, #0
    movs	r1, #26
.L_loop_3:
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
    movs	r4, #0
.L_loop:
    cmp	r4, #0
    beq	.L_skip
    cmp	r5, #0
    beq	.L_skip_2
.L_skip:
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r0, r0, #13
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r4, #2
    movs	r1, #54
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
.L_skip_2:
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop
    movs	r4, #0
.L_loop_2:
    cmp	r4, #0
    beq	.L_skip_3
    cmp	r6, #0
    beq	.L_skip_4
.L_skip_3:
    add	r0, r6, #0
    movs	r1, #10
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r0, r0, #13
    ldr	r1, =stat_font
    add	r0, r0, r1
    lsl	r2, r4, #2
    movs	r1, #92
    sub	r1, r1, r2
    movs	r2, #1
    movs	r3, #8
    bl	F_080DFCE0
.L_skip_4:
    add	r0, r6, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop_2
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
