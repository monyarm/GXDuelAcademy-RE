.file "soundNoteInit.S"
.thumb
SoundNoteInit:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #12
    add	r4, r0, #0
    add	r7, r1, #0
    mov	r8, r3
    ldr	r3, =0x00000FFF
    and	r3, r7
    movs	r0, #160
    lsl	r0, r0, #8
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =sound_archive_ptr_table
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #128
    lsl	r0, r0, #6
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r1, =sound_direct_table
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =SoundDriver
    ldr	r1, [r0, #32]
.L_skip_2:
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    movs	r0, #0
    strb	r0, [r4, #19]
    strb	r2, [r4, #15]
    movs	r0, #63
    strb	r0, [r4, #17]
    strb	r0, [r4, #16]
    ldr	r0, =0xFFFFEFFF
    add	r1, r0, #0
    add	r0, r7, #0
    and	r0, r1
    strh	r0, [r4, #12]
    ldr	r6, [r5, #0]
    ldr	r1, =sound_rate_tune
    mov	r0, sp
    movs	r2, #10
    .hword 0xF001, 0xF8B8   @ bl	0x80f26ac
    ldr	r0, =SoundDriver
    ldr	r1, =SoundDriver_mixer_rate
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_4
    add	r2, r6, #0
    b	.L_skip_5
    .ltorg
.L_skip_4:
    lsl	r0, r0, #1
    add	r0, sp
    ldrh	r0, [r0, #0]
    mul	r0, r6
    asr	r2, r0, #12
.L_skip_5:
    mov	r1, r8
    lsl	r0, r1, #1
    ldr	r1, =sound_pcm_pitch
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    mul	r0, r2
    asr	r3, r0, #12
    str	r3, [r4, #8]
    ldr	r1, [r5, #4]
    add	r0, r5, #0
    add	r0, #12
    str	r0, [r4, #20]
    movs	r3, #128
    cmp	r1, #0
    bge	.L_skip_6
    ldr	r0, =0x00FFFFFF
    and	r1, r0
    movs	r3, #132
    add	r0, r5, #0
    add	r0, #76
    str	r0, [r4, #20]
.L_skip_6:
    ldr	r2, [r4, #20]
    str	r2, [r4, #0]
    str	r1, [r4, #4]
    movs	r0, #128
    lsl	r0, r0, #7
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, [r5, #4]
    sub	r0, #1
    add	r0, r2, r0
    str	r0, [r4, #0]
    movs	r0, #2
    b	.L_skip_8
    .ltorg
.L_skip_7:
    ldr	r0, [r5, #8]
    cmp	r0, #0
    blt	.L_skip_9
    movs	r0, #64
.L_skip_8:
    orr	r3, r0
.L_skip_9:
    add	r0, r3, #0
    add	sp, #12
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
