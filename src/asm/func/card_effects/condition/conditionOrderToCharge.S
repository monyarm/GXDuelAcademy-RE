.file "conditionOrderToCharge.S"
.thumb
ConditionOrderToCharge:
    push	{r4, r5, lr}
    movs	r1, #0
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #31
    ldr	r5, =TargetSelect
    movs	r4, #1
    movs	r3, #11
.L_loop:
    lsr	r0, r2, #31
    sub	r0, r4, r0
    mul	r0, r3
    add	r0, r1, r0
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r1, #1
    cmp	r1, #4
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
