.file "showCardTurnLayout1.S"
.thumb
ShowCardTurnLayout1:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r0, =DuelState
    mov	r8, r0
    ldrb	r2, [r0, #17]
    lsr	r1, r2, #7
    mov	sl, r1
    lsl	r2, r2, #25
    lsr	r2, r2, #31
    ldrb	r1, [r0, #20]
    lsl	r0, r1, #31
    lsr	r7, r0, #31
    lsr	r6, r1, #1
    mov	r1, r8
    ldrb	r0, [r1, #21]
    lsl	r1, r0, #26
    lsr	r1, r1, #26
    mov	ip, r1
    lsr	r1, r0, #7
    mov	r9, r1
    lsl	r0, r0, #25
    lsr	r0, r0, #31
    lsl	r5, r2, #1
    mov	r2, sl
    orr	r5, r2
    lsl	r4, r0, #1
    orr	r4, r1
    movs	r2, #0
    cmp	r7, #0
    beq	.L_skip
    movs	r2, #3
.L_skip:
    str	r2, [sp, #0]
    mov	r1, r8
    ldrb	r0, [r1, #15]
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #1
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r0, #1
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r3, =DuelFieldState
    ldr	r2, =field_positions_0
    mov	r0, ip
    add	r1, r6, r0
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
    orr	r0, r6
    mov	r2, ip
    lsl	r1, r2, #8
    orr	r0, r1
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    cmp	r6, #5
    beq	.L_skip_6
    cmp	r6, #5
    bgt	.L_skip_7
    cmp	r6, #0
    beq	.L_skip_6
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    cmp	r6, #10
    bne	.L_skip_3
.L_skip_6:
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_field_cards_a_tiles_table
    ldr	r1, [r1, #4]
    movs	r2, #16
    movs	r3, #10
    bl	LoadTiles2D
    ldr	r0, =DuelFieldState + 0x4C
    mov	r8, r0
    ldr	r0, =sprites_field_cards_a_layouts_table
    ldr	r6, [r0, #4]
    add	r0, r7, #0
    bl	GetCardFrame
    cmp	r0, #7
    beq	.L_skip_8
    add	r0, r7, #0
    bl	GetCardFrame
    movs	r1, #15
    and	r0, r1
    add	r2, r0, #1
    movs	r0, #128
    lsl	r0, r0, #18
    orr	r2, r0
    b	.L_skip_9
    .ltorg
.L_skip_8:
    movs	r2, #128
    lsl	r2, r2, #18
.L_skip_9:
    mov	r0, r8
    add	r1, r6, #0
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
    cmp	r5, #1
    beq	.L_skip_10
    cmp	r5, #1
    bgt	.L_skip_11
    cmp	r5, #0
    beq	.L_skip_12
    b	.L_skip_13
    .ltorg
.L_skip_11:
    cmp	r5, #2
    beq	.L_skip_14
    cmp	r5, #3
    beq	.L_skip_15
    b	.L_skip_13
.L_skip_12:
    cmp	r4, #2
    beq	.L_skip_16
    cmp	r4, #2
    bgt	.L_skip_17
    cmp	r4, #1
    beq	.L_skip_18
    b	.L_skip_13
.L_skip_17:
    cmp	r4, #3
    beq	.L_skip_19
    b	.L_skip_13
.L_skip_18:
    add	r0, r3, #0
    movs	r1, #0
    b	.L_skip_20
.L_skip_16:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #2
    b	.L_skip_20
.L_skip_19:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #5
    b	.L_skip_20
.L_skip_10:
    cmp	r4, #2
    beq	.L_skip_21
    cmp	r4, #2
    bgt	.L_skip_22
    cmp	r4, #0
    beq	.L_skip_23
    b	.L_skip_13
.L_skip_22:
    cmp	r4, #3
    beq	.L_skip_24
    b	.L_skip_13
.L_skip_23:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #0
    b	.L_skip_20
.L_skip_21:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #4
    b	.L_skip_20
.L_skip_24:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    b	.L_skip_25
.L_skip_14:
    cmp	r4, #1
    beq	.L_skip_26
    cmp	r4, #1
    bgt	.L_skip_27
    cmp	r4, #0
    beq	.L_skip_28
    b	.L_skip_13
.L_skip_27:
    cmp	r4, #3
    beq	.L_skip_29
    b	.L_skip_13
.L_skip_28:
    add	r0, r3, #0
    movs	r1, #2
    b	.L_skip_20
.L_skip_26:
    add	r0, r3, #0
    movs	r1, #4
    b	.L_skip_20
.L_skip_29:
    add	r0, r3, #0
    movs	r1, #1
    b	.L_skip_20
.L_skip_15:
    cmp	r4, #1
    beq	.L_skip_25
    cmp	r4, #1
    bgt	.L_skip_30
    cmp	r4, #0
    beq	.L_skip_31
    b	.L_skip_13
.L_skip_30:
    cmp	r4, #2
    beq	.L_skip_32
    b	.L_skip_13
.L_skip_31:
    add	r0, r3, #0
    movs	r1, #5
    b	.L_skip_20
.L_skip_25:
    add	r0, r3, #0
    movs	r1, #3
.L_skip_20:
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_13
.L_skip_32:
    movs	r0, #8
    orr	r2, r0
    strb	r2, [r3, #19]
    add	r0, r3, #0
    movs	r1, #1
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_13:
    ldr	r0, =DuelFieldState + 0x4C
    add	r4, r0, #0
    sub	r4, #76
    ldrh	r2, [r4, #12]
    lsl	r1, r2, #16
    ldrh	r2, [r4, #10]
    orr	r1, r2
    ldr	r2, [sp, #0]
    movs	r3, #0
    bl	F_080E527C
    movs	r0, #0
    strh	r0, [r4, #6]
    cmp	sl, r9
    beq	.L_skip_33
    movs	r0, #4
    bl	PlaySfx
.L_skip_33:
    ldr	r1, =DuelState
    b	.L_skip_34
    .ltorg
.L_skip_4:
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
    bne	.L_skip_35
    strh	r0, [r5, #6]
    mov	r1, r8
.L_skip_34:
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
.L_skip_35:
    movs	r0, #0
.L_skip_5:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
