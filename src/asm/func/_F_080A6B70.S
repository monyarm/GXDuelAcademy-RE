.file "_F_080A6B70.S"
.thumb
F_080A6B70:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r4, #20
    ldrsh	r0, [r2, r4]
    cmp	r0, #0
    beq	.L_skip
    ldrh	r0, [r2, #12]
    lsr	r3, r0, #8
    cmp	r3, #0
    bne	.L_skip_2
.L_skip:
    movs	r1, #0
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r1, [r2, #24]
    movs	r0, #100
    mul	r0, r1
    lsl	r0, r0, #8
    movs	r4, #20
    ldrsh	r1, [r2, r4]
    mul	r1, r3
    bl	BiosDiv
    add	r1, r0, #0
    ldr	r0, =0x000062FF
    cmp	r1, r0
    bhi	.L_skip_4
    movs	r0, #255
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    lsr	r0, r1, #8
    add	r1, r0, #1
    b	.L_skip_3
    .ltorg
.L_skip_4:
    lsr	r1, r1, #8
.L_skip_3:
    add	r0, r1, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
