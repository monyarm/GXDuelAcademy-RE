.file "_F_080F0E90.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    ldr	r2, =SoundDriver
    movs	r0, #217
    lsl	r0, r0, #2
    add	r5, r2, r0
    ldrh	r1, [r5, #0]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r6, =0x00000381
    add	r3, r2, r6
    ldrb	r0, [r3, #0]
    cmp	r0, r4
    beq	.L_skip
    add	r6, #127
    add	r0, r6, #0
    orr	r0, r1
    strh	r0, [r5, #0]
    strb	r4, [r3, #0]
    movs	r0, #224
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #64
    strb	r0, [r1, #0]
    ldr	r1, =0x0000036A
    add	r0, r2, r1
    movs	r6, #0
    ldrsh	r0, [r0, r6]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
    neg	r0, r0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
