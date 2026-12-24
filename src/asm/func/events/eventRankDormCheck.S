.file "eventRankDormCheck.S"
.thumb
EventRankDormCheck:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #16
    movs	r7, #0
    ldr	r0, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #128
    ldrb	r3, [r1, #0]
    and	r0, r3
    ldr	r5, =NextScreen
    cmp	r0, #0
    bne	.L_skip
    strh	r7, [r5, #0]
    strh	r7, [r5, #2]
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    ldrh	r0, [r5, #0]
    cmp	r0, #7
    bls	.L_skip_2
    b	.L_skip_3
.L_skip_2:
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
.L_case_2:
    ldrh	r0, [r5, #2]
    cmp	r0, #0
    beq	.L_skip_4
    cmp	r0, #1
    beq	.L_skip_5
    movs	r0, #0
    strh	r0, [r5, #2]
    b	.L_case
.L_skip_4:
    movs	r0, #3
    mov	r1, sp
    b	.L_skip_6
.L_skip_5:
    mov	r1, sp
    ldr	r0, =0x00008323
    strh	r0, [r1, #0]
    movs	r0, #20
    strh	r0, [r1, #2]
    movs	r0, #6
    b	.L_skip_6
    .ltorg
.L_case_3:
    mov	r1, sp
    movs	r0, #35
    strh	r0, [r1, #2]
    ldr	r2, =SysState
    ldr	r0, =SysState_written_exam_correct
    add	r3, r2, r0
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #1
    ldrh	r3, [r3, #0]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    add	r1, r1, r0
    ldr	r3, =0x0000020F
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsr	r3, r0, #3
    movs	r0, #132
    lsl	r0, r0, #2
    add	r2, r2, r0
    movs	r0, #15
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r3
    add	r1, r1, r0
    ldr	r0, =0x0000012B
    cmp	r1, r0
    ble	.L_skip_7
    mov	r1, sp
    sub	r0, #37
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    mov	r1, sp
    ldr	r0, =0x00000107
.L_skip_8:
    strh	r0, [r1, #0]
    movs	r0, #5
    mov	r1, sp
    bl	F_080A1EF0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =SaveData
    ldr	r1, =SaveData_player + SavePlayer_dorm
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r5, r0, #28
    ldr	r2, =SysState
    ldr	r0, =SysState_written_exam_correct
    add	r3, r2, r0
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #1
    ldrh	r3, [r3, #0]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    add	r1, r1, r0
    ldr	r3, =0x0000020F
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsr	r3, r0, #3
    movs	r0, #132
    lsl	r0, r0, #2
    add	r2, r2, r0
    movs	r0, #15
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r3
    add	r1, r1, r0
    ldr	r0, =0x0000012B
    cmp	r1, r0
    ble	.L_skip_12
    bl	CalculatePlayerRank
    add	r4, r0, #0
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    movs	r4, #13
.L_skip_13:
    mov	r1, sp
    movs	r0, #35
    strh	r0, [r1, #2]
    movs	r6, #3
    cmp	r4, #7
    bls	.L_skip_14
    movs	r6, #1
    cmp	r4, #10
    bhi	.L_skip_14
    movs	r6, #2
.L_skip_14:
    cmp	r5, r4
    bls	.L_skip_15
    mov	r2, sp
    ldr	r1, =rank_texts_up
    b	.L_skip_16
    .ltorg
.L_skip_15:
    cmp	r5, r4
    bcs	.L_skip_17
    mov	r2, sp
    ldr	r1, =rank_texts_down
.L_skip_16:
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #0]
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    mov	r2, sp
    ldr	r1, =rank_texts_same
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #0]
    ldr	r0, =NextScreen
    ldrh	r0, [r0, #2]
    cmp	r0, #0
    bne	.L_skip_18
    cmp	r4, #2
    bne	.L_skip_18
    ldr	r1, =SaveData
    ldr	r2, =0x00004D40
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_19
    movs	r0, #123
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_19
    movs	r0, #123
    bl	ClearFlag
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r3, =SaveData
    ldr	r0, =0x00004DDC
    add	r1, r3, r0
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_20
    ldr	r0, =0x00004DD0
    add	r1, r3, r0
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_20
    movs	r0, #119
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_20
    movs	r0, #119
    bl	ClearFlag
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r1, =SaveData
    ldr	r2, =0x00004DE8
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_18
    movs	r0, #120
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_18
    movs	r0, #120
    bl	ClearFlag
.L_skip_18:
    ldr	r5, =NextScreen
    movs	r0, #1
    strh	r0, [r5, #2]
    movs	r0, #5
    mov	r1, sp
    bl	F_080A1EF0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_21
    b	.L_skip_10
.L_skip_21:
    cmp	r6, #2
    beq	.L_skip_22
    cmp	r6, #2
    bhi	.L_skip_23
    cmp	r6, #1
    beq	.L_skip_24
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    cmp	r6, #3
    bne	.L_skip_25
    movs	r0, #4
    b	.L_skip_26
.L_skip_22:
    movs	r0, #5
    b	.L_skip_26
.L_skip_24:
    movs	r0, #6
.L_skip_26:
    strh	r0, [r5, #0]
.L_skip_25:
    add	r0, r4, #0
    movs	r1, #0
    bl	SetPlayerRankBits
    ldr	r1, =NextScreen
    movs	r0, #0
    strh	r0, [r1, #2]
    b	.L_skip_10
    .ltorg
.L_case_5:
    ldrh	r0, [r5, #2]
    cmp	r0, #1
    beq	.L_skip_27
    cmp	r0, #1
    bgt	.L_skip_28
    cmp	r0, #0
    beq	.L_skip_29
    b	.L_skip_10
.L_skip_28:
    cmp	r0, #2
    beq	.L_skip_30
    b	.L_skip_10
.L_skip_29:
    mov	r1, sp
    movs	r0, #237
    strh	r0, [r1, #0]
    movs	r0, #35
    strh	r0, [r1, #2]
    movs	r0, #5
    b	.L_skip_6
.L_skip_27:
    mov	r1, sp
    movs	r0, #4
    strh	r0, [r1, #0]
    movs	r0, #62
    strh	r0, [r1, #2]
    movs	r0, #45
    strh	r0, [r1, #4]
    movs	r0, #46
    strh	r0, [r1, #6]
    movs	r0, #47
    strh	r0, [r1, #8]
    b	.L_skip_31
.L_skip_30:
    ldr	r0, =EventWork
    movs	r3, #36
    ldrsh	r0, [r0, r3]
    cmp	r0, #1
    beq	.L_skip_32
    cmp	r0, #1
    bgt	.L_skip_33
    cmp	r0, #0
    beq	.L_skip_34
    b	.L_skip_10
    .ltorg
.L_skip_33:
    cmp	r0, #2
    bne	.L_skip_35
    b	.L_skip_36
.L_skip_35:
    b	.L_skip_10
.L_skip_34:
    mov	r2, sp
    ldr	r0, =SaveData
    ldr	r1, =SaveData_player + SavePlayer_dorm
    add	r0, r0, r1
    movs	r1, #3
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #245
    cmp	r1, #2
    bne	.L_skip_37
    movs	r0, #242
.L_skip_37:
    strh	r0, [r2, #0]
    mov	r1, sp
    movs	r0, #35
    strh	r0, [r1, #2]
    movs	r0, #5
    bl	F_080A1EF0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_38
    b	.L_skip_10
.L_skip_38:
    movs	r0, #2
    b	.L_skip_39
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    mov	r2, sp
    ldr	r0, =SaveData
    ldr	r3, =SaveData_player + SavePlayer_dorm
    add	r0, r0, r3
    movs	r1, #3
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #244
    cmp	r1, #1
    bne	.L_skip_40
    movs	r0, #241
.L_skip_40:
    strh	r0, [r2, #0]
    mov	r1, sp
    movs	r0, #35
    strh	r0, [r1, #2]
    movs	r0, #5
    bl	F_080A1EF0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_41
    b	.L_skip_10
.L_skip_41:
    movs	r0, #1
    b	.L_skip_39
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldrh	r0, [r5, #2]
    cmp	r0, #1
    beq	.L_skip_42
    cmp	r0, #1
    bgt	.L_skip_43
    cmp	r0, #0
    beq	.L_skip_44
    b	.L_skip_10
.L_skip_43:
    cmp	r0, #2
    beq	.L_skip_45
    b	.L_skip_10
.L_skip_44:
    mov	r1, sp
    movs	r0, #238
    strh	r0, [r1, #0]
    movs	r0, #35
    strh	r0, [r1, #2]
    movs	r0, #5
    b	.L_skip_6
.L_skip_42:
    mov	r1, sp
    movs	r0, #3
    strh	r0, [r1, #0]
    movs	r0, #62
    strh	r0, [r1, #2]
    movs	r0, #46
    strh	r0, [r1, #4]
    movs	r0, #47
    strh	r0, [r1, #6]
.L_skip_31:
    movs	r0, #21
.L_skip_6:
    bl	F_080A1EF0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_46
    b	.L_skip_10
.L_skip_46:
    ldrh	r0, [r5, #2]
    add	r0, #1
    strh	r0, [r5, #2]
    b	.L_skip_10
.L_skip_45:
    ldr	r0, =EventWork
    movs	r2, #36
    ldrsh	r0, [r0, r2]
    cmp	r0, #0
    beq	.L_skip_47
    cmp	r0, #1
    beq	.L_skip_36
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_47:
    mov	r2, sp
    ldr	r0, =SaveData
    ldr	r3, =SaveData_player + SavePlayer_dorm
    add	r0, r0, r3
    movs	r1, #3
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #244
    cmp	r1, #1
    bne	.L_skip_48
    movs	r0, #241
.L_skip_48:
    strh	r0, [r2, #0]
    mov	r1, sp
    movs	r0, #35
    strh	r0, [r1, #2]
    movs	r0, #5
    bl	F_080A1EF0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_49
    b	.L_skip_10
.L_skip_49:
    movs	r0, #1
    b	.L_skip_39
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    mov	r2, sp
    ldr	r0, =SaveData
    ldr	r1, =SaveData_player + SavePlayer_dorm
    add	r0, r0, r1
    movs	r1, #3
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #243
    cmp	r1, #0
    bne	.L_skip_50
    movs	r0, #240
.L_skip_50:
    strh	r0, [r2, #0]
    mov	r1, sp
    movs	r0, #35
    strh	r0, [r1, #2]
    movs	r0, #5
    bl	F_080A1EF0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_10
    movs	r0, #0
.L_skip_39:
    bl	SetPlayerDormFlags
    movs	r0, #7
    strh	r0, [r5, #0]
    b	.L_skip_10
    .ltorg
.L_case_7:
    add	r4, r5, #0
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    beq	.L_skip_51
    cmp	r0, #1
    beq	.L_skip_52
    b	.L_skip_10
.L_skip_51:
    mov	r1, sp
    movs	r0, #239
    strh	r0, [r1, #0]
    movs	r0, #35
    strh	r0, [r1, #2]
    movs	r0, #5
    bl	F_080A1EF0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_10
    ldrh	r0, [r4, #2]
    add	r0, #1
    strh	r0, [r4, #2]
    b	.L_skip_10
.L_skip_52:
    movs	r0, #0
    bl	SetPlayerDormFlags
.L_case:
    ldrh	r0, [r5, #0]
    add	r0, #1
    strh	r0, [r5, #0]
    b	.L_skip_10
.L_case_8:
    movs	r0, #113
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_53
    movs	r0, #113
    bl	SetFlag
.L_skip_53:
    ldr	r0, =SaveData
    ldr	r2, =WeekDay - SaveData
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    sub	r0, #92
    cmp	r0, #30
    bhi	.L_skip_54
    movs	r0, #117
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_54
    movs	r0, #117
    bl	SetFlag
.L_skip_54:
    ldr	r1, =SaveData
    ldr	r3, =SaveData_player + SavePlayer_dorm
    add	r1, r1, r3
    movs	r0, #60
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #4
    bne	.L_skip_55
    movs	r0, #14
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_55
    movs	r0, #177
    bl	SetFlag
.L_skip_55:
    bl	UpdateHeadChecksum
.L_skip_11:
    ldr	r1, =NextScreen
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r7, #1
.L_skip_10:
    add	r0, r7, #0
    add	sp, #16
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
