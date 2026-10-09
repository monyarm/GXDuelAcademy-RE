.file "_F_08094378.S"
.thumb
    ldr	r0, =0x04000006
    ldrh	r0, [r0, #0]
    sub	r0, #23
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #80
    .hword 0xD810   @ bhi.n	0x80943a8
    ldr	r2, =0x04000008
    ldrh	r0, [r2, #0]
    movs	r1, #3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =0x04000010
    ldr	r0, =0x02028160
    ldrh	r0, [r0, #14]
    .hword 0xE00E   @ b.n	0x80943b6
    .ltorg
