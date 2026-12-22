.file "_F_080C8120.S"
.thumb
.balign 4
F_080C8120:
    push	{r4, r5, r6, r7, lr}
    bl	F_080C6EF8
    ldr	r0, .L_data_1
    ldrb	r0, [r0, #1]
    cmp	r0, #6
    bls	.L_loc_2
    b	.L_loc_20
.L_loc_2:
    lsl	r0, r0, #2
    ldr	r1, .L_data_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_1:
    .word UnkRam_02019D70
.L_data_2:
    .word .L_data_3
.L_data_3:
    .word .L_loc_3
    .word .L_loc_4
    .word .L_loc_7
    .word .L_loc_10
    .word .L_loc_15
    .word .L_loc_16
    .word .L_loc_18
.L_loc_3:
    ldr	r4, .L_data_4
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #1
    bl	ObjAnimeSetAnim
    sub	r4, #36
    b	.L_loc_19
.L_data_4:
    .word UnkRam_02019D94
.L_loc_4:
    ldr	r3, .L_data_5
    ldrh	r2, [r3, #8]
    lsr	r1, r2, #4
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    sub	r1, #8
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_data_6
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #8]
    lsl	r0, r0, #20
    asr	r0, r0, #24
    cmp	r0, #0
    bge	.L_loc_5
    neg	r0, r0
.L_loc_5:
    cmp	r0, #47
    ble	.L_loc_6
    ldrb	r0, [r3, #1]
    add	r0, #1
    strb	r0, [r3, #1]
.L_loc_6:
    movs	r0, #0
    strh	r0, [r3, #6]
    b	.L_loc_22
.L_data_5:
    .word UnkRam_02019D70
.L_data_6:
    .word 0xFFFFF00F
.L_loc_7:
    bl	F_080293DC + 0x10
    ldr	r1, .L_data_7
    ldr	r0, .L_data_8
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_8
    ldr	r0, .L_data_9
    ldrh	r1, [r0, #0]
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_8
    ldr	r2, .L_data_10
    ldrh	r0, [r2, #6]
    add	r0, #1
    strh	r0, [r2, #6]
    lsl	r0, r0, #16
    movs	r1, #240
    lsl	r1, r1, #17
    cmp	r0, r1
    bls	.L_loc_9
    movs	r0, #2
    ldrb	r1, [r2, #8]
    orr	r0, r1
    strb	r0, [r2, #8]
    b	.L_loc_20
.L_data_7:
    .word UnkRam_03000270
.L_data_8:
    .word DuelState_unk_42C_0
.L_data_9:
    .word REG_SIOCNT
.L_data_10:
    .word UnkRam_02019D70
.L_loc_8:
    ldr	r1, .L_data_11
    movs	r2, #224
    lsl	r2, r2, #1
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    ldr	r3, .L_data_12
    add	r0, r0, r3
    movs	r2, #0
    strh	r2, [r0, #0]
    ldr	r0, [r1, #0]
    ldr	r1, .L_data_13
    add	r0, r0, r1
    strh	r2, [r0, #0]
    ldr	r0, .L_data_14
    strh	r2, [r0, #6]
    ldrb	r1, [r0, #1]
    add	r1, #1
    strb	r1, [r0, #1]
.L_loc_9:
    movs	r0, #0
    b	.L_loc_22
.L_data_11:
    .word SysState
.L_data_12:
    .word 0x0000082C
.L_data_13:
    .word 0x0000082E
.L_data_14:
    .word UnkRam_02019D70
.L_loc_10:
    ldr	r2, .L_data_15
    movs	r3, #224
    lsl	r3, r3, #1
    add	r6, r2, r3
    ldr	r0, [r6, #0]
    ldr	r1, .L_data_16
    add	r0, r0, r1
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    add	r7, r2, #0
    cmp	r1, #0
    beq	.L_loc_12
.L_loc_11:
    ldr	r1, .L_data_17
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    b	.L_loc_20
    .hword 0x0000
.L_data_15:
    .word SysState
.L_data_16:
    .word 0x000004A4
.L_data_17:
    .word UnkRam_02019D70
.L_loc_12:
    ldr	r0, .L_data_18
    ldrh	r1, [r0, #6]
    add	r1, #1
    strh	r1, [r0, #6]
    lsl	r1, r1, #16
    movs	r2, #240
    lsl	r2, r2, #17
    add	r5, r0, #0
    cmp	r1, r2
    bls	.L_loc_13
    movs	r0, #2
    ldrb	r3, [r5, #8]
    orr	r0, r3
    strb	r0, [r5, #8]
    b	.L_loc_20
    .hword 0x0000   @ pad
.L_data_18:
    .word UnkRam_02019D70
.L_loc_13:
    ldr	r1, .L_data_19
    ldr	r0, .L_data_20
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_14
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r7, r1
    ldrh	r0, [r0, #0]
    movs	r1, #120
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    bne	.L_loc_14
    bl	F_080293DC + 0x10
    ldr	r0, [r6, #0]
    ldr	r2, .L_data_21
    add	r0, r0, r2
    strh	r4, [r0, #0]
    ldr	r0, [r6, #0]
    ldr	r3, .L_data_22
    add	r0, r0, r3
    strh	r4, [r0, #0]
    b	.L_loc_9
.L_data_19:
    .word UnkRam_03000270
.L_data_20:
    .word DuelState_unk_42C_0
.L_data_21:
    .word 0x0000082C
.L_data_22:
    .word 0x0000082E
.L_loc_14:
    ldrh	r0, [r5, #2]
    movs	r1, #224
    lsl	r1, r1, #1
    add	r4, r7, r1
    ldr	r1, [r4, #0]
    ldr	r2, .L_data_23
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    bl	F_080DBC48
    ldr	r4, [r4, #0]
    ldr	r3, .L_data_24
    add	r0, r4, r3
    ldrh	r0, [r0, #0]
    ldrh	r1, [r5, #2]
    cmp	r0, r1
    bne	.L_loc_9
    ldr	r2, .L_data_23
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    strh	r0, [r5, #4]
    b	.L_loc_17
.L_data_23:
    .word 0x0000082C
.L_data_24:
    .word 0x0000082E
.L_loc_15:
    ldr	r0, .L_data_25
    movs	r3, #224
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldr	r2, [r0, #0]
    ldr	r0, .L_data_26
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_11
    ldr	r4, .L_data_27
    ldrh	r0, [r4, #2]
    ldr	r3, .L_data_28
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    bl	F_080DBC48
    ldrh	r0, [r4, #2]
    ldrh	r1, [r4, #4]
    bl	F_080C7F80
    b	.L_loc_19
.L_data_25:
    .word SysState
.L_data_26:
    .word 0x000004A4
.L_data_27:
    .word UnkRam_02019D70
.L_data_28:
    .word 0x0000082C
.L_loc_16:
    ldr	r5, .L_data_29
    ldrh	r0, [r5, #2]
    ldr	r1, .L_data_30
    movs	r2, #224
    lsl	r2, r2, #1
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    ldr	r3, .L_data_31
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    bl	F_080DBC48
    movs	r0, #2
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_21
    movs	r0, #15
    movs	r1, #2
    bl	F_080DEE70
    ldr	r1, .L_data_32
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    ldr	r2, .L_data_33
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r1, #4]
    ldr	r2, .L_data_34
    ldr	r4, .L_data_35
    movs	r0, #2
    movs	r1, #3
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #3
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, .L_data_36
    movs	r1, #0
    bl	F_080E0A84
    ldrh	r0, [r5, #4]
    bl	F_080C7298
.L_loc_17:
    ldrb	r0, [r5, #1]
    add	r0, #1
    strb	r0, [r5, #1]
    b	.L_loc_9
.L_data_29:
    .word UnkRam_02019D70
.L_data_30:
    .word SysState
.L_data_31:
    .word 0x0000082C
.L_data_32:
    .word TextState
.L_data_33:
    .word font_desc_glyphs
.L_data_34:
    .word 0x00002008
.L_data_35:
    .word str_traded_cards
.L_data_36:
    .word 0x06006040
.L_loc_18:
    ldr	r4, .L_data_37
    ldrh	r0, [r4, #2]
    ldr	r1, .L_data_38
    movs	r3, #224
    lsl	r3, r3, #1
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    ldr	r2, .L_data_39
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    bl	F_080DBC48
    ldrh	r2, [r4, #8]
    lsr	r1, r2, #4
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    add	r1, #8
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, .L_data_40
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #8]
    lsl	r0, r0, #20
    asr	r0, r0, #24
    cmp	r0, #0
    beq	.L_loc_19
    b	.L_loc_9
.L_loc_19:
    ldrb	r0, [r4, #1]
    add	r0, #1
    strb	r0, [r4, #1]
    b	.L_loc_9
    .hword 0x0000
.L_data_37:
    .word UnkRam_02019D70
.L_data_38:
    .word SysState
.L_data_39:
    .word 0x0000082C
.L_data_40:
    .word 0xFFFFF00F
.L_loc_20:
    bl	F_08029430
.L_loc_21:
    movs	r0, #1
.L_loc_22:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
