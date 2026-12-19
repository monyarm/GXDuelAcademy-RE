.file "_F_080D7354.S"
.thumb
F_080D7354:
    push	{r4, lr}
    sub	sp, #8
    add	r4, r0, #0
    ldr	r2, =0x00001030
    movs	r0, #154
    movs	r1, #64
    bl	AddOamEntry
    ldr	r0, =0x000400DF
    movs	r1, #128
    lsl	r1, r1, #7
    ldr	r2, =0x0000101A
    bl	AddOamEntry
    ldr	r0, =MaxInt
    cmp	r4, r0
    bls	.L_skip
    add	r4, r0, #0
.L_skip:
    movs	r0, #0
    str	r0, [sp, #0]
    movs	r0, #1
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r1, #224
    movs	r2, #4
    movs	r3, #8
    bl	F_080D72D0
    add	sp, #8
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
