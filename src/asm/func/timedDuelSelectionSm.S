.file "timedDuelSelectionSm.S"
.thumb
TimedDuelSelectionSm:
    push	{lr}
    ldr	r2, =TimedDuelScreen
    ldrb	r1, [r2, #11]
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	TimedDuelPackChoiceSm
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #32
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    bl	TimedDuelRulesPopupSm
    b	.L_skip_2
.L_skip_3:
    ldrb	r2, [r2, #12]
    lsl	r0, r2, #26
    lsr	r0, r0, #28
    cmp	r0, #5
    bhi	.L_skip_2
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
    bl	F_080C87A0
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =TimedDuelScreen
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #10]
    and	r0, r1
    strb	r0, [r2, #10]
    movs	r0, #61
    neg	r0, r0
    ldrb	r1, [r2, #12]
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r2, #12]
    movs	r0, #1
    bl	F_080C9A50
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
    bl	F_080C9A50
    b	.L_skip_2
.L_case_2:
    bl	F_080C8C7C
    b	.L_skip_2
.L_case_3:
    bl	F_080C8D98
    b	.L_skip_2
.L_case_4:
    bl	F_080C8ED8
    b	.L_skip_2
.L_case_5:
    bl	F_080C9034
    b	.L_skip_2
.L_case_6:
    bl	F_080C8804
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #1
    b	.L_return
.L_skip_5:
    movs	r0, #0
    bl	F_080C9A50
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
