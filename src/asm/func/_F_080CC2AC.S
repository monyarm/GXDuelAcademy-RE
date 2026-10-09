.file "_F_080CC2AC.S"
.thumb
    push	{r4, lr}
    movs	r2, #0
    ldr	r0, =BaseMemoryAddr
    movs	r3, #3
    ldr	r4, =0x00004E9C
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
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
