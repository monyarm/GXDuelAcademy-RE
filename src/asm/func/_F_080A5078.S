.file "_F_080A5078.S"
.thumb
F_080A5078:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    add	r1, r3, #0
    add	r1, #86
    ldrh	r0, [r1, #0]
    add	r0, #16
    movs	r2, #0
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #20
    movs	r1, #255
    and	r0, r1
    add	r1, r3, #0
    add	r1, #82
    strh	r0, [r1, #0]
    add	r0, r3, #0
    add	r0, #84
    strh	r2, [r0, #0]
    movs	r2, #0
    ldrsh	r0, [r1, r2]
    add	r0, #240
    movs	r1, #255
    and	r0, r1
    asr	r4, r0, #3
    add	r0, r3, #0
    add	r0, #80
    ldrh	r1, [r0, #0]
    cmp	r4, r1
    bne	.L_return
    add	r5, r0, #0
.L_loop:
    bl	F_080A5014
    ldrh	r2, [r5, #0]
    cmp	r4, r2
    beq	.L_loop
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
