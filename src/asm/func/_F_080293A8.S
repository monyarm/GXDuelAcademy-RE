.file "_F_080293A8.S"
.thumb
    strb	r0, [r4, #0]
    movs	r0, #1
    b	F_080293C8
    .hword 0x0000
    lsl	r0, r6, #24
    lsl	r2, r0, #8
