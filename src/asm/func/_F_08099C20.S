.file "_F_08099C20.S"
.thumb
F_08099C20:
    push	{lr}
    ldr	r0, =DuelState
    ldr	r0, [r0, #8]
    cmp	r0, #7
    bhi	.L_skip
    ldr	r0, =DuelFieldState
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #29
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    bl	F_0807DC64
    b	.L_skip_7
.L_skip_2:
    bl	F_0807BB34
    b	.L_skip_7
.L_skip_6:
    bl	F_080809C4
    b	.L_skip_7
.L_skip:
    cmp	r0, #8
    bcc	.L_skip_5
    cmp	r0, #9
    bls	.L_skip_8
    cmp	r0, #10
    beq	.L_skip_9
    b	.L_skip_5
.L_skip_8:
    bl	F_0808E964
    b	.L_skip_7
.L_skip_9:
    bl	F_0808E404
.L_skip_7:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip_5:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
