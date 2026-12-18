.file "_F_080CB888.S"
.thumb
F_080CB888:
    movs	r2, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r3, =0x00004CE8
    add	r1, r0, r3
    ldrb	r1, [r1, #0]
    lsl	r3, r1, #26
    ldr	r1, =0x00004DE8
    add	r0, r0, r1
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip
    movs	r2, #160
    lsl	r2, r2, #1
.L_skip:
    cmp	r2, #0
    bne	.L_skip_2
    lsr	r0, r3, #28
    cmp	r0, #2
    bhi	.L_skip_3
    movs	r2, #215
    lsl	r2, r2, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    lsr	r0, r3, #28
    movs	r2, #220
    lsl	r2, r2, #1
    cmp	r0, #10
    bhi	.L_skip_2
    sub	r2, #152
.L_skip_2:
    add	r0, r2, #0
    bx	lr
