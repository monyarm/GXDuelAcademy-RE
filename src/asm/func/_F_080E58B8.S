.file "_F_080E58B8.S"
.thumb
F_080E58B8:
    push	{r4, r5, r6, r7, lr}
    add	r6, r1, #0
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r7, =BaseMemoryAddr
    sub	r1, r2, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r5, r0, #2
    add	r4, r5, r7
    ldrh	r1, [r4, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #2
    ldrb	r1, [r4, #4]
    orr	r0, r1
    strb	r0, [r4, #4]
    add	r0, r2, #0
    bl	F_0800F898
    add	r1, r7, #0
    add	r1, #8
    add	r1, r5, r1
    str	r0, [r1, #0]
.L_skip:
    ldrh	r2, [r4, #4]
    lsl	r1, r2, #21
    lsr	r0, r1, #24
    add	r0, r0, r6
    cmp	r0, #254
    bgt	.L_skip_2
    lsr	r0, r1, #24
    add	r0, r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #21
    ldr	r1, =0xFFFFF807
    and	r1, r2
    orr	r1, r0
    strh	r1, [r4, #4]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =0xFFFFF807
    and	r0, r2
    movs	r2, #254
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #4]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
