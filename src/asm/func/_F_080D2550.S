.file "_F_080D2550.S"
.thumb
    movs	r3, #0
    ldr	r0, =0x0203B540
    add	r2, r0, #6
    movs	r1, #47
.L_loop:
    ldrh	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip
    add	r0, r3, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip:
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    add	r0, r3, #0
    bx	lr
    .ltorg
