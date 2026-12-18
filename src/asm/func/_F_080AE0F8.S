.file "_F_080AE0F8.S"
.thumb
F_080AE0F8:
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #1
    and	r1, r0
    movs	r2, #160
    lsl	r2, r2, #19
    cmp	r1, #0
    beq	.L_skip
    ldr	r1, =0x0000043F
    add	r0, r1, #0
    strh	r0, [r2, #4]
    ldr	r1, =0x00007826
    add	r0, r1, #0
    strh	r0, [r2, #6]
    ldr	r1, =0x00002BC2
    add	r0, r1, #0
    strh	r0, [r2, #8]
    b	.L_return
    .ltorg
.L_skip:
    strh	r1, [r2, #4]
    strh	r1, [r2, #6]
    strh	r1, [r2, #8]
.L_return:
    bx	lr
