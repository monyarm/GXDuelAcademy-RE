.file "_F_080821E4.S"
.thumb
F_080821E4:
    ldr	r0, =UnkRam_0202822C
    ldrb	r1, [r0, #1]
    add	r2, r1, #1
    strb	r2, [r0, #1]
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    cmp	r1, #64
    bhi	.L_skip
    ldr	r2, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r2, r0
    sub	r0, #70
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
.L_skip:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    bx	lr
