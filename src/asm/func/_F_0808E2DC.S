.file "_F_0808E2DC.S"
.thumb
F_0808E2DC:
    push	{r4, r5, r6, r7, lr}
    sub	r7, r0, #1
    cmp	r7, #2
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r6, =DuelState
    ldrb	r5, [r6, #14]
    cmp	r5, #1
    beq	.L_skip_3
    cmp	r5, #1
    bgt	.L_skip_4
    cmp	r5, #0
    beq	.L_skip_5
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r5, #2
    beq	.L_skip_6
    cmp	r5, #3
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_5:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_duel_text_round_pal_0
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_duel_text_round
    movs	r2, #16
    movs	r3, #12
    bl	LoadTiles2D
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r1, =ui_duel_text_round_layout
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
    lsl	r1, r7, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    sub	r4, #76
    strh	r5, [r4, #10]
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
    ldr	r0, =REG_BLDY
    strh	r5, [r0, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r3, =REG_BLDY
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #10]
    add	r1, #1
    strh	r1, [r0, #10]
    ldr	r0, =0x0000FFFF
    add	r2, r0, #0
    add	r0, r1, #0
    and	r0, r2
    strh	r0, [r3, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #7
    bls	.L_skip_9
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r1, =0x002A003C
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_8
    .ltorg
.L_skip_7:
    ldr	r3, =REG_BLDY
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #10]
    sub	r1, #1
    strh	r1, [r0, #10]
    ldr	r0, =0x0000FFFF
    add	r2, r0, #0
    add	r0, r1, #0
    and	r0, r2
    strh	r0, [r3, #0]
    lsl	r1, r1, #16
    cmp	r1, #0
    bne	.L_skip_9
.L_skip_8:
    ldrb	r0, [r6, #14]
    add	r0, #1
    strb	r0, [r6, #14]
.L_skip_9:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
