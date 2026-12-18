.file "_F_080D7190.S"
.thumb
F_080D7190:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r3, =VRAM + 0x1BC6
    movs	r0, #133
    lsl	r0, r0, #2
    movs	r1, #0
    cmp	r6, #0
    bne	.L_skip
    movs	r1, #1
.L_skip:
    lsl	r5, r1, #12
    movs	r4, #1
.L_loop_2:
    movs	r2, #27
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    orr	r1, r5
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r3, #8
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_2
    movs	r0, #147
    lsl	r0, r0, #2
    movs	r1, #0
    cmp	r6, #1
    bne	.L_skip_2
    movs	r1, #1
.L_skip_2:
    movs	r4, #0
    lsl	r5, r1, #12
.L_loop_4:
    add	r4, #1
    movs	r2, #27
.L_loop_3:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    orr	r1, r5
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_3
    add	r3, #8
    cmp	r4, #5
    ble	.L_loop_4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
