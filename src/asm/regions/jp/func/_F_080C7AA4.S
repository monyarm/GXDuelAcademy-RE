.file "_F_080C7AA4.S"
.thumb
.balign 4
F_080C7AA4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    cmp	r0, #0
    beq	.L_loc_2
    ldr	r0, .L_data_1
    ldrh	r0, [r0, #4]
    b	.L_loc_3
    .hword 0x0000   @ pad
.L_data_1:
    .word UnkRam_02019D70
.L_loc_2:
    ldr	r0, .L_data_2
    ldrh	r0, [r0, #2]
.L_loc_3:
    mov	sl, r0
    ldr	r0, .L_data_3
    bl	F_080E3ED8
    ldr	r0, .L_data_4
    bl	F_080E137C
    bl	FadeScreenToBlack
    bl	BgResetOffsets
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #7
    bl	FastClearMemory
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, .L_data_5
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r4, #0
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, .L_data_6
    movs	r0, #4
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, .L_data_7
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, .L_data_8
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r5, .L_data_9
    add	r0, r5, #0
    strh	r0, [r1, #0]
    ldr	r0, .L_data_10
    ldr	r5, .L_data_11
    add	r1, r5, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r6, .L_data_12
    strh	r4, [r6, #0]
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r4, .L_data_13
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, .L_data_14
    ldr	r1, .L_data_15
    ldr	r2, .L_data_16
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r1, r1, #25
    add	r1, #32
    add	r1, r1, r4
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, .L_data_17
    ldr	r1, .L_data_18
    movs	r2, #168
    lsl	r2, r2, #5
    bl	LoadDataInWordChuncks
    ldr	r6, .L_data_19
    ldr	r7, .L_data_20
    mov	r8, r5
    ldr	r1, .L_data_21
    movs	r5, #19
.L_loc_4:
    add	r3, r6, #0
    movs	r4, #29
.L_loc_5:
    ldrh	r2, [r7, #0]
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_loc_6
    add	r0, r2, #1
    strh	r0, [r3, #0]
.L_loc_6:
    add	r7, #2
    add	r3, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loc_5
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loc_4
    ldr	r0, .L_data_22
    mov	r1, r8
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r6, .L_data_23
    movs	r0, #0
    strh	r0, [r6, #0]
    sub	r6, #34
    ldr	r3, .L_data_24
    add	r0, r3, #0
    strh	r0, [r6, #0]
    ldr	r0, .L_data_25
    ldr	r1, .L_data_26
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, .L_data_27
    ldr	r1, .L_data_28
    movs	r2, #16
    movs	r3, #2
    bl	F_080E3D74
    ldr	r4, .L_data_29
    ldr	r6, .L_data_30
    ldr	r5, .L_data_31
    mov	r8, r5
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r5, #1
    ldrb	r0, [r4, #19]
    orr	r0, r5
    strb	r0, [r4, #19]
    add	r4, #20
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    ldrb	r0, [r4, #19]
    orr	r5, r0
    strb	r5, [r4, #19]
    ldr	r6, .L_data_32
    movs	r0, #208
    movs	r5, #0
    movs	r1, #128
    lsl	r1, r1, #6
    mov	r8, r1
.L_loc_7:
    add	r7, r6, #0
    add	r7, #64
    add	r3, r5, #1
    add	r2, r6, #0
    movs	r4, #24
.L_loc_8:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r5, r8
    orr	r1, r5
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loc_8
    add	r6, r7, #0
    add	r5, r3, #0
    cmp	r5, #1
    ble	.L_loc_7
    movs	r0, #25
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, .L_data_33
    ldr	r0, .L_data_15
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
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, .L_data_34
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r2, .L_data_35
    ldr	r4, .L_data_36
    movs	r0, #2
    movs	r1, #3
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #3
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, .L_data_37
    movs	r1, #0
    bl	F_080E0A84
    ldr	r2, .L_data_2
    movs	r1, #5
    neg	r1, r1
    ldrb	r5, [r2, #8]
    and	r1, r5
    strb	r1, [r2, #8]
    mov	r0, sl
    cmp	r0, #0
    beq	.L_loc_16
    movs	r0, #4
    orr	r1, r0
    strb	r1, [r2, #8]
    ldr	r6, .L_data_38
    ldr	r1, .L_data_39
    add	r0, r1, #0
    strh	r0, [r6, #0]
    ldr	r6, .L_data_40
    ldr	r7, .L_data_41
    ldr	r3, .L_data_21
    movs	r5, #19
.L_loc_9:
    add	r2, r6, #0
    movs	r4, #29
.L_loc_10:
    ldrh	r1, [r7, #0]
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_11
    add	r0, r1, #1
    strh	r0, [r2, #0]
.L_loc_11:
    add	r7, #2
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loc_10
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loc_9
    ldr	r6, .L_data_42
    movs	r0, #129
    lsl	r0, r0, #1
    movs	r5, #0
    movs	r2, #128
    lsl	r2, r2, #6
    mov	r8, r2
.L_loc_12:
    add	r7, r6, #0
    add	r7, #64
    add	r3, r5, #1
    add	r2, r6, #0
    movs	r4, #14
.L_loc_13:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r5, r8
    orr	r1, r5
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loc_13
    add	r6, r7, #0
    add	r5, r3, #0
    cmp	r5, #1
    ble	.L_loc_12
    movs	r0, #15
    movs	r1, #2
    bl	F_080DEE70
    ldr	r3, .L_data_43
    mov	r0, r9
    cmp	r0, #0
    beq	.L_loc_14
    add	r3, #46
.L_loc_14:
    movs	r0, #2
    movs	r1, #3
    ldr	r2, .L_data_35
    bl	F_080E03B8
    ldr	r3, .L_data_43
    mov	r1, r9
    cmp	r1, #0
    beq	.L_loc_15
    add	r3, #46
.L_loc_15:
    movs	r0, #2
    movs	r1, #3
    movs	r2, #7
    bl	F_080E03B8
    ldr	r0, .L_data_44
    movs	r1, #0
    bl	F_080E0A84
    mov	r0, sl
    bl	F_080C7298
.L_loc_16:
    movs	r0, #23
    movs	r1, #4
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    ldr	r7, .L_data_33
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r7, #8]
    and	r0, r2
    strb	r0, [r7, #8]
    ldr	r3, .L_data_34
    mov	sl, r3
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, sl
    ldr	r0, [r0, #0]
    str	r0, [r7, #4]
    ldr	r5, .L_data_35
    mov	r8, r5
    ldr	r3, .L_data_45
    mov	r0, r9
    cmp	r0, #0
    beq	.L_loc_17
    ldr	r1, .L_data_46
    add	r3, r3, r1
.L_loc_17:
    movs	r0, #2
    movs	r1, #5
    mov	r2, r8
    bl	F_080E03B8
    ldr	r3, .L_data_45
    mov	r2, r9
    cmp	r2, #0
    beq	.L_loc_18
    ldr	r5, .L_data_46
    add	r3, r3, r5
.L_loc_18:
    movs	r0, #2
    movs	r1, #5
    movs	r2, #7
    bl	F_080E03B8
    ldr	r3, .L_data_47
    mov	r0, r9
    cmp	r0, #0
    beq	.L_loc_19
    ldr	r1, .L_data_48
    add	r3, r3, r1
.L_loc_19:
    movs	r0, #2
    movs	r1, #21
    mov	r2, r8
    bl	F_080E03B8
    ldr	r3, .L_data_47
    mov	r2, r9
    cmp	r2, #0
    beq	.L_loc_20
    ldr	r5, .L_data_48
    add	r3, r3, r5
.L_loc_20:
    movs	r0, #2
    movs	r1, #21
    movs	r2, #7
    bl	F_080E03B8
    ldr	r0, .L_data_49
    movs	r1, #0
    bl	F_080E0EA4
    movs	r0, #26
    movs	r1, #4
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    movs	r4, #2
    ldrb	r0, [r7, #8]
    orr	r0, r4
    strb	r0, [r7, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, sl
    ldr	r0, [r1, #0]
    str	r0, [r7, #4]
    ldr	r5, .L_data_50
    movs	r0, #2
    movs	r1, #3
    mov	r2, r8
    add	r3, r5, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #3
    movs	r2, #7
    add	r3, r5, #0
    bl	F_080E03B8
    add	r6, r5, #0
    add	r6, #14
    movs	r0, #2
    movs	r1, #19
    mov	r2, r8
    add	r3, r6, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #19
    movs	r2, #7
    add	r3, r6, #0
    bl	F_080E03B8
    ldr	r0, .L_data_51
    movs	r1, #0
    bl	F_080E0EA4
    movs	r0, #26
    movs	r1, #8
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    ldrb	r0, [r7, #8]
    orr	r4, r0
    strb	r4, [r7, #8]
    lsl	r0, r4, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r4, r4, #31
    lsr	r4, r4, #31
    lsl	r4, r4, #3
    add	r0, r0, r4
    add	r0, sl
    ldr	r0, [r0, #0]
    str	r0, [r7, #4]
    add	r4, r5, #0
    add	r4, #26
    movs	r0, #2
    movs	r1, #3
    mov	r2, r8
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #3
    movs	r2, #7
    add	r3, r4, #0
    b	.L_loc_21
    .hword 0x0000
.L_data_2:
    .word UnkRam_02019D70
.L_data_3:
    .word UnkRam_0203B0C0
.L_data_4:
    .word ScreenWork
.L_data_5:
    .word SysState
.L_data_6:
    .word REG_BG0CNT
.L_data_7:
    .word 0x00000105
.L_data_8:
    .word 0x00000206
.L_data_9:
    .word 0x00000307
.L_data_10:
    .word 0x05000040
.L_data_11:
    .word ui_system_debug_font_pal
.L_data_12:
    .word 0x05000050
.L_data_13:
    .word bg_gray_panels_pal_0
.L_data_14:
    .word 0x05000020
.L_data_15:
    .word SaveData
.L_data_16:
    .word SaveData_dorm
.L_data_17:
    .word 0x06004040
.L_data_18:
    .word bg_gray_panels
.L_data_19:
    .word 0x06001800
.L_data_20:
    .word bg_gray_panels_map_0
.L_data_21:
    .word TextState_unk_8_0_MASK
.L_data_22:
    .word 0x05000220
.L_data_23:
    .word 0x05000230
.L_data_24:
    .word 0x00001CE7
.L_data_25:
    .word 0x05000240
.L_data_26:
    .word ui_cursor_arrows_pal
.L_data_27:
    .word 0x06010400
.L_data_28:
    .word ui_cursor_arrows
.L_data_29:
    .word UnkRam_02019D80
.L_data_30:
    .word ui_cursor_arrows_layout
.L_data_31:
    .word 0x00200002
.L_data_32:
    .word 0x06000008
.L_data_33:
    .word TextState
.L_data_34:
    .word font_desc_glyphs
.L_data_35:
    .word 0x00002008
.L_data_36:
    .word str_trade_card
.L_data_37:
    .word 0x06005A00
.L_data_38:
    .word 0x0500020E
.L_data_39:
    .word DuelCard_card_MASK
.L_data_40:
    .word 0x06001000
.L_data_41:
    .word bg_gray_panels_map_1
.L_data_42:
    .word 0x0600010A
.L_data_43:
    .word str_selected_cards
.L_data_44:
    .word 0x06006040
.L_data_45:
    .word str_select_card_2
.L_data_46:
    .word 0xFFFFFED0
.L_data_47:
    .word str_start_trade
.L_data_48:
    .word 0x00000C28
.L_data_49:
    .word 0x06010C00
.L_data_50:
    .word str_transmitting
.L_data_51:
    .word 0x06013C00
.L_loc_21:
    bl	F_080E03B8
    add	r5, #64
    movs	r0, #2
    movs	r1, #35
    mov	r2, r8
    add	r3, r5, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #35
    movs	r2, #7
    add	r3, r5, #0
    bl	F_080E03B8
    ldr	r0, .L_data_52
    movs	r1, #0
    bl	F_080E0EA4
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #248
    lsl	r2, r2, #5
    add	r0, r2, #0
    ldrh	r3, [r1, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
.L_data_52:
    .word 0x06014C00
