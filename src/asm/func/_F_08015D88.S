.file "_F_08015D88.S"
.thumb
F_08015D88:
    push	{r4, r5, lr}
    add	r3, r0, #0
    movs	r1, #0
    ldr	r2, =UnkRam_020214E0
    ldr	r4, =UnkRam_02022244 - UnkRam_020214E0
    add	r0, r2, r4
    ldrb	r0, [r0, #0]
    cmp	r1, r0
    bge	.L_skip
    ldr	r5, =0x00000964
    add	r4, r2, r5
    add	r2, r0, #0
.L_loop:
    add	r0, r1, r4
    ldrb	r0, [r0, #0]
    cmp	r0, r3
    bne	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    add	r1, #1
    cmp	r1, r2
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
