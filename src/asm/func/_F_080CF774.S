.file "_F_080CF774.S"
.thumb
    push	{lr}
    bl	F_080DC880
    add	r1, r0, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r2, =0x00003844
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, r1
    bls	.L_skip
    add	r1, r0, #0
.L_skip:
    add	r0, r1, #0
    pop	{r1}
    bx	r1
    .ltorg
