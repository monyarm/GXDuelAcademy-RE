.file "_F_080EEFC0.S"
.thumb
F_080EEFC0:
    push	{r4, lr}
    add	r3, r0, #0
    cmp	r3, #4
    bls	.L_skip
    movs	r3, #0
.L_skip:
    ldr	r0, =SoundDriver
    ldr	r1, =SoundDriver_unk_38A
    add	r0, r0, r1
    movs	r1, #0
    strb	r3, [r0, #0]
    ldr	r2, =REG_TM0CNT_L
    str	r1, [r2, #0]
    ldr	r1, =sound_timer_reload
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #128
    lsl	r1, r1, #16
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =UnkRam_03001054
    lsl	r1, r3, #1
    ldr	r0, =sound_rate_scale
    add	r4, r1, r0
    movs	r3, #2
.L_loop:
    ldrb	r1, [r2, #9]
    ldrh	r0, [r4, #0]
    mul	r0, r1
    asr	r0, r0, #12
    lsl	r0, r0, #1
    strb	r0, [r2, #8]
    add	r2, #20
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
