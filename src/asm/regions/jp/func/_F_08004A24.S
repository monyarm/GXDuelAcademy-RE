.file "_F_08004A24.S"
.thumb
.balign 4
F_08004A24:
    push	{r4, r5, lr}
    ldr	r0, .L_data_1
    ldr	r1, .L_data_2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #21
    bls	.L_loc_2
    b	.L_loc_33
.L_loc_2:
    lsl	r0, r0, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_1:
    .word SysState
.L_data_2:
    .word 0x0000022A
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_3
    .word .L_loc_4
    .word .L_loc_7
    .word .L_loc_8
    .word .L_loc_12
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_15
    .word .L_loc_17
    .word .L_loc_19
    .word .L_loc_22
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_33
    .word .L_loc_25
    .word .L_loc_27
.L_loc_3:
    ldr	r0, .L_data_5
    movs	r1, #8
    bl	FastClearMemory
    ldr	r2, .L_data_6
    ldr	r3, .L_data_7
    add	r1, r2, r3
    movs	r0, #127
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    movs	r0, #255
    lsl	r0, r0, #1
    add	r1, r2, r0
    ldr	r0, .L_data_8
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    ldr	r4, .L_data_9
    add	r2, r2, r4
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_data_10
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_loc_4:
    bl	F_08022B6C
    ldr	r5, .L_data_5
    movs	r4, #240
    lsl	r4, r4, #2
    add	r0, r4, #0
    ldrh	r1, [r5, #6]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_5
    bl	F_080061E8
.L_loc_5:
    bl	F_080293DC + 0x10
    bl	F_080103A8
    movs	r0, #0
    bl	F_08010270
    add	r0, r4, #0
    ldrh	r5, [r5, #6]
    and	r0, r5
    cmp	r0, #0
    beq	.L_loc_6
    ldr	r2, .L_data_11
    ldr	r3, .L_data_12
    add	r2, r2, r3
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	F_0800C090
    ldr	r2, .L_data_6
    ldr	r0, .L_data_9
    add	r2, r2, r0
    ldr	r0, .L_data_10
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #16
    b	.L_loc_11
.L_data_5:
    .word UnkRam_02020C88
.L_data_6:
    .word SysState
.L_data_7:
    .word CardStats_def_MASK
.L_data_8:
    .word 0xFFFF8000
.L_data_9:
    .word 0x0000022A
.L_data_10:
    .word 0xFFFFFC03
.L_data_11:
    .word DuelState
.L_data_12:
    .word 0x00000437
.L_loc_6:
    ldr	r2, .L_data_13
    ldr	r3, .L_data_14
    add	r2, r2, r3
    b	.L_loc_10
.L_data_13:
    .word SysState
.L_data_14:
    .word 0x0000022A
.L_loc_7:
    bl	F_0800BF38
    ldr	r2, .L_data_15
    ldr	r4, .L_data_16
    add	r2, r2, r4
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_loc_6
.L_data_15:
    .word DuelState
.L_data_16:
    .word 0x00000437
.L_loc_8:
    bl	F_0800BF64
    cmp	r0, #0
    bne	.L_loc_9
    b	.L_loc_35
.L_loc_9:
    ldr	r2, .L_data_17
    ldr	r4, .L_data_18
    add	r2, r2, r4
.L_loc_10:
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_data_19
    and	r0, r3
.L_loc_11:
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loc_35
.L_data_17:
    .word SysState
.L_data_18:
    .word 0x0000022A
.L_data_19:
    .word 0xFFFFFC03
.L_loc_12:
    bl	ResetDuelOptions
    ldr	r1, .L_data_20
    ldr	r0, .L_data_21
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_13
    ldr	r0, .L_data_22
    ldr	r1, .L_data_23
    add	r0, r0, r1
    ldr	r1, .L_data_24
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #40
    b	.L_loc_14
.L_data_20:
    .word UnkRam_03000270
.L_data_21:
    .word DuelState_unk_42C_0
.L_data_22:
    .word SysState
.L_data_23:
    .word 0x0000022A
.L_data_24:
    .word 0xFFFFFC03
.L_loc_13:
    ldr	r0, .L_data_25
    ldr	r3, .L_data_26
    add	r0, r0, r3
    ldr	r1, .L_data_27
    ldrh	r4, [r0, #0]
    and	r1, r4
    movs	r2, #80
.L_loc_14:
    orr	r1, r2
    strh	r1, [r0, #0]
    bl	F_0800C090
    b	.L_loc_33
.L_data_25:
    .word SysState
.L_data_26:
    .word 0x0000022A
.L_data_27:
    .word 0xFFFFFC03
.L_loc_15:
    bl	F_0800C090
    ldr	r0, .L_data_28
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    blt	.L_loc_16
    b	.L_loc_33
.L_loc_16:
    ldr	r0, .L_data_29
    bl	QueueDuelCommandNoArgs
    movs	r0, #0
    bl	SendPlayerMonsterZones
    b	.L_loc_20
.L_data_28:
    .word UnkRam_02020630
.L_data_29:
    .word 0x0000F001
.L_loc_17:
    bl	F_0800C090
    ldr	r0, .L_data_30
    ldr	r4, .L_data_31
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_loc_18
    b	.L_loc_33
.L_loc_18:
    ldr	r0, .L_data_32
    bl	QueueDuelCommandNoArgs
    ldr	r2, .L_data_33
    ldr	r0, .L_data_34
    add	r2, r2, r0
    b	.L_loc_21
    .hword 0x0000
.L_data_30:
    .word UnkRam_02020630
.L_data_31:
    .word 0x0000034D
.L_data_32:
    .word 0x0000F011
.L_data_33:
    .word SysState
.L_data_34:
    .word 0x0000022A
.L_loc_19:
    bl	F_0800C090
    ldr	r0, .L_data_35
    ldr	r1, .L_data_36
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    blt	.L_loc_20
    b	.L_loc_33
.L_loc_20:
    ldr	r2, .L_data_37
    ldr	r3, .L_data_38
    add	r2, r2, r3
.L_loc_21:
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_data_39
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loc_33
    .hword 0x0000
.L_data_35:
    .word UnkRam_02020630
.L_data_36:
    .word 0x0000034E
.L_data_37:
    .word SysState
.L_data_38:
    .word 0x0000022A
.L_data_39:
    .word 0xFFFFFC03
.L_loc_22:
    bl	F_0800C090
    cmp	r0, #0
    bne	.L_loc_23
    b	.L_loc_33
.L_loc_23:
    movs	r0, #1
    bl	F_08010270
    ldr	r1, .L_data_40
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r4, [r1, #6]
    and	r0, r4
    cmp	r0, #0
    bne	.L_loc_24
    ldr	r3, .L_data_41
    ldr	r0, .L_data_42
    add	r2, r3, r0
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #80
    b	.L_loc_32
    .hword 0x0000
.L_data_40:
    .word UnkRam_02020C88
.L_data_41:
    .word DuelState
.L_data_42:
    .word 0x00000437
.L_loc_24:
    ldrb	r1, [r1, #6]
    lsl	r0, r1, #26
    lsr	r1, r0, #30
    cmp	r1, #0
    blt	.L_loc_31
    cmp	r1, #1
    ble	.L_loc_29
    b	.L_loc_30
.L_loc_25:
    bl	F_0800C090
    ldr	r0, .L_data_43
    ldr	r1, .L_data_44
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_loc_26
    ldr	r2, .L_data_45
    ldr	r3, .L_data_46
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, .L_data_47
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_loc_26:
    ldr	r0, .L_data_45
    movs	r4, #253
    lsl	r4, r4, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    movs	r1, #30
    bl	__umodsi3
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_33
    ldr	r0, .L_data_48
    bl	QueueDuelCommandNoArgs
    b	.L_loc_33
.L_data_43:
    .word UnkRam_02020630
.L_data_44:
    .word 0x0000034D
.L_data_45:
    .word SysState
.L_data_46:
    .word 0x0000022A
.L_data_47:
    .word 0xFFFFFC03
.L_data_48:
    .word 0x0000F001
.L_loc_27:
    bl	F_0800C090
    cmp	r0, #0
    beq	.L_loc_33
    movs	r0, #1
    bl	F_08010270
    ldr	r1, .L_data_49
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r2, [r1, #6]
    and	r0, r2
    cmp	r0, #0
    bne	.L_loc_28
    ldr	r3, .L_data_50
    ldr	r4, .L_data_51
    add	r2, r3, r4
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #80
    b	.L_loc_32
.L_data_49:
    .word UnkRam_02020C88
.L_data_50:
    .word DuelState
.L_data_51:
    .word 0x00000437
.L_loc_28:
    ldrb	r1, [r1, #6]
    lsl	r0, r1, #26
    lsr	r1, r0, #30
    cmp	r1, #0
    blt	.L_loc_31
    cmp	r1, #1
    bgt	.L_loc_30
.L_loc_29:
    add	r0, r1, #0
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    bl	F_08025664
    b	.L_loc_31
.L_loc_30:
    cmp	r1, #3
    bgt	.L_loc_31
    movs	r0, #225
    lsl	r0, r0, #3
    bl	F_08025664
.L_loc_31:
    ldr	r3, .L_data_52
    ldr	r0, .L_data_53
    ldrh	r0, [r0, #6]
    lsl	r1, r0, #22
    ldr	r4, .L_data_54
    add	r2, r3, r4
    lsr	r1, r1, #28
    lsl	r1, r1, #4
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
.L_loc_32:
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r2, #16
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, .L_data_54
    add	r4, r3, r0
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    and	r2, r3
    orr	r2, r0
    strb	r2, [r4, #0]
    movs	r0, #1
    b	.L_loc_36
.L_data_52:
    .word DuelState
.L_data_53:
    .word UnkRam_02020C88
.L_data_54:
    .word 0x00000437
.L_loc_33:
    ldr	r4, .L_data_55
    movs	r1, #224
    lsl	r1, r1, #1
    add	r0, r4, r1
    ldr	r1, [r0, #0]
    ldr	r2, .L_data_56
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_34
    ldr	r0, .L_data_57
    bl	TestDuelOptionResult
    cmp	r0, #0
    beq	.L_loc_35
.L_loc_34:
    movs	r3, #138
    lsl	r3, r3, #2
    add	r2, r4, r3
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_58
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #4
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #1
    b	.L_loc_36
    .hword 0x0000
.L_data_55:
    .word SysState
.L_data_56:
    .word 0x000004A4
.L_data_57:
    .word 0x0000EC10
.L_data_58:
    .word 0xFFFC03FF
.L_loc_35:
    movs	r0, #0
.L_loc_36:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
