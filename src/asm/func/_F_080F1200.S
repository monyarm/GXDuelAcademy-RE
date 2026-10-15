.file "_F_080F1200.S"
.thumb
    push	{lr}
    add	r3, r0, #0
    cmp	r3, #63
    bgt	.L_skip
    ldr	r0, =SoundDriver
    movs	r2, #223
    lsl	r2, r2, #2
    add	r1, r0, r2
    strb	r3, [r1, #0]
    ldr	r1, =0x0000037D
    add	r0, r0, r1
    movs	r1, #63
    strb	r1, [r0, #0]
    b	.L_return
    .ltorg
.L_skip:
    ldr	r1, =SoundDriver
    movs	r0, #223
    lsl	r0, r0, #2
    add	r2, r1, r0
    movs	r0, #63
    strb	r0, [r2, #0]
    movs	r0, #127
    sub	r0, r0, r3
    ldr	r2, =0x0000037D
    add	r1, r1, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
