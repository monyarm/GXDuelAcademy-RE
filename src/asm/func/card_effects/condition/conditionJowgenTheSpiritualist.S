.file "conditionJowgenTheSpiritualist.S"
.thumb
ConditionJowgenTheSpiritualist:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    bl	ConditionSendToGraveyard
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionHandNotEmpty
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
