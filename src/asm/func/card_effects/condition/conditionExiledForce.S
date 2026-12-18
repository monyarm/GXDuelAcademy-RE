.file "conditionExiledForce.S"
.thumb
ConditionExiledForce:
    push	{lr}
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    movs	r0, #1
    b	.L_return
.L_skip_14:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
