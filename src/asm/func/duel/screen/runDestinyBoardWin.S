.file "runDestinyBoardWin.S"
.thumb
RunDestinyBoardWin:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, .L_pool
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	FadeOutMusic
    movs	r0, #1
    b	.L_return
.L_pool:
    .word SysState
.L_skip:
    ldr	r4, .L_pool_2
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    cmp	r0, #2
    bls	.L_skip_2
    bl	CycleDestinyBoardColors
.L_skip_2:
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #20
    lsr	r0, r0, #24
    cmp	r0, #15
    bls	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, .L_pool_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_2:
    .word SpecialWinScreen
.L_pool_3:
    .word .L_jumptable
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
    .word .L_case_10
.L_pool_4:
.ifdef REGION_JP
    .word .L_jp
    .word .L_jp_2
    .word .L_jp_3
    .word .L_jp_4
    .word .L_jp_5
    .word .L_jp_6
.else
    .word .L_case_318
    ldr	r4, .L_pool_27
    lsr	r0, r1, #32
    ldr	r4, .L_pool_51
    lsr	r0, r1, #32
    ldr	r5, .L_pool_34
    lsr	r0, r1, #32
    ldr	r6, .L_pool_18
    lsr	r0, r1, #32
    ldr	r7, .L_pool_5
    lsr	r0, r1, #32
