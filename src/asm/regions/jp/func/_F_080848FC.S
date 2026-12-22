.file "_F_080848FC.S"
.thumb
.balign 4
F_080848FC:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, .L_data_1
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_2
    bl	F_080E6E10
    movs	r0, #1
    b	.L_loc_39
.L_data_1:
    .word SysState
.L_loc_2:
    ldr	r4, .L_data_2
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    cmp	r0, #2
    bls	.L_loc_3
    bl	F_080846FC
.L_loc_3:
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #20
    lsr	r0, r0, #24
    cmp	r0, #15
    bls	.L_loc_4
    b	.L_loc_38
.L_loc_4:
    lsl	r0, r0, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_2:
    .word UnkRam_0202B4D0
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_5
    .word .L_loc_7
    .word .L_loc_9
    .word .L_loc_11
    .word .L_loc_13
    .word .L_loc_14
    .word .L_loc_16
    .word .L_loc_17
    .word .L_loc_19
    .word .L_loc_20
    .word .L_loc_22
    .word .L_loc_23
    .word .L_loc_25
    .word .L_loc_29
    .word .L_loc_34
    .word .L_loc_36
.L_loc_5:
    ldr	r4, .L_data_5
    ldr	r6, .L_data_6
    ldr	r3, [r6, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r7, .L_data_7
    add	r5, r7, #0
    and	r5, r3
    orr	r5, r0
    str	r5, [r6, #0]
    lsr	r2, r2, #24
    lsl	r2, r2, #2
    sub	r2, #64
    strh	r2, [r4, #0]
    lsl	r0, r5, #12
    lsr	r0, r0, #24
    cmp	r0, #16
    bhi	.L_loc_6
    b	.L_loc_37
.L_loc_6:
    ldr	r1, .L_data_8
    movs	r0, #194
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #16
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    and	r5, r7
    str	r5, [r6, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_data_9
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_loc_37
    .hword 0x0000
.L_data_5:
    .word REG_BG0VOFS
.L_data_6:
    .word UnkRam_0202B4D0
.L_data_7:
    .word 0xFFF00FFF
.L_data_8:
    .word REG_BLDCNT
.L_data_9:
    .word 0xFFFFF00F
.L_loc_7:
    ldr	r0, .L_data_10
    ldr	r5, .L_data_11
    ldr	r4, [r5, #0]
    lsl	r1, r4, #12
    lsr	r3, r1, #24
    add	r3, #1
    movs	r2, #255
    and	r3, r2
    lsl	r3, r3, #12
    ldr	r6, .L_data_12
    add	r2, r6, #0
    and	r2, r4
    orr	r2, r3
    str	r2, [r5, #0]
    lsr	r1, r1, #24
    lsl	r1, r1, #5
    ldr	r2, .L_data_13
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r3, .L_data_14
    ldr	r4, [r5, #0]
    lsl	r1, r4, #12
    lsr	r2, r1, #24
    movs	r0, #16
    sub	r0, r0, r2
    strh	r0, [r3, #0]
    add	r1, r2, #0
    cmp	r1, #15
    bhi	.L_loc_8
    b	.L_loc_37
.L_loc_8:
    and	r4, r6
    str	r4, [r5, #0]
    b	.L_loc_28
    .hword 0x0000
.L_data_10:
    .word 0x05000020
.L_data_11:
    .word UnkRam_0202B4D0
.L_data_12:
    .word 0xFFF00FFF
.L_data_13:
    .word 0x09203C44
.L_data_14:
    .word REG_BLDY
.L_loc_9:
    ldr	r0, .L_data_15
    ldr	r5, .L_data_16
    ldr	r4, [r5, #0]
    lsl	r3, r4, #12
    lsr	r2, r3, #24
    add	r2, #1
    movs	r1, #255
    and	r2, r1
    lsl	r2, r2, #12
    ldr	r6, .L_data_17
    add	r1, r6, #0
    and	r1, r4
    orr	r1, r2
    str	r1, [r5, #0]
    lsr	r3, r3, #24
    movs	r1, #15
    sub	r1, r1, r3
    lsl	r1, r1, #5
    ldr	r2, .L_data_18
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r1, [r5, #0]
    lsl	r0, r1, #12
    lsr	r0, r0, #24
    cmp	r0, #15
    bhi	.L_loc_10
    b	.L_loc_37
.L_loc_10:
    and	r1, r6
    b	.L_loc_27
    .hword 0x0000
.L_data_15:
    .word 0x05000020
.L_data_16:
    .word UnkRam_0202B4D0
.L_data_17:
    .word 0xFFF00FFF
.L_data_18:
    .word 0x09203C44
.L_loc_11:
    ldr	r4, .L_data_19
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loc_12
    b	.L_loc_37
.L_loc_12:
    add	r2, r4, #0
    sub	r2, #8
    b	.L_loc_33
    .hword 0x0000   @ pad
.L_data_19:
    .word UnkRam_0202B4D8
.L_loc_13:
    ldr	r4, .L_data_20
    b	.L_loc_35
.L_data_20:
    .word UnkRam_0202B4D0
.L_loc_14:
    ldr	r4, .L_data_21
    ldr	r1, .L_data_22
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loc_15
    b	.L_loc_37
.L_loc_15:
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	r2, r4, #0
    b	.L_loc_32
    .hword 0x0000
.L_data_21:
    .word UnkRam_0202B500
.L_data_22:
    .word 0x003301F7
.L_loc_16:
    ldr	r4, .L_data_23
    ldr	r1, .L_data_24
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    sub	r4, #48
    b	.L_loc_35
.L_data_23:
    .word UnkRam_0202B500
.L_data_24:
    .word 0x003301F7
.L_loc_17:
    ldr	r5, .L_data_25
    ldr	r1, .L_data_26
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_data_27
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loc_18
    b	.L_loc_37
.L_loc_18:
    add	r0, r4, #0
    movs	r1, #2
    b	.L_loc_31
.L_data_25:
    .word UnkRam_0202B500
.L_data_26:
    .word 0x003301F7
.L_data_27:
    .word 0x001B0026
.L_loc_19:
    ldr	r4, .L_data_28
    ldr	r1, .L_data_29
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r5, r4, #0
    add	r5, #20
    ldr	r1, .L_data_30
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    sub	r4, #48
    b	.L_loc_35
    .hword 0x0000
.L_data_28:
    .word UnkRam_0202B500
.L_data_29:
    .word 0x003301F7
.L_data_30:
    .word 0x001B0026
.L_loc_20:
    ldr	r5, .L_data_31
    ldr	r1, .L_data_32
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_data_33
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_34
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loc_21
    b	.L_loc_37
.L_loc_21:
    add	r0, r4, #0
    movs	r1, #3
    b	.L_loc_31
.L_data_31:
    .word UnkRam_0202B500
.L_data_32:
    .word 0x003301F7
.L_data_33:
    .word 0x001B0026
.L_data_34:
    .word 0x00100058
.L_loc_22:
    ldr	r4, .L_data_35
    ldr	r1, .L_data_36
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r5, r4, #0
    add	r5, #20
    ldr	r1, .L_data_37
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r5, #20
    ldr	r1, .L_data_38
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    sub	r4, #48
    b	.L_loc_35
    .hword 0x0000
.L_data_35:
    .word UnkRam_0202B500
.L_data_36:
    .word 0x003301F7
.L_data_37:
    .word 0x001B0026
.L_data_38:
    .word 0x00100058
.L_loc_23:
    ldr	r5, .L_data_39
    ldr	r1, .L_data_40
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_data_41
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_42
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_43
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loc_24
    b	.L_loc_37
.L_loc_24:
    add	r0, r4, #0
    movs	r1, #4
    b	.L_loc_31
.L_data_39:
    .word UnkRam_0202B500
.L_data_40:
    .word 0x003301F7
.L_data_41:
    .word 0x001B0026
.L_data_42:
    .word 0x00100058
.L_data_43:
    .word 0x001B008A
.L_loc_25:
    ldr	r5, .L_data_44
    ldr	r1, .L_data_45
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_data_46
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_47
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_48
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    sub	r5, #48
    ldr	r3, [r5, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r4, .L_data_49
    add	r1, r4, #0
    and	r1, r3
    orr	r1, r0
    str	r1, [r5, #0]
    lsr	r2, r2, #24
    cmp	r2, #64
    bhi	.L_loc_26
    b	.L_loc_37
.L_loc_26:
    and	r1, r4
.L_loc_27:
    str	r1, [r5, #0]
.L_loc_28:
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_data_50
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_loc_37
.L_data_44:
    .word UnkRam_0202B500
.L_data_45:
    .word 0x003301F7
.L_data_46:
    .word 0x001B0026
.L_data_47:
    .word 0x00100058
.L_data_48:
    .word 0x001B008A
.L_data_49:
    .word 0xFFF00FFF
.L_data_50:
    .word 0xFFFFF00F
.L_loc_29:
    ldr	r5, .L_data_51
    ldr	r1, .L_data_52
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_data_53
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_54
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_55
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_56
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loc_30
    b	.L_loc_37
.L_loc_30:
    add	r0, r4, #0
    movs	r1, #5
.L_loc_31:
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	r2, r5, #0
.L_loc_32:
    sub	r2, #48
.L_loc_33:
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_57
    and	r0, r1
    str	r0, [r2, #0]
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_data_58
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loc_37
.L_data_51:
    .word UnkRam_0202B500
.L_data_52:
    .word 0x003301F7
.L_data_53:
    .word 0x001B0026
.L_data_54:
    .word 0x00100058
.L_data_55:
    .word 0x001B008A
.L_data_56:
    .word 0x003300B9
.L_data_57:
    .word 0xFFF00FFF
.L_data_58:
    .word 0xFFFFF00F
.L_loc_34:
    ldr	r5, .L_data_59
    ldr	r1, .L_data_60
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_data_61
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_62
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_63
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_64
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    sub	r4, #128
.L_loc_35:
    ldr	r3, [r4, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r5, .L_data_65
    add	r1, r5, #0
    and	r1, r3
    orr	r1, r0
    str	r1, [r4, #0]
    lsr	r2, r2, #24
    cmp	r2, #64
    bls	.L_loc_37
    and	r1, r5
    str	r1, [r4, #0]
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_data_66
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    b	.L_loc_37
    .hword 0x0000
.L_data_59:
    .word UnkRam_0202B500
.L_data_60:
    .word 0x003301F7
.L_data_61:
    .word 0x001B0026
.L_data_62:
    .word 0x00100058
.L_data_63:
    .word 0x001B008A
.L_data_64:
    .word 0x003300B9
.L_data_65:
    .word 0xFFF00FFF
.L_data_66:
    .word 0xFFFFF00F
.L_loc_36:
    ldr	r5, .L_data_67
    ldr	r1, .L_data_68
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_data_69
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_70
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_71
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_data_72
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    movs	r0, #1
    bl	F_080E26A4
    cmp	r0, #0
    beq	.L_loc_37
    add	r2, r5, #0
    sub	r2, #48
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_73
    and	r0, r1
    str	r0, [r2, #0]
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_data_74
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
.L_loc_37:
    movs	r0, #0
    b	.L_loc_39
    .hword 0x0000
.L_data_67:
    .word UnkRam_0202B500
.L_data_68:
    .word 0x003301F7
.L_data_69:
    .word 0x001B0026
.L_data_70:
    .word 0x00100058
.L_data_71:
    .word 0x001B008A
.L_data_72:
    .word 0x003300B9
.L_data_73:
    .word 0xFFF00FFF
.L_data_74:
    .word 0xFFFFF00F
.L_loc_38:
    bl	F_080E6E10
    movs	r0, #1
    bl	F_080E271C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_loc_39:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
