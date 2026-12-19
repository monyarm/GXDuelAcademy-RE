.file "_F_0808E630.S"
.thumb
F_0808E630:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
.L_loop:
    lsr	r0, r0, #16
    mov	r9, r0
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    ldr	r0, =str_miss
    mov	r8, r0
    cmp	r2, #0
    beq	.L_skip
    movs	r1, #10
    neg	r1, r1
    add	r8, r1
.L_skip:
    ldr	r0, =DuelState
    ldrb	r1, [r0, #14]
    add	r5, r0, #0
    cmp	r1, #5
    bls	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r0, =UnkRam_020214E0
    ldrh	r0, [r0, #0]
    lsr	r6, r0, #15
    bl	ClearScreenFade
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
    ldr	r7, =DuelFieldState
    movs	r0, #64
    movs	r2, #0
    mov	sl, r2
    ldrh	r3, [r7, #4]
    orr	r0, r3
    strh	r0, [r7, #4]
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_duel_coin
    movs	r2, #16
    movs	r3, #10
    bl	F_080E3D74
    ldr	r0, =OBJ_PLTT + 0xE0
    ldr	r1, =ui_duel_coin_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r4, r7, #0
    add	r4, #76
    ldr	r1, =ui_duel_coin_layout
    ldr	r2, =UnkRam_02000007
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
    ldr	r2, =TextState
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    and	r1, r5
    sub	r0, #76
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, =font_desc_glyphs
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
    ldr	r2, =0x00002003
    cmp	r6, #0
    bne	.L_skip_4
    add	r2, #5
.L_skip_4:
    add	r0, r4, #0
    movs	r1, #1
    mov	r3, r8
    bl	F_080E03B8
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #15
    mov	r3, r8
    bl	F_080E03B8
    ldr	r0, =OBJ_VRAM + 0x4200
    movs	r1, #0
    bl	F_080E0EA4
    mov	r0, sl
    strh	r0, [r7, #6]
    strh	r0, [r7, #10]
    movs	r0, #4
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_5
    movs	r0, #7
.L_skip_5:
    strh	r0, [r7, #12]
    ldr	r1, =DuelState
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #6]
    add	r1, #1
    strh	r1, [r0, #6]
    ldr	r0, =REG_BLDY
    strh	r1, [r0, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #7
    bhi	.L_skip_7
    b	.L_skip_3
.L_skip_7:
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
    movs	r0, #29
    bl	PlaySfx
    b	.L_skip_3
    .ltorg
.L_case_3:
    ldr	r1, =sine_table
    ldr	r6, =DuelFieldState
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
    bge	.L_skip_8
    add	r1, #255
.L_skip_8:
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
    bhi	.L_skip_9
    b	.L_skip_3
.L_skip_9:
    movs	r0, #0
    strh	r0, [r6, #10]
    ldrb	r0, [r5, #15]
    add	r0, #1
    strb	r0, [r5, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #1
    bhi	.L_skip_10
    b	.L_skip_3
.L_skip_10:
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
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r1, =0x00580068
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
    bcc	.L_skip_3
    ldr	r0, =0x0048005C
    movs	r4, #129
    lsl	r4, r4, #7
    movs	r2, #132
    lsl	r2, r2, #2
    add	r1, r4, #0
    bl	AddOamEntry
    ldr	r0, =0x0048007C
    movs	r2, #133
    lsl	r2, r2, #2
    add	r1, r4, #0
    bl	AddOamEntry
    cmp	r6, #0
    bne	.L_skip_11
    ldr	r1, =DuelState
    b	.L_skip_6
    .ltorg
.L_skip_11:
    cmp	r5, #0
    bne	.L_skip_3
    ldr	r1, =DuelState
    b	.L_skip_6
    .ltorg
.L_case_5:
    ldr	r0, =0x0048005C
    movs	r4, #129
    lsl	r4, r4, #7
    movs	r2, #132
    lsl	r2, r2, #2
    add	r1, r4, #0
    bl	AddOamEntry
    ldr	r0, =0x0048007C
    movs	r2, #133
    lsl	r2, r2, #2
    add	r1, r4, #0
    bl	AddOamEntry
    ldr	r0, =DuelFieldState + 0x4C
    ldr	r1, =0x00580068
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    ldr	r1, =DuelState
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #32
    bls	.L_skip_3
.L_skip_6:
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_3
    .ltorg
.L_case_6:
    ldr	r4, =DuelFieldState
    ldrh	r0, [r4, #6]
    sub	r0, #1
    strh	r0, [r4, #6]
    ldr	r1, =REG_BLDY
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    bl	ClearScreenFade
    ldr	r0, =0x0000FFBF
    ldrh	r1, [r4, #4]
    and	r0, r1
    strh	r0, [r4, #4]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
