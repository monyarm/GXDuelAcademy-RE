.file "_F_08001958.S"
.thumb
F_08001958:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    cmp	r1, #0
    beq	.L_return
    ldrh	r0, [r1, #4]
    cmp	r2, r0
    bcs	.L_return
    movs	r0, #172
    mul	r0, r2
    add	r0, r0, r1
    add	r2, r0, #0
    add	r2, #182
    ldrb	r1, [r2, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    movs	r0, #2
    orr	r0, r1
    strb	r0, [r2, #0]
.L_return:
    bx	lr
    .ltorg
