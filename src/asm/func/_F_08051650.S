.file "_F_08051650.S"
.thumb
F_08051650:
    add	r3, r0, #0
    lsl	r1, r1, #24
    lsr	r2, r1, #24
    cmp	r3, #0
    beq	.L_return
    ldrb	r0, [r3, #8]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    add	r0, r3, #0
    add	r0, #9
    add	r0, r0, r1
    strb	r2, [r0, #0]
    ldrb	r2, [r3, #8]
    lsl	r1, r2, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #8]
.L_return:
    bx	lr
