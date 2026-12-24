.file "openPuzzleLevel.S"
.thumb
OpenPuzzleLevel:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r6, =TimedDuelScreen
    ldrb	r3, [r6, #23]
    lsl	r2, r3, #28
    lsr	r1, r2, #28
    lsl	r0, r1, #1
    add	r0, r0, r1
    add	r0, #3
    lsl	r0, r0, #3
    mov	r8, r0
    mov	r9, r8
    ldrb	r0, [r6, #27]
    lsr	r1, r0, #7
    movs	r7, #7
    add	r0, r7, #0
    ldrb	r4, [r6, #28]
    and	r0, r4
    lsl	r5, r0, #1
    orr	r5, r1
    cmp	r5, #1
    beq	.L_skip
    cmp	r5, #1
    bgt	.L_skip_2
    cmp	r5, #0
    beq	.L_skip_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r5, #2
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r5, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_return
.L_skip_3:
    bl	SlideOutPuzzleLevels
    cmp	r0, #0
    beq	.L_skip_8
    strh	r5, [r6, #30]
    ldrb	r3, [r6, #27]
    lsr	r0, r3, #7
    add	r1, r7, #0
    ldrb	r2, [r6, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r0
    add	r1, #1
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    movs	r0, #1
    and	r2, r0
    lsl	r2, r2, #7
    movs	r0, #127
    and	r0, r3
    orr	r0, r2
    strb	r0, [r6, #27]
    lsr	r1, r1, #17
    and	r1, r7
    movs	r0, #8
    neg	r0, r0
    ldrb	r3, [r6, #28]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #28]
    ldr	r0, =VRAM + 0x800
    movs	r1, #128
    lsl	r1, r1, #5
    bl	FastClearMemory
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r4, [r6, #23]
    lsl	r2, r4, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    add	r1, r0, #0
    mov	r0, r8
    bl	DrawPuzzleLevelTitle
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r6, [r6, #23]
    lsl	r2, r6, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    add	r2, r0, #0
    movs	r0, #0
    mov	r1, r8
    bl	DrawPuzzleLevelBar
    b	.L_return
    .ltorg
.L_skip_8:
    ldrh	r0, [r6, #30]
    cmp	r0, #1
    bhi	.L_skip_9
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r6, [r6, #23]
    lsl	r2, r6, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    add	r1, r0, #0
    mov	r0, r8
    bl	DrawPuzzleLevelTitle
.L_skip_9:
    movs	r0, #0
    bl	DrawPuzzleLevels
    b	.L_return
.L_skip:
    mov	r1, r8
    sub	r1, #20
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldrh	r0, [r6, #30]
    add	r0, #1
    strh	r0, [r6, #30]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsr	r1, r1, #19
    cmp	r0, r1
    bls	.L_skip_10
    movs	r0, #136
    lsl	r0, r0, #1
    bl	StartLineScroll
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r3, [r6, #23]
    lsl	r2, r3, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	CountPuzzlesInLevel
    movs	r1, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r6, #24]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #24]
    movs	r2, #15
    ldrb	r3, [r6, #23]
    and	r2, r3
    strb	r2, [r6, #23]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #24]
    and	r0, r1
    strb	r0, [r6, #24]
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    ldrh	r2, [r6, #24]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    bl	LoadPuzzlePlates
    movs	r0, #0
    strh	r0, [r6, #30]
    ldrb	r3, [r6, #27]
    lsr	r0, r3, #7
    add	r1, r7, #0
    ldrb	r2, [r6, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r0
    add	r1, #1
    and	r5, r1
    lsl	r2, r5, #7
    movs	r0, #127
    and	r0, r3
    orr	r0, r2
    strb	r0, [r6, #27]
    lsr	r1, r1, #1
    and	r1, r7
    movs	r0, #8
    neg	r0, r0
    ldrb	r3, [r6, #28]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #28]
    mov	r0, r8
    sub	r4, r0, r4
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r3, [r6, #23]
    lsl	r2, r3, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    add	r1, r0, #0
    add	r0, r4, #0
    bl	DrawPuzzleLevelTitle
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldrh	r0, [r6, #30]
    lsl	r4, r0, #3
    mov	r1, r9
    sub	r4, r1, r4
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    add	r1, r0, #0
    add	r0, r4, #0
    bl	DrawPuzzleLevelTitle
    ldrh	r2, [r6, #30]
    lsl	r4, r2, #3
    mov	r3, r9
    sub	r4, r3, r4
.L_skip_11:
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r6, [r6, #23]
    lsl	r2, r6, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    add	r2, r0, #0
    movs	r0, #0
    add	r1, r4, #0
    bl	DrawPuzzleLevelBar
    b	.L_return
.L_skip_5:
    bl	SlideInPuzzles
    cmp	r0, #0
    beq	.L_skip_12
    ldrb	r3, [r6, #27]
    lsr	r0, r3, #7
    add	r1, r7, #0
    ldrb	r4, [r6, #28]
    and	r1, r4
    lsl	r1, r1, #1
    orr	r1, r0
    add	r1, #1
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    movs	r0, #1
    and	r2, r0
    lsl	r2, r2, #7
    movs	r0, #127
    and	r0, r3
    orr	r0, r2
    strb	r0, [r6, #27]
    lsr	r1, r1, #17
    and	r1, r7
    movs	r0, #8
    neg	r0, r0
    add	r2, r4, #0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #28]
    movs	r0, #1
    bl	DrawPuzzles
    b	.L_return
.L_skip_12:
    movs	r0, #0
    bl	DrawPuzzles
    b	.L_return
.L_skip_7:
    ldrh	r1, [r6, #30]
    lsl	r0, r1, #19
    lsr	r4, r0, #16
    cmp	r4, #39
    bhi	.L_skip_13
    add	r0, r1, #1
    strh	r0, [r6, #30]
    ldr	r1, =REG_BG2VOFS
    add	r0, r4, #0
    add	r0, #216
    strh	r0, [r1, #0]
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r1, =REG_BG2VOFS
    movs	r0, #0
    strh	r0, [r1, #0]
    lsl	r0, r3, #24
    lsr	r0, r0, #28
    movs	r4, #15
    ldrb	r3, [r6, #24]
    and	r4, r3
    lsl	r4, r4, #4
    orr	r4, r0
    add	r5, r4, #1
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r4, #0
    bl	GetPuzzleId
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r5, #0
    bl	ShowPuzzleTitle
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r4, #128
    lsl	r4, r4, #4
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    strh	r0, [r6, #30]
    movs	r1, #127
    ldrb	r0, [r6, #27]
    and	r1, r0
    movs	r0, #8
    neg	r0, r0
    ldrb	r2, [r6, #28]
    and	r0, r2
    strb	r0, [r6, #28]
    movs	r0, #121
    neg	r0, r0
    and	r1, r0
    movs	r0, #32
    orr	r1, r0
    strb	r1, [r6, #27]
.L_skip_14:
    movs	r0, #1
    bl	DrawPuzzles
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
