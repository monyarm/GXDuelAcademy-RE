.file "_F_080E5A74.S"
.thumb
F_080E5A74:
    push	{r4, r5, r6, r7, lr}
    add	r2, r0, #0
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    cmp	r2, #7
    bhi	.L_skip
    movs	r5, #0
    movs	r4, #0
    ldr	r6, =BaseMemoryAddr
    lsl	r0, r2, #3
    add	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r1, =0x00004B08
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r3, r0, #14
    lsr	r0, r3, #25
    cmp	r5, r0
    bge	.L_skip_2
    movs	r0, #198
    add	r1, r2, #0
    mul	r1, r0
    ldr	r2, =UnkRam_020044B8 - BaseMemoryAddr
    add	r0, r6, r2
    add	r1, r1, r0
    add	r2, r3, #0
.L_loop:
    ldrh	r0, [r1, #0]
    cmp	r0, r7
    bne	.L_skip_3
    add	r5, #1
.L_skip_3:
    add	r1, #2
    add	r4, #1
    lsr	r0, r2, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    add	r0, r5, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
