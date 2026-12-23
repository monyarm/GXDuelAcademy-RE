.file "_F_080EEEB4.S"
.thumb
F_080EEEB4:
    push	{r4, lr}
    ldr	r4, =SoundDriver
    movs	r1, #217
    lsl	r1, r1, #2
    add	r0, r4, r1
    movs	r3, #0
    movs	r2, #0
    strh	r2, [r0, #0]
    ldr	r0, =SoundDriver_requested_song
    add	r1, r4, r0
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
    movs	r0, #218
    lsl	r0, r0, #2
    add	r1, r4, r0
    movs	r0, #1
    neg	r0, r0
    strh	r0, [r1, #0]
    ldr	r1, =SoundDriver_unk_37E
    add	r0, r4, r1
    strb	r3, [r0, #0]
    ldr	r3, =0x0000037F
    add	r0, r4, r3
    movs	r1, #16
    strb	r1, [r0, #0]
    add	r3, #2
    add	r0, r4, r3
    strb	r1, [r0, #0]
    sub	r3, #1
    add	r0, r4, r3
    strb	r1, [r0, #0]
    add	r3, #9
    add	r0, r4, r3
    strb	r1, [r0, #0]
    movs	r0, #1
    neg	r0, r0
    str	r0, [r4, #24]
    str	r2, [r4, #32]
    str	r2, [r4, #28]
    add	r0, r4, #0
    add	r0, #36
    movs	r1, #15
.L_loop:
    strb	r2, [r0, #20]
    add	r0, #32
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    movs	r1, #207
    lsl	r1, r1, #2
    add	r0, r4, r1
    movs	r1, #7
    movs	r2, #0
.L_loop_2:
    strb	r2, [r0, #31]
    str	r2, [r0, #0]
    sub	r0, #40
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop_2
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	SoundLoadWaveData
    ldr	r1, =REG_SOUND3CNT_X
    movs	r2, #128
    lsl	r2, r2, #8
    add	r0, r2, #0
    strh	r0, [r1, #0]
    bl	InitMixer
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
