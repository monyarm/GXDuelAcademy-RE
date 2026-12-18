.file "_F_080CB314.S"
.thumb
F_080CB314:
    movs	r2, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r3, =0x00004CE8
    add	r1, r0, r3
    ldrb	r1, [r1, #0]
    lsl	r3, r1, #26
    ldr	r1, =0x00004D1C
    add	r0, r0, r1
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip
    ldr	r2, =0x0000012F
.L_skip:
    cmp	r2, #0
    bne	.L_skip_2
    lsr	r0, r3, #28
    cmp	r0, #2
    bhi	.L_skip_3
    movs	r2, #70
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    lsr	r0, r3, #28
    movs	r2, #82
    cmp	r0, #10
    bhi	.L_skip_2
    movs	r2, #76
.L_skip_2:
    add	r0, r2, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