.endif
.L_case:
    ldr	r4, .L_pool_7
    ldr	r6, .L_pool_8
    ldr	r3, [r6, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r7, .L_pool_9
    add	r5, r7, #0
    and	r5, r3
    orr	r5, r0
    str	r5, [r6, #0]
    lsr	r2, r2, #24
    lsl	r2, r2, #2
.L_pool_5:
.ifdef REGION_JP
    sub	r2, #64
    strh	r2, [r4, #0]
.else
    .word 0x80223A40
.endif
    lsl	r0, r5, #12
    lsr	r0, r0, #24
    cmp	r0, #16
    bhi	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    ldr	r1, .L_pool_10
    movs	r0, #194
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #16
    strh	r0, [r1, #0]
    movs	r2, #128
.L_pool_6:
.ifdef REGION_JP
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
.else
    .word 0x881004D2
.endif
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
    ldr	r0, .L_pool_11
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_7:
    .word 0x04000012
.L_pool_8:
    .word SpecialWinScreen
.L_pool_9:
    .word 0xFFF00FFF
.L_pool_10:
    .word 0x04000050
.L_pool_11:
    .word 0xFFFFF00F
.L_case_2:
    ldr	r0, .L_pool_13
    ldr	r5, .L_pool_14
    ldr	r4, [r5, #0]
    lsl	r1, r4, #12
    lsr	r3, r1, #24
    add	r3, #1
    movs	r2, #255
    and	r3, r2
    lsl	r3, r3, #12
    ldr	r6, .L_pool_15
    add	r2, r6, #0
    and	r2, r4
    orr	r2, r3
    str	r2, [r5, #0]
    lsr	r1, r1, #24
    lsl	r1, r1, #5
    ldr	r2, .L_pool_16
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r3, .L_pool_17
    ldr	r4, [r5, #0]
    lsl	r1, r4, #12
    lsr	r2, r1, #24
    movs	r0, #16
    sub	r0, r0, r2
    strh	r0, [r3, #0]
    add	r1, r2, #0
    cmp	r1, #15
    bhi	.L_skip_7
    b	.L_skip_6
.L_skip_7:
    and	r4, r6
    str	r4, [r5, #0]
.L_pool_12:
.ifdef REGION_JP
    b	.L_skip_8
    .hword 0x0000
.else
    .word 0x0000E182
.endif
.L_pool_13:
    .word 0x05000020
.L_pool_14:
    .word SpecialWinScreen
.L_pool_15:
    .word 0xFFF00FFF
.L_pool_16:
    .word destiny_board_palette_steps + 0x100
.L_pool_17:
    .word 0x04000054
.L_case_3:
    ldr	r0, .L_pool_19
    ldr	r5, .L_pool_20
    ldr	r4, [r5, #0]
    lsl	r3, r4, #12
    lsr	r2, r3, #24
    add	r2, #1
    movs	r1, #255
    and	r2, r1
    lsl	r2, r2, #12
    ldr	r6, .L_pool_21
    add	r1, r6, #0
    and	r1, r4
    orr	r1, r2
    str	r1, [r5, #0]
    lsr	r3, r3, #24
    movs	r1, #15
    sub	r1, r1, r3
    lsl	r1, r1, #5
    ldr	r2, .L_pool_22
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r1, [r5, #0]
    lsl	r0, r1, #12
    lsr	r0, r0, #24
.L_pool_18:
.ifdef REGION_JP
    cmp	r0, #15
    bhi	.L_skip_9
.else
    .word 0xD800280F
.endif
    b	.L_skip_6
.L_skip_9:
    and	r1, r6
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_19:
    .word 0x05000020
.L_pool_20:
    .word SpecialWinScreen
.L_pool_21:
    .word 0xFFF00FFF
.L_pool_22:
    .word destiny_board_palette_steps + 0x100
.L_case_4:
    ldr	r4, .L_pool_23
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_6
.L_skip_11:
    add	r2, r4, #0
    sub	r2, #8
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_23:
    .word UnkRam_0202B4D8
.L_case_5:
    ldr	r4, .L_pool_24
    b	.L_skip_13
.L_pool_24:
    .word SpecialWinScreen
.L_case_6:
    ldr	r4, .L_pool_26
.ifdef REGION_JP
    ldr	r1, .L_jp_7
    add	r0, r4, #0
    movs	r2, #0
.else
    .hword 0x490B   @ ldr	r1, [pc, #44]	@ (0x8084b14)
.L_pool_25:
    .word 0x22001C20
.endif
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_skip_6
.L_skip_14:
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	r2, r4, #0
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_26:
    .word UnkRam_0202B500
.L_jp_7:
.ifdef REGION_JP
    .word 0x003301F7
.else
    lsl	r7, r6, #7
    lsl	r3, r6, #0
.endif
.L_case_7:
    ldr	r4, .L_pool_28
.ifdef REGION_JP
    ldr	r1, .L_jp_8
    add	r0, r4, #0
    movs	r2, #0
.else
    .hword 0x4906   @ ldr	r1, [pc, #24]	@ (0x8084b34)
.L_pool_27:
    .word 0x22001C20
.endif
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    sub	r4, #48
    b	.L_skip_13
.L_pool_28:
    .word UnkRam_0202B500
.L_jp_8:
.ifdef REGION_JP
    .word 0x003301F7
.else
    lsl	r7, r6, #7
    lsl	r3, r6, #0
.endif
.L_case_8:
    ldr	r5, .L_pool_30
    ldr	r1, .L_pool_31
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_pool_32
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
.ifdef REGION_JP
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
.else
    .hword 0xF05F
.L_pool_29:
    .word 0x0400FE11
.endif
    cmp	r0, #0
    beq	.L_skip_16
    b	.L_skip_6
.L_skip_16:
    add	r0, r4, #0
    movs	r1, #2
    b	.L_skip_17
.L_pool_30:
    .word UnkRam_0202B500
.L_pool_31:
    .word 0x003301F7
.L_pool_32:
    .word 0x001B0026
.L_case_9:
    ldr	r4, .L_pool_35
.ifdef REGION_JP
    ldr	r1, .L_jp_9
    add	r0, r4, #0
    movs	r2, #0
.else
    .hword 0x490C   @ ldr	r1, [pc, #48]	@ (0x8084bb0)
.L_pool_33:
    .word 0x22001C20
.endif
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r5, r4, #0
    add	r5, #20
    ldr	r1, .L_pool_36
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r5, #0
.ifdef REGION_JP
    bl	ObjAnimeUpdate
    sub	r4, #48
.else
    .hword 0xF05F
.L_pool_34:
    .word 0x3C30FDEF
.endif
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_35:
    .word UnkRam_0202B500
.L_jp_9:
.ifdef REGION_JP
    .word 0x003301F7
.else
    lsl	r7, r6, #7
    lsl	r3, r6, #0
.endif
.L_pool_36:
    .word 0x001B0026
.L_case_10:
    ldr	r5, .L_pool_37
    ldr	r1, .L_pool_38
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_pool_39
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_40
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_18
    b	.L_skip_6
.L_skip_18:
    add	r0, r4, #0
    movs	r1, #3
    b	.L_skip_17
.L_pool_37:
    .word UnkRam_0202B500
.L_pool_38:
    .word 0x003301F7
.L_pool_39:
    .word 0x001B0026
.L_pool_40:
    .word 0x00100058
.L_jp:
.L_case_318:
    ldr	r4, .L_pool_43
    ldr	r1, .L_pool_44
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r5, r4, #0
    add	r5, #20
.L_pool_41:
.ifdef REGION_JP
    ldr	r1, .L_jp_10
    add	r0, r5, #0
.else
    .word 0x1C28490C
.endif
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r5, #20
    ldr	r1, .L_pool_45
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    sub	r4, #48
.L_pool_42:
.ifdef REGION_JP
    b	.L_skip_13
    .hword 0x0000
.else
    .word 0x0000E12A
.endif
.L_pool_43:
    .word UnkRam_0202B500
.L_pool_44:
    .word 0x003301F7
.L_jp_10:
.ifdef REGION_JP
    .word 0x001B0026
.else
    lsl	r6, r4, #0
    lsl	r3, r3, #0
.endif
.L_pool_45:
    .word 0x00100058
.L_jp_2:
    ldr	r5, .L_pool_46
    ldr	r1, .L_pool_47
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_pool_48
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_49
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_50
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_19
    b	.L_skip_6
.L_skip_19:
    add	r0, r4, #0
    movs	r1, #4
    b	.L_skip_17
.L_pool_46:
    .word UnkRam_0202B500
.L_pool_47:
    .word 0x003301F7
.L_pool_48:
    .word 0x001B0026
.L_pool_49:
    .word 0x00100058
.L_pool_50:
    .word 0x001B008A
.L_jp_3:
    ldr	r5, .L_pool_53
    ldr	r1, .L_pool_54
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
.L_pool_51:
.ifdef REGION_JP
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_jp_11
    add	r0, r4, #0
.else
    .word 0x34141C2C
.L_pool_52:
    .word 0x1C20491F
.endif
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_55
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_56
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
    ldr	r4, .L_pool_57
    add	r1, r4, #0
    and	r1, r3
    orr	r1, r0
    str	r1, [r5, #0]
    lsr	r2, r2, #24
    cmp	r2, #64
    bhi	.L_skip_20
    b	.L_skip_6
.L_skip_20:
    and	r1, r4
.L_skip_10:
    str	r1, [r5, #0]
.L_skip_8:
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_pool_58
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_skip_6
.L_pool_53:
    .word UnkRam_0202B500
.L_pool_54:
    .word 0x003301F7
.L_jp_11:
.ifdef REGION_JP
    .word 0x001B0026
.else
    lsl	r6, r4, #0
    lsl	r3, r3, #0
.endif
.L_pool_55:
    .word 0x00100058
.L_pool_56:
    .word 0x001B008A
.L_pool_57:
    .word 0xFFF00FFF
.L_pool_58:
    .word 0xFFFFF00F
.L_jp_4:
.ifdef REGION_JP
    ldr	r5, .L_jp_12
.else
    .hword 0x4D26
.endif
    ldr	r1, .L_pool_59
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_pool_60
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_61
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_62
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_63
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_21
    b	.L_skip_6
.L_skip_21:
    add	r0, r4, #0
    movs	r1, #5
.L_skip_17:
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	r2, r5, #0
.L_skip_15:
    sub	r2, #48
.L_skip_12:
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_64
    and	r0, r1
    str	r0, [r2, #0]
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_pool_65
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_6
.L_jp_12:
.ifdef REGION_JP
    .word UnkRam_0202B500
.else
    push	{lr}
    lsl	r2, r0, #8
.endif
.L_pool_59:
    .word 0x003301F7
.L_pool_60:
    .word 0x001B0026
.L_pool_61:
    .word 0x00100058
.L_pool_62:
    .word 0x001B008A
.L_pool_63:
    .word 0x003300B9
.L_pool_64:
    .word 0xFFF00FFF
.L_pool_65:
    .word 0xFFFFF00F
.L_jp_5:
.ifdef REGION_JP
    ldr	r5, .L_jp_13
.else
    .hword 0x4D28
.endif
    ldr	r1, .L_pool_66
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_pool_67
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_68
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_69
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_70
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    sub	r4, #128
.L_skip_13:
    ldr	r3, [r4, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r5, .L_pool_71
    add	r1, r5, #0
    and	r1, r3
    orr	r1, r0
    str	r1, [r4, #0]
    lsr	r2, r2, #24
    cmp	r2, #64
    bls	.L_skip_6
    and	r1, r5
    str	r1, [r4, #0]
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_pool_72
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    b	.L_skip_6
    .hword 0x0000
.L_jp_13:
.ifdef REGION_JP
    .word UnkRam_0202B500
.else
    push	{lr}
    lsl	r2, r0, #8
.endif
.L_pool_66:
    .word 0x003301F7
.L_pool_67:
    .word 0x001B0026
.L_pool_68:
    .word 0x00100058
.L_pool_69:
    .word 0x001B008A
.L_pool_70:
    .word 0x003300B9
.L_pool_71:
    .word 0xFFF00FFF
.L_pool_72:
    .word 0xFFFFF00F
.L_jp_6:
.ifdef REGION_JP
    ldr	r5, .L_jp_14
.else
    .hword 0x4D27
.endif
    ldr	r1, .L_pool_73
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    add	r4, r5, #0
    add	r4, #20
    ldr	r1, .L_pool_74
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_75
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_76
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    add	r4, #20
    ldr	r1, .L_pool_77
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    movs	r0, #1
    bl	FadeOutToWhite
    cmp	r0, #0
    beq	.L_skip_6
    add	r2, r5, #0
    sub	r2, #48
    ldr	r0, [r2, #0]
    ldr	r1, .L_pool_78
    and	r0, r1
    str	r0, [r2, #0]
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_pool_79
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
.L_skip_6:
    movs	r0, #0
    b	.L_return
    .hword 0x0000
.L_jp_14:
.ifdef REGION_JP
    .word UnkRam_0202B500
.else
    push	{lr}
    lsl	r2, r0, #8
.endif
.L_pool_73:
    .word 0x003301F7
.L_pool_74:
    .word 0x001B0026
.L_pool_75:
    .word 0x00100058
.L_pool_76:
    .word 0x001B008A
.L_pool_77:
    .word 0x003300B9
.L_pool_78:
    .word 0xFFF00FFF
.L_pool_79:
    .word 0xFFFFF00F
.L_skip_4:
.ifdef REGION_JP
    bl	FadeOutMusic
    movs	r0, #1
.else
    .hword 0xF061
    .hword 0xFF22, 0x2001   @ vhadd.u32	d2, d2, d1
.endif
    bl	FadeInFromWhite
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
