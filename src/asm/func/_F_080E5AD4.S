.file "_F_080E5AD4.S"
.thumb
F_080E5AD4:
    push	{r4, r5, r6, r7, lr}
    add	r2, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    cmp	r2, #7
    bhi	.L_skip
    movs	r6, #0
    ldr	r7, =BaseMemoryAddr
    lsl	r0, r2, #3
    add	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r7
    ldr	r1, =0x00004B08
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #25
    movs	r3, #0
    cmp	r4, #0
    beq	.L_skip_2
    movs	r0, #198
    add	r1, r2, #0
    mul	r1, r0
    ldr	r2, =UnkRam_02003858 - BaseMemoryAddr
    add	r0, r7, r2
    add	r1, r1, r0
    add	r2, r4, #0
.L_loop:
    ldrh	r0, [r1, #0]
    cmp	r0, r5
    bne	.L_skip_3
    add	r3, #1
.L_skip_3:
    add	r1, #2
    add	r6, #1
    lsr	r0, r2, #25
    cmp	r6, r0
    blt	.L_loop
.L_skip_2:
    add	r0, r3, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r2, #0
    add	r1, r5, #0
    bl	F_080E5A74
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
