.file "updateTracks.S"
.thumb
UpdateTracks:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #224
    mov	r9, r0
    ldr	r2, =0x0000037F
    add	r2, r9
    ldrb	r1, [r2, #0]
    ldr	r0, =0x00000385
    add	r0, r9
    strb	r1, [r0, #0]
    ldr	r0, =0x00000381
    add	r0, r9
    ldrb	r1, [r0, #0]
    ldr	r0, =0x00000389
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #24
    asr	r0, r0, #24
    mul	r0, r1
    asr	r5, r0, #4
    lsl	r4, r5, #8
    movs	r3, #217
    lsl	r3, r3, #2
    add	r3, r9
    ldrh	r0, [r3, #0]
    ldr	r6, =0x0000F7F7
    and	r6, r0
    strh	r6, [r3, #0]
    ldr	r0, =0x0000037E
    add	r0, r9
    ldrh	r0, [r0, #0]
    sub	r5, r4, r0
    ldrb	r7, [r2, #0]
    cmp	r5, #0
    bne	.L_skip
    movs	r0, #15
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #128
    lsl	r0, r0, #4
    add	r1, r0, #0
    add	r0, r6, #0
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =0x0000F3F7
    and	r0, r6
    strh	r0, [r3, #0]
    b	.L_skip_3
    .ltorg
.L_skip:
    cmp	r5, #0
    ble	.L_skip_4
    movs	r0, #224
    lsl	r0, r0, #2
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #4
    sub	r5, r5, r0
    cmp	r5, #0
    bge	.L_skip_5
    b	.L_skip_6
.L_skip_4:
    movs	r0, #224
    lsl	r0, r0, #2
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #4
    add	r5, r5, r0
    cmp	r5, #0
    ble	.L_skip_5
.L_skip_6:
    movs	r5, #0
.L_skip_5:
    ldr	r0, =0x0000037E
    add	r0, r9
    sub	r1, r4, r5
    strh	r1, [r0, #0]
    ldr	r0, =0x0000037F
    add	r0, r9
    ldrb	r0, [r0, #0]
    cmp	r7, r0
    beq	.L_skip_3
    movs	r2, #217
    lsl	r2, r2, #2
    add	r2, r9
    ldrh	r1, [r2, #0]
    movs	r0, #8
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_3:
    movs	r0, #217
    lsl	r0, r0, #2
    add	r0, r9
    ldrh	r1, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    cmp	r7, #0
    bne	.L_skip_7
    add	r1, sp, #188
    mov	r8, r1
    movs	r2, #15
    mov	sl, r2
    movs	r0, #0
.L_loop:
    mov	r3, r8
    str	r0, [r3, #0]
    str	r0, [r3, #4]
    movs	r4, #12
    neg	r4, r4
    add	r8, r4
    movs	r5, #1
    neg	r5, r5
    add	sl, r5
    mov	r7, sl
    cmp	r7, #0
    bge	.L_loop
    bl	.L_SoundMixerWriteRegisters
    .ltorg
.L_skip_7:
    ldr	r3, =EchoUnits
    ldr	r0, =0x00000382
    add	r0, r9
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    mvn	r0, r0
    mov	r8, r0
    movs	r0, #0
    mov	sl, r0
    mov	r1, r9
    add	r1, #36
    str	r1, [sp, #208]
    add	r7, r3, #0
    sub	r7, #12
.L_loop_2:
    add	r6, r3, #0
    ldr	r2, [r7, #24]
    mov	r4, r8
    and	r2, r4
    mov	r5, sl
    cmp	r5, #1
    bne	.L_skip_8
    ldr	r0, [r7, #44]
    cmp	r0, #0
    beq	.L_skip_8
    orr	r2, r0
    add	r7, #20
    add	r3, #20
    ldrb	r0, [r7, #23]
    strb	r0, [r7, #3]
    ldrb	r0, [r7, #20]
    strb	r0, [r7, #0]
.L_skip_8:
    ldr	r4, [r6, #4]
    cmp	r4, r2
    beq	.L_skip_9
    str	r2, [r6, #4]
.L_skip_9:
    ldrb	r4, [r6, #11]
    ldrb	r5, [r7, #28]
    cmp	r4, r5
    beq	.L_skip_10
    cmp	r4, r5
    ble	.L_skip_11
    sub	r4, #8
    cmp	r4, r5
    bge	.L_skip_12
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    add	r4, #8
    cmp	r4, r5
    ble	.L_skip_12
.L_skip_13:
    add	r4, r5, #0
.L_skip_12:
    movs	r0, #0
    strb	r4, [r6, #11]
    cmp	r4, #0
    bne	.L_skip_14
    movs	r0, #60
    strb	r0, [r6, #18]
    str	r4, [r6, #12]
    str	r4, [r6, #4]
    b	.L_skip_10
.L_skip_14:
    strb	r0, [r6, #18]
    str	r2, [r6, #4]
.L_skip_10:
    cmp	r4, #0
    bne	.L_skip_15
    ldrb	r2, [r6, #18]
    movs	r0, #18
    ldrsb	r0, [r6, r0]
    cmp	r0, #0
    blt	.L_skip_15
    ldr	r0, [r6, #4]
    movs	r1, #128
    lsl	r1, r1, #23
    orr	r0, r1
    str	r0, [r6, #4]
    sub	r0, r2, #1
    strb	r0, [r6, #18]
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_15
    mov	r0, sl
    str	r3, [sp, #216]
    bl	ClearEchoBuffer
    ldr	r3, [sp, #216]
.L_skip_15:
    ldrb	r4, [r6, #9]
    ldrb	r5, [r7, #29]
    cmp	r4, r5
    beq	.L_skip_16
    sub	r4, #6
    cmp	r4, r5
    bge	.L_skip_17
    add	r4, r5, #0
.L_skip_17:
    mov	r0, sl
    add	r1, r4, #0
    movs	r2, #0
    str	r3, [sp, #216]
    bl	SetEchoDelay
    ldr	r3, [sp, #216]
.L_skip_16:
    add	r7, #20
    add	r3, #20
    movs	r0, #1
    add	sl, r0
    mov	r1, sl
    cmp	r1, #1
    ble	.L_loop_2
    ldr	r3, =EchoUnits
    ldr	r2, [r3, #4]
    ldr	r1, [r3, #24]
    bic	r2, r1
    ldr	r0, =0x00FFFFFF
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_18
    movs	r0, #128
    lsl	r0, r0, #23
    orr	r2, r0
.L_skip_18:
    ldr	r0, =EchoVoices
    lsl	r1, r1, #1
    orr	r1, r2
    str	r1, [r0, #0]
    mov	r2, r9
    ldr	r2, [r2, #20]
    str	r2, [sp, #200]
    ldr	r6, [sp, #208]
    movs	r2, #217
    lsl	r2, r2, #2
    add	r2, r9
    ldrh	r4, [r2, #0]
    movs	r0, #128
    lsl	r0, r0, #5
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_19
    bl	.L_F_080F086C
.L_skip_19:
    movs	r0, #1
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_20
    add	r3, sp, #8
    mov	r8, r3
    movs	r5, #15
    mov	sl, r5
    movs	r0, #0
    movs	r3, #1
    movs	r2, #64
    ldr	r7, =0x00003F3F
    add	r1, r7, #0
.L_loop_3:
    strb	r0, [r6, #20]
    mov	r5, r8
    str	r0, [r5, #0]
    strb	r3, [r5, #4]
    strb	r2, [r5, #5]
    strh	r1, [r5, #8]
    movs	r7, #12
    add	r8, r7
    add	r6, #32
    movs	r5, #1
    neg	r5, r5
    add	sl, r5
    mov	r7, sl
    cmp	r7, #0
    bge	.L_loop_3
    movs	r0, #0
    movs	r1, #0
    movs	r2, #0
    bl	SetEchoVolume
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    bl	SetEchoVolume
    ldr	r1, =0xFFFFBF7E
    add	r0, r1, #0
    and	r4, r0
    movs	r0, #217
    lsl	r0, r0, #2
    add	r0, r9
    strh	r4, [r0, #0]
    bl	.L_SoundMixerWriteRegisters
    .ltorg
.L_skip_20:
    movs	r0, #192
    .hword 0x4020   @ andvc	r0, r4
    .hword 0x2800   @ cmpvc	r0, #0
    bne	.L_skip_21
    bl	.L_F_080F086C
.L_skip_21:
    movs	r1, #128
    lsl	r1, r1, #7
    add	r0, r4, #0
    and	r0, r1
    mov	r3, sp
    add	r3, #188
    str	r3, [sp, #212]
    cmp	r0, #0
    bne	.L_skip_22
    orr	r4, r1
    strh	r4, [r2, #0]
    movs	r1, #0
    ldr	r4, =0x00003F3F
    add	r0, r4, #0
    movs	r5, #15
    mov	sl, r5
.L_loop_4:
    strh	r1, [r6, #16]
    strh	r0, [r6, #24]
    add	r6, #32
    movs	r7, #1
    neg	r7, r7
    add	sl, r7
    mov	r2, sl
    cmp	r2, #0
    bge	.L_loop_4
    add	r4, r7, #0
    movs	r0, #0
    add	r1, r4, #0
    movs	r2, #0
    bl	SetVoiceEcho
    movs	r0, #1
    add	r1, r4, #0
    movs	r2, #0
    bl	SetVoiceEcho
    movs	r0, #0
    movs	r1, #0
    movs	r2, #0
    bl	SetEchoVolume
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    bl	SetEchoVolume
.L_loop_6:
    ldr	r0, =0x0000039F
    add	r0, r9
    movs	r2, #0
    movs	r1, #128
    strb	r1, [r0, #0]
    ldr	r0, =0x0000039E
    add	r0, r9
    strb	r1, [r0, #0]
    mov	r3, r9
    str	r2, [r3, #24]
    ldr	r0, =0x0000039D
    add	r0, r9
    strb	r2, [r0, #0]
    ldr	r6, [sp, #208]
    mov	sl, r2
    mov	r5, r9
    add	r5, #70
    movs	r7, #0
    movs	r3, #0
    movs	r4, #227
    lsl	r4, r4, #2
    add	r4, r9
.L_loop_5:
    ldrb	r0, [r6, #20]
    movs	r2, #254
    and	r2, r0
    strb	r2, [r6, #20]
    movs	r0, #64
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_23
    movs	r1, #128
    add	r0, r2, #0
    orr	r0, r1
    strb	r0, [r6, #20]
.L_skip_23:
    ldrb	r0, [r6, #20]
    movs	r1, #216
    and	r1, r0
    strb	r1, [r6, #20]
    ldrb	r0, [r6, #26]
    cmp	r0, #0
    beq	.L_skip_24
    movs	r0, #1
    strb	r0, [r6, #26]
.L_skip_24:
    strh	r3, [r6, #6]
    strh	r3, [r6, #8]
    strh	r3, [r6, #2]
    strh	r3, [r6, #14]
    strh	r3, [r6, #18]
    strb	r3, [r6, #27]
    strh	r3, [r6, #30]
    mov	r1, sl
    add	r0, r4, r1
    strb	r3, [r0, #0]
    add	r6, #32
    movs	r2, #1
    add	sl, r2
    mov	r0, sl
    cmp	r0, #15
    ble	.L_loop_5
    movs	r1, #0
    movs	r0, #128
    strb	r0, [r5, #0]
    ldr	r2, [sp, #208]
    strb	r0, [r2, #2]
    ldr	r0, =REG_SOUND3CNT_H
    strh	r1, [r0, #0]
    mov	r0, r9
    movs	r2, #0
    bl	SoundLoadWaveData
.L_skip_22:
    mov	r3, r9
    ldr	r0, [r3, #24]
    add	r0, #1
    str	r0, [r3, #24]
    ldr	r4, [sp, #212]
    mov	r8, r4
    movs	r6, #129
    lsl	r6, r6, #2
    add	r6, r9
    movs	r5, #15
    mov	sl, r5
.L_loop_10:
    movs	r0, #0
    mov	r7, r8
    strh	r0, [r7, #8]
    movs	r0, #0
    str	r0, [r7, #0]
    str	r0, [r7, #4]
    movs	r1, #0
    strb	r1, [r7, #3]
    ldrb	r1, [r6, #20]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    ldrh	r0, [r6, #24]
    strh	r0, [r7, #8]
    ldrb	r1, [r6, #20]
    movs	r2, #1
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_27
    add	r0, r1, #0
    orr	r0, r2
    strb	r0, [r6, #20]
    movs	r3, #0
    b	.L_skip_28
    .ltorg
.L_skip_27:
    ldrh	r0, [r6, #12]
    sub	r0, #1
    strh	r0, [r6, #12]
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_29
    b	.L_skip_30
.L_skip_29:
    ldrh	r3, [r6, #6]
    ldrh	r2, [r6, #4]
.L_loop_9:
    ldr	r4, [sp, #200]
    add	r0, r4, r2
    add	r7, r0, r3
    add	r3, #1
    ldrb	r4, [r7, #0]
    cmp	r4, #252
    ble	.L_skip_31
    cmp	r4, #255
    bne	.L_skip_32
    ldrb	r0, [r7, #1]
    cmp	r0, #0
    beq	.L_skip_33
    b	.L_loop_6
.L_skip_33:
    movs	r2, #217
    lsl	r2, r2, #2
    add	r2, r9
    ldrh	r1, [r2, #0]
    movs	r0, #1
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_34
.L_skip_32:
    ldrb	r1, [r6, #20]
    movs	r0, #64
    and	r0, r1
    movs	r1, #0
    strb	r0, [r6, #20]
    cmp	r4, #253
    bne	.L_skip_35
    strb	r1, [r6, #20]
.L_skip_35:
    mov	r5, r8
    ldrh	r0, [r5, #4]
    cmp	r0, #0
    beq	.L_skip_34
    b	.L_skip_26
.L_skip_34:
    movs	r0, #0
    strb	r0, [r6, #3]
    mov	r7, r8
    strh	r0, [r7, #2]
    ldrh	r0, [r6, #0]
    strh	r0, [r7, #0]
    movs	r0, #64
    strb	r0, [r7, #5]
    strb	r0, [r7, #4]
    b	.L_skip_26
.L_skip_31:
    cmp	r4, #239
    bgt	.L_skip_36
    b	.L_skip_37
.L_skip_36:
    cmp	r4, #251
    bne	.L_skip_38
    ldrb	r1, [r7, #1]
    ldr	r0, =0x0000039E
    add	r0, r9
    strb	r1, [r0, #0]
.L_loop_7:
    add	r3, #1
    b	.L_skip_39
    .ltorg
.L_skip_38:
    cmp	r4, #250
    bne	.L_skip_40
    ldrb	r0, [r6, #20]
    movs	r2, #247
    and	r2, r0
    movs	r1, #0
    strb	r2, [r6, #20]
    movs	r5, #1
    ldrsb	r5, [r7, r5]
    cmp	r5, #0
    beq	.L_loop_7
    movs	r0, #231
    lsl	r0, r0, #2
    add	r0, r9
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #24
    asr	r0, r0, #24
    cmp	r0, #0
    bne	.L_loop_7
    movs	r1, #8
    add	r0, r2, #0
    orr	r0, r1
    strb	r0, [r6, #20]
    b	.L_loop_7
.L_skip_40:
    cmp	r4, #249
    bne	.L_skip_41
    ldrb	r5, [r7, #1]
    add	r3, #1
    asr	r4, r5, #4
    movs	r0, #15
    and	r0, r5
    sub	r5, r0, #1
    cmp	r5, #0
    bge	.L_skip_42
    movs	r0, #0
    add	r1, r4, #0
    movs	r2, #0
    str	r3, [sp, #216]
    bl	SetVoiceEcho
    movs	r0, #1
    add	r1, r4, #0
    movs	r2, #0
    bl	SetVoiceEcho
    b	.L_skip_43
.L_skip_42:
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #1
    str	r3, [sp, #216]
    bl	SetVoiceEcho
.L_skip_43:
    ldr	r3, [sp, #216]
.L_skip_41:
    cmp	r4, #248
    bne	.L_skip_44
    ldrb	r5, [r7, #1]
    add	r3, #1
    cmp	r5, #127
    ble	.L_skip_45
    add	r1, r5, #0
    sub	r1, #128
    movs	r0, #1
    b	.L_skip_46
.L_skip_45:
    movs	r0, #0
    add	r1, r5, #0
.L_skip_46:
    movs	r2, #1
    str	r3, [sp, #216]
    bl	SetEchoDelay
    ldr	r3, [sp, #216]
    b	.L_skip_39
.L_skip_44:
    cmp	r4, #247
    bne	.L_skip_47
    ldrb	r5, [r7, #1]
    add	r3, #1
    cmp	r5, #127
    ble	.L_skip_48
    add	r1, r5, #0
    sub	r1, #128
    movs	r0, #1
    b	.L_skip_49
.L_skip_48:
    movs	r0, #0
    add	r1, r5, #0
.L_skip_49:
    movs	r2, #0
    str	r3, [sp, #216]
    bl	SetEchoVolume
    ldr	r3, [sp, #216]
    b	.L_skip_39
.L_skip_47:
    cmp	r4, #246
    bne	.L_skip_50
    ldrb	r5, [r7, #1]
    add	r3, #1
    cmp	r5, #99
    ble	.L_skip_51
    movs	r4, #27
    ldrsb	r4, [r6, r4]
    ldrb	r0, [r6, #3]
    cmp	r0, #0
    bne	.L_skip_52
    b	.L_skip_39
.L_skip_52:
    cmp	r4, #0
    bgt	.L_skip_53
    b	.L_skip_39
.L_skip_53:
    mov	r0, r9
    ldr	r1, [r0, #12]
    cmp	r1, #0
    bne	.L_skip_54
    b	.L_skip_39
.L_skip_54:
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r5, [r0, #0]
    cmp	r5, #0
    bgt	.L_skip_55
    b	.L_skip_39
.L_skip_55:
    ldr	r0, =0x000083FF
    and	r5, r0
    ldrb	r0, [r6, #2]
    cmp	r0, r5
    bne	.L_skip_56
    b	.L_skip_39
.L_skip_56:
    strh	r5, [r6, #28]
    add	r0, r5, #0
    strb	r0, [r6, #2]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r1, r8
    strh	r0, [r1, #6]
    ldrh	r0, [r6, #0]
    strh	r0, [r1, #0]
    movs	r0, #128
    strb	r0, [r1, #5]
    ldrh	r0, [r6, #2]
    strh	r0, [r1, #2]
    b	.L_skip_39
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_51:
    strb	r5, [r6, #27]
    b	.L_skip_39
.L_skip_50:
    cmp	r4, #245
    bne	.L_skip_57
    ldrb	r0, [r7, #1]
    strb	r0, [r6, #17]
    b	.L_loop_7
.L_skip_57:
    cmp	r4, #244
    bne	.L_skip_58
    ldrb	r0, [r7, #1]
    strb	r0, [r6, #16]
    b	.L_loop_7
.L_skip_58:
    cmp	r4, #243
    bne	.L_skip_59
    mov	r2, sl
    cmp	r2, #3
    ble	.L_skip_60
    add	r3, #2
.L_skip_60:
    ldrh	r0, [r6, #4]
    add	r0, r0, r3
    strh	r0, [r6, #4]
    movs	r3, #0
    b	.L_skip_39
.L_skip_59:
    cmp	r4, #242
    bne	.L_skip_61
    add	r3, #1
    ldrb	r4, [r7, #1]
    cmp	r4, #127
    ble	.L_skip_62
    add	r3, #1
    movs	r0, #15
    and	r0, r4
    lsl	r4, r0, #8
    ldrb	r0, [r7, #2]
    orr	r4, r0
    ldr	r5, =0xFFFFFC00
    add	r4, r4, r5
    b	.L_skip_63
    .ltorg
.L_skip_62:
    sub	r4, #64
.L_skip_63:
    ldrh	r0, [r6, #28]
    mov	r7, r8
    strh	r0, [r7, #6]
    ldrh	r0, [r6, #0]
    add	r0, r0, r4
    strh	r0, [r7, #0]
    ldrb	r0, [r7, #5]
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r7, #5]
    strh	r4, [r6, #30]
    b	.L_skip_39
.L_skip_61:
    cmp	r4, #241
    bne	.L_skip_64
    add	r3, #1
    ldrb	r0, [r7, #1]
    lsr	r0, r0, #1
    strb	r0, [r6, #15]
    ldrb	r0, [r6, #20]
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r6, #20]
    b	.L_skip_39
.L_skip_64:
    cmp	r4, #240
    beq	.L_skip_65
    b	.L_skip_39
.L_skip_65:
    ldrb	r5, [r7, #1]
    cmp	r5, #63
    bgt	.L_skip_66
    strb	r5, [r6, #24]
    mov	r0, r8
    strb	r5, [r0, #8]
    movs	r0, #63
    strb	r0, [r6, #25]
    mov	r1, r8
    strb	r0, [r1, #9]
    b	.L_skip_67
.L_skip_66:
    movs	r0, #63
    strb	r0, [r6, #24]
    mov	r2, r8
    strb	r0, [r2, #8]
    movs	r0, #127
    sub	r0, r0, r5
    strb	r0, [r6, #25]
    strb	r0, [r2, #9]
.L_skip_67:
    add	r3, #1
    mov	r4, r8
    ldrb	r0, [r4, #5]
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r4, #5]
    b	.L_skip_39
.L_skip_37:
    cmp	r4, #223
    ble	.L_skip_68
    movs	r0, #227
    lsl	r0, r0, #2
    add	r0, r9
    add	r0, sl
    movs	r1, #0
    strb	r1, [r0, #0]
.L_skip_28:
    movs	r5, #0
    strh	r5, [r6, #18]
    movs	r4, #0
    ldrh	r0, [r6, #0]
    mov	r7, r8
    strh	r0, [r7, #0]
    movs	r0, #64
    strb	r0, [r7, #5]
.L_loop_8:
    strb	r4, [r6, #3]
    ldrb	r0, [r6, #2]
    mov	r1, r8
    strb	r0, [r1, #2]
    movs	r2, #1
    strb	r2, [r1, #4]
    b	.L_skip_39
.L_skip_68:
    cmp	r4, #207
    ble	.L_skip_69
    movs	r0, #8
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_70
    movs	r0, #7
    and	r4, r0
    b	.L_skip_71
.L_skip_70:
    ldrb	r4, [r7, #1]
    add	r7, #1
    add	r3, #1
.L_skip_71:
    ldrb	r5, [r7, #1]
    mov	r7, sl
    cmp	r7, #2
    bgt	.L_skip_72
    lsl	r5, r5, #5
    strh	r5, [r6, #0]
    ldrh	r0, [r6, #30]
    add	r0, r0, r5
    mov	r1, r8
    strh	r0, [r1, #0]
    b	.L_skip_73
.L_skip_72:
    mov	r2, r8
    strh	r5, [r2, #0]
    strh	r5, [r6, #0]
.L_skip_73:
    movs	r7, #1
    mov	r5, r8
    strb	r7, [r5, #5]
    add	r3, #1
    ldrb	r0, [r6, #16]
    cmp	r0, #0
    beq	.L_skip_74
    movs	r0, #255
    strb	r0, [r6, #18]
.L_skip_74:
    ldrb	r0, [r6, #17]
    cmp	r0, #0
    beq	.L_loop_8
    movs	r0, #255
    strb	r0, [r6, #19]
    b	.L_loop_8
.L_skip_69:
    cmp	r4, #191
    ble	.L_skip_75
    movs	r0, #8
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_76
    movs	r0, #7
    and	r4, r0
    b	.L_skip_77
.L_skip_76:
    ldrb	r4, [r7, #1]
    add	r3, #1
.L_skip_77:
    ldrh	r0, [r6, #0]
    mov	r1, r8
    strh	r0, [r1, #0]
    movs	r2, #1
    strb	r2, [r1, #5]
    b	.L_loop_8
.L_skip_75:
    cmp	r4, #159
    bgt	.L_skip_78
    b	.L_skip_79
.L_skip_78:
    movs	r5, #7
    and	r5, r4
    movs	r0, #8
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_80
    ldrb	r5, [r7, #1]
    add	r7, #1
    add	r3, #1
.L_skip_80:
    movs	r0, #0
    str	r0, [sp, #204]
    ldrb	r2, [r7, #1]
    cmp	r2, #239
    ble	.L_skip_81
    add	r7, #1
    add	r3, #1
    movs	r0, #15
    and	r0, r2
    lsl	r2, r0, #8
    ldrb	r0, [r7, #1]
    orr	r2, r0
.L_skip_81:
    strb	r5, [r6, #3]
    movs	r5, #27
    ldrsb	r5, [r6, r5]
    cmp	r5, #0
    ble	.L_skip_82
    mov	r1, r9
    ldr	r0, [r1, #12]
    cmp	r0, #0
    beq	.L_skip_82
    lsl	r1, r5, #1
    add	r0, r1, r0
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_82
    movs	r0, #227
    lsl	r0, r0, #2
    add	r0, r9
    add	r0, sl
    strb	r5, [r0, #0]
    mov	r2, r9
    ldr	r0, [r2, #12]
    add	r0, r1, r0
    ldrh	r2, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #7
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_83
    movs	r5, #128
    lsl	r5, r5, #5
    str	r5, [sp, #204]
.L_skip_83:
    movs	r0, #128
    lsl	r0, r0, #5
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_84
    movs	r0, #127
    strb	r0, [r6, #3]
.L_skip_84:
    ldr	r0, =0xFFFFAFFF
    and	r2, r0
.L_skip_82:
    ldrb	r5, [r6, #26]
    cmp	r5, #0
    beq	.L_skip_85
    sub	r5, #1
    mov	r0, r9
    ldr	r1, [r0, #4]
    lsl	r0, r5, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    cmp	r1, #0
    beq	.L_skip_85
    movs	r0, #128
    lsl	r0, r0, #5
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_86
    ldrb	r0, [r6, #26]
    add	r0, #2
    strb	r0, [r6, #26]
    movs	r2, #128
    lsl	r2, r2, #8
    orr	r2, r1
    ldr	r0, =0xFFFFEFFF
    and	r2, r0
    b	.L_skip_85
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_86:
    movs	r2, #128
    lsl	r2, r2, #8
    orr	r2, r1
    movs	r0, #219
    lsl	r0, r0, #2
    add	r0, r9
    movs	r5, #0
    ldrsh	r1, [r0, r5]
    str	r1, [sp, #204]
    ldrb	r0, [r6, #26]
    add	r0, #1
    strb	r0, [r6, #26]
.L_skip_85:
    movs	r0, #0
    mov	ip, r0
    mov	r1, r8
    strh	r2, [r1, #6]
    ldr	r5, =0x0000FFFF
    add	r0, r5, #0
    add	r1, r2, #0
    and	r1, r0
    strh	r1, [r6, #28]
    and	r1, r0
    strb	r1, [r6, #2]
    movs	r0, #128
    mov	r1, r8
    strb	r0, [r1, #5]
    add	r3, #1
    movs	r5, #0
    cmp	r4, #175
    ble	.L_skip_87
    movs	r0, #2
    ldrsb	r0, [r7, r0]
    lsl	r5, r0, #5
    add	r3, #1
.L_skip_87:
    ldr	r0, =CARD_CATAPULT_TURTLE
    ldr	r2, [sp, #204]
    cmp	r2, r0
    ble	.L_skip_88
    mov	r4, ip
    strh	r4, [r6, #0]
    mov	r5, r8
    strh	r4, [r5, #0]
    b	.L_skip_89
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_88:
    ldr	r7, [sp, #204]
    add	r0, r5, r7
    strh	r0, [r6, #0]
    mov	r1, r8
    strh	r0, [r1, #0]
.L_skip_89:
    ldrh	r0, [r6, #30]
    mov	r2, r8
    ldrh	r2, [r2, #0]
    add	r0, r0, r2
    mov	r4, r8
    strh	r0, [r4, #0]
    ldrh	r0, [r6, #2]
    strh	r0, [r4, #2]
    b	.L_skip_39
.L_skip_79:
    cmp	r4, #143
    ble	.L_skip_90
    strh	r2, [r6, #10]
    add	r0, r3, #3
    strh	r0, [r6, #8]
    ldr	r0, =0x0000036A
    add	r0, r9
    movs	r5, #0
    ldrsh	r1, [r0, r5]
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r0, sl
    add	r5, r0, #2
    ldr	r1, =song_table
    lsl	r0, r5, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r6, #4]
    ldrb	r1, [r7, #3]
    strb	r1, [r6, #23]
    ldrb	r3, [r7, #1]
    ldrb	r0, [r7, #2]
    lsl	r0, r0, #8
    orr	r3, r0
    movs	r0, #15
    and	r4, r0
    cmp	r4, #15
    beq	.L_skip_91
    add	r0, r1, #1
    strb	r0, [r6, #23]
.L_skip_90:
    movs	r0, #128
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_92
    movs	r0, #63
    and	r0, r4
    lsl	r4, r0, #6
    b	.L_skip_93
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_92:
    sub	r4, #4
.L_skip_93:
    mov	r7, r8
    strb	r4, [r7, #2]
    strb	r4, [r6, #2]
.L_skip_39:
    ldrh	r0, [r6, #8]
    cmp	r0, #0
    beq	.L_skip_91
    ldrb	r0, [r6, #23]
    sub	r0, #1
    strb	r0, [r6, #23]
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    bne	.L_skip_91
    ldrh	r0, [r6, #10]
    strh	r0, [r6, #4]
    ldrh	r3, [r6, #8]
    strh	r1, [r6, #8]
.L_skip_91:
    ldrh	r1, [r6, #4]
    ldr	r2, [sp, #200]
    add	r0, r2, r1
    add	r7, r0, r3
    ldrb	r5, [r7, #0]
    add	r4, r5, #0
    add	r3, #1
    add	r2, r1, #0
    cmp	r5, #223
    ble	.L_skip_94
    cmp	r5, #239
    ble	.L_skip_95
    ldrb	r1, [r7, #1]
    ldrb	r0, [r7, #2]
    lsl	r0, r0, #8
    add	r4, r1, r0
    add	r3, #2
    b	.L_skip_94
.L_skip_95:
    movs	r0, #15
    and	r5, r0
    lsl	r4, r5, #8
    ldrb	r0, [r7, #1]
    add	r4, r4, r0
    add	r3, #1
.L_skip_94:
    strh	r3, [r6, #6]
    cmp	r4, #0
    bne	.L_skip_96
    strh	r4, [r6, #12]
    b	.L_loop_9
.L_skip_96:
    ldr	r0, =0x00000376
    add	r0, r9
    ldrh	r0, [r0, #0]
    ldr	r1, =0x0000039D
    add	r1, r9
    mul	r0, r4
    ldrb	r3, [r1, #0]
    add	r4, r0, r3
    strb	r4, [r1, #0]
    asr	r0, r4, #8
    strh	r0, [r6, #12]
.L_skip_30:
    ldrb	r5, [r6, #20]
    movs	r0, #4
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_97
    movs	r0, #21
    ldrsb	r0, [r6, r0]
    sub	r4, r0, #1
    cmp	r4, #0
    bgt	.L_skip_98
    movs	r4, #0
    movs	r0, #251
    and	r0, r5
    strb	r0, [r6, #20]
    movs	r0, #64
    mov	r7, r8
    strb	r0, [r7, #5]
.L_skip_98:
    strb	r4, [r6, #21]
    ldrb	r0, [r6, #22]
    mul	r0, r4
    asr	r0, r0, #2
    strb	r0, [r6, #3]
    ldrh	r0, [r6, #0]
    mov	r1, r8
    strh	r0, [r1, #0]
    ldrh	r0, [r6, #2]
    strh	r0, [r1, #2]
    movs	r2, #1
    strb	r2, [r1, #4]
.L_skip_97:
    movs	r0, #32
    and	r5, r0
    cmp	r5, #0
    beq	.L_skip_99
    ldrb	r2, [r6, #15]
    cmp	r2, #0
    bne	.L_skip_100
    ldrb	r1, [r6, #20]
    movs	r0, #223
    and	r0, r1
    strb	r0, [r6, #20]
    strb	r2, [r6, #14]
    movs	r4, #0
    b	.L_skip_101
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_100:
    ldrb	r0, [r6, #14]
    add	r0, #24
    strb	r0, [r6, #14]
    ldr	r1, =sound_vibrato_lfo
    ldrb	r0, [r6, #14]
    lsl	r0, r0, #1
    add	r0, r0, r1
    movs	r3, #0
    ldrsh	r1, [r0, r3]
    ldrb	r0, [r6, #15]
    mul	r0, r1
    asr	r4, r0, #12
.L_skip_101:
    ldrh	r0, [r6, #30]
    ldrh	r5, [r6, #0]
    add	r0, r0, r5
    add	r0, r0, r4
    mov	r7, r8
    strh	r0, [r7, #0]
    ldrh	r0, [r6, #2]
    strh	r0, [r7, #2]
    ldrh	r0, [r6, #28]
    strh	r0, [r7, #6]
    ldrb	r0, [r7, #5]
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r7, #5]
.L_skip_99:
    ldrb	r2, [r6, #3]
    ldrh	r4, [r6, #18]
    cmp	r4, #0
    beq	.L_skip_102
    movs	r0, #255
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_103
    ldrb	r0, [r6, #16]
    sub	r5, r4, r0
    cmp	r5, #0
    bge	.L_skip_104
    movs	r5, #0
.L_skip_104:
    strb	r5, [r6, #18]
    ldr	r1, =0x0000010F
    sub	r0, r1, r4
    mul	r0, r2
    asr	r4, r0, #8
    sub	r1, r1, r5
    add	r0, r2, #0
    mul	r0, r1
    asr	r2, r0, #8
    cmp	r4, r2
    beq	.L_skip_102
    mov	r1, r8
    ldrb	r0, [r1, #5]
    cmp	r0, #0
    bne	.L_skip_105
    ldrh	r0, [r6, #0]
    strh	r0, [r1, #0]
.L_skip_105:
    mov	r3, r8
    strb	r2, [r3, #3]
    ldrb	r0, [r6, #2]
    strb	r0, [r3, #2]
    movs	r4, #1
    strb	r4, [r3, #4]
    b	.L_skip_102
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_103:
    ldrb	r4, [r6, #19]
    cmp	r4, #0
    beq	.L_skip_102
    ldrb	r0, [r6, #17]
    sub	r5, r4, r0
    cmp	r5, #0
    bge	.L_skip_106
    movs	r5, #0
.L_skip_106:
    strb	r5, [r6, #19]
    add	r0, r4, #0
    add	r0, #15
    mul	r0, r2
    asr	r4, r0, #8
    add	r0, r5, #0
    add	r0, #15
    mul	r0, r2
    asr	r2, r0, #8
    cmp	r4, r2
    beq	.L_skip_102
    mov	r5, r8
    ldrb	r0, [r5, #5]
    cmp	r0, #0
    bne	.L_skip_107
    ldrh	r0, [r6, #0]
    strh	r0, [r5, #0]
.L_skip_107:
    mov	r7, r8
    strb	r2, [r7, #3]
    ldrb	r0, [r6, #2]
    strb	r0, [r7, #2]
    movs	r0, #1
    strb	r0, [r7, #4]
.L_skip_102:
    ldr	r4, =0x0000039E
    add	r4, r9
    ldrb	r0, [r4, #0]
    mul	r0, r2
    asr	r2, r0, #7
    ldr	r3, =0x0000037F
    add	r3, r9
    ldrb	r0, [r3, #0]
    mul	r0, r2
    asr	r0, r0, #4
    mov	r1, r8
    strb	r0, [r1, #3]
    ldrb	r0, [r1, #4]
    cmp	r0, #0
    bne	.L_skip_108
    ldr	r1, =0x00000385
    add	r1, r9
    ldrb	r0, [r3, #0]
    ldrb	r2, [r4, #0]
    ldrb	r1, [r1, #0]
    cmp	r0, r1
    bne	.L_skip_109
    ldr	r0, =0x0000039F
    add	r0, r9
    ldrb	r0, [r0, #0]
    cmp	r2, r0
    beq	.L_skip_108
.L_skip_109:
    ldr	r0, =0x0000039F
    add	r0, r9
    strb	r2, [r0, #0]
    ldrh	r0, [r6, #0]
    mov	r2, r8
    strh	r0, [r2, #0]
    ldrb	r0, [r6, #2]
    strb	r0, [r2, #2]
    movs	r3, #1
    strb	r3, [r2, #4]
.L_skip_108:
    ldrb	r1, [r6, #20]
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_110
    movs	r5, #0
    mov	r4, r8
    strh	r5, [r4, #4]
.L_skip_110:
    ldrb	r1, [r6, #20]
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_26
    movs	r0, #0
    mov	r7, r8
    strb	r0, [r7, #3]
.L_skip_26:
    movs	r0, #1
    neg	r0, r0
    add	sl, r0
    sub	r6, #32
    movs	r1, #12
    neg	r1, r1
    add	r8, r1
    mov	r2, sl
    cmp	r2, #0
    blt	.L_SoundMixerWriteRegisters
    b	.L_loop_10
.L_SoundMixerWriteRegisters:
    movs	r1, #225
    lsl	r1, r1, #2
    add	r1, r9
    movs	r2, #0
    movs	r0, #16
    strb	r0, [r1, #0]
    ldr	r5, =0x00000382
    add	r5, r9
    strh	r2, [r5, #0]
    movs	r4, #217
    lsl	r4, r4, #2
    add	r4, r9
    ldrh	r1, [r4, #0]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_111
    mov	r0, r9
    movs	r1, #0
    add	r2, sp, #8
    bl	UpdateSfxSlot
    add	r2, sp, #20
    mov	r0, r9
    movs	r1, #1
    bl	UpdateSfxSlot
    add	r2, sp, #32
    mov	r0, r9
    movs	r1, #2
    bl	UpdateSfxSlot
    add	r2, sp, #44
    mov	r0, r9
    movs	r1, #3
    bl	UpdateSfxSlot
    add	r2, sp, #188
    mov	r0, r9
    movs	r1, #4
    bl	UpdateSfxSlot
    add	r2, sp, #176
    mov	r0, r9
    movs	r1, #5
    bl	UpdateSfxSlot
    add	r2, sp, #164
    mov	r0, r9
    movs	r1, #6
    bl	UpdateSfxSlot
    add	r2, sp, #152
    mov	r0, r9
    movs	r1, #7
    bl	UpdateSfxSlot
    ldrh	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_skip_111
    ldrh	r1, [r4, #0]
    ldr	r0, =0x0000FFBF
    and	r0, r1
    strh	r0, [r4, #0]
.L_skip_111:
    movs	r0, #225
    lsl	r0, r0, #2
    add	r0, r9
    ldrb	r1, [r0, #0]
    ldr	r0, =0x00000389
    add	r0, r9
    strb	r1, [r0, #0]
    add	r3, sp, #8
    mov	r8, r3
    ldr	r0, =REG_SOUNDCNT_L + 1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #4
    movs	r4, #3
    mov	sl, r4
.L_loop_11:
    mov	r7, r8
    ldrb	r5, [r7, #8]
    ldrb	r4, [r7, #9]
    asr	r1, r1, #1
    ldrh	r0, [r7, #4]
    cmp	r0, #0
    beq	.L_skip_112
    ldrb	r0, [r7, #3]
    cmp	r0, #0
    beq	.L_skip_112
    movs	r0, #136
    orr	r1, r0
    cmp	r4, r5
    bge	.L_skip_113
    movs	r0, #129
    neg	r0, r0
    and	r1, r0
.L_skip_113:
    cmp	r4, r5
    ble	.L_skip_112
    movs	r0, #9
    neg	r0, r0
    and	r1, r0
.L_skip_112:
    movs	r0, #12
    add	r8, r0
    movs	r2, #1
    neg	r2, r2
    add	sl, r2
    mov	r3, sl
    cmp	r3, #0
    bge	.L_loop_11
    movs	r3, #217
    lsl	r3, r3, #2
    add	r3, r9
    ldrh	r2, [r3, #0]
    movs	r0, #32
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_114
    add	r4, sp, #32
    ldrb	r0, [r4, #4]
    cmp	r0, #0
    beq	.L_skip_115
    ldrb	r0, [r4, #3]
    cmp	r0, #0
    beq	.L_skip_115
    movs	r0, #32
    orr	r0, r2
    strh	r0, [r3, #0]
    b	.L_skip_114
    .ltorg
.L_skip_115:
    movs	r0, #69
    neg	r0, r0
    and	r1, r0
.L_skip_114:
    ldr	r2, =REG_SOUNDCNT_L + 1
    ldrb	r0, [r2, #0]
    cmp	r0, r1
    beq	.L_skip_116
    strb	r1, [r2, #0]
.L_skip_116:
    add	r5, sp, #8
    mov	r8, r5
    ldrh	r0, [r5, #4]
    cmp	r0, #0
    beq	.L_skip_117
    ldr	r0, =sound_psg_pitch
    movs	r7, #0
    ldrsh	r1, [r5, r7]
    lsl	r1, r1, #1
    add	r1, r1, r0
.L_loop_12:
    ldrh	r5, [r1, #0]
    mov	r1, r8
    ldrb	r0, [r1, #4]
    cmp	r0, #0
    beq	.L_skip_118
    ldrb	r0, [r1, #3]
    lsl	r0, r0, #12
    ldrb	r1, [r1, #2]
    orr	r0, r1
    ldr	r1, =REG_SOUND1CNT_H
    strh	r0, [r1, #0]
    ldr	r0, =REG_SOUND1CNT_X
    strh	r5, [r0, #0]
    b	.L_skip_117
    .ltorg
.L_skip_118:
    ldr	r1, =REG_SOUND1CNT_X
    ldr	r2, =0x000007FF
    add	r0, r2, #0
    and	r5, r0
    strh	r5, [r1, #0]
.L_skip_117:
    mov	r3, r8
    ldrh	r5, [r3, #16]
    cmp	r5, #0
    beq	.L_skip_119
    movs	r4, #12
    ldrsh	r5, [r3, r4]
    cmp	r5, #0
    blt	.L_skip_120
    movs	r0, #128
    lsl	r0, r0, #7
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_121
.L_skip_120:
    ldr	r1, =sound_psg_pitch
    lsl	r0, r5, #1
    add	r0, r0, r1
    ldrh	r5, [r0, #0]
    b	.L_skip_122
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_121:
    ldr	r0, =0xFFFFBFFF
    and	r5, r0
.L_loop_13:
    movs	r0, #128
    lsl	r0, r0, #8
    orr	r5, r0
.L_skip_122:
    mov	r7, r8
    ldrb	r0, [r7, #16]
    cmp	r0, #0
    beq	.L_skip_123
    ldrb	r0, [r7, #15]
    lsl	r0, r0, #12
    ldrb	r1, [r7, #14]
    orr	r0, r1
    ldr	r1, =REG_SOUND2CNT_L
    strh	r0, [r1, #0]
    ldr	r0, =REG_SOUND2CNT_H
    strh	r5, [r0, #0]
    b	.L_skip_119
    .ltorg
.L_skip_123:
    ldr	r1, =REG_SOUND2CNT_H
    ldr	r2, =0x000007FF
    add	r0, r2, #0
    and	r5, r0
    strh	r5, [r1, #0]
.L_skip_119:
    mov	r3, r8
    ldrh	r0, [r3, #28]
    cmp	r0, #0
    beq	.L_skip_124
    ldr	r0, =sound_psg_pitch
    movs	r4, #24
    ldrsh	r1, [r3, r4]
    lsl	r1, r1, #1
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    ldr	r5, =0x000007FF
    and	r5, r0
    ldrb	r1, [r3, #27]
    cmp	r1, #0
    bne	.L_skip_125
    ldr	r0, =REG_SOUND3CNT_H
    strh	r1, [r0, #0]
    b	.L_skip_126
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_125:
    mov	r7, r8
    ldrb	r0, [r7, #28]
    cmp	r0, #0
    beq	.L_skip_126
    ldrb	r1, [r7, #26]
    ldrb	r2, [r7, #27]
    mov	r0, r9
    bl	SoundLoadWaveData
    ldr	r1, =REG_SOUND3CNT_H
    movs	r2, #128
    lsl	r2, r2, #6
    add	r0, r2, #0
    strh	r0, [r1, #0]
.L_skip_126:
    ldr	r0, =REG_SOUND3CNT_X
    strh	r5, [r0, #0]
.L_skip_124:
    mov	r3, r8
    ldrh	r5, [r3, #40]
    cmp	r5, #0
    beq	.L_skip_127
    mov	r0, r8
    add	r0, #39
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #12
    ldr	r0, =0x00000202
    and	r5, r0
    cmp	r5, #0
    bne	.L_skip_128
    ldr	r0, =REG_SOUND4CNT_L
    strh	r4, [r0, #0]
    ldr	r2, =REG_SOUND4CNT_H
    ldr	r1, =sound_noise
    movs	r4, #36
    ldrsh	r0, [r3, r4]
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #0]
    b	.L_skip_127
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_128:
    ldr	r0, =REG_SOUND4CNT_L
    strh	r4, [r0, #0]
    ldr	r1, =REG_SOUND4CNT_H
    mov	r5, r8
    ldrh	r0, [r5, #36]
    strh	r0, [r1, #0]
.L_skip_127:
    ldr	r4, =MixerVoices + 11 * MIXER_VOICE_SIZE
    movs	r7, #11
    mov	sl, r7
    movs	r0, #180
    add	r8, r0
    ldr	r1, =0x00000FFF
    mov	r9, r1
.L_loop_14:
    mov	r2, r8
    ldrh	r0, [r2, #4]
    cmp	r0, #0
    beq	.L_skip_129
    ldrb	r2, [r2, #3]
    lsl	r1, r2, #6
    ldr	r0, =sound_volume
    add	r1, r1, r0
    mov	r3, r8
    ldrb	r0, [r3, #8]
    add	r0, r1, r0
    ldrb	r0, [r0, #0]
    str	r0, [sp, #220]
    ldrb	r0, [r3, #9]
    add	r1, r1, r0
    ldrb	r6, [r1, #0]
    ldrb	r5, [r3, #5]
    cmp	r5, #0
    beq	.L_skip_130
    movs	r0, #64
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_131
    movs	r0, #0
    strb	r0, [r4, #14]
    strb	r0, [r4, #15]
    b	.L_skip_130
    .ltorg
.L_skip_131:
    movs	r0, #128
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_132
    mov	r7, r8
    ldrh	r1, [r7, #6]
    str	r6, [sp, #0]
    movs	r3, #0
    ldrsh	r0, [r7, r3]
    str	r0, [sp, #4]
    add	r0, r4, #0
    ldr	r3, [sp, #220]
    bl	PcmNoteOn
.L_skip_132:
    movs	r0, #32
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_130
    mov	r7, r8
    ldrh	r2, [r7, #6]
    movs	r1, #128
    lsl	r1, r1, #8
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_133
    ldr	r1, =sound_direct_table
    b	.L_skip_134
    .ltorg
.L_skip_133:
    ldr	r1, =sound_archive_ptr_table
.L_skip_134:
    mov	r0, r9
    and	r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r0, [r0, #0]
    bl	ScaleSampleRate
    mov	r2, r8
    movs	r3, #0
    ldrsh	r1, [r2, r3]
    lsl	r1, r1, #1
    ldr	r2, =sound_pcm_pitch
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    mul	r0, r1
    asr	r0, r0, #12
    strh	r0, [r4, #8]
.L_skip_130:
    mov	r7, r8
    ldrb	r0, [r7, #4]
    cmp	r0, #0
    bne	.L_skip_135
    movs	r0, #8
    and	r5, r0
    cmp	r5, #0
    beq	.L_skip_129
.L_skip_135:
    mov	r1, r8
    ldrb	r0, [r1, #3]
    strb	r0, [r4, #15]
    add	r2, sp, #220
    ldrb	r2, [r2, #0]
    strb	r2, [r4, #16]
    strb	r6, [r4, #17]
.L_skip_129:
    sub	r4, #24
    movs	r3, #12
    neg	r3, r3
    add	r8, r3
    movs	r5, #1
    neg	r5, r5
    add	sl, r5
    mov	r7, sl
    cmp	r7, #0
    bge	.L_loop_14
.L_F_080F086C:
    add	sp, #224
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
