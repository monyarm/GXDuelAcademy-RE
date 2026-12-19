.file "conditionTheShallowGrave.S"
.thumb
ConditionTheShallowGrave:
    push	{r4, lr}
    bl	ConditionCanActivate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
.L_loop_3:
    movs	r0, #0
    b	.L_return
.L_skip_4:
    movs	r4, #0
.L_loop_4:
    add	r0, r4, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_loop_3
    add	r0, r4, #0
    ldr	r1, =0x00001365
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    beq	.L_loop_3
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_4
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
