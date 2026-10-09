.file "_F_080AA048.S"
.thumb
    push	{lr}
    ldr	r2, =0x0202B0C0
    movs	r0, #240
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #112
    bne	.L_skip
    add	r0, r2, #0
    add	r0, #24
    movs	r1, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r1, [r2, #0]
    lsl	r0, r1, #21
    lsr	r0, r0, #28
    ldr	r1, =0x0000FFF7
    asr	r1, r0
    movs	r0, #1
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_3
    add	r0, r2, #0
    add	r0, #24
    movs	r1, #1
.L_skip_2:
    movs	r2, #0
    bl	F_080E46C0
    b	.L_return
    .ltorg
.L_skip_3:
    add	r0, r2, #0
    add	r0, #24
    movs	r1, #0
    movs	r2, #0
    bl	F_080E46C0
.L_return:
    pop	{r0}
    bx	r0
