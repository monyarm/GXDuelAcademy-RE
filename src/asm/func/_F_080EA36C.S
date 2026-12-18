.file "_F_080EA36C.S"
.thumb
F_080EA36C:
    push	{lr}
    ldr	r1, =TimedDuelScreen
    movs	r0, #16
    ldrb	r2, [r1, #25]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    bl	F_080E97B4
    b	.L_skip_2
    .ltorg
.L_skip:
    ldrb	r1, [r1, #27]
    lsl	r0, r1, #25
    lsr	r0, r0, #28
    cmp	r0, #5
    bhi	.L_skip_2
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
    .word .L_case_5
    .word .L_case_6
.L_case:
    bl	F_080EA540
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =TimedDuelScreen
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #23]
    and	r0, r1
    strb	r0, [r2, #23]
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r2, #27]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r2, #27]
    movs	r0, #1
    bl	F_080EAFB0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
    bl	F_080EAFB0
    b	.L_skip_2
.L_case_2:
    bl	F_080E99C0
    b	.L_skip_2
.L_case_3:
    bl	F_080E9B30
    b	.L_skip_2
.L_case_4:
    bl	F_080E9D84
    b	.L_skip_2
.L_case_5:
    bl	F_080EA084
    b	.L_skip_2
.L_case_6:
    bl	F_080EA5A4
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #1
    b	.L_return
.L_skip_4:
    movs	r0, #0
    bl	F_080EAFB0
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
