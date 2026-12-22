.file "eventShowCard.S"
.thumb
.balign 4
EventShowCard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #32
    add	r2, r0, #0
    movs	r0, #0
    str	r0, [sp, #0]
    ldr	r3, .L_data_1
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r3, r1
    ldrb	r1, [r4, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_2
    mov	r5, sp
    ldrh	r5, [r5, #0]
    strh	r5, [r3, #16]
    movs	r0, #2
    orr	r0, r1
    strb	r0, [r4, #0]
.L_loc_2:
    ldrh	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_loc_3
    ldr	r0, .L_data_2
    b	.L_loc_4
    .hword 0x0000
.L_data_1:
    .word RoomState
.L_data_2:
    .word CARD_ELEMENTAL_HERO_BURSTINATRIX
.L_loc_3:
    ldrh	r0, [r2, #0]
.L_loc_4:
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r0, .L_data_3
    ldrh	r1, [r0, #16]
    mov	r9, r0
    cmp	r1, #12
    bls	.L_loc_5
    bl	.L_loc_56
.L_loc_5:
    lsl	r0, r1, #2
    ldr	r1, .L_data_4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_3:
    .word RoomState
.L_data_4:
    .word .L_data_5
.L_data_5:
    .word .L_loc_6
    .word .L_loc_7
    .word .L_loc_9
    .word .L_loc_10
    .word .L_loc_11
    .word .L_loc_18
    .word .L_loc_21
    .word .L_loc_24
    .word .L_loc_27
    .word .L_loc_29
    .word .L_loc_50
    .word .L_loc_53
    .word .L_loc_55
.L_loc_6:
    movs	r0, #1
    movs	r1, #40
    bl	F_080A2D48
    b	.L_loc_54
.L_loc_7:
    movs	r0, #40
    bl	F_080A2E58
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_loc_8
    b	.L_loc_56
.L_loc_8:
    ldr	r0, .L_data_6
    movs	r1, #128
    lsl	r1, r1, #7
    bl	CallsFastClearMemory
    b	.L_loc_54
    .hword 0x0000   @ pad
.L_data_6:
    .word OBJ_VRAM
.L_loc_9:
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_0809CE64
    b	.L_loc_54
.L_loc_10:
    movs	r1, #144
    lsl	r1, r1, #2
    add	r0, r4, #0
    movs	r2, #80
    bl	F_0809D590
    b	.L_loc_54
.L_loc_11:
    movs	r6, #0
    mov	sl, r6
    movs	r0, #64
    mov	r9, r0
    movs	r5, #0
    movs	r1, #128
    lsl	r1, r1, #12
    mov	r8, r1
.L_loc_12:
    movs	r7, #0
    mov	r2, r9
    add	r2, #40
    str	r2, [sp, #8]
    mov	r3, r9
    add	r3, #72
    str	r3, [sp, #12]
    ldr	r1, .L_data_7
    mov	r0, r9
    lsl	r6, r0, #16
    mov	r2, sl
    lsl	r0, r2, #2
    add	r0, #36
    add	r4, r0, r1
    mov	r3, r8
.L_loc_13:
    sub	r0, r7, #2
    cmp	r0, #9
    bhi	.L_loc_14
    cmp	r5, #3
    bls	.L_loc_14
    cmp	r5, #13
    bls	.L_loc_15
.L_loc_14:
    asr	r0, r6, #16
    lsl	r2, r5, #5
    add	r2, r7, r2
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    asr	r1, r3, #16
    str	r3, [sp, #28]
    bl	F_080A80D4
    str	r0, [r4, #0]
    movs	r1, #31
    ldrh	r2, [r0, #20]
    and	r1, r2
    movs	r2, #32
    orr	r1, r2
    strh	r1, [r0, #20]
    ldr	r2, [r4, #0]
    movs	r0, #96
    ldrh	r1, [r2, #20]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #20]
    ldmia	r4!, {r1}
    ldr	r0, .L_data_8
    ldrh	r0, [r0, #10]
    strh	r0, [r1, #10]
    movs	r2, #1
    add	sl, r2
    ldr	r3, [sp, #28]
.L_loc_15:
    movs	r0, #128
    lsl	r0, r0, #13
    add	r6, r6, r0
    add	r7, #2
    cmp	r7, #13
    bls	.L_loc_13
    add	r8, r0
    add	r5, #2
    cmp	r5, #17
    bls	.L_loc_12
    movs	r5, #0
.L_loc_16:
    movs	r7, #0
    lsl	r1, r5, #3
    lsl	r2, r5, #5
    mov	r8, r2
    add	r5, #2
    mov	r9, r5
    movs	r3, #80
    lsl	r5, r3, #16
    mov	r6, sl
    lsl	r0, r6, #2
    add	r0, #36
    ldr	r2, .L_data_7
    add	r4, r0, r2
    add	r1, #40
    lsl	r6, r1, #16
.L_loc_17:
    asr	r0, r5, #16
    lsl	r2, r7, #1
    movs	r1, #144
    lsl	r1, r1, #2
    add	r1, r8
    add	r2, r2, r1
    lsl	r2, r2, #15
    lsr	r2, r2, #16
    asr	r1, r6, #16
    bl	F_080A80D4
    str	r0, [r4, #0]
    movs	r1, #31
    ldrh	r3, [r0, #20]
    and	r1, r3
    movs	r2, #32
    orr	r1, r2
    strh	r1, [r0, #20]
    ldr	r2, [r4, #0]
    movs	r0, #96
    ldrh	r3, [r2, #20]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #20]
    ldr	r1, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #6
    add	r0, r2, #0
    ldrh	r3, [r1, #12]
    orr	r0, r3
    strh	r0, [r1, #12]
    ldmia	r4!, {r0}
    ldr	r1, .L_data_8
    ldrh	r2, [r1, #10]
    mov	r1, sp
    strh	r2, [r1, #4]
    strh	r2, [r0, #10]
    movs	r3, #1
    add	sl, r3
    movs	r0, #128
    lsl	r0, r0, #13
    add	r5, r5, r0
    add	r7, #2
    cmp	r7, #9
    bls	.L_loc_17
    mov	r5, r9
    cmp	r5, #9
    bls	.L_loc_16
    movs	r0, #77
    movs	r6, #16
    add	r1, r6, #0
    movs	r2, #16
    bl	F_080A80D4
    ldr	r7, .L_data_7
    mov	r1, sl
    lsl	r2, r1, #2
    movs	r3, #36
    add	r3, r3, r7
    mov	r8, r3
    add	r2, r8
    str	r0, [r2, #0]
    movs	r1, #31
    ldrh	r5, [r0, #20]
    and	r1, r5
    movs	r3, #32
    orr	r1, r3
    strh	r1, [r0, #20]
    ldr	r1, [r2, #0]
    movs	r0, #96
    ldrh	r5, [r1, #20]
    and	r0, r5
    strh	r0, [r1, #20]
    ldr	r1, [r2, #0]
    movs	r4, #15
    add	r0, r4, #0
    ldrb	r3, [r1, #9]
    and	r0, r3
    movs	r5, #32
    orr	r0, r5
    strb	r0, [r1, #9]
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_8
    ldrh	r1, [r1, #12]
    mov	r9, r1
    strh	r1, [r0, #10]
    movs	r2, #1
    add	sl, r2
    movs	r0, #109
    add	r1, r6, #0
    movs	r2, #20
    bl	F_080A80D4
    mov	r3, sl
    lsl	r2, r3, #2
    add	r2, r8
    str	r0, [r2, #0]
    movs	r1, #31
    ldrh	r3, [r0, #20]
    and	r1, r3
    movs	r3, #32
    orr	r1, r3
    strh	r1, [r0, #20]
    ldr	r1, [r2, #0]
    movs	r0, #96
    ldrh	r3, [r1, #20]
    and	r0, r3
    strh	r0, [r1, #20]
    ldr	r1, [r2, #0]
    add	r0, r4, #0
    ldrb	r3, [r1, #9]
    and	r0, r3
    orr	r0, r5
    strb	r0, [r1, #9]
    ldr	r0, [r2, #0]
    mov	r1, r9
    strh	r1, [r0, #10]
    movs	r2, #1
    add	sl, r2
    movs	r0, #141
    add	r1, r6, #0
    movs	r2, #24
    bl	F_080A80D4
    mov	r3, sl
    lsl	r2, r3, #2
    add	r2, r8
    str	r0, [r2, #0]
    movs	r1, #31
    ldrh	r6, [r0, #20]
    and	r1, r6
    movs	r3, #32
    orr	r1, r3
    strh	r1, [r0, #20]
    ldr	r1, [r2, #0]
    movs	r0, #96
    ldrh	r6, [r1, #20]
    and	r0, r6
    strh	r0, [r1, #20]
    ldr	r1, [r2, #0]
    add	r0, r4, #0
    ldrb	r3, [r1, #9]
    and	r0, r3
    orr	r0, r5
    strb	r0, [r1, #9]
    ldr	r1, [r2, #0]
    ldr	r5, .L_data_8
    ldrh	r0, [r5, #8]
    strh	r0, [r1, #10]
    movs	r6, #1
    add	sl, r6
    movs	r0, #150
    movs	r1, #14
    movs	r2, #80
    bl	F_080A80D4
    mov	r1, sl
    lsl	r2, r1, #2
    add	r2, r8
    str	r0, [r2, #0]
    movs	r1, #31
    ldrh	r3, [r0, #20]
    and	r1, r3
    movs	r5, #32
    orr	r1, r5
    strh	r1, [r0, #20]
    ldr	r1, [r2, #0]
    movs	r0, #96
    ldrh	r6, [r1, #20]
    and	r0, r6
    strh	r0, [r1, #20]
    ldr	r1, [r2, #0]
    add	r3, r1, #0
    add	r0, r4, #0
    ldrb	r1, [r3, #9]
    and	r0, r1
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r3, #9]
    ldr	r0, [r2, #0]
    mov	r2, sp
    ldrh	r2, [r2, #4]
    strh	r2, [r0, #10]
    movs	r3, #1
    add	sl, r3
    movs	r0, #72
    movs	r5, #30
    mov	r9, r5
    mov	r1, r9
    movs	r2, #144
    bl	F_080A80D4
    mov	r6, sl
    lsl	r2, r6, #2
    add	r2, r8
    str	r0, [r2, #0]
    movs	r1, #31
    ldrh	r3, [r0, #20]
    and	r1, r3
    movs	r5, #32
    orr	r1, r5
    strh	r1, [r0, #20]
    ldr	r1, [r2, #0]
    movs	r0, #96
    ldrh	r6, [r1, #20]
    and	r0, r6
    strh	r0, [r1, #20]
    ldr	r1, [r2, #0]
    add	r0, r4, #0
    ldrb	r3, [r1, #9]
    and	r0, r3
    movs	r6, #64
    orr	r0, r6
    strb	r0, [r1, #9]
    ldr	r0, [r2, #0]
    ldr	r1, .L_data_8
    ldrh	r5, [r1, #4]
    strh	r5, [r0, #10]
    movs	r2, #1
    add	sl, r2
    ldr	r0, [sp, #8]
    mov	r1, r9
    movs	r2, #148
    bl	F_080A80D4
    mov	r3, sl
    lsl	r2, r3, #2
    add	r2, r8
    str	r0, [r2, #0]
    movs	r1, #31
    ldrh	r3, [r0, #20]
    and	r1, r3
    movs	r3, #32
    orr	r1, r3
    strh	r1, [r0, #20]
    ldr	r1, [r2, #0]
    movs	r0, #96
    ldrh	r3, [r1, #20]
    and	r0, r3
    strh	r0, [r1, #20]
    ldr	r1, [r2, #0]
    add	r0, r4, #0
    ldrb	r3, [r1, #9]
    and	r0, r3
    orr	r0, r6
    strb	r0, [r1, #9]
    ldr	r0, [r2, #0]
    strh	r5, [r0, #10]
    movs	r0, #1
    add	sl, r0
    ldr	r0, [sp, #12]
    mov	r1, r9
    movs	r2, #152
    bl	F_080A80D4
    mov	r1, sl
    lsl	r2, r1, #2
    add	r2, r8
    str	r0, [r2, #0]
    movs	r1, #31
    ldrh	r3, [r0, #20]
    and	r1, r3
    movs	r3, #32
    orr	r1, r3
    strh	r1, [r0, #20]
    ldr	r1, [r2, #0]
    movs	r0, #96
    ldrh	r3, [r1, #20]
    and	r0, r3
    strh	r0, [r1, #20]
    ldr	r1, [r2, #0]
    add	r0, r1, #0
    ldrb	r1, [r0, #9]
    and	r4, r1
    orr	r4, r6
    strb	r4, [r0, #9]
    ldr	r0, [r2, #0]
    strh	r5, [r0, #10]
    ldr	r0, .L_data_9
    movs	r3, #128
    lsl	r3, r3, #5
    add	r2, r3, #0
    strh	r2, [r0, #0]
    ldr	r1, .L_data_10
    ldr	r5, .L_data_11
    add	r0, r5, #0
    strh	r0, [r1, #0]
    sub	r1, #80
    ldrh	r0, [r1, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    movs	r0, #40
    strh	r0, [r7, #18]
    ldrh	r0, [r7, #16]
    add	r0, #1
    strh	r0, [r7, #16]
    b	.L_loc_56
    .hword 0x0000
.L_data_7:
    .word RoomState
.L_data_8:
    .word table_17D7178
.L_data_9:
    .word REG_BLDALPHA
.L_data_10:
    .word REG_BLDCNT
.L_data_11:
    .word 0x00002F50
.L_loc_18:
    ldr	r0, .L_data_12
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    mov	r6, r9
    ldrh	r6, [r6, #18]
    sub	r0, r6, r0
    mov	r1, r9
    strh	r0, [r1, #18]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_loc_19
    movs	r1, #0
.L_loc_19:
    mov	r2, r9
    strh	r1, [r2, #18]
    movs	r3, #18
    ldrsh	r0, [r2, r3]
    lsl	r0, r0, #4
    movs	r1, #40
    bl	Div
    ldr	r2, .L_data_13
    movs	r1, #16
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    mov	r5, r9
    movs	r6, #18
    ldrsh	r0, [r5, r6]
    cmp	r0, #0
    beq	.L_loc_20
    b	.L_loc_56
.L_loc_20:
    movs	r0, #16
    strh	r0, [r2, #0]
    ldr	r1, .L_data_14
    ldr	r2, .L_data_15
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldrh	r0, [r5, #16]
    add	r0, #1
    strh	r0, [r5, #16]
    b	.L_loc_56
.L_data_12:
    .word SaveData
.L_data_13:
    .word REG_BLDALPHA
.L_data_14:
    .word REG_BLDCNT
.L_data_15:
    .word 0x00003F3F
.L_loc_21:
    ldr	r1, .L_data_16
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_22
    ldr	r0, .L_data_17
    ldr	r1, .L_data_18
    ldr	r3, .L_data_19
    lsl	r2, r4, #2
    add	r2, r2, r3
    ldr	r2, [r2, #0]
    ldr	r3, .L_data_20
    add	r2, r2, r3
    bl	ReplaceStringInTemplate
    b	.L_loc_23
    .hword 0x0000
.L_data_16:
    .word SaveData
.L_data_17:
    .word UnkRam_0203B610
.L_data_18:
    .word str_acquired_2_5_s_7_7_card
.L_data_19:
    .word card_name_offsets_jp
.L_data_20:
    .word card_names_jp
.L_loc_22:
    ldr	r0, .L_data_21
    ldr	r1, .L_data_22
    ldr	r3, .L_data_23
    lsl	r2, r4, #2
    add	r2, r2, r3
    ldr	r2, [r2, #0]
    ldr	r3, .L_data_24
    add	r2, r2, r3
    bl	ReplaceStringInTemplate
.L_loc_23:
    ldr	r0, .L_data_21
    movs	r1, #10
    bl	F_0809DB58
    ldr	r0, .L_data_25
    movs	r1, #90
    strh	r1, [r0, #18]
    b	.L_loc_49
.L_data_21:
    .word UnkRam_0203B610
.L_data_22:
    .word str_acquired_2_5_s_7_7_card
.L_data_23:
    .word card_name_offsets
.L_data_24:
    .word card_names
.L_data_25:
    .word RoomState
.L_loc_24:
    ldr	r0, .L_data_26
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    mov	r3, r9
    ldrh	r3, [r3, #18]
    sub	r0, r3, r0
    mov	r5, r9
    strh	r0, [r5, #18]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_loc_25
    movs	r1, #0
.L_loc_25:
    mov	r6, r9
    strh	r1, [r6, #18]
    lsl	r0, r1, #16
    cmp	r0, #0
    beq	.L_loc_26
    b	.L_loc_56
.L_loc_26:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r6, #16]
    add	r0, #1
    strh	r0, [r6, #16]
    b	.L_loc_56
    .hword 0x0000   @ pad
.L_data_26:
    .word SaveData
.L_loc_27:
    movs	r0, #0
    bl	F_08004768
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_28
    b	.L_loc_56
.L_loc_28:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, .L_data_27
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, .L_data_28
    movs	r1, #90
    strh	r1, [r0, #18]
    b	.L_loc_49
    .hword 0x0000
.L_data_27:
    .word 0x0000FDFF
.L_data_28:
    .word RoomState
.L_loc_29:
    mov	r5, r9
    ldrh	r1, [r5, #18]
    movs	r6, #18
    ldrsh	r0, [r5, r6]
    cmp	r0, #0
    bgt	.L_loc_30
    b	.L_loc_41
.L_loc_30:
    ldr	r0, .L_data_29
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    sub	r0, r1, r0
    strh	r0, [r5, #18]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_loc_31
    movs	r1, #0
.L_loc_31:
    mov	r0, r9
    strh	r1, [r0, #18]
    movs	r2, #18
    ldrsh	r1, [r0, r2]
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r1, #90
    bl	Div
    movs	r1, #224
    sub	r1, r1, r0
    movs	r3, #0
    mov	sl, r3
    movs	r6, #0
    add	r5, r1, #0
    sub	r5, #40
    str	r5, [sp, #24]
    movs	r0, #64
    neg	r0, r0
    add	r0, r0, r1
    mov	ip, r0
    add	r2, r1, #0
    sub	r2, #66
    str	r2, [sp, #16]
    add	r7, r1, #0
    sub	r7, #72
    sub	r1, #50
    str	r1, [sp, #20]
    mov	r8, r9
    movs	r3, #36
.L_loc_32:
    movs	r4, #0
    add	r5, r7, #0
    movs	r1, #64
    mov	r0, r8
    add	r2, r3, r0
.L_loc_33:
    sub	r0, r4, #2
    cmp	r0, #9
    bhi	.L_loc_34
    cmp	r6, #3
    bls	.L_loc_34
    cmp	r6, #13
    bls	.L_loc_35
.L_loc_34:
    ldr	r0, [r2, #0]
    strh	r1, [r0, #0]
    ldmia	r2!, {r0}
    strh	r5, [r0, #2]
    add	r3, #4
    movs	r0, #1
    add	sl, r0
.L_loc_35:
    add	r1, #16
    add	r4, #2
    cmp	r4, #13
    bls	.L_loc_33
    add	r7, #16
    add	r6, #2
    cmp	r6, #17
    bls	.L_loc_32
    movs	r6, #0
    movs	r1, #80
    mov	r8, r1
    ldr	r1, [sp, #24]
    mov	r2, sl
    lsl	r0, r2, #2
    add	r5, r0, #0
    add	r5, #36
.L_loc_36:
    movs	r4, #0
    lsl	r0, r6, #3
    add	r7, r6, #2
    add	r6, r1, r0
    mov	r2, r8
    ldr	r0, .L_data_30
    add	r3, r5, r0
.L_loc_37:
    ldr	r0, [r3, #0]
    strh	r2, [r0, #0]
    ldmia	r3!, {r0}
    strh	r6, [r0, #2]
    add	r5, #4
    movs	r0, #1
    add	sl, r0
    add	r2, #16
    add	r4, #2
    cmp	r4, #9
    bls	.L_loc_37
    add	r6, r7, #0
    cmp	r6, #9
    bls	.L_loc_36
    mov	r2, sl
    lsl	r1, r2, #2
    mov	r3, r9
    add	r3, #36
    add	r1, r1, r3
    ldr	r2, [r1, #0]
    movs	r0, #77
    strh	r0, [r2, #0]
    ldr	r0, [r1, #0]
    mov	r5, ip
    strh	r5, [r0, #2]
    movs	r6, #1
    add	sl, r6
    mov	r1, sl
    lsl	r0, r1, #2
    add	r0, r0, r3
    ldr	r2, [r0, #0]
    movs	r1, #109
    strh	r1, [r2, #0]
    ldr	r0, [r0, #0]
    strh	r5, [r0, #2]
    add	sl, r6
    mov	r2, sl
    lsl	r0, r2, #2
    add	r0, r0, r3
    ldr	r2, [r0, #0]
    movs	r1, #141
    strh	r1, [r2, #0]
    ldr	r0, [r0, #0]
    strh	r5, [r0, #2]
    add	sl, r6
    mov	r5, sl
    lsl	r0, r5, #2
    add	r0, r0, r3
    ldr	r2, [r0, #0]
    movs	r1, #150
    strh	r1, [r2, #0]
    ldr	r0, [r0, #0]
    mov	r6, sp
    ldrh	r6, [r6, #16]
    strh	r6, [r0, #2]
    movs	r0, #1
    add	sl, r0
    mov	r1, sl
    lsl	r0, r1, #2
    add	r0, r0, r3
    ldr	r2, [r0, #0]
    movs	r1, #72
    strh	r1, [r2, #0]
    ldr	r0, [r0, #0]
    mov	r2, sp
    ldrh	r2, [r2, #20]
    strh	r2, [r0, #2]
    movs	r5, #1
    add	sl, r5
    mov	r6, sl
    lsl	r0, r6, #2
    add	r0, r0, r3
    ldr	r2, [r0, #0]
    movs	r1, #104
    strh	r1, [r2, #0]
    ldr	r0, [r0, #0]
    mov	r1, sp
    ldrh	r1, [r1, #20]
    strh	r1, [r0, #2]
    add	sl, r5
    mov	r2, sl
    lsl	r0, r2, #2
    add	r0, r0, r3
    ldr	r2, [r0, #0]
    movs	r1, #136
    strh	r1, [r2, #0]
    ldr	r0, [r0, #0]
    mov	r5, sp
    ldrh	r5, [r5, #20]
    strh	r5, [r0, #2]
    movs	r6, #1
    add	sl, r6
    movs	r4, #0
    cmp	r4, sl
    bcc	.L_loc_38
    b	.L_loc_56
.L_loc_38:
    movs	r0, #128
    lsl	r0, r0, #2
    add	r5, r0, #0
    add	r2, r3, #0
.L_loc_39:
    ldr	r1, [r2, #0]
    movs	r6, #2
    ldrsh	r0, [r1, r6]
    cmp	r0, #176
    ble	.L_loc_40
    ldrh	r0, [r1, #12]
    orr	r0, r5
    strh	r0, [r1, #12]
.L_loc_40:
    add	r2, #4
    add	r4, #1
    cmp	r4, sl
    bcc	.L_loc_39
    b	.L_loc_56
    .hword 0x0000
.L_data_29:
    .word SaveData
.L_data_30:
    .word RoomState
.L_loc_41:
    movs	r0, #0
    mov	sl, r0
    movs	r6, #0
    mov	r8, r9
    movs	r5, #36
.L_loc_42:
    movs	r4, #0
    mov	r1, r8
    add	r7, r5, r1
.L_loc_43:
    sub	r0, r4, #2
    cmp	r0, #9
    bhi	.L_loc_44
    cmp	r6, #3
    bls	.L_loc_44
    cmp	r6, #13
    bls	.L_loc_45
.L_loc_44:
    ldmia	r7!, {r0}
    bl	F_080A8164
    add	r5, #4
    movs	r2, #1
    add	sl, r2
.L_loc_45:
    add	r4, #2
    cmp	r4, #13
    bls	.L_loc_43
    add	r6, #2
    cmp	r6, #17
    bls	.L_loc_42
    movs	r6, #0
    ldr	r3, .L_data_31
    mov	r8, r3
    mov	r5, sl
    lsl	r0, r5, #2
    add	r5, r0, #0
    add	r5, #36
.L_loc_46:
    movs	r4, #0
    add	r7, r6, #2
    mov	r0, r8
    add	r6, r5, r0
.L_loc_47:
    ldmia	r6!, {r0}
    bl	F_080A8164
    add	r5, #4
    movs	r1, #1
    add	sl, r1
    add	r4, #2
    cmp	r4, #9
    bls	.L_loc_47
    add	r6, r7, #0
    cmp	r6, #9
    bls	.L_loc_46
    movs	r4, #0
    ldr	r1, .L_data_31
    mov	r2, sl
    lsl	r0, r2, #2
    add	r0, #36
    add	r5, r0, r1
.L_loc_48:
    ldmia	r5!, {r0}
    bl	F_080A8164
    add	r4, #1
    cmp	r4, #6
    bls	.L_loc_48
    movs	r3, #0
    mov	sl, r3
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, .L_data_32
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, .L_data_31
    mov	r5, sl
    strh	r5, [r0, #18]
.L_loc_49:
    ldrh	r1, [r0, #16]
    add	r1, #1
    strh	r1, [r0, #16]
    b	.L_loc_56
    .hword 0x0000
.L_data_31:
    .word RoomState
.L_data_32:
    .word 0x0000EFFF
.L_loc_50:
    ldr	r4, .L_data_33
    movs	r6, #18
    ldrsh	r0, [r4, r6]
    lsl	r0, r0, #1
    add	r1, r4, #0
    add	r1, #20
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bne	.L_loc_51
    ldrh	r0, [r4, #18]
    ldr	r1, .L_data_34
    bl	F_08001A60
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_loc_52
    ldrh	r0, [r4, #18]
    bl	F_08001958
.L_loc_51:
    ldrh	r0, [r4, #18]
    add	r0, #1
    strh	r0, [r4, #18]
.L_loc_52:
    ldr	r4, .L_data_33
    ldrh	r0, [r4, #18]
    cmp	r0, #2
    bne	.L_loc_56
    movs	r0, #0
    movs	r1, #40
    bl	F_080A2D48
    ldrh	r0, [r4, #16]
    add	r0, #1
    strh	r0, [r4, #16]
    b	.L_loc_56
.L_data_33:
    .word RoomState
.L_data_34:
    .word UnkRam_0203B610
.L_loc_53:
    movs	r0, #40
    bl	F_080A2F04
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_loc_56
.L_loc_54:
    ldr	r1, .L_data_35
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_loc_56
.L_data_35:
    .word RoomState
.L_loc_55:
    ldr	r1, .L_data_36
    ldrh	r2, [r1, #0]
    ldr	r3, .L_data_37
    add	r0, r3, #0
    and	r0, r2
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    strh	r0, [r1, #0]
    ldr	r2, .L_data_38
    ldrh	r1, [r2, #0]
    add	r0, r3, #0
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, .L_data_39
    ldrh	r2, [r1, #0]
    add	r0, r3, #0
    and	r0, r2
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    movs	r2, #2
    orr	r0, r2
    strh	r0, [r1, #0]
    add	r1, #2
    ldrh	r0, [r1, #0]
    and	r3, r0
    strh	r3, [r1, #0]
    ldrh	r0, [r1, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    add	r1, #68
    movs	r0, #16
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r2, .L_data_40
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r0, r4, #0
    movs	r1, #1
    bl	F_080E58B8
    ldr	r1, .L_data_41
    movs	r0, #0
    strh	r0, [r1, #16]
    movs	r3, #1
    str	r3, [sp, #0]
.L_loc_56:
    ldr	r0, [sp, #0]
    add	sp, #32
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_data_36:
    .word REG_BG0CNT
.L_data_37:
    .word ShopState_unk_76_2_MASK
.L_data_38:
    .word REG_BG1CNT
.L_data_39:
    .word REG_BG2CNT
.L_data_40:
    .word 0x00003F3F
.L_data_41:
    .word RoomState
