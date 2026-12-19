.file "_F_080C56EC.S"
.thumb
F_080C56EC:
    push	{lr}
    ldr	r0, =PdaScreen
    ldrb	r0, [r0, #16]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #7
    bhi	.L_case_3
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
    .word .L_case_3
    .word .L_case_5
    .word .L_case_3
    .word .L_case_6
.L_case:
    bl	F_080C4E78
    cmp	r0, #0
    beq	.L_case_3
    ldr	r0, =PdaScreen
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #1
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    movs	r0, #0
    bl	F_080B0234
    cmp	r0, #0
    beq	.L_case_3
    ldr	r0, =PdaScreen
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #3
    b	.L_skip
    .ltorg
.L_case_4:
    bl	F_080B0744
    cmp	r0, #0
    beq	.L_case_3
    ldr	r0, =PdaScreen
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #5
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    bl	F_080B06F4
    cmp	r0, #0
    beq	.L_case_3
    bl	F_080C6CF0
    ldr	r0, =PdaScreen
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #7
.L_skip:
    orr	r1, r2
    strb	r1, [r0, #16]
    b	.L_case_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    bl	F_080C51C4
    cmp	r0, #0
    beq	.L_case_3
    ldr	r2, =PdaScreen
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #16]
    and	r0, r1
    strb	r0, [r2, #16]
    movs	r3, #0
    str	r3, [r2, #20]
    movs	r0, #97
    neg	r0, r0
    ldrb	r1, [r2, #1]
    and	r0, r1
    strb	r0, [r2, #1]
    ldr	r0, [r2, #0]
    ldr	r1, =~PdaScreen_unk_0_15_MASK
    and	r0, r1
    movs	r1, #240
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r2, #0]
    strh	r3, [r2, #4]
.L_case_3:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
