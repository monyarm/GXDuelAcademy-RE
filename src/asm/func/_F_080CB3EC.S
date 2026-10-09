.file "_F_080CB3EC.S"
.thumb
    movs	r2, #0
    ldr	r1, =BaseMemoryAddr
    ldr	r3, =0x00004CE8
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r3, r0, #28
    ldr	r0, =0x00004D34
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r2, =0x00000131
.L_skip:
    cmp	r2, #0
    bne	.L_skip_2
    movs	r2, #110
    cmp	r3, #2
    bls	.L_skip_2
    movs	r2, #122
    cmp	r3, #10
    bhi	.L_skip_2
    movs	r2, #116
.L_skip_2:
    add	r0, r2, #0
    bx	lr
    .ltorg
