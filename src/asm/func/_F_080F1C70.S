.file "_F_080F1C70.S"
.thumb
F_080F1C70:
    push	{r4, lr}
    add	r4, r1, #0
    lsl	r1, r0, #2
F_080F1C76:
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, =UnkRam_03001054
    add	r3, r1, r0
    ldr	r0, [r3, #0]
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #127
    strb	r0, [r3, #9]
    strb	r0, [r3, #17]
    b	.L_return
    .ltorg
.L_skip:
    cmp	r2, #0
    beq	.L_skip_2
    strb	r4, [r3, #17]
    strb	r4, [r3, #9]
.L_skip_2:
    ldr	r1, =sound_rate_scale
    ldr	r0, =SoundDriver
    ldr	r2, =0x0000038A
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    mul	r0, r4
    asr	r0, r0, #12
    lsl	r0, r0, #1
    strb	r0, [r3, #8]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
