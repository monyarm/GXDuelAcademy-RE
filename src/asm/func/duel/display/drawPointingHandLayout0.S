.file "drawPointingHandLayout0.S"
.thumb
DrawPointingHandLayout0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    ldr	r4, [sp, #28]
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    lsl	r1, r1, #24
    lsr	r6, r1, #24
    lsl	r2, r2, #24
    lsr	r7, r2, #24
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    mov	r8, r3
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    cmp	r6, #0
    beq	.L_skip
    cmp	r6, #1
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    b	.L_case_2
.L_skip:
    cmp	r7, #15
    bls	.L_skip_4
    b	.L_case_2
.L_skip_4:
    lsl	r0, r7, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_3
    .word .L_case_3
    .word .L_case
    .word .L_case
    .word .L_case_4
.L_case_4:
    cmp	r5, #0
    beq	.L_skip_5
    cmp	r5, #1
    beq	.L_skip_6
    b	.L_case_2
.L_skip_5:
    ldr	r1, =PointingHandLayout0
    movs	r0, #128
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_7:
    lsl	r1, r4, #7
    ldr	r0, =sprites_field_hands + 0x2400
    add	r1, r1, r0
    movs	r0, #16
    str	r0, [sp, #0]
    add	r0, r2, #0
    movs	r2, #4
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r1, =PointingHandLayout0
    ldr	r0, =0x00008080
    strh	r0, [r1, #2]
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_9:
    lsl	r1, r4, #6
    ldr	r0, =sprites_field_hands + 0x4000
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    cmp	r5, #0
    beq	.L_skip_11
    cmp	r5, #1
    beq	.L_skip_12
    b	.L_case_2
.L_skip_11:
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
    lsl	r1, r4, #7
    ldr	r0, =sprites_field_hands + 0x2000
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r1, =PointingHandLayout0
    ldr	r0, =0x00008080
    strh	r0, [r1, #2]
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_15
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_15:
    lsl	r1, r4, #6
    ldr	r0, =sprites_field_hands + 0x4000
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    cmp	r5, #0
    beq	.L_skip_16
    cmp	r5, #1
    beq	.L_skip_17
    b	.L_case_2
.L_skip_16:
    ldr	r1, =PointingHandLayout0
    movs	r0, #129
    lsl	r0, r0, #7
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_18
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_18:
    lsl	r1, r4, #7
    ldr	r0, =sprites_field_hands + 0x1C00
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r1, =PointingHandLayout0
    ldr	r0, =0x00008080
    strh	r0, [r1, #2]
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_19
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_19:
    lsl	r1, r4, #6
    ldr	r0, =sprites_field_hands + 0x3800
.L_skip_10:
    add	r1, r1, r0
    movs	r0, #16
    str	r0, [sp, #0]
    add	r0, r2, #0
    movs	r2, #2
.L_skip_8:
    movs	r3, #4
    bl	CopyTilesToObjColumns
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r7, #15
    bls	.L_skip_20
    b	.L_case_2
.L_skip_20:
    lsl	r0, r7, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_5
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_6
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_5
    .word .L_case_6
    .word .L_case_6
    .word .L_case_5
    .word .L_case_5
    .word .L_case_7
.L_case_7:
    cmp	r5, #0
    beq	.L_skip_21
    cmp	r5, #1
    beq	.L_skip_22
    b	.L_case_2
.L_skip_21:
    ldr	r1, =PointingHandLayout0
    movs	r0, #64
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_23
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_23:
    lsl	r1, r4, #6
    ldr	r0, =sprites_field_hands + 0x1000
    add	r1, r1, r0
    movs	r0, #16
    str	r0, [sp, #0]
    add	r0, r2, #0
    movs	r2, #2
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    ldr	r1, =PointingHandLayout0
    movs	r0, #64
    strh	r0, [r1, #2]
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_25
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_25:
    lsl	r1, r4, #6
    ldr	r0, =sprites_field_hands + 0x2C00
    add	r1, r1, r0
    movs	r0, #16
    str	r0, [sp, #0]
    add	r0, r2, #0
    movs	r2, #2
    b	.L_skip_24
    .ltorg
.L_case_6:
    cmp	r5, #0
    beq	.L_skip_26
    cmp	r5, #1
    beq	.L_skip_27
    b	.L_case_2
.L_skip_26:
    ldr	r1, =PointingHandLayout0
    movs	r0, #129
    lsl	r0, r0, #7
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_28
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_28:
    lsl	r1, r4, #7
    ldr	r0, =sprites_field_hands + 0x1400
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    ldr	r1, =PointingHandLayout0
    movs	r0, #64
    strh	r0, [r1, #2]
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_29
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_29:
    lsl	r1, r4, #6
    ldr	r0, =sprites_field_hands + 0x2C00
    add	r1, r1, r0
    movs	r0, #16
    str	r0, [sp, #0]
    add	r0, r2, #0
    movs	r2, #2
    b	.L_skip_24
    .ltorg
.L_case_5:
    cmp	r5, #0
    beq	.L_skip_30
    cmp	r5, #1
    beq	.L_skip_31
    b	.L_case_2
.L_skip_30:
    ldr	r1, =PointingHandLayout0
    movs	r0, #129
    lsl	r0, r0, #7
    strh	r0, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_32
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_32:
    lsl	r1, r4, #7
    ldr	r0, =sprites_field_hands + 0x1800
.L_skip_14:
    add	r1, r1, r0
    movs	r0, #16
    str	r0, [sp, #0]
    add	r0, r2, #0
    movs	r2, #4
.L_skip_24:
    movs	r3, #2
    bl	CopyTilesToObjColumns
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    ldr	r1, =PointingHandLayout0
    ldr	r0, =0x00008080
    strh	r0, [r1, #2]
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =OBJ_VRAM + 0x11C0
    cmp	r0, #0
    bne	.L_skip_33
    ldr	r2, =OBJ_VRAM + 0x1C0
.L_skip_33:
    lsl	r1, r4, #6
    ldr	r0, =sprites_field_hands + 0x3000
    add	r1, r1, r0
    movs	r0, #16
    str	r0, [sp, #0]
    add	r0, r2, #0
    movs	r2, #2
    movs	r3, #4
    bl	CopyTilesToObjColumns
.L_case_2:
    movs	r0, #1
    and	r0, r6
    lsl	r0, r0, #7
    movs	r1, #127
    and	r1, r7
    orr	r0, r1
    mov	r2, r8
    lsl	r1, r2, #8
    orr	r0, r1
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetPlacePoint
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    lsr	r2, r0, #16
    cmp	r5, #0
    beq	.L_skip_34
    cmp	r7, #15
    bne	.L_skip_35
    cmp	r6, #0
    beq	.L_skip_36
    cmp	r6, #1
    beq	.L_skip_37
    b	.L_skip_34
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    add	r0, r1, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    b	.L_skip_34
.L_skip_37:
    add	r0, r1, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    b	.L_skip_38
.L_skip_35:
    cmp	r6, #0
    beq	.L_skip_39
    cmp	r6, #1
    beq	.L_skip_38
    b	.L_skip_34
.L_skip_39:
    add	r0, r2, #0
    sub	r0, #16
    b	.L_skip_40
.L_skip_38:
    add	r0, r2, #0
    sub	r0, #8
.L_skip_40:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_34:
    lsl	r3, r2, #16
    orr	r3, r1
    ldr	r1, =PointingHandLayout0
    ldrh	r4, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r2, #142
    cmp	r0, #0
    bne	.L_skip_41
    movs	r2, #14
.L_skip_41:
    add	r0, r3, #0
    add	r1, r4, #0
    bl	AddOamEntry
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
