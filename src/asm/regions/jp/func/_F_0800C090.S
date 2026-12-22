.file "_F_0800C090.S"
.thumb
.balign 4
F_0800C090:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #32
    bl	F_0809B9AC
    ldr	r0, .L_data_1
    ldr	r1, .L_data_2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #4
    sub	r0, #1
    cmp	r0, #11
    bls	.L_loc_2
    bl	.L_loc_251
.L_loc_2:
    lsl	r0, r0, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_1:
    .word DuelState
.L_data_2:
    .word 0x00000437
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_237
    .word .L_loc_21
    .word .L_loc_3
    .word .L_loc_43
    .word .L_loc_61
    .word .L_loc_80
    .word .L_loc_117
    .word .L_loc_157
    .word .L_loc_180
    .word .L_loc_202
    .word .L_loc_219
    .word .L_loc_250
.L_loc_3:
    ldr	r0, .L_data_5
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #4
    bls	.L_loc_4
    bl	.L_loc_251
.L_loc_4:
    lsl	r0, r3, #2
    ldr	r1, .L_data_6
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_5:
    .word DuelSettings
.L_data_6:
    .word .L_data_7
.L_data_7:
    .word .L_loc_5
    .word .L_loc_12
    .word .L_loc_15
    .word .L_loc_17
    .word .L_loc_19
.L_loc_5:
    ldr	r0, .L_data_8
    movs	r2, #164
    lsl	r2, r2, #1
    add	r4, r0, r2
    movs	r0, #192
    ldrh	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_loc_6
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
.L_loc_6:
    movs	r0, #1
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    bne	.L_loc_7
    bl	.L_loc_212
