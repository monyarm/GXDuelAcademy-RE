.file "_F_080BE9C0.S"
.thumb
    ldr	r1, =VRAM + 0x181E
    movs	r3, #0
    movs	r2, #19
.L_loop_2:
    movs	r0, #14
.L_loop:
    strh	r3, [r1, #0]
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop
    add	r1, #34
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_2
    ldr	r1, =VRAM + 0x1800
    movs	r2, #0
    movs	r3, #2
.L_loop_4:
    add	r2, #1
    movs	r0, #14
.L_loop_3:
    strh	r3, [r1, #0]
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop_3
    add	r1, #34
    cmp	r2, #19
    ble	.L_loop_4
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
