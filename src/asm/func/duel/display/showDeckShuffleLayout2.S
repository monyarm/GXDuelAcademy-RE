.file "showDeckShuffleLayout2.S"
.thumb
ShowDeckShuffleLayout2:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    ldr	r0, =DuelState
    ldrb	r1, [r0, #14]
    add	r2, r0, #0
    cmp	r1, #4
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
.L_case:
    lsl	r0, r5, #1
    add	r0, r0, r5
    add	r0, #1
    bl	ScrollViewToRow
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_3
    ldr	r0, =FieldView
    strb	r1, [r0, #6]
.L_skip_3:
    ldr	r3, =DuelState
    movs	r0, #2
    strb	r0, [r3, #14]
    ldr	r1, =FieldView
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    strb	r2, [r3, #14]
    b	.L_skip_5
    .ltorg
.L_case_2:
    ldr	r1, =FieldView
    movs	r0, #1
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_6:
    ldrb	r0, [r2, #14]
    add	r0, #1
    strb	r0, [r2, #14]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    add	r0, r5, #0
    movs	r1, #12
    movs	r2, #0
    movs	r3, #0
    bl	DrawPile
    ldr	r0, =OBJ_VRAM + 0x5000
    ldr	r1, =sprites_field_cards_c_tiles_table
    movs	r4, #3
    sub	r4, r4, r5
    lsl	r4, r4, #2
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    movs	r2, #16
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r5, =DuelFieldState + 0x4C
    ldr	r0, =sprites_field_cards_c_layouts_table
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    ldr	r2, =0x02800001
    add	r0, r5, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r5, #19]
    orr	r0, r1
    strb	r0, [r5, #19]
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    sub	r5, #76
    movs	r0, #0
    strh	r0, [r5, #6]
    ldr	r1, =DuelState
    b	.L_skip_7
    .ltorg
.L_case_4:
    ldr	r7, =DuelFieldState
    ldrh	r4, [r7, #6]
    ldr	r2, =SaveData
    mov	r8, r2
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #30
    movs	r1, #4
    sub	r1, r1, r0
    add	r0, r4, #0
    bl	__divsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #22
    add	r0, #4
    ldr	r1, [r7, #84]
    add	r6, r1, r0
    cmp	r4, #0
    bne	.L_skip_8
    movs	r0, #5
    bl	PlaySfx
.L_skip_8:
    add	r4, r7, #0
    add	r4, #76
    ldrh	r1, [r6, #0]
    add	r0, r4, #0
    bl	ObjAnimeGetPattern
    movs	r0, #152
    mul	r0, r5
    movs	r1, #192
    sub	r1, r1, r0
    lsl	r2, r5, #5
    movs	r0, #72
    sub	r0, r0, r2
    lsl	r0, r0, #16
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    ldrh	r4, [r7, #6]
    add	r4, #1
    strh	r4, [r7, #6]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #30
    add	r1, #1
    movs	r0, #16
    bl	__divsi3
    cmp	r4, r0
    blt	.L_skip_5
    movs	r0, #0
    strh	r0, [r7, #6]
    ldr	r1, =DuelState
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #4
    bls	.L_skip_5
.L_skip_7:
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
.L_skip_5:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_case_5:
    add	r0, r5, #0
    movs	r1, #12
    movs	r2, #1
    movs	r3, #0
    bl	DrawPile
    ldr	r1, =DuelFieldState
    movs	r0, #0
    strh	r0, [r1, #6]
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
