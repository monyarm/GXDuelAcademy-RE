.file "_F_080E231C.S"
.thumb
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r3, =SysState
    movs	r1, #248
    lsl	r1, r1, #1
    add	r3, r3, r1
    movs	r1, #64
    neg	r1, r1
    ldrb	r2, [r3, #0]
    and	r1, r2
    movs	r2, #31
    orr	r1, r2
    strb	r1, [r3, #0]
    ldr	r2, =REG_BLDCNT
    strh	r0, [r2, #0]
    ldr	r0, =REG_BLDY
    lsl	r1, r1, #26
    lsr	r1, r1, #26
    strh	r1, [r0, #0]
    bx	lr
    .ltorg
