.file "_F_0808E630.S"
.thumb
.balign 4
F_0808E630:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    ldr	r0, .L_data_1
    mov	r8, r0
    cmp	r2, #0
    beq	.L_loc_2
    movs	r1, #10
    neg	r1, r1
    add	r8, r1
.L_loc_2:
    ldr	r0, .L_data_2
    ldrb	r1, [r0, #14]
    add	r5, r0, #0
    cmp	r1, #5
    bls	.L_loc_3
    b	.L_loc_18
.L_loc_3:
    lsl	r0, r1, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_1:
    .word str_miss
.L_data_2:
    .word DuelState
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_4
    .word .L_loc_7
    .word .L_loc_9
    .word .L_loc_13
    .word .L_loc_15
    .word .L_loc_17
.L_loc_4:
    ldr	r0, .L_data_5
    ldrh	r0, [r0, #0]
    lsr	r6, r0, #15
    bl	ClearScreenFade
    ldr	r1, .L_data_6
    movs	r0, #206
    strh	r0, [r1, #0]
    ldr	r7, .L_data_7
    movs	r0, #64
    movs	r2, #0
    mov	sl, r2
    ldrh	r3, [r7, #4]
    orr	r0, r3
    strh	r0, [r7, #4]
    ldr	r0, .L_data_8
    ldr	r1, .L_data_9
    movs	r2, #16
    movs	r3, #10
    bl	F_080E3D74
    ldr	r0, .L_data_10
    ldr	r1, .L_data_11
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r4, r7, #0
    add	r4, #76
    ldr	r1, .L_data_12
    ldr	r2, .L_data_13
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r5, #1
    ldrb	r0, [r4, #19]
    orr	r0, r5
    strb	r0, [r4, #19]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    movs	r0, #8
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, .L_data_14
    ldr	r0, .L_data_15
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    and	r1, r5
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, .L_data_16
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
    mov	r0, r8
    bl	GetTextWidth
    add	r4, r0, #0
    movs	r0, #64
    sub	r0, r0, r4
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r4, r0, #1
    ldr	r2, .L_data_17
    cmp	r6, #0
    bne	.L_loc_5
    add	r2, #5
.L_loc_5:
    add	r0, r4, #0
    movs	r1, #1
    mov	r3, r8
    bl	F_080E03B8
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #15
    mov	r3, r8
    bl	F_080E03B8
    ldr	r0, .L_data_18
    movs	r1, #0
    bl	F_080E0EA4
    mov	r0, sl
    strh	r0, [r7, #6]
    strh	r0, [r7, #10]
    movs	r0, #4
    mov	r1, r9
    cmp	r1, #0
    beq	.L_loc_6
    movs	r0, #7
.L_loc_6:
    strh	r0, [r7, #12]
    ldr	r1, .L_data_19
    b	.L_loc_16
    .hword 0x0000
.L_data_5:
    .word UnkRam_020214E0
.L_data_6:
    .word REG_BLDCNT
.L_data_7:
    .word DuelFieldState
.L_data_8:
    .word 0x06014000
.L_data_9:
    .word ui_duel_coin
.L_data_10:
    .word 0x050002E0
.L_data_11:
    .word ui_duel_coin_pal
.L_data_12:
    .word ui_duel_coin_layout
.L_data_13:
    .word UnkRam_02000007
.L_data_14:
    .word TextState
.L_data_15:
    .word SaveData
.L_data_16:
    .word font_desc_glyphs
.L_data_17:
    .word 0x00002003
.L_data_18:
    .word 0x06014200
.L_data_19:
    .word DuelState
.L_loc_7:
    ldr	r0, .L_data_20
    ldrh	r1, [r0, #6]
    add	r1, #1
    strh	r1, [r0, #6]
    ldr	r0, .L_data_21
    strh	r1, [r0, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #7
    bhi	.L_loc_8
    b	.L_loc_18
.L_loc_8:
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
    movs	r0, #29
    bl	PlaySfx
    b	.L_loc_18
.L_data_20:
    .word DuelFieldState
.L_data_21:
    .word REG_BLDY
.L_loc_9:
    ldr	r1, .L_data_22
    ldr	r6, .L_data_23
    movs	r0, #127
    ldrh	r2, [r6, #10]
    and	r0, r2
    lsl	r0, r0, #1
    add	r0, r0, r1
    movs	r3, #0
    ldrsh	r1, [r0, r3]
    movs	r0, #80
    ldrb	r2, [r5, #15]
    asr	r0, r2
    mul	r1, r0
    cmp	r1, #0
    bge	.L_loc_10
    add	r1, #255
.L_loc_10:
    lsl	r4, r1, #8
    lsr	r4, r4, #16
    add	r7, r6, #0
    add	r7, #76
    add	r0, r7, #0
    bl	ObjAnimeUpdate
    movs	r1, #150
    lsl	r1, r1, #2
    sub	r1, r1, r4
    lsl	r1, r1, #16
    movs	r0, #104
    orr	r1, r0
    add	r0, r7, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    ldrh	r0, [r6, #10]
    add	r0, #3
    strh	r0, [r6, #10]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #64
    bhi	.L_loc_11
    b	.L_loc_18
.L_loc_11:
    movs	r0, #0
    strh	r0, [r6, #10]
    ldrb	r0, [r5, #15]
    add	r0, #1
    strb	r0, [r5, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #1
    bhi	.L_loc_12
    b	.L_loc_18
.L_loc_12:
    movs	r1, #2
    mov	r3, r9
    sub	r1, r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r7, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
    b	.L_loc_18
    .hword 0x0000
.L_data_22:
    .word sine_table
.L_data_23:
    .word DuelFieldState
.L_loc_13:
    ldr	r4, .L_data_24
    ldr	r1, .L_data_25
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r0, r4, #0
    sub	r0, #76
    ldrb	r4, [r4, #13]
    ldrh	r0, [r0, #12]
    cmp	r4, r0
    bcc	.L_loc_18
    ldr	r0, .L_data_26
    movs	r4, #129
    lsl	r4, r4, #7
    movs	r2, #132
    lsl	r2, r2, #2
    add	r1, r4, #0
    bl	AddOamEntry
    ldr	r0, .L_data_27
    movs	r2, #133
    lsl	r2, r2, #2
    add	r1, r4, #0
    bl	AddOamEntry
    cmp	r6, #0
    bne	.L_loc_14
    ldr	r1, .L_data_28
    b	.L_loc_16
.L_data_24:
    .word 0x020281AC
.L_data_25:
    .word 0x00580068
.L_data_26:
    .word 0x0048005C
.L_data_27:
    .word 0x0048007C
.L_data_28:
    .word DuelState
.L_loc_14:
    cmp	r5, #0
    bne	.L_loc_18
    ldr	r1, .L_data_29
    b	.L_loc_16
.L_data_29:
    .word DuelState
.L_loc_15:
    ldr	r0, .L_data_30
    movs	r4, #129
    lsl	r4, r4, #7
    movs	r2, #132
    lsl	r2, r2, #2
    add	r1, r4, #0
    bl	AddOamEntry
    ldr	r0, .L_data_31
    movs	r2, #133
    lsl	r2, r2, #2
    add	r1, r4, #0
    bl	AddOamEntry
    ldr	r0, .L_data_32
    ldr	r1, .L_data_33
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    ldr	r1, .L_data_34
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #32
    bls	.L_loc_18
.L_loc_16:
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_loc_18
.L_data_30:
    .word 0x0048005C
.L_data_31:
    .word 0x0048007C
.L_data_32:
    .word 0x020281AC
.L_data_33:
    .word 0x00580068
.L_data_34:
    .word DuelState
.L_loc_17:
    ldr	r4, .L_data_35
    ldrh	r0, [r4, #6]
    sub	r0, #1
    strh	r0, [r4, #6]
    ldr	r1, .L_data_36
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_18
    bl	ClearScreenFade
    ldr	r0, .L_data_37
    ldrh	r1, [r4, #4]
    and	r0, r1
    strh	r0, [r4, #4]
    movs	r0, #1
    b	.L_loc_19
    .hword 0x0000
.L_data_35:
    .word DuelFieldState
.L_data_36:
    .word REG_BLDY
.L_data_37:
    .word 0x0000FFBF
.L_loc_18:
    movs	r0, #0
.L_loc_19:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
