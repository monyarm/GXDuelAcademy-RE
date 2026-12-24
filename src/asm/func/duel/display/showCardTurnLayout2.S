.file "showCardTurnLayout2.S"
.thumb
ShowCardTurnLayout2:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    ldr	r0, =DuelState
    mov	r8, r0
    ldrb	r1, [r0, #16]
    lsl	r0, r1, #31
    lsr	r3, r0, #31
    lsr	r1, r1, #1
    mov	sl, r1
    mov	r1, r8
    ldrb	r2, [r1, #17]
    lsl	r0, r2, #26
    lsr	r0, r0, #26
    mov	r9, r0
    lsr	r0, r2, #7
    str	r0, [sp, #0]
    lsl	r2, r2, #25
    lsr	r2, r2, #31
    ldrb	r1, [r1, #20]
    lsl	r0, r1, #31
    lsr	r7, r0, #31
    lsr	r5, r1, #1
    mov	r1, r8
    ldrb	r0, [r1, #21]
    lsl	r1, r0, #26
    lsr	r1, r1, #26
    mov	ip, r1
    lsr	r1, r0, #7
    str	r1, [sp, #4]
    lsl	r0, r0, #25
    lsr	r0, r0, #31
    lsl	r6, r2, #1
    ldr	r2, [sp, #0]
    orr	r6, r2
    lsl	r4, r0, #1
    orr	r4, r1
    movs	r2, #0
    cmp	r7, #0
    beq	.L_skip
    movs	r2, #3
.L_skip:
    str	r2, [sp, #8]
    mov	r1, r8
    ldrb	r0, [r1, #15]
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_6
    cmp	r0, #3
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_5
.L_skip_4:
    lsl	r0, r3, #7
    mov	r2, sl
    orr	r0, r2
    mov	r2, r9
    lsl	r1, r2, #8
    orr	r0, r1
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #24
    bl	F_0807F454
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_9
    ldr	r0, =FieldView
    strb	r1, [r0, #6]
.L_skip_9:
    ldr	r1, =FieldView
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    mov	r0, r8
    strb	r2, [r0, #15]
    b	.L_skip_11
    .ltorg
.L_skip_10:
    movs	r0, #2
    mov	r1, r8
    b	.L_skip_12
.L_skip_2:
    bl	ScrollFieldView
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_11
.L_skip_13:
    mov	r2, r8
    ldrb	r0, [r2, #15]
    add	r0, #1
    strb	r0, [r2, #15]
    b	.L_skip_11
.L_skip_6:
    ldr	r3, =DuelFieldState
    ldr	r2, =field_positions_7
    mov	r0, ip
    add	r1, r5, r0
    lsl	r0, r7, #4
    sub	r0, r0, r7
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r0, r2
    ldr	r1, [r1, #0]
    strh	r1, [r3, #10]
    add	r2, #4
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    strh	r0, [r3, #12]
    lsl	r0, r7, #7
    orr	r0, r5
    mov	r2, ip
    lsl	r1, r2, #8
    orr	r0, r1
    str	r3, [sp, #12]
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r8, r0
    ldr	r0, =FieldView
    ldr	r3, [sp, #12]
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    bne	.L_skip_14
    cmp	r5, #0
    beq	.L_skip_15
    cmp	r5, #10
    bne	.L_skip_14
.L_skip_15:
    cmp	r7, #0
    beq	.L_skip_16
    ldrh	r0, [r3, #12]
    sub	r0, #48
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldrh	r0, [r3, #12]
    add	r0, #32
.L_skip_17:
    strh	r0, [r3, #12]
.L_skip_14:
    cmp	r5, #5
    beq	.L_skip_18
    cmp	r5, #5
    bgt	.L_skip_19
    cmp	r5, #0
    beq	.L_skip_18
    b	.L_skip_5
.L_skip_19:
    cmp	r5, #10
    beq	.L_skip_18
    b	.L_skip_5
.L_skip_18:
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_field_cards_c_tiles_table
    ldr	r1, [r1, #4]
    movs	r2, #16
    movs	r3, #14
    bl	LoadTiles2D
    ldr	r7, =DuelFieldState + 0x4C
    ldr	r0, =sprites_field_cards_c_layouts_table
    ldr	r5, [r0, #4]
    mov	r0, r8
    bl	GetCardFrame
    cmp	r0, #7
    beq	.L_skip_20
    mov	r0, r8
    bl	GetCardFrame
    movs	r1, #15
    and	r0, r1
    add	r2, r0, #1
    movs	r0, #128
    lsl	r0, r0, #18
    orr	r2, r0
    b	.L_skip_21
    .ltorg
.L_skip_20:
    movs	r2, #128
    lsl	r2, r2, #18
.L_skip_21:
    add	r0, r7, #0
    add	r1, r5, #0
    movs	r3, #1
    bl	ObjAnimeInit
    ldr	r3, =DuelFieldState + 0x4C
    movs	r0, #1
    ldrb	r2, [r3, #19]
    orr	r2, r0
    movs	r0, #16
    orr	r2, r0
    strb	r2, [r3, #19]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #4
    sub	r0, r0, r1
    strb	r0, [r3, #14]
    cmp	r6, #1
    beq	.L_skip_22
    cmp	r6, #1
    bgt	.L_skip_23
    cmp	r6, #0
    beq	.L_skip_24
    b	.L_skip_25
    .ltorg
.L_skip_23:
    cmp	r6, #2
    beq	.L_skip_26
    cmp	r6, #3
    beq	.L_skip_27
    b	.L_skip_25
.L_skip_24:
    cmp	r4, #2
    beq	.L_skip_28
    cmp	r4, #2
    bgt	.L_skip_29
    cmp	r4, #1
    beq	.L_skip_30
    b	.L_skip_25
.L_skip_29:
    cmp	r4, #3
    beq	.L_skip_31
    b	.L_skip_25
.L_skip_30:
    add	r0, r3, #0
    movs	r1, #0
    b	.L_skip_32
.L_skip_28:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #2
    b	.L_skip_32
.L_skip_31:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #5
    b	.L_skip_32
.L_skip_22:
    cmp	r4, #2
    beq	.L_skip_33
    cmp	r4, #2
    bgt	.L_skip_34
    cmp	r4, #0
    beq	.L_skip_35
    b	.L_skip_25
.L_skip_34:
    cmp	r4, #3
    beq	.L_skip_36
    b	.L_skip_25
.L_skip_35:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #0
    b	.L_skip_32
.L_skip_33:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #4
    b	.L_skip_32
.L_skip_36:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    b	.L_skip_37
.L_skip_26:
    cmp	r4, #1
    beq	.L_skip_38
    cmp	r4, #1
    bgt	.L_skip_39
    cmp	r4, #0
    beq	.L_skip_40
    b	.L_skip_25
.L_skip_39:
    cmp	r4, #3
    beq	.L_skip_41
    b	.L_skip_25
.L_skip_40:
    add	r0, r3, #0
    movs	r1, #2
    b	.L_skip_32
.L_skip_38:
    add	r0, r3, #0
    movs	r1, #4
    b	.L_skip_32
.L_skip_41:
    add	r0, r3, #0
    movs	r1, #1
    b	.L_skip_32
.L_skip_27:
    cmp	r4, #1
    beq	.L_skip_37
    cmp	r4, #1
    bgt	.L_skip_42
    cmp	r4, #0
    beq	.L_skip_43
    b	.L_skip_25
.L_skip_42:
    cmp	r4, #2
    beq	.L_skip_44
    b	.L_skip_25
.L_skip_43:
    add	r0, r3, #0
    movs	r1, #5
    b	.L_skip_32
.L_skip_37:
    add	r0, r3, #0
    movs	r1, #3
.L_skip_32:
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_25
.L_skip_44:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #1
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_25:
    ldr	r0, =DuelFieldState + 0x4C
    add	r4, r0, #0
    sub	r4, #76
    ldrh	r2, [r4, #12]
    lsl	r1, r2, #16
    ldrh	r2, [r4, #10]
    orr	r1, r2
    ldr	r2, [sp, #8]
    movs	r3, #0
    bl	F_080E527C
    movs	r0, #0
    strh	r0, [r4, #6]
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #4]
    cmp	r0, r1
    beq	.L_skip_45
    movs	r0, #4
    bl	PlaySfx
.L_skip_45:
    ldr	r1, =DuelState
    b	.L_skip_46
    .ltorg
.L_skip_8:
    ldr	r4, =DuelFieldState + 0x4C
    add	r5, r4, #0
    sub	r5, #76
    ldrh	r0, [r5, #12]
    lsl	r1, r0, #16
    ldrh	r0, [r5, #10]
    orr	r1, r0
    add	r0, r4, #0
    movs	r3, #0
    bl	F_080E527C
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_11
    strh	r0, [r5, #6]
    mov	r1, r8
.L_skip_46:
    ldrb	r0, [r1, #15]
    add	r0, #1
.L_skip_12:
    strb	r0, [r1, #15]
.L_skip_11:
    movs	r0, #0
    b	.L_skip_47
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #1
.L_skip_47:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
