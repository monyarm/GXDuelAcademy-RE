.file "showPuzzleTitle.S"
.thumb
ShowPuzzleTitle:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r4, =0xFFFFF800
    add	sp, r4
.L_loop:
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    movs	r0, #0
    mov	r9, r0
    ldr	r1, =VRAM + 0x800
    mov	r8, r1
    movs	r4, #0
    ldr	r0, =REG_BG3HOFS
    mov	r2, r9
    strh	r2, [r0, #0]
    ldr	r1, =TimedDuelScreen
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #25]
    and	r0, r2
    strb	r0, [r1, #25]
    ldr	r6, =VRAM + 0x23C0
    movs	r1, #160
    lsl	r1, r1, #1
    add	r0, r6, #0
    bl	FastClearMemory
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r1, #44
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #64
    movs	r1, #2
    bl	InitTextCanvas
    add	r0, r5, #0
    sub	r0, #55
    cmp	r0, #12
    bhi	.L_case_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
.L_loop_2:
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_3
    .word .L_case_3
    .word .L_case
    .word .L_case_3
    .word .L_case_4
    .word .L_case_3
    .word .L_case_4
.L_case:
    ldr	r0, =lesson_titles + 0x30
    lsl	r1, r5, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    mov	r0, sp
    bl	ReplaceCardIdInTemplate
    b	.L_skip
    .ltorg
.L_case_3:
    movs	r4, #128
    lsl	r4, r4, #3
    add	r4, sp
    ldr	r1, =lesson_titles + 0x30
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    add	r0, r4, #0
    bl	ReplaceCardIdInTemplate
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceCardIdInTemplate
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r1, =lesson_titles + 0x30
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    mov	r0, sp
    bl	ReplaceCardIdInTemplate
    movs	r4, #128
    lsl	r4, r4, #3
    add	r4, sp
    add	r0, r4, #0
    mov	r1, sp
    bl	ReplaceCardIdInTemplate
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceCardIdInTemplate
    movs	r4, #1
.L_case_2:
    cmp	r4, #0
    beq	.L_skip_2
.L_skip:
    mov	r0, sp
    bl	GetTextWidth
    cmp	r0, #232
    ble	.L_skip_3
    movs	r0, #1
    mov	r9, r0
.L_skip_3:
    movs	r0, #8
    movs	r1, #3
    movs	r2, #15
    mov	r3, sp
    bl	DrawText
    movs	r0, #8
    movs	r1, #2
    movs	r2, #1
    mov	r3, sp
    bl	DrawText
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, =lesson_titles + 0x30
    lsl	r0, r5, #2
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    bl	GetTextWidth
    cmp	r0, #232
    ble	.L_skip_5
    movs	r1, #1
    mov	r9, r1
.L_skip_5:
    ldr	r3, [r4, #0]
    movs	r0, #8
    movs	r1, #3
    movs	r2, #15
    bl	DrawText
    ldr	r3, [r4, #0]
    movs	r0, #8
    movs	r1, #2
    movs	r2, #1
    bl	DrawText
.L_skip_4:
    ldr	r0, =VRAM + 0xA360
    movs	r1, #0
.L_loop_8:
    bl	CopyTextToBg
    ldr	r1, =TextState
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #128
    lsl	r0, r0, #3
    add	r8, r0
    ldr	r1, =0x0000300C
    add	r0, r1, #0
    mov	r2, r8
    strh	r0, [r2, #2]
    add	r1, #1
    add	r0, r1, #0
    strh	r0, [r2, #4]
    add	r6, #128
    mov	r5, r8
    add	r5, #10
    movs	r4, #2
.L_loop_3:
    add	r0, r7, #0
    movs	r1, #10
    bl	__umodsi3
    add	r0, #2
    movs	r2, #192
    lsl	r2, r2, #6
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r5, #0]
    add	r0, r7, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r5, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_3
    ldr	r5, =0x0000031B
    add	r1, r5, #0
    add	r1, #31
    add	r0, r6, #0
    add	r0, #62
.L_loop_4:
    strh	r1, [r0, #0]
    sub	r1, #1
    sub	r0, #2
    cmp	r0, r6
    bge	.L_loop_4
    movs	r4, #31
    add	r1, r5, #0
    add	r1, #95
    add	r0, r6, #0
    add	r0, #126
.L_loop_5:
    strh	r1, [r0, #0]
    sub	r1, #1
    sub	r0, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_5
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_6
    movs	r1, #128
    lsl	r1, r1, #4
    add	r6, r6, r1
    movs	r1, #160
    lsl	r1, r1, #1
    add	r0, r6, #0
    bl	FastClearMemory
    add	r1, r5, #0
    add	r1, #63
    add	r0, r6, #0
    add	r0, #62
.L_loop_6:
    strh	r1, [r0, #0]
    sub	r1, #1
    sub	r0, #2
    cmp	r0, r6
    bge	.L_loop_6
    ldr	r2, =TimedDuelScreen
    movs	r4, #31
    add	r1, r5, #0
    add	r1, #127
    add	r0, r6, #0
    add	r0, #126
.L_loop_7:
    strh	r1, [r0, #0]
    sub	r1, #1
    sub	r0, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_7
    movs	r0, #32
    ldrb	r1, [r2, #25]
    orr	r0, r1
    strb	r0, [r2, #25]
    ldr	r0, [r2, #24]
    ldr	r1, =~TimedDuelScreen_background_x_MASK
    and	r0, r1
    str	r0, [r2, #24]
.L_skip_6:
    movs	r3, #128
    lsl	r3, r3, #4
    add	sp, r3
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
