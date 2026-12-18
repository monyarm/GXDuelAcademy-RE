.file "_F_080B2594.S"
.thumb
F_080B2594:
    push	{r4, lr}
    ldr	r4, =UnkRam_0203B520
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #21
    ldr	r0, [r4, #0]
    lsl	r3, r0, #13
    lsr	r1, r2, #24
    lsr	r0, r3, #24
    cmp	r1, r0
    beq	.L_skip
    lsr	r1, r2, #24
    add	r2, r1, #1
    add	r0, r2, #0
    asr	r0, r0, #5
    lsl	r0, r0, #5
    sub	r0, r2, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    lsr	r0, r3, #24
    cmp	r1, r0
    beq	.L_skip
    lsl	r0, r1, #3
    add	r0, r0, r4
    ldrb	r0, [r0, #4]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #39
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
