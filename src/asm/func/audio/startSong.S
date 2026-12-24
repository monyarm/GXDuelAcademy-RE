.file "startSong.S"
.thumb
StartSong:
    push	{r4, r5, r6, lr}
    bl	StartRequestedSfx
    ldr	r5, =SoundDriver
    ldr	r0, =SoundDriver_requested_song
    add	r2, r5, r0
    movs	r1, #0
    ldrsh	r4, [r2, r1]
    cmp	r4, #0
    bge	.L_skip
    b	.L_return
.L_skip:
    movs	r3, #217
    lsl	r3, r3, #2
    add	r0, r5, r3
    ldrh	r1, [r0, #0]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =SoundDriver_song
    add	r0, r5, r1
    movs	r3, #0
    ldrsh	r1, [r0, r3]
    add	r0, r4, #0
    cmp	r1, r0
    beq	.L_skip_2
    movs	r0, #224
    lsl	r0, r0, #2
    add	r1, r5, r0
    movs	r0, #16
    strb	r0, [r1, #0]
    ldr	r1, =0x0000037F
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =SoundDriver_target_volume
    add	r1, r5, r2
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r3, =SoundDriver_fade_in_speed
    add	r0, r5, r3
    ldrb	r1, [r0, #0]
    cmp	r1, #0
    bne	.L_skip_3
    ldr	r1, =0x0000037F
    add	r0, r5, r1
    movs	r1, #16
    strb	r1, [r0, #0]
    ldr	r2, =SoundDriver_target_volume
    add	r0, r5, r2
    strb	r1, [r0, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r3, #224
    lsl	r3, r3, #2
    add	r0, r5, r3
    strb	r1, [r0, #0]
    ldr	r0, =SoundDriver_target_volume
    add	r1, r5, r0
    movs	r0, #16
    strb	r0, [r1, #0]
.L_skip_4:
    ldr	r2, =SoundDriver_volume
    add	r1, r5, r2
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r3, =SoundDriver_requested_song
    add	r2, r5, r3
    ldrh	r1, [r2, #0]
    add	r3, #4
    add	r0, r5, r3
    strh	r1, [r0, #0]
    ldr	r0, =0x0000FFFF
    strh	r0, [r2, #0]
    movs	r0, #217
    lsl	r0, r0, #2
    add	r2, r5, r0
    ldrh	r1, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #5
    add	r0, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r3, r5, #0
    add	r3, #36
    lsl	r0, r4, #3
    add	r0, r0, r4
    lsl	r0, r0, #2
    ldr	r1, =song_table
    add	r2, r0, r1
    ldrh	r1, [r2, #0]
    ldrh	r0, [r2, #2]
    lsl	r0, r0, #16
    orr	r1, r0
    str	r1, [r5, #20]
    add	r2, #4
    movs	r6, #192
    movs	r1, #0
    movs	r4, #15
.L_loop:
    strb	r6, [r3, #20]
    ldrh	r0, [r2, #0]
    strh	r0, [r3, #4]
    strb	r1, [r3, #26]
    add	r2, #2
.L_F_080F0CE0:
    add	r3, #32
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    ldr	r1, =SoundDriver_unk_38B
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    sub	r4, r0, #1
    cmp	r4, #0
    blt	.L_skip_5
    lsl	r0, r4, #5
    add	r0, r5, r0
    add	r0, #62
    movs	r1, #1
    strb	r1, [r0, #0]
.L_skip_5:
    ldr	r0, [r5, #8]
    str	r0, [r5, #4]
    movs	r1, #0
    str	r1, [r5, #8]
    ldr	r0, [r5, #16]
    str	r0, [r5, #12]
    str	r1, [r5, #16]
    movs	r2, #221
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r1, [r0, #0]
    ldr	r3, =SoundDriver_unk_376
    add	r0, r5, r3
    strh	r1, [r0, #0]
    ldr	r0, =SoundDriver_requested_song
    add	r1, r5, r0
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
    movs	r1, #217
    lsl	r1, r1, #2
    add	r2, r5, r1
    ldrh	r1, [r2, #0]
    movs	r0, #128
    orr	r0, r1
    ldr	r1, =0x0000AFFF
    and	r0, r1
    strh	r0, [r2, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
