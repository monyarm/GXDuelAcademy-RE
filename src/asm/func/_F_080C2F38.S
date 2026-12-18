.file "_F_080C2F38.S"
.thumb
F_080C2F38:
    lsl	r0, r0, #16
    movs	r3, #42
    cmp	r0, #0
    beq	.L_skip
    movs	r3, #84
.L_skip:
    ldr	r1, =REG_WIN0H
    movs	r2, #225
    lsl	r2, r2, #6
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r2, =REG_WIN0V
    add	r0, r3, #6
    lsl	r1, r3, #8
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_WINOUT
    movs	r0, #63
    strh	r0, [r1, #0]
    sub	r1, #2
    movs	r0, #47
    strh	r0, [r1, #0]
    sub	r2, #68
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
