.file "countPlayingVoices.S"
.thumb
CountPlayingVoices:
    push	{r4, r5, lr}
    ldr	r3, =MixerVoices
    movs	r4, #0
    movs	r5, #128
    movs	r2, #11
.L_loop:
    ldrb	r1, [r3, #14]
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r4, #1
.L_skip:
    add	r3, #24
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r0, r4, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
