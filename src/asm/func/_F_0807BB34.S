.file "_F_0807BB34.S"
.thumb
F_0807BB34:
    push	{lr}
    ldr	r1, =DuelState
    ldr	r0, [r1, #8]
    sub	r0, #1
    add	r2, r1, #0
    cmp	r0, #6
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
    .word .L_case_4
.L_case:
    ldrb	r0, [r2, #8]
    bl	ShowCardLeave
    b	.L_skip_2
.L_case_3:
    ldr	r0, =ActionQueue
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #15
    bl	ShowDeckShuffleLayout1
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r0, =ActionQueue
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #15
    bl	F_0807BA34
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r0, =ActionQueue
    ldrh	r0, [r0, #2]
    bl	F_0807BABC
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
