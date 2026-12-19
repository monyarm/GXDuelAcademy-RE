.file "_F_080C2624.S"
.thumb
F_080C2624:
    push	{lr}
    ldr	r2, =PdaScreen
    ldrh	r1, [r2, #18]
    movs	r0, #224
    lsl	r0, r0, #1
    cmp	r1, r0
    bls	.L_skip
    ldr	r1, =REG_WIN0H
    ldr	r3, =0x00008686
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r3, =0x00001828
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r0, #0
    strh	r0, [r2, #18]
    bl	F_080C22F0
    movs	r0, #0
    movs	r1, #6
    movs	r2, #1
    bl	F_08001438
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    add	r0, r1, #6
    strh	r0, [r2, #18]
    movs	r0, #160
    lsl	r0, r0, #2
    ldrh	r2, [r2, #18]
    sub	r1, r0, r2
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip_2
    add	r0, #255
.L_skip_2:
    asr	r0, r0, #8
    lsl	r0, r0, #8
    sub	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    cmp	r3, #128
    bls	.L_skip_3
    movs	r1, #128
    lsl	r1, r1, #1
    add	r0, r3, r1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip_3:
    movs	r0, #144
    lsl	r0, r0, #15
    orr	r3, r0
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r2, =0x0000A74C
    add	r0, r3, #0
    bl	AddOamEntry
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .ltorg
