.file "_F_080C4BA4.S"
.thumb
F_080C4BA4:
    push	{r4, r5, lr}
    ldr	r2, =VRAM + 0x10C4
    movs	r0, #165
    lsl	r0, r0, #1
    movs	r1, #0
.L_loop_2:
    add	r5, r2, #0
    add	r5, #64
    add	r4, r1, #1
    movs	r3, #10
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    add	r2, r5, #0
    add	r1, r4, #0
    cmp	r1, #12
    ble	.L_loop_2
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
