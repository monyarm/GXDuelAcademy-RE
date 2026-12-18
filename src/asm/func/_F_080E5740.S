.file "_F_080E5740.S"
.thumb
F_080E5740:
    ldr	r2, =SysState
    ldr	r1, [r2, #0]
    ldr	r0, =RAND_MULTIPLIER
    mul	r0, r1
    ldr	r1, =RAND_INCREMENT
    add	r0, r0, r1
    lsl	r1, r0, #16
    lsr	r0, r0, #16
    orr	r0, r1
    str	r0, [r2, #0]
    lsl	r0, r0, #1
    lsr	r0, r0, #17
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
