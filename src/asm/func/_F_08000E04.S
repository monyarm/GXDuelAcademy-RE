.file "_F_08000E04.S"
.thumb
F_08000E04:
    ldr	r0, =SysState
    movs	r1, #236
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldrb	r2, [r1, #24]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    cmp	r0, #2
    bhi	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldrb	r0, [r1, #7]
    add	r0, #1
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
