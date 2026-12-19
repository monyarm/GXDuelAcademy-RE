.file "_F_0808E964.S"
.thumb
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
    ldr	r0, =DuelState
    ldrb	r1, [r0, #14]
    add	r2, r0, #0
    cmp	r1, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
    lsr	r0, r0, #15
    mov	r9, r0
    bl	ClearScreenFade
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
    ldr	r7, =DuelFieldState
    movs	r0, #64
    movs	r1, #0
    mov	sl, r1
    ldrh	r2, [r7, #4]
    orr	r0, r2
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
    add	r5, r7, #0
    add	r5, #76
    ldr	r6, =ui_duel_coin_layout
    ldr	r3, =UnkRam_02000007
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
    ldr	r2, =TextState
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    and	r1, r6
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
    ldr	r5, =str_heads
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #64
    sub	r0, r4, r0
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    strh	r0, [r7, #10]
    add	r6, r5, #6
    add	r0, r6, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    strh	r4, [r7, #12]
    ldrh	r0, [r7, #10]
    ldr	r2, =0x00002003
    mov	r1, r9
    cmp	r1, #0
    bne	.L_skip_3
    add	r2, #5
.L_skip_3:
    movs	r1, #1
    add	r3, r5, #0
    bl	F_080E03B8
    ldrh	r0, [r7, #10]
    movs	r1, #1
    movs	r2, #15
    add	r3, r5, #0
    bl	F_080E03B8
    ldrh	r0, [r7, #12]
    ldr	r2, =0x00002003
    mov	r3, r9
    cmp	r3, #0
    bne	.L_skip_4
    add	r2, #5
.L_skip_4:
    movs	r1, #17
    add	r3, r6, #0
    bl	F_080E03B8
    ldrh	r0, [r7, #12]
    movs	r1, #17
    movs	r2, #15
    add	r3, r6, #0
    bl	F_080E03B8
    ldr	r0, =OBJ_VRAM + 0x4200
    movs	r1, #0
    bl	F_080E0EA4
    movs	r0, #0
    strh	r0, [r7, #6]
    strh	r0, [r7, #10]
    ldr	r0, =0x00000407
    strh	r0, [r7, #12]
    ldr	r1, =DuelState
    b	.L_skip_5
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
    bhi	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldrb	r0, [r2, #14]
    add	r0, #1
    strb	r0, [r2, #14]
    movs	r0, #29
    bl	PlaySfx
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r1, =sine_table
    ldr	r4, =DuelFieldState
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
    bge	.L_skip_7
    add	r0, #255
.L_skip_7:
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
    bge	.L_skip_8
    mov	r6, r8
    add	r6, #1
    movs	r0, #150
    lsl	r0, r0, #2
    sub	r0, r0, r5
    lsl	r5, r0, #16
.L_loop:
    ldr	r0, [sp, #0]
    asr	r0, r7
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #240
    add	r1, r6, #0
    bl	__divsi3
    add	r4, r7, #1
    add	r1, r0, #0
    mul	r1, r4
    sub	r1, #16
    orr	r1, r5
    ldr	r0, =DuelFieldState + 0x4C
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_skip_10
    .ltorg
.L_skip_9:
    movs	r0, #240
    add	r1, r6, #0
    bl	__divsi3
    add	r4, r7, #1
    add	r1, r0, #0
    mul	r1, r4
    sub	r1, #16
    orr	r1, r5
    ldr	r0, =DuelFieldState + 0x38
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_skip_10:
    add	r7, r4, #0
    cmp	r7, r8
    blt	.L_loop
.L_skip_8:
    ldr	r4, =DuelFieldState
    ldrh	r0, [r4, #10]
    add	r0, #3
    strh	r0, [r4, #10]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #64
    bhi	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    movs	r0, #0
    strh	r0, [r4, #10]
    ldr	r5, =DuelState
    ldrb	r0, [r5, #15]
    add	r0, #1
    strb	r0, [r5, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #1
    bhi	.L_skip_12
    b	.L_skip_2
.L_skip_12:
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
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r7, #0
    cmp	r7, r8
    bge	.L_skip_13
    mov	r5, r8
    add	r5, #1
    movs	r6, #176
    lsl	r6, r6, #15
.L_loop_2:
    ldr	r0, [sp, #0]
    asr	r0, r7
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    movs	r0, #240
    add	r1, r5, #0
    bl	__divsi3
    add	r4, r7, #1
    add	r1, r0, #0
    mul	r1, r4
    sub	r1, #16
    orr	r1, r6
    ldr	r0, =DuelFieldState + 0x4C
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_skip_15
    .ltorg
.L_skip_14:
    movs	r0, #240
    add	r1, r5, #0
    bl	__divsi3
    add	r4, r7, #1
    add	r1, r0, #0
    mul	r1, r4
    sub	r1, #16
    orr	r1, r6
    ldr	r0, =DuelFieldState + 0x38
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_skip_15:
    add	r7, r4, #0
    cmp	r7, r8
    blt	.L_loop_2
.L_skip_13:
    ldr	r4, =DuelFieldState + 0x4C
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
    bcs	.L_skip_16
    add	r0, r4, #0
    sub	r0, #20
    bl	ObjAnimeUpdate
.L_skip_16:
    ldrb	r4, [r4, #13]
    ldrb	r5, [r5, #12]
    cmp	r4, r5
    bcs	.L_skip_17
    b	.L_skip_2
.L_skip_17:
    movs	r7, #0
    cmp	r7, r8
    bge	.L_skip_18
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
.L_loop_3:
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
    blt	.L_loop_3
.L_skip_18:
    ldr	r2, [sp, #4]
    cmp	r2, #0
    beq	.L_skip_19
    b	.L_skip_2
.L_skip_19:
    ldr	r1, =DuelState
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    movs	r7, #0
    cmp	r7, r8
    bge	.L_skip_20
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
.L_loop_4:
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
    bne	.L_skip_21
    add	r1, r3, #0
    sub	r1, #16
    movs	r0, #176
    lsl	r0, r0, #15
    orr	r1, r0
    ldr	r0, =DuelFieldState + 0x4C
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_skip_22
    .ltorg
.L_skip_21:
    add	r1, r3, #0
    sub	r1, #16
    movs	r0, #176
    lsl	r0, r0, #15
    orr	r1, r0
    ldr	r0, =DuelFieldState + 0x38
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_skip_22:
    add	r7, r4, #0
    cmp	r7, r8
    blt	.L_loop_4
.L_skip_20:
    ldr	r1, =DuelState
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #32
    bls	.L_skip_2
.L_skip_5:
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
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
    bne	.L_skip_2
    bl	ClearScreenFade
    ldr	r0, =0x0000FFBF
    ldrh	r3, [r4, #4]
    and	r0, r3
    strh	r0, [r4, #4]
    movs	r0, #1
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_23:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
