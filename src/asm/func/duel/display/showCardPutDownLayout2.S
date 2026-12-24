.file "showCardPutDownLayout2.S"
.thumb
ShowCardPutDownLayout2:
    push	{r4, r5, r6, r7, lr}
    ldr	r3, =DuelState
    ldrb	r1, [r3, #20]
    lsl	r0, r1, #31
    lsr	r4, r0, #31
    lsr	r7, r1, #1
    ldrb	r1, [r3, #21]
    lsl	r0, r1, #26
    lsr	r6, r0, #26
    ldr	r2, =field_positions_7
    add	r1, r7, r6
    lsl	r0, r4, #4
    sub	r0, r0, r4
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    add	r2, #4
    add	r0, r0, r2
    ldrh	r5, [r0, #0]
    mov	ip, r3
    cmp	r4, #0
    beq	.L_skip
    add	r0, r1, #0
    sub	r0, #32
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    add	r0, r5, #0
    sub	r0, #32
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip:
    ldr	r0, =FieldView
    add	r3, r0, #0
    ldrb	r2, [r3, #6]
    cmp	r2, #2
    bne	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    cmp	r4, #1
    beq	.L_skip_4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, r5, #0
    add	r0, #32
    b	.L_skip_5
.L_skip_4:
    add	r0, r5, #0
    sub	r0, #48
.L_skip_5:
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_2:
    mov	r2, ip
    ldrb	r0, [r2, #15]
    add	r2, r0, #0
    cmp	r2, #1
    beq	.L_skip_6
    cmp	r2, #1
    bgt	.L_skip_7
    cmp	r2, #0
    beq	.L_skip_8
    b	.L_skip_9
.L_skip_7:
    cmp	r2, #2
    beq	.L_skip_10
    b	.L_skip_9
.L_skip_8:
    lsl	r4, r4, #7
    orr	r4, r7
    lsl	r0, r6, #8
    orr	r4, r0
    add	r0, r4, #0
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #24
    bl	F_0807F454
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_11
    ldr	r0, =FieldView
    strb	r1, [r0, #6]
.L_skip_11:
    add	r0, r4, #0
    bl	GetCardAtPlace
    bl	GetCardFrame
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_field_cards_c_tiles_table
    ldr	r1, [r1, #20]
    movs	r2, #16
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r3, =DuelFieldState + 0x4C
    ldr	r0, =sprites_field_cards_c_layouts_table
    ldr	r1, [r0, #20]
    cmp	r4, #7
    beq	.L_skip_12
    movs	r0, #15
    and	r0, r4
    add	r2, r0, #1
    movs	r0, #248
    lsl	r0, r0, #17
    orr	r2, r0
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    movs	r2, #248
    lsl	r2, r2, #17
.L_skip_13:
    add	r0, r3, #0
    movs	r3, #1
    bl	ObjAnimeInit
    ldr	r4, =DuelFieldState + 0x4C
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    movs	r1, #16
    orr	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r4, #19]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    movs	r1, #4
    sub	r1, r1, r0
    movs	r5, #0
    strb	r1, [r4, #14]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    sub	r4, #76
    strh	r5, [r4, #6]
    ldr	r1, =FieldView
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r0, =DuelState
    strb	r2, [r0, #15]
    b	.L_skip_9
    .ltorg
.L_skip_14:
    ldr	r1, =DuelState
    movs	r0, #2
    strb	r0, [r1, #15]
    b	.L_skip_15
    .ltorg
.L_skip_6:
    ldrb	r3, [r3, #10]
    and	r2, r3
    cmp	r2, #0
    bne	.L_skip_9
    add	r0, #1
    mov	r2, ip
    strb	r0, [r2, #15]
.L_skip_15:
    movs	r0, #13
    bl	PlaySfx
    b	.L_skip_9
.L_skip_10:
    ldr	r4, =DuelFieldState + 0x4C
    lsl	r0, r5, #16
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
