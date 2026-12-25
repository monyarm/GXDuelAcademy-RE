.file "runBattlePicture.S"
.thumb
RunBattlePicture:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    ldr	r1, =DuelFieldState
    ldrh	r2, [r1, #2]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    add	r3, r1, #0
    cmp	r0, #8
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
.L_case:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeIn
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =BattleState
    str	r5, [r1, #68]
    str	r4, [r1, #72]
    add	r0, r1, #0
    add	r0, #76
    strh	r7, [r0, #0]
    movs	r5, #0
    ldr	r0, =card_stats
    mov	sl, r0
    ldr	r4, =VRAM + 0x5E40
    add	r6, r1, #0
    add	r6, #68
    mov	r8, r5
    ldr	r1, =Duelist
    mov	r9, r1
.L_loop:
    movs	r0, #14
    movs	r1, #2
    bl	InitTextCanvas8bpp
    movs	r0, #2
    mov	r2, r8
    lsl	r0, r2
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, [r6, #0]
    add	r0, r5, #0
    movs	r2, #1
    bl	DrawAtkDefValue
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r1, [r6, #0]
    add	r0, r5, #0
    movs	r2, #0
    bl	DrawAtkDefValue
.L_skip_6:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #4
    beq	.L_skip_7
    ldr	r0, =DuelFieldState
    add	r0, #149
    add	r0, r5, r0
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_8
    add	r0, r4, #0
    ldr	r1, =0x00000808
    bl	DrawTextMaskOnTiles
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    ldr	r2, =0x00000707
    cmp	r1, #20
    bhi	.L_skip_10
    ldr	r2, =0x00000808
.L_skip_10:
    add	r0, r4, #0
    add	r1, r2, #0
    bl	DrawTextMaskOnTiles
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    add	r0, r4, #0
    ldr	r1, =0x00000808
    bl	DrawTextMaskOnTiles
.L_skip_9:
    movs	r1, #148
    lsl	r1, r1, #6
    add	r4, r4, r1
    add	r6, #4
    movs	r2, #8
    add	r8, r2
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop
    b	.L_skip_11
    .ltorg
.L_case_2:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    lsl	r0, r0, #3
    ldrh	r4, [r3, #10]
    add	r0, r4, r0
    strh	r0, [r3, #10]
    ldr	r2, =REG_BG0VOFS
    ldr	r5, =0x0000FF40
    add	r1, r0, r5
    strh	r1, [r2, #0]
    add	r2, #4
    movs	r1, #192
    sub	r1, r1, r0
    strh	r1, [r2, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #191
    bhi	.L_skip_12
    b	.L_skip_4
.L_skip_12:
    movs	r0, #0
    strh	r0, [r3, #10]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldrh	r1, [r3, #10]
    add	r1, #1
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, r0, r1
    strh	r0, [r3, #10]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #48
    bhi	.L_skip_14
    b	.L_skip_4
.L_skip_14:
    ldr	r1, =REG_BLDCNT
    movs	r0, #128
    strh	r0, [r1, #0]
    movs	r5, #0
    movs	r0, #12
    mov	r8, r0
    add	r2, r1, #0
    movs	r6, #1
    movs	r4, #2
.L_loop_2:
    lsl	r1, r5, #3
    mov	r0, r8
    lsl	r0, r1
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_15
    cmp	r5, #0
    bne	.L_skip_16
    ldrh	r0, [r2, #0]
    orr	r0, r6
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldrh	r0, [r2, #0]
    orr	r0, r4
.L_skip_17:
    strh	r0, [r2, #0]
.L_skip_15:
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_2
    ldr	r1, =REG_BLDY
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r0, #0
    strh	r0, [r3, #10]
    b	.L_skip_13
    .ltorg
.L_case_4:
    ldrh	r0, [r3, #10]
    cmp	r0, #0
    bne	.L_skip_18
    ldr	r2, =0x00000101
    add	r1, r2, #0
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, r1
    beq	.L_skip_19
    movs	r0, #9
    bl	PlaySfx
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    movs	r0, #8
    bl	PlaySfx
.L_skip_18:
    movs	r5, #0
    ldr	r4, =BattleState + BattleState_sides + 0x24
    mov	sl, r4
    ldr	r0, =SysState + SysState_frame_count
    mov	r9, r0
    ldr	r6, =REG_BG0HOFS
    mov	r8, r5
.L_loop_3:
    lsl	r4, r5, #3
    movs	r0, #8
    lsl	r0, r4
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_20
    movs	r0, #1
    sub	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, sl
    mov	r2, r8
    add	r2, sl
    ldr	r1, [r0, #0]
    ldr	r0, [r2, #0]
    sub	r1, r1, r0
    add	r0, r5, #0
    movs	r2, #1
    bl	DrawDamage
.L_skip_20:
    movs	r0, #12
    lsl	r0, r4
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_21
    mov	r1, r9
    ldrh	r0, [r1, #0]
    movs	r1, #10
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =battle_shake
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #24
    asr	r0, r0, #24
    strh	r0, [r6, #2]
    mov	r4, r9
    ldrh	r0, [r4, #0]
    movs	r1, #10
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r1, =battle_shake + 10
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #24
    asr	r0, r0, #24
    cmp	r5, #0
    beq	.L_skip_22
    sub	r0, #4
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    add	r0, #4
.L_skip_23:
    strh	r0, [r6, #0]
    cmp	r5, #0
    bne	.L_skip_24
    ldr	r4, =DuelFieldState + 0x4C
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_21
    add	r0, r4, #0
    ldr	r1, =0x000C0004
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_skip_21
    .ltorg
.L_skip_24:
    ldr	r4, =DuelFieldState + 0x38
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_21
    add	r0, r4, #0
    ldr	r1, =0x000C007C
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_skip_21:
    add	r6, #4
    movs	r2, #4
    add	r8, r2
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_3
    ldr	r3, =REG_BG0HOFS
    ldr	r2, =REG_BLDY
    ldr	r0, =SysState
    movs	r4, #253
    lsl	r4, r4, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #1
    movs	r0, #1
    and	r1, r0
    lsl	r0, r1, #5
    sub	r0, r0, r1
    strh	r0, [r2, #0]
    ldr	r4, =DuelFieldState
    ldrh	r1, [r4, #10]
    add	r1, #1
    ldr	r5, =SaveData
    mov	sl, r5
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #30
    add	r0, r0, r1
    strh	r0, [r4, #10]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #48
    bhi	.L_skip_25
    b	.L_skip_4
.L_skip_25:
    movs	r5, #0
    mov	r9, r5
    ldr	r0, =REG_BG0VOFS
    mov	r1, r9
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    movs	r0, #4
    strh	r0, [r3, #0]
    ldr	r2, =0x0000FFFC
    add	r0, r2, #0
    strh	r0, [r3, #4]
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =fx_shatter
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x4200
    ldr	r1, =fx_shatter_part2
    movs	r2, #16
    movs	r3, #15
    bl	LoadTiles2D
    add	r5, r4, #0
    add	r5, #76
    ldr	r6, =fx_shatter_layout
    ldr	r0, =SaveData + SaveData_cards + 0x3
    mov	r8, r0
    add	r0, r5, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    add	r4, #56
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r5, #19]
    orr	r1, r0
    ldrb	r2, [r4, #19]
    orr	r0, r2
    movs	r3, #7
    neg	r3, r3
    and	r1, r3
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r5, #19]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #19]
    mov	r0, sl
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    strb	r0, [r5, #14]
    lsr	r1, r1, #30
    add	r1, #1
    strb	r1, [r4, #14]
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    movs	r5, #0
.L_loop_4:
    lsl	r1, r5, #3
    movs	r0, #4
    lsl	r0, r1
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_26
    movs	r1, #1
    mov	r9, r1
    cmp	r5, #0
    bne	.L_skip_27
    ldr	r0, =DuelFieldState + 0x4C
    ldr	r1, =0x000A0004
    b	.L_skip_28
    .ltorg
.L_skip_27:
    ldr	r0, =DuelFieldState + 0x4C
    ldr	r1, =0x000A007C
.L_skip_28:
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    bl	ClearScreenFade
.L_skip_29:
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_30
    ldr	r1, =REG_BLDCNT
    movs	r4, #244
    lsl	r4, r4, #4
    add	r0, r4, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #16
    strh	r0, [r1, #0]
.L_skip_30:
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_4
    ldr	r2, =DuelFieldState
    movs	r0, #0
    strh	r0, [r2, #10]
    ldrh	r3, [r2, #2]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #2]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    movs	r5, #0
    ldr	r0, =BattleState
    add	r0, #68
    mov	r8, r0
    ldr	r0, =REG_BLDALPHA
    mov	r9, r0
    mov	r6, r8
.L_loop_5:
    lsl	r4, r5, #3
    movs	r0, #8
    lsl	r0, r4
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_31
    movs	r0, #1
    sub	r0, r0, r5
    lsl	r0, r0, #2
    add	r0, r8
    ldr	r1, [r0, #0]
    ldr	r0, [r6, #0]
    sub	r1, r1, r0
    add	r0, r5, #0
    movs	r2, #0
    bl	DrawDamage
.L_skip_31:
    movs	r0, #4
    lsl	r0, r4
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_32
    movs	r2, #128
    lsl	r2, r2, #19
    movs	r1, #128
    lsl	r1, r1, #1
    lsl	r1, r5
    ldrh	r0, [r2, #0]
    bic	r0, r1
    strh	r0, [r2, #0]
    ldr	r4, =DuelFieldState
    ldrh	r0, [r4, #10]
    movs	r1, #3
    bl	__divsi3
    movs	r1, #16
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    mov	r2, r9
    strh	r1, [r2, #0]
    cmp	r5, #0
    bne	.L_skip_33
    add	r4, #76
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_32
    add	r0, r4, #0
    ldr	r1, =0x000A0004
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    b	.L_skip_32
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_33:
    add	r4, #56
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_32
    add	r0, r4, #0
    ldr	r1, =0x000A007C
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_skip_32:
    add	r6, #4
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_5
    ldr	r3, =DuelFieldState
    ldrh	r1, [r3, #10]
    add	r1, #1
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, r0, r1
    strh	r0, [r3, #10]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #48
    bls	.L_skip_4
    movs	r0, #0
    strh	r0, [r3, #10]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldrh	r1, [r3, #10]
    add	r1, #1
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, r0, r1
    strh	r0, [r3, #10]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #48
    bls	.L_skip_4
    movs	r0, #0
    strh	r0, [r3, #10]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeOut
    cmp	r0, #0
    beq	.L_skip_4
    bl	BgResetOffsets
    bl	ClearScreenFade
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    b	.L_skip_11
    .ltorg
.L_case_8:
    bl	ReloadDuelField
    b	.L_skip_34
.L_case_9:
    bl	FadeInDuelDisplay
.L_skip_34:
    cmp	r0, #0
    beq	.L_skip_4
.L_skip_11:
    ldr	r3, =DuelFieldState
.L_skip_13:
    ldrh	r2, [r3, #2]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #2]
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    strh	r0, [r1, #2]
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
