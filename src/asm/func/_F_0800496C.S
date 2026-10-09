.file "_F_0800496C.S"
.thumb
    push	{lr}
    ldr	r0, =0x03000040
    ldr	r1, =0x0000020A
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #80
    beq	.L_skip
    cmp	r0, #80
    bgt	.L_skip_2
    cmp	r0, #65
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #129
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    bl	F_08006F44
    b	.L_skip_6
.L_skip:
    bl	StateMachineDuelScreen
    b	.L_skip_6
.L_skip_5:
    bl	F_08007A08
.L_skip_6:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
