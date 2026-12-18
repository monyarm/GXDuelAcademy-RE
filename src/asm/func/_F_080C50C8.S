.file "_F_080C50C8.S"
.thumb
F_080C50C8:
    push	{lr}
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #2
    movs	r1, #14
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    cmp	r3, #7
    bls	.L_skip
    movs	r0, #14
    sub	r0, r0, r3
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip:
    ldr	r2, =OBJ_PLTT + 0x1DE
    ldr	r1, =D_097F34D8
    lsl	r0, r3, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #0]
    pop	{r0}
    bx	r0
    .ltorg
