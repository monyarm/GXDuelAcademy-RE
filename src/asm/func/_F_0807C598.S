.file "_F_0807C598.S"
.thumb
F_0807C598:
    push	{r4, r5, r6, lr}
    movs	r3, #0
    ldr	r0, =DuelFieldState
    movs	r1, #144
    lsl	r1, r1, #1
    ldrh	r2, [r0, #4]
    and	r1, r2
    movs	r2, #128
    lsl	r2, r2, #1
    add	r4, r0, #0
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
    beq	.L_skip_3
.L_skip_2:
    add	r5, r4, #0
    add	r5, #40
    add	r4, #41
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #8
    ldrb	r2, [r5, #0]
    orr	r0, r2
    bl	GetFieldCursorPosition
    add	r6, r0, #0
    ldr	r0, =0x0000FFFF
    and	r6, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #8
    ldrb	r5, [r5, #0]
    orr	r0, r5
    bl	GetFieldCursorPosition
    lsr	r1, r0, #16
    movs	r2, #0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_4
    movs	r2, #1
    add	r6, #2
    add	r1, #4
.L_skip_4:
    sub	r0, r1, #4
    lsl	r0, r0, #16
    orr	r6, r0
    lsl	r2, r2, #10
    movs	r0, #14
    orr	r2, r0
    add	r0, r6, #0
    movs	r1, #128
    bl	AddOamEntry
    b	.L_skip_5
    .ltorg
.L_skip_3:
    ldr	r0, =0x0000FEFF
    ldrh	r2, [r4, #4]
    and	r0, r2
    strh	r0, [r4, #4]
.L_skip_5:
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
.L_skip_6:
    bl	F_080981B4
.L_skip_7:
    ldr	r1, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r0
    movs	r0, #28
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #12
    bne	.L_skip_8
    ldr	r1, =DuelFieldState
    movs	r0, #32
    ldrh	r1, [r1, #4]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
.L_skip_8:
    ldr	r1, =DuelState
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
.L_skip_9:
    bl	DrawAttackerMarks
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r1, =DuelFieldState
    ldr	r0, =0x0000FF7F
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
.L_skip_11:
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_12
    movs	r0, #32
    ldrb	r1, [r1, #31]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
.L_skip_12:
    bl	DrawPlacesToChoose
    bl	F_0807C4D0
    bl	F_0807BDE0
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
