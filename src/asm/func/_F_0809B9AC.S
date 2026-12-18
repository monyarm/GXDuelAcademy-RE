.file "_F_0809B9AC.S"
.thumb
F_0809B9AC:
    push	{lr}
    ldr	r0, =DuelState
    ldr	r1, =0x00000437
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #4
    sub	r0, #1
    cmp	r0, #11
    bhi	.L_return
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
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case
.L_case_2:
    ldr	r0, =DuelSettings
    ldrb	r0, [r0, #0]
    cmp	r0, #3
    beq	.L_return
    bl	F_0809ACA8
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    bl	F_0809AB78
    b	.L_return
.L_case_7:
    ldr	r0, =DuelSettings
    ldrb	r0, [r0, #0]
    cmp	r0, #3
    beq	.L_return
    bl	F_0809B488
    b	.L_return
    .ltorg
.L_case_8:
    bl	F_0809B590
    b	.L_return
.L_case_9:
    bl	F_0809B6B4
    b	.L_return
.L_case_10:
    bl	F_0809B800
    b	.L_return
.L_case_4:
    bl	F_0809ADCC
    b	.L_return
.L_case_5:
    bl	F_0809AFB0
    b	.L_return
.L_case_6:
    bl	F_0809B1E4
    b	.L_return
.L_case:
    bl	F_0809B910
.L_return:
    pop	{r0}
    bx	r0
