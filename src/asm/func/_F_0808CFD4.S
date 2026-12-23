.file "_F_0808CFD4.S"
.thumb
F_0808CFD4:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #74
    eor	r0, r1
    neg	r4, r0
    orr	r4, r0
    lsr	r4, r4, #31
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_duel_text_phases_pal_0
    movs	r2, #128
    bl	LoadDataInWordChuncks
    ldr	r0, =duel_text_phases_tiles
    lsl	r5, r4, #2
    add	r0, r5, r0
    ldr	r1, [r0, #0]
    movs	r3, #15
    cmp	r4, #0
    beq	.L_skip
    movs	r3, #13
.L_skip:
    ldr	r0, =OBJ_VRAM + 0x4000
    movs	r2, #16
    bl	LoadTiles2D
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r0, =duel_text_phases_layouts
    add	r0, r5, r0
    ldr	r1, [r0, #0]
    ldr	r2, =(0x200 << 16) | 10
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    movs	r1, #2
    strb	r1, [r4, #14]
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #19]
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
