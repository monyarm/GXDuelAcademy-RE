.file "stringLength.S"
.thumb
StringLength:
    add	r1, r0, #0
    movs	r2, #0
    b	.L_skip
.L_loop:
    add	r2, #1
    add	r1, #1
.L_skip:
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_loop
    add	r0, r2, #0
    bx	lr
