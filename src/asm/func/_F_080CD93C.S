.file "_F_080CD93C.S"
.thumb
F_080CD93C:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r0, r1, #28
    cmp	r0, #2
    bhi	.L_skip
    movs	r1, #115
    b	.L_skip_2
    .ltorg
.L_skip:
    lsr	r0, r1, #28
    movs	r1, #127
    cmp	r0, #10
    bhi	.L_skip_2
    movs	r1, #121
.L_skip_2:
    add	r0, r1, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
