.file "drawQuestion.S"
.thumb
.balign 4
DrawQuestion:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    movs	r7, #1
    bl	F_08094FB0
    ldr	r4, .L_data_1
    ldrb	r0, [r4, #1]
    cmp	r0, #0
    beq	.L_loc_2
    add	r2, r4, #1
    movs	r0, #1
    movs	r1, #1
    bl	F_08095004
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_loc_2:
    ldr	r1, .L_data_2
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #7
    bls	.L_loc_3
    b	.L_loc_20
.L_loc_3:
    lsl	r0, r0, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_1:
    .word PromptState
.L_data_2:
    .word PromptState_unk_801
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_4
    .word .L_loc_5
    .word .L_loc_6
    .word .L_loc_7
    .word .L_loc_9
    .word .L_loc_12
    .word .L_loc_16
    .word .L_loc_20
.L_loc_4:
    ldr	r0, .L_data_5
    sub	r1, r7, #3
    ldr	r2, .L_data_6
    add	r0, r0, r2
    strh	r1, [r0, #0]
    b	.L_loc_20
.L_data_5:
    .word PromptState
.L_data_6:
    .word PromptState_unk_808
.L_loc_5:
    ldr	r4, .L_data_7
    add	r1, r7, #0
    add	r1, #11
    ldr	r3, .L_data_8
    add	r0, r4, r3
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r0, .L_data_9
    add	r2, r4, r0
    movs	r0, #20
    bl	F_08095004
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, .L_data_10
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, .L_data_11
    b	.L_loc_8
.L_data_7:
    .word PromptState
.L_data_8:
    .word PromptState_unk_808
.L_data_9:
    .word 0x00000201
.L_data_10:
    .word PromptState_unk_80A
.L_data_11:
    .word 0x00000401
.L_loc_6:
    ldr	r4, .L_data_12
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, .L_data_13
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, .L_data_14
    add	r2, r4, r3
    movs	r0, #20
    bl	F_08095004
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r7, #8
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, .L_data_15
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, .L_data_16
    b	.L_loc_8
    .hword 0x0000
.L_data_12:
    .word PromptState
.L_data_13:
    .word PromptState_unk_808
.L_data_14:
    .word 0x00000201
.L_data_15:
    .word PromptState_unk_80A
.L_data_16:
    .word 0x00000401
.L_loc_7:
    ldr	r4, .L_data_17
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, .L_data_18
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, .L_data_19
    add	r2, r4, r3
    movs	r0, #20
    bl	F_08095004
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, .L_data_20
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, .L_data_21
    add	r2, r4, r3
    movs	r0, #20
    bl	F_08095004
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r1, r7, #0
    add	r1, #11
    ldr	r2, .L_data_22
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r1, r7, #1
    ldr	r3, .L_data_23
.L_loc_8:
    add	r4, r4, r3
    movs	r0, #20
    add	r2, r4, #0
    bl	F_08095004
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    b	.L_loc_20
.L_data_17:
    .word PromptState
.L_data_18:
    .word PromptState_unk_808
.L_data_19:
    .word 0x00000201
.L_data_20:
    .word PromptState_unk_80A
.L_data_21:
    .word 0x00000401
.L_data_22:
    .word PromptState_unk_80C
.L_data_23:
    .word 0x00000601
.L_loc_9:
    ldr	r4, .L_data_24
    add	r1, r7, #0
    add	r1, #14
    ldr	r2, .L_data_25
    add	r0, r4, r2
    strh	r1, [r0, #0]
    add	r7, #28
    ldr	r0, .L_data_26
    ldr	r5, .L_data_27
    add	r1, r5, #0
    movs	r2, #4
    movs	r3, #4
    bl	F_080E3D74
    ldr	r3, .L_data_28
    add	r4, r4, r3
    movs	r0, #128
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_loc_10
    ldr	r0, .L_data_29
    movs	r2, #144
    lsl	r2, r2, #2
    add	r1, r5, r2
    movs	r2, #4
    str	r2, [sp, #0]
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3DA8
    b	.L_loc_11
.L_data_24:
    .word PromptState
.L_data_25:
    .word PromptState_unk_808
.L_data_26:
    .word 0x06010800
.L_data_27:
    .word ui_duel_cursor
.L_data_28:
    .word 0x00000811
.L_data_29:
    .word 0x06011080
.L_loc_10:
    ldr	r0, .L_data_30
    movs	r3, #208
    lsl	r3, r3, #2
    add	r1, r5, r3
    movs	r2, #4
    str	r2, [sp, #0]
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3DA8
.L_loc_11:
    ldr	r0, .L_data_31
    ldr	r1, .L_data_32
    movs	r2, #4
    str	r2, [sp, #0]
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3DA8
    b	.L_loc_20
    .hword 0x0000
.L_data_30:
    .word 0x06011080
.L_data_31:
    .word 0x06010880
.L_data_32:
    .word 0x09141218
.L_loc_12:
    ldr	r4, .L_data_33
    ldr	r0, .L_data_34
    add	r1, r4, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    add	r7, #48
    ldr	r0, .L_data_35
    ldr	r1, .L_data_36
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r2, .L_data_37
    add	r1, r4, r2
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_loc_13
    ldrb	r0, [r1, #0]
    sub	r0, #1
    ldr	r3, .L_data_38
    add	r1, r4, r3
    strh	r0, [r1, #0]
    ldr	r0, .L_data_39
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #5
    ldr	r2, .L_data_40
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    b	.L_loc_14
.L_data_33:
    .word PromptState
.L_data_34:
    .word PromptState_unk_808
.L_data_35:
    .word 0x05000360
.L_data_36:
    .word ui_duel_cursor_pal
.L_data_37:
    .word PromptState_unk_812
.L_data_38:
    .word PromptState_unk_814_0
.L_data_39:
    .word 0x05000380
.L_data_40:
    .word icon_palettes
.L_loc_13:
    ldr	r0, .L_data_41
    ldr	r1, .L_data_42
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_loc_14:
    movs	r6, #1
    movs	r0, #0
    mov	r8, r0
.L_loc_15:
    sub	r5, r6, #1
    add	r0, r5, #0
    movs	r1, #10
    bl	__modsi3
    add	r4, r0, #0
    lsl	r4, r4, #1
    add	r0, r5, #0
    movs	r1, #10
    bl	__divsi3
    lsl	r0, r0, #6
    movs	r1, #224
    lsl	r1, r1, #2
    add	r0, r0, r1
    add	r4, r4, r0
    lsl	r4, r4, #5
    ldr	r2, .L_data_43
    add	r4, r4, r2
    ldr	r1, .L_data_44
    add	r1, r8
    add	r0, r4, #0
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3D74
    movs	r3, #128
    add	r8, r3
    add	r6, #1
    cmp	r6, #20
    ble	.L_loc_15
    b	.L_loc_20
.L_data_41:
    .word 0x05000380
.L_data_42:
    .word icon_palettes
.L_data_43:
    .word OBJ_VRAM
.L_data_44:
    .word dragon_icon
.L_loc_16:
    ldr	r4, .L_data_45
    ldr	r0, .L_data_46
    add	r1, r4, r0
    movs	r0, #0
    strh	r0, [r1, #0]
    add	r7, #32
    ldr	r0, .L_data_47
    ldr	r1, .L_data_48
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r2, .L_data_49
    add	r1, r4, r2
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_loc_17
    ldrb	r0, [r1, #0]
    sub	r0, #1
    ldr	r3, .L_data_50
    add	r1, r4, r3
    strh	r0, [r1, #0]
    ldr	r0, .L_data_51
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #5
    ldr	r2, .L_data_52
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    b	.L_loc_18
.L_data_45:
    .word PromptState
.L_data_46:
    .word PromptState_unk_808
.L_data_47:
    .word 0x05000360
.L_data_48:
    .word ui_duel_cursor_pal
.L_data_49:
    .word PromptState_unk_812
.L_data_50:
    .word PromptState_unk_814_0
.L_data_51:
    .word 0x05000380
.L_data_52:
    .word icon_attribute_large_light_pal
.L_loc_17:
    ldr	r0, .L_data_53
    ldr	r1, .L_data_54
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_loc_18:
    movs	r6, #1
    movs	r0, #0
    mov	r8, r0
.L_loc_19:
    sub	r5, r6, #1
    add	r0, r5, #0
    movs	r1, #10
    bl	__modsi3
    add	r4, r0, #0
    lsl	r4, r4, #1
    add	r0, r5, #0
    movs	r1, #10
    bl	__divsi3
    lsl	r0, r0, #6
    movs	r1, #224
    lsl	r1, r1, #2
    add	r0, r0, r1
    add	r4, r4, r0
    lsl	r4, r4, #5
    ldr	r2, .L_data_55
    add	r4, r4, r2
    ldr	r1, .L_data_56
    add	r1, r8
    add	r0, r4, #0
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3D74
    movs	r3, #128
    add	r8, r3
    add	r6, #1
    cmp	r6, #6
    ble	.L_loc_19
.L_loc_20:
    sub	r7, #2
    add	r0, r7, #0
    cmp	r7, #0
    bge	.L_loc_21
    add	r0, r7, #7
.L_loc_21:
    asr	r0, r0, #3
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    movs	r0, #7
    and	r7, r0
    cmp	r7, #0
    beq	.L_loc_22
    add	r0, r4, #1
    lsl	r0, r0, #24
    lsr	r4, r0, #24
.L_loc_22:
    ldr	r5, .L_data_57
    ldr	r0, .L_data_58
    ldrh	r0, [r0, #28]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_24
    cmp	r4, #7
    bhi	.L_loc_23
    movs	r4, #8
.L_loc_23:
    add	r5, #8
.L_loc_24:
    add	r4, #2
    lsl	r1, r4, #24
    lsr	r1, r1, #24
    movs	r2, #128
    lsl	r2, r2, #2
    movs	r0, #28
    bl	F_08094E64
    lsl	r0, r5, #5
    ldr	r1, .L_data_55
    add	r0, r0, r1
    movs	r1, #0
    bl	F_080E0FC8
    movs	r6, #15
    ldr	r1, .L_data_59
    ldr	r2, .L_data_60
    add	r0, r1, r2
    ldrb	r5, [r0, #0]
    ldr	r3, .L_data_61
    add	r0, r1, r3
    ldrh	r0, [r0, #0]
    add	r0, #1
    add	r7, r4, #0
    cmp	r5, r0
    bne	.L_loc_25
    movs	r6, #3
.L_loc_25:
    cmp	r5, #0
    bne	.L_loc_26
    movs	r5, #1
.L_loc_26:
    ldr	r2, .L_data_62
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #5
    beq	.L_loc_28
    cmp	r0, #5
    bgt	.L_loc_27
    b	.L_loc_30
.L_loc_27:
    cmp	r0, #6
    beq	.L_loc_29
    b	.L_loc_30
.L_data_53:
    .word 0x05000380
.L_data_54:
    .word icon_attribute_large_light_pal
.L_data_55:
    .word OBJ_VRAM
.L_data_56:
    .word icon_attribute_large_light
.L_data_57:
    .word 0x00000221
.L_data_58:
    .word DuelFieldState
.L_data_59:
    .word PromptState
.L_data_60:
    .word PromptState_unk_812
.L_data_61:
    .word PromptState_unk_814_0
.L_data_62:
    .word PromptState_unk_801
.L_loc_28:
    movs	r0, #26
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, .L_data_63
    ldr	r0, .L_data_64
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, .L_data_65
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    ldr	r2, .L_data_66
    ldr	r0, .L_data_67
    lsl	r4, r5, #2
    add	r4, r4, r0
    ldr	r3, [r4, #0]
    movs	r0, #2
    movs	r1, #2
    bl	F_080E03B8
    ldr	r3, [r4, #0]
    movs	r0, #2
    movs	r1, #2
    add	r2, r6, #0
    bl	F_080E03B8
    ldr	r0, .L_data_68
    movs	r1, #0
    bl	F_080E0EA4
    b	.L_loc_30
.L_data_63:
    .word TextState
.L_data_64:
    .word SaveData
.L_data_65:
    .word font_desc_glyphs
.L_data_66:
    .word 0x0000200B
.L_data_67:
    .word type_ptr_table_main
.L_data_68:
    .word 0x06016800
.L_loc_29:
    movs	r0, #26
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, .L_data_69
    ldr	r0, .L_data_70
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, .L_data_71
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    ldr	r2, .L_data_72
    ldr	r0, .L_data_73
    lsl	r4, r5, #2
    add	r4, r4, r0
    ldr	r3, [r4, #0]
    movs	r0, #2
    movs	r1, #2
    bl	F_080E03B8
    ldr	r3, [r4, #0]
    movs	r0, #2
    movs	r1, #2
    add	r2, r6, #0
    bl	F_080E03B8
    ldr	r0, .L_data_74
    movs	r1, #0
    bl	F_080E0EA4
.L_loc_30:
    ldr	r0, .L_data_75
    lsl	r1, r7, #3
    ldr	r2, .L_data_76
    add	r0, r0, r2
    strb	r1, [r0, #0]
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
.L_data_69:
    .word TextState
.L_data_70:
    .word SaveData
.L_data_71:
    .word font_desc_glyphs
.L_data_72:
    .word 0x0000200B
.L_data_73:
    .word 0x09802970
.L_data_74:
    .word 0x06016800
.L_data_75:
    .word PromptState
.L_data_76:
    .word PromptState_unk_805
