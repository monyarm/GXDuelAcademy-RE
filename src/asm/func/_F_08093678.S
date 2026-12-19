.file "_F_08093678.S"
.thumb
F_08093678:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    movs	r0, #0
    str	r0, [sp, #8]
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    str	r0, [sp, #12]
    ldr	r1, =PlayerDuelData
    ldrb	r3, [r1, #27]
    lsr	r2, r3, #7
    movs	r0, #63
    ldrb	r4, [r1, #28]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r2
    add	r2, r0, #0
    cmp	r2, #10
    bls	.L_skip
    movs	r5, #9
    str	r5, [sp, #0]
    b	.L_skip_2
    .ltorg
.L_skip:
    cmp	r2, #0
    bne	.L_skip_3
    movs	r7, #0
    str	r7, [sp, #0]
    b	.L_skip_2
.L_skip_3:
    sub	r0, #1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #0]
.L_skip_2:
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r3, =UnkRam_02024D74 - PlayerDuelData
    add	r1, r1, r3
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r1, r0, #0
    cmp	r1, #10
    bls	.L_skip_4
    movs	r4, #9
    str	r4, [sp, #4]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r1, #0
    bne	.L_skip_6
    movs	r5, #0
    str	r5, [sp, #4]
    b	.L_skip_5
.L_skip_6:
    sub	r0, #1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #4]
.L_skip_5:
    ldr	r1, =DuelFieldState
    ldrh	r2, [r1, #4]
    movs	r0, #128
    lsl	r0, r0, #2
    and	r0, r2
    add	r6, r1, #0
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =0x0000FDFF
    and	r0, r2
    strh	r0, [r6, #4]
    ldr	r1, =UnkRam_02028234
    movs	r0, #3
    neg	r0, r0
    ldrb	r7, [r1, #0]
    and	r0, r7
    strb	r0, [r1, #0]
.L_skip_7:
    movs	r0, #64
    ldr	r1, [sp, #12]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    add	r5, r6, #0
    add	r5, #41
    ldrb	r2, [r5, #0]
    sub	r0, r2, #1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #3
    bls	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    add	r0, r2, #1
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    cmp	r3, #4
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    cmp	r3, #4
    bgt	.L_skip_14
    cmp	r3, #3
    beq	.L_skip_15
    b	.L_skip_16
    .ltorg
.L_skip_14:
    cmp	r3, #5
    beq	.L_skip_17
    b	.L_skip_16
.L_skip_17:
    ldr	r2, =PlayerDuelData
    ldr	r4, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r2, r4
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r7, =PlayerDuelData
    ldr	r0, =UnkRam_02024D74 - PlayerDuelData
    add	r1, r7, r0
    movs	r7, #63
    add	r0, r7, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r4, r0, #1
    orr	r4, r2
    cmp	r4, #0
    beq	.L_skip_18
    strb	r3, [r5, #0]
    add	r0, r6, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    beq	.L_skip_19
    cmp	r0, #7
    beq	.L_skip_20
    sub	r0, #1
    ldr	r1, [sp, #4]
    mul	r0, r1
    movs	r1, #5
    bl	__divsi3
    ldr	r2, [sp, #4]
    sub	r0, r2, r0
    b	.L_skip_21
    .ltorg
.L_skip_19:
    add	r0, r6, #0
    add	r0, #42
    mov	r3, sp
    ldrb	r3, [r3, #4]
    strb	r3, [r0, #0]
    b	.L_skip_9
.L_skip_20:
    add	r1, r6, #0
    add	r1, #42
    b	.L_skip_22
.L_skip_18:
    ldr	r0, =PlayerDuelData
    ldrb	r0, [r0, #27]
    lsr	r1, r0, #7
    add	r0, r7, #0
    ldr	r2, =PlayerDuelData
    ldrb	r2, [r2, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, #0
    beq	.L_skip_23
    strb	r4, [r5, #0]
    add	r0, r6, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    beq	.L_skip_24
    cmp	r0, #7
    beq	.L_skip_25
    sub	r0, #1
    ldr	r3, [sp, #0]
    mul	r0, r3
    movs	r1, #5
    bl	__divsi3
.L_skip_21:
    add	r1, r6, #0
    add	r1, #42
    strb	r0, [r1, #0]
    b	.L_skip_9
    .ltorg
.L_skip_24:
    add	r0, r6, #0
    add	r0, #42
    strb	r4, [r0, #0]
    b	.L_skip_9
.L_skip_25:
    add	r0, r6, #0
    add	r0, #42
    mov	r4, sp
    ldrb	r4, [r4, #0]
    strb	r4, [r0, #0]
    b	.L_skip_9
.L_skip_23:
    movs	r0, #1
    strb	r0, [r5, #0]
    b	.L_skip_9
.L_skip_15:
    strb	r3, [r5, #0]
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    cmp	r0, #7
    beq	.L_skip_26
    cmp	r0, #7
    bgt	.L_skip_27
    cmp	r0, #1
    beq	.L_skip_28
    b	.L_skip_9
.L_skip_27:
    cmp	r0, #8
    beq	.L_skip_29
    b	.L_skip_9
.L_skip_29:
    movs	r0, #7
    strb	r0, [r1, #0]
    b	.L_skip_9
.L_skip_26:
    movs	r0, #6
    ldrb	r7, [r6, #3]
    and	r0, r7
    cmp	r0, #4
    beq	.L_skip_30
    b	.L_skip_9
.L_skip_30:
    movs	r0, #2
    strb	r0, [r5, #0]
    movs	r0, #8
    strb	r0, [r1, #0]
    b	.L_skip_9
.L_skip_28:
    movs	r0, #6
    ldrb	r2, [r6, #3]
    and	r0, r2
    cmp	r0, #4
    bne	.L_skip_9
.L_skip_22:
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_skip_9
.L_skip_13:
    strb	r3, [r5, #0]
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #6
    ldrb	r3, [r6, #3]
    and	r0, r3
    cmp	r0, #4
    bne	.L_skip_9
    movs	r0, #3
    strb	r0, [r5, #0]
    b	.L_skip_9
.L_skip_16:
    add	r0, r6, #0
    add	r0, #41
    strb	r3, [r0, #0]
    b	.L_skip_9
.L_skip_11:
    ldr	r4, =PlayerDuelData
    ldrb	r4, [r4, #27]
    lsr	r1, r4, #7
    movs	r0, #63
    ldr	r7, =PlayerDuelData
    ldrb	r7, [r7, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, #0
    beq	.L_skip_31
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    cmp	r0, #5
    bne	.L_skip_31
    movs	r0, #0
    strb	r0, [r5, #0]
    movs	r4, #0
    add	r0, r6, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    ldr	r1, [sp, #0]
    add	r1, #1
    mov	r9, r1
    ldr	r2, [sp, #0]
    lsl	r2, r2, #24
    mov	sl, r2
    ldr	r3, [sp, #8]
    cmp	r0, r3
    bcc	.L_skip_32
    mov	r8, r9
    add	r7, r0, #0
    ldr	r5, [sp, #4]
    add	r5, #1
.L_loop:
    add	r4, #1
    add	r0, r5, #0
    mov	r1, r8
    bl	__divsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #8]
    add	r0, r5, #1
    ldr	r1, [sp, #4]
    add	r5, r1, r0
    ldr	r2, [sp, #8]
    cmp	r7, r2
    bcs	.L_loop
.L_skip_32:
    add	r2, r6, #0
    mov	r3, r9
    sub	r0, r4, r3
    cmp	r0, #0
    blt	.L_skip_33
    sub	r1, r4, #1
    mov	r4, sl
    asr	r0, r4, #24
    sub	r1, r1, r0
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    sub	r1, r4, #1
    mov	r5, sl
    asr	r0, r5, #24
    sub	r1, r0, r1
.L_skip_34:
    add	r0, r2, #0
    add	r0, #42
    strb	r1, [r0, #0]
    b	.L_skip_9
.L_skip_31:
    add	r1, r6, #0
    add	r1, #41
    movs	r0, #1
    strb	r0, [r1, #0]
    add	r1, #1
    ldrb	r7, [r1, #0]
    lsl	r0, r7, #2
    add	r1, r7, #0
    add	r0, r0, r1
    ldr	r1, [sp, #0]
    add	r0, r0, r1
    bl	__divsi3
    add	r1, r0, #0
    add	r2, r6, #0
    add	r2, #40
    strb	r1, [r2, #0]
    lsl	r0, r1, #24
    cmp	r0, #0
    bne	.L_skip_35
    add	r0, r1, #1
    strb	r0, [r2, #0]
.L_skip_35:
    ldrb	r3, [r2, #0]
    cmp	r3, #7
    bls	.L_skip_9
    movs	r0, #7
    strb	r0, [r2, #0]
.L_skip_9:
    movs	r0, #128
    ldr	r4, [sp, #12]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_36
    b	.L_skip_37
.L_skip_36:
    add	r4, r6, #0
    add	r4, #41
    ldrb	r3, [r4, #0]
    sub	r0, r3, #1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #3
    bls	.L_skip_38
    b	.L_skip_39
.L_skip_38:
    add	r1, r0, #0
    lsl	r0, r1, #24
    asr	r3, r0, #24
    cmp	r3, #1
    bne	.L_skip_40
    b	.L_skip_41
.L_skip_40:
    cmp	r3, #1
    bgt	.L_skip_42
    cmp	r3, #0
    beq	.L_skip_43
    b	.L_skip_44
.L_skip_42:
    cmp	r3, #2
    beq	.L_skip_45
    b	.L_skip_44
.L_skip_43:
    ldr	r5, =PlayerDuelData
    ldrb	r5, [r5, #27]
    lsr	r1, r5, #7
    movs	r5, #63
    add	r0, r5, #0
    ldr	r7, =PlayerDuelData
    ldrb	r7, [r7, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, #0
    beq	.L_skip_46
    strb	r3, [r4, #0]
    add	r0, r6, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    beq	.L_skip_47
    cmp	r0, #7
    beq	.L_skip_48
    sub	r0, #1
    ldr	r1, [sp, #0]
    mul	r0, r1
    movs	r1, #5
    bl	__divsi3
    b	.L_skip_49
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_48:
    add	r0, r6, #0
    add	r0, #42
    mov	r2, sp
    ldrb	r2, [r2, #0]
    strb	r2, [r0, #0]
    b	.L_skip_37
.L_skip_46:
    ldr	r7, =PlayerDuelData
    ldr	r1, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r0, =UnkRam_02024D74 - PlayerDuelData
    add	r1, r7, r0
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_50
    movs	r0, #5
    strb	r0, [r4, #0]
    add	r0, r6, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    beq	.L_skip_51
    cmp	r0, #7
    beq	.L_skip_47
    sub	r0, #1
    ldr	r1, [sp, #4]
    mul	r0, r1
    movs	r1, #5
    bl	__divsi3
    ldr	r2, [sp, #4]
    sub	r0, r2, r0
.L_skip_49:
    add	r1, r6, #0
    add	r1, #42
    strb	r0, [r1, #0]
    b	.L_skip_37
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_51:
    add	r0, r6, #0
    add	r0, #42
    mov	r3, sp
    ldrb	r3, [r3, #4]
    strb	r3, [r0, #0]
    b	.L_skip_37
.L_skip_47:
    add	r0, r6, #0
    add	r0, #42
    strb	r3, [r0, #0]
    b	.L_skip_37
.L_skip_50:
    movs	r0, #4
    strb	r0, [r4, #0]
    b	.L_skip_37
.L_skip_45:
    strb	r3, [r4, #0]
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    cmp	r0, #1
    beq	.L_skip_52
    cmp	r0, #1
    bgt	.L_skip_53
    cmp	r0, #0
    beq	.L_skip_54
    b	.L_skip_37
.L_skip_53:
    cmp	r0, #7
    beq	.L_skip_55
    b	.L_skip_37
.L_skip_54:
    movs	r0, #1
    strb	r0, [r1, #0]
    b	.L_skip_37
.L_skip_52:
    movs	r0, #6
    ldrb	r5, [r6, #3]
    and	r0, r5
    cmp	r0, #4
    beq	.L_skip_56
    b	.L_skip_37
.L_skip_56:
    movs	r0, #3
    strb	r0, [r4, #0]
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_skip_37
.L_skip_55:
    movs	r0, #6
    ldrb	r7, [r6, #3]
    and	r0, r7
    cmp	r0, #4
    bne	.L_skip_37
    movs	r0, #8
    strb	r0, [r1, #0]
    b	.L_skip_37
.L_skip_41:
    strb	r3, [r4, #0]
    add	r1, r6, #0
    add	r1, #40
    ldrb	r0, [r1, #0]
    cmp	r0, #8
    bne	.L_skip_37
    movs	r0, #7
    strb	r0, [r1, #0]
    movs	r0, #6
    ldrb	r1, [r6, #3]
    and	r0, r1
    cmp	r0, #4
    bne	.L_skip_37
    movs	r0, #2
    strb	r0, [r4, #0]
    b	.L_skip_37
.L_skip_44:
    add	r0, r6, #0
    add	r0, #41
    strb	r1, [r0, #0]
    b	.L_skip_37
.L_skip_39:
    ldr	r2, =PlayerDuelData
    ldr	r5, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r2, r5
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r7, =PlayerDuelData
    ldr	r0, =UnkRam_02024D74 - PlayerDuelData
    add	r1, r7, r0
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_57
    lsl	r0, r3, #24
    cmp	r0, #0
    bne	.L_skip_57
    movs	r0, #5
    strb	r0, [r4, #0]
    movs	r4, #0
    add	r0, r6, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    ldr	r1, [sp, #4]
    add	r1, #1
    mov	r9, r1
    ldr	r2, [sp, #4]
    lsl	r2, r2, #24
    mov	sl, r2
    ldr	r3, [sp, #8]
    cmp	r0, r3
    bcc	.L_skip_58
    mov	r8, r9
    add	r7, r0, #0
    ldr	r5, [sp, #0]
    add	r5, #1
.L_loop_2:
    add	r4, #1
    add	r0, r5, #0
    mov	r1, r8
    bl	__divsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #8]
    add	r0, r5, #1
    ldr	r1, [sp, #0]
    add	r5, r1, r0
    ldr	r2, [sp, #8]
    cmp	r7, r2
    bcs	.L_loop_2
.L_skip_58:
    add	r2, r6, #0
    mov	r3, r9
    sub	r0, r4, r3
    cmp	r0, #0
    blt	.L_skip_59
    sub	r1, r4, #1
    mov	r4, sl
    asr	r0, r4, #24
    sub	r1, r1, r0
    b	.L_skip_60
    .ltorg
.L_skip_59:
    sub	r1, r4, #1
    mov	r5, sl
    asr	r0, r5, #24
    sub	r1, r0, r1
.L_skip_60:
    add	r0, r2, #0
    add	r0, #42
    strb	r1, [r0, #0]
    b	.L_skip_37
.L_skip_57:
    add	r1, r6, #0
    add	r1, #41
    movs	r0, #4
    strb	r0, [r1, #0]
    ldr	r7, [sp, #4]
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #1
    add	r2, r6, #0
    add	r2, #42
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #2
    add	r1, r1, r3
    sub	r0, r0, r1
    add	r1, r7, #0
    bl	__divsi3
    add	r1, r0, #0
    add	r2, r6, #0
    add	r2, #40
    strb	r1, [r2, #0]
    lsl	r0, r1, #24
    cmp	r0, #0
    bne	.L_skip_37
    add	r0, r1, #1
    strb	r0, [r2, #0]
.L_skip_37:
    movs	r0, #32
    ldr	r4, [sp, #12]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_61
    b	.L_skip_62
.L_skip_61:
    add	r7, r6, #0
    add	r7, #41
    ldrb	r4, [r7, #0]
    sub	r0, r4, #1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #3
    bhi	.L_skip_63
    add	r2, r6, #0
    add	r2, #40
    ldrb	r0, [r2, #0]
    sub	r0, #1
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    add	r3, r1, #0
    movs	r5, #6
    mov	r8, r5
    mov	r0, r8
    ldrb	r5, [r6, #3]
    and	r0, r5
    cmp	r0, #4
    bne	.L_skip_64
    lsl	r0, r1, #24
    asr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_65
    cmp	r1, #0
    bgt	.L_skip_66
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    beq	.L_skip_67
    b	.L_skip_68
.L_skip_66:
    cmp	r1, #7
    beq	.L_skip_69
    b	.L_skip_68
.L_skip_67:
    movs	r0, #8
    strb	r0, [r2, #0]
    movs	r0, #2
    strb	r0, [r7, #0]
    b	.L_skip_62
.L_skip_65:
    movs	r0, #7
    b	.L_skip_70
.L_skip_69:
    mov	r7, r8
    strb	r7, [r2, #0]
    b	.L_skip_62
.L_skip_68:
    add	r0, r6, #0
    add	r0, #40
    strb	r3, [r0, #0]
    b	.L_skip_62
.L_skip_64:
    lsl	r0, r3, #24
    asr	r1, r0, #24
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    beq	.L_skip_71
    cmp	r1, #0
    beq	.L_skip_72
    strb	r3, [r2, #0]
    b	.L_skip_62
.L_skip_71:
    movs	r0, #7
    b	.L_skip_70
.L_skip_72:
    lsl	r0, r4, #24
    lsr	r0, r0, #24
    cmp	r0, #2
    bne	.L_skip_73
    movs	r0, #8
    b	.L_skip_70
.L_skip_73:
    cmp	r0, #3
    bne	.L_skip_74
    strb	r1, [r2, #0]
    b	.L_skip_62
.L_skip_74:
    movs	r0, #7
    b	.L_skip_70
.L_skip_63:
    ldrb	r0, [r7, #0]
    cmp	r0, #0
    beq	.L_skip_75
    cmp	r0, #5
    beq	.L_skip_76
    b	.L_skip_62
.L_skip_75:
    ldr	r0, =PlayerDuelData
    ldrb	r0, [r0, #27]
    lsr	r1, r0, #7
    movs	r5, #63
    add	r0, r5, #0
    ldr	r2, =PlayerDuelData
    ldrb	r2, [r2, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, #10
    bls	.L_skip_77
    add	r4, r6, #0
    add	r4, #42
    ldrb	r3, [r4, #0]
    sub	r0, r3, #1
    strb	r0, [r4, #0]
    movs	r1, #255
    lsl	r0, r0, #24
    cmp	r0, #0
    blt	.L_skip_78
    b	.L_skip_62
.L_skip_78:
    add	r2, r6, #0
    add	r2, #43
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
    and	r0, r1
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_79
    ldr	r3, =PlayerDuelData
    ldrb	r3, [r3, #27]
    lsr	r0, r3, #7
    add	r1, r5, #0
    ldr	r5, =PlayerDuelData
    ldrb	r5, [r5, #28]
    and	r1, r5
    lsl	r1, r1, #1
    orr	r1, r0
    sub	r1, #10
    strb	r1, [r2, #0]
    movs	r0, #9
    strb	r0, [r4, #0]
    b	.L_skip_62
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_79:
    strb	r3, [r4, #0]
    b	.L_skip_62
.L_skip_77:
    cmp	r0, #0
    bne	.L_skip_80
    add	r1, r6, #0
    add	r1, #42
    strb	r0, [r1, #0]
    add	r0, r6, #0
    add	r0, #40
    movs	r1, #2
    strb	r1, [r0, #0]
    movs	r0, #1
    strb	r0, [r7, #0]
    b	.L_skip_62
.L_skip_80:
    add	r2, r6, #0
    add	r2, #42
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_62
    ldr	r7, =PlayerDuelData
    ldrb	r7, [r7, #27]
    lsr	r1, r7, #7
    add	r0, r5, #0
    ldr	r3, =PlayerDuelData
    ldrb	r3, [r3, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    sub	r0, #1
    b	.L_skip_70
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_76:
    ldr	r4, =PlayerDuelData
    ldr	r5, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r4, r5
    ldrb	r0, [r0, #0]
    lsr	r4, r0, #7
    ldr	r7, =PlayerDuelData
    ldr	r0, =UnkRam_02024D74 - PlayerDuelData
    add	r7, r7, r0
    mov	r8, r7
    movs	r1, #63
    mov	r9, r1
    mov	r0, r9
    ldrb	r2, [r7, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r4
    cmp	r0, #10
    bls	.L_skip_81
    add	r5, r6, #0
    add	r5, #42
    ldrb	r3, [r5, #0]
    mov	ip, r3
    mov	r0, ip
    add	r0, #1
    movs	r7, #0
    mov	sl, r7
    strb	r0, [r5, #0]
    movs	r3, #255
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bls	.L_skip_62
    add	r2, r6, #0
    add	r2, #44
    ldrb	r1, [r2, #0]
    add	r1, #1
    strb	r1, [r2, #0]
    and	r1, r3
    mov	r0, r9
    mov	r3, r8
    ldrb	r3, [r3, #0]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r4
    sub	r0, #10
    cmp	r1, r0
    ble	.L_skip_82
    mov	r4, sl
    strb	r4, [r2, #0]
    strb	r4, [r5, #0]
    b	.L_skip_62
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_82:
    mov	r7, ip
    strb	r7, [r5, #0]
    b	.L_skip_62
.L_skip_81:
    add	r2, r6, #0
    add	r2, #42
    ldrb	r1, [r2, #0]
    add	r1, #1
    strb	r1, [r2, #0]
    lsl	r1, r1, #24
    mov	r0, r9
    mov	r3, r8
    ldrb	r3, [r3, #0]
    and	r0, r3
    lsl	r0, r0, #1
    lsr	r1, r1, #24
    orr	r0, r4
    cmp	r1, r0
    bcc	.L_skip_62
    movs	r0, #0
.L_skip_70:
    strb	r0, [r2, #0]
.L_skip_62:
    movs	r0, #16
    ldr	r4, [sp, #12]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_83
    b	.L_skip_84
.L_skip_83:
    add	r5, r6, #0
    add	r5, #41
    ldrb	r3, [r5, #0]
    sub	r0, r3, #1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #3
    bhi	.L_skip_85
    add	r2, r6, #0
    add	r2, #40
    ldrb	r0, [r2, #0]
    add	r0, #1
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    movs	r0, #6
    ldrb	r7, [r6, #3]
    and	r0, r7
    cmp	r0, #4
    bne	.L_skip_86
    cmp	r1, #8
    beq	.L_skip_87
    cmp	r1, #8
    bgt	.L_skip_88
    cmp	r1, #1
    beq	.L_skip_89
    b	.L_skip_90
.L_skip_88:
    cmp	r1, #9
    bne	.L_skip_90
    movs	r1, #0
    movs	r0, #3
    strb	r0, [r5, #0]
.L_loop_3:
    strb	r1, [r2, #0]
    b	.L_skip_84
.L_skip_89:
    movs	r0, #2
    b	.L_skip_91
.L_skip_87:
    movs	r0, #1
    b	.L_skip_91
.L_skip_90:
    add	r0, r6, #0
    add	r0, #40
    strb	r1, [r0, #0]
    b	.L_skip_84
.L_skip_86:
    cmp	r1, #8
    beq	.L_skip_92
    cmp	r1, #9
    bne	.L_loop_3
    movs	r0, #1
    b	.L_skip_91
.L_skip_92:
    lsl	r0, r3, #24
    lsr	r0, r0, #24
    cmp	r0, #2
    beq	.L_loop_3
    cmp	r0, #3
    bne	.L_skip_93
    movs	r0, #0
    b	.L_skip_91
.L_skip_93:
    movs	r0, #1
    b	.L_skip_91
.L_skip_85:
    ldrb	r4, [r5, #0]
    cmp	r4, #0
    beq	.L_skip_94
    cmp	r4, #5
    beq	.L_skip_95
    b	.L_skip_84
.L_skip_94:
    ldr	r0, =PlayerDuelData
    ldrb	r0, [r0, #27]
    lsr	r1, r0, #7
    movs	r2, #63
    mov	r8, r2
    mov	r0, r8
    ldr	r3, =PlayerDuelData
    ldrb	r3, [r3, #28]
    and	r0, r3
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, #10
    bls	.L_skip_96
    add	r5, r6, #0
    add	r5, #42
    ldrb	r7, [r5, #0]
    mov	r9, r7
    mov	r0, r9
    add	r0, #1
    strb	r0, [r5, #0]
    movs	r1, #255
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bhi	.L_skip_97
    b	.L_skip_84
.L_skip_97:
    add	r3, r6, #0
    add	r3, #43
    ldrb	r0, [r3, #0]
    add	r0, #1
    strb	r0, [r3, #0]
    and	r0, r1
    ldr	r1, =PlayerDuelData
    ldrb	r2, [r1, #27]
    lsr	r2, r2, #7
    mov	r1, r8
    ldr	r7, =PlayerDuelData
    ldrb	r7, [r7, #28]
    and	r1, r7
    lsl	r1, r1, #1
    orr	r1, r2
    sub	r1, #10
    cmp	r0, r1
    ble	.L_skip_98
    strb	r4, [r3, #0]
    strb	r4, [r5, #0]
    b	.L_skip_84
    .ltorg
.L_skip_98:
    mov	r0, r9
    strb	r0, [r5, #0]
    b	.L_skip_84
.L_skip_96:
    add	r3, r6, #0
    add	r3, #42
    ldrb	r0, [r3, #0]
    add	r0, #1
    strb	r0, [r3, #0]
    lsl	r0, r0, #24
    ldr	r1, =PlayerDuelData
    ldrb	r1, [r1, #27]
    lsr	r2, r1, #7
    mov	r1, r8
    ldr	r5, =PlayerDuelData
    ldrb	r5, [r5, #28]
    and	r1, r5
    lsl	r1, r1, #1
    lsr	r0, r0, #24
    orr	r1, r2
    cmp	r0, r1
    bcc	.L_skip_84
    strb	r4, [r3, #0]
    b	.L_skip_84
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_95:
    ldr	r7, =PlayerDuelData
    ldr	r1, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsr	r7, r0, #7
    ldr	r2, =PlayerDuelData
    ldr	r3, =UnkRam_02024D74 - PlayerDuelData
    add	r1, r2, r3
    movs	r4, #63
    mov	r8, r4
    mov	r0, r8
    ldrb	r2, [r1, #0]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r7
    cmp	r0, #10
    bls	.L_skip_99
    add	r4, r6, #0
    add	r4, #42
    ldrb	r5, [r4, #0]
    sub	r0, r5, #1
    strb	r0, [r4, #0]
    movs	r3, #255
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_84
    add	r2, r6, #0
    add	r2, #44
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
    and	r0, r3
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_100
    mov	r0, r8
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r7
    sub	r0, #10
    strb	r0, [r2, #0]
    movs	r0, #9
    strb	r0, [r4, #0]
    b	.L_skip_84
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_100:
    strb	r5, [r4, #0]
    b	.L_skip_84
.L_skip_99:
    cmp	r0, #0
    bne	.L_skip_101
    add	r1, r6, #0
    add	r1, #42
    strb	r0, [r1, #0]
    add	r0, r6, #0
    add	r0, #40
    movs	r1, #6
    strb	r1, [r0, #0]
    movs	r0, #4
    strb	r0, [r5, #0]
    b	.L_skip_84
.L_skip_101:
    add	r2, r6, #0
    add	r2, #42
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_84
    mov	r0, r8
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r7
    sub	r0, #1
.L_skip_91:
    strb	r0, [r2, #0]
.L_skip_84:
    movs	r0, #6
    ldrb	r3, [r6, #3]
    and	r0, r3
    cmp	r0, #4
    bne	.L_skip_102
    add	r0, r6, #0
    add	r0, #41
    ldrb	r0, [r0, #0]
    bl	F_0807F454
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_102
    ldr	r0, =UnkRam_02028240
    strb	r1, [r0, #6]
.L_skip_102:
    movs	r0, #240
    ldr	r4, [sp, #12]
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_103
    ldr	r0, =DuelFieldState
    ldr	r1, =0x0000FFFD
    ldrh	r5, [r0, #4]
    and	r1, r5
    strh	r1, [r0, #4]
    movs	r1, #6
    ldrb	r0, [r0, #3]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_103
    ldr	r1, =UnkRam_02028234
    movs	r0, #3
    neg	r0, r0
    ldrb	r7, [r1, #0]
    and	r0, r7
    strb	r0, [r1, #0]
.L_skip_103:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
