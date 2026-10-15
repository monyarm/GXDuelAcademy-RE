.file "_F_080A83B8.S"
.thumb
    push	{r4, lr}
    add	r2, r0, #0
    movs	r0, #0
    ldrsb	r0, [r2, r0]
    cmp	r0, #0
    blt	.L_skip
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #8
    b	.L_return
.L_skip:
    ldrb	r0, [r2, #0]
    lsl	r1, r0, #8
    ldrb	r2, [r2, #1]
    orr	r1, r2
    ldr	r0, =0x0000EFFF
    cmp	r1, r0
    bls	.L_skip_2
    ldr	r4, =font_codes
    add	r0, r1, #0
    bl	F_080DE640
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
.L_skip_2:
    add	r0, r1, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
