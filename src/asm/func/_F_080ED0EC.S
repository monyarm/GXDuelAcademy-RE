.file "_F_080ED0EC.S"
.thumb
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =UnkRam_03002F10
    ldr	r1, [r0, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    ldrh	r2, [r1, #12]
    orr	r0, r2
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =UnkRam_03002F10
    ldr	r1, [r0, #0]
    ldr	r0, =0x0000FCFF
    ldrh	r2, [r1, #12]
    and	r0, r2
.L_skip_2:
    strh	r0, [r1, #12]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
