.file "_F_080C4494.S"
.thumb
    ldr	r3, =0x04000208
    movs	r0, #0
    strh	r0, [r3, #0]
    ldr	r2, =0x04000200
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =0x03000000
    movs	r1, #0
    str	r1, [r0, #4]
    movs	r0, #1
    strh	r0, [r3, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r1, [r0, #0]
    add	r0, #80
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    movs	r0, #1
    bx	lr
    .ltorg
