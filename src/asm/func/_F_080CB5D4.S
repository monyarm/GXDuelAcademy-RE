.file "_F_080CB5D4.S"
.thumb
    movs	r1, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r2, =0x00004CE8
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    cmp	r0, #2
    bhi	.L_skip
    movs	r1, #230
.L_skip:
    add	r0, r1, #0
    bx	lr
    .ltorg
