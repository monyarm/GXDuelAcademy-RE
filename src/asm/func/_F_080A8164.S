.file "_F_080A8164.S"
.thumb
    add	r2, r0, #0
    ldr	r0, =0x03000040
    movs	r1, #234
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_return
    ldr	r0, =0x0000FCFE
    ldrh	r3, [r2, #12]
    and	r0, r3
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #12]
    movs	r0, #127
    strh	r0, [r2, #20]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
