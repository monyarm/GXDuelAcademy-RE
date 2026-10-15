.file "_F_0808707C.S"
.thumb
    push	{r4, lr}
    ldr	r4, =CardListScreen
    ldr	r1, =0x00001818
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #2
    beq	.L_skip
    cmp	r0, #2
    bgt	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #4
    beq	.L_skip_5
    cmp	r0, #9
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    movs	r0, #35
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080B2508
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip_6:
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080B2508
    ldr	r0, =0x0000180C
    add	r1, r4, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop
    .ltorg
.L_skip_7:
    movs	r0, #2
    bl	F_080E6D88
    b	.L_loop
.L_skip:
    movs	r0, #22
    b	.L_skip_8
.L_skip_5:
    movs	r0, #29
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080B2508
    movs	r0, #19
.L_skip_8:
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080B2508
    movs	r0, #2
    bl	F_080E6D88
    b	.L_loop
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
