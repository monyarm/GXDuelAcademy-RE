.file "_F_080843B8.S"
.thumb
F_080843B8:
    push	{lr}
    ldr	r0, =UnkRam_0202B4D0
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    ble	.L_skip_2
    cmp	r0, #2
    beq	.L_skip_3
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #1
    bl	F_080E2634
    b	.L_skip_4
.L_skip_3:
    movs	r0, #1
    bl	F_080E271C
.L_skip_4:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
