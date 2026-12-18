.file "_F_080C2160.S"
.thumb
F_080C2160:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r3, =REG_WIN0H
    lsl	r2, r0, #1
    add	r2, r2, r0
    lsl	r2, r2, #26
    movs	r0, #135
    lsl	r0, r0, #24
    add	r2, r2, r0
    lsr	r2, r2, #16
    movs	r0, #230
    orr	r2, r0
    strh	r2, [r3, #0]
    ldr	r2, =REG_WIN0V
    lsl	r0, r1, #28
    movs	r3, #160
    lsl	r3, r3, #22
    add	r0, r0, r3
    lsr	r0, r0, #24
    lsl	r1, r1, #28
    movs	r3, #192
    lsl	r3, r3, #21
    add	r1, r1, r3
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r2, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
