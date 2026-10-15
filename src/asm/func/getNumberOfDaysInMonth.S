.file "getNumberOfDaysInMonth.S"
.thumb
GetNumberOfDaysInMonth:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    cmp	r5, #2
    bne	.L_skip
    bl	CheckLeapYear
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =calendar_month_days
    ldrh	r0, [r0, #2]
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    ldr	r4, =calendar_month_days
    add	r0, r5, #0
    add	r0, #11
    movs	r1, #12
    bl	F_080F24A4
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
