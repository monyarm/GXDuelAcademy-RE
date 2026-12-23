.file "_F_0807DBD4.S"
.thumb
F_0807DBD4:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r4, =DuelState
    ldrb	r1, [r4, #16]
    lsl	r0, r1, #31
    lsr	r6, r0, #31
    lsr	r5, r1, #1
    ldrb	r1, [r4, #17]
    lsl	r0, r1, #26
    lsr	r1, r0, #26
    ldrb	r0, [r4, #14]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    add	r0, r2, #0
    bl	F_08090860
    ldrb	r0, [r4, #14]
    add	r0, #1
    strb	r0, [r4, #14]
    b	.L_skip_3
.L_skip_2:
    lsl	r0, r6, #7
    orr	r0, r5
    lsl	r1, r1, #8
    orr	r0, r1
    bl	PlaceToCursor
    bl	GetPlacePoint
    lsl	r1, r0, #16
    lsr	r2, r1, #16
    add	r1, r2, #0
    add	r1, #8
    lsr	r0, r0, #16
    add	r0, #4
    cmp	r5, #5
    bne	.L_skip_4
    cmp	r6, #0
    bne	.L_skip_4
    add	r1, r2, #6
.L_skip_4:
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
    bne	.L_skip_3
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
