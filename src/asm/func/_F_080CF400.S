.file "_F_080CF400.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    ldr	r0, =0x000002C6
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bhi	.L_skip_2
    sub	r0, #27
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #21
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =0x00000476
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #51
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #50
    bl	F_080E6A78
    b	.L_return
.L_skip_4:
    movs	r0, #51
    bl	F_080E6A78
    b	.L_return
.L_skip:
    movs	r0, #52
    bl	F_080E6A78
    b	.L_return
.L_skip_5:
    movs	r0, #54
    bl	F_080E6A78
    b	.L_return
.L_skip_6:
    movs	r0, #55
    bl	F_080E6A78
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
