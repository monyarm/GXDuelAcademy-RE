.file "_F_080D785C.S"
.thumb
F_080D785C:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #2
    movs	r1, #14
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #7
    bls	.L_skip
    movs	r0, #14
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip:
    movs	r3, #0
    ldr	r1, =D_097F3848
    lsl	r0, r2, #1
    add	r2, r0, r1
    ldr	r1, =OBJ_PLTT + 0x82
    movs	r4, #0
.L_loop:
    cmp	r3, r5
    bne	.L_skip_2
    ldrh	r0, [r2, #0]
    strh	r0, [r1, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    strh	r4, [r1, #0]
.L_skip_3:
    add	r1, #96
    add	r3, #1
    cmp	r3, #3
    ble	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
