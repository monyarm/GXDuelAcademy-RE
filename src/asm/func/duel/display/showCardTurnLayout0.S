.file "showCardTurnLayout0.S"
.thumb
ShowCardTurnLayout0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    ldr	r0, =DuelState
    mov	sl, r0
    ldrb	r2, [r0, #17]
    lsr	r1, r2, #7
    str	r1, [sp, #0]
    lsl	r2, r2, #25
    lsr	r2, r2, #31
    ldrb	r1, [r0, #20]
    lsl	r0, r1, #31
    lsr	r4, r0, #31
    lsr	r1, r1, #1
    mov	ip, r1
    mov	r1, sl
    ldrb	r0, [r1, #21]
    lsl	r1, r0, #26
    lsr	r6, r1, #26
    lsr	r1, r0, #7
    str	r1, [sp, #4]
    lsl	r0, r0, #25
    lsr	r0, r0, #31
    movs	r1, #0
    mov	r9, r1
    mov	r8, r1
    lsl	r7, r2, #1
    ldr	r2, [sp, #0]
    orr	r7, r2
    lsl	r5, r0, #1
    ldr	r0, [sp, #4]
    orr	r5, r0
    mov	r1, sl
    ldrb	r0, [r1, #15]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    movs	r0, #1
    b	.L_skip_4
    .ltorg
.L_skip:
    ldr	r3, =DuelFieldState
    ldr	r2, =field_positions_3
    mov	r0, ip
    add	r1, r0, r6
    lsl	r0, r4, #4
    sub	r0, r0, r4
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r0, r2
    ldr	r1, [r1, #0]
    strh	r1, [r3, #10]
    add	r2, #4
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    strh	r0, [r3, #12]
    mov	r1, ip
    cmp	r1, #5
    beq	.L_skip_5
    cmp	r1, #5
    bgt	.L_skip_6
    cmp	r1, #0
    beq	.L_skip_7
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    mov	r2, ip
    cmp	r2, #10
    beq	.L_skip_8
    b	.L_skip_2
.L_skip_5:
    cmp	r4, #0
    beq	.L_skip_9
    cmp	r4, #1
    beq	.L_skip_10
    b	.L_skip_11
.L_skip_9:
    movs	r0, #16
    add	r0, r0, r6
    mov	r9, r0
    movs	r1, #4
    mov	r8, r1
    b	.L_skip_11
.L_skip_10:
    movs	r0, #5
    sub	r0, r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r9, r0
    b	.L_skip_12
.L_skip_7:
    cmp	r4, #0
    beq	.L_skip_13
    cmp	r4, #1
    beq	.L_skip_14
    b	.L_skip_11
.L_skip_13:
    movs	r0, #11
    add	r0, r0, r6
    mov	r9, r0
    movs	r1, #11
    mov	r8, r1
    cmp	r6, #2
    ble	.L_skip_11
    movs	r2, #12
    b	.L_skip_15
.L_skip_14:
    movs	r0, #10
    sub	r0, r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r9, r0
    movs	r0, #10
    mov	r8, r0
    sub	r0, r6, #2
    cmp	r0, #1
    bhi	.L_skip_11
    movs	r1, #9
    mov	r8, r1
    b	.L_skip_11
.L_skip_8:
    cmp	r4, #0
    beq	.L_skip_16
    cmp	r4, #1
    beq	.L_skip_17
    b	.L_skip_11
.L_skip_16:
    movs	r2, #25
    mov	r9, r2
    movs	r0, #4
    mov	r8, r0
    b	.L_skip_11
.L_skip_17:
    movs	r1, #24
    mov	r9, r1
.L_skip_12:
    movs	r2, #2
.L_skip_15:
    mov	r8, r2
.L_skip_11:
    lsl	r0, r4, #7
    mov	r1, ip
    orr	r0, r1
    lsl	r1, r6, #8
    orr	r0, r1
    bl	GetCardAtPlace
    bl	GetCardFrame
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_field_cards_b_tiles_table
    mov	r2, r9
    lsl	r4, r2, #2
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    movs	r2, #16
    mov	r3, r8
    bl	LoadTiles2D
    ldr	r3, =DuelFieldState + 0x4C
    ldr	r0, =sprites_field_cards_b_layouts_table
    add	r4, r4, r0
    ldr	r1, [r4, #0]
    cmp	r6, #7
    beq	.L_skip_18
    movs	r0, #15
    and	r0, r6
    add	r2, r0, #1
    movs	r0, #128
    lsl	r0, r0, #18
    orr	r2, r0
    b	.L_skip_19
    .ltorg
.L_skip_18:
    movs	r2, #128
    lsl	r2, r2, #18
.L_skip_19:
    add	r0, r3, #0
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
    cmp	r7, #1
    beq	.L_skip_20
    cmp	r7, #1
    bgt	.L_skip_21
    cmp	r7, #0
    beq	.L_skip_22
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    cmp	r7, #2
    beq	.L_skip_24
    cmp	r7, #3
    beq	.L_skip_25
    b	.L_skip_23
.L_skip_22:
    cmp	r5, #2
    beq	.L_skip_26
    cmp	r5, #2
    bgt	.L_skip_27
    cmp	r5, #1
    beq	.L_skip_28
    b	.L_skip_23
.L_skip_27:
    cmp	r5, #3
    beq	.L_skip_29
    b	.L_skip_23
.L_skip_28:
    add	r0, r3, #0
    movs	r1, #0
    b	.L_skip_30
.L_skip_26:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #2
    b	.L_skip_30
.L_skip_29:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #5
    b	.L_skip_30
.L_skip_20:
    cmp	r5, #2
    beq	.L_skip_31
    cmp	r5, #2
    bgt	.L_skip_32
    cmp	r5, #0
    beq	.L_skip_33
    b	.L_skip_23
.L_skip_32:
    cmp	r5, #3
    beq	.L_skip_34
    b	.L_skip_23
.L_skip_33:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #0
    b	.L_skip_30
.L_skip_31:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #4
    b	.L_skip_30
.L_skip_34:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    b	.L_skip_35
.L_skip_24:
    cmp	r5, #1
    beq	.L_skip_36
    cmp	r5, #1
    bgt	.L_skip_37
    cmp	r5, #0
    beq	.L_skip_38
    b	.L_skip_23
.L_skip_37:
    cmp	r5, #3
    beq	.L_skip_39
    b	.L_skip_23
.L_skip_38:
    add	r0, r3, #0
    movs	r1, #2
    b	.L_skip_30
.L_skip_36:
    add	r0, r3, #0
    movs	r1, #4
    b	.L_skip_30
.L_skip_39:
    add	r0, r3, #0
    movs	r1, #1
    b	.L_skip_30
.L_skip_25:
    cmp	r5, #1
    beq	.L_skip_35
    cmp	r5, #1
    bgt	.L_skip_40
    cmp	r5, #0
    beq	.L_skip_41
    b	.L_skip_23
.L_skip_40:
    cmp	r5, #2
    beq	.L_skip_42
    b	.L_skip_23
.L_skip_41:
    add	r0, r3, #0
    movs	r1, #5
    b	.L_skip_30
.L_skip_35:
    add	r0, r3, #0
    movs	r1, #3
.L_skip_30:
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_23
.L_skip_42:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #1
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_23:
    ldr	r0, =DuelFieldState + 0x4C
    add	r4, r0, #0
    sub	r4, #76
    ldrh	r2, [r4, #12]
    lsl	r1, r2, #16
    ldrh	r2, [r4, #10]
    orr	r1, r2
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    movs	r0, #0
    strh	r0, [r4, #6]
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #4]
    cmp	r0, r1
    beq	.L_skip_43
    movs	r0, #4
    bl	PlaySfx
.L_skip_43:
    ldr	r1, =DuelState
    b	.L_skip_44
    .ltorg
.L_skip_3:
    ldr	r4, =DuelFieldState + 0x4C
    add	r5, r4, #0
    sub	r5, #76
    ldrh	r2, [r5, #12]
    lsl	r1, r2, #16
    ldrh	r0, [r5, #10]
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_45
    strh	r0, [r5, #6]
    mov	r1, sl
.L_skip_44:
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
.L_skip_45:
    movs	r0, #0
.L_skip_4:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
