.file "_F_080DC4A4.S"
.thumb
F_080DC4A4:
    ldr	r0, =REG_BG2X
    movs	r1, #0
    str	r1, [r0, #0]
    add	r0, #4
    str	r1, [r0, #0]
    sub	r0, #12
    movs	r3, #128
    lsl	r3, r3, #1
    add	r2, r3, #0
    strh	r2, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r2, [r0, #0]
    add	r0, #18
    str	r1, [r0, #0]
    add	r0, #4
    str	r1, [r0, #0]
    sub	r0, #12
    strh	r2, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r2, [r0, #0]
    ldr	r1, =REG_BG0CNT
    movs	r0, #4
    strh	r0, [r1, #0]
    bx	lr
    .ltorg
