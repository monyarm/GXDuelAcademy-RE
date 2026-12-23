.file "scaleSampleRate.S"
.thumb
ScaleSampleRate:
    push	{r4, lr}
    sub	sp, #12
    add	r4, r0, #0
    ldr	r1, =sound_rate_tune
    mov	r0, sp
    movs	r2, #10
    bl	F_080F26AC
    ldr	r0, =SoundDriver
    ldr	r1, =SoundDriver_unk_38A
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r0, #1
    add	r0, sp
    ldrh	r0, [r0, #0]
    mul	r0, r4
    asr	r0, r0, #12
    b	.L_skip_2
    .ltorg
.L_skip:
    add	r0, r4, #0
.L_skip_2:
    add	sp, #12
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
