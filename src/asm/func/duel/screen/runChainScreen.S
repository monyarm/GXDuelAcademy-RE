.file "runChainScreen.S"
.thumb
RunChainScreen:
    push	{r4, r5, lr}
    ldr	r5, =DuelState
    ldrb	r0, [r5, #14]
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
    ldr	r1, =ui_duel_text_chain_pal_0
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_duel_text_chain
    movs	r2, #16
    movs	r3, #12
    bl	F_080E3D74
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r1, =ui_duel_text_chain_layout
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
    movs	r0, #11
    bl	PlaySfx
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r4, =DuelFieldState + 0x4C
    movs	r1, #200
    lsl	r1, r1, #14
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_3:
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
