.file "_F_080A15E4.S"
.thumb
F_080A15E4:
    push	{r4, r5, r6, lr}
    ldr	r6, =UnkRam_03002EC0
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r1, [r6, #38]
    sub	r0, r1, r0
    strh	r0, [r6, #38]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip
    movs	r1, #0
.L_skip:
    strh	r1, [r6, #38]
    movs	r3, #38
    ldrsh	r0, [r6, r3]
    movs	r4, #20
    sub	r4, r4, r0
    lsl	r0, r4, #4
    sub	r0, r0, r4
    lsl	r0, r0, #3
    movs	r1, #20
    bl	BiosDiv
    add	r5, r0, #0
    lsl	r4, r4, #3
    add	r0, r4, #0
    movs	r1, #20
    bl	BiosDiv
    ldr	r3, =REG_WIN0H
    add	r2, r5, #0
    add	r2, #120
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    movs	r1, #120
    sub	r1, r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r2, r1
    strh	r2, [r3, #0]
    ldr	r2, =REG_WIN0V
    ldr	r3, =0x000088A0
    add	r1, r3, #0
    strh	r1, [r2, #0]
    ldr	r1, =REG_BLDY
    strh	r0, [r1, #0]
    movs	r1, #38
    ldrsh	r0, [r6, r1]
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
