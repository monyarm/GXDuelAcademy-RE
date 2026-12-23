.file "runJustAMomentScreen.S"
.thumb
RunJustAMomentScreen:
    push	{r4, r5, r6, lr}
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r0, r1
    orr	r0, r1
    lsr	r4, r0, #31
    ldr	r6, =DuelState
    ldrb	r0, [r6, #14]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_duel_text_just_a_moment_pal_0
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r0, =duel_text_just_a_moment_tiles
    lsl	r5, r4, #2
    add	r0, r5, r0
    ldr	r1, [r0, #0]
    movs	r3, #14
    cmp	r4, #0
    beq	.L_skip_3
    movs	r3, #16
.L_skip_3:
    ldr	r0, =OBJ_VRAM + 0x4000
    movs	r2, #16
    bl	F_080E3D74
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r0, =duel_text_just_a_moment_layouts
    add	r0, r5, r0
    ldr	r1, [r0, #0]
    ldr	r2, =UnkRam_0200000A
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    movs	r1, #3
    strb	r1, [r4, #14]
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #19]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldr	r4, =DuelFieldState + 0x4C
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_4:
    ldrb	r0, [r6, #14]
    add	r0, #1
    strb	r0, [r6, #14]
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
