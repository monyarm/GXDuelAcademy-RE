.file "_F_080CB7B4.S"
.thumb
    movs	r2, #0
    ldr	r3, =BaseMemoryAddr
    ldr	r0, =0x00004DC4
    add	r1, r3, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r2, =0x0000013D
.L_skip:
    cmp	r2, #0
    bne	.L_skip_2
    ldr	r1, =0x00004CE8
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r0, r1, #28
    cmp	r0, #2
    bhi	.L_skip_3
    movs	r2, #210
    lsl	r2, r2, #1
    b	.L_skip_2
    .ltorg
.L_skip_3:
    lsr	r0, r1, #28
    cmp	r0, #10
    bhi	.L_skip_2
    movs	r2, #130
    lsl	r2, r2, #1
.L_skip_2:
    add	r0, r2, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
