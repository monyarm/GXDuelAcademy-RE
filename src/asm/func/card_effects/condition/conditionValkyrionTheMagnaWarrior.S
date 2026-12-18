.file "conditionValkyrionTheMagnaWarrior.S"
.thumb
ConditionValkyrionTheMagnaWarrior:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #1
    ble	.L_skip_9
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08033BE0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
.L_skip_9:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
