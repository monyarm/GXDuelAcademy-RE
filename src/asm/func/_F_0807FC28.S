.file "_F_0807FC28.S"
.thumb
F_0807FC28:
    push	{r4, r5, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    add	r1, r2, #0
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    cmp	r4, #15
    bne	.L_skip
    bl	F_0807FBA0
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    b	.L_skip_2
.L_skip:
    cmp	r4, #10
    ble	.L_skip_3
    movs	r1, #0
.L_skip_3:
    ldr	r2, =field_positions_8
    add	r1, r4, r1
    lsl	r0, r5, #4
    sub	r0, r0, r5
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    add	r2, #4
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r3, #2
    bne	.L_skip_4
    cmp	r4, #10
    beq	.L_skip_5
    cmp	r4, #10
    bgt	.L_skip_6
    cmp	r4, #0
    beq	.L_skip_5
    b	.L_skip_4
    .ltorg
.L_skip_6:
    cmp	r4, #14
    bgt	.L_skip_4
    cmp	r4, #13
    blt	.L_skip_4
.L_skip_5:
    cmp	r5, #0
    beq	.L_skip_7
    sub	r0, #48
    b	.L_skip_8
.L_skip_7:
    add	r0, #32
.L_skip_8:
    lsl	r0, r0, #16
.L_skip_2:
    lsr	r0, r0, #16
.L_skip_4:
    lsl	r0, r0, #16
    orr	r1, r0
    add	r0, r1, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
