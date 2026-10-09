.file "_F_080CC2F8.S"
.thumb
    push	{r4, lr}
    movs	r2, #1
    ldr	r0, =BaseMemoryAddr
    movs	r3, #3
    neg	r3, r3
    ldr	r4, =0x00004EA0
    add	r1, r0, r4
.L_loop:
    add	r0, r3, #0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    add	r1, #4
    add	r2, #1
    cmp	r2, #25
    bls	.L_loop
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
