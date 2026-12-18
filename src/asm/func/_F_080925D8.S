.file "_F_080925D8.S"
.thumb
F_080925D8:
    push	{r4, r5, lr}
    bl	F_08092210
    ldr	r4, =UnkRam_020281F8
    ldrb	r2, [r4, #1]
    add	r2, #1
    strb	r2, [r4, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #27
    lsr	r1, r3, #30
    add	r1, #1
    movs	r5, #16
    add	r0, r5, #0
    asr	r0, r1
    cmp	r2, r0
    bge	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsr	r1, r3, #30
    add	r1, #1
    add	r0, r5, #0
    asr	r0, r1
    strb	r0, [r4, #1]
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
