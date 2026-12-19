.file "_F_080C63C0.S"
.thumb
F_080C63C0:
    push	{lr}
    ldr	r0, =PdaScreen
    ldrb	r0, [r0, #16]
    lsr	r0, r0, #4
    cmp	r0, #7
    bls	.L_skip
    b	.L_case_3
.L_skip:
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
    .word .L_case_3
    .word .L_case_7
.L_case:
    bl	F_080C6604
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_case_3
.L_skip_2:
    ldr	r0, =PdaScreen
    movs	r1, #15
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #16
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    movs	r0, #1
    movs	r1, #0
    bl	F_08006DD8
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =PdaScreen
    movs	r1, #15
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #48
    b	.L_skip_3
    .ltorg
.L_skip_4:
    ldr	r0, =PdaScreen
    movs	r1, #15
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #64
    b	.L_skip_3
    .ltorg
.L_case_4:
    ldr	r0, =SysState
    movs	r1, #129
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_case_3
    ldr	r0, =PdaScreen
    movs	r1, #15
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #64
    b	.L_skip_3
    .ltorg
.L_case_5:
    bl	F_080C6CF0
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    beq	.L_skip_5
    cmp	r0, #0
    bne	.L_skip_6
.L_skip_5:
    movs	r0, #0
    bl	F_080E6DAC
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #1
    bl	F_080E6DAC
.L_skip_7:
    ldr	r0, =PdaScreen
    movs	r1, #15
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #80
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    bl	F_080C672C
    cmp	r0, #0
    beq	.L_case_3
    ldr	r0, =PdaScreen
    movs	r1, #15
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #112
.L_skip_3:
    orr	r1, r2
    strb	r1, [r0, #16]
    b	.L_case_3
    .ltorg
.L_case_7:
    bl	F_080C51C4
    cmp	r0, #0
    beq	.L_case_3
    ldr	r2, =PdaScreen
    movs	r0, #15
    ldrb	r1, [r2, #16]
    and	r0, r1
    strb	r0, [r2, #16]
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
    movs	r0, #0
    strh	r0, [r2, #4]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
