.file "drawFieldMarksLayout0.S"
.thumb
DrawFieldMarksLayout0:
    push	{r4, r5, r6, lr}
    sub	sp, #4
    movs	r3, #0
    ldr	r0, =DuelFieldState
    movs	r1, #144
    lsl	r1, r1, #1
    ldrh	r2, [r0, #4]
    and	r1, r2
    movs	r2, #128
    lsl	r2, r2, #1
    add	r5, r0, #0
    cmp	r1, r2
    bne	.L_skip
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r3, #1
.L_skip:
    cmp	r3, #0
    bne	.L_skip_2
    ldr	r1, =DuelState
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r2, =PointingHandLayout0
    ldrb	r3, [r2, #0]
    movs	r0, #2
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #1
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =DuelFieldState
    add	r0, #41
    ldrb	r0, [r0, #0]
    cmp	r0, #5
    bls	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    lsl	r0, r0, #2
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
    .word .L_case_6
.L_case:
    ldr	r1, =PointingHandLayout0
    movs	r0, #128
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_8:
    ldr	r1, =sprites_field_hands + 0x2400
    movs	r0, #16
    str	r0, [sp, #0]
    add	r0, r2, #0
    movs	r2, #4
    movs	r3, #4
    bl	CopyTilesToObjColumns
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r1, =PointingHandLayout0
    movs	r0, #129
    lsl	r0, r0, #7
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_9:
    ldr	r1, =sprites_field_hands + 0x2000
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r1, =PointingHandLayout0
    movs	r0, #129
    lsl	r0, r0, #7
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_11
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_11:
    ldr	r1, =sprites_field_hands + 0x1C00
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r1, =PointingHandLayout0
    movs	r0, #129
    lsl	r0, r0, #7
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_12
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_12:
    ldr	r1, =sprites_field_hands + 0x1800
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r1, =PointingHandLayout0
    movs	r0, #129
    lsl	r0, r0, #7
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_13
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_13:
    ldr	r1, =sprites_field_hands + 0x1400
.L_skip_10:
    movs	r0, #16
    str	r0, [sp, #0]
    add	r0, r2, #0
    movs	r2, #4
    movs	r3, #2
    bl	CopyTilesToObjColumns
    b	.L_skip_7
    .ltorg
.L_case_6:
    ldr	r1, =PointingHandLayout0
    movs	r0, #64
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_14
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_14:
    ldr	r1, =sprites_field_hands + 0x1000
    movs	r0, #16
    str	r0, [sp, #0]
    add	r0, r2, #0
    movs	r2, #2
    movs	r3, #2
    bl	CopyTilesToObjColumns
.L_skip_7:
    ldr	r1, =PointingHandLayout0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r5, =DuelFieldState
.L_skip_5:
    add	r6, r5, #0
    add	r6, #40
    add	r5, #41
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #8
    ldrb	r2, [r6, #0]
    orr	r0, r2
    bl	GetPlacePoint
    add	r4, r0, #0
    ldr	r0, =0x0000FFFF
    and	r4, r0
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #8
    ldrb	r6, [r6, #0]
    orr	r0, r6
    bl	GetPlacePoint
    lsr	r0, r0, #16
    lsl	r3, r0, #16
    orr	r3, r4
    ldr	r1, =PointingHandLayout0
    ldrh	r4, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r2, #142
    cmp	r0, #0
    bne	.L_skip_15
    movs	r2, #14
.L_skip_15:
    add	r0, r3, #0
    add	r1, r4, #0
    bl	AddOamEntry
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x0000FEFF
    ldrh	r1, [r5, #4]
    and	r0, r1
    strh	r0, [r5, #4]
    ldr	r1, =PointingHandLayout0
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_16:
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_17
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
.L_skip_17:
    bl	F_080981B4
.L_skip_18:
    ldr	r1, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r0
    movs	r0, #28
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #12
    bne	.L_skip_19
    ldr	r1, =DuelFieldState
    movs	r0, #32
    ldrh	r1, [r1, #4]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_19
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_20
.L_skip_19:
    ldr	r1, =DuelState
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_21
.L_skip_20:
    bl	DrawAttackerMarksLayout0
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldr	r1, =DuelFieldState
    ldr	r0, =0x0000FF7F
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
.L_skip_22:
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_23
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_24
.L_skip_23:
    bl	F_0807DF24
    bl	DrawNegatedMarkLayout0
    bl	F_0807DFB0
.L_skip_24:
    add	sp, #4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
