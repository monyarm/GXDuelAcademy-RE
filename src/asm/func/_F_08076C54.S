.file "_F_08076C54.S"
.thumb
F_08076C54:
    push	{r4, r5, r6, lr}
    movs	r5, #0
    bl	F_08076660
.L_loop:
    movs	r6, #1
    cmp	r5, #1
    beq	.L_skip
    cmp	r5, #1
    bgt	.L_skip_2
    cmp	r5, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_2:
    cmp	r5, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r4, #1
    b	.L_skip_6
.L_skip:
    movs	r4, #2
    b	.L_skip_6
.L_skip_5:
    movs	r4, #3
    b	.L_skip_6
.L_skip_4:
    movs	r0, #255
    b	.L_return
.L_skip_6:
    movs	r0, #1
    movs	r1, #1
    add	r2, r4, #0
    bl	F_0807685C
    add	r2, r0, #0
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    cmp	r0, #255
    bne	.L_skip_7
    movs	r6, #0
.L_skip_7:
    ldr	r1, =UnkRam_0201A550
    lsr	r0, r2, #16
    ldrh	r1, [r1, #2]
    cmp	r1, r0
    bls	.L_skip_8
    movs	r0, #1
    movs	r1, #1
    add	r2, r4, #0
    bl	F_08076A7C
    add	r2, r0, #0
.L_skip_8:
    lsl	r0, r2, #16
    lsr	r4, r0, #16
    cmp	r4, #255
    bne	.L_skip_9
    movs	r6, #0
    bl	JustReturnsToo
.L_skip_9:
    cmp	r6, #0
    bne	.L_skip_10
    add	r5, #1
    b	.L_loop
    .ltorg
.L_skip_10:
    add	r0, r4, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
