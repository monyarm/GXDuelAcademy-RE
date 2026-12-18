.file "_F_080A4300.S"
.thumb
F_080A4300:
    push	{r4, r5, lr}
    ldr	r4, =VRAM + 0x7800
    movs	r3, #128
    lsl	r3, r3, #19
    ldrh	r2, [r3, #0]
    ldr	r1, =0x0000FBFF
    and	r1, r2
    strh	r1, [r3, #0]
    movs	r1, #104
    mul	r0, r1
    add	r5, r0, #2
    movs	r1, #192
    lsl	r1, r1, #1
    add	r0, r4, #0
    bl	CallsFastClearMemory
    movs	r0, #192
    lsl	r0, r0, #2
    add	r4, r4, r0
    movs	r1, #12
    movs	r3, #0
.L_loop_4:
    movs	r0, #0
    add	r2, r1, #1
.L_loop:
    strh	r3, [r4, #0]
    add	r4, #2
    add	r0, #1
    cmp	r0, #1
    bls	.L_loop
    cmp	r0, #27
    bhi	.L_skip
.L_loop_2:
    strh	r5, [r4, #0]
    add	r5, #1
    add	r4, #2
    add	r0, #1
    cmp	r0, #27
    bls	.L_loop_2
.L_skip:
    cmp	r0, #31
    bhi	.L_skip_2
    movs	r1, #0
.L_loop_3:
    strh	r1, [r4, #0]
    add	r4, #2
    add	r0, #1
    cmp	r0, #31
    bls	.L_loop_3
.L_skip_2:
    add	r1, r2, #0
    cmp	r1, #15
    bls	.L_loop_4
    add	r0, r4, #0
    movs	r1, #128
    bl	CallsFastClearMemory
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
