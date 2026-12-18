.file "_F_080E95A4.S"
.thumb
F_080E95A4:
    movs	r2, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r3, =0x00005FD4
    add	r1, r0, r3
.L_loop:
    ldrb	r3, [r1, #0]
    lsl	r0, r3, #30
    cmp	r0, #0
    blt	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    add	r1, #4
    add	r2, #1
    cmp	r2, #49
    ble	.L_loop
    movs	r0, #1
.L_return:
    bx	lr
