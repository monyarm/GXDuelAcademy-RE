.file "_F_080E2584.S"
.thumb
    ldr	r2, =0x03000040
    movs	r0, #248
    lsl	r0, r0, #1
    add	r2, r2, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #31
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =0x04000050
    ldr	r3, =0x00003FBF
    add	r1, r3, #0
    strh	r1, [r2, #0]
    ldr	r1, =0x04000054
    lsl	r0, r0, #26
    lsr	r0, r0, #26
    strh	r0, [r1, #0]
    bx	lr
    .ltorg
