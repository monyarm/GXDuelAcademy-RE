.file "showCardTravelLayout0.S"
.thumb
ShowCardTravelLayout0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    ldr	r4, =DuelState
    ldrb	r1, [r4, #16]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    str	r0, [sp, #0]
    lsr	r1, r1, #1
    str	r1, [sp, #4]
    ldrb	r1, [r4, #17]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    str	r0, [sp, #8]
    ldrb	r1, [r4, #20]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r8, r0
    lsr	r7, r1, #1
    ldrb	r1, [r4, #21]
    lsl	r0, r1, #26
    lsr	r6, r0, #26
    lsr	r1, r1, #7
    mov	r9, r1
    ldrh	r2, [r4, #12]
    mov	sl, r2
    movs	r3, #0
.L_loop:
    str	r3, [sp, #12]
    ldrb	r0, [r4, #15]
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r0, #3
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    b	.L_skip_5
.L_skip_4:
    mov	r0, r8
.L_loop_2:
    lsl	r2, r0, #7
    orr	r2, r7
    lsl	r0, r6, #8
    orr	r2, r0
    cmp	r7, #15
    bhi	.L_case_2
    lsl	r0, r7, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
.L_loop_3:
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case
.L_case:
    add	r0, r2, #0
    bl	GetCardAtPlace
    b	.L_skip_10
.L_case_3:
    mov	r0, r8
    add	r1, r7, #0
    add	r2, r6, #0
    bl	GetPileCard
    lsl	r0, r0, #24
    lsr	r0, r0, #24
.L_skip_10:
    bl	GetCardFrame
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    b	.L_skip_11
.L_case_2:
    movs	r5, #0
.L_skip_11:
    mov	r1, sl
    cmp	r1, #0
    bne	.L_skip_12
    movs	r5, #7
.L_skip_12:
    ldr	r4, =DuelFieldState
    strh	r5, [r4, #10]
    mov	r0, r8
    add	r1, r7, #0
    add	r2, r6, #0
    bl	F_0807D208
    add	r1, r0, #0
    strh	r1, [r4, #12]
    lsr	r0, r1, #16
    strh	r0, [r4, #14]
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #4]
    ldr	r2, [sp, #8]
    bl	F_0807D208
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsr	r6, r1, #16
    ldrh	r2, [r4, #12]
    sub	r0, r2, r0
    strh	r0, [r4, #12]
    ldrh	r0, [r4, #14]
    sub	r0, #16
    sub	r0, r0, r6
    strh	r0, [r4, #14]
    cmp	r7, #11
    ble	.L_skip_13
    cmp	r7, #15
    beq	.L_skip_13
    ldr	r0, =ActionQueue
    movs	r1, #3
    ldrh	r0, [r0, #4]
    and	r1, r0
    cmp	r1, #2
    bgt	.L_skip_14
    cmp	r1, #1
    blt	.L_skip_14
    ldr	r1, =DuelState
    movs	r0, #1
    b	.L_skip_15
    .ltorg
.L_skip_14:
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #10]
    cmp	r0, #7
    bne	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    lsl	r0, r6, #16
    mov	r3, r8
    orr	r3, r0
    add	r4, r0, #0
    cmp	r5, #7
    beq	.L_skip_18
    movs	r0, #15
    and	r0, r5
    add	r0, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_19:
    mov	r0, r9
    cmp	r0, #1
    bne	.L_skip_20
    movs	r0, #57
    b	.L_skip_21
.L_skip_20:
    movs	r0, #54
.L_skip_21:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    add	r0, r3, #0
    ldr	r1, =0x00008080
    bl	AddOamEntry
    mov	r3, r8
    add	r3, #16
    orr	r3, r4
    cmp	r5, #7
    beq	.L_skip_22
    movs	r0, #15
    and	r5, r0
    add	r0, r5, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_23
    .ltorg
.L_skip_22:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_23:
    mov	r2, r9
    cmp	r2, #1
    bne	.L_skip_24
    movs	r0, #59
    b	.L_skip_25
.L_skip_13:
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #10]
    cmp	r0, #7
    bne	.L_skip_26
    cmp	r7, #15
    bne	.L_skip_17
.L_skip_26:
    lsl	r0, r6, #16
    mov	r3, r8
    orr	r3, r0
    add	r4, r0, #0
    cmp	r5, #7
    beq	.L_skip_27
    movs	r0, #15
    and	r0, r5
    add	r0, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_28
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_28:
    mov	r0, r9
    cmp	r0, #1
    bne	.L_skip_29
    movs	r0, #57
    b	.L_skip_30
.L_skip_29:
    movs	r0, #54
.L_skip_30:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    add	r0, r3, #0
    ldr	r1, =0x00008080
    bl	AddOamEntry
    mov	r3, r8
    add	r3, #16
    orr	r3, r4
    cmp	r5, #7
    beq	.L_skip_31
    movs	r0, #15
    and	r5, r0
    add	r0, r5, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_32
    .ltorg
.L_skip_31:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_32:
    mov	r2, r9
    cmp	r2, #1
    bne	.L_skip_24
    movs	r0, #59
    b	.L_skip_25
.L_skip_24:
    movs	r0, #56
.L_skip_25:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    add	r0, r3, #0
    ldr	r1, =0x00008040
    bl	AddOamEntry
    ldr	r0, =DuelFieldState
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    ldrh	r2, [r0, #4]
    orr	r1, r2
    strh	r1, [r0, #4]
.L_skip_17:
    ldr	r1, =DuelState
    movs	r0, #2
.L_skip_15:
    strb	r0, [r1, #15]
    ldr	r2, =DuelFieldState
    ldr	r0, [r2, #0]
    ldr	r1, =~DuelFieldState_step_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    strh	r0, [r2, #6]
    movs	r0, #5
    bl	PlaySfx
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldr	r6, .L_pool_1
    movs	r5, #3
    add	r0, r5, #0
    ldrb	r3, [r6, #4]
    and	r0, r3
    bl	ShowCardLeaveLayout0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_33
    b	.L_skip_5
.L_skip_33:
    ldr	r2, =DuelFieldState
    ldr	r0, [r2, #0]
    ldr	r1, =~DuelFieldState_step_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #2]
    and	r0, r1
    strh	r0, [r2, #2]
    add	r0, r5, #0
    ldrh	r6, [r6, #4]
    and	r0, r6
    cmp	r0, #1
    beq	.L_skip_34
    cmp	r0, #2
    beq	.L_skip_35
    b	.L_skip_36
.L_pool_1:
    .word ActionQueue
    .ltorg
.L_skip_34:
    mov	r3, sp
    ldrh	r3, [r3, #12]
    strh	r3, [r2, #6]
    movs	r0, #1
    b	.L_skip_37
.L_skip_35:
    ldrh	r0, [r2, #10]
    cmp	r0, #7
    bne	.L_skip_38
    mov	r1, sp
    ldrh	r1, [r1, #12]
    strh	r1, [r2, #6]
    movs	r0, #1
    b	.L_skip_37
.L_skip_38:
    ldrb	r0, [r4, #15]
    add	r0, #1
    strb	r0, [r4, #15]
.L_skip_36:
    movs	r0, #0
    strh	r0, [r2, #6]
    b	.L_skip_5
.L_skip_7:
    ldr	r0, =DuelFieldState
    ldrh	r2, [r0, #10]
    cmp	r2, #7
    bne	.L_skip_39
    cmp	r7, #10
    ble	.L_skip_39
    cmp	r7, #15
    bgt	.L_skip_39
    mov	r3, sp
    ldrh	r3, [r3, #12]
    strh	r3, [r0, #6]
    movs	r0, #1
    b	.L_skip_37
    .ltorg
.L_skip_39:
    ldr	r1, =SaveData
    movs	r0, #24
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #4]
    ldr	r2, [sp, #8]
    bl	F_0807D208
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsr	r6, r1, #16
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #14]
    movs	r2, #14
    ldrsh	r0, [r0, r2]
    cmp	r0, #0
    ble	.L_skip_40
    add	r0, r6, r1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_40:
    ldr	r5, =DuelFieldState
    ldrh	r7, [r5, #6]
    lsl	r0, r7, #18
    lsr	r1, r0, #16
    add	r2, r1, #0
    movs	r3, #14
    ldrsh	r0, [r5, r3]
    cmp	r0, #0
    ble	.L_skip_41
    add	r2, r1, #0
    add	r2, #16
.L_skip_41:
    lsl	r0, r2, #16
    lsr	r4, r0, #16
    movs	r0, #14
    ldrsh	r1, [r5, r0]
    movs	r0, #128
    lsl	r0, r0, #1
    bl	__divsi3
    add	r2, r0, #0
    cmp	r2, #0
    bge	.L_skip_42
    neg	r2, r2
.L_skip_42:
    ldr	r1, =sine_table
    movs	r0, #127
    and	r0, r4
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #16
    neg	r0, r0
    asr	r0, r0, #16
    lsl	r1, r2, #16
    asr	r1, r1, #16
    bl	__divsi3
    add	r0, r6, r0
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r1, #12
    ldrsh	r0, [r5, r1]
    mul	r0, r7
    movs	r1, #12
    bl	__divsi3
    add	r0, r8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r3, r6, #16
    orr	r3, r0
    ldrh	r1, [r5, #10]
    cmp	r1, #7
    beq	.L_skip_43
    movs	r0, #15
    and	r0, r1
    add	r0, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_44
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_43:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_44:
    mov	r2, r9
    cmp	r2, #1
    bne	.L_skip_45
    movs	r0, #57
    b	.L_skip_46
.L_skip_45:
    movs	r0, #54
.L_skip_46:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    add	r0, r3, #0
    ldr	r1, =0x00008080
    bl	AddOamEntry
    mov	r3, r8
    add	r3, #16
    lsl	r0, r6, #16
    orr	r3, r0
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #10]
    cmp	r1, #7
    beq	.L_skip_47
    movs	r0, #15
    and	r0, r1
    add	r0, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_47:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_48:
    mov	r0, r9
    cmp	r0, #1
    bne	.L_skip_49
    movs	r0, #59
    b	.L_skip_50
.L_skip_49:
    movs	r0, #56
.L_skip_50:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    add	r0, r3, #0
    ldr	r1, =0x00008040
    bl	AddOamEntry
    ldr	r2, =DuelFieldState
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    ldrh	r3, [r2, #4]
    orr	r0, r3
    strh	r0, [r2, #4]
    ldrh	r1, [r2, #6]
    add	r1, #1
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, r0, r1
    strh	r0, [r2, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #11
    bhi	.L_skip_51
    b	.L_skip_5
.L_skip_51:
    movs	r0, #0
    strh	r0, [r2, #6]
    ldr	r1, =DuelState
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    b	.L_skip_5
    .ltorg
.L_skip_9:
    mov	r0, r8
    add	r1, r7, #0
    add	r2, r6, #0
    bl	F_0807D208
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsr	r6, r1, #16
    lsl	r3, r6, #16
    orr	r3, r0
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #10]
    cmp	r1, #7
    beq	.L_skip_52
    movs	r0, #15
    and	r0, r1
    add	r0, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_53
    .ltorg
.L_skip_52:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_53:
    mov	r0, r9
    cmp	r0, #1
    bne	.L_skip_54
    movs	r0, #57
    b	.L_skip_55
.L_skip_54:
    movs	r0, #54
.L_skip_55:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    add	r0, r3, #0
    ldr	r1, =0x00008080
    bl	AddOamEntry
    mov	r3, r8
    add	r3, #16
    lsl	r0, r6, #16
    orr	r3, r0
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #10]
    cmp	r1, #7
    beq	.L_skip_56
    movs	r0, #15
    and	r0, r1
    add	r0, #1
    lsl	r1, r0, #12
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r1, r0
    b	.L_skip_57
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_56:
    movs	r1, #128
    lsl	r1, r1, #3
.L_skip_57:
    mov	r2, r9
    cmp	r2, #1
    bne	.L_skip_58
    movs	r0, #59
    b	.L_skip_59
.L_skip_58:
    movs	r0, #56
.L_skip_59:
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r2, r0, #16
    add	r0, r3, #0
    ldr	r1, =0x00008040
    bl	AddOamEntry
    ldr	r4, =DuelFieldState
    movs	r3, #128
    lsl	r3, r3, #6
    add	r0, r3, #0
    movs	r6, #0
    ldrh	r1, [r4, #4]
    orr	r0, r1
    strh	r0, [r4, #4]
    ldr	r1, =DuelState
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    movs	r2, #1
    str	r2, [sp, #12]
    add	r5, r4, #0
    add	r5, #41
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_60
    cmp	r0, #5
    bne	.L_skip_5
.L_skip_60:
    bl	GetCursorPlace
    bl	GetCardAtPlace
    cmp	r0, #255
    bne	.L_skip_5
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_61
    cmp	r0, #5
    beq	.L_skip_62
    b	.L_skip_5
    .ltorg
.L_skip_61:
    ldr	r0, =Duelist
    ldrb	r3, [r0, #27]
    lsr	r2, r3, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r1, #0
    beq	.L_skip_63
    sub	r1, #1
    b	.L_skip_64
    .ltorg
.L_skip_63:
    add	r0, r4, #0
    add	r0, #42
    strb	r6, [r0, #0]
    ldrb	r0, [r5, #0]
    add	r0, #1
    b	.L_skip_65
.L_skip_62:
    ldr	r1, =Duelist
    ldr	r2, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r3, =DUELIST_SIZE + Duelist_deck_count
    add	r1, r1, r3
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_66
    sub	r1, r0, #1
.L_skip_64:
    add	r0, r4, #0
    add	r0, #42
    strb	r1, [r0, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_66:
    add	r0, r4, #0
    add	r0, #42
    strb	r6, [r0, #0]
    ldrb	r0, [r5, #0]
    sub	r0, #1
.L_skip_65:
    strb	r0, [r5, #0]
.L_skip_5:
    ldr	r0, [sp, #12]
.L_skip_37:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
