.file "_F_0808E404.S"
.thumb
F_0808E404:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    mov	sl, r1
    ldr	r0, =DuelState
    ldrb	r1, [r0, #14]
    add	r5, r0, #0
    cmp	r1, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r1, #2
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
    bl	ClearScreenFade
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
    ldr	r7, =DuelFieldState
    movs	r0, #64
    movs	r1, #0
    mov	r9, r1
    ldrh	r2, [r7, #4]
    orr	r0, r2
    strh	r0, [r7, #4]
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_duel_dice
    movs	r2, #16
    movs	r3, #11
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0xE0
    lsl	r1, r4, #5
    ldr	r2, =ui_duel_dice_pal_0
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r5, r7, #0
    add	r5, #76
    ldr	r6, =ui_duel_dice_layout
    ldr	r0, =SaveData + SaveData_cards + 0x7
    mov	r8, r0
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
    movs	r0, #1
    ldrb	r1, [r5, #19]
    orr	r1, r0
    strb	r1, [r5, #19]
    ldrb	r1, [r4, #19]
    orr	r0, r1
    strb	r0, [r4, #19]
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    mov	r1, sl
    add	r1, #6
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    mov	r2, r9
    strh	r2, [r7, #6]
    movs	r0, #32
    strh	r0, [r7, #10]
    b	.L_skip_3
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
    bhi	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    b	.L_skip_5
    .ltorg
.L_case_3:
    ldr	r1, =sine_table
    ldr	r6, =DuelFieldState
    movs	r0, #127
    ldrh	r2, [r6, #10]
    and	r0, r2
    lsl	r0, r0, #1
    add	r0, r0, r1
    movs	r2, #0
    ldrsh	r1, [r0, r2]
    movs	r0, #120
    ldrb	r2, [r5, #15]
    asr	r0, r2
    mul	r1, r0
    cmp	r1, #0
    bge	.L_skip_6
    add	r1, #255
.L_skip_6:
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
    bls	.L_skip_2
    movs	r0, #30
    bl	PlaySfx
    movs	r0, #0
    strh	r0, [r6, #10]
    ldrb	r0, [r5, #15]
    add	r0, #1
    strb	r0, [r5, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #2
    bls	.L_skip_2
    mov	r0, sl
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    add	r0, r7, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_5:
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r1, =0x00580068
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r1, =0x00580068
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    sub	r4, #20
    ldr	r1, =0x00300068
.L_skip_7:
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
.L_skip_3:
    ldr	r1, =DuelState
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
    ldrh	r1, [r4, #4]
    and	r0, r1
    strh	r0, [r4, #4]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
