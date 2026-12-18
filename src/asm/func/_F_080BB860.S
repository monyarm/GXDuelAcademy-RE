.file "_F_080BB860.S"
.thumb
F_080BB860:
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_return
    ldrb	r0, [r0, #8]
    lsl	r0, r0, #1
    ldr	r1, =REG_BG0CNT
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #12
    and	r0, r1
    lsl	r0, r0, #12
    movs	r1, #192
    lsl	r1, r1, #19
    add	r0, r0, r1
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
