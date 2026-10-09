.file "_F_0800DC84.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    movs	r6, #1
    neg	r6, r6
    movs	r5, #0
    ldr	r4, =D_097D94A0
    movs	r7, #1
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    add	r0, r7, #0
    ldrh	r1, [r4, #0]
    lsl	r0, r1
    bic	r6, r0
    add	r4, #2
    add	r5, #1
.L_skip:
    bl	F_0800DB40
    cmp	r5, r0
    blt	.L_loop
    add	r0, r6, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
