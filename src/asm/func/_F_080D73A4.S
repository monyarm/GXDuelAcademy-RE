.file "_F_080D73A4.S"
.thumb
F_080D73A4:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    ldr	r0, =ShopState
    ldr	r4, [r0, #0]
    ldrh	r6, [r0, #4]
    ldr	r0, =0x00100099
    ldr	r2, =0x0000103A
    movs	r1, #64
    bl	AddOamEntry
    ldr	r0, =0x001400DF
    movs	r1, #128
    lsl	r1, r1, #7
    ldr	r2, =0x0000201A
    bl	AddOamEntry
    ldr	r0, =MaxInt
    cmp	r4, r0
    bls	.L_skip
    add	r4, r0, #0
.L_skip:
    movs	r0, #0
    str	r0, [sp, #0]
    movs	r5, #2
    str	r5, [sp, #4]
    add	r0, r4, #0
    movs	r1, #224
    movs	r2, #20
    movs	r3, #8
    bl	F_080D72D0
    ldr	r0, =0x002000B9
    ldr	r2, =0x0000103C
    movs	r1, #64
    bl	AddOamEntry
    movs	r4, #1
    str	r4, [sp, #0]
    str	r5, [sp, #4]
    add	r0, r6, #0
    movs	r1, #214
    movs	r2, #36
    movs	r3, #2
    bl	F_080D72D0
    ldr	r0, =0x002400D7
    ldr	r2, =0x0000103E
    movs	r1, #0
    bl	AddOamEntry
    str	r4, [sp, #0]
    str	r4, [sp, #4]
    movs	r0, #99
    movs	r1, #236
    movs	r2, #36
    movs	r3, #2
    bl	F_080D72D0
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
