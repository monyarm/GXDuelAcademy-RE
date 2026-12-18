.file "_F_080A4C98.S"
.thumb
F_080A4C98:
    push	{r4, r5, r6, lr}
    ldr	r1, =VRAM + 0x7040
    movs	r4, #0
    movs	r3, #30
    movs	r6, #20
    movs	r2, #0
    movs	r5, #4
.L_loop_2:
    movs	r0, #0
    cmp	r0, r3
    bcs	.L_skip
.L_loop:
    strh	r4, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, r3
    bcc	.L_loop
.L_skip:
    add	r1, r1, r5
    add	r2, #1
    cmp	r2, r6
    bcc	.L_loop_2
    ldr	r1, =VRAM + 0x7800
    movs	r4, #0
    movs	r2, #0
.L_loop_4:
    movs	r0, #0
    add	r2, #1
.L_loop_3:
    strh	r4, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #31
    bls	.L_loop_3
    cmp	r2, #31
    bls	.L_loop_4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
