.file "conditionTrickysMagic4.S"
.thumb
ConditionTrickysMagic4:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    bl	ConditionSendToGraveyard
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip_2:
    movs	r1, #0
    ldrb	r4, [r4, #0]
    lsl	r2, r4, #31
    ldr	r5, =TargetSelect
    movs	r4, #1
    movs	r3, #11
.L_loop_2:
    lsr	r0, r2, #31
    sub	r0, r4, r0
    mul	r0, r3
    add	r0, r1, r0
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    bne	.L_loop
    add	r1, #1
    cmp	r1, #4
    ble	.L_loop_2
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
