.file "_F_080D62F0.S"
.thumb
F_080D62F0:
    push	{lr}
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r0, =SysState
    movs	r2, #254
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r0, r0, #16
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
    ldr	r2, =OBJ_PLTT + 0xEE
    ldr	r1, =password_color_ramp
    lsl	r0, r3, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #0]
    pop	{r0}
    bx	r0
    .ltorg
