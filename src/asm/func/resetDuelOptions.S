.file "resetDuelOptions.S"
.thumb
ResetDuelOptions:
    ldr	r0, =UnkRam_02020630
    movs	r3, #0
    ldr	r1, =0x0001DB04
    add	r2, r0, r1
    movs	r1, #20
.L_loop:
    strh	r3, [r2, #0]
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop
    movs	r2, #210
    lsl	r2, r2, #2
    add	r0, r0, r2
    str	r1, [r0, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
