.file "_F_0807BBB4.S"
.thumb
F_0807BBB4:
    push	{r4, r5, r6, lr}
    ldr	r4, =DuelState
    ldrb	r1, [r4, #20]
    lsl	r0, r1, #31
    lsr	r3, r0, #31
    lsr	r6, r1, #1
    ldrb	r1, [r4, #21]
    lsl	r0, r1, #26
    lsr	r5, r0, #26
    ldr	r2, =field_positions_0
    add	r1, r6, r5
    lsl	r0, r3, #4
    sub	r0, r0, r3
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    add	r2, #4
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    cmp	r3, #0
    beq	.L_skip
    add	r0, r2, #0
    sub	r0, #32
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r0, r1, #0
    sub	r0, #32
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip:
    ldrb	r0, [r4, #15]
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    lsl	r0, r3, #7
    orr	r0, r6
    lsl	r1, r5, #8
    orr	r0, r1
    bl	GetCardAtPlace
    bl	GetCardFrame
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_field_cards_a_tiles_table
    ldr	r1, [r1, #20]
    movs	r2, #16
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r3, =DuelFieldState + 0x4C
    ldr	r0, =sprites_field_cards_a_layouts_table
    ldr	r1, [r0, #20]
    cmp	r4, #7
    beq	.L_skip_5
    movs	r0, #15
    and	r0, r4
    add	r2, r0, #1
    movs	r0, #128
    lsl	r0, r0, #18
    orr	r2, r0
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r2, #128
    lsl	r2, r2, #18
.L_skip_6:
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
    ldr	r1, =DuelState
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    movs	r0, #13
    bl	PlaySfx
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r4, =DuelFieldState + 0x4C
    lsl	r0, r2, #16
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
