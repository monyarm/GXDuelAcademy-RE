.file "_F_080C956C.S"
.thumb
    add	r2, r0, #0
    lsl	r1, r1, #22
    movs	r0, #180
    lsl	r0, r0, #15
    add	r1, r1, r0
    lsr	r0, r1, #16
    movs	r3, #63
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
