.file "_F_080BE928.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    movs	r5, #0
    movs	r4, #0
.L_loop:
    lsl	r1, r4, #16
    lsr	r1, r1, #16
    add	r0, r6, #0
    movs	r2, #0
    bl	F_080BE89C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    add	r5, #1
.L_skip:
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop
    add	r0, r5, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
