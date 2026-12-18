.file "_F_080D9938.S"
.thumb
F_080D9938:
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsr	r0, r0, #15
    ldr	r3, =VRAM + 0x1000
    add	r2, r0, r3
    cmp	r1, #0
    beq	.L_return
    movs	r3, #186
.L_loop:
    strh	r3, [r2, #0]
    add	r0, r2, #0
    add	r0, #64
    strh	r3, [r0, #0]
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop
.L_return:
    bx	lr
    .ltorg
