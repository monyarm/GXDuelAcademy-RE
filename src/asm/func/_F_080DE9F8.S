.file "_F_080DE9F8.S"
.thumb
F_080DE9F8:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r4, =font_codes
    bl	F_080DE640
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00008169
    cmp	r1, r0
    beq	.L_skip
    add	r0, #12
    cmp	r1, r0
    bne	.L_skip_2
.L_skip:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
