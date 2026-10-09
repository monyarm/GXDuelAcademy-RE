.file "_F_080C27A8.S"
.thumb
    push	{r4, lr}
    ldr	r0, =0x03000040
    movs	r1, #164
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #64
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_080C21A4
.L_skip:
    movs	r0, #128
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	F_080C21EC
.L_skip_2:
    movs	r0, #3
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #1
    movs	r1, #1
    bl	F_080C222C
    movs	r0, #6
    bl	F_080C20DC
    bl	F_08001E28
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #2
    bl	F_080E6D88
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
