.file "_F_0800C090.S"
.thumb
F_0800C090:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #32
    bl	F_0809B9AC
    ldr	r0, =DuelState
    ldr	r1, =0x00000437
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #4
    sub	r0, #1
    cmp	r0, #11
    bls	.L_skip
    bl	.L_F_0800DAFE
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case_67
    .word .L_case_7
    .word .L_case
    .word .L_case_13
    .word .L_case_19
    .word .L_case_25
    .word .L_case_31
    .word .L_case_39
    .word .L_case_46
    .word .L_case_53
    .word .L_case_60
    .word .L_case_68
.L_case:
    ldr	r0, =DuelSettings
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #4
    bls	.L_skip_2
    bl	.L_F_0800DAFE
.L_skip_2:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case_2:
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r4, r0, r2
    movs	r0, #192
    ldrh	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    ldrh	r1, [r6, #2]
    and	r0, r1
    movs	r1, #1
    bic	r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #2]
    movs	r0, #0
    bl	PlaySfx
.L_skip_3:
    movs	r0, #1
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_4
    bl	.L_F_0800D766
.L_skip_4:
    ldr	r0, =DuelSettings
    movs	r1, #1
    ldrh	r0, [r0, #2]
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_5
    cmp	r1, #1
    beq	.L_skip_6
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =DuelState
    movs	r3, #135
    lsl	r3, r3, #3
    add	r0, r0, r3
    movs	r1, #4
    neg	r1, r1
    ldrb	r4, [r0, #0]
    and	r1, r4
    movs	r2, #1
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r0, =DuelState
    movs	r6, #135
    lsl	r6, r6, #3
    add	r0, r0, r6
    movs	r1, #4
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
.L_skip_7:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_8:
    movs	r0, #1
    bl	F_0809BB44
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_F_0800D760
    .ltorg
.L_case_3:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    bne	.L_skip_9
    bl	.L_F_0800D766
.L_skip_9:
    ldr	r4, =DuelSettings
    movs	r0, #1
    ldrb	r3, [r4, #2]
    and	r0, r3
    ldr	r1, =str_you_go_first
    cmp	r0, #0
    beq	.L_skip_10
    add	r1, #14
.L_skip_10:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    bl	.L_F_0800D766
    .ltorg
.L_case_4:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    bne	.L_skip_11
    bl	.L_F_0800D766
.L_skip_11:
    movs	r0, #0
    bl	F_0809BB44
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_skip_12
    bl	.L_F_0800D766
.L_skip_12:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_F_0800D766
    .ltorg
.L_case_6:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r6, [r6, #1]
    mul	r0, r6
    lsl	r0, r0, #2
    cmp	r0, #191
    ble	.L_skip_13
    bl	.L_F_0800DAFE
.L_skip_13:
    bl	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    ldr	r0, =DuelSettings
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #4
    bls	.L_skip_14
    bl	.L_F_0800DAFE
.L_skip_14:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_3:
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
.L_case_8:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #192
    ldrh	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_15
    movs	r0, #1
    ldrh	r3, [r6, #2]
    and	r0, r3
    movs	r1, #1
    bic	r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #2]
    movs	r0, #0
    bl	PlaySfx
.L_skip_15:
    movs	r0, #1
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_16
    bl	.L_F_0800D766
.L_skip_16:
    bl	Random
    ldr	r3, =DuelSettings
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #1
    movs	r2, #3
    neg	r2, r2
    ldrb	r4, [r3, #2]
    and	r2, r4
    orr	r2, r0
    strb	r2, [r3, #2]
    ldr	r0, [r3, #0]
    lsl	r1, r0, #15
    lsl	r0, r0, #14
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_17
    movs	r0, #4
    orr	r2, r0
    b	.L_skip_18
    .ltorg
.L_skip_17:
    movs	r0, #5
    neg	r0, r0
    and	r2, r0
.L_skip_18:
    strb	r2, [r3, #2]
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_F_0800D760
    .ltorg
.L_case_9:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_skip_19
    bl	.L_F_0800D766
.L_skip_19:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_F_0800D766
    .ltorg
.L_case_10:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r1, [r6, #1]
    mul	r0, r1
    lsl	r0, r0, #2
    cmp	r0, #191
    bgt	.L_skip_20
    bl	.L_F_0800D766
.L_skip_20:
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #2]
    and	r0, r2
    strb	r0, [r6, #2]
    bl	ClearScreenFade
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_11:
    ldrb	r3, [r6, #2]
    lsr	r1, r3, #1
    movs	r0, #1
    bic	r0, r1
    ldr	r2, [r6, #0]
    lsl	r2, r2, #13
    lsr	r1, r2, #31
    add	r2, r1, #0
    bl	F_0808E630
    cmp	r0, #0
    bne	.L_skip_21
    bl	.L_F_0800D766
.L_skip_21:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_22
    cmp	r0, #1
    beq	.L_skip_23
    b	.L_skip_24
.L_skip_22:
    ldr	r0, =str_opponent_is_processing
    add	r1, r0, #0
    sub	r1, #40
    add	r2, r0, #0
    sub	r2, #30
    bl	F_0809BBD4
    b	.L_skip_24
    .ltorg
.L_skip_23:
    ldr	r0, =str_select_to_go_first_or_second
    add	r1, r0, #0
    add	r1, #30
    add	r2, r0, #0
    add	r2, #40
    bl	F_0809BBD4
.L_skip_24:
    ldr	r0, =DuelFieldState + 0x4C
    movs	r1, #5
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_F_0800D766
    .ltorg
.L_case_12:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_25
    bl	.L_F_0800D766
.L_skip_25:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_26
    cmp	r0, #1
    beq	.L_skip_27
    b	.L_skip_29
.L_skip_26:
    ldr	r0, =DuelState
    ldr	r4, =0x00000437
    add	r0, r0, r4
    movs	r1, #15
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #64
    b	.L_skip_28
    .ltorg
.L_skip_27:
    ldr	r0, =DuelState
    ldr	r3, =0x00000437
    add	r0, r0, r3
    movs	r1, #15
    ldrb	r4, [r0, #0]
    and	r1, r4
    movs	r2, #48
.L_skip_28:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_29:
    movs	r0, #0
    strb	r0, [r6, #0]
    bl	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_13:
    ldr	r0, =DuelSettings
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #4
    bls	.L_skip_30
    bl	.L_F_0800DAFE
.L_skip_30:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_4:
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
.L_case_14:
    ldrb	r0, [r6, #1]
    ldr	r5, =SaveData
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #30
    movs	r4, #4
    sub	r1, r4, r1
    bl	__modsi3
    cmp	r0, #0
    bne	.L_skip_31
    bl	Random
    movs	r1, #1
    and	r0, r1
    movs	r1, #2
    neg	r1, r1
    ldrb	r3, [r6, #2]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r6, #2]
.L_skip_31:
    ldrb	r1, [r6, #1]
    add	r1, #1
    strb	r1, [r6, #1]
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #27
    lsr	r0, r0, #30
    sub	r0, r4, r0
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r1, r0
    bge	.L_skip_32
    bl	.L_F_0800D766
.L_skip_32:
    movs	r0, #1
    ldrh	r6, [r6, #2]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_33
    cmp	r0, #1
    beq	.L_skip_34
    b	.L_skip_36
    .ltorg
.L_skip_33:
    ldr	r0, =DuelState
    movs	r4, #135
    lsl	r4, r4, #3
    add	r0, r0, r4
    movs	r1, #4
    neg	r1, r1
    ldrb	r6, [r0, #0]
    and	r1, r6
    movs	r2, #2
    b	.L_skip_35
    .ltorg
.L_skip_34:
    ldr	r0, =DuelState
    movs	r1, #135
    lsl	r1, r1, #3
    add	r0, r0, r1
    movs	r1, #4
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #1
.L_skip_35:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_36:
    movs	r0, #1
    bl	F_0809BB44
    ldr	r0, =DuelSettings
    movs	r1, #0
    strb	r1, [r0, #1]
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    bl	.L_F_0800D760
    .ltorg
.L_case_15:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    bne	.L_skip_37
    bl	.L_F_0800D766
.L_skip_37:
    ldr	r4, =DuelSettings
    movs	r0, #1
    ldrb	r3, [r4, #2]
    and	r0, r3
    ldr	r1, =str_you_go_second
    cmp	r0, #0
    beq	.L_skip_38
    sub	r1, #14
.L_skip_38:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    bl	.L_F_0800D766
    .ltorg
.L_case_16:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    bne	.L_skip_39
    bl	.L_F_0800D766
.L_skip_39:
    movs	r0, #0
    bl	F_0809BB44
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_17:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_skip_40
    bl	.L_F_0800D766
.L_skip_40:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_F_0800D766
    .ltorg
.L_case_18:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r6, [r6, #1]
    mul	r0, r6
    lsl	r0, r0, #2
    cmp	r0, #191
    ble	.L_skip_41
    bl	.L_F_0800DAFE
.L_skip_41:
    bl	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_19:
    ldr	r0, =DuelSettings
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #4
    bls	.L_skip_42
    bl	.L_F_0800D766
.L_skip_42:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_5
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_5:
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
.L_case_20:
    ldr	r1, =UnkRam_03000270
    ldr	r4, =0x0000042C
    add	r1, r1, r4
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_46
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r4, #192
    and	r4, r1
    cmp	r4, #0
    beq	.L_skip_43
    movs	r0, #1
    ldrh	r2, [r6, #2]
    and	r0, r2
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #1
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r6, #2]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #2]
    movs	r0, #0
    bl	.L_F_0800D762
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_43:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_44
    ldr	r0, =0x0000EC04
    movs	r1, #1
    ldrh	r2, [r6, #2]
    and	r1, r2
    bl	QueueDuelCommandOneArg
    movs	r1, #1
    ldrb	r3, [r6, #2]
    and	r1, r3
    lsl	r1, r1, #3
    movs	r0, #9
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #2]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    strb	r4, [r6, #1]
    bl	.L_F_0800D760
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_44:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_45
    bl	.L_F_0800D766
.L_skip_45:
    ldr	r0, =0x0000EC02
    bl	QueueDuelCommandNoArgs
.L_loop:
    movs	r0, #2
    bl	PlaySfx
    bl	.L_F_0800DAFE
    .ltorg
.L_skip_46:
    ldr	r4, =0x0000EC04
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    beq	.L_skip_47
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r3, =DuelSettings
    movs	r2, #1
    and	r0, r2
    movs	r1, #2
    neg	r1, r1
    ldrb	r4, [r3, #2]
    and	r1, r4
    orr	r1, r0
    movs	r0, #1
    and	r0, r1
    and	r0, r2
    lsl	r0, r0, #3
    movs	r2, #9
    neg	r2, r2
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #2]
    ldrb	r0, [r3, #0]
    add	r0, #1
    movs	r1, #0
    strb	r0, [r3, #0]
    strb	r1, [r3, #1]
    bl	.L_F_0800D760
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_47:
    ldr	r0, =0x0000EC02
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loop
    bl	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_21:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_skip_48
    bl	.L_F_0800D766
.L_skip_48:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    movs	r0, #0
    strb	r0, [r6, #1]
    bl	.L_F_0800D766
    .ltorg
.L_case_22:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r1, [r6, #1]
    mul	r0, r1
    cmp	r0, #52
    bgt	.L_skip_49
    bl	.L_F_0800D766
.L_skip_49:
    ldr	r4, =str_6_d_7_minutes
    mov	r0, sp
    add	r1, r4, #0
    movs	r2, #10
    bl	ReplaceIntegerInTemplate
    add	r5, sp, #16
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #30
    bl	ReplaceIntegerInTemplate
    ldr	r0, =UnkRam_03000270
    ldr	r2, =0x0000042C
    add	r0, r0, r2
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r3, =0xFFFFF3AE
    add	r0, r4, r3
    cmp	r1, #0
    bne	.L_skip_50
    add	r0, r4, #0
    sub	r0, #18
.L_skip_50:
    sub	r1, r4, #6
    mov	r2, sp
    add	r3, r5, #0
    bl	F_0809BCD4
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_F_0800D766
    .ltorg
.L_case_23:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_51
    bl	.L_F_0800D766
.L_skip_51:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r6, #2]
    and	r0, r4
    strb	r0, [r6, #2]
    bl	.L_F_0800D766
.L_case_24:
    ldr	r1, =UnkRam_03000270
    ldr	r6, =0x0000042C
    add	r1, r1, r6
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    bne	.L_skip_53
    ldr	r4, =0x0000EC01
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_skip_52
    bl	.L_F_0800D766
.L_skip_52:
    add	r0, r4, #0
    bl	ClearDuelOptionResult
    ldr	r0, =0x0000EC06
    bl	ClearDuelOptionResult
    ldr	r0, =0x0000EC07
    bl	ClearDuelOptionResult
    ldr	r2, =DuelState
    ldr	r0, =0x00000437
    add	r2, r2, r0
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #96
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =DuelSettings
    strb	r5, [r0, #0]
    bl	.L_F_0800D766
    .ltorg
.L_skip_53:
    ldr	r0, =0x0000EC01
    bl	QueueDuelCommandNoArgs
    ldr	r0, =0x0000EC06
    bl	ClearDuelOptionResult
    ldr	r0, =0x0000EC07
    bl	ClearDuelOptionResult
    ldr	r2, =DuelState
    ldr	r3, =0x00000437
    add	r2, r2, r3
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #96
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r1, =DuelSettings
    movs	r0, #0
    strb	r0, [r1, #0]
    bl	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_25:
    ldr	r0, =DuelSettings
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #4
    bls	.L_skip_54
    bl	.L_F_0800D766
.L_skip_54:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_6
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_6:
    .word .L_case_26
    .word .L_case_27
    .word .L_case_28
    .word .L_case_29
    .word .L_case_30
.L_case_26:
    ldr	r1, =UnkRam_03000270
    ldr	r0, =0x0000042C
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    bne	.L_skip_62
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r4, #1
    and	r4, r1
    cmp	r4, #0
    beq	.L_skip_55
    ldr	r0, =0x0000EC06
    ldr	r1, [r6, #0]
    lsl	r1, r1, #10
    lsr	r1, r1, #30
    bl	QueueDuelCommandOneArg
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    strb	r5, [r6, #1]
    bl	.L_F_0800D760
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_55:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_56
    movs	r0, #64
    ldrb	r2, [r6, #2]
    orr	r0, r2
    strb	r0, [r6, #2]
    ldr	r0, =0x0000EC07
    ldr	r1, [r6, #0]
    lsl	r1, r1, #9
    lsr	r1, r1, #31
    bl	QueueDuelCommandOneArg
    ldrb	r0, [r6, #0]
    add	r0, #2
    strb	r0, [r6, #0]
    strb	r4, [r6, #1]
    movs	r0, #2
    bl	.L_F_0800D762
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_56:
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_59
    ldrb	r2, [r6, #2]
    movs	r0, #48
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_57
    movs	r0, #49
    neg	r0, r0
    and	r0, r2
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r6, #2]
    b	.L_skip_58
.L_skip_57:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #10
    lsr	r0, r0, #30
    sub	r0, #1
    movs	r1, #3
    and	r0, r1
    lsl	r0, r0, #4
    movs	r1, #49
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r6, #2]
.L_skip_58:
    movs	r0, #0
    bl	.L_F_0800D762
.L_skip_59:
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_60
    bl	.L_F_0800D766
.L_skip_60:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #10
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #3
    and	r0, r1
    lsl	r1, r0, #4
    movs	r3, #49
    neg	r3, r3
    add	r2, r3, #0
    ldrb	r4, [r6, #2]
    and	r2, r4
    orr	r2, r1
    strb	r2, [r6, #2]
    cmp	r0, #2
    bls	.L_skip_61
    and	r2, r3
    strb	r2, [r6, #2]
.L_skip_61:
    movs	r0, #0
    bl	.L_F_0800D762
.L_skip_62:
    ldr	r4, =0x0000EC06
    add	r0, r4, #0
    bl	TestDuelOptionResult
    add	r5, r0, #0
    cmp	r5, #0
    beq	.L_skip_63
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r2, =DuelSettings
    movs	r1, #3
    and	r0, r1
    lsl	r0, r0, #4
    movs	r1, #49
    neg	r1, r1
    ldrb	r6, [r2, #2]
    and	r1, r6
    orr	r1, r0
    strb	r1, [r2, #2]
    ldrb	r0, [r2, #0]
    add	r0, #1
    movs	r1, #0
    strb	r0, [r2, #0]
    strb	r1, [r2, #1]
    bl	.L_F_0800D760
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_63:
    ldr	r4, =0x0000EC07
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_skip_64
    bl	.L_F_0800D766
.L_skip_64:
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r2, =DuelSettings
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #6
    movs	r1, #65
    neg	r1, r1
    ldrb	r3, [r2, #2]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r2, #2]
    ldrb	r0, [r2, #0]
    add	r0, #2
    strb	r0, [r2, #0]
    strb	r5, [r2, #1]
    movs	r0, #2
    bl	.L_F_0800D762
    .ltorg
.L_case_27:
    movs	r0, #64
    ldrb	r4, [r6, #2]
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    cmp	r3, #0
    beq	.L_skip_65
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_F_0800D766
.L_skip_65:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_skip_66
    bl	.L_F_0800D766
.L_skip_66:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    strb	r3, [r6, #1]
    bl	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_28:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r1, [r6, #1]
    mul	r0, r1
    cmp	r0, #52
    bgt	.L_skip_67
    bl	.L_F_0800D766
.L_skip_67:
    movs	r0, #64
    ldrb	r2, [r6, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_69
    ldr	r0, =UnkRam_03000270
    ldr	r3, =0x0000042C
    add	r0, r0, r3
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =str_opponent_is_processing
    cmp	r1, #0
    bne	.L_skip_68
    ldr	r4, =0x00000C28
    add	r0, r0, r4
.L_skip_68:
    ldr	r1, =str_single
    add	r2, r1, #0
    add	r2, #8
    bl	F_0809BBD4
    b	.L_skip_76
    .ltorg
.L_skip_69:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #10
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_skip_70
    cmp	r0, #1
    beq	.L_skip_71
    add	r4, sp, #16
    ldr	r1, =str_6_d_7_minutes
    add	r0, r4, #0
    movs	r2, #30
    bl	ReplaceIntegerInTemplate
    add	r2, r4, #0
    b	.L_skip_72
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_70:
    ldr	r2, =str_none
    b	.L_skip_72
    .ltorg
.L_skip_71:
    ldr	r1, =str_6_d_7_minutes
    mov	r0, sp
    movs	r2, #10
    bl	ReplaceIntegerInTemplate
    mov	r2, sp
.L_skip_72:
    ldr	r1, =UnkRam_03000270
    ldr	r6, =0x0000042C
    add	r1, r1, r6
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_74
    ldr	r3, =str_are_these_settings_ok
    ldr	r1, =DuelSettings
    movs	r0, #8
    ldrb	r1, [r1, #2]
    and	r0, r1
    ldr	r4, =0x00000B48
    add	r1, r3, r4
    cmp	r0, #0
    beq	.L_skip_73
    movs	r6, #181
    lsl	r6, r6, #4
    add	r1, r3, r6
.L_skip_73:
    add	r0, r3, #0
    bl	F_0809BBD4
    bl	F_0809BD28
    b	.L_skip_76
    .ltorg
.L_skip_74:
    ldr	r3, =str_opponent_is_processing
    ldr	r1, =DuelSettings
    movs	r0, #8
    ldrb	r1, [r1, #2]
    and	r0, r1
    ldr	r4, =0x00000C32
    add	r1, r3, r4
    cmp	r0, #0
    beq	.L_skip_75
    ldr	r6, =0x00000C3A
    add	r1, r3, r6
.L_skip_75:
    add	r0, r3, #0
    bl	F_0809BBD4
.L_skip_76:
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_F_0800D766
    .ltorg
.L_case_29:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_77
    bl	.L_F_0800D766
.L_skip_77:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_F_0800D766
.L_case_30:
    ldr	r1, =UnkRam_03000270
    ldr	r0, =0x0000042C
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_80
    ldr	r4, =0x0000EC01
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_skip_78
    bl	.L_F_0800D766
.L_skip_78:
    add	r0, r4, #0
    bl	ClearDuelOptionResult
    ldr	r3, =DuelSettings
    ldrb	r1, [r3, #2]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_79
    movs	r2, #65
    neg	r2, r2
    and	r2, r1
    strb	r2, [r3, #2]
    ldr	r1, [r3, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #2]
    ldr	r2, =DuelState
    ldr	r1, =0x00000437
    add	r2, r2, r1
    movs	r0, #15
    ldrb	r3, [r2, #0]
    and	r0, r3
    b	.L_skip_81
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_79:
    ldr	r2, =DuelState
    ldr	r4, =0x00000437
    add	r2, r2, r4
    movs	r0, #15
    ldrb	r6, [r2, #0]
    and	r0, r6
    b	.L_skip_83
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_80:
    ldr	r0, =0x0000EC01
    bl	QueueDuelCommandNoArgs
    ldr	r3, =DuelSettings
    ldrb	r1, [r3, #2]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_82
    movs	r2, #65
    neg	r2, r2
    and	r2, r1
    strb	r2, [r3, #2]
    ldr	r1, [r3, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #2]
    ldr	r2, =DuelState
    ldr	r0, =0x00000437
    add	r2, r2, r0
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
.L_skip_81:
    movs	r1, #80
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0x0000EC04
    bl	ClearDuelOptionResult
    b	.L_skip_84
    .ltorg
.L_skip_82:
    ldr	r2, =DuelState
    ldr	r3, =0x00000437
    add	r2, r2, r3
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
.L_skip_83:
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0x0000EC08
    bl	ClearDuelOptionResult
    ldr	r0, =0x0000EC09
    bl	ClearDuelOptionResult
.L_skip_84:
    ldr	r1, =DuelSettings
    movs	r0, #0
    strb	r0, [r1, #0]
    bl	.L_F_0800D766
    .ltorg
.L_case_31:
    ldr	r0, =DuelSettings
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #6
    bls	.L_skip_85
    bl	.L_F_0800D766
.L_skip_85:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_7
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_7:
    .word .L_case_32
    .word .L_case_33
    .word .L_case_34
    .word .L_case_35
    .word .L_case_36
    .word .L_case_37
    .word .L_case_38
.L_case_32:
    ldr	r1, =UnkRam_03000270
    ldr	r0, =0x0000042C
    add	r1, r1, r0
    movs	r2, #4
    mov	r8, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_86
    b	.L_skip_95
.L_skip_86:
    ldr	r1, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r1, r3
    ldrh	r2, [r0, #0]
    movs	r5, #48
    add	r4, r5, #0
    and	r4, r2
    add	r3, r1, #0
    cmp	r4, #0
    beq	.L_skip_87
    movs	r0, #1
    ldrh	r4, [r6, #2]
    and	r0, r4
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #1
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #2]
    movs	r0, #0
    bl	.L_F_0800D762
    .ltorg
.L_skip_87:
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_93
    ldr	r0, [r6, #0]
    lsl	r1, r0, #15
    lsr	r0, r1, #31
    cmp	r0, #0
    beq	.L_skip_88
    cmp	r0, #1
    beq	.L_skip_92
    b	.L_skip_93
.L_skip_88:
    ldr	r0, =0x0000EC08
    lsr	r1, r1, #31
    bl	QueueDuelCommandOneArg
    ldrb	r2, [r6, #2]
    add	r0, r5, #0
    and	r0, r2
    cmp	r0, #32
    bne	.L_skip_89
    ldr	r0, [r6, #0]
    lsl	r0, r0, #10
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #3
    and	r0, r1
    lsl	r0, r0, #4
    movs	r1, #49
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r6, #2]
.L_skip_89:
    ldr	r4, =UnkRam_02020C88
    ldr	r2, [r6, #0]
    lsl	r2, r2, #10
    lsr	r1, r2, #30
    lsl	r1, r1, #4
    movs	r0, #49
    neg	r0, r0
    ldrb	r3, [r4, #6]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #6]
    lsr	r2, r2, #30
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    bl	F_08025664
    movs	r0, #8
    ldrb	r6, [r6, #2]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_90
    movs	r0, #12
    ldrb	r6, [r4, #6]
    orr	r0, r6
    b	.L_skip_91
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_90:
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r4, #6]
    and	r0, r1
    mov	r2, r8
    orr	r0, r2
.L_skip_91:
    strb	r0, [r4, #6]
    movs	r0, #2
    bl	F_0809BB44
    ldr	r0, =DuelSettings
    ldrb	r1, [r0, #0]
    add	r1, #1
    movs	r2, #0
    strb	r1, [r0, #0]
    strb	r2, [r0, #1]
    bl	.L_F_0800D760
    .ltorg
.L_skip_92:
    movs	r0, #64
    ldrb	r3, [r6, #2]
    orr	r0, r3
    strb	r0, [r6, #2]
    ldr	r0, =0x0000EC09
    ldr	r1, [r6, #0]
    lsl	r1, r1, #9
    lsr	r1, r1, #31
    bl	QueueDuelCommandOneArg
    ldrb	r0, [r6, #0]
    add	r0, #4
    strb	r0, [r6, #0]
    strb	r4, [r6, #1]
    movs	r0, #2
    bl	.L_F_0800D762
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_93:
    movs	r4, #164
    lsl	r4, r4, #1
    add	r1, r3, r4
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_94
    bl	.L_F_0800D766
.L_skip_94:
    movs	r0, #1
    ldrb	r1, [r6, #2]
    orr	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r6, #2]
    ldr	r0, =0x0000EC09
    ldr	r1, [r6, #0]
    lsl	r1, r1, #9
    lsr	r1, r1, #31
    bl	QueueDuelCommandOneArg
    movs	r1, #0
    ldrb	r0, [r6, #0]
    add	r0, #4
    strb	r0, [r6, #0]
    strb	r1, [r6, #1]
    movs	r0, #2
    bl	.L_F_0800D762
    .ltorg
.L_skip_95:
    ldr	r4, =0x0000EC08
    add	r0, r4, #0
    bl	TestDuelOptionResult
    add	r5, r0, #0
    cmp	r5, #0
    beq	.L_skip_99
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r4, =DuelSettings
    movs	r1, #1
    and	r0, r1
    movs	r2, #2
    neg	r2, r2
    ldrb	r3, [r4, #2]
    and	r2, r3
    orr	r2, r0
    strb	r2, [r4, #2]
    ldr	r5, =UnkRam_02020C88
    ldr	r0, [r4, #0]
    lsl	r3, r0, #10
.L_F_0800CF2C:
    movs	r6, #3
    mov	ip, r6
    lsr	r1, r3, #30
    lsl	r1, r1, #4
    movs	r7, #49
    neg	r7, r7
    add	r0, r7, #0
    ldrb	r6, [r5, #6]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r5, #6]
    movs	r0, #48
    and	r0, r2
    cmp	r0, #32
    bne	.L_skip_96
    lsr	r0, r3, #30
    add	r0, #1
    mov	r1, ip
    and	r0, r1
    lsl	r0, r0, #4
    and	r2, r7
    orr	r2, r0
    strb	r2, [r4, #2]
.L_skip_96:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #10
    lsr	r0, r0, #30
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    bl	F_08025664
    movs	r0, #8
    ldrb	r4, [r4, #2]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_97
    movs	r0, #12
    ldrb	r2, [r5, #6]
    orr	r0, r2
    b	.L_skip_98
    .ltorg
.L_skip_97:
    movs	r0, #13
    neg	r0, r0
    ldrb	r3, [r5, #6]
    and	r0, r3
    mov	r4, r8
    orr	r0, r4
.L_skip_98:
    strb	r0, [r5, #6]
    movs	r0, #1
    bl	F_0809BB44
    ldr	r0, =DuelSettings
    ldrb	r1, [r0, #0]
    add	r1, #1
    movs	r2, #0
    strb	r1, [r0, #0]
    strb	r2, [r0, #1]
    bl	.L_F_0800D760
    .ltorg
.L_skip_99:
    ldr	r4, =0x0000EC09
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_skip_100
    bl	.L_F_0800D766
.L_skip_100:
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r2, =DuelSettings
    movs	r1, #1
    and	r0, r1
    lsl	r0, r0, #6
    movs	r1, #65
    neg	r1, r1
    ldrb	r6, [r2, #2]
    and	r1, r6
    orr	r1, r0
    strb	r1, [r2, #2]
    ldrb	r0, [r2, #0]
    add	r0, #4
    strb	r0, [r2, #0]
    strb	r5, [r2, #1]
    add	r0, r4, #0
    bl	ClearDuelOptionResult
    movs	r0, #2
    b	.L_F_0800D762
    .ltorg
.L_case_33:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    bne	.L_skip_101
    b	.L_F_0800D766
.L_skip_101:
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_34:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    bne	.L_skip_102
    b	.L_F_0800D766
.L_skip_102:
    movs	r0, #0
    bl	F_0809BB44
    ldr	r0, =DuelSettings
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    ldr	r0, =str_start_duel
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    b	.L_F_0800D766
    .ltorg
.L_case_35:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_skip_103
    b	.L_F_0800D766
.L_skip_103:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_36:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r1, [r6, #1]
    mul	r0, r1
    cmp	r0, #52
    bgt	.L_skip_104
    b	.L_F_0800D766
.L_skip_104:
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #2]
    and	r0, r2
    strb	r0, [r6, #2]
    movs	r1, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_106
    ldr	r4, =str_6_d_7_minutes
    mov	r0, sp
    add	r1, r4, #0
    movs	r2, #10
    bl	ReplaceIntegerInTemplate
    add	r5, sp, #16
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #30
    bl	ReplaceIntegerInTemplate
    ldr	r0, =UnkRam_03000270
    ldr	r3, =0x0000042C
    add	r0, r0, r3
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r6, =0xFFFFF3AE
    add	r0, r4, r6
    cmp	r1, #0
    bne	.L_skip_105
    add	r0, r4, #0
    sub	r0, #18
.L_skip_105:
    sub	r1, r4, #6
    mov	r2, sp
    add	r3, r5, #0
    bl	F_0809BCD4
    b	.L_skip_108
    .ltorg
.L_skip_106:
    ldr	r1, =UnkRam_03000270
    ldr	r0, =0x0000042C
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_107
    ldr	r0, =str_opponent_is_processing
    ldr	r2, =0xFFFFE9A8
    add	r1, r0, r2
    ldr	r3, =0xFFFFE9AE
    add	r2, r0, r3
    bl	F_0809BBD4
    b	.L_skip_108
    .ltorg
.L_skip_107:
    ldr	r0, =str_select_heads_or_tails
    ldr	r4, =0x0000289C
    add	r1, r0, r4
    ldr	r6, =0x000028A2
    add	r2, r0, r6
    bl	F_0809BBD4
.L_skip_108:
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_37:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_109
    b	.L_F_0800D766
.L_skip_109:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
.L_case_38:
    ldr	r1, =UnkRam_03000270
    ldr	r0, =0x0000042C
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_112
    ldr	r4, =0x0000EC01
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_skip_110
    b	.L_F_0800D766
.L_skip_110:
    add	r0, r4, #0
    bl	ClearDuelOptionResult
    ldr	r2, =DuelSettings
    ldrb	r1, [r2, #2]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_111
    movs	r0, #65
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #2]
    ldr	r2, =DuelState
    ldr	r1, =0x00000437
    add	r2, r2, r1
    movs	r0, #15
    ldrb	r3, [r2, #0]
    and	r0, r3
    b	.L_skip_113
    .ltorg
.L_skip_111:
    ldr	r0, =DuelState
    ldr	r4, =0x00000437
    add	r0, r0, r4
    movs	r1, #15
    ldrb	r6, [r0, #0]
    and	r1, r6
    movs	r2, #128
    b	.L_skip_115
    .ltorg
.L_skip_112:
    ldr	r0, =0x0000EC01
    bl	QueueDuelCommandNoArgs
    ldr	r2, =DuelSettings
    ldrb	r1, [r2, #2]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_114
    movs	r0, #65
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #2]
    ldr	r2, =DuelState
    ldr	r0, =0x00000437
    add	r2, r2, r0
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
.L_skip_113:
    movs	r1, #96
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0x0000EC06
    bl	ClearDuelOptionResult
    ldr	r0, =0x0000EC07
    bl	ClearDuelOptionResult
    b	.L_skip_116
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_114:
    ldr	r0, =DuelState
    ldr	r2, =0x00000437
    add	r0, r0, r2
    movs	r1, #15
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #144
.L_skip_115:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_116:
    ldr	r1, =DuelSettings
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_39:
    ldr	r0, =DuelSettings
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #5
    bls	.L_skip_117
    b	.L_F_0800D766
.L_skip_117:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_8
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_8:
    .word .L_case_40
    .word .L_case_41
    .word .L_case_42
    .word .L_case_43
    .word .L_case_44
    .word .L_case_45
.L_case_40:
    ldr	r6, =0x0000EC0A
    add	r0, r6, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_skip_118
    b	.L_F_0800D766
.L_skip_118:
    bl	Random
    ldr	r5, =DuelSettings
    movs	r1, #1
    and	r0, r1
    movs	r4, #1
    lsl	r0, r0, #1
    movs	r1, #3
    neg	r1, r1
    ldrb	r2, [r5, #2]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r5, #2]
    add	r0, r6, #0
    bl	GetDuelOptionResult
    and	r0, r4
    movs	r2, #2
    neg	r2, r2
    ldrb	r3, [r5, #2]
    and	r2, r3
    orr	r2, r0
    strb	r2, [r5, #2]
    ldr	r0, [r5, #0]
    lsl	r1, r0, #15
    lsl	r0, r0, #14
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_119
    movs	r0, #4
    orr	r2, r0
    b	.L_skip_120
    .ltorg
.L_skip_119:
    movs	r0, #5
    neg	r0, r0
    and	r2, r0
.L_skip_120:
    strb	r2, [r5, #2]
    ldr	r0, =0x0000EC0B
    ldr	r4, =DuelSettings
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #31
    lsl	r2, r2, #13
    lsr	r2, r2, #31
    lsl	r2, r2, #8
    orr	r1, r2
    bl	QueueDuelCommandOneArg
    movs	r0, #0
    strb	r0, [r4, #1]
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_F_0800D760
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_41:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_skip_121
    b	.L_F_0800D766
.L_skip_121:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_42:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r4, [r6, #1]
    mul	r0, r4
    cmp	r0, #52
    bgt	.L_skip_122
    b	.L_F_0800D766
.L_skip_122:
    bl	ClearScreenFade
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_43:
    ldrb	r0, [r6, #2]
    lsr	r1, r0, #1
    movs	r0, #1
    bic	r0, r1
    ldr	r2, [r6, #0]
    lsl	r2, r2, #13
    lsr	r1, r2, #31
    add	r2, r1, #0
    bl	F_0808E630
    cmp	r0, #0
    bne	.L_skip_123
    b	.L_F_0800D766
.L_skip_123:
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r6, #2]
    and	r0, r1
    strb	r0, [r6, #2]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
.L_case_44:
    ldr	r0, =0x0000EC0C
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_skip_124
    b	.L_F_0800D766
.L_skip_124:
    ldr	r0, =DuelSettings
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_125
    cmp	r0, #1
    beq	.L_skip_126
    b	.L_skip_127
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_125:
    ldr	r0, =str_select_to_go_first_or_second
    add	r1, r0, #0
    add	r1, #30
    add	r2, r0, #0
    add	r2, #40
    bl	F_0809BBD4
    b	.L_skip_127
    .ltorg
.L_skip_126:
    ldr	r0, =str_opponent_is_processing
    add	r1, r0, #0
    sub	r1, #40
    add	r2, r0, #0
    sub	r2, #30
    bl	F_0809BBD4
.L_skip_127:
    ldr	r0, =DuelFieldState + 0x4C
    movs	r1, #5
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_45:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_128
    b	.L_F_0800D766
.L_skip_128:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_129
    cmp	r0, #1
    beq	.L_skip_130
    b	.L_skip_132
.L_skip_129:
    ldr	r0, =DuelState
    ldr	r2, =0x00000437
    add	r0, r0, r2
    movs	r1, #15
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #160
    b	.L_skip_131
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_130:
    ldr	r0, =DuelState
    ldr	r4, =0x00000437
    add	r0, r0, r4
    movs	r1, #15
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #176
.L_skip_131:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_132:
    movs	r0, #0
    strb	r0, [r6, #0]
    strb	r0, [r6, #1]
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_46:
    ldr	r0, =DuelSettings
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #5
    bls	.L_skip_133
    b	.L_F_0800D766
.L_skip_133:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_9
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_9:
    .word .L_case_47
    .word .L_case_48
    .word .L_case_49
    .word .L_case_50
    .word .L_case_51
    .word .L_case_52
.L_case_47:
    ldr	r0, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    movs	r4, #192
    and	r4, r1
    cmp	r4, #0
    beq	.L_skip_134
    movs	r0, #1
    ldrh	r4, [r6, #2]
    and	r0, r4
    movs	r1, #1
    bic	r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #2]
    movs	r0, #0
    b	.L_F_0800D762
    .ltorg
.L_skip_134:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_135
    b	.L_F_0800D766
.L_skip_135:
    ldr	r0, =0x0000EC0A
    movs	r1, #1
    ldrh	r3, [r6, #2]
    and	r1, r3
    bl	QueueDuelCommandOneArg
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    strb	r4, [r6, #1]
    b	.L_F_0800D760
    .ltorg
.L_case_48:
    ldr	r6, =0x0000EC0B
    add	r0, r6, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_skip_136
    b	.L_F_0800D766
.L_skip_136:
    add	r0, r6, #0
    bl	GetDuelOptionResult
    ldr	r4, =DuelSettings
    movs	r5, #1
    and	r0, r5
    lsl	r0, r0, #1
    movs	r1, #3
    neg	r1, r1
    ldrb	r2, [r4, #2]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #2]
    add	r0, r6, #0
    bl	GetDuelOptionResult
    lsr	r0, r0, #8
    and	r0, r5
    lsl	r0, r0, #2
    movs	r1, #5
    neg	r1, r1
    ldrb	r3, [r4, #2]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r4, #2]
    movs	r0, #0
    strb	r0, [r4, #1]
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_49:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_skip_137
    b	.L_F_0800D766
.L_skip_137:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_50:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r4, [r6, #1]
    mul	r0, r4
    cmp	r0, #52
    bgt	.L_skip_138
    b	.L_F_0800D766
.L_skip_138:
    bl	ClearScreenFade
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_51:
    ldrb	r0, [r6, #2]
    lsr	r1, r0, #1
    movs	r0, #1
    bic	r0, r1
    ldr	r2, [r6, #0]
    lsl	r2, r2, #13
    lsr	r1, r2, #31
    add	r2, r1, #0
    bl	F_0808E630
    cmp	r0, #0
    bne	.L_skip_139
    b	.L_F_0800D766
.L_skip_139:
    ldr	r0, =0x0000EC0C
    bl	QueueDuelCommandNoArgs
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_140
    cmp	r0, #1
    beq	.L_skip_141
    b	.L_skip_142
    .ltorg
.L_skip_140:
    ldr	r0, =str_opponent_is_processing
    add	r1, r0, #0
    sub	r1, #40
    add	r2, r0, #0
    sub	r2, #30
    bl	F_0809BBD4
    b	.L_skip_142
    .ltorg
.L_skip_141:
    ldr	r0, =str_select_to_go_first_or_second
    add	r1, r0, #0
    add	r1, #30
    add	r2, r0, #0
    add	r2, #40
    bl	F_0809BBD4
.L_skip_142:
    ldr	r4, =DuelSettings
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    strb	r0, [r4, #2]
    ldr	r0, =DuelFieldState + 0x4C
    movs	r1, #5
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_52:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_143
    b	.L_F_0800D766
.L_skip_143:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_144
    cmp	r0, #1
    beq	.L_skip_145
    b	.L_skip_147
.L_skip_144:
    ldr	r0, =DuelState
    ldr	r2, =0x00000437
    add	r0, r0, r2
    movs	r1, #15
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #176
    b	.L_skip_146
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_145:
    ldr	r0, =DuelState
    ldr	r4, =0x00000437
    add	r0, r0, r4
    movs	r1, #15
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #160
.L_skip_146:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_147:
    movs	r0, #0
    strb	r0, [r6, #0]
    strb	r0, [r6, #1]
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_53:
    ldr	r0, =DuelSettings
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #5
    bls	.L_skip_148
    b	.L_F_0800DAFE
.L_skip_148:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_10
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_10:
    .word .L_case_54
    .word .L_case_55
    .word .L_case_56
    .word .L_case_57
    .word .L_case_58
    .word .L_case_59
.L_case_54:
    ldr	r0, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    movs	r0, #192
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_149
    movs	r0, #1
    ldrh	r4, [r6, #2]
    and	r0, r4
    movs	r1, #1
    bic	r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #2]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #2]
    movs	r0, #0
    b	.L_F_0800D762
    .ltorg
.L_skip_149:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_F_0800D766
    movs	r0, #1
    ldrh	r6, [r6, #2]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_150
    cmp	r0, #1
    beq	.L_skip_151
    b	.L_skip_153
.L_skip_150:
    ldr	r0, =DuelState
    movs	r3, #135
    lsl	r3, r3, #3
    add	r0, r0, r3
    movs	r1, #4
    neg	r1, r1
    ldrb	r4, [r0, #0]
    and	r1, r4
    movs	r2, #1
    b	.L_skip_152
    .ltorg
.L_skip_151:
    ldr	r0, =DuelState
    movs	r6, #135
    lsl	r6, r6, #3
    add	r0, r0, r6
    movs	r1, #4
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
.L_skip_152:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_153:
    movs	r0, #1
    bl	F_0809BB44
    ldr	r2, =DuelSettings
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
    ldr	r0, =0x0000EC0D
    movs	r1, #1
    ldrh	r2, [r2, #2]
    and	r1, r2
    bl	QueueDuelCommandOneArg
.L_F_0800D760:
    movs	r0, #1
.L_F_0800D762:
    bl	PlaySfx
.L_F_0800D766:
    movs	r0, #0
    b	.L_skip_178
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_55:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    beq	.L_F_0800D766
    ldr	r4, =DuelSettings
    movs	r0, #1
    ldrb	r3, [r4, #2]
    and	r0, r3
    ldr	r1, =str_you_go_first
    cmp	r0, #0
    beq	.L_skip_154
    add	r1, #14
.L_skip_154:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_56:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    beq	.L_F_0800D766
    movs	r0, #0
    bl	F_0809BB44
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_57:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    blt	.L_F_0800D766
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_58:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r4, [r6, #1]
    mul	r0, r4
    cmp	r0, #52
    ble	.L_F_0800D766
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_59:
    ldr	r0, =0x0000EC0E
    bl	TestDuelOptionResult
    cmp	r0, #0
    beq	.L_F_0800D766
    ldr	r0, =0x0000EC0F
    bl	QueueDuelCommandNoArgs
    b	.L_F_0800DAFE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_60:
    ldr	r0, =DuelSettings
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #5
    bls	.L_skip_155
    b	.L_F_0800DAFE
.L_skip_155:
    lsl	r0, r3, #2
    ldr	r1, =.L_jumptable_11
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_11:
    .word .L_case_61
    .word .L_case_62
    .word .L_case_63
    .word .L_case_64
    .word .L_case_65
    .word .L_case_66
.L_case_61:
    ldr	r4, =0x0000EC0D
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_skip_156
    b	.L_F_0800D766
.L_skip_156:
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r2, =DuelSettings
    movs	r3, #1
    and	r0, r3
    movs	r1, #2
    neg	r1, r1
    ldrb	r6, [r2, #2]
    and	r1, r6
    orr	r1, r0
    strb	r1, [r2, #2]
    movs	r0, #1
    ldrh	r2, [r2, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_157
    cmp	r0, #1
    beq	.L_skip_158
    b	.L_skip_159
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_157:
    ldr	r0, =DuelState
    movs	r1, #135
    lsl	r1, r1, #3
    add	r0, r0, r1
    movs	r1, #4
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r0, #0]
    b	.L_skip_159
    .ltorg
.L_skip_158:
    ldr	r1, =DuelState
    movs	r4, #135
    lsl	r4, r4, #3
    add	r1, r1, r4
    movs	r0, #4
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    orr	r0, r3
    strb	r0, [r1, #0]
.L_skip_159:
    movs	r0, #1
    bl	F_0809BB44
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_F_0800D760
    .ltorg
.L_case_62:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    bne	.L_skip_160
    b	.L_F_0800D766
.L_skip_160:
    ldr	r4, =DuelSettings
    movs	r0, #1
    ldrb	r1, [r4, #2]
    and	r0, r1
    ldr	r1, =str_you_go_second
    cmp	r0, #0
    beq	.L_skip_161
    sub	r1, #14
.L_skip_161:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_63:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    bne	.L_skip_162
    b	.L_F_0800D766
.L_skip_162:
    movs	r0, #0
    bl	F_0809BB44
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_64:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_skip_163
    b	.L_F_0800D766
.L_skip_163:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_65:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r2, [r6, #1]
    mul	r0, r2
    cmp	r0, #52
    bgt	.L_skip_164
    b	.L_F_0800D766
.L_skip_164:
    ldr	r0, =0x0000EC0E
    bl	QueueDuelCommandNoArgs
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .ltorg
.L_case_66:
    ldr	r0, =0x0000EC0F
    bl	TestDuelOptionResult
    cmp	r0, #0
    beq	.L_skip_165
    b	.L_F_0800DAFE
.L_skip_165:
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_67:
    ldr	r6, =DuelSettings
    ldrb	r2, [r6, #0]
    add	r0, r2, #0
    cmp	r0, #1
    beq	.L_skip_171
    cmp	r0, #1
    bgt	.L_skip_166
    cmp	r0, #0
    beq	.L_skip_167
    b	.L_F_0800DAFE
    .ltorg
.L_skip_166:
    cmp	r0, #2
    beq	.L_skip_172
    cmp	r0, #3
    beq	.L_skip_175
    b	.L_F_0800DAFE
.L_skip_167:
    ldr	r1, =UnkRam_03000270
    ldr	r3, =0x0000042C
    add	r1, r1, r3
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_168
    ldr	r0, =UnkRam_02020630
    ldr	r4, =0x0000034E
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    b	.L_skip_169
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_168:
    ldr	r0, =UnkRam_02020630
    ldr	r1, =0x0000034D
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
.L_skip_169:
    cmp	r0, #0
    blt	.L_skip_170
    b	.L_F_0800D766
.L_skip_170:
    add	r0, r2, #1
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_171:
    add	r0, r2, #1
    b	.L_skip_174
.L_skip_172:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r1, =SaveData
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #30
    add	r1, #1
    lsl	r0, r1
    cmp	r0, #63
    bgt	.L_skip_173
    b	.L_F_0800D766
.L_skip_173:
    ldrb	r0, [r6, #0]
    add	r0, #1
.L_skip_174:
    strb	r0, [r6, #0]
    b	.L_F_0800D766
    .ltorg
.L_skip_175:
    ldr	r1, =UnkRam_03000270
    ldr	r2, =0x0000042C
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    cmp	r4, #0
    bne	.L_skip_177
    ldr	r5, =0x0000EC01
    add	r0, r5, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_skip_176
    b	.L_F_0800D766
.L_skip_176:
    add	r0, r5, #0
    bl	ClearDuelOptionResult
    strb	r4, [r6, #0]
    strb	r4, [r6, #1]
    b	.L_F_0800DAFE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_177:
    ldr	r0, =0x0000EC01
    bl	QueueDuelCommandNoArgs
    movs	r0, #0
    strb	r0, [r6, #0]
    strb	r0, [r6, #1]
    b	.L_F_0800DAFE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_68:
    ldr	r0, =UnkRam_02020630
    movs	r3, #211
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    blt	.L_F_0800DAFE
    b	.L_F_0800D766
.L_F_0800DAFE:
    movs	r0, #1
.L_skip_178:
    add	sp, #32
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
