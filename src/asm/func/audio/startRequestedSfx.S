.file "startRequestedSfx.S"
.thumb
StartRequestedSfx:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #32
    ldr	r6, =SoundDriver
    movs	r1, #218
    lsl	r1, r1, #2
    add	r0, r6, r1
    movs	r7, #0
    ldrsh	r3, [r0, r7]
    cmp	r3, #0
    bge	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #128
    lsl	r0, r0, #6
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =0x00000FFF
    and	r0, r3
    lsl	r1, r0, #3
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, [r6, #28]
    add	r0, r0, r1
    str	r0, [sp, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x00000FFF
    and	r0, r3
    lsl	r1, r0, #3
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, =sfx_direct_table
    add	r1, r1, r0
    str	r1, [sp, #0]
.L_skip_4:
    ldr	r0, [sp, #0]
    ldr	r4, [r0, #32]
    movs	r0, #255
    add	r1, r4, #0
    and	r1, r0
    str	r1, [sp, #4]
    asr	r4, r4, #8
    mov	r8, r4
    mov	r3, r8
    and	r3, r0
    mov	r8, r3
    movs	r7, #226
    lsl	r7, r7, #2
    add	r0, r6, r7
    ldrb	r5, [r0, #0]
    lsl	r1, r5, #3
    ldr	r0, =sound_channel_rot + 7
    add	r1, r1, r0
    mov	sl, r1
    cmp	r5, #0
    beq	.L_skip_5
    movs	r1, #240
    and	r1, r3
    ldr	r2, =sound_interleave
    movs	r0, #15
    and	r3, r0
    mov	r8, r3
    lsl	r0, r5, #4
    add	r0, r8
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    mov	r8, r0
    orr	r0, r1
    mov	r8, r0
.L_skip_5:
    movs	r1, #218
    lsl	r1, r1, #2
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    ldr	r4, =0x00000FFF
    and	r4, r0
    movs	r5, #0
    mov	r3, r8
    movs	r7, #207
    lsl	r7, r7, #2
    add	r2, r6, r7
    movs	r0, #7
    mov	ip, r0
.L_loop:
    movs	r0, #1
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r1, [r2, #31]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r0, [r2, #28]
    ldr	r1, [sp, #4]
    cmp	r0, r1
    ble	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    movs	r7, #14
    ldrsh	r0, [r2, r7]
    cmp	r0, r4
    bne	.L_skip_9
    add	r0, r2, #0
    add	r0, #35
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_skip_8
.L_skip_9:
    ldrb	r0, [r2, #29]
    orr	r5, r0
.L_skip_6:
    asr	r3, r3, #1
    sub	r2, #40
    movs	r0, #1
    neg	r0, r0
    add	ip, r0
    mov	r1, ip
    cmp	r1, #0
    bge	.L_loop
    movs	r3, #217
    lsl	r3, r3, #2
    add	r2, r6, r3
    ldrh	r1, [r2, #0]
    movs	r7, #128
    lsl	r7, r7, #5
    add	r0, r7, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, [sp, #0]
    ldrh	r4, [r0, #34]
    movs	r1, #255
    and	r1, r4
    str	r1, [sp, #8]
    asr	r4, r4, #8
    mov	r3, r8
    bic	r5, r3
    cmp	r5, #0
    beq	.L_skip_10
    movs	r7, #1
    mov	r9, r7
    movs	r3, #16
    movs	r2, #8
    ldr	r7, =SoundDriver_sfx_slots + 7 * 0x28 + SfxSlot_flags
    add	r1, r6, r7
.L_loop_2:
    add	r0, r5, #0
    mov	r7, r9
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #0
    strb	r0, [r1, #4]
    strb	r3, [r1, #5]
    ldrb	r0, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_11:
    sub	r1, #40
    asr	r5, r5, #1
    cmp	r5, #0
    bne	.L_loop_2
.L_skip_10:
    movs	r0, #128
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_12
    mov	r3, r8
    cmp	r3, #0
    beq	.L_skip_13
    movs	r7, #1
    movs	r5, #16
    movs	r2, #8
    ldr	r0, =SoundDriver_sfx_slots + 7 * 0x28 + SfxSlot_flags
    add	r1, r6, r0
.L_loop_3:
    add	r0, r3, #0
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_14
    strb	r5, [r1, #5]
    ldrb	r0, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_14:
    sub	r1, #40
    asr	r3, r3, #1
    cmp	r3, #0
    bne	.L_loop_3
.L_skip_13:
    bl	GetLowestSfxAttenuation
    add	r3, r0, #0
    movs	r0, #31
    and	r4, r0
    ldr	r1, =SoundDriver_sfx_volume
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    mul	r0, r4
    asr	r4, r0, #4
    sub	r4, r3, r4
    cmp	r4, #0
    bge	.L_skip_15
    movs	r4, #0
    b	.L_skip_15
    .ltorg
.L_skip_12:
    movs	r2, #16
    sub	r1, r2, r4
    ldr	r3, =SoundDriver_sfx_volume
    add	r0, r6, r3
    ldrb	r0, [r0, #0]
    mul	r0, r1
    asr	r4, r0, #4
    cmp	r4, #16
    ble	.L_skip_16
    movs	r4, #16
.L_skip_16:
    sub	r4, r2, r4
.L_skip_15:
    movs	r7, #218
    lsl	r7, r7, #2
    add	r0, r6, r7
    movs	r1, #0
    ldrsh	r5, [r0, r1]
    ldr	r0, =0x00000FFF
    and	r5, r0
    mov	r3, r8
    movs	r7, #7
    mov	ip, r7
    movs	r0, #207
    lsl	r0, r0, #2
    add	r2, r6, r0
    ldr	r1, =SoundDriver_sfx_pitch
    add	r1, r6, r1
    str	r1, [sp, #12]
    ldr	r7, =SoundDriver_sfx_volume
    add	r7, r6, r7
    str	r7, [sp, #16]
    add	r0, #64
    add	r0, r6, r0
    str	r0, [sp, #20]
    ldr	r1, =SoundDriver_sfx_pitch_step
    add	r1, r6, r1
    str	r1, [sp, #24]
    movs	r7, #220
    lsl	r7, r7, #2
    add	r7, r6, r7
    str	r7, [sp, #28]
    movs	r0, #209
    lsl	r0, r0, #2
    add	r1, r6, r0
.L_loop_4:
    movs	r0, #1
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_17
    movs	r7, #0
    strb	r7, [r1, #23]
    movs	r0, #0
    mov	r9, r0
    strh	r5, [r1, #6]
    mov	r7, sp
    ldrb	r7, [r7, #4]
    strb	r7, [r1, #20]
    mov	r0, r8
    strb	r0, [r1, #21]
    mov	r7, sl
    ldrb	r0, [r7, #0]
    lsl	r0, r0, #2
    ldr	r7, [sp, #0]
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    str	r0, [r2, #0]
    ldr	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_18
    str	r0, [r2, #0]
    movs	r7, #128
    lsl	r7, r7, #4
    add	r0, r0, r7
    str	r0, [r6, #0]
.L_skip_18:
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r7, [sp, #12]
    ldrh	r0, [r7, #0]
    strh	r0, [r1, #18]
    ldr	r7, [sp, #16]
    ldrb	r0, [r7, #0]
    strb	r0, [r1, #24]
    ldr	r7, [sp, #20]
    ldrh	r0, [r7, #0]
    strh	r0, [r1, #30]
    mov	r0, r9
    strb	r0, [r1, #26]
    ldr	r7, [sp, #24]
    ldrh	r0, [r7, #0]
    strh	r0, [r1, #14]
    ldr	r7, [sp, #28]
    ldrh	r0, [r7, #0]
    strh	r0, [r1, #12]
    mov	r0, sp
    ldrb	r0, [r0, #8]
    strb	r0, [r1, #27]
    strb	r4, [r1, #28]
    movs	r0, #128
    strb	r0, [r1, #23]
    mov	r7, r9
    strb	r7, [r1, #25]
.L_skip_17:
    movs	r0, #1
    neg	r0, r0
    add	sl, r0
    sub	r1, #40
    sub	r2, #40
    asr	r3, r3, #1
    add	ip, r0
    mov	r7, ip
    cmp	r7, #0
    bge	.L_loop_4
    movs	r0, #217
    lsl	r0, r0, #2
    add	r2, r6, r0
    ldrh	r1, [r2, #0]
    movs	r0, #64
    orr	r0, r1
    ldr	r1, =0x0000EFFB
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_8:
    movs	r0, #0
    str	r0, [r6, #0]
    movs	r3, #218
    lsl	r3, r3, #2
    add	r1, r6, r3
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
.L_skip_2:
    add	sp, #32
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
