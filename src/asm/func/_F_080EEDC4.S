.file "_F_080EEDC4.S"
.thumb
F_080EEDC4:
    push	{r4, r5, lr}
    ldr	r0, =UnkRam_03000EE8
    movs	r1, #12
    ldr	r3, =UnkRam_0300100C
    ldr	r4, =F_080F1D38 + 0x40
    ldr	r5, =UnkRam_030006C8
    movs	r2, #0
.L_loop:
    strb	r2, [r0, #14]
    strh	r2, [r0, #12]
    add	r0, #24
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop
    add	r0, r3, #0
    movs	r2, #0
.L_loop_2:
    strb	r2, [r0, #0]
    add	r0, #1
    add	r1, #1
    cmp	r1, #63
    bls	.L_loop_2
    ldr	r1, =REG_DMA3SAD
    str	r4, [r1, #0]
    str	r5, [r1, #4]
    ldr	r0, =0x84000120
    str	r0, [r1, #8]
    ldr	r0, [r1, #8]
    ldr	r0, [r1, #8]
    movs	r2, #128
    lsl	r2, r2, #24
    cmp	r0, #0
    bge	.L_return
.L_loop_3:
    ldr	r0, [r1, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_loop_3
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
