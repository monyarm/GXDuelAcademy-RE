.file "_F_080CB494.S"
.thumb
F_080CB494:
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r3, #0
    ldr	r2, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r1, r1, #28
    lsl	r0, r0, #30
    cmp	r0, #0
    bne	.L_skip
    ldr	r5, =0x00006108
    add	r0, r2, r5
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    cmp	r0, #2
    bls	.L_skip
    add	r5, #4
    add	r0, r2, r5
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    cmp	r0, #2
    bls	.L_skip
    add	r5, #4
    add	r0, r2, r5
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    cmp	r0, #2
    bls	.L_skip
    add	r5, #4
    add	r0, r2, r5
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    cmp	r0, #4
    bls	.L_skip
    cmp	r4, #21
    bne	.L_skip
    ldr	r3, =0x00000262
.L_skip:
    cmp	r3, #0
    bne	.L_skip_2
    movs	r3, #170
    cmp	r1, #2
    bls	.L_skip_2
    movs	r3, #182
    cmp	r1, #10
    bhi	.L_skip_2
    movs	r3, #176
.L_skip_2:
    add	r0, r3, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
