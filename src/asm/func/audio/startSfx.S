.file "startSfx.S"
.thumb
StartSfx:
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r0, =SoundDriver
    mov	ip, r0
    movs	r0, #128
    lsl	r0, r0, #8
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip
    movs	r2, #137
    lsl	r2, r2, #2
    add	r2, ip
    movs	r3, #8
    movs	r5, #128
.L_loop:
    ldrb	r1, [r2, #31]
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r1, #14
    ldrsh	r0, [r2, r1]
    cmp	r0, r4
    beq	.L_return
.L_skip_2:
    add	r2, #40
    sub	r3, #1
    cmp	r3, #0
    bne	.L_loop
.L_skip:
    movs	r0, #218
    lsl	r0, r0, #2
    add	r0, ip
    movs	r3, #0
    movs	r2, #0
    strh	r4, [r0, #0]
    ldr	r1, =SoundDriver_sfx_volume
    add	r1, ip
    movs	r0, #16
    strb	r0, [r1, #0]
    ldr	r0, =SoundDriver_sfx_pitch
    add	r0, ip
    strh	r2, [r0, #0]
    movs	r0, #220
    lsl	r0, r0, #2
    add	r0, ip
    strh	r2, [r0, #0]
    ldr	r0, =SoundDriver_sfx_pitch_step
    add	r0, ip
    strh	r2, [r0, #0]
    movs	r0, #226
    lsl	r0, r0, #2
    add	r0, ip
    strb	r3, [r0, #0]
    mov	r0, ip
    str	r2, [r0, #0]
    ldr	r1, =SoundDriver_unk_37A
    add	r1, ip
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
    movs	r1, #222
    lsl	r1, r1, #2
    add	r1, ip
    movs	r0, #1
    neg	r0, r0
    strh	r0, [r1, #0]
    movs	r1, #223
    lsl	r1, r1, #2
    add	r1, ip
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
