.file "_F_08079B1C.S"
.thumb
    push	{lr}
    add	r3, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =UnkRam_0202048C
    movs	r0, #0
    add	r1, r3, #0
    bl	F_0803123C
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =UnkRam_020204A4
    add	r1, r3, #0
    bl	F_08031540
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
    add	r1, r3, #0
    bl	F_08031070
.L_skip_2:
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #0
    b	.L_return
.L_skip_4:
    movs	r0, #128
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
