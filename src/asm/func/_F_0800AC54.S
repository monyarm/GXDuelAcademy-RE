.file "_F_0800AC54.S"
.thumb
F_0800AC54:
    push	{lr}
    ldr	r0, =DuelState
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    sub	r0, #11
    cmp	r0, #11
    bhi	.L_skip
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
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
.L_case:
    bl	F_0808D15C
    b	.L_skip_2
.L_case_2:
    bl	F_0808D568
    b	.L_skip_2
.L_case_3:
    bl	F_0808D648
    b	.L_skip_2
.L_case_4:
    movs	r0, #1
    bl	F_0808DAA0
    b	.L_skip_2
.L_case_5:
    movs	r0, #0
    bl	F_0808DAA0
    b	.L_skip_2
.L_case_6:
    bl	F_0808E044
    b	.L_skip_2
.L_case_7:
    movs	r0, #0
    bl	F_0808D938
    b	.L_skip_2
.L_case_8:
    movs	r0, #1
    bl	F_0808D938
    b	.L_skip_2
.L_case_9:
    bl	F_0808D9F4
    b	.L_skip_2
.L_case_10:
    bl	F_0808E218
    b	.L_skip_2
.L_case_11:
    bl	F_0808DE54
    b	.L_skip_2
.L_case_12:
    bl	F_0808D728
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_3
.L_skip:
    movs	r0, #1
.L_skip_3:
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =DuelState
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r1, #1]
    and	r0, r2
    strb	r0, [r1, #1]
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
