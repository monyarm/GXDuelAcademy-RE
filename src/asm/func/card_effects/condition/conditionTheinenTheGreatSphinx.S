.file "conditionTheinenTheGreatSphinx.S"
.thumb
ConditionTheinenTheGreatSphinx:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #8
    beq	.L_skip
    cmp	r0, #12
    bne	.L_skip_2
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    movs	r2, #250
    lsl	r2, r2, #1
    bl	CanPayLifePoints
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionDeckHasMatch
    b	.L_skip_3
.L_skip:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    movs	r2, #250
    lsl	r2, r2, #1
    bl	CanPayLifePoints
.L_skip_3:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
