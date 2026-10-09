.file "_F_0800F8C4.S"
.thumb
    push	{r4, r5, lr}
    add	r1, r0, #0
    movs	r3, #0
    movs	r4, #1
    ldr	r2, =D_097D94A0
.L_loop:
    add	r0, r4, #0
    ldrh	r5, [r2, #0]
    lsl	r0, r5
    bic	r1, r0
    add	r2, #2
    add	r3, #1
    cmp	r3, #15
    bls	.L_loop
    add	r0, r1, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
