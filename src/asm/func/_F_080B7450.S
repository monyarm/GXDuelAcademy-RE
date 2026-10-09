.file "_F_080B7450.S"
.thumb
    lsl	r1, r1, #1
    add	r1, r1, r0
    ldrh	r3, [r1, #0]
    lsl	r2, r2, #1
    add	r2, r2, r0
    ldrh	r0, [r2, #0]
    strh	r0, [r1, #0]
    strh	r3, [r2, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
