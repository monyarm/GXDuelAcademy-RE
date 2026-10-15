.file "_F_08099340.S"
.thumb
    push	{lr}
    bl	BgResetOffsets
    ldr	r0, =DuelFieldState
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #29
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    bl	F_0807CA38
    b	.L_return
.L_skip:
    bl	F_0807AACC
    b	.L_return
.L_skip_4:
    bl	F_0807F1C8
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
