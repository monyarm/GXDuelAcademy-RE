.file "_F_080110DC.S"
.thumb
F_080110DC:
    push	{r4, r5, lr}
    add	r5, r1, #0
    movs	r4, #32
    movs	r3, #5
    ldr	r1, =PlayerDuelData
    movs	r2, #11
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =0x00005615
    add	r1, r1, r0
.L_loop:
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    bne	.L_skip
    add	r0, r5, #0
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip
    sub	r0, r3, #5
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r4, r4, #1
    add	r1, #1
    add	r3, #1
    cmp	r3, #9
    ble	.L_loop
    movs	r0, #1
    neg	r0, r0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
