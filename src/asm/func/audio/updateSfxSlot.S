.file "updateSfxSlot.S"
.thumb
UpdateSfxSlot:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r9, r0
    mov	r8, r1
    add	r7, r2, #0
    lsl	r0, r1, #2
    add	r0, r8
    lsl	r0, r0, #3
    movs	r1, #137
    lsl	r1, r1, #2
    add	r0, r0, r1
    mov	r2, r9
    add	r5, r2, r0
    ldrb	r1, [r5, #31]
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    movs	r0, #0
    strh	r0, [r7, #4]
    ldr	r6, [r5, #0]
    ldrb	r1, [r5, #31]
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #217
    lsl	r0, r0, #2
    add	r0, r9
    ldrh	r1, [r0, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_2:
    movs	r1, #15
    mov	r3, r8
    sub	r1, r1, r3
    movs	r0, #2
    movs	r2, #0
    bl	SetVoiceEcho
    movs	r1, #0
    movs	r0, #1
    strh	r0, [r5, #12]
    movs	r6, #0
    strb	r1, [r5, #31]
    strh	r6, [r5, #14]
    b	.L_skip_4
.L_skip_3:
    ldrh	r0, [r5, #38]
    strh	r0, [r7, #8]
    ldrb	r1, [r5, #31]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #64
    orr	r0, r1
    strb	r0, [r5, #31]
    ldr	r2, =0x0000037A
    add	r2, r9
    movs	r1, #0
    ldrsh	r0, [r2, r1]
    cmp	r0, #0
    bge	.L_skip_6
    movs	r1, #15
    mov	r2, r8
    sub	r1, r1, r2
    movs	r0, #2
    movs	r2, #0
    bl	SetVoiceEcho
    b	.L_skip_7
    .ltorg
.L_skip_6:
    add	r1, r5, #0
    add	r1, #33
    movs	r0, #1
    strb	r0, [r1, #0]
    movs	r3, #0
    ldrsh	r1, [r2, r3]
    movs	r0, #2
    movs	r2, #1
    bl	SetEchoVolume
    movs	r0, #222
    lsl	r0, r0, #2
    add	r0, r9
    movs	r2, #0
    ldrsh	r1, [r0, r2]
    movs	r0, #2
    movs	r2, #1
    bl	SetEchoDelay
    movs	r1, #15
    mov	r3, r8
    sub	r1, r1, r3
    movs	r0, #2
    movs	r2, #1
    bl	SetVoiceEcho
.L_skip_7:
    movs	r1, #0
    movs	r0, #0
    strh	r0, [r5, #12]
    strb	r1, [r5, #11]
    str	r0, [r5, #4]
    add	r1, r5, #0
    add	r1, #37
    movs	r0, #255
    strb	r0, [r1, #0]
    b	.L_skip_8
.L_skip_5:
    ldrb	r0, [r5, #11]
    strb	r0, [r7, #3]
    add	r1, r5, #0
    add	r1, #35
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_9
    sub	r0, #1
    strb	r0, [r1, #0]
.L_skip_9:
    add	r2, r5, #0
    add	r2, #34
    ldrb	r1, [r2, #0]
    add	r0, r3, #0
    and	r0, r1
    add	r3, r2, #0
    cmp	r0, #0
    beq	.L_skip_10
    movs	r0, #2
    strb	r0, [r7, #4]
    ldrb	r1, [r3, #0]
    movs	r0, #127
    and	r0, r1
    strb	r0, [r3, #0]
.L_skip_10:
    add	r0, r5, #0
    add	r0, #37
    movs	r1, #0
    ldrsb	r1, [r0, r1]
    add	r4, r0, #0
    cmp	r1, #0
    blt	.L_skip_11
    movs	r0, #18
    ldrsh	r1, [r5, r0]
    movs	r2, #16
    ldrsh	r0, [r5, r2]
    add	r2, r1, r0
    cmp	r2, #255
    ble	.L_skip_12
    movs	r1, #0
    ldrsb	r1, [r4, r1]
    ldrb	r3, [r5, #11]
    cmp	r3, r1
    bge	.L_skip_13
    asr	r0, r2, #8
    add	r3, r3, r0
    cmp	r3, r1
    ble	.L_skip_14
    b	.L_skip_15
.L_skip_13:
    asr	r0, r2, #8
    sub	r3, r3, r0
    cmp	r3, r1
    bge	.L_skip_14
.L_skip_15:
    add	r3, r1, #0
.L_skip_14:
    strb	r3, [r7, #3]
    movs	r0, #255
    mov	ip, r0
    strb	r3, [r5, #11]
    movs	r0, #2
    strb	r0, [r7, #4]
    cmp	r3, r1
    bne	.L_skip_16
    ldrb	r0, [r4, #0]
    mov	r1, ip
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_16:
    movs	r0, #255
    and	r2, r0
.L_skip_12:
    strh	r2, [r5, #18]
.L_skip_11:
    movs	r2, #22
    ldrsh	r3, [r5, r2]
    cmp	r3, #0
    beq	.L_skip_17
    movs	r1, #8
    ldrsh	r0, [r5, r1]
    add	r2, r0, r3
    add	r1, r0, #0
    movs	r3, #20
    ldrsh	r0, [r5, r3]
    cmp	r1, r0
    blt	.L_skip_18
    cmp	r2, r0
    bgt	.L_skip_19
    b	.L_skip_20
.L_loop_13:
    add	r6, r1, #0
    movs	r0, #0
    str	r0, [r5, #4]
    b	.L_skip_21
.L_skip_18:
    movs	r3, #20
    ldrsh	r0, [r5, r3]
    cmp	r2, r0
    blt	.L_skip_19
.L_skip_20:
    add	r2, r0, #0
    movs	r0, #0
    strh	r0, [r5, #22]
.L_skip_19:
    ldrh	r0, [r5, #24]
    strh	r0, [r7, #6]
    strh	r2, [r7, #0]
    strh	r2, [r5, #8]
    movs	r0, #34
    strb	r0, [r7, #5]
.L_skip_17:
    ldrb	r3, [r5, #31]
    movs	r4, #1
    add	r0, r4, #0
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r0, =sound_channel_map
    add	r0, r8
    ldrb	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_skip_23
    ldr	r1, =MixerVoices
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldrb	r1, [r0, #14]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_23
    b	.L_skip_24
.L_skip_23:
    movs	r0, #254
    and	r0, r3
    strb	r0, [r5, #31]
    movs	r0, #64
    strb	r0, [r7, #5]
    strh	r4, [r5, #12]
.L_skip_22:
    ldrh	r0, [r5, #12]
    sub	r0, #1
    strh	r0, [r5, #12]
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    ldrb	r1, [r5, #31]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_21
    movs	r0, #253
    and	r0, r1
    strb	r0, [r5, #31]
    movs	r0, #64
    strb	r0, [r7, #5]
.L_skip_21:
    ldrb	r1, [r5, #31]
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_27
    movs	r0, #1
    strh	r0, [r5, #12]
    b	.L_skip_28
    .ltorg
.L_loop:
    ldrb	r1, [r5, #31]
    movs	r0, #1
    orr	r0, r1
    strb	r0, [r5, #31]
    b	.L_skip_28
.L_loop_2:
    strb	r3, [r7, #8]
    add	r0, r5, #0
    add	r0, #38
    strb	r3, [r0, #0]
    movs	r0, #63
    strb	r0, [r7, #9]
    add	r1, r5, #0
    add	r1, #39
    strb	r0, [r1, #0]
    b	.L_skip_29
.L_loop_4:
    ldrb	r1, [r6, #0]
    add	r0, r5, #0
    add	r0, #36
    strb	r1, [r0, #0]
    add	r6, #1
    b	.L_skip_29
.L_loop_5:
    ldr	r0, =REG_SOUNDCNT_H
    ldrh	r1, [r0, #0]
    movs	r3, #136
    lsl	r3, r3, #8
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_6:
    ldrb	r2, [r6, #0]
    ldrb	r0, [r6, #1]
    ldrb	r1, [r6, #2]
    lsl	r1, r1, #8
    orr	r0, r1
    lsl	r0, r0, #16
    asr	r0, r0, #16
    ldrh	r1, [r5, #8]
    add	r0, r0, r1
    strh	r0, [r5, #20]
    movs	r3, #20
    ldrsh	r0, [r5, r3]
    movs	r3, #8
    ldrsh	r1, [r5, r3]
    sub	r0, r0, r1
    add	r1, r2, #0
    bl	Div
    strh	r0, [r5, #22]
    add	r6, #3
    b	.L_skip_29
.L_loop_7:
    movs	r0, #15
    and	r3, r0
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #3
    add	r0, r9
    ldr	r1, =0x00000242
    add	r0, r0, r1
    movs	r1, #1
    strb	r1, [r0, #0]
    str	r6, [r5, #0]
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_8:
    ldrb	r0, [r5, #31]
    movs	r1, #1
    orr	r0, r1
    orr	r0, r4
    strb	r0, [r5, #31]
    b	.L_skip_28
.L_loop_11:
    movs	r0, #15
    and	r3, r0
    lsl	r2, r3, #8
    ldrb	r0, [r6, #0]
    orr	r2, r0
    add	r6, #1
    strh	r2, [r7, #0]
    strh	r2, [r5, #8]
    movs	r0, #2
    b	.L_skip_30
.L_skip_27:
    ldrb	r3, [r6, #0]
    add	r6, #1
    cmp	r3, #239
    ble	.L_skip_31
    movs	r0, #15
    and	r0, r3
    lsl	r3, r0, #8
    ldrb	r0, [r6, #0]
    add	r3, r3, r0
    add	r6, #1
.L_skip_31:
    strh	r3, [r5, #12]
    ldrb	r3, [r6, #0]
    add	r6, #1
    b	.L_skip_32
.L_loop_14:
    cmp	r3, #253
    bne	.L_skip_33
.L_skip_4:
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r7, #8]
.L_skip_8:
    movs	r0, #0
    strh	r0, [r7, #0]
    strh	r0, [r7, #2]
    movs	r0, #64
    b	.L_skip_34
    .ltorg
.L_skip_33:
    cmp	r3, #252
    bne	.L_skip_35
    ldrb	r2, [r6, #0]
    add	r6, #1
    cmp	r2, #0
    bne	.L_skip_36
    ldrb	r1, [r5, #31]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_37
    movs	r0, #251
    b	.L_skip_38
.L_skip_36:
    ldrb	r1, [r5, #31]
    movs	r3, #32
    movs	r0, #32
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_39
    ldrb	r0, [r5, #30]
    sub	r0, #1
    strb	r0, [r5, #30]
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_37
    movs	r0, #223
.L_skip_38:
    and	r0, r1
    strb	r0, [r5, #31]
    add	r6, #4
    b	.L_skip_21
.L_skip_39:
    strb	r2, [r5, #30]
    add	r0, r1, #0
    orr	r0, r3
    strb	r0, [r5, #31]
    b	.L_skip_37
.L_skip_35:
    cmp	r3, #251
    beq	.L_skip_37
    cmp	r3, #249
    ble	.L_skip_40
    add	r0, r6, #4
    str	r0, [r5, #4]
.L_skip_37:
    ldrb	r1, [r6, #0]
    ldrb	r0, [r6, #1]
    lsl	r0, r0, #8
    add	r1, r1, r0
    ldrb	r0, [r6, #2]
    lsl	r0, r0, #16
    add	r1, r1, r0
    ldrb	r0, [r6, #3]
    lsl	r0, r0, #24
    add	r6, r1, r0
    b	.L_skip_21
.L_skip_40:
    cmp	r3, #249
    bne	.L_skip_41
    b	.L_loop
.L_skip_41:
    cmp	r3, #248
    bne	.L_skip_42
    ldrb	r3, [r6, #0]
    add	r6, #1
    cmp	r3, #63
    bgt	.L_skip_43
    b	.L_loop_2
.L_skip_43:
    movs	r0, #63
    strb	r0, [r7, #8]
    add	r1, r5, #0
    add	r1, #38
    strb	r0, [r1, #0]
    movs	r0, #127
    sub	r0, r0, r3
    strb	r0, [r7, #9]
    add	r2, r5, #0
    add	r2, #39
    strb	r0, [r2, #0]
    b	.L_skip_29
.L_skip_42:
    cmp	r3, #247
    bne	.L_skip_44
    ldrb	r3, [r6, #0]
    add	r6, #1
    movs	r0, #128
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_45
    movs	r0, #31
    and	r3, r0
    ldrb	r0, [r5, #29]
    lsr	r2, r0, #4
    movs	r5, #167
    lsl	r5, r5, #2
    add	r5, r9
    mov	r0, r8
    lsl	r1, r0, #2
    cmp	r2, #0
    beq	.L_skip_46
    movs	r4, #1
.L_loop_3:
    add	r0, r2, #0
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_47
    add	r0, r5, #0
    add	r0, #32
    strb	r3, [r0, #0]
.L_skip_47:
    sub	r5, #40
    asr	r2, r2, #1
    cmp	r2, #0
    bne	.L_loop_3
.L_skip_46:
    mov	r2, r8
    add	r0, r1, r2
    lsl	r0, r0, #3
    movs	r3, #137
    lsl	r3, r3, #2
    add	r0, r0, r3
    mov	r1, r9
    add	r5, r1, r0
    b	.L_skip_29
.L_skip_45:
    add	r0, r5, #0
    add	r0, #32
    strb	r3, [r0, #0]
    b	.L_skip_29
.L_skip_44:
    cmp	r3, #246
    bne	.L_skip_48
    b	.L_loop_4
.L_skip_48:
    cmp	r3, #245
    bne	.L_skip_49
    b	.L_loop_5
.L_skip_49:
    cmp	r3, #244
    bne	.L_skip_50
    ldrb	r3, [r6, #0]
    ldrb	r0, [r5, #11]
    cmp	r0, r3
    beq	.L_skip_51
    add	r0, r5, #0
    add	r0, #37
    movs	r4, #0
    strb	r3, [r0, #0]
    ldrb	r0, [r5, #11]
    sub	r2, r3, r0
    cmp	r2, #0
    bge	.L_skip_52
    neg	r2, r2
.L_skip_52:
    add	r0, r2, #1
    lsl	r2, r0, #8
    ldrb	r1, [r6, #1]
    add	r0, r2, #0
    bl	Div
    strh	r0, [r5, #16]
    strh	r4, [r5, #18]
    b	.L_skip_51
.L_skip_50:
    cmp	r3, #243
    bne	.L_skip_53
    b	.L_loop_6
.L_skip_53:
    cmp	r3, #242
    beq	.L_skip_54
    b	.L_skip_29
.L_skip_54:
    add	r1, r5, #0
    add	r1, #33
    movs	r0, #1
    strb	r0, [r1, #0]
    ldrb	r1, [r6, #0]
    movs	r0, #2
    movs	r2, #1
    bl	SetEchoVolume
    ldrb	r1, [r6, #1]
    movs	r0, #2
    movs	r2, #1
    bl	SetEchoDelay
    movs	r1, #15
    mov	r2, r8
    sub	r1, r1, r2
    movs	r0, #2
    movs	r2, #1
    bl	SetVoiceEcho
.L_skip_51:
    add	r6, #2
    b	.L_skip_29
.L_loop_12:
    cmp	r3, #159
    bgt	.L_skip_55
    b	.L_skip_56
.L_skip_55:
    add	r4, r3, #0
    cmp	r3, #191
    ble	.L_skip_57
    cmp	r3, #223
    ble	.L_skip_58
    ldrb	r1, [r6, #0]
    ldrb	r0, [r6, #1]
    lsl	r0, r0, #8
    add	r3, r1, r0
    asr	r0, r3, #4
    b	.L_skip_59
.L_skip_58:
    cmp	r3, #207
    ble	.L_skip_60
    ldrb	r1, [r6, #0]
    ldrb	r0, [r6, #1]
    lsl	r0, r0, #8
    orr	r1, r0
    lsl	r1, r1, #16
    asr	r1, r1, #16
    ldrh	r3, [r5, #8]
    add	r1, r1, r3
    strh	r1, [r7, #0]
    ldrb	r3, [r6, #2]
    add	r6, #1
    b	.L_skip_61
.L_skip_60:
    ldrb	r3, [r6, #0]
    ldrb	r0, [r6, #1]
    lsl	r0, r0, #8
    orr	r3, r0
    ldr	r1, =0xFFFFFC00
    add	r0, r1, #0
    ldrh	r2, [r5, #8]
    add	r0, r0, r2
    asr	r1, r3, #5
    add	r0, r0, r1
    strh	r0, [r7, #0]
.L_skip_61:
    movs	r0, #31
    and	r3, r0
    ldrb	r1, [r5, #11]
    add	r0, r3, r1
    b	.L_skip_62
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_57:
    cmp	r3, #175
    ble	.L_skip_63
    ldrb	r1, [r6, #0]
    ldrb	r0, [r6, #1]
    lsl	r0, r0, #8
    add	r3, r1, r0
    asr	r0, r3, #4
    movs	r2, #128
    lsl	r2, r2, #7
    add	r1, r2, #0
    orr	r0, r1
.L_skip_59:
    strh	r0, [r7, #0]
    movs	r0, #15
    and	r3, r0
    b	.L_skip_64
.L_skip_63:
    ldrb	r2, [r6, #0]
    ldrb	r0, [r6, #1]
    lsl	r0, r0, #8
    orr	r2, r0
    asr	r0, r2, #5
    ldr	r1, =0xFFFFFC00
    add	r3, r0, r1
    ldrh	r1, [r5, #8]
    ldr	r0, =0xFFFFBFFF
    and	r0, r1
    lsl	r0, r0, #16
    asr	r0, r0, #16
    add	r3, r3, r0
    movs	r1, #128
    lsl	r1, r1, #7
    add	r0, r1, #0
    orr	r3, r0
    strh	r3, [r7, #0]
    movs	r0, #31
    and	r0, r2
    ldrb	r2, [r5, #11]
    add	r0, r0, r2
.L_skip_62:
    add	r3, r0, #0
    sub	r3, #16
    cmp	r3, #0
    bge	.L_skip_65
    movs	r3, #0
.L_skip_65:
    cmp	r3, #15
    ble	.L_skip_64
    movs	r3, #15
.L_skip_64:
    add	r6, #2
    movs	r2, #3
    and	r2, r4
    movs	r0, #12
    and	r0, r4
    cmp	r0, #12
    bne	.L_skip_66
    lsl	r4, r4, #2
    ldrb	r1, [r6, #0]
    movs	r0, #128
    add	r2, r0, #0
    orr	r2, r1
    add	r6, #1
.L_skip_66:
    lsl	r0, r3, #8
    orr	r2, r0
    movs	r0, #8
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_67
    ldrh	r0, [r5, #10]
    add	r3, r5, #0
    add	r3, #34
    cmp	r0, r2
    bne	.L_skip_68
    ldrb	r1, [r3, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_69
.L_skip_68:
    strh	r2, [r5, #10]
    movs	r0, #2
    strb	r0, [r7, #4]
.L_skip_69:
    movs	r0, #2
    strb	r0, [r7, #5]
    strh	r2, [r7, #2]
    ldrb	r1, [r3, #0]
    movs	r0, #254
    and	r0, r1
    strb	r0, [r3, #0]
.L_skip_67:
    movs	r0, #4
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_70
    b	.L_skip_29
.L_skip_70:
    ldrh	r0, [r7, #0]
    strh	r0, [r5, #8]
    ldrh	r0, [r5, #10]
    cmp	r0, r2
    beq	.L_skip_71
    add	r3, r5, #0
    add	r3, #34
    ldrb	r1, [r3, #0]
    movs	r0, #1
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_71:
    strh	r2, [r5, #10]
    b	.L_skip_29
    .ltorg
.L_skip_56:
    cmp	r3, #127
    .hword 0xDD15   @ ble.n	0x80ef8b8	@ unpredictable <IT:<und>>
    .hword 0x210F   @ mov<und>	r1, #15
    .hword 0x1C18   @ add<und>	r0, r3, #0
    and	r0, r1
    strb	r0, [r7, #3]
    strb	r0, [r5, #11]
    ldrb	r2, [r6, #0]
    strb	r2, [r5, #10]
    add	r6, #1
    cmp	r3, #143
    bgt	.L_skip_72
    b	.L_skip_29
.L_skip_72:
    ldr	r3, =0xFFFF8000
    add	r0, r3, #0
    orr	r2, r0
    strh	r2, [r7, #0]
    movs	r0, #2
.L_skip_34:
    strb	r0, [r7, #5]
    strb	r0, [r7, #4]
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    .hword 0x2B6F
    ble	.L_skip_73
    b	.L_loop_7
.L_skip_73:
    cmp	r3, #95
    ble	.L_skip_74
    ldrb	r1, [r6, #0]
    ldrb	r0, [r6, #1]
    lsl	r0, r0, #8
    add	r2, r1, r0
    strh	r2, [r7, #6]
    strh	r2, [r5, #24]
    ldrb	r0, [r6, #2]
    movs	r4, #0
    strb	r0, [r7, #3]
    ldrb	r0, [r6, #2]
    strb	r0, [r5, #11]
    add	r6, #3
    ldrh	r2, [r5, #26]
    strh	r2, [r5, #8]
    movs	r0, #4
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_75
    ldrb	r1, [r6, #0]
    ldrb	r0, [r6, #1]
    lsl	r0, r0, #8
    orr	r1, r0
    add	r1, r2, r1
    strh	r1, [r5, #8]
    add	r6, #2
.L_skip_75:
    ldrh	r0, [r5, #8]
    strh	r0, [r7, #0]
    movs	r0, #128
    strb	r0, [r7, #5]
    movs	r1, #2
    movs	r0, #2
    strb	r0, [r7, #4]
    movs	r0, #8
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_76
    b	.L_skip_29
.L_skip_76:
    ldrh	r0, [r5, #12]
    cmp	r0, #0
    bne	.L_skip_77
    b	.L_loop_8
.L_skip_77:
    ldrb	r0, [r5, #31]
    orr	r0, r1
    strb	r0, [r5, #31]
    b	.L_skip_29
.L_skip_74:
    cmp	r3, #79
    ble	.L_skip_78
    movs	r0, #15
    and	r3, r0
.L_loop_10:
    strb	r3, [r5, #11]
.L_loop_9:
    strb	r3, [r7, #3]
    movs	r0, #2
    strb	r0, [r7, #4]
    b	.L_skip_29
.L_skip_78:
    cmp	r3, #63
    ble	.L_skip_79
    add	r2, r3, #0
    movs	r0, #0
    ldrsb	r0, [r6, r0]
    ldrb	r1, [r5, #11]
    add	r3, r0, r1
    cmp	r3, #0
    bge	.L_skip_80
    movs	r3, #0
.L_skip_80:
    cmp	r3, #63
    ble	.L_skip_81
    movs	r3, #63
.L_skip_81:
    add	r6, #1
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    bne	.L_loop_9
    b	.L_loop_10
.L_skip_79:
    cmp	r3, #47
    ble	.L_skip_82
    b	.L_loop_11
.L_skip_82:
    cmp	r3, #31
    ble	.L_skip_83
    movs	r0, #7
    and	r0, r3
    lsl	r0, r0, #8
    ldrb	r1, [r6, #0]
    orr	r0, r1
    ldr	r1, =0xFFFFFC00
    add	r2, r0, r1
    movs	r0, #8
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_84
    ldrh	r0, [r5, #8]
    add	r0, r0, r2
    strh	r0, [r5, #8]
    movs	r2, #0
.L_skip_84:
    ldrh	r0, [r5, #8]
    add	r0, r0, r2
    strh	r0, [r7, #0]
    movs	r0, #2
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_83:
    cmp	r3, #15
    ble	.L_skip_32
    movs	r2, #7
    and	r2, r3
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r9
    ldr	r1, =0x00000243
    add	r2, r0, r1
    ldrb	r0, [r2, #0]
    movs	r4, #239
    and	r4, r0
    movs	r1, #0
    strb	r4, [r2, #0]
    movs	r0, #8
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_28
    movs	r1, #16
    add	r0, r4, #0
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_28
    .ltorg
.L_skip_32:
    cmp	r3, #239
    bgt	.L_skip_85
    b	.L_loop_12
.L_skip_85:
    cmp	r3, #255
    bne	.L_skip_86
    ldr	r1, [r5, #4]
    cmp	r1, #0
    beq	.L_skip_87
    b	.L_loop_13
.L_skip_87:
    add	r2, r5, #0
    add	r2, #33
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_88
    strb	r1, [r2, #0]
    ldr	r0, =EchoUnits
    add	r0, #56
    ldrb	r1, [r0, #0]
    movs	r0, #70
    add	r3, r1, #0
    mul	r3, r0
    asr	r3, r3, #7
    strh	r3, [r5, #12]
    cmp	r3, #0
    bne	.L_skip_26
.L_skip_88:
    ldrb	r1, [r5, #31]
    movs	r0, #8
    orr	r0, r1
    strb	r0, [r5, #31]
    b	.L_skip_2
    .ltorg
.L_skip_86:
    cmp	r3, #254
    beq	.L_skip_89
    b	.L_loop_14
.L_skip_89:
    movs	r0, #64
.L_skip_30:
    strb	r0, [r7, #5]
.L_skip_29:
    ldrh	r0, [r5, #12]
    cmp	r0, #0
    bne	.L_skip_28
    b	.L_skip_21
.L_skip_28:
    str	r6, [r5, #0]
.L_skip_24:
    ldrb	r1, [r7, #3]
    add	r0, r5, #0
    add	r0, #32
    ldrb	r0, [r0, #0]
    mul	r0, r1
    asr	r0, r0, #4
    strb	r0, [r7, #3]
.L_skip_26:
    ldrb	r1, [r5, #31]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =0x00000382
    add	r2, r9
    mov	r3, r8
    lsl	r1, r3, #1
    movs	r0, #1
    lsl	r0, r1
    ldrh	r1, [r2, #0]
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r0, r5, #0
    add	r0, #36
    ldrb	r3, [r0, #0]
    movs	r0, #225
    lsl	r0, r0, #2
    add	r0, r9
    ldrb	r1, [r0, #0]
    cmp	r3, r1
    bge	.L_return
    strb	r3, [r0, #0]
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
