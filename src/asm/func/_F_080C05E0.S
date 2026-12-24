.file "_F_080C05E0.S"
.thumb
F_080C05E0:
    push	{lr}
    ldr	r0, =TrunkScreen
    ldrb	r1, [r0, #3]
    lsr	r2, r1, #4
    movs	r1, #15
    ldrb	r0, [r0, #4]
    and	r1, r0
    lsl	r0, r1, #4
    orr	r0, r2
    cmp	r0, #12
    bhi	.L_case_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_5
    .word .L_case_6
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_7
.L_case:
    bl	F_080BFB2C
    b	.L_skip
.L_case_4:
    bl	ShowTrunkCardDetail
    b	.L_skip_2
.L_case_5:
    bl	ScrollTrunkBox
    b	.L_skip_2
.L_case_3:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_card_motion
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_skip_2
    bl	F_080C10B0
.L_skip:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_case_6:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_card_motion
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_skip_2
    bl	TrunkScrollBarKeys
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    bl	F_080C0D10
    b	.L_skip_2
.L_case_2:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
