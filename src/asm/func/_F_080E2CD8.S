.file "_F_080E2CD8.S"
.thumb
F_080E2CD8:
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r2, =SysState
    movs	r3, #222
    lsl	r3, r3, #1
    add	r2, r2, r3
    ldr	r2, [r2, #0]
    lsr	r0, r0, #11
    add	r2, r2, r0
    strh	r1, [r2, #6]
    movs	r0, #0
    strh	r0, [r2, #14]
    strh	r0, [r2, #22]
    strh	r1, [r2, #30]
    bx	lr
    .ltorg
