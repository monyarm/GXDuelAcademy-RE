.file "_F_08002024.S"
.thumb
F_08002024:
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r0, =SysState
    movs	r2, #230
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_return
    ldrh	r0, [r2, #4]
    cmp	r3, r0
    bcs	.L_return
    movs	r0, #172
    mul	r0, r3
    add	r0, #12
    add	r3, r2, r0
    add	r2, r3, #0
    add	r2, #170
    movs	r0, #1
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_return
    strh	r1, [r3, #6]
    lsr	r0, r1, #16
    strh	r0, [r3, #8]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    bx	lr
    .hword 0x0000
    bx	lr
    .hword 0x0000
    bx	lr
    .hword 0x0000
    movs	r0, #1
    bx	lr
    movs	r0, #1
    bx	lr
    movs	r0, #1
    bx	lr
    movs	r0, #1
    bx	lr
    movs	r0, #0
    bx	lr
    movs	r0, #1
    bx	lr
    movs	r0, #1
    bx	lr
    movs	r0, #1
    bx	lr
    movs	r0, #1
    bx	lr
