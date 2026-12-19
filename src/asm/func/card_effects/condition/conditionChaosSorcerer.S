.file "conditionChaosSorcerer.S"
.thumb
ConditionChaosSorcerer:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #12
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionOncePerTurn
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
