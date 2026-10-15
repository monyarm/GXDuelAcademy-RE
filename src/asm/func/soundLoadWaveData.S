.file "soundLoadWaveData.S"
.thumb
SoundLoadWaveData:
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r3, =sound_waves
    cmp	r2, #0
    beq	.L_skip
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r3, =sfx_direct_table
    movs	r0, #127
    and	r1, r0
.L_skip_2:
    lsl	r0, r1, #4
    add	r0, r0, r2
    lsl	r0, r0, #4
    add	r3, r3, r0
    ldr	r1, =REG_WAVE_RAM
    ldr	r0, [r3, #0]
    str	r0, [r1, #0]
    add	r1, #4
    ldr	r0, [r3, #4]
    str	r0, [r1, #0]
    add	r1, #4
    ldr	r0, [r3, #8]
    str	r0, [r1, #0]
    add	r1, #4
    ldr	r0, [r3, #12]
    str	r0, [r1, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =REG_WAVE_RAM
    str	r2, [r0, #0]
    add	r0, #4
    str	r2, [r0, #0]
    add	r0, #4
    str	r2, [r0, #0]
    add	r0, #4
    str	r2, [r0, #0]
.L_skip_3:
    movs	r2, #0
    movs	r0, #217
    lsl	r0, r0, #2
    add	r3, r4, r0
    ldrh	r1, [r3, #0]
    movs	r4, #128
    lsl	r4, r4, #2
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    movs	r2, #64
.L_skip_4:
    add	r0, r4, #0
    eor	r0, r1
    strh	r0, [r3, #0]
    ldr	r1, =REG_SOUND3CNT_L
    movs	r0, #128
    orr	r2, r0
    strh	r2, [r1, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
