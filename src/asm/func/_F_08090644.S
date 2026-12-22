.file "_F_08090644.S"
.thumb
F_08090644:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r2, =DuelFieldState
    ldr	r1, [r2, #0]
    lsl	r0, r1, #15
    lsr	r0, r0, #24
    add	r4, r2, #0
    cmp	r0, #5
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
.L_case:
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_duel_zone_parts
    movs	r2, #4
    movs	r3, #14
    bl	F_080E3D74
    movs	r0, #12
    movs	r1, #4
    bl	F_080DEE70
    ldr	r2, =TextState
.ifdef REGION_JP
    @ JP tests the save option bits instead of the cartridge game-code character.
    ldr	r0, =SaveData
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    sub	r0, #76
.endif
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
    movs	r5, #0
    movs	r6, #2
.L_loop:
    cmp	r5, #0
    beq	.L_skip_3
    cmp	r5, #1
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r7, =str_you
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r7, =str_opponent
.L_skip_5:
    add	r0, r7, #0
    bl	GetTextWidth
    add	r4, r0, #0
    movs	r0, #96
    sub	r0, r0, r4
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r4, r0, #1
    ldr	r2, =0x00002003
    cmp	r5, #0
    bne	.L_skip_6
    add	r2, #5
.L_skip_6:
    add	r0, r4, #0
    add	r1, r6, #0
    add	r3, r7, #0
    bl	F_080E03B8
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #15
    add	r3, r7, #0
    bl	F_080E03B8
    add	r6, #16
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop
    ldr	r0, =OBJ_VRAM + 0x4080
    movs	r1, #0
    bl	F_080E0EA4
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r3, =DuelFieldState
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r3, =REG_BLDY
    ldrh	r1, [r4, #6]
    add	r1, #1
    strh	r1, [r4, #6]
    ldr	r0, =0x0000FFFF
    add	r2, r0, #0
    add	r0, r1, #0
    and	r0, r2
    strh	r0, [r3, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #7
    bls	.L_skip_8
    b	.L_skip_9
    .ltorg
.L_case_3:
    ldrh	r0, [r4, #6]
    lsl	r1, r0, #3
    movs	r0, #96
    sub	r0, r0, r1
    lsl	r0, r0, #16
    asr	r0, r0, #16
    add	r1, r3, #0
    bl	F_080903E0
    ldrh	r0, [r4, #6]
    add	r0, #1
    strh	r0, [r4, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #12
    bls	.L_skip_8
    b	.L_skip_9
.L_case_4:
    movs	r0, #0
    add	r1, r3, #0
    bl	F_080903E0
    ldr	r3, =DuelFieldState
    ldrh	r0, [r3, #6]
    add	r0, #1
    strh	r0, [r3, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #96
    bls	.L_skip_8
    movs	r0, #0
    strh	r0, [r3, #6]
.L_skip_7:
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    .hword 0x88E1
    lsl	r0, r1, #19
    asr	r0, r0, #16
    add	r1, r3, #0
    bl	F_080903E0
    ldrh	r0, [r4, #6]
    add	r0, #1
    strh	r0, [r4, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #12
    bls	.L_skip_8
    b	.L_skip_9
.L_case_6:
    ldr	r3, =REG_BLDY
    ldrh	r2, [r4, #6]
    add	r2, #1
    strh	r2, [r4, #6]
    ldr	r1, =0x0000FFFF
    add	r0, r1, #0
    add	r1, r2, #0
    and	r1, r0
    movs	r0, #8
    sub	r0, r0, r1
    strh	r0, [r3, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    cmp	r2, #7
    bls	.L_skip_8
    bl	ClearScreenFade
.L_skip_9:
    movs	r0, #0
    strh	r0, [r4, #6]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
.L_skip_8:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, [pc, #12]
    and	r1, r0
    str	r1, [r2, #0]
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    lsl	r7, r7, #7
    .hword 0xFFFE   @ vsli.32	d27, d16, #30