.L_loc_7:
    ldr	r0, .L_data_9
    movs	r1, #1
    ldrh	r0, [r0, #2]
    and	r1, r0
    cmp	r1, #0
    beq	.L_loc_8
    cmp	r1, #1
    beq	.L_loc_9
    b	.L_loc_11
    .hword 0x0000
.L_data_8:
    .word SysState
.L_data_9:
    .word DuelSettings
.L_loc_8:
    ldr	r0, .L_data_10
    movs	r3, #135
    lsl	r3, r3, #3
    add	r0, r0, r3
    movs	r1, #4
    neg	r1, r1
    ldrb	r4, [r0, #0]
    and	r1, r4
    movs	r2, #1
    b	.L_loc_10
.L_data_10:
    .word DuelState
.L_loc_9:
    ldr	r0, .L_data_11
    movs	r6, #135
    lsl	r6, r6, #3
    add	r0, r0, r6
    movs	r1, #4
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
.L_loc_10:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_loc_11:
    movs	r0, #1
    bl	F_0809BB44
    ldr	r1, .L_data_12
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_loc_210
.L_data_11:
    .word DuelState
.L_data_12:
    .word DuelSettings
.L_loc_12:
    ldr	r0, .L_data_13
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    bne	.L_loc_13
    bl	.L_loc_212
.L_loc_13:
    ldr	r4, .L_data_14
    movs	r0, #1
    ldrb	r3, [r4, #2]
    and	r0, r3
    ldr	r1, .L_data_15
    cmp	r0, #0
    beq	.L_loc_14
    add	r1, #20
.L_loc_14:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    bl	.L_loc_212
.L_data_13:
    .word SaveData
.L_data_14:
    .word DuelSettings
.L_data_15:
    .word str_you_go_first
.L_loc_15:
    ldr	r0, .L_data_16
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    bne	.L_loc_16
    bl	.L_loc_212
.L_loc_16:
    movs	r0, #0
    bl	F_0809BB44
    ldr	r1, .L_data_17
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_loc_212
    .hword 0x0000
.L_data_16:
    .word SaveData
.L_data_17:
    .word DuelSettings
.L_loc_17:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, .L_data_18
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_loc_18
    bl	.L_loc_212
.L_loc_18:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_loc_212
.L_data_18:
    .word SaveData
.L_loc_19:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, .L_data_19
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r6, [r6, #1]
    mul	r0, r6
    lsl	r0, r0, #2
    cmp	r0, #191
    ble	.L_loc_20
    bl	.L_loc_251
.L_loc_20:
    bl	.L_loc_212
    .hword 0x0000   @ pad
.L_data_19:
    .word SaveData
.L_loc_21:
    ldr	r0, .L_data_20
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #4
    bls	.L_loc_22
    bl	.L_loc_251
.L_loc_22:
    lsl	r0, r3, #2
    ldr	r1, .L_data_21
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_20:
    .word DuelSettings
.L_data_21:
    .word .L_data_22
.L_data_22:
    .word .L_loc_23
    .word .L_loc_28
    .word .L_loc_30
    .word .L_loc_32
    .word .L_loc_37
.L_loc_23:
    ldr	r0, .L_data_23
    movs	r1, #164
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #192
    ldrh	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_loc_24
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
.L_loc_24:
    movs	r0, #1
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    bne	.L_loc_25
    bl	.L_loc_212
.L_loc_25:
    bl	Random
    ldr	r3, .L_data_24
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
    bne	.L_loc_26
    movs	r0, #4
    orr	r2, r0
    b	.L_loc_27
.L_data_23:
    .word SysState
.L_data_24:
    .word DuelSettings
.L_loc_26:
    movs	r0, #5
    neg	r0, r0
    and	r2, r0
.L_loc_27:
    strb	r2, [r3, #2]
    ldr	r1, .L_data_25
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_loc_210
.L_data_25:
    .word DuelSettings
.L_loc_28:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, .L_data_26
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_loc_29
    bl	.L_loc_212
.L_loc_29:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_loc_212
.L_data_26:
    .word SaveData
.L_loc_30:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, .L_data_27
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r1, [r6, #1]
    mul	r0, r1
    lsl	r0, r0, #2
    cmp	r0, #191
    bgt	.L_loc_31
    bl	.L_loc_212
.L_loc_31:
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #2]
    and	r0, r2
    strb	r0, [r6, #2]
    bl	ClearScreenFade
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_loc_212
    .hword 0x0000   @ pad
.L_data_27:
    .word SaveData
.L_loc_32:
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
    bne	.L_loc_33
    bl	.L_loc_212
.L_loc_33:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_loc_34
    cmp	r0, #1
    beq	.L_loc_35
    b	.L_loc_36
.L_loc_34:
    ldr	r0, .L_data_28
    add	r1, r0, #0
    sub	r1, #36
    add	r2, r0, #0
    sub	r2, #30
    bl	F_0809BBD4
    b	.L_loc_36
.L_data_28:
    .word str_opponent_is_processing
.L_loc_35:
    ldr	r0, .L_data_29
    add	r1, r0, #0
    add	r1, #28
    add	r2, r0, #0
    add	r2, #34
    bl	F_0809BBD4
.L_loc_36:
    ldr	r0, .L_data_30
    movs	r1, #5
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldr	r1, .L_data_31
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_loc_212
.L_data_29:
    .word str_select_to_go_first_or_second
.L_data_30:
    .word 0x020281AC
.L_data_31:
    .word DuelSettings
.L_loc_37:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_loc_38
    bl	.L_loc_212
.L_loc_38:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_loc_39
    cmp	r0, #1
    beq	.L_loc_40
    b	.L_loc_42
.L_loc_39:
    ldr	r0, .L_data_32
    ldr	r4, .L_data_33
    add	r0, r0, r4
    movs	r1, #15
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #64
    b	.L_loc_41
.L_data_32:
    .word DuelState
.L_data_33:
    .word 0x00000437
.L_loc_40:
    ldr	r0, .L_data_34
    ldr	r3, .L_data_35
    add	r0, r0, r3
    movs	r1, #15
    ldrb	r4, [r0, #0]
    and	r1, r4
    movs	r2, #48
.L_loc_41:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_loc_42:
    movs	r0, #0
    strb	r0, [r6, #0]
    bl	.L_loc_212
    .hword 0x0000
.L_data_34:
    .word DuelState
.L_data_35:
    .word 0x00000437
.L_loc_43:
    ldr	r0, .L_data_36
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #4
    bls	.L_loc_44
    bl	.L_loc_251
.L_loc_44:
    lsl	r0, r3, #2
    ldr	r1, .L_data_37
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_36:
    .word DuelSettings
.L_data_37:
    .word .L_data_38
.L_data_38:
    .word .L_loc_45
    .word .L_loc_52
    .word .L_loc_55
    .word .L_loc_57
    .word .L_loc_59
.L_loc_45:
    ldrb	r0, [r6, #1]
    ldr	r5, .L_data_39
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #30
    movs	r4, #4
    sub	r1, r4, r1
    bl	__modsi3
    cmp	r0, #0
    bne	.L_loc_46
    bl	Random
    movs	r1, #1
    and	r0, r1
    movs	r1, #2
    neg	r1, r1
    ldrb	r3, [r6, #2]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r6, #2]
.L_loc_46:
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
    bge	.L_loc_47
    bl	.L_loc_212
.L_loc_47:
    movs	r0, #1
    ldrh	r6, [r6, #2]
    and	r0, r6
    cmp	r0, #0
    beq	.L_loc_48
    cmp	r0, #1
    beq	.L_loc_49
    b	.L_loc_51
.L_data_39:
    .word SaveData
.L_loc_48:
    ldr	r0, .L_data_40
    movs	r4, #135
    lsl	r4, r4, #3
    add	r0, r0, r4
    movs	r1, #4
    neg	r1, r1
    ldrb	r6, [r0, #0]
    and	r1, r6
    movs	r2, #2
    b	.L_loc_50
.L_data_40:
    .word DuelState
.L_loc_49:
    ldr	r0, .L_data_41
    movs	r1, #135
    lsl	r1, r1, #3
    add	r0, r0, r1
    movs	r1, #4
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #1
.L_loc_50:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_loc_51:
    movs	r0, #1
    bl	F_0809BB44
    ldr	r0, .L_data_42
    movs	r1, #0
    strb	r1, [r0, #1]
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    bl	.L_loc_210
.L_data_41:
    .word DuelState
.L_data_42:
    .word DuelSettings
.L_loc_52:
    ldr	r0, .L_data_43
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    bne	.L_loc_53
    bl	.L_loc_212
.L_loc_53:
    ldr	r4, .L_data_44
    movs	r0, #1
    ldrb	r3, [r4, #2]
    and	r0, r3
    ldr	r1, .L_data_45
    cmp	r0, #0
    beq	.L_loc_54
    sub	r1, #20
.L_loc_54:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    bl	.L_loc_212
.L_data_43:
    .word SaveData
.L_data_44:
    .word DuelSettings
.L_data_45:
    .word str_you_go_second
.L_loc_55:
    ldr	r0, .L_data_46
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    bne	.L_loc_56
    bl	.L_loc_212
.L_loc_56:
    movs	r0, #0
    bl	F_0809BB44
    ldr	r1, .L_data_47
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_loc_212
    .hword 0x0000
.L_data_46:
    .word SaveData
.L_data_47:
    .word DuelSettings
.L_loc_57:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, .L_data_48
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_loc_58
    bl	.L_loc_212
.L_loc_58:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_loc_212
.L_data_48:
    .word SaveData
.L_loc_59:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, .L_data_49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r6, [r6, #1]
    mul	r0, r6
    lsl	r0, r0, #2
    cmp	r0, #191
    ble	.L_loc_60
    bl	.L_loc_251
.L_loc_60:
    bl	.L_loc_212
    .hword 0x0000   @ pad
.L_data_49:
    .word SaveData
.L_loc_61:
    ldr	r0, .L_data_50
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #4
    bls	.L_loc_62
    bl	.L_loc_212
.L_loc_62:
    lsl	r0, r3, #2
    ldr	r1, .L_data_51
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_50:
    .word DuelSettings
.L_data_51:
    .word .L_data_52
.L_data_52:
    .word .L_loc_63
    .word .L_loc_70
    .word .L_loc_72
    .word .L_loc_75
    .word .L_loc_77
.L_loc_63:
    ldr	r1, .L_data_53
    ldr	r4, .L_data_54
    add	r1, r1, r4
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_68
    ldr	r0, .L_data_55
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r4, #192
    and	r4, r1
    cmp	r4, #0
    beq	.L_loc_64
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
    bl	.L_loc_211
    .hword 0x0000
.L_data_53:
    .word UnkRam_03000270
.L_data_54:
    .word DuelState_unk_42C_0
.L_data_55:
    .word SysState
.L_loc_64:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_65
    ldr	r0, .L_data_56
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
    bl	.L_loc_210
    .hword 0x0000   @ pad
.L_data_56:
    .word 0x0000EC04
.L_loc_65:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_66
    bl	.L_loc_212
.L_loc_66:
    ldr	r0, .L_data_57
    bl	QueueDuelCommandNoArgs
.L_loc_67:
    movs	r0, #2
    bl	PlaySfx
    bl	.L_loc_251
.L_data_57:
    .word 0x0000EC02
.L_loc_68:
    ldr	r4, .L_data_58
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    beq	.L_loc_69
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r3, .L_data_59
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
    bl	.L_loc_210
    .hword 0x0000
.L_data_58:
    .word 0x0000EC04
.L_data_59:
    .word DuelSettings
.L_loc_69:
    ldr	r0, .L_data_60
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_67
    bl	.L_loc_212
    .hword 0x0000   @ pad
.L_data_60:
    .word 0x0000EC02
.L_loc_70:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, .L_data_61
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_loc_71
    bl	.L_loc_212
.L_loc_71:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    movs	r0, #0
    strb	r0, [r6, #1]
    bl	.L_loc_212
.L_data_61:
    .word SaveData
.L_loc_72:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, .L_data_62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r1, [r6, #1]
    mul	r0, r1
    cmp	r0, #52
    bgt	.L_loc_73
    bl	.L_loc_212
.L_loc_73:
    ldr	r4, .L_data_63
    mov	r0, sp
    add	r1, r4, #0
    movs	r2, #10
    bl	ReplaceIntegerInTemplate
    add	r5, sp, #16
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #30
    bl	ReplaceIntegerInTemplate
    ldr	r0, .L_data_64
    ldr	r2, .L_data_65
    add	r0, r0, r2
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r3, .L_data_66
    add	r0, r4, r3
    cmp	r1, #0
    bne	.L_loc_74
    add	r0, r4, #0
    sub	r0, #16
.L_loc_74:
    sub	r1, r4, #6
    mov	r2, sp
    add	r3, r5, #0
    bl	F_0809BCD4
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_loc_212
.L_data_62:
    .word SaveData
.L_data_63:
    .word str_6_d_7_minutes
.L_data_64:
    .word UnkRam_03000270
.L_data_65:
    .word DuelState_unk_42C_0
.L_data_66:
    .word 0xFFFFF224
.L_loc_75:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_loc_76
    bl	.L_loc_212
.L_loc_76:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r6, #2]
    and	r0, r4
    strb	r0, [r6, #2]
    bl	.L_loc_212
.L_loc_77:
    ldr	r1, .L_data_67
    ldr	r6, .L_data_68
    add	r1, r1, r6
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    bne	.L_loc_79
    ldr	r4, .L_data_69
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_78
    bl	.L_loc_212
.L_loc_78:
    add	r0, r4, #0
    bl	ClearDuelOptionResult
    ldr	r0, .L_data_70
    bl	ClearDuelOptionResult
    ldr	r0, .L_data_71
    bl	ClearDuelOptionResult
    ldr	r2, .L_data_72
    ldr	r0, .L_data_73
    add	r2, r2, r0
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #96
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, .L_data_74
    strb	r5, [r0, #0]
    bl	.L_loc_212
.L_data_67:
    .word UnkRam_03000270
.L_data_68:
    .word DuelState_unk_42C_0
.L_data_69:
    .word 0x0000EC01
.L_data_70:
    .word 0x0000EC06
.L_data_71:
    .word 0x0000EC07
.L_data_72:
    .word DuelState
.L_data_73:
    .word 0x00000437
.L_data_74:
    .word DuelSettings
.L_loc_79:
    ldr	r0, .L_data_75
    bl	QueueDuelCommandNoArgs
    ldr	r0, .L_data_76
    bl	ClearDuelOptionResult
    ldr	r0, .L_data_77
    bl	ClearDuelOptionResult
    ldr	r2, .L_data_78
    ldr	r3, .L_data_79
    add	r2, r2, r3
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #96
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r1, .L_data_80
    movs	r0, #0
    strb	r0, [r1, #0]
    bl	.L_loc_212
    .hword 0x0000
.L_data_75:
    .word 0x0000EC01
.L_data_76:
    .word 0x0000EC06
.L_data_77:
    .word 0x0000EC07
.L_data_78:
    .word DuelState
.L_data_79:
    .word 0x00000437
.L_data_80:
    .word DuelSettings
.L_loc_80:
    ldr	r0, .L_data_81
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #4
    bls	.L_loc_81
    bl	.L_loc_212
.L_loc_81:
    lsl	r0, r3, #2
    ldr	r1, .L_data_82
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_81:
    .word DuelSettings
.L_data_82:
    .word .L_data_83
.L_data_83:
    .word .L_loc_82
    .word .L_loc_93
    .word .L_loc_96
    .word .L_loc_107
    .word .L_loc_109
.L_loc_82:
    ldr	r1, .L_data_84
    ldr	r0, .L_data_85
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    bne	.L_loc_90
    ldr	r0, .L_data_86
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r4, #1
    and	r4, r1
    cmp	r4, #0
    beq	.L_loc_83
    ldr	r0, .L_data_87
    ldr	r1, [r6, #0]
    lsl	r1, r1, #10
    lsr	r1, r1, #30
    bl	QueueDuelCommandOneArg
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    strb	r5, [r6, #1]
    bl	.L_loc_210
    .hword 0x0000
.L_data_84:
    .word UnkRam_03000270
.L_data_85:
    .word DuelState_unk_42C_0
.L_data_86:
    .word SysState
.L_data_87:
    .word 0x0000EC06
.L_loc_83:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_84
    movs	r0, #64
    ldrb	r2, [r6, #2]
    orr	r0, r2
    strb	r0, [r6, #2]
    ldr	r0, .L_data_88
    ldr	r1, [r6, #0]
    lsl	r1, r1, #9
    lsr	r1, r1, #31
    bl	QueueDuelCommandOneArg
    ldrb	r0, [r6, #0]
    add	r0, #2
    strb	r0, [r6, #0]
    strb	r4, [r6, #1]
    movs	r0, #2
    bl	.L_loc_211
    .hword 0x0000   @ pad
.L_data_88:
    .word 0x0000EC07
.L_loc_84:
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_87
    ldrb	r2, [r6, #2]
    movs	r0, #48
    and	r0, r2
    cmp	r0, #0
    bne	.L_loc_85
    movs	r0, #49
    neg	r0, r0
    and	r0, r2
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r6, #2]
    b	.L_loc_86
.L_loc_85:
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
.L_loc_86:
    movs	r0, #0
    bl	.L_loc_211
.L_loc_87:
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_88
    bl	.L_loc_212
.L_loc_88:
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
    bls	.L_loc_89
    and	r2, r3
    strb	r2, [r6, #2]
.L_loc_89:
    movs	r0, #0
    bl	.L_loc_211
.L_loc_90:
    ldr	r4, .L_data_89
    add	r0, r4, #0
    bl	TestDuelOptionResult
    add	r5, r0, #0
    cmp	r5, #0
    beq	.L_loc_91
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r2, .L_data_90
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
    bl	.L_loc_210
    .hword 0x0000
.L_data_89:
    .word 0x0000EC06
.L_data_90:
    .word DuelSettings
.L_loc_91:
    ldr	r4, .L_data_91
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_92
    bl	.L_loc_212
.L_loc_92:
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r2, .L_data_92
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
    bl	.L_loc_211
.L_data_91:
    .word 0x0000EC07
.L_data_92:
    .word DuelSettings
.L_loc_93:
    movs	r0, #64
    ldrb	r4, [r6, #2]
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    cmp	r3, #0
    beq	.L_loc_94
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_loc_212
.L_loc_94:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, .L_data_93
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_loc_95
    bl	.L_loc_212
.L_loc_95:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    strb	r3, [r6, #1]
    bl	.L_loc_212
    .hword 0x0000   @ pad
.L_data_93:
    .word SaveData
.L_loc_96:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, .L_data_94
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r1, [r6, #1]
    mul	r0, r1
    cmp	r0, #52
    bgt	.L_loc_97
    bl	.L_loc_212
.L_loc_97:
    movs	r0, #64
    ldrb	r2, [r6, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_loc_99
    ldr	r0, .L_data_95
    ldr	r3, .L_data_96
    add	r0, r0, r3
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, .L_data_97
    cmp	r1, #0
    bne	.L_loc_98
    movs	r4, #219
    lsl	r4, r4, #4
    add	r0, r0, r4
.L_loc_98:
    ldr	r1, .L_data_98
    add	r2, r1, #0
    add	r2, #10
    bl	F_0809BBD4
    b	.L_loc_106
    .hword 0x0000
.L_data_94:
    .word SaveData
.L_data_95:
    .word UnkRam_03000270
.L_data_96:
    .word DuelState_unk_42C_0
.L_data_97:
    .word str_opponent_is_processing
.L_data_98:
    .word str_single
.L_loc_99:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #10
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_loc_100
    cmp	r0, #1
    beq	.L_loc_101
    add	r4, sp, #16
    ldr	r1, .L_data_99
    add	r0, r4, #0
    movs	r2, #30
    bl	ReplaceIntegerInTemplate
    add	r2, r4, #0
    b	.L_loc_102
    .hword 0x0000   @ pad
.L_data_99:
    .word str_6_d_7_minutes
.L_loc_100:
    ldr	r2, .L_data_100
    b	.L_loc_102
.L_data_100:
    .word str_none
.L_loc_101:
    ldr	r1, .L_data_101
    mov	r0, sp
    movs	r2, #10
    bl	ReplaceIntegerInTemplate
    mov	r2, sp
.L_loc_102:
    ldr	r1, .L_data_102
    ldr	r6, .L_data_103
    add	r1, r1, r6
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_104
    ldr	r3, .L_data_104
    ldr	r1, .L_data_105
    movs	r0, #8
    ldrb	r1, [r1, #2]
    and	r0, r1
    ldr	r4, .L_data_106
    add	r1, r3, r4
    cmp	r0, #0
    beq	.L_loc_103
    ldr	r6, .L_data_107
    add	r1, r3, r6
.L_loc_103:
    add	r0, r3, #0
    bl	F_0809BBD4
    bl	F_0809BD28
    b	.L_loc_106
    .hword 0x0000
.L_data_101:
    .word str_6_d_7_minutes
.L_data_102:
    .word UnkRam_03000270
.L_data_103:
    .word DuelState_unk_42C_0
.L_data_104:
    .word str_are_these_settings_ok
.L_data_105:
    .word DuelSettings
.L_data_106:
    .word SoundDriver_unk_CC2
.L_data_107:
    .word 0x00000CCC
.L_loc_104:
    ldr	r3, .L_data_108
    ldr	r1, .L_data_109
    movs	r0, #8
    ldrb	r1, [r1, #2]
    and	r0, r1
    ldr	r4, .L_data_110
    add	r1, r3, r4
    cmp	r0, #0
    beq	.L_loc_105
    ldr	r6, .L_data_111
    add	r1, r3, r6
.L_loc_105:
    add	r0, r3, #0
    bl	F_0809BBD4
.L_loc_106:
    ldr	r1, .L_data_109
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    bl	.L_loc_212
.L_data_108:
    .word str_opponent_is_processing
.L_data_109:
    .word DuelSettings
.L_data_110:
    .word 0x00000DBA
.L_data_111:
    .word 0x00000DC4
.L_loc_107:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_loc_108
    bl	.L_loc_212
.L_loc_108:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    bl	.L_loc_212
.L_loc_109:
    ldr	r1, .L_data_112
    ldr	r0, .L_data_113
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_112
    ldr	r4, .L_data_114
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_110
    bl	.L_loc_212
.L_loc_110:
    add	r0, r4, #0
    bl	ClearDuelOptionResult
    ldr	r3, .L_data_115
    ldrb	r1, [r3, #2]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_111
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
    ldr	r2, .L_data_116
    ldr	r1, .L_data_117
    add	r2, r2, r1
    movs	r0, #15
    ldrb	r3, [r2, #0]
    and	r0, r3
    b	.L_loc_113
    .hword 0x0000
.L_data_112:
    .word UnkRam_03000270
.L_data_113:
    .word DuelState_unk_42C_0
.L_data_114:
    .word 0x0000EC01
.L_data_115:
    .word DuelSettings
.L_data_116:
    .word DuelState
.L_data_117:
    .word 0x00000437
.L_loc_111:
    ldr	r2, .L_data_118
    ldr	r4, .L_data_119
    add	r2, r2, r4
    movs	r0, #15
    ldrb	r6, [r2, #0]
    and	r0, r6
    b	.L_loc_115
    .hword 0x0000
.L_data_118:
    .word DuelState
.L_data_119:
    .word 0x00000437
.L_loc_112:
    ldr	r0, .L_data_120
    bl	QueueDuelCommandNoArgs
    ldr	r3, .L_data_121
    ldrb	r1, [r3, #2]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_114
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
    ldr	r2, .L_data_122
    ldr	r0, .L_data_123
    add	r2, r2, r0
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
.L_loc_113:
    movs	r1, #80
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, .L_data_124
    bl	ClearDuelOptionResult
    b	.L_loc_116
.L_data_120:
    .word 0x0000EC01
.L_data_121:
    .word DuelSettings
.L_data_122:
    .word DuelState
.L_data_123:
    .word 0x00000437
.L_data_124:
    .word 0x0000EC04
.L_loc_114:
    ldr	r2, .L_data_125
    ldr	r3, .L_data_126
    add	r2, r2, r3
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
.L_loc_115:
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, .L_data_127
    bl	ClearDuelOptionResult
    ldr	r0, .L_data_128
    bl	ClearDuelOptionResult
.L_loc_116:
    ldr	r1, .L_data_129
    movs	r0, #0
    strb	r0, [r1, #0]
    bl	.L_loc_212
.L_data_125:
    .word DuelState
.L_data_126:
    .word 0x00000437
.L_data_127:
    .word 0x0000EC08
.L_data_128:
    .word 0x0000EC09
.L_data_129:
    .word DuelSettings
.L_loc_117:
    ldr	r0, .L_data_130
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #6
    bls	.L_loc_118
    bl	.L_loc_212
.L_loc_118:
    lsl	r0, r3, #2
    ldr	r1, .L_data_131
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_130:
    .word DuelSettings
.L_data_131:
    .word .L_data_132
.L_data_132:
    .word .L_loc_119
    .word .L_loc_135
    .word .L_loc_137
    .word .L_loc_139
    .word .L_loc_141
    .word .L_loc_147
    .word .L_loc_149
.L_loc_119:
    ldr	r1, .L_data_133
    ldr	r0, .L_data_134
    add	r1, r1, r0
    movs	r2, #4
    mov	r8, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_120
    b	.L_loc_129
.L_loc_120:
    ldr	r1, .L_data_135
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r1, r3
    ldrh	r2, [r0, #0]
    movs	r5, #48
    add	r4, r5, #0
    and	r4, r2
    add	r3, r1, #0
    cmp	r4, #0
    beq	.L_loc_121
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
    bl	.L_loc_211
.L_data_133:
    .word UnkRam_03000270
.L_data_134:
    .word DuelState_unk_42C_0
.L_data_135:
    .word SysState
.L_loc_121:
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    beq	.L_loc_127
    ldr	r0, [r6, #0]
    lsl	r1, r0, #15
    lsr	r0, r1, #31
    cmp	r0, #0
    beq	.L_loc_122
    cmp	r0, #1
    beq	.L_loc_126
    b	.L_loc_127
.L_loc_122:
    ldr	r0, .L_data_136
    lsr	r1, r1, #31
    bl	QueueDuelCommandOneArg
    ldrb	r2, [r6, #2]
    add	r0, r5, #0
    and	r0, r2
    cmp	r0, #32
    bne	.L_loc_123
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
.L_loc_123:
    ldr	r4, .L_data_137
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
    beq	.L_loc_124
    movs	r0, #12
    ldrb	r6, [r4, #6]
    orr	r0, r6
    b	.L_loc_125
    .hword 0x0000
.L_data_136:
    .word 0x0000EC08
.L_data_137:
    .word UnkRam_02020C88
.L_loc_124:
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r4, #6]
    and	r0, r1
    mov	r2, r8
    orr	r0, r2
.L_loc_125:
    strb	r0, [r4, #6]
    movs	r0, #2
    bl	F_0809BB44
    ldr	r0, .L_data_138
    ldrb	r1, [r0, #0]
    add	r1, #1
    movs	r2, #0
    strb	r1, [r0, #0]
    strb	r2, [r0, #1]
    bl	.L_loc_210
.L_data_138:
    .word DuelSettings
.L_loc_126:
    movs	r0, #64
    ldrb	r3, [r6, #2]
    orr	r0, r3
    strb	r0, [r6, #2]
    ldr	r0, .L_data_139
    ldr	r1, [r6, #0]
    lsl	r1, r1, #9
    lsr	r1, r1, #31
    bl	QueueDuelCommandOneArg
    ldrb	r0, [r6, #0]
    add	r0, #4
    strb	r0, [r6, #0]
    strb	r4, [r6, #1]
    movs	r0, #2
    bl	.L_loc_211
    .hword 0x0000   @ pad
.L_data_139:
    .word 0x0000EC09
.L_loc_127:
    movs	r4, #164
    lsl	r4, r4, #1
    add	r1, r3, r4
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_128
    bl	.L_loc_212
.L_loc_128:
    movs	r0, #1
    ldrb	r1, [r6, #2]
    orr	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r6, #2]
    ldr	r0, .L_data_140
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
    bl	.L_loc_211
.L_data_140:
    .word 0x0000EC09
.L_loc_129:
    ldr	r4, .L_data_141
    add	r0, r4, #0
    bl	TestDuelOptionResult
    add	r5, r0, #0
    cmp	r5, #0
    beq	.L_loc_133
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r4, .L_data_142
    movs	r1, #1
    and	r0, r1
    movs	r2, #2
    neg	r2, r2
    ldrb	r3, [r4, #2]
    and	r2, r3
    orr	r2, r0
    strb	r2, [r4, #2]
    ldr	r5, .L_data_143
    ldr	r0, [r4, #0]
    lsl	r3, r0, #10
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
    bne	.L_loc_130
    lsr	r0, r3, #30
    add	r0, #1
    mov	r1, ip
    and	r0, r1
    lsl	r0, r0, #4
    and	r2, r7
    orr	r2, r0
    strb	r2, [r4, #2]
.L_loc_130:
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
    beq	.L_loc_131
    movs	r0, #12
    ldrb	r2, [r5, #6]
    orr	r0, r2
    b	.L_loc_132
.L_data_141:
    .word 0x0000EC08
.L_data_142:
    .word DuelSettings
.L_data_143:
    .word UnkRam_02020C88
.L_loc_131:
    movs	r0, #13
    neg	r0, r0
    ldrb	r3, [r5, #6]
    and	r0, r3
    mov	r4, r8
    orr	r0, r4
.L_loc_132:
    strb	r0, [r5, #6]
    movs	r0, #1
    bl	F_0809BB44
    ldr	r0, .L_data_144
    ldrb	r1, [r0, #0]
    add	r1, #1
    movs	r2, #0
    strb	r1, [r0, #0]
    strb	r2, [r0, #1]
    bl	.L_loc_210
.L_data_144:
    .word DuelSettings
.L_loc_133:
    ldr	r4, .L_data_145
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_134
    bl	.L_loc_212
.L_loc_134:
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r2, .L_data_146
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
    b	.L_loc_211
.L_data_145:
    .word 0x0000EC09
.L_data_146:
    .word DuelSettings
.L_loc_135:
    ldr	r0, .L_data_147
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    bne	.L_loc_136
    b	.L_loc_212
.L_loc_136:
    ldr	r1, .L_data_148
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_loc_212
.L_data_147:
    .word SaveData
.L_data_148:
    .word DuelSettings
.L_loc_137:
    ldr	r0, .L_data_149
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    bne	.L_loc_138
    b	.L_loc_212
.L_loc_138:
    movs	r0, #0
    bl	F_0809BB44
    ldr	r0, .L_data_150
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    ldr	r0, .L_data_151
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    b	.L_loc_212
.L_data_149:
    .word SaveData
.L_data_150:
    .word DuelSettings
.L_data_151:
    .word str_start_duel
.L_loc_139:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, .L_data_152
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_loc_140
    b	.L_loc_212
.L_loc_140:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
.L_data_152:
    .word SaveData
.L_loc_141:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, .L_data_153
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r1, [r6, #1]
    mul	r0, r1
    cmp	r0, #52
    bgt	.L_loc_142
    b	.L_loc_212
.L_loc_142:
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #2]
    and	r0, r2
    strb	r0, [r6, #2]
    movs	r1, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_144
    ldr	r4, .L_data_154
    mov	r0, sp
    add	r1, r4, #0
    movs	r2, #10
    bl	ReplaceIntegerInTemplate
    add	r5, sp, #16
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #30
    bl	ReplaceIntegerInTemplate
    ldr	r0, .L_data_155
    ldr	r3, .L_data_156
    add	r0, r0, r3
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r6, .L_data_157
    add	r0, r4, r6
    cmp	r1, #0
    bne	.L_loc_143
    add	r0, r4, #0
    sub	r0, #16
.L_loc_143:
    sub	r1, r4, #6
    mov	r2, sp
    add	r3, r5, #0
    bl	F_0809BCD4
    b	.L_loc_146
.L_data_153:
    .word SaveData
.L_data_154:
    .word str_6_d_7_minutes
.L_data_155:
    .word UnkRam_03000270
.L_data_156:
    .word DuelState_unk_42C_0
.L_data_157:
    .word 0xFFFFF224
.L_loc_144:
    ldr	r1, .L_data_158
    ldr	r0, .L_data_159
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_145
    ldr	r0, .L_data_160
    ldr	r2, .L_data_161
    add	r1, r0, r2
    ldr	r3, .L_data_162
    add	r2, r0, r3
    bl	F_0809BBD4
    b	.L_loc_146
.L_data_158:
    .word UnkRam_03000270
.L_data_159:
    .word DuelState_unk_42C_0
.L_data_160:
    .word str_opponent_is_processing
.L_data_161:
    .word 0xFFFFE9DC
.L_data_162:
    .word 0xFFFFE9E4
.L_loc_145:
    ldr	r0, .L_data_163
    ldr	r4, .L_data_164
    add	r1, r0, r4
    ldr	r6, .L_data_165
    add	r2, r0, r6
    bl	F_0809BBD4
.L_loc_146:
    ldr	r1, .L_data_166
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_loc_212
.L_data_163:
    .word str_select_heads_or_tails
.L_data_164:
    .word 0x00002A22
.L_data_165:
    .word 0x00002A2A
.L_data_166:
    .word DuelSettings
.L_loc_147:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_loc_148
    b	.L_loc_212
.L_loc_148:
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
.L_loc_149:
    ldr	r1, .L_data_167
    ldr	r0, .L_data_168
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_152
    ldr	r4, .L_data_169
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_150
    b	.L_loc_212
.L_loc_150:
    add	r0, r4, #0
    bl	ClearDuelOptionResult
    ldr	r2, .L_data_170
    ldrb	r1, [r2, #2]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_151
    movs	r0, #65
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #2]
    ldr	r2, .L_data_171
    ldr	r1, .L_data_172
    add	r2, r2, r1
    movs	r0, #15
    ldrb	r3, [r2, #0]
    and	r0, r3
    b	.L_loc_153
.L_data_167:
    .word UnkRam_03000270
.L_data_168:
    .word DuelState_unk_42C_0
.L_data_169:
    .word 0x0000EC01
.L_data_170:
    .word DuelSettings
.L_data_171:
    .word DuelState
.L_data_172:
    .word 0x00000437
.L_loc_151:
    ldr	r0, .L_data_173
    ldr	r4, .L_data_174
    add	r0, r0, r4
    movs	r1, #15
    ldrb	r6, [r0, #0]
    and	r1, r6
    movs	r2, #128
    b	.L_loc_155
.L_data_173:
    .word DuelState
.L_data_174:
    .word 0x00000437
.L_loc_152:
    ldr	r0, .L_data_175
    bl	QueueDuelCommandNoArgs
    ldr	r2, .L_data_176
    ldrb	r1, [r2, #2]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_154
    movs	r0, #65
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #2]
    ldr	r2, .L_data_177
    ldr	r0, .L_data_178
    add	r2, r2, r0
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
.L_loc_153:
    movs	r1, #96
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, .L_data_179
    bl	ClearDuelOptionResult
    ldr	r0, .L_data_180
    bl	ClearDuelOptionResult
    b	.L_loc_156
    .hword 0x0000
.L_data_175:
    .word 0x0000EC01
.L_data_176:
    .word DuelSettings
.L_data_177:
    .word DuelState
.L_data_178:
    .word 0x00000437
.L_data_179:
    .word 0x0000EC06
.L_data_180:
    .word 0x0000EC07
.L_loc_154:
    ldr	r0, .L_data_181
    ldr	r2, .L_data_182
    add	r0, r0, r2
    movs	r1, #15
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #144
.L_loc_155:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_loc_156:
    ldr	r1, .L_data_183
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_loc_212
    .hword 0x0000
.L_data_181:
    .word DuelState
.L_data_182:
    .word 0x00000437
.L_data_183:
    .word DuelSettings
.L_loc_157:
    ldr	r0, .L_data_184
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #5
    bls	.L_loc_158
    b	.L_loc_212
.L_loc_158:
    lsl	r0, r3, #2
    ldr	r1, .L_data_185
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_184:
    .word DuelSettings
.L_data_185:
    .word .L_data_186
.L_data_186:
    .word .L_loc_159
    .word .L_loc_163
    .word .L_loc_165
    .word .L_loc_167
    .word .L_loc_169
    .word .L_loc_174
.L_loc_159:
    ldr	r6, .L_data_187
    add	r0, r6, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_160
    b	.L_loc_212
.L_loc_160:
    bl	Random
    ldr	r5, .L_data_188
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
    bne	.L_loc_161
    movs	r0, #4
    orr	r2, r0
    b	.L_loc_162
.L_data_187:
    .word 0x0000EC0A
.L_data_188:
    .word DuelSettings
.L_loc_161:
    movs	r0, #5
    neg	r0, r0
    and	r2, r0
.L_loc_162:
    strb	r2, [r5, #2]
    ldr	r0, .L_data_189
    ldr	r4, .L_data_190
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
    b	.L_loc_210
    .hword 0x0000
.L_data_189:
    .word 0x0000EC0B
.L_data_190:
    .word DuelSettings
.L_loc_163:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, .L_data_191
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_loc_164
    b	.L_loc_212
.L_loc_164:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
.L_data_191:
    .word SaveData
.L_loc_165:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, .L_data_192
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r4, [r6, #1]
    mul	r0, r4
    cmp	r0, #52
    bgt	.L_loc_166
    b	.L_loc_212
.L_loc_166:
    bl	ClearScreenFade
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
    .hword 0x0000   @ pad
.L_data_192:
    .word SaveData
.L_loc_167:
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
    bne	.L_loc_168
    b	.L_loc_212
.L_loc_168:
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r6, #2]
    and	r0, r1
    strb	r0, [r6, #2]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
.L_loc_169:
    ldr	r0, .L_data_193
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_170
    b	.L_loc_212
.L_loc_170:
    ldr	r0, .L_data_194
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_loc_171
    cmp	r0, #1
    beq	.L_loc_172
    b	.L_loc_173
    .hword 0x0000
.L_data_193:
    .word 0x0000EC0C
.L_data_194:
    .word DuelSettings
.L_loc_171:
    ldr	r0, .L_data_195
    add	r1, r0, #0
    add	r1, #28
    add	r2, r0, #0
    add	r2, #34
    bl	F_0809BBD4
    b	.L_loc_173
.L_data_195:
    .word str_select_to_go_first_or_second
.L_loc_172:
    ldr	r0, .L_data_196
    add	r1, r0, #0
    sub	r1, #36
    add	r2, r0, #0
    sub	r2, #30
    bl	F_0809BBD4
.L_loc_173:
    ldr	r0, .L_data_197
    movs	r1, #5
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldr	r1, .L_data_198
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_loc_212
    .hword 0x0000
.L_data_196:
    .word str_opponent_is_processing
.L_data_197:
    .word 0x020281AC
.L_data_198:
    .word DuelSettings
.L_loc_174:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_loc_175
    b	.L_loc_212
.L_loc_175:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_loc_176
    cmp	r0, #1
    beq	.L_loc_177
    b	.L_loc_179
.L_loc_176:
    ldr	r0, .L_data_199
    ldr	r2, .L_data_200
    add	r0, r0, r2
    movs	r1, #15
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #160
    b	.L_loc_178
    .hword 0x0000
.L_data_199:
    .word DuelState
.L_data_200:
    .word 0x00000437
.L_loc_177:
    ldr	r0, .L_data_201
    ldr	r4, .L_data_202
    add	r0, r0, r4
    movs	r1, #15
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #176
.L_loc_178:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_loc_179:
    movs	r0, #0
    strb	r0, [r6, #0]
    strb	r0, [r6, #1]
    b	.L_loc_212
    .hword 0x0000
.L_data_201:
    .word DuelState
.L_data_202:
    .word 0x00000437
.L_loc_180:
    ldr	r0, .L_data_203
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #5
    bls	.L_loc_181
    b	.L_loc_212
.L_loc_181:
    lsl	r0, r3, #2
    ldr	r1, .L_data_204
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_203:
    .word DuelSettings
.L_data_204:
    .word .L_data_205
.L_data_205:
    .word .L_loc_182
    .word .L_loc_185
    .word .L_loc_187
    .word .L_loc_189
    .word .L_loc_191
    .word .L_loc_196
.L_loc_182:
    ldr	r0, .L_data_206
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    movs	r4, #192
    and	r4, r1
    cmp	r4, #0
    beq	.L_loc_183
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
    b	.L_loc_211
.L_data_206:
    .word SysState
.L_loc_183:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_184
    b	.L_loc_212
.L_loc_184:
    ldr	r0, .L_data_207
    movs	r1, #1
    ldrh	r3, [r6, #2]
    and	r1, r3
    bl	QueueDuelCommandOneArg
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    strb	r4, [r6, #1]
    b	.L_loc_210
.L_data_207:
    .word 0x0000EC0A
.L_loc_185:
    ldr	r6, .L_data_208
    add	r0, r6, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_186
    b	.L_loc_212
.L_loc_186:
    add	r0, r6, #0
    bl	GetDuelOptionResult
    ldr	r4, .L_data_209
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
    b	.L_loc_212
.L_data_208:
    .word 0x0000EC0B
.L_data_209:
    .word DuelSettings
.L_loc_187:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, .L_data_210
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_loc_188
    b	.L_loc_212
.L_loc_188:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
.L_data_210:
    .word SaveData
.L_loc_189:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, .L_data_211
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r4, [r6, #1]
    mul	r0, r4
    cmp	r0, #52
    bgt	.L_loc_190
    b	.L_loc_212
.L_loc_190:
    bl	ClearScreenFade
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
    .hword 0x0000   @ pad
.L_data_211:
    .word SaveData
.L_loc_191:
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
    bne	.L_loc_192
    b	.L_loc_212
.L_loc_192:
    ldr	r0, .L_data_212
    bl	QueueDuelCommandNoArgs
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_loc_193
    cmp	r0, #1
    beq	.L_loc_194
    b	.L_loc_195
.L_data_212:
    .word 0x0000EC0C
.L_loc_193:
    ldr	r0, .L_data_213
    add	r1, r0, #0
    sub	r1, #36
    add	r2, r0, #0
    sub	r2, #30
    bl	F_0809BBD4
    b	.L_loc_195
.L_data_213:
    .word str_opponent_is_processing
.L_loc_194:
    ldr	r0, .L_data_214
    add	r1, r0, #0
    add	r1, #28
    add	r2, r0, #0
    add	r2, #34
    bl	F_0809BBD4
.L_loc_195:
    ldr	r4, .L_data_215
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    strb	r0, [r4, #2]
    ldr	r0, .L_data_216
    movs	r1, #5
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_loc_212
.L_data_214:
    .word str_select_to_go_first_or_second
.L_data_215:
    .word DuelSettings
.L_data_216:
    .word 0x020281AC
.L_loc_196:
    ldrb	r0, [r6, #1]
    sub	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_loc_197
    b	.L_loc_212
.L_loc_197:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_loc_198
    cmp	r0, #1
    beq	.L_loc_199
    b	.L_loc_201
.L_loc_198:
    ldr	r0, .L_data_217
    ldr	r2, .L_data_218
    add	r0, r0, r2
    movs	r1, #15
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #176
    b	.L_loc_200
    .hword 0x0000
.L_data_217:
    .word DuelState
.L_data_218:
    .word 0x00000437
.L_loc_199:
    ldr	r0, .L_data_219
    ldr	r4, .L_data_220
    add	r0, r0, r4
    movs	r1, #15
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #160
.L_loc_200:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_loc_201:
    movs	r0, #0
    strb	r0, [r6, #0]
    strb	r0, [r6, #1]
    b	.L_loc_212
    .hword 0x0000
.L_data_219:
    .word DuelState
.L_data_220:
    .word 0x00000437
.L_loc_202:
    ldr	r0, .L_data_221
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #5
    bls	.L_loc_203
    b	.L_loc_251
.L_loc_203:
    lsl	r0, r3, #2
    ldr	r1, .L_data_222
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_221:
    .word DuelSettings
.L_data_222:
    .word .L_data_223
.L_data_223:
    .word .L_loc_204
    .word .L_loc_213
    .word .L_loc_215
    .word .L_loc_216
    .word .L_loc_217
    .word .L_loc_218
.L_loc_204:
    ldr	r0, .L_data_224
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    movs	r0, #192
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_205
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
    b	.L_loc_211
.L_data_224:
    .word SysState
.L_loc_205:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_212
    movs	r0, #1
    ldrh	r6, [r6, #2]
    and	r0, r6
    cmp	r0, #0
    beq	.L_loc_206
    cmp	r0, #1
    beq	.L_loc_207
    b	.L_loc_209
.L_loc_206:
    ldr	r0, .L_data_225
    movs	r3, #135
    lsl	r3, r3, #3
    add	r0, r0, r3
    movs	r1, #4
    neg	r1, r1
    ldrb	r4, [r0, #0]
    and	r1, r4
    movs	r2, #1
    b	.L_loc_208
.L_data_225:
    .word DuelState
.L_loc_207:
    ldr	r0, .L_data_226
    movs	r6, #135
    lsl	r6, r6, #3
    add	r0, r0, r6
    movs	r1, #4
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
.L_loc_208:
    orr	r1, r2
    strb	r1, [r0, #0]
.L_loc_209:
    movs	r0, #1
    bl	F_0809BB44
    ldr	r2, .L_data_227
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
    ldr	r0, .L_data_228
    movs	r1, #1
    ldrh	r2, [r2, #2]
    and	r1, r2
    bl	QueueDuelCommandOneArg
.L_loc_210:
    movs	r0, #1
.L_loc_211:
    bl	PlaySfx
.L_loc_212:
    movs	r0, #0
    b	.L_loc_252
    .hword 0x0000
.L_data_226:
    .word DuelState
.L_data_227:
    .word DuelSettings
.L_data_228:
    .word 0x0000EC0D
.L_loc_213:
    ldr	r0, .L_data_229
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    beq	.L_loc_212
    ldr	r4, .L_data_230
    movs	r0, #1
    ldrb	r3, [r4, #2]
    and	r0, r3
    ldr	r1, .L_data_231
    cmp	r0, #0
    beq	.L_loc_214
    add	r1, #20
.L_loc_214:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_loc_212
    .hword 0x0000
.L_data_229:
    .word SaveData
.L_data_230:
    .word DuelSettings
.L_data_231:
    .word str_you_go_first
.L_loc_215:
    ldr	r0, .L_data_232
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    beq	.L_loc_212
    movs	r0, #0
    bl	F_0809BB44
    ldr	r1, .L_data_233
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_loc_212
.L_data_232:
    .word SaveData
.L_data_233:
    .word DuelSettings
.L_loc_216:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, .L_data_234
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    blt	.L_loc_212
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
    .hword 0x0000   @ pad
.L_data_234:
    .word SaveData
.L_loc_217:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, .L_data_235
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r4, [r6, #1]
    mul	r0, r4
    cmp	r0, #52
    ble	.L_loc_212
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
.L_data_235:
    .word SaveData
.L_loc_218:
    ldr	r0, .L_data_236
    bl	TestDuelOptionResult
    cmp	r0, #0
    beq	.L_loc_212
    ldr	r0, .L_data_237
    bl	QueueDuelCommandNoArgs
    b	.L_loc_251
    .hword 0x0000
.L_data_236:
    .word 0x0000EC0E
.L_data_237:
    .word 0x0000EC0F
.L_loc_219:
    ldr	r0, .L_data_238
    ldrb	r3, [r0, #0]
    add	r6, r0, #0
    cmp	r3, #5
    bls	.L_loc_220
    b	.L_loc_251
.L_loc_220:
    lsl	r0, r3, #2
    ldr	r1, .L_data_239
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_238:
    .word DuelSettings
.L_data_239:
    .word .L_data_240
.L_data_240:
    .word .L_loc_221
    .word .L_loc_226
    .word .L_loc_229
    .word .L_loc_231
    .word .L_loc_233
    .word .L_loc_235
.L_loc_221:
    ldr	r4, .L_data_241
    add	r0, r4, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_222
    b	.L_loc_212
.L_loc_222:
    add	r0, r4, #0
    bl	GetDuelOptionResult
    ldr	r2, .L_data_242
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
    beq	.L_loc_223
    cmp	r0, #1
    beq	.L_loc_224
    b	.L_loc_225
    .hword 0x0000
.L_data_241:
    .word 0x0000EC0D
.L_data_242:
    .word DuelSettings
.L_loc_223:
    ldr	r0, .L_data_243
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
    b	.L_loc_225
.L_data_243:
    .word DuelState
.L_loc_224:
    ldr	r1, .L_data_244
    movs	r4, #135
    lsl	r4, r4, #3
    add	r1, r1, r4
    movs	r0, #4
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    orr	r0, r3
    strb	r0, [r1, #0]
.L_loc_225:
    movs	r0, #1
    bl	F_0809BB44
    ldr	r1, .L_data_245
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_loc_210
.L_data_244:
    .word DuelState
.L_data_245:
    .word DuelSettings
.L_loc_226:
    ldr	r0, .L_data_246
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E23E4
    cmp	r0, #0
    bne	.L_loc_227
    b	.L_loc_212
.L_loc_227:
    ldr	r4, .L_data_247
    movs	r0, #1
    ldrb	r1, [r4, #2]
    and	r0, r1
    ldr	r1, .L_data_248
    cmp	r0, #0
    beq	.L_loc_228
    sub	r1, #20
.L_loc_228:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_loc_212
.L_data_246:
    .word SaveData
.L_data_247:
    .word DuelSettings
.L_data_248:
    .word str_you_go_second
.L_loc_229:
    ldr	r0, .L_data_249
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    movs	r1, #144
    bl	F_080E2378
    cmp	r0, #0
    bne	.L_loc_230
    b	.L_loc_212
.L_loc_230:
    movs	r0, #0
    bl	F_0809BB44
    ldr	r1, .L_data_250
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    b	.L_loc_212
    .hword 0x0000
.L_data_249:
    .word SaveData
.L_data_250:
    .word DuelSettings
.L_loc_231:
    ldrb	r2, [r6, #1]
    add	r2, #1
    strb	r2, [r6, #1]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, .L_data_251
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #32
    cmp	r2, r0
    bge	.L_loc_232
    b	.L_loc_212
.L_loc_232:
    movs	r0, #0
    strb	r0, [r6, #1]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
.L_data_251:
    .word SaveData
.L_loc_233:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    ldr	r0, .L_data_252
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r2, [r6, #1]
    mul	r0, r2
    cmp	r0, #52
    bgt	.L_loc_234
    b	.L_loc_212
.L_loc_234:
    ldr	r0, .L_data_253
    bl	QueueDuelCommandNoArgs
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
.L_data_252:
    .word SaveData
.L_data_253:
    .word 0x0000EC0E
.L_loc_235:
    ldr	r0, .L_data_254
    bl	TestDuelOptionResult
    cmp	r0, #0
    beq	.L_loc_236
    b	.L_loc_251
.L_loc_236:
    b	.L_loc_212
    .hword 0x0000   @ pad
.L_data_254:
    .word 0x0000EC0F
.L_loc_237:
    ldr	r6, .L_data_255
    ldrb	r2, [r6, #0]
    add	r0, r2, #0
    cmp	r0, #1
    beq	.L_loc_243
    cmp	r0, #1
    bgt	.L_loc_238
    cmp	r0, #0
    beq	.L_loc_239
    b	.L_loc_251
.L_data_255:
    .word DuelSettings
.L_loc_238:
    cmp	r0, #2
    beq	.L_loc_244
    cmp	r0, #3
    beq	.L_loc_247
    b	.L_loc_251
.L_loc_239:
    ldr	r1, .L_data_256
    ldr	r3, .L_data_257
    add	r1, r1, r3
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_240
    ldr	r0, .L_data_258
    ldr	r4, .L_data_259
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    b	.L_loc_241
    .hword 0x0000
.L_data_256:
    .word UnkRam_03000270
.L_data_257:
    .word DuelState_unk_42C_0
.L_data_258:
    .word UnkRam_02020630
.L_data_259:
    .word 0x0000034E
.L_loc_240:
    ldr	r0, .L_data_260
    ldr	r1, .L_data_261
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
.L_loc_241:
    cmp	r0, #0
    blt	.L_loc_242
    b	.L_loc_212
.L_loc_242:
    add	r0, r2, #1
    strb	r0, [r6, #0]
    b	.L_loc_212
    .hword 0x0000
.L_data_260:
    .word UnkRam_02020630
.L_data_261:
    .word 0x0000034D
.L_loc_243:
    add	r0, r2, #1
    b	.L_loc_246
.L_loc_244:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r1, .L_data_262
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #30
    add	r1, #1
    lsl	r0, r1
    cmp	r0, #63
    bgt	.L_loc_245
    b	.L_loc_212
.L_loc_245:
    ldrb	r0, [r6, #0]
    add	r0, #1
.L_loc_246:
    strb	r0, [r6, #0]
    b	.L_loc_212
.L_data_262:
    .word SaveData
.L_loc_247:
    ldr	r1, .L_data_263
    ldr	r2, .L_data_264
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    cmp	r4, #0
    bne	.L_loc_249
    ldr	r5, .L_data_265
    add	r0, r5, #0
    bl	TestDuelOptionResult
    cmp	r0, #0
    bne	.L_loc_248
    b	.L_loc_212
.L_loc_248:
    add	r0, r5, #0
    bl	ClearDuelOptionResult
    strb	r4, [r6, #0]
    strb	r4, [r6, #1]
    b	.L_loc_251
    .hword 0x0000
.L_data_263:
    .word UnkRam_03000270
.L_data_264:
    .word DuelState_unk_42C_0
.L_data_265:
    .word 0x0000EC01
.L_loc_249:
    ldr	r0, .L_data_266
    bl	QueueDuelCommandNoArgs
    movs	r0, #0
    strb	r0, [r6, #0]
    strb	r0, [r6, #1]
    b	.L_loc_251
    .hword 0x0000   @ pad
.L_data_266:
    .word 0x0000EC01
.L_loc_250:
    ldr	r0, .L_data_267
    movs	r3, #211
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    blt	.L_loc_251
    b	.L_loc_212
.L_loc_251:
    movs	r0, #1
.L_loc_252:
    add	sp, #32
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_data_267:
    .word UnkRam_02020630
