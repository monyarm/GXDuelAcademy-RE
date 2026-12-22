.file "_F_0808E964.S"
.thumb
.balign 4
F_0808E964:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #0]
    ldr	r0, .L_data_1
    ldrb	r1, [r0, #14]
    add	r2, r0, #0
    cmp	r1, #5
    bls	.L_loc_2
    b	.L_loc_33
.L_loc_2:
    lsl	r0, r1, #2
    ldr	r1, .L_data_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_1:
    .word DuelState
.L_data_2:
    .word .L_data_3
.L_data_3:
    .word .L_loc_3
    .word .L_loc_6
    .word .L_loc_8
    .word .L_loc_16
    .word .L_loc_26
    .word .L_loc_32
.L_loc_3:
    ldr	r0, .L_data_4
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #15
    mov	r9, r0
    bl	ClearScreenFade
    ldr	r1, .L_data_5
    movs	r0, #206
    strh	r0, [r1, #0]
    ldr	r7, .L_data_6
    movs	r0, #64
    movs	r1, #0
    mov	sl, r1
    ldrh	r2, [r7, #4]
    orr	r0, r2
    strh	r0, [r7, #4]
    ldr	r0, .L_data_7
    ldr	r1, .L_data_8
    movs	r2, #16
    movs	r3, #10
    bl	F_080E3D74
    ldr	r0, .L_data_9
    ldr	r1, .L_data_10
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r5, r7, #0
    add	r5, #76
    ldr	r6, .L_data_11
    ldr	r3, .L_data_12
    mov	r8, r3
    add	r0, r5, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    add	r4, r7, #0
    add	r4, #56
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r6, #1
    ldrb	r0, [r5, #19]
    orr	r0, r6
    strb	r0, [r5, #19]
    ldrb	r0, [r4, #19]
    orr	r0, r6
    strb	r0, [r4, #19]
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    movs	r0, #8
    movs	r1, #4
    bl	F_080DEE70
    ldr	r2, .L_data_13
    ldr	r0, .L_data_14
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    and	r1, r6
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, .L_data_15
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
    ldr	r5, .L_data_16
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #64
    sub	r0, r4, r0
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    strh	r0, [r7, #10]
    add	r6, r5, #0
    add	r6, #8
    add	r0, r6, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    strh	r4, [r7, #12]
    ldrh	r0, [r7, #10]
    ldr	r2, .L_data_17
    mov	r1, r9
    cmp	r1, #0
    bne	.L_loc_4
    add	r2, #5
.L_loc_4:
    movs	r1, #1
    add	r3, r5, #0
    bl	F_080E03B8
    ldrh	r0, [r7, #10]
    movs	r1, #1
    movs	r2, #15
    add	r3, r5, #0
    bl	F_080E03B8
    ldrh	r0, [r7, #12]
    ldr	r2, .L_data_17
    mov	r3, r9
    cmp	r3, #0
    bne	.L_loc_5
    add	r2, #5
.L_loc_5:
    movs	r1, #17
    add	r3, r6, #0
    bl	F_080E03B8
    ldrh	r0, [r7, #12]
    movs	r1, #17
    movs	r2, #15
    add	r3, r6, #0
    bl	F_080E03B8
    ldr	r0, .L_data_18
    movs	r1, #0
    bl	F_080E0EA4
    movs	r0, #0
    strh	r0, [r7, #6]
    strh	r0, [r7, #10]
    ldr	r0, .L_data_19
    strh	r0, [r7, #12]
    ldr	r1, .L_data_20
    b	.L_loc_31
    .hword 0x0000
.L_data_4:
    .word UnkRam_020214E0
.L_data_5:
    .word REG_BLDCNT
.L_data_6:
    .word DuelFieldState
.L_data_7:
    .word 0x06014000
.L_data_8:
    .word ui_duel_coin
.L_data_9:
    .word 0x050002E0
.L_data_10:
    .word ui_duel_coin_pal
.L_data_11:
    .word ui_duel_coin_layout
.L_data_12:
    .word UnkRam_02000007
.L_data_13:
    .word TextState
.L_data_14:
    .word SaveData
.L_data_15:
    .word font_desc_glyphs
.L_data_16:
    .word str_heads
.L_data_17:
    .word 0x00002003
.L_data_18:
    .word 0x06014200
.L_data_19:
    .word 0x00000407
.L_data_20:
    .word DuelState
.L_loc_6:
    ldr	r0, .L_data_21
    ldrh	r1, [r0, #6]
    add	r1, #1
    strh	r1, [r0, #6]
    ldr	r0, .L_data_22
    strh	r1, [r0, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #7
    bhi	.L_loc_7
    b	.L_loc_33
.L_loc_7:
    ldrb	r0, [r2, #14]
    add	r0, #1
    strb	r0, [r2, #14]
    movs	r0, #29
    bl	PlaySfx
    b	.L_loc_33
.L_data_21:
    .word DuelFieldState
.L_data_22:
    .word REG_BLDY
.L_loc_8:
    ldr	r1, .L_data_23
    ldr	r4, .L_data_24
    movs	r0, #127
    ldrh	r3, [r4, #10]
    and	r0, r3
    lsl	r0, r0, #1
    add	r0, r0, r1
    movs	r3, #0
    ldrsh	r1, [r0, r3]
    movs	r0, #80
    ldrb	r2, [r2, #15]
    asr	r0, r2
    mul	r0, r1
    cmp	r0, #0
    bge	.L_loc_9
    add	r0, #255
.L_loc_9:
    lsl	r0, r0, #8
    lsr	r5, r0, #16
    add	r0, r4, #0
    add	r0, #76
    bl	ObjAnimeUpdate
    add	r0, r4, #0
    add	r0, #56
    bl	ObjAnimeUpdate
    movs	r7, #0
    cmp	r7, r8
    bge	.L_loc_13
    mov	r6, r8
    add	r6, #1
    movs	r0, #150
    lsl	r0, r0, #2
    sub	r0, r0, r5
    lsl	r5, r0, #16
.L_loc_10:
    ldr	r0, [sp, #0]
    asr	r0, r7
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_11
    movs	r0, #240
    add	r1, r6, #0
    bl	__divsi3
    add	r4, r7, #1
    add	r1, r0, #0
    mul	r1, r4
    sub	r1, #16
    orr	r1, r5
    ldr	r0, .L_data_25
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_loc_12
.L_data_23:
    .word sine_table
.L_data_24:
    .word DuelFieldState
.L_data_25:
    .word 0x020281AC
.L_loc_11:
    movs	r0, #240
    add	r1, r6, #0
    bl	__divsi3
    add	r4, r7, #1
    add	r1, r0, #0
    mul	r1, r4
    sub	r1, #16
    orr	r1, r5
    ldr	r0, .L_data_26
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_loc_12:
    add	r7, r4, #0
    cmp	r7, r8
    blt	.L_loc_10
.L_loc_13:
    ldr	r4, .L_data_27
    ldrh	r0, [r4, #10]
    add	r0, #3
    strh	r0, [r4, #10]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #64
    bhi	.L_loc_14
    b	.L_loc_33
.L_loc_14:
    movs	r0, #0
    strh	r0, [r4, #10]
    ldr	r5, .L_data_28
    ldrb	r0, [r5, #15]
    add	r0, #1
    strb	r0, [r5, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #1
    bhi	.L_loc_15
    b	.L_loc_33
.L_loc_15:
    add	r0, r4, #0
    add	r0, #76
    movs	r1, #1
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r0, r4, #0
    add	r0, #56
    movs	r1, #2
    movs	r2, #0
    bl	ObjAnimeSetAnim
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
    b	.L_loc_33
    .hword 0x0000
.L_data_26:
    .word 0x02028198
.L_data_27:
    .word DuelFieldState
.L_data_28:
    .word DuelState
.L_loc_16:
    movs	r7, #0
    cmp	r7, r8
    bge	.L_loc_20
    mov	r5, r8
    add	r5, #1
    movs	r6, #176
    lsl	r6, r6, #15
.L_loc_17:
    ldr	r0, [sp, #0]
    asr	r0, r7
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_18
    movs	r0, #240
    add	r1, r5, #0
    bl	__divsi3
    add	r4, r7, #1
    add	r1, r0, #0
    mul	r1, r4
    sub	r1, #16
    orr	r1, r6
    ldr	r0, .L_data_29
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_loc_19
.L_data_29:
    .word 0x020281AC
.L_loc_18:
    movs	r0, #240
    add	r1, r5, #0
    bl	__divsi3
    add	r4, r7, #1
    add	r1, r0, #0
    mul	r1, r4
    sub	r1, #16
    orr	r1, r6
    ldr	r0, .L_data_30
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_loc_19:
    add	r7, r4, #0
    cmp	r7, r8
    blt	.L_loc_17
.L_loc_20:
    ldr	r4, .L_data_31
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #4]
    add	r5, r4, #0
    sub	r5, #76
    sub	r1, r4, #7
    ldrh	r2, [r5, #12]
    lsr	r0, r2, #8
    ldrb	r1, [r1, #0]
    cmp	r1, r0
    bcs	.L_loc_21
    add	r0, r4, #0
    sub	r0, #20
    bl	ObjAnimeUpdate
.L_loc_21:
    ldrb	r4, [r4, #13]
    ldrb	r5, [r5, #12]
    cmp	r4, r5
    bcs	.L_loc_22
    b	.L_loc_33
.L_loc_22:
    movs	r7, #0
    cmp	r7, r8
    bge	.L_loc_24
    mov	r1, r8
    add	r1, #1
    movs	r0, #240
    bl	__divsi3
    str	r0, [sp, #8]
    movs	r3, #144
    lsl	r3, r3, #15
    mov	sl, r3
    movs	r0, #129
    lsl	r0, r0, #7
    mov	r9, r0
.L_loc_23:
    add	r6, r7, #1
    ldr	r1, [sp, #8]
    add	r5, r1, #0
    mul	r5, r6
    add	r0, r5, #0
    sub	r0, #32
    mov	r2, sl
    orr	r0, r2
    ldr	r4, [sp, #0]
    asr	r4, r7
    movs	r1, #1
    and	r4, r1
    lsl	r4, r4, #6
    movs	r3, #132
    lsl	r3, r3, #2
    add	r1, r3, #0
    add	r2, r4, #0
    orr	r2, r1
    mov	r1, r9
    bl	AddOamEntry
    mov	r0, sl
    orr	r5, r0
    movs	r1, #133
    lsl	r1, r1, #2
    add	r0, r1, #0
    orr	r4, r0
    add	r0, r5, #0
    mov	r1, r9
    add	r2, r4, #0
    bl	AddOamEntry
    add	r7, r6, #0
    cmp	r7, r8
    blt	.L_loc_23
.L_loc_24:
    ldr	r2, [sp, #4]
    cmp	r2, #0
    beq	.L_loc_25
    b	.L_loc_33
.L_loc_25:
    ldr	r1, .L_data_32
    b	.L_loc_31
    .hword 0x0000
.L_data_30:
    .word 0x02028198
.L_data_31:
    .word 0x020281AC
.L_data_32:
    .word DuelState
.L_loc_26:
    movs	r7, #0
    cmp	r7, r8
    bge	.L_loc_30
    mov	r1, r8
    add	r1, #1
    movs	r0, #240
    bl	__divsi3
    str	r0, [sp, #12]
    movs	r3, #144
    lsl	r3, r3, #15
    mov	sl, r3
    movs	r0, #129
    lsl	r0, r0, #7
    mov	r9, r0
.L_loc_27:
    add	r6, r7, #1
    ldr	r1, [sp, #12]
    add	r3, r1, #0
    mul	r3, r6
    add	r0, r3, #0
    sub	r0, #32
    mov	r2, sl
    orr	r0, r2
    ldr	r5, [sp, #0]
    asr	r5, r7
    movs	r1, #1
    and	r5, r1
    lsl	r4, r5, #6
    movs	r2, #132
    lsl	r2, r2, #2
    add	r1, r2, #0
    add	r2, r4, #0
    orr	r2, r1
    mov	r1, r9
    str	r3, [sp, #16]
    bl	AddOamEntry
    ldr	r3, [sp, #16]
    add	r0, r3, #0
    mov	r1, sl
    orr	r0, r1
    movs	r2, #133
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r4, r1
    mov	r1, r9
    add	r2, r4, #0
    bl	AddOamEntry
    add	r4, r6, #0
    ldr	r3, [sp, #16]
    cmp	r5, #0
    bne	.L_loc_28
    add	r1, r3, #0
    sub	r1, #16
    movs	r0, #176
    lsl	r0, r0, #15
    orr	r1, r0
    ldr	r0, .L_data_33
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_loc_29
.L_data_33:
    .word 0x020281AC
.L_loc_28:
    add	r1, r3, #0
    sub	r1, #16
    movs	r0, #176
    lsl	r0, r0, #15
    orr	r1, r0
    ldr	r0, .L_data_34
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_loc_29:
    add	r7, r4, #0
    cmp	r7, r8
    blt	.L_loc_27
.L_loc_30:
    ldr	r1, .L_data_35
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #32
    bls	.L_loc_33
.L_loc_31:
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_loc_33
    .hword 0x0000
.L_data_34:
    .word 0x02028198
.L_data_35:
    .word DuelState
.L_loc_32:
    ldr	r4, .L_data_36
    ldrh	r0, [r4, #6]
    sub	r0, #1
    strh	r0, [r4, #6]
    ldr	r1, .L_data_37
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_33
    bl	ClearScreenFade
    ldr	r0, .L_data_38
    ldrh	r3, [r4, #4]
    and	r0, r3
    strh	r0, [r4, #4]
    movs	r0, #1
    b	.L_loc_34
    .hword 0x0000
.L_data_36:
    .word DuelFieldState
.L_data_37:
    .word REG_BLDY
.L_data_38:
    .word 0x0000FFBF
.L_loc_33:
    movs	r0, #0
.L_loc_34:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
