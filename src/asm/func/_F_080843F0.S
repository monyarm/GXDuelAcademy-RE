.file "_F_080843F0.S"
.thumb
    push	{lr}
    movs	r1, #0
    ldr	r0, =UnkRam_0202B4D0
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    bl	F_08084104
    b	.L_skip_6
.L_skip:
    bl	F_080848FC
    b	.L_skip_6
.L_skip_5:
    bl	F_08082A04
.L_skip_6:
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_4:
    add	r0, r1, #0
    pop	{r1}
    bx	r1
