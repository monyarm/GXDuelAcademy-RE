.file "_F_080C84A0.S"
.thumb
.balign 4
F_080C84A0:
    push	{r4, r5, r6, lr}
    ldr	r4, .L_data_1
    ldrb	r0, [r4, #1]
    cmp	r0, #3
    beq	.L_loc_2
    bl	F_080C6EF8
.L_loc_2:
    ldrb	r0, [r4, #1]
    cmp	r0, #4
    bls	.L_loc_3
    b	.L_loc_17
.L_loc_3:
    lsl	r0, r0, #2
    ldr	r1, .L_data_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word UnkRam_02019D70
.L_data_2:
    .word .L_data_3
.L_data_3:
    .word .L_loc_4
    .word .L_loc_10
    .word .L_loc_14
    .word .L_loc_15
    .word .L_loc_16
.L_loc_4:
    ldr	r6, .L_data_4
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r6, #8]
    and	r1, r2
    strb	r1, [r6, #8]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_5
    ldr	r1, .L_data_5
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_11
    b	.L_loc_9
.L_data_4:
    .word UnkRam_02019D70
.L_data_5:
    .word SysState
.L_loc_5:
    movs	r0, #8
    and	r1, r0
    cmp	r1, #0
    beq	.L_loc_8
.L_loc_6:
    ldr	r1, .L_data_6
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_11
.L_loc_7:
    movs	r0, #2
    bl	PlaySfx
    b	.L_loc_17
    .hword 0x0000   @ pad
.L_data_6:
    .word SysState
.L_loc_8:
    movs	r0, #23
    movs	r1, #4
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    ldr	r1, .L_data_7
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    ldr	r2, .L_data_8
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r1, #4]
    ldr	r5, .L_data_9
    ldr	r4, .L_data_10
    movs	r0, #2
    movs	r1, #5
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #5
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, .L_data_11
    add	r4, r4, r0
    movs	r0, #2
    movs	r1, #21
    add	r2, r5, #0
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #21
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, .L_data_12
    movs	r1, #0
    bl	F_080E0EA4
.L_loc_9:
    ldrb	r0, [r6, #1]
    add	r0, #1
    strb	r0, [r6, #1]
    b	.L_loc_11
    .hword 0x0000
.L_data_7:
    .word TextState
.L_data_8:
    .word font_desc_glyphs
.L_data_9:
    .word 0x00002008
.L_data_10:
    .word str_card_details
.L_data_11:
    .word 0x00000D68
.L_data_12:
    .word 0x06010C00
.L_loc_10:
    ldr	r4, .L_data_13
    ldrb	r2, [r4, #8]
    movs	r0, #2
    and	r0, r2
    cmp	r0, #0
    bne	.L_loc_6
    ldr	r0, .L_data_14
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #192
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_12
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    bic	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #8]
    movs	r0, #0
    bl	PlaySfx
.L_loc_11:
    movs	r0, #0
    b	.L_loc_18
    .hword 0x0000
.L_data_13:
    .word UnkRam_02019D70
.L_data_14:
    .word SysState
.L_loc_12:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_11
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_loc_13
    cmp	r0, #1
    beq	.L_loc_7
    b	.L_loc_11
.L_loc_13:
    ldrh	r0, [r4, #4]
    ldr	r2, .L_data_15
    ldr	r3, .L_data_16
    movs	r1, #0
    bl	F_08003B5C
    movs	r0, #1
    bl	PlaySfx
    ldrb	r0, [r4, #1]
    add	r0, #1
    strb	r0, [r4, #1]
    b	.L_loc_11
.L_data_15:
    .word UnkRam_0203B0C0
.L_data_16:
    .word ScreenWork
.L_loc_14:
    ldr	r0, .L_data_17
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #0
    beq	.L_loc_11
    bl	BgResetOffsets
    ldr	r1, .L_data_18
    ldrb	r0, [r1, #1]
    add	r0, #1
    strb	r0, [r1, #1]
    b	.L_loc_11
.L_data_17:
    .word SaveData
.L_data_18:
    .word UnkRam_02019D70
.L_loc_15:
    bl	F_08003BDC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loc_11
    movs	r0, #1
    bl	F_080C7AA4
    ldr	r1, .L_data_19
    ldrb	r0, [r1, #1]
    add	r0, #1
    strb	r0, [r1, #1]
    b	.L_loc_11
    .hword 0x0000   @ pad
.L_data_19:
    .word UnkRam_02019D70
.L_loc_16:
    ldr	r0, .L_data_20
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    beq	.L_loc_11
    ldr	r1, .L_data_21
    movs	r0, #1
    strb	r0, [r1, #1]
    b	.L_loc_11
    .hword 0x0000
.L_data_20:
    .word SaveData
.L_data_21:
    .word UnkRam_02019D70
.L_loc_17:
    movs	r0, #1
.L_loc_18:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
