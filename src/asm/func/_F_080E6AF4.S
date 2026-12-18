.file "_F_080E6AF4.S"
.thumb
F_080E6AF4:
    push	{lr}
    movs	r1, #0
    ldr	r0, =BaseMemoryAddr
    movs	r2, #0
    ldr	r3, =0x00005B08
    add	r0, r0, r3
.L_loop:
    strh	r2, [r0, #0]
    add	r0, #2
    add	r1, #1
    cmp	r1, #11
    bls	.L_loop
    bl	F_080E6EF8
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
