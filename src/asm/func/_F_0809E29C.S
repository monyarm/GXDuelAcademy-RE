.file "_F_0809E29C.S"
.thumb
F_0809E29C:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r0, #20
    b	.L_return
.L_skip:
    movs	r0, #17
    b	.L_return
.L_skip_5:
    movs	r0, #11
    b	.L_return
.L_skip_4:
    movs	r0, #8
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
