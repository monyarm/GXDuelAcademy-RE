.file "_F_080B72D4.S"
.thumb
    add	r2, r0, #0
    add	r0, r1, #0
    cmp	r0, #0
    bne	.L_return
    cmp	r2, #11
    bhi	.L_skip
    ldr	r1, =D_097EF8AC
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
    .ltorg
