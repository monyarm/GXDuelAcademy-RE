.file "_F_080A157C.S"
.thumb
F_080A157C:
    ldr	r1, =REG_WININ
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00003F1F
    add	r0, r3, #0
    strh	r0, [r1, #0]
    sub	r1, #10
    ldr	r2, =0x00007878
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r3, =0x000088A0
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
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003FC8
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r1, =UnkRam_03002EC0
    movs	r0, #20
    strh	r0, [r1, #38]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
