.file "_F_080D9920.S"
.thumb
    ldr	r1, =VRAM + 0x1300
    movs	r2, #186
    movs	r0, #255
.L_loop:
    strh	r2, [r1, #0]
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
