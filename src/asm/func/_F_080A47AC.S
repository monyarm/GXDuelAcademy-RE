.file "_F_080A47AC.S"
.thumb
F_080A47AC:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    add	r5, r0, #0
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    ldr	r2, =0x00050005
    movs	r0, #128
    lsl	r0, r0, #6
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r3, #0
    bl	F_080A8194
    add	r7, r0, #0
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r0, r5
    bls	.L_skip
    add	r0, r5, #0
.L_skip:
    add	r5, r0, #0
    lsl	r4, r5, #1
    movs	r1, #159
    lsl	r1, r1, #2
    add	r0, r6, r1
    add	r0, r0, r4
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    movs	r1, #32
    movs	r2, #1
    bl	F_080A6038
    lsl	r0, r5, #4
    ldr	r1, =0x00000484
    add	r0, r0, r1
    add	r0, r6, r0
    ldr	r1, =table_17D7124
    add	r4, r4, r1
    ldrh	r4, [r4, #0]
    lsr	r2, r4, #1
    add	r1, r7, #0
    bl	F_080A8360
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
