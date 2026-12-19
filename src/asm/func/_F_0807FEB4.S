.file "_F_0807FEB4.S"
.thumb
F_0807FEB4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #40
    ldr	r2, =DuelState
    ldrb	r1, [r2, #16]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    str	r0, [sp, #0]
    lsr	r7, r1, #1
    ldrb	r0, [r2, #17]
    lsl	r1, r0, #26
    lsr	r1, r1, #26
    mov	r8, r1
    lsl	r0, r0, #25
    lsr	r0, r0, #31
    str	r0, [sp, #4]
    ldrb	r1, [r2, #20]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	sl, r0
    lsr	r1, r1, #1
    mov	r9, r1
    ldrb	r0, [r2, #21]
    lsl	r1, r0, #26
    lsr	r4, r1, #26
    lsr	r1, r0, #7
    str	r1, [sp, #8]
    lsl	r0, r0, #25
    lsr	r0, r0, #31
    str	r0, [sp, #12]
    ldrh	r3, [r2, #12]
    str	r3, [sp, #16]
    movs	r0, #0
    str	r0, [sp, #20]
    ldrb	r0, [r2, #15]
    cmp	r0, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r1, [sp, #0]
    lsl	r0, r1, #7
    orr	r0, r7
    mov	r2, r8
    lsl	r1, r2, #8
    orr	r0, r1
    bl	F_08008ED8
    lsl	r0, r0, #16
    lsr	r0, r0, #24
    bl	F_0807F454
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_3
    ldr	r0, =UnkRam_02028240
    strb	r1, [r0, #6]
.L_skip_3:
    ldr	r1, =UnkRam_02028240
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =DuelState
    strb	r2, [r0, #15]
    b	.L_skip_2
    .ltorg
.L_skip_4:
    ldr	r1, =DuelState
    movs	r0, #2
    strb	r0, [r1, #15]
    b	.L_skip_2
    .ltorg
.L_case_2:
    bl	F_0807F350
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    b	.L_skip_6
.L_case_3:
    mov	r3, sl
    lsl	r0, r3, #7
    mov	r1, r9
    orr	r0, r1
    lsl	r1, r4, #24
    lsr	r2, r1, #16
    orr	r2, r0
    add	r5, r1, #0
    mov	r3, r9
    cmp	r3, #15
    bhi	.L_case_8
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_7
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_7
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_7
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_9
    .word .L_case_7
.L_case_7:
    add	r0, r2, #0
    bl	F_08008C6C
    b	.L_skip_7
.L_case_9:
    mov	r0, sl
    mov	r1, r9
    add	r2, r4, #0
    bl	F_0800DF04
    lsl	r0, r0, #24
    lsr	r0, r0, #24
.L_skip_7:
    bl	F_08091FCC
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    b	.L_skip_8
.L_case_8:
    movs	r6, #0
.L_skip_8:
    ldr	r0, [sp, #16]
    cmp	r0, #0
    bne	.L_skip_9
    movs	r6, #7
.L_skip_9:
    ldr	r0, =DuelFieldState
    strh	r6, [r0, #10]
    mov	r2, sl
    lsl	r1, r2, #7
    mov	r3, r9
    orr	r1, r3
    lsr	r0, r5, #16
    orr	r0, r1
    bl	F_08008ED8
    lsl	r0, r0, #16
    lsr	r0, r0, #24
    bl	F_0807F454
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #24]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bls	.L_skip_10
    lsr	r0, r1, #30
    add	r0, #1
    lsl	r1, r0, #2
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r1, #8
.L_skip_11:
    str	r1, [sp, #28]
    ldr	r5, =UnkRam_02028240
    ldrb	r3, [r5, #6]
    mov	r0, sl
    mov	r1, r9
    add	r2, r4, #0
    bl	F_0807FC28
    add	r1, r0, #0
    ldr	r4, =DuelFieldState
    strh	r1, [r4, #12]
    lsr	r0, r1, #16
    strh	r0, [r4, #14]
    ldrb	r3, [r5, #6]
    ldr	r0, [sp, #0]
    add	r1, r7, #0
    mov	r2, r8
    bl	F_0807FC28
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r7, r0, #16
    lsr	r1, r1, #16
    mov	r8, r1
    ldrh	r1, [r4, #12]
    sub	r0, r1, r7
    strh	r0, [r4, #12]
    ldrh	r2, [r4, #14]
    mov	r3, r8
    sub	r0, r2, r3
    strh	r0, [r4, #14]
    movs	r5, #0
    ldr	r4, [sp, #4]
    cmp	r4, #0
    beq	.L_skip_12
    movs	r5, #32
    ldr	r0, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_12
    movs	r5, #96
.L_skip_12:
    mov	r1, r9
    cmp	r1, #11
    ble	.L_skip_13
    cmp	r1, #15
    beq	.L_skip_13
    ldr	r0, =UnkRam_020214E0
    movs	r1, #3
    ldrh	r0, [r0, #4]
    and	r1, r0
    cmp	r1, #2
    bgt	.L_skip_14
    cmp	r1, #1
    blt	.L_skip_14
    ldr	r1, =DuelState
    movs	r0, #3
    strb	r0, [r1, #15]
    ldr	r4, =DuelFieldState
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #10]
    cmp	r0, #7
    beq	.L_skip_16
    sub	r3, r7, #4
    movs	r0, #128
    lsl	r0, r0, #2
    add	r0, r8
    lsl	r0, r0, #16
    orr	r3, r0
    cmp	r6, #7
    beq	.L_skip_17
    movs	r0, #15
    and	r6, r0
    add	r0, r6, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_18
    .ltorg
.L_skip_17:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_18:
    ldr	r2, [sp, #8]
    cmp	r2, #1
    bne	.L_skip_19
    movs	r0, #56
    b	.L_skip_20
.L_skip_19:
    movs	r0, #52
.L_skip_20:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    movs	r0, #128
    lsl	r0, r0, #17
    orr	r5, r0
    add	r0, r3, #0
    movs	r1, #128
    add	r3, r5, #0
    bl	F_080E3574
.L_skip_16:
    ldr	r1, =DuelFieldState
    movs	r3, #128
    lsl	r3, r3, #6
    add	r0, r3, #0
    ldrh	r4, [r1, #4]
    orr	r0, r4
    b	.L_skip_21
    .ltorg
.L_skip_13:
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #10]
    cmp	r0, #7
    beq	.L_skip_22
    sub	r3, r7, #4
    movs	r0, #128
    lsl	r0, r0, #2
    add	r0, r8
    lsl	r0, r0, #16
    orr	r3, r0
    cmp	r6, #7
    beq	.L_skip_23
    movs	r0, #15
    and	r6, r0
    add	r0, r6, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_24
    .ltorg
.L_skip_23:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_24:
    ldr	r0, [sp, #8]
    cmp	r0, #1
    bne	.L_skip_25
    movs	r0, #56
    b	.L_skip_26
.L_skip_25:
    movs	r0, #52
.L_skip_26:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    movs	r0, #128
    lsl	r0, r0, #17
    orr	r5, r0
    add	r0, r3, #0
    movs	r1, #128
    add	r3, r5, #0
    bl	F_080E3574
.L_skip_22:
    ldr	r1, =DuelFieldState
    movs	r2, #128
    lsl	r2, r2, #6
    add	r0, r2, #0
    ldrh	r3, [r1, #4]
    orr	r0, r3
.L_skip_21:
    strh	r0, [r1, #4]
    ldr	r2, =DuelState
    movs	r0, #4
    strb	r0, [r2, #15]
    add	r4, r1, #0
.L_skip_15:
    ldr	r0, [r4, #0]
    ldr	r1, =~DuelFieldState_unk_0_9_MASK
    and	r0, r1
    str	r0, [r4, #0]
    movs	r3, #0
    strh	r3, [r4, #6]
    ldr	r1, =UnkRam_02028240
    ldrb	r2, [r1, #10]
    movs	r0, #1
    and	r0, r2
    add	r4, r1, #0
    cmp	r0, #0
    beq	.L_skip_27
    strh	r3, [r4, #8]
    ldr	r0, [sp, #24]
    cmp	r0, #2
    beq	.L_skip_28
    cmp	r0, #2
    bgt	.L_skip_29
    cmp	r0, #1
    beq	.L_skip_30
    b	.L_skip_31
    .ltorg
.L_skip_29:
    ldr	r1, [sp, #24]
    cmp	r1, #3
    bne	.L_skip_31
    strh	r3, [r4, #8]
    ldrh	r3, [r4, #2]
    cmp	r3, #80
    bne	.L_skip_32
    movs	r0, #2
    orr	r0, r2
    b	.L_skip_33
.L_skip_28:
    movs	r0, #48
    strh	r0, [r4, #8]
    b	.L_skip_31
.L_skip_30:
    movs	r0, #80
    strh	r0, [r4, #8]
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    bne	.L_skip_32
    movs	r0, #2
    orr	r0, r2
    b	.L_skip_33
.L_skip_32:
    movs	r0, #3
    neg	r0, r0
    and	r0, r2
.L_skip_33:
    strb	r0, [r4, #10]
.L_skip_31:
    ldrh	r1, [r4, #8]
    ldrh	r2, [r4, #2]
    sub	r0, r1, r2
    strh	r0, [r4, #8]
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_34
    movs	r0, #0
    b	.L_skip_35
.L_skip_34:
    ldrh	r0, [r4, #8]
    ldr	r1, [sp, #28]
    bl	__divsi3
.L_skip_35:
    strh	r0, [r4, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r4, #10]
    and	r0, r3
    strb	r0, [r4, #10]
.L_skip_27:
    movs	r0, #5
    bl	F_080E6D88
    b	.L_skip_2
.L_case_4:
    ldr	r6, =UnkRam_020214E0
    movs	r5, #3
    add	r0, r5, #0
    ldrb	r1, [r6, #4]
    and	r0, r1
    bl	F_0807FC98
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_36
    b	.L_skip_2
.L_skip_36:
    ldr	r2, =DuelFieldState
    ldr	r0, [r2, #0]
    ldr	r1, =~DuelFieldState_unk_0_9_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFFFE01
    ldrh	r3, [r2, #2]
    and	r0, r3
    strh	r0, [r2, #2]
    add	r0, r5, #0
    ldrh	r6, [r6, #4]
    and	r0, r6
    cmp	r0, #1
    beq	.L_skip_37
    cmp	r0, #2
    bne	.L_skip_38
    ldrh	r0, [r2, #10]
    cmp	r0, #7
    bne	.L_skip_39
.L_skip_37:
    movs	r0, #0
    strh	r0, [r2, #6]
    movs	r0, #1
    b	.L_skip_40
    .ltorg
.L_skip_39:
    ldr	r1, [pc, #60]
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
.L_skip_38:
    mov	r1, sl
    lsl	r0, r1, #7
    mov	r2, r9
    orr	r0, r2
    lsl	r1, r4, #8
    orr	r0, r1
    bl	F_08008ED8
    lsl	r0, r0, #16
    lsr	r0, r0, #24
    bl	F_0807F454
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bls	.L_skip_41
    lsr	r0, r1, #30
    add	r0, #1
    lsl	r1, r0, #2
    b	.L_skip_42
    .hword 0x0000
    ldr	r7, [sp, #0]
    lsl	r1, r0, #8
    .ltorg
.L_skip_41:
    movs	r1, #8
.L_skip_42:
    add	r5, r1, #0
    ldr	r1, =UnkRam_02028240
    ldrb	r2, [r1, #10]
    movs	r0, #1
    and	r0, r2
    add	r4, r1, #0
    cmp	r0, #0
    bne	.L_skip_43
    b	.L_skip_2
.L_skip_43:
    movs	r0, #0
    strh	r0, [r4, #8]
    cmp	r3, #2
    beq	.L_skip_44
    cmp	r3, #2
    bgt	.L_skip_45
    cmp	r3, #1
    beq	.L_skip_46
    b	.L_skip_47
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_45:
    cmp	r3, #3
    bne	.L_skip_47
    strh	r0, [r4, #8]
    ldrh	r3, [r4, #2]
    cmp	r3, #80
    bne	.L_skip_48
    movs	r0, #2
    orr	r0, r2
    b	.L_skip_49
.L_skip_44:
    movs	r0, #48
    strh	r0, [r4, #8]
    b	.L_skip_47
.L_skip_46:
    movs	r0, #80
    strh	r0, [r4, #8]
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    bne	.L_skip_48
    movs	r0, #2
    orr	r0, r2
    b	.L_skip_49
.L_skip_48:
    movs	r0, #3
    neg	r0, r0
    and	r0, r2
.L_skip_49:
    strb	r0, [r4, #10]
.L_skip_47:
    ldrh	r1, [r4, #8]
    ldrh	r2, [r4, #2]
    sub	r0, r1, r2
    strh	r0, [r4, #8]
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_50
    movs	r0, #0
    b	.L_skip_51
.L_skip_50:
    ldrh	r0, [r4, #8]
    add	r1, r5, #0
    bl	__divsi3
.L_skip_51:
    strh	r0, [r4, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r4, #10]
    and	r0, r3
    strb	r0, [r4, #10]
    b	.L_skip_2
.L_case_5:
    ldr	r1, =DuelFieldState
    ldrh	r4, [r1, #10]
    cmp	r4, #7
    bne	.L_skip_52
    mov	r0, r9
    cmp	r0, #10
    ble	.L_skip_52
    cmp	r0, #15
    bgt	.L_skip_52
    movs	r0, #0
    strh	r0, [r1, #6]
    movs	r0, #1
    b	.L_skip_40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_52:
    ldr	r0, =UnkRam_02028240
    ldrb	r3, [r0, #6]
    ldr	r0, [sp, #0]
    add	r1, r7, #0
    mov	r2, r8
    bl	F_0807FC28
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r7, r0, #16
    lsr	r1, r1, #16
    mov	r8, r1
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bls	.L_skip_53
    lsr	r0, r1, #30
    add	r0, #1
    lsl	r0, r0, #2
    b	.L_skip_54
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_53:
    movs	r0, #8
.L_skip_54:
    mov	r9, r0
    movs	r1, #0
    str	r1, [sp, #32]
    ldr	r4, =DuelFieldState
    movs	r2, #12
    ldrsh	r0, [r4, r2]
    ldrh	r5, [r4, #6]
    mul	r0, r5
    movs	r1, #12
    bl	__divsi3
    str	r0, [sp, #36]
    movs	r3, #14
    ldrsh	r0, [r4, r3]
    mul	r0, r5
    movs	r1, #12
    bl	__divsi3
    add	r6, r0, #0
    cmp	r5, #5
    bls	.L_skip_55
    movs	r0, #11
    sub	r0, r0, r5
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_55:
    movs	r0, #170
    mul	r0, r5
    movs	r1, #6
    bl	__divsi3
    add	r2, r0, #0
    movs	r0, #128
    lsl	r0, r0, #1
    sub	r2, r0, r2
    mov	r1, sl
    neg	r0, r1
    orr	r0, r1
    asr	r5, r0, #31
    movs	r0, #64
    and	r5, r0
    ldr	r3, [sp, #4]
    ldr	r0, [sp, #12]
    cmp	r3, r0
    beq	.L_skip_56
    cmp	r3, #0
    beq	.L_skip_57
    add	r5, #32
.L_skip_57:
    movs	r1, #1
    str	r1, [sp, #32]
.L_skip_56:
    ldr	r3, [sp, #36]
    add	r0, r7, r3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    mov	r1, r8
    add	r0, r1, r6
    lsl	r0, r0, #16
    sub	r6, r7, #4
    movs	r3, #128
    lsl	r3, r3, #18
    add	r0, r0, r3
    orr	r6, r0
    ldrh	r1, [r4, #10]
    cmp	r1, #7
    beq	.L_skip_58
    movs	r0, #15
    and	r0, r1
    add	r0, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_58:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_59:
    ldr	r4, [sp, #8]
    cmp	r4, #1
    bne	.L_skip_60
    movs	r0, #56
    b	.L_skip_61
.L_skip_60:
    movs	r0, #52
.L_skip_61:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r7, r0, #16
    lsl	r4, r2, #16
    ldr	r0, [sp, #32]
    cmp	r0, #0
    beq	.L_skip_62
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #6]
    lsl	r0, r0, #5
    movs	r1, #12
    bl	__divsi3
    add	r3, r5, r0
    orr	r3, r4
    b	.L_skip_63
    .ltorg
.L_skip_62:
    add	r3, r4, #0
    orr	r3, r5
.L_skip_63:
    add	r0, r6, #0
    movs	r1, #128
    add	r2, r7, #0
    bl	F_080E3574
    ldr	r1, =DuelFieldState
    movs	r2, #128
    lsl	r2, r2, #6
    add	r0, r2, #0
    ldrh	r3, [r1, #4]
    orr	r0, r3
    strh	r0, [r1, #4]
    ldr	r1, =UnkRam_02028240
    movs	r0, #2
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_64
    mov	r4, r9
    cmp	r4, #4
    bne	.L_skip_64
    movs	r0, #8
    mov	r9, r0
.L_skip_64:
    ldr	r1, =UnkRam_02028240
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #16
    cmp	r0, #0
    beq	.L_skip_65
    cmp	r0, #0
    bge	.L_skip_66
    ldrh	r3, [r1, #2]
    mov	r4, r9
    sub	r0, r3, r4
    strh	r0, [r1, #2]
    add	r0, r2, r4
    strh	r0, [r1, #8]
    ldrh	r0, [r1, #4]
    add	r0, #1
    b	.L_skip_67
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_66:
    ldrh	r0, [r1, #2]
    add	r0, r9
    strh	r0, [r1, #2]
    mov	r3, r9
    sub	r0, r2, r3
    strh	r0, [r1, #8]
    ldrh	r0, [r1, #4]
    sub	r0, #1
.L_skip_67:
    strh	r0, [r1, #4]
.L_skip_65:
    ldr	r2, =DuelFieldState
    ldrh	r1, [r2, #6]
    add	r1, #1
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, r0, r1
    strh	r0, [r2, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #11
    bhi	.L_skip_68
    b	.L_skip_2
.L_skip_68:
    movs	r0, #0
    strh	r0, [r2, #6]
.L_skip_6:
    ldr	r1, =DuelState
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    b	.L_skip_2
    .ltorg
.L_case_6:
    mov	r1, sl
    lsl	r0, r1, #7
    mov	r2, r9
    orr	r0, r2
    lsl	r1, r4, #8
    orr	r0, r1
    bl	F_08008ED8
    lsl	r0, r0, #16
    lsr	r0, r0, #24
    bl	F_0807F454
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_69
    ldr	r0, =UnkRam_02028240
    strb	r1, [r0, #6]
.L_skip_69:
    mov	r3, sl
    neg	r0, r3
    orr	r0, r3
    asr	r5, r0, #31
    movs	r0, #64
    and	r5, r0
    ldr	r0, [sp, #12]
    cmp	r0, #0
    beq	.L_skip_70
    add	r5, #32
.L_skip_70:
    ldr	r0, =UnkRam_02028240
    ldrb	r3, [r0, #6]
    mov	r0, sl
    mov	r1, r9
    add	r2, r4, #0
    bl	F_0807FC28
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r7, r0, #16
    lsr	r1, r1, #16
    mov	r8, r1
    sub	r3, r7, #4
    movs	r0, #128
    lsl	r0, r0, #2
    add	r0, r8
    lsl	r0, r0, #16
    orr	r3, r0
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #10]
    cmp	r1, #7
    beq	.L_skip_71
    movs	r0, #15
    and	r0, r1
    add	r0, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_72
    .ltorg
.L_skip_71:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_72:
    ldr	r2, [sp, #8]
    cmp	r2, #1
    bne	.L_skip_73
    movs	r0, #56
    b	.L_skip_74
.L_skip_73:
    movs	r0, #52
.L_skip_74:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    movs	r0, #128
    lsl	r0, r0, #17
    orr	r5, r0
    add	r0, r3, #0
    movs	r1, #128
    add	r3, r5, #0
    bl	F_080E3574
    ldr	r4, =DuelFieldState
    movs	r3, #128
    lsl	r3, r3, #6
    add	r0, r3, #0
    movs	r6, #0
    ldrh	r1, [r4, #4]
    orr	r0, r1
    strh	r0, [r4, #4]
    ldr	r1, =UnkRam_02028240
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #10]
    and	r0, r2
    strb	r0, [r1, #10]
    ldr	r1, =DuelState
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    movs	r3, #1
    str	r3, [sp, #20]
    add	r5, r4, #0
    add	r5, #41
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_75
    cmp	r0, #5
    bne	.L_skip_2
.L_skip_75:
    bl	F_08008CF4
    bl	F_08008C6C
    cmp	r0, #255
    bne	.L_skip_2
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_76
    cmp	r0, #5
    beq	.L_skip_77
    b	.L_skip_2
    .ltorg
.L_skip_76:
    ldr	r0, =PlayerDuelData
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r1, #0
    beq	.L_skip_78
    sub	r1, #1
    b	.L_skip_79
    .ltorg
.L_skip_78:
    add	r0, r4, #0
    add	r0, #42
    strb	r6, [r0, #0]
    ldrb	r0, [r5, #0]
    add	r0, #1
    b	.L_skip_80
.L_skip_77:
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
    cmp	r0, #0
    beq	.L_skip_81
    sub	r1, r0, #1
.L_skip_79:
    add	r0, r4, #0
    add	r0, #42
    strb	r1, [r0, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_81:
    add	r0, r4, #0
    add	r0, #42
    strb	r6, [r0, #0]
    ldrb	r0, [r5, #0]
    sub	r0, #1
.L_skip_80:
    strb	r0, [r5, #0]
.L_skip_2:
    ldr	r0, [sp, #20]
.L_skip_40:
    add	sp, #40
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
