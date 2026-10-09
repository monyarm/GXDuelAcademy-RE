.file "_F_080A6224.S"
.thumb
    push	{r4, r5, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #1
    bne	.L_skip
    lsl	r0, r0, #1
    ldr	r1, =0x05000200
    b	.L_skip_2
    .ltorg
.L_skip:
    lsl	r0, r0, #1
    movs	r1, #160
    lsl	r1, r1, #19
.L_skip_2:
    add	r3, r0, r1
    movs	r4, #0
    movs	r5, #31
.L_loop:
    add	r0, r4, #0
    and	r0, r5
    lsl	r1, r0, #10
    lsl	r2, r0, #5
    orr	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
    add	r3, #2
    add	r4, #1
    cmp	r4, #31
    bls	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
