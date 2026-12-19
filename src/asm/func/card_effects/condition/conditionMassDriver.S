.file "conditionMassDriver.S"
.thumb
ConditionMassDriver:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #32
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r4, #0
    ldr	r6, =TargetSelect
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_4
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
.L_skip_4:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    movs	r0, #0
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
