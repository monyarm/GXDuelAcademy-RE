.file "_F_08077544.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #260
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #256]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00005668
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #12
    bls	.L_skip
    bl	F_08077F44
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
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    ldrb	r4, [r0, #29]
    lsr	r7, r0, #32
    ldrb	r4, [r6, #22]
    lsr	r7, r0, #32
    ldrb	r4, [r1, #24]
    lsr	r7, r0, #32
    ldrb	r0, [r1, #27]
    lsr	r7, r0, #32
.L_case:
    ldr	r0, =0x0000566A
    add	r1, r5, r0
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =0xFFFFFE1F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =0x00005668
    add	r3, r5, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_case_2:
    ldr	r3, =card_number_to_id
    ldr	r6, =0x02019F00
    ldr	r0, [r6, #28]
    lsl	r4, r0, #15
    lsr	r1, r4, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mov	sl, r2
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000016CB
    cmp	r1, r0
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =0x00001487
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #4
    cmp	r1, r0
    blt	.L_skip_6
    b	.L_skip_3
.L_skip_6:
    sub	r0, #249
    cmp	r1, r0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    cmp	r1, r0
    bgt	.L_skip_9
    ldr	r0, =0x0000111C
    cmp	r1, r0
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    ldr	r0, =0x00001299
    cmp	r1, r0
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =0x00001466
    cmp	r1, r0
    bne	.L_skip_15
    b	.L_skip_3
.L_skip_15:
    add	r0, #21
    cmp	r1, r0
    bne	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =0x00001578
    cmp	r1, r0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #124
    cmp	r1, r0
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =0x000016C9
    cmp	r1, r0
    ble	.L_skip_23
    b	.L_skip_14
.L_skip_23:
    sub	r0, #4
    cmp	r1, r0
    bge	.L_skip_24
    b	.L_skip_14
.L_skip_24:
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =0x00001894
    cmp	r1, r0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    cmp	r1, r0
    bgt	.L_skip_27
    sub	r0, #204
    cmp	r1, r0
    bgt	.L_skip_28
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_29
    b	.L_skip_30
.L_skip_29:
    sub	r0, #227
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #116
    cmp	r1, r0
    bne	.L_skip_31
    b	.L_skip_32
.L_skip_31:
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_28:
    ldr	r0, =0x00001806
    cmp	r1, r0
    bne	.L_skip_33
    b	.L_skip_34
.L_skip_33:
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r0, =0x000018E8
    cmp	r1, r0
    bne	.L_skip_35
    b	.L_skip_36
.L_skip_35:
    cmp	r1, r0
    bgt	.L_skip_37
    sub	r0, #52
    cmp	r1, r0
    bne	.L_skip_38
    b	.L_skip_39
.L_skip_38:
    add	r0, #5
    cmp	r1, r0
    bne	.L_skip_40
    b	.L_skip_41
.L_skip_40:
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_37:
    ldr	r0, =0x000018F6
    cmp	r1, r0
    bne	.L_skip_42
    b	.L_skip_43
.L_skip_42:
    add	r0, #3
    cmp	r1, r0
    bne	.L_skip_44
    b	.L_skip_45
.L_skip_44:
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    bl	F_0806F758
.L_loop:
    cmp	r0, #0
    bne	.L_skip_46
    bl	F_08077F52
.L_skip_46:
    movs	r0, #0
    bl	F_08061574
    bl	F_08077F44
.L_skip_8:
    bl	F_0806FA30
    b	.L_loop
.L_skip_13:
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_47
    b	.L_skip_14
.L_skip_47:
    lsr	r1, r4, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    movs	r0, #0
    bl	F_08061574
    ldr	r2, =0x00005669
    add	r1, r5, r2
    bl	F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x02019F00
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    bl	F_0806FF54
    cmp	r0, #0
    bne	.L_skip_48
    b	F_08077F52
.L_skip_48:
    ldr	r2, =0x02019F00
    ldr	r1, [r2, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    movs	r0, #0
    bl	F_08061574
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00005669
    add	r1, r1, r0
    b	F_08077F48
    .ltorg
.L_skip_17:
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #17
    movs	r0, #0
    bl	F_08070450
    cmp	r0, #0
    bne	.L_skip_49
    b	F_08077F52
.L_skip_49:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    ldr	r2, =0x00FFFFFF
    movs	r0, #0
    movs	r3, #1
    bl	RecordMonsterReposition
    b	.L_skip_46
    .ltorg
.L_skip_22:
    movs	r0, #0
    bl	F_080705A0
    cmp	r0, #0
    bne	.L_skip_50
    b	F_08077F52
.L_skip_50:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    b	.L_skip_46
.L_skip_19:
    movs	r0, #0
    bl	F_080706E4
    cmp	r0, #0
    bne	.L_skip_51
    b	F_08077F52
.L_skip_51:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    b	.L_skip_46
.L_skip_32:
    bl	F_08070BCC
    cmp	r0, #0
    bne	.L_skip_52
    b	F_08077F52
.L_skip_52:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    b	.L_skip_46
.L_skip_30:
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_53
    b	.L_skip_14
.L_skip_53:
    movs	r1, #250
    lsl	r1, r1, #1
    movs	r0, #0
    bl	F_0801ABD0
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    movs	r0, #0
    bl	F_08061574
    ldr	r2, =0x00005669
    add	r1, r5, r2
    b	F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_54
    b	.L_skip_14
.L_skip_54:
    lsr	r1, r4, #24
    movs	r0, #0
    bl	F_08070CC4
    cmp	r0, #0
    bne	.L_skip_55
    b	F_08077F52
.L_skip_55:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    movs	r0, #0
    bl	F_08061574
    ldr	r2, =0x00005669
    add	r1, r5, r2
    b	F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    bl	F_08070D14
    cmp	r0, #0
    bne	.L_skip_56
    b	F_08077F52
.L_skip_56:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    b	.L_skip_46
.L_skip_39:
    movs	r0, #0
    bl	F_08070E0C
    cmp	r0, #0
    bne	.L_skip_57
    b	F_08077F52
.L_skip_57:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    b	.L_skip_46
.L_skip_41:
    bl	F_08070F90
    cmp	r0, #0
    bne	.L_skip_58
    b	F_08077F52
.L_skip_58:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    b	.L_skip_46
.L_skip_36:
    bl	F_08071088
    cmp	r0, #0
    bne	.L_skip_59
    b	F_08077F52
.L_skip_59:
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    b	.L_skip_46
.L_skip_43:
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    bl	F_08010BEC
    cmp	r0, #0
    bne	.L_skip_14
    ldr	r2, [r6, #28]
    lsl	r2, r2, #15
    lsr	r1, r2, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    movs	r0, #1
    sub	r0, r0, r1
    bl	F_08010BEC
    cmp	r0, #0
    ble	.L_skip_14
    ldr	r1, [r6, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    b	.L_skip_46
.L_skip_45:
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #15
    bne	.L_skip_14
    lsr	r1, r4, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, sl
    mul	r1, r0
    add	r1, r1, r5
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #1
    bne	.L_skip_14
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_14
    lsr	r1, r4, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    movs	r0, #0
    bl	F_08061574
    ldr	r2, =0x00005669
    add	r1, r5, r2
    b	F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r5, =PlayerDuelData
    ldr	r4, =0x02019F00
    ldr	r0, [r4, #28]
    lsl	r3, r0, #15
    lsr	r1, r3, #24
    movs	r0, #127
    mov	r8, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =0x00002B08
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #0
    blt	.L_skip_60
    cmp	r0, #4
    ble	.L_skip_61
    cmp	r0, #6
    bgt	.L_skip_60
    ldr	r0, =0x097E15F4
    ldr	r0, [r0, #0]
    bl	AskYesOrNoQuestion
    ldr	r2, =0x0000566C
    add	r1, r5, r2
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =0x00005668
    add	r2, r5, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #5
    b	.L_skip_62
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_61:
    .hword 0x4649
    cmp	r1, #0
    beq	.L_skip_63
    lsr	r1, r3, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    movs	r0, #0
    bl	F_08061574
    ldr	r3, =card_number_to_id
    ldr	r0, [r4, #28]
    lsl	r4, r0, #15
    lsr	r1, r4, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =0x00001488
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_64
    add	r0, r2, #0
    movs	r1, #131
    lsl	r1, r1, #21
    orr	r0, r1
    add	r1, r2, #0
    bl	F_080234F4
    b	.L_skip_64
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_63:
    lsr	r1, r3, #24
    ldr	r2, =0x00FFFFFF
    movs	r0, #0
    ldr	r3, [sp, #256]
    bl	RecordMonsterReposition
.L_skip_64:
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00005669
    add	r1, r1, r2
    b	F_08077F48
    .ltorg
.L_skip_60:
    ldr	r0, =0x097E15F4
    ldr	r0, [r0, #4]
    bl	AskYesOrNoQuestion
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x0000566C
    add	r1, r2, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r1, =0x00005668
    add	r2, r2, r1
    b	.L_skip_65
    .ltorg
.L_case_3:
    ldr	r0, =0x020278D0
    ldr	r2, =0x00000816
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_66
    b	F_08077F44
.L_skip_66:
    ldr	r0, =0x00005668
    add	r3, r5, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_case_4:
    ldr	r0, =0x097E15F4
    ldr	r0, [r0, #8]
    bl	AskQuestion
    ldr	r2, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r2, r2, r1
    b	.L_skip_65
    .ltorg
.L_case_5:
    ldr	r1, =0x03000040
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_67
    b	.L_skip_68
.L_skip_67:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    bne	.L_skip_69
    b	F_08077F52
.L_skip_69:
    ldr	r6, =PlayerDuelData
    ldr	r2, =0x00005668
    add	r5, r6, r2
    ldrb	r4, [r5, #0]
    movs	r1, #1
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_70
    movs	r1, #2
.L_skip_70:
    ldr	r0, =0x02019F00
    ldr	r2, [r0, #28]
    lsl	r2, r2, #15
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_71
    b	.L_skip_72
.L_skip_71:
    ldr	r1, =0x0000566C
    add	r0, r6, r1
    strh	r4, [r0, #0]
    movs	r0, #1
    bl	F_080E6D88
    add	r1, r4, #0
    movs	r0, #1
    movs	r2, #1
    bl	DrawDialogueNumber
    b	.L_skip_73
    .ltorg
.L_case_6:
    ldr	r2, =0x00005668
    add	r3, r5, r2
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	F_08077F52
    .ltorg
.L_case_7:
    .hword 0x4801
    ldr	r0, [r0, #12]
    b	.L_skip_74
    .hword 0x0000
    asr	r4, r6, #23
    lsr	r6, r7, #5
.L_case_8:
    ldr	r1, =0x03000040
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_75
    b	.L_skip_68
.L_skip_75:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    bne	.L_skip_76
    b	F_08077F52
.L_skip_76:
    ldr	r0, =PlayerDuelData
    ldr	r2, =0x00005668
    add	r6, r0, r2
    ldrb	r4, [r6, #0]
    ldr	r1, =0x0000566C
    add	r5, r0, r1
    ldrh	r2, [r5, #0]
    cmp	r2, r4
    bne	.L_skip_77
    b	.L_skip_72
.L_skip_77:
    movs	r1, #1
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_78
    movs	r1, #2
.L_skip_78:
    ldr	r0, =0x02019F00
    ldr	r2, [r0, #28]
    lsl	r2, r2, #15
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_79
    b	.L_skip_72
.L_skip_79:
    movs	r0, #1
    bl	F_080E6D88
    movs	r0, #1
    add	r1, r4, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    lsl	r4, r4, #8
    ldrb	r1, [r5, #0]
    orr	r4, r1
    strh	r4, [r5, #0]
    ldr	r2, [r6, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	F_08077F52
    .ltorg
.L_case_9:
    .hword 0x464A
    cmp	r2, #0
    beq	.L_skip_80
    bl	CleanupCardActions
    ldr	r4, =PlayerDuelData
    ldr	r0, =0x0000566C
    add	r4, r4, r0
    ldrb	r0, [r4, #0]
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
    ldrh	r4, [r4, #0]
    lsr	r0, r4, #8
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    ldr	r0, =0x02019F00
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    movs	r0, #0
    bl	F_08061574
    b	.L_skip_81
    .ltorg
.L_skip_80:
    ldr	r0, =0x02019F00
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    ldr	r0, =PlayerDuelData
    ldr	r2, =0x0000566C
    add	r0, r0, r2
    ldr	r2, =0xFFFF0000
    ldrh	r0, [r0, #0]
    orr	r2, r0
    movs	r0, #0
    ldr	r3, [sp, #256]
    bl	RecordMonsterReposition
.L_skip_81:
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00005669
    add	r1, r1, r0
    b	F_08077F48
    .ltorg
    ldr	r0, =0x020278D0
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_82
    ldr	r2, =0x00005669
    add	r1, r5, r2
    b	F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_82:
    ldr	r0, =0x097E15F4
    ldr	r0, [r0, #16]
.L_skip_74:
    bl	AskQuestion
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x00005668
    add	r2, r2, r0
.L_skip_65:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r3
.L_skip_62:
    orr	r0, r1
    str	r0, [r2, #0]
    b	F_08077F52
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    .hword 0x4909
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_83
.L_skip_68:
    ldr	r0, =0x0000566C
    add	r1, r5, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r1, =0x00005668
    add	r2, r5, r1
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r2, #0]
    b	F_08077F52
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_83:
    .hword 0x20F0
    bl	F_08009094
    cmp	r0, #0
    bne	.L_skip_84
    b	F_08077F52
.L_skip_84:
    ldr	r6, =PlayerDuelData
    ldr	r2, =0x00005668
    add	r5, r6, r2
    ldrb	r4, [r5, #0]
    movs	r1, #1
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_85
    movs	r1, #2
.L_skip_85:
    ldr	r0, =0x02019F00
    ldr	r2, [r0, #28]
    lsl	r2, r2, #15
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_72
    movs	r0, #1
    bl	F_080E6D88
    movs	r0, #1
    add	r1, r4, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    movs	r1, #255
    lsl	r1, r1, #8
    add	r0, r1, #0
    ldr	r2, =0x0000566C
    add	r1, r6, r2
    orr	r4, r0
    strh	r4, [r1, #0]
.L_skip_73:
    ldr	r2, [r5, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
    b	F_08077F52
    .ltorg
.L_skip_72:
    .hword 0x2003
    bl	F_080E6D88
    b	F_08077F52
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_86
    bl	CleanupCardActions
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x0000566C
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    movs	r1, #129
    movs	r2, #255
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    ldr	r0, =0x02019F00
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSet
    movs	r0, #0
    bl	F_08061574
    b	.L_skip_87
    .ltorg
.L_skip_86:
    ldr	r0, =0x02019F00
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    ldr	r0, =PlayerDuelData
    ldr	r2, =0x0000566C
    add	r0, r0, r2
    movs	r2, #255
    lsl	r2, r2, #16
    ldrh	r0, [r0, #0]
    orr	r2, r0
    movs	r0, #0
    ldr	r3, [sp, #256]
    bl	RecordMonsterReposition
.L_skip_87:
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00005669
    add	r1, r1, r0
    b	F_08077F48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
