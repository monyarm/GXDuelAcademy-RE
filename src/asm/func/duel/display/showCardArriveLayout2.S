.file "showCardArriveLayout2.S"
.thumb
ShowCardArriveLayout2:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    ldr	r5, =DuelState
    ldrb	r1, [r5, #16]
    lsl	r0, r1, #31
    lsr	r4, r0, #31
    lsr	r6, r1, #1
    ldrb	r1, [r5, #17]
    lsl	r0, r1, #26
    lsr	r7, r0, #26
    ldrb	r2, [r5, #14]
    add	r1, r2, #0
    cmp	r1, #1
    beq	.L_skip
    cmp	r1, #1
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r1, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    add	r0, r3, #0
    bl	LoadArrivingCardAnimation
    lsl	r0, r4, #7
    orr	r0, r6
    lsl	r1, r7, #8
    orr	r0, r1
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #24
    bl	ScrollViewToRow
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_skip_6
    ldr	r0, =FieldView
    strb	r1, [r0, #6]
.L_skip_6:
    ldr	r1, =FieldView
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    strb	r2, [r5, #14]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #2
    b	.L_skip_9
.L_skip:
    ldr	r0, =FieldView
    ldrb	r0, [r0, #10]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_8
    add	r0, r2, #1
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    lsl	r0, r4, #7
    orr	r0, r6
    lsl	r1, r7, #8
    orr	r0, r1
    bl	PlaceToCursor
    bl	GetPlacePositionLayout2
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    lsr	r0, r0, #16
    add	r0, #8
    ldr	r4, =DuelFieldState + 0x4C
    lsl	r0, r0, #16
    orr	r1, r0
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
    ldrb	r0, [r5, #14]
    add	r0, #1
.L_skip_9:
    strb	r0, [r5, #14]
.L_skip_8:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
