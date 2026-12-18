.file "_F_080BEBF0.S"
.thumb
F_080BEBF0:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    movs	r1, #224
    lsl	r1, r1, #11
    and	r1, r0
    lsr	r5, r1, #16
    lsr	r3, r0, #19
    ldr	r4, =TextState
    add	r1, r4, #0
    add	r1, #44
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r2, #0
    lsl	r0, r3, #1
    add	r7, r4, #0
    add	r0, r0, r3
    lsl	r4, r0, #2
    movs	r6, #3
    lsl	r3, r5, #2
    movs	r5, #136
.L_loop:
    asr	r0, r2, #2
    add	r0, r0, r4
    lsl	r0, r0, #6
    ldr	r1, [r7, #0]
    add	r1, r1, r0
    add	r0, r2, #0
    and	r0, r6
    add	r0, r0, r3
    add	r1, r1, r0
    strb	r5, [r1, #0]
    add	r2, #1
    cmp	r2, #47
    ble	.L_loop
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r2, #0
    lsl	r0, r3, #1
    add	r7, r4, #0
    add	r0, r0, r3
    lsl	r4, r0, #2
    movs	r6, #7
    lsl	r3, r5, #3
    movs	r5, #8
.L_loop_2:
    asr	r0, r2, #3
    add	r0, r0, r4
    lsl	r0, r0, #6
    ldr	r1, [r7, #0]
    add	r1, r1, r0
    add	r0, r2, #0
    and	r0, r6
    add	r0, r0, r3
    add	r1, r1, r0
    strb	r5, [r1, #0]
    add	r2, #1
    cmp	r2, #95
    ble	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
