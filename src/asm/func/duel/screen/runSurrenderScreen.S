.file "runSurrenderScreen.S"
.thumb
RunSurrenderScreen:
    push	{r4, r5, r6, lr}
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r0, r1
    orr	r0, r1
    lsr	r4, r0, #31
    ldr	r0, =SysState
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    movs	r1, #23
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #18
    movs	r1, #6
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldr	r6, =DuelState
    ldrb	r0, [r6, #14]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_duel_text_surrender_pal_0
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =duel_text_surrender_tiles
    lsl	r4, r4, #2
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    movs	r2, #16
    movs	r3, #16
    bl	F_080E3D74
    ldr	r5, =DuelFieldState + 0x4C
    ldr	r0, =duel_text_surrender_layouts
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    ldr	r2, =UnkRam_0200000A
    add	r0, r5, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r2, [r5, #19]
    orr	r0, r2
    movs	r1, #7
    neg	r1, r1
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r5, #19]
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    ldr	r1, =REG_BLDCNT
    movs	r2, #253
    lsl	r2, r2, #6
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r2, #128
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    b	.L_skip_8
    .ltorg
.L_skip:
    ldr	r5, =DuelFieldState + 0x4C
    add	r1, #10
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #18]
    ldr	r1, =0x00280038
    cmp	r4, #0
    beq	.L_skip_9
    ldr	r1, =0x00380038
.L_skip_9:
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    ldr	r4, =REG_BLDALPHA
    sub	r5, #76
    ldrh	r1, [r5, #6]
    lsr	r3, r1, #1
    lsl	r2, r3, #24
    lsr	r2, r2, #24
    movs	r0, #16
    sub	r0, r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r2, r0
    strh	r2, [r4, #0]
    add	r1, #1
    strh	r1, [r5, #6]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #32
    bls	.L_skip_10
    movs	r0, #0
    strh	r0, [r5, #6]
    ldrb	r0, [r6, #14]
    add	r0, #1
    strb	r0, [r6, #14]
    movs	r0, #23
    bl	PlaySfx
    b	.L_skip_10
    .ltorg
.L_skip_5:
    ldr	r5, =DuelFieldState + 0x4C
    movs	r0, #7
    neg	r0, r0
    ldrb	r2, [r5, #19]
    and	r0, r2
    strb	r0, [r5, #19]
    add	r1, #10
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #18]
    ldr	r1, =0x00280038
    cmp	r4, #0
    beq	.L_skip_11
    ldr	r1, =0x00380038
.L_skip_11:
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r4, r5, #0
    sub	r4, #76
    ldrh	r0, [r4, #6]
    add	r0, #1
    strh	r0, [r4, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #31
    bls	.L_skip_10
    bl	ClearScreenFade
    movs	r0, #0
    strh	r0, [r4, #6]
    b	.L_skip_8
    .ltorg
.L_skip_7:
    ldr	r5, =DuelFieldState + 0x4C
    add	r1, #10
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #18]
    ldr	r1, =0x00280038
    cmp	r4, #0
    beq	.L_skip_12
    ldr	r1, =0x00380038
.L_skip_12:
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
.L_skip_8:
    ldrb	r0, [r6, #14]
    add	r0, #1
    strb	r0, [r6, #14]
.L_skip_10:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
