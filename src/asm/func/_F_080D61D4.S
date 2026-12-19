.file "_F_080D61D4.S"
.thumb
F_080D61D4:
    push	{lr}
    ldr	r0, =ScreenWork
    ldr	r0, [r0, #16]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #4
    bhi	.L_skip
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
.L_case:
    bl	F_080D57A8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =ScreenWork
    ldr	r0, [r2, #16]
    ldr	r1, =~ScreenWork_unk_10_12_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #5
    b	.L_skip_2
    .ltorg
.L_case_2:
    .hword 0xF7FF
    .hword 0xFAD6, 0x0400   @ @	<UNDEFINED> instruction: 0xfad60400
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =ScreenWork
    ldr	r0, [r2, #16]
    ldr	r1, =~ScreenWork_unk_10_12_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #6
    b	.L_skip_2
    .ltorg
.L_case_3:
    .hword 0xF7FF
    .hword 0xFF62, 0x0400   @ vshl.u32	d16, d0, d2
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =ScreenWork
    ldr	r0, [r2, #16]
    ldr	r1, =~ScreenWork_unk_10_12_MASK
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #6
    b	.L_skip_2
    .ltorg
.L_case_4:
    .hword 0xF7FF
    .hword 0xFF84, 0x0400   @ vraddhn.i16	d0, q2, q0
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =ScreenWork
    ldr	r0, [r2, #16]
    ldr	r1, =~ScreenWork_unk_10_12_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #7
.L_skip_2:
    orr	r0, r1
    str	r0, [r2, #16]
    b	.L_skip
    .ltorg
.L_case_5:
    .hword 0xF7FF
    .hword 0xFF88, 0x0400   @ vraddhn.i16	d0, q4, q0
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
