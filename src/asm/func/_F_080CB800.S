.file "_F_080CB800.S"
.thumb
F_080CB800:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r0, r1, #28
    cmp	r0, #2
    bhi	.L_skip
    ldr	r1, =0x00000109
    b	.L_skip_2
    .ltorg
.L_skip:
    lsr	r0, r1, #28
    ldr	r1, =0x00000113
    cmp	r0, #10
    bhi	.L_skip_2
    sub	r1, #5
.L_skip_2:
    add	r0, r1, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
