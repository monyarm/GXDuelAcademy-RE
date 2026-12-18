.file "_F_080E1768.S"
.thumb
F_080E1768:
    push	{r4, r5, r6, lr}
    add	r2, r0, #0
    cmp	r1, #15
    ble	.L_skip
.L_loop:
    movs	r0, #0
    b	.L_return
.L_skip:
    cmp	r1, #0
    beq	.L_skip_2
    ldr	r0, =UnkRam_03000193
    ldrb	r4, [r0, #0]
    lsl	r3, r4, #24
    add	r5, r0, #1
    movs	r4, #15
.L_loop_2:
    lsr	r0, r3, #26
    sub	r0, r0, r1
    add	r0, #16
    and	r0, r4
    lsl	r0, r0, #1
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    ldrh	r6, [r2, #0]
    cmp	r0, r6
    bne	.L_loop
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop_2
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
