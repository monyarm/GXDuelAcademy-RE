.file "_F_080DDD10.S"
.thumb
    ldr	r3, =0x04000208
    movs	r0, #0
    strh	r0, [r3, #0]
    ldr	r2, =0x04000200
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FF3F
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =0x03000270
    ldr	r0, [r2, #4]
    movs	r1, #0
    str	r1, [r0, #0]
    ldr	r0, [r2, #0]
    str	r1, [r0, #0]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldr	r1, =0x04000128
    movs	r2, #128
    lsl	r2, r2, #6
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #218
    movs	r0, #192
    strh	r0, [r1, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
