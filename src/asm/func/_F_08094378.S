.file "_F_08094378.S"
.thumb
    ldr	r0, =0x04000006
    ldrh	r0, [r0, #0]
    sub	r0, #23
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #80
    bhi	F_080943A8
    ldr	r2, =0x04000008
    ldrh	r0, [r2, #0]
    movs	r1, #3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =0x04000010
    ldr	r0, =0x02028160
    ldrh	r0, [r0, #14]
    b	F_080943B6
    .ltorg
F_080943A8:
    ldr	r2, =0x04000008
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFC
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =0x04000010
    movs	r0, #0
F_080943B6:
    strh	r0, [r1, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
