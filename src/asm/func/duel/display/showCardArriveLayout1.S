.file "showCardArriveLayout1.S"
.thumb
ShowCardArriveLayout1:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r5, =DuelState
    ldrb	r1, [r5, #16]
    lsl	r0, r1, #31
    lsr	r2, r0, #31
    lsr	r3, r1, #1
    ldrb	r1, [r5, #17]
    lsl	r0, r1, #26
    lsr	r1, r0, #26
    ldrb	r0, [r5, #14]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    add	r0, r4, #0
    bl	LoadArrivingCardAnimation
    b	.L_skip_3
.L_skip_2:
    lsl	r0, r2, #7
    orr	r0, r3
    lsl	r1, r1, #8
    orr	r0, r1
    bl	PlaceToCursor
    bl	GetFieldCursorPosition
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    add	r1, #4
    lsr	r0, r0, #16
    add	r0, #4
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
    bne	.L_skip_4
.L_skip_3:
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
