.file "_F_080CB50C.S"
.thumb
F_080CB50C:
    push	{r4, lr}
    movs	r3, #0
    ldr	r2, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r1, r1, #28
    lsl	r0, r0, #30
    lsr	r4, r0, #30
    ldr	r0, =0x00004D64
    add	r2, r2, r0
    movs	r0, #4
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r3, =0x00000135
.L_skip:
    cmp	r3, #0
    bne	.L_skip_2
    cmp	r4, #1
    bhi	.L_skip_3
    cmp	r1, #13
    bne	.L_skip_3
    ldr	r3, =0x0000022D
.L_skip_3:
    cmp	r3, #0
    bne	.L_skip_2
    movs	r3, #190
    cmp	r1, #2
    bls	.L_skip_2
    movs	r3, #202
    cmp	r1, #10
    bhi	.L_skip_2
    movs	r3, #196
.L_skip_2:
    add	r0, r3, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
