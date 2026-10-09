.file "_F_080138C8.S"
.thumb
    movs	r0, #16
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    ldrb	r2, [r7, #3]
    lsl	r1, r2, #28
    lsr	r0, r1, #28
    cmp	r0, #3
    bls	.L_skip_2
    add	r1, r0, #0
    sub	r1, #2
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r7, #3]
    b	F_08013B40
.L_skip_2:
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r7, #3]
