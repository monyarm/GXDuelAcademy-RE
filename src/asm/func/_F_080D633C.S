.file "_F_080D633C.S"
.thumb
F_080D633C:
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
    ldr	r2, =OBJ_PLTT + 0x102
    ldr	r1, =D_097F3818
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    strh	r0, [r2, #0]
    lsr	r0, r0, #16
    strh	r0, [r2, #2]
    pop	{r0}
    bx	r0
    .ltorg
