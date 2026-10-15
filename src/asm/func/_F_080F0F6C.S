.file "_F_080F0F6C.S"
.thumb
    push	{lr}
    ldr	r0, =SoundDriver
    movs	r2, #0
    ldr	r3, =0x0000037F
    add	r1, r0, r3
    add	r3, #2
    add	r0, r0, r3
    ldrb	r1, [r1, #0]
    ldrb	r0, [r0, #0]
    cmp	r1, r0
    bne	.L_skip
    movs	r2, #1
.L_skip:
    add	r0, r2, #0
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
