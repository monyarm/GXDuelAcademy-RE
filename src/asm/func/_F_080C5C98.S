.file "_F_080C5C98.S"
.thumb
F_080C5C98:
    push	{r4, lr}
    ldr	r1, =PdaScreen
    ldrb	r2, [r1, #16]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    add	r3, r1, #0
    cmp	r0, #5
    bls	.L_skip
    b	.L_case_5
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
.L_case:
    bl	F_080C4E78
    cmp	r0, #0
    beq	.L_case_5
    ldr	r0, =PdaScreen
    movs	r1, #16
    neg	r1, r1
    ldrb	r4, [r0, #16]
    and	r1, r4
    movs	r2, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r4, =PdaScreen + PdaScreen_unk_12
    add	r0, r4, #0
    bl	OpenPdaRecordMenu
    cmp	r0, #0
    beq	.L_case_5
    add	r0, r4, #0
    sub	r0, #18
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #2
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r1, =REG_BLDCNT
    ldr	r4, =0x00001442
    add	r0, r4, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000808
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r4, #128
    lsl	r4, r4, #2
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #16]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r3, #16]
.L_case_4:
    bl	F_080C4444
    cmp	r0, #0
    beq	.L_case_5
    ldr	r0, =PdaScreen
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #5
.L_skip_2:
    orr	r1, r2
    strb	r1, [r0, #16]
    b	.L_case_5
    .ltorg
.L_case_6:
    ldr	r4, =PdaScreen + PdaScreen_unk_12
    add	r0, r4, #0
    bl	F_080C44D0
    cmp	r0, #0
    beq	.L_case_5
    add	r2, r4, #0
    sub	r2, #18
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r2, #16]
    and	r0, r4
    strb	r0, [r2, #16]
    movs	r3, #0
    str	r3, [r2, #20]
    movs	r0, #97
    neg	r0, r0
    ldrb	r1, [r2, #1]
    and	r0, r1
    strb	r0, [r2, #1]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFE07FFF
    and	r0, r1
    movs	r1, #240
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r2, #0]
    strh	r3, [r2, #4]
.L_case_5:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
