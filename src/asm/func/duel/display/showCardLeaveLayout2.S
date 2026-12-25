.file "showCardLeaveLayout2.S"
.thumb
ShowCardLeaveLayout2:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r3, =DuelState
    ldrb	r2, [r3, #16]
    lsl	r1, r2, #31
    lsr	r5, r1, #31
    lsr	r2, r2, #1
    mov	r8, r2
    ldrb	r3, [r3, #17]
    lsl	r1, r3, #26
    lsr	r1, r1, #26
    mov	ip, r1
    movs	r4, #5
    cmp	r0, #1
    bne	.L_skip
    movs	r4, #4
.L_skip:
    add	r6, r4, #0
    ldr	r2, =field_positions_7
    mov	r1, r8
    add	r1, ip
    lsl	r0, r5, #4
    sub	r0, r0, r5
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    add	r2, #4
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    cmp	r5, #0
    beq	.L_skip_2
    add	r0, r1, #0
    sub	r0, #32
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    add	r0, r2, #0
    sub	r0, #32
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_2:
    ldr	r0, =FieldView
    add	r3, r0, #0
    ldrb	r0, [r3, #6]
    cmp	r0, #2
    bne	.L_skip_3
    cmp	r5, #0
    beq	.L_skip_4
    cmp	r5, #1
    beq	.L_skip_5
    b	.L_skip_3
    .ltorg
.L_skip_4:
    add	r0, r2, #0
    add	r0, #32
    b	.L_skip_6
.L_skip_5:
    add	r0, r2, #0
    sub	r0, #48
.L_skip_6:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_3:
    ldr	r7, =DuelFieldState
    ldr	r0, [r7, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #1
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    cmp	r0, #1
    bgt	.L_skip_9
    cmp	r0, #0
    beq	.L_skip_10
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    cmp	r0, #2
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    b	.L_skip_11
.L_skip_10:
    lsl	r0, r5, #7
    mov	r1, r8
    orr	r0, r1
    mov	r2, ip
    lsl	r1, r2, #8
    orr	r0, r1
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #24
    bl	ScrollViewToRow
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_14
    ldr	r0, =FieldView
    strb	r1, [r0, #6]
.L_skip_14:
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_field_cards_c_tiles_table
    lsl	r4, r6, #2
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    movs	r2, #16
    movs	r3, #4
    bl	LoadTiles2D
    add	r3, r7, #0
    add	r3, #76
    ldr	r0, =sprites_field_cards_c_layouts_table
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    ldrh	r4, [r7, #10]
    cmp	r4, #7
    beq	.L_skip_15
    movs	r0, #15
    and	r0, r4
    add	r0, #1
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    movs	r0, #0
.L_skip_16:
    cmp	r6, #4
    bne	.L_skip_17
    movs	r2, #128
    lsl	r2, r2, #18
    b	.L_skip_18
.L_skip_17:
    movs	r2, #248
    lsl	r2, r2, #17
.L_skip_18:
    orr	r2, r0
    add	r0, r3, #0
    movs	r3, #1
    bl	ObjAnimeInit
    ldr	r4, =DuelFieldState + 0x4C
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r4, #19]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    strb	r0, [r4, #14]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    ldr	r1, =FieldView
    movs	r0, #1
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    add	r2, r4, #0
    sub	r2, #76
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_20
    .ltorg
.L_skip_19:
    add	r2, r4, #0
    sub	r2, #76
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    orr	r0, r1
    str	r0, [r2, #0]
    cmp	r6, #4
    beq	.L_skip_21
    cmp	r6, #5
    beq	.L_skip_22
    b	.L_skip_20
    .ltorg
.L_skip_21:
    movs	r0, #7
    bl	PlaySfx
    b	.L_skip_20
.L_skip_22:
    movs	r0, #6
    bl	PlaySfx
    b	.L_skip_20
.L_skip_8:
    ldrb	r3, [r3, #10]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_20
    cmp	r6, #4
    beq	.L_skip_23
    cmp	r6, #5
    beq	.L_skip_24
    b	.L_skip_25
.L_skip_23:
    movs	r0, #7
    bl	PlaySfx
    b	.L_skip_25
.L_skip_24:
    movs	r0, #6
    bl	PlaySfx
.L_skip_25:
    ldr	r3, =DuelFieldState
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_step_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    add	r4, r7, #0
    add	r4, #76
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
    beq	.L_skip_11
.L_skip_20:
    movs	r0, #0
    b	.L_return
.L_skip_11:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
