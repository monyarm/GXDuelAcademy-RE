.file "_F_080C22B8.S"
.thumb
F_080C22B8:
    lsl	r0, r0, #16
    movs	r1, #192
    lsl	r1, r1, #10
    and	r1, r0
    lsr	r1, r1, #16
    movs	r2, #0
    ldr	r0, =0x0000025B
    add	r1, r1, r0
.L_loop_2:
    add	r0, r2, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #10
    ldr	r3, =VRAM + 0x1004
    add	r0, r0, r3
    add	r3, r2, #1
    movs	r2, #10
.L_loop:
    strh	r1, [r0, #0]
    add	r0, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r2, r3, #0
    cmp	r2, #8
    ble	.L_loop_2
    bx	lr
    .ltorg
