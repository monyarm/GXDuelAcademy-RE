.file "eventPickGiftCard.S"
.thumb
.balign 4
EventPickGiftCard:
    push	{r4, r5, r6, lr}
    sub	sp, #20
    movs	r6, #0
    ldr	r5, .L_data_1
    ldr	r2, .L_data_2
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r4, .L_data_3
    cmp	r0, #0
    bne	.L_loc_3
    strh	r6, [r4, #0]
    strh	r6, [r4, #2]
    movs	r3, #0
    movs	r1, #0
    add	r0, r4, #4
.L_loc_2:
    strh	r1, [r0, #0]
    add	r0, #2
    add	r3, #1
    cmp	r3, #7
    bls	.L_loc_2
    movs	r3, #170
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_loc_3:
    ldrh	r0, [r4, #0]
    cmp	r0, #10
    bls	.L_loc_4
    b	.L_loc_25
.L_loc_4:
    lsl	r0, r0, #2
    ldr	r1, .L_data_4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word UnkRam_0203B610
.L_data_2:
    .word RoomState
.L_data_3:
    .word UnkRam_03001800
.L_data_4:
    .word .L_data_5
.L_data_5:
    .word .L_loc_16
    .word .L_loc_5
    .word .L_loc_7
    .word .L_loc_9
    .word .L_loc_11
    .word .L_loc_13
    .word .L_loc_14
    .word .L_loc_15
    .word .L_loc_17
    .word .L_loc_20
    .word .L_loc_22
.L_loc_5:
    movs	r0, #4
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #15
    movs	r2, #4
    movs	r3, #5
    bl	F_080ABBF8
    add	r1, sp, #4
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loc_6
    bl	ClearScreenFade
    b	.L_loc_23
.L_loc_6:
    ldr	r1, .L_data_6
    movs	r0, #10
    strh	r0, [r1, #0]
    b	.L_loc_26
.L_data_6:
    .word UnkRam_03001800
.L_loc_7:
    ldr	r0, .L_data_7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    beq	.L_loc_8
    b	.L_loc_26
.L_loc_8:
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_loc_23
.L_data_7:
    .word SaveData
.L_loc_9:
    movs	r0, #4
    str	r0, [sp, #0]
    movs	r0, #1
    movs	r1, #15
    movs	r2, #4
    movs	r3, #5
    bl	F_080B03B8
    cmp	r0, #1
    beq	.L_loc_10
    b	.L_loc_26
.L_loc_10:
    b	.L_loc_23
.L_loc_11:
    bl	F_080B07A4
    cmp	r0, #1
    beq	.L_loc_12
    b	.L_loc_26
.L_loc_12:
    bl	F_080ABAB0
    ldr	r1, .L_data_8
    strh	r0, [r1, #4]
    b	.L_loc_24
.L_data_8:
    .word UnkRam_03001800
.L_loc_13:
    movs	r0, #0
    movs	r1, #0
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_loc_26
    bl	FadeScreenToBlack
    b	.L_loc_23
.L_loc_14:
    ldr	r0, .L_data_9
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_loc_26
    movs	r6, #0
    b	.L_loc_23
.L_data_9:
    .word SaveData
.L_loc_15:
    movs	r3, #4
    ldrsh	r0, [r4, r3]
    movs	r1, #1
    bl	F_080E592C
.L_loc_16:
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
    b	.L_loc_26
.L_loc_17:
    ldr	r1, .L_data_10
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_18
    ldr	r1, .L_data_11
    ldr	r2, .L_data_12
    movs	r3, #4
    ldrsh	r0, [r4, r3]
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    ldr	r0, .L_data_13
    add	r2, r2, r0
    add	r0, r5, #0
    bl	ReplaceStringInTemplate2
    b	.L_loc_19
.L_data_10:
    .word SaveData
.L_data_11:
    .word text_4522
.L_data_12:
    .word card_name_offsets_jp
.L_data_13:
    .word card_names_jp
.L_loc_18:
    ldr	r1, .L_data_14
    ldr	r2, .L_data_15
    movs	r3, #4
    ldrsh	r0, [r4, r3]
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    ldr	r0, .L_data_16
    add	r2, r2, r0
    add	r0, r5, #0
    bl	ReplaceStringInTemplate2
.L_loc_19:
    add	r0, r5, #0
    movs	r1, #12
    bl	F_0809DBA0
    b	.L_loc_23
    .hword 0x0000
.L_data_14:
    .word text_4522
.L_data_15:
    .word card_name_offsets
.L_data_16:
    .word card_names
.L_loc_20:
    bl	F_0809DBB4
    cmp	r0, #5
    bne	.L_loc_21
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, .L_data_17
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_loc_23
    .hword 0x0000   @ pad
.L_data_17:
    .word 0x0000FDFF
.L_loc_21:
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r1, [r0, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_loc_26
.L_loc_22:
    bl	UpdateHeadChecksum
.L_loc_23:
    ldr	r1, .L_data_18
.L_loc_24:
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    b	.L_loc_26
.L_data_18:
    .word UnkRam_03001800
.L_loc_25:
    movs	r6, #1
.L_loc_26:
    add	r0, r6, #0
    add	sp, #20
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
