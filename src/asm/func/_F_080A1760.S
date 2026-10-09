.file "_F_080A1760.S"
.thumb
    ldr	r0, =0x04000048
    ldr	r1, =0x00003F3F
    add	r3, r1, #0
    strh	r3, [r0, #0]
    add	r0, #2
    strh	r3, [r0, #0]
    ldr	r1, =0x04000040
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #160
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =0x04000050
    strh	r3, [r0, #0]
    ldr	r1, =0x04000054
    movs	r0, #0
    strh	r0, [r1, #0]
    bx	lr
    .ltorg
