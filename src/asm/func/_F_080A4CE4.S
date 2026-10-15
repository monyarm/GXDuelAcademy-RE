.file "_F_080A4CE4.S"
.thumb
    push	{lr}
    movs	r1, #192
    lsl	r1, r1, #19
    movs	r0, #0
    movs	r2, #0
.L_loop:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #15
    bls	.L_loop
    ldr	r1, =VRAM + 0x4000
    movs	r0, #0
    movs	r2, #0
.L_loop_2:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #31
    bls	.L_loop_2
    bl	F_080A4C98
    pop	{r0}
    bx	r0
    .ltorg
