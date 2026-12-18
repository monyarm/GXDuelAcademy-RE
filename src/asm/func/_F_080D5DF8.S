.file "_F_080D5DF8.S"
.thumb
F_080D5DF8:
    push	{r4, lr}
    ldr	r1, =ScreenWork
    ldrh	r2, [r1, #18]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r4, r1, #0
    cmp	r0, #5
    bhi	.L_case_5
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
.L_case_2:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_case
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r4, #18]
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strh	r0, [r4, #18]
    movs	r0, #0
    strh	r0, [r4, #22]
    movs	r0, #1
    bl	F_080E6D88
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    bl	F_080D5940
    b	.L_case_5
.L_case_3:
    ldrh	r0, [r4, #22]
    add	r1, r0, #1
    strh	r1, [r4, #22]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #128
    bls	.L_case_5
    bl	F_080D5B88
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #22
    bl	F_080E6D88
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r4, #18]
    and	r0, r2
    movs	r1, #48
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #23
    bl	F_080E6D88
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r4, #18]
    and	r0, r1
    movs	r1, #80
.L_skip_2:
    orr	r0, r1
    strh	r0, [r4, #18]
    ldr	r1, =ScreenWork
    movs	r0, #0
    strh	r0, [r1, #22]
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    bl	F_080D5C3C
    b	.L_case_5
.L_case_6:
    ldrh	r0, [r4, #22]
    cmp	r0, #128
    bls	.L_skip_3
    bl	F_080D583C
    movs	r0, #0
    b	.L_skip_4
.L_skip_3:
    add	r0, #1
.L_skip_4:
    strh	r0, [r4, #22]
.L_case_5:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
