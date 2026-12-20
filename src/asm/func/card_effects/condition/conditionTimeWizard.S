.file "conditionTimeWizard.S"
.thumb
ConditionTimeWizard:
    push	{r4, lr}
    add	r4, r0, #0
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    lsr	r0, r1, #7
    movs	r2, #127
    and	r1, r2
    movs	r2, #14
    bl	TestCardFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    bl	CountMonsters
    cmp	r0, #0
    bgt	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
