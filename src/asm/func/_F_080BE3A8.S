.file "_F_080BE3A8.S"
.thumb
F_080BE3A8:
    push	{r4, lr}
    sub	sp, #24
    add	r4, r0, #0
    cmp	r1, #5
    bhi	.L_skip
    lsl	r0, r1, #2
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
    ldr	r0, =ScreenWork
    ldr	r0, [r0, #8]
    add	r0, #6
    b	.L_skip_2
    .ltorg
.L_case_2:
    add	r0, r4, #7
    b	.L_skip_3
.L_case_4:
    add	r0, r4, #1
.L_skip_3:
    ldr	r1, =ScreenWork
    ldr	r1, [r1, #16]
    cmp	r0, r1
    bcs	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    add	r2, sp, #4
    add	r3, sp, #8
    add	r0, r4, #0
    mov	r1, sp
    bl	DaysToYearMonthDay
    add	r1, r4, #1
    ldr	r0, [sp, #8]
    sub	r4, r1, r0
.L_case_3:
    ldr	r0, =ScreenWork
    ldr	r0, [r0, #8]
.L_skip_2:
    cmp	r4, r0
    bls	.L_skip
    b	.L_loop
    .ltorg
.L_case_5:
    add	r1, sp, #12
    add	r2, sp, #16
    add	r3, sp, #20
    add	r0, r4, #0
    bl	DaysToYearMonthDay
    add	r1, r4, #1
    ldr	r0, [sp, #20]
    sub	r4, r1, r0
    ldr	r0, [sp, #12]
    ldr	r1, [sp, #16]
    bl	GetNumberOfDaysInMonth
    add	r4, r4, r0
    ldr	r0, =ScreenWork
    ldr	r0, [r0, #16]
    cmp	r4, r0
    bcc	.L_loop
.L_skip:
    movs	r0, #0
.L_skip_4:
    add	sp, #24
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
