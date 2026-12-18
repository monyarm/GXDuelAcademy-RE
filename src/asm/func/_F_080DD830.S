.file "_F_080DD830.S"
.thumb
F_080DD830:
    add	r1, r0, #0
    ldr	r0, =RAND_MULTIPLIER
    mul	r0, r1
    ldr	r1, =RAND_INCREMENT
    add	r0, r0, r1
    lsl	r1, r1, #16
    lsr	r0, r0, #16
    orr	r0, r1
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
