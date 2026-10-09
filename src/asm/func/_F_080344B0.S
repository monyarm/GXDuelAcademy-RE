.file "_F_080344B0.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00001452
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bgt	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    ldr	r0, =0x00000BB8
    cmp	r1, r0
    bhi	.L_skip_3
    movs	r0, #0
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return_2:
    bx	lr
