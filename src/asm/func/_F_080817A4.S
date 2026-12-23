.file "_F_080817A4.S"
.thumb
F_080817A4:
    push	{r4, r5, r6, r7, lr}
    movs	r7, #0
    movs	r3, #0
    ldr	r1, =UnkRam_02028240
    movs	r0, #1
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_return
.L_skip:
    ldr	r0, =DuelFieldState
    movs	r1, #144
    lsl	r1, r1, #1
    ldrh	r2, [r0, #4]
    and	r1, r2
    movs	r2, #128
    lsl	r2, r2, #1
    add	r4, r0, #0
    cmp	r1, r2
    bne	.L_skip_2
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    movs	r3, #1
.L_skip_2:
    cmp	r3, #0
    bne	.L_skip_3
    ldr	r1, =DuelState
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
.L_skip_3:
    add	r5, r4, #0
    add	r5, #40
    add	r4, #41
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #8
    ldrb	r2, [r5, #0]
    orr	r0, r2
    bl	F_08080BE8
    add	r6, r0, #0
    ldr	r0, =0x0000FFFF
    and	r6, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #8
    ldrb	r5, [r5, #0]
    orr	r0, r5
    bl	F_08080BE8
    lsr	r1, r0, #16
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_5
    cmp	r0, #5
    beq	.L_skip_6
    b	.L_skip_7
    .ltorg
.L_skip_5:
    movs	r7, #1
    b	.L_skip_7
.L_skip_6:
    add	r6, #4
    sub	r1, #4
.L_skip_7:
    lsl	r0, r1, #16
    orr	r6, r0
    lsl	r2, r7, #10
    movs	r0, #14
    orr	r2, r0
    add	r0, r6, #0
    movs	r1, #128
    bl	AddOamEntry
    b	.L_skip_8
.L_skip_4:
    ldr	r0, =0x0000FEFF
    ldrh	r2, [r4, #4]
    and	r0, r2
    strh	r0, [r4, #4]
.L_skip_8:
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
.L_skip_9:
    bl	F_080981B4
.L_skip_10:
    ldr	r1, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r0
    movs	r0, #28
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #12
    bne	.L_skip_11
    ldr	r1, =DuelFieldState
    movs	r0, #32
    ldrh	r1, [r1, #4]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
.L_skip_11:
    ldr	r1, =DuelState
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
.L_skip_12:
    bl	DrawAttackerMarksLayout2
    b	.L_skip_14
    .ltorg
.L_skip_13:
    ldr	r1, =DuelFieldState
    ldr	r0, =0x0000FF7F
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
.L_skip_14:
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_15
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
.L_skip_15:
    bl	DrawPlacesToChooseLayout2
    bl	F_080816A8
    bl	F_08080D10
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
