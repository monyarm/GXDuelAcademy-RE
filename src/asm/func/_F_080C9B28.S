.file "_F_080C9B28.S"
.thumb
    push	{lr}
    ldr	r0, =TimedDuelScreen
    ldrb	r0, [r0, #12]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r0, #4
    beq	.L_skip_4
    cmp	r0, #5
    bne	.L_return
.L_skip_3:
    movs	r0, #0
    bl	F_080C9A50
    b	.L_return
.L_skip:
    movs	r0, #1
    bl	F_080C9A50
    b	.L_return
.L_skip_4:
    movs	r0, #1
    bl	F_080C9AB4
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
