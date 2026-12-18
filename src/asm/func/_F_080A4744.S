.file "_F_080A4744.S"
.thumb
F_080A4744:
    push	{r4, r5, lr}
    sub	sp, #4
    add	r4, r0, #0
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    ldr	r2, =0x00050005
    movs	r0, #128
    lsl	r0, r0, #6
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r3, #0
    bl	F_080A8194
    add	r3, r0, #0
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r0, r4
    bls	.L_skip
    add	r0, r4, #0
.L_skip:
    add	r4, r0, #0
    lsl	r0, r4, #4
    ldr	r1, =0x00000484
    add	r0, r0, r1
    add	r0, r5, r0
    ldr	r1, =table_17D7124
    lsl	r2, r4, #1
    add	r1, #8
    add	r2, r2, r1
    ldrh	r2, [r2, #0]
    lsr	r2, r2, #1
    add	r1, r3, #0
    bl	F_080A8360
    add	sp, #4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
