.file "mixSound.S"
    @ stays asm: hand-written mixer (branches on bits shifted into the carry, no compiler register use)
    @ ARM code, copied to IWRAM (MixerCode) by InitMixer: mixes the 12 PCM voices into 16 samples for each FIFO
.arm
MixSound:
    push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
    sub	sp, sp, #208
    mov	r0, #0
    mov	r1, #48
    mov	r6, sp
    @ the mixed samples: s16 (left, right) pairs, 16 for the dry sound and for each echo unit
.L_clear:
    str	r0, [r6, #12]
    str	r0, [r6, #8]
    str	r0, [r6, #4]
    str	r0, [r6], #16
    subs	r1, r1, #4
    bne	.L_clear
    ldr	r0, .L_pool_echo_voices
    ldr	fp, [r0]
    ldr	r7, .L_pool_last_voice
    mov	sl, #12
    @ r7: the voice, sl: voices left, fp: 2 bits per voice (0 dry, n: echo unit n - 1)
.L_voice:
    ldrh	r1, [r7, #14]
    lsrs	r1, r1, #8
    bcc	.L_next_voice
    str	sl, [sp, #196]
    str	fp, [sp, #200]
    and	r0, fp, #3
    add	r6, sp, r0, lsl #6
    b	.L_mix_voice
.L_voice_mixed:
    ldr	sl, [sp, #196]
    ldr	fp, [sp, #200]
.L_next_voice:
    lsr	fp, fp, #2
    sub	r7, r7, #24
    subs	sl, sl, #1
    bne	.L_voice
    mov	r2, sp
    ldr	r3, .L_pool_samples
    mov	r4, #16
    lsrs	fp, fp, #6
    bne	.L_echo
.L_copy_dry:
    ldr	r1, [r2], #4
    strb	r1, [r3, #32]
    lsr	r1, r1, #16
    strb	r1, [r3], #1
    subs	r4, r4, #1
    bne	.L_copy_dry
    b	.L_start_dma
    @ the units in use are the bits left in fp
.L_echo:
    ldr	r6, .L_pool_echo_units
    add	r9, sp, #64
    lsrs	fp, fp, #1
    bcs	.L_echo_unit
    mov	fp, #0
    add	r9, sp, #128
.L_next_echo_unit:
    add	r6, r6, #20
    mov	r2, sp
    ldr	r3, .L_pool_samples_2
    mov	r4, #16
    @ r7: the block of 16 (left, right) s8 pairs played now, r8: the block written, sl: feedback
.L_echo_unit:
    ldr	r5, [r6]
    ldrb	sl, [r6, #11]
    ldrb	r0, [r6, #10]
    add	r7, r5, r0, lsl #5
    add	r1, r0, #1
    strb	r1, [r6, #10]
    ldrb	r1, [r6, #8]
    add	r0, r0, r1
    and	r0, r0, #255
    add	r8, r5, r0, lsl #5
.L_echo_sample:
    ldr	ip, [r9], #4
    ldrsb	r0, [r7, #1]
    mul	r0, sl, r0
    asrs	r0, r0, #8
    addmi	r0, r0, #1
    add	r0, r0, ip, asr #16
    strb	r0, [r8, #1]
    ldr	r5, [r2]
    add	r0, r0, r5, asr #16
    strh	r0, [r2, #2]
    strb	r0, [r3], #1
    ldrsb	r0, [r7], #2
    mul	r0, sl, r0
    asrs	r0, r0, #8
    addmi	r0, r0, #1
    lsl	ip, ip, #16
    add	r0, r0, ip, asr #16
    strb	r0, [r8], #2
    lsl	r5, r5, #16
    add	r0, r0, r5, asr #16
    strh	r0, [r2], #4
    strb	r0, [r3, #31]
    subs	r4, r4, #1
    bne	.L_echo_sample
    lsrs	fp, fp, #1
    bcs	.L_next_echo_unit
    @ restarts both FIFO channels
.L_start_dma:
    add	sp, sp, #208
    ldr	r0, .L_pool_fifo
    add	r7, r0, #28
    add	r1, r0, #4
    ldr	r2, .L_pool_samples_3
    add	r3, r2, #32
    ldr	r4, .L_pool_dma_clear
    mov	r5, #0x440
    ldr	r6, .L_pool_zero
    str	r2, [r7]
    str	r6, [r7, #4]
    str	r4, [r7, #8]
    ldr	r8, [r7, #8]
    strh	r5, [r7, #10]
    orr	r9, r4, #0x72000000
    str	r3, [r7, #12]
    str	r6, [r7, #16]
    str	r4, [r7, #20]
    ldr	r8, [r7, #20]
    strh	r5, [r7, #22]
    bic	sl, r9, #0x40000000
    str	r2, [r7]
    str	r0, [r7, #4]
    str	r9, [r7, #8]
    ldr	r8, [r7, #8]
    str	r3, [r7, #12]
    str	r1, [r7, #16]
    str	sl, [r7, #20]
    ldr	r8, [r7, #20]
    pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
    bx	lr
    @ r8: right volume, r9: left volume, r5: data, ip: bytes left, r3: phase, r2: step (4096: one byte per output sample), r6: the samples to add to
.L_mix_voice:
    ldrh	r8, [r7, #16]
    lsr	r9, r8, #8
    and	r8, r8, #255
    ldr	ip, [r7, #4]
    ldr	r5, [r7]
    mov	r4, #16
    ldrh	r3, [r7, #10]
    ldrh	r2, [r7, #8]
    mov	r0, #0
    ldrb	r1, [r7, #14]
    tst	r1, #6
    bne	.L_reverse_or_packed
    cmp	r8, r9
    beq	.L_mono
    sub	sl, pc, #4 @ .L_stereo_step: where to go on after a loop
.L_stereo_step:
    ldrsb	r1, [r5, r0]!
.L_stereo_volume:
    mul	fp, r1, r9
    asr	fp, fp, #7
    mul	r1, r8, r1
    asr	r1, r1, #7
.L_stereo_repeat:
    subs	r4, r4, #1
    bmi	.L_save_voice
    ldrsh	r0, [r6, #2]
    add	r0, r0, r1
    strh	r0, [r6, #2]
    ldrsh	r0, [r6]
    add	r0, r0, fp
    strh	r0, [r6], #4
    add	r3, r3, r2
    lsrs	r0, r3, #12
    beq	.L_stereo_repeat
    eor	r3, r3, r0, lsl #12
    subs	ip, ip, r0
    movgt	pc, sl
.L_sample_end:
    ldrb	r0, [r7, #14]
    lsrs	r0, r0, #7
    bcs	.L_loop_sample
.L_stop_voice:
    mov	r0, #0
    strh	r0, [r7, #14]
.L_save_voice:
    str	r5, [r7]
    str	ip, [r7, #4]
    strh	r3, [r7, #10]
    b	.L_voice_mixed
.L_loop_sample:
    ldrsh	r0, [r7, #12]
    lsls	r0, r0, #17
    ldrcc	r5, .L_pool_archive
    ldrcs	r5, .L_pool_direct
    add	r5, r5, r0, lsr #15
    ldr	r5, [r5]
    ldr	ip, [r5, #4]
    ldr	r0, [r5, #8]
    sub	ip, ip, r0
    ldr	r5, [r7, #20]
    add	r5, r5, r0
    mov	r0, #0
    mov	pc, sl
.L_reverse_or_packed:
    tst	r1, #2
    bne	.L_reverse_step
    sub	sl, pc, #4 @ .L_packed_first: where to go on after a loop
    ldrh	r1, [r7, #18]
    lsrs	r1, r1, #8
    beq	.L_packed_byte
    subs	r0, r1, r0
    ble	.L_packed_run_over
    strb	r0, [r7, #19]
    ldrsb	r1, [r7, #18]
    b	.L_stereo_volume
.L_packed_run_over:
    mov	r1, #0
    strb	r1, [r7, #19]
    mvn	r0, r0
    @ a byte is an index into the 32 s16 deltas before the data, the start of a run, or an escape
.L_packed_byte:
    ldrsb	r1, [r5], #1
    adds	r1, r1, #64
    bpl	.L_packed_plain
    adds	r1, r1, #32
    bmi	.L_packed_long
    ldr	r0, [r7, #20]
    sub	r0, r0, #64
    add	r0, r0, r1, lsl #1
    ldrsh	r1, [r0]
    strb	r1, [r7, #18]
    asr	r1, r1, #8
    mov	r0, #2
    strb	r0, [r7, #19]
    b	.L_stereo_volume
.L_packed_long:
    adds	r0, r1, #16
    bmi	.L_packed_absolute
    mov	r1, #0
    ldreqb	r0, [r5], #1
    b	.L_packed_save
.L_packed_absolute:
    adds	r0, r0, #16
    ldreqb	r0, [r5], #1
    ldrsb	r1, [r5], #1
.L_packed_save:
    strb	r1, [r7, #18]
    strb	r0, [r7, #19]
    b	.L_stereo_volume
.L_packed_plain:
    subs	r0, r0, #1
    bpl	.L_packed_byte
    mvn	r0, #0
    b	.L_stereo_step
.L_mono:
    cmp	r2, #2048
    beq	.L_mono_half_rate
.L_mono_step:
    ldrsb	r1, [r5, r0]!
    mul	r1, r8, r1
    asr	r1, r1, #7
.L_mono_repeat:
    subs	r4, r4, #1
    bmi	.L_save_voice
    ldr	r0, [r6]
    add	r9, r1, r0, asr #16
    strh	r9, [r6, #2]
    lsl	r0, r0, #16
    add	r9, r1, r0, asr #16
    strh	r9, [r6], #4
    add	r3, r3, r2
    lsrs	r0, r3, #12
    beq	.L_mono_repeat
    eor	r3, r3, r0, lsl #12
    subs	ip, ip, r0
    bgt	.L_mono_step
    sub	sl, pc, #76 @ .L_mono_step
    b	.L_sample_end
    @ step 2048: two output samples per byte
.L_mono_half_rate:
    subs	r4, r4, #2
    bmi	.L_save_voice
    ldrsb	r1, [r5], #1
    mul	r1, r8, r1
    asr	r1, r1, #7
    ldr	r0, [r6, #4]
    add	r9, r1, r0, asr #16
    strh	r9, [r6, #6]
    lsl	r0, r0, #16
    add	r9, r1, r0, asr #16
    strh	r9, [r6, #4]
    ldr	r0, [r6]
    add	r9, r1, r0, asr #16
    strh	r9, [r6, #2]
    lsl	r0, r0, #16
    add	r9, r1, r0, asr #16
    strh	r9, [r6], #8
    subs	ip, ip, #1
    bgt	.L_mono_half_rate
    sub	sl, pc, #84 @ .L_mono_half_rate
    b	.L_sample_end
.L_reverse_step:
    ldrsb	r1, [r5, -r0]!
    mul	r1, r8, r1
    asr	r1, r1, #7
.L_reverse_repeat:
    subs	r4, r4, #1
    bmi	.L_save_voice
    ldr	r0, [r6]
    add	r9, r1, r0, asr #16
    strh	r9, [r6, #2]
    lsl	r0, r0, #16
    add	r9, r1, r0, asr #16
    strh	r9, [r6], #4
    add	r3, r3, r2
    lsrs	r0, r3, #12
    beq	.L_reverse_repeat
    eor	r3, r3, r0, lsl #12
    subs	ip, ip, r0
    bgt	.L_reverse_step
    b	.L_stop_voice
.L_pool_echo_voices:
    .word EchoVoices
.L_pool_last_voice:
    .word MixerVoices + 11 * MIXER_VOICE_SIZE
.L_pool_samples:
    .word MixerOutput
.L_pool_echo_units:
    .word EchoUnits
.L_pool_samples_2:
    .word MixerOutput
.L_pool_fifo:
    .word REG_FIFO_A
.L_pool_samples_3:
    .word MixerOutput
.L_pool_dma_clear:
    .word 0x84400004
.L_pool_zero:
    .word MixerDmaDummy
.L_pool_archive:
    .word sound_archive_ptr_table
.L_pool_direct:
    .word sound_direct_table
    .thumb
