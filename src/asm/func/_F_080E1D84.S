.file "_F_080E1D84.S"
.thumb
F_080E1D84:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    add	r3, r2, #0
    cmp	r3, #255
    ble	.L_skip
    ldr	r1, =REG_DMA3SAD
    movs	r6, #128
    lsl	r6, r6, #1
    ldr	r0, =0x80000080
    mov	ip, r0
    movs	r7, #128
    lsl	r7, r7, #24
.L_loop_2:
    str	r4, [r1, #0]
    str	r5, [r1, #4]
    mov	r0, ip
    str	r0, [r1, #8]
    ldr	r0, [r1, #8]
    ldr	r0, [r1, #8]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_2
    movs	r2, #128
    lsl	r2, r2, #24
.L_loop:
    ldr	r0, [r1, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_loop
.L_skip_2:
    ldr	r0, =0xFFFFFF00
    add	r3, r3, r0
    add	r5, r5, r6
    add	r4, r4, r6
    cmp	r3, #255
    bgt	.L_loop_2
.L_skip:
    cmp	r3, #0
    ble	.L_skip_3
    ldr	r2, =REG_DMA3SAD
    str	r4, [r2, #0]
    str	r5, [r2, #4]
    lsr	r0, r3, #31
    add	r0, r3, r0
    asr	r0, r0, #1
    movs	r1, #128
    lsl	r1, r1, #24
    orr	r0, r1
    str	r0, [r2, #8]
    ldr	r0, [r2, #8]
.L_skip_3:
    ldr	r2, =REG_DMA3SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_return
.L_loop_3:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_3
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
