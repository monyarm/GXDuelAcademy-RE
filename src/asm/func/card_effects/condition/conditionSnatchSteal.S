.file "conditionSnatchSteal.S"
.thumb
ConditionSnatchSteal:
    push	{lr}
    add	r2, r0, #0
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_2
.L_skip:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
