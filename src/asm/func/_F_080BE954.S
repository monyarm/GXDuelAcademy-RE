.file "_F_080BE954.S"
.thumb
F_080BE954:
    ldr	r1, =PLTT + 0xC
    ldr	r2, =0x0000294A
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r1, =VRAM + 0x8040
    ldr	r0, =0x00006666
    add	r2, r0, #0
    movs	r0, #15
.L_loop:
    strh	r2, [r1, #0]
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop
    bx	lr
    .ltorg
