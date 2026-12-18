.file "_F_080A55B0.S"
.thumb
F_080A55B0:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r4, =VRAM + 0xF280
    movs	r2, #18
    ldrsh	r0, [r1, r2]
    movs	r2, #0
    cmp	r0, #0
    blt	.L_skip
    ldrh	r2, [r1, #18]
.L_skip:
    movs	r3, #20
    ldrsh	r0, [r1, r3]
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r0, r2, #4
    sub	r0, r0, r2
    lsl	r0, r0, #1
    movs	r2, #20
    ldrsh	r1, [r1, r2]
    bl	BiosDiv
    movs	r2, #241
    lsl	r2, r2, #8
    movs	r1, #0
    cmp	r1, r0
    bcs	.L_skip_3
.L_loop:
    strh	r2, [r4, #0]
    add	r4, #2
    add	r1, #1
    cmp	r1, r0
    bcc	.L_loop
.L_skip_3:
    ldr	r2, =0x0000F101
    cmp	r1, #29
    bhi	.L_return
.L_loop_2:
    strh	r2, [r4, #0]
    add	r4, #2
    add	r1, #1
    cmp	r1, #29
    bls	.L_loop_2
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r2, =0x0000F101
    movs	r1, #0
.L_loop_3:
    strh	r2, [r4, #0]
    add	r4, #2
    add	r1, #1
    cmp	r1, #29
    bls	.L_loop_3
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
