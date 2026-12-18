.file "_F_0809E2D8.S"
.thumb
F_0809E2D8:
    ldr	r1, =REG_WIN0H
    ldr	r2, =0x000004EC
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r3, =0x00005C9C
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00003F1F
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BLDY
    movs	r0, #6
    strh	r0, [r1, #0]
    sub	r1, #4
    ldr	r2, =0x00003FC8
    add	r0, r2, #0
    strh	r0, [r1, #0]
    bx	lr
    .ltorg
