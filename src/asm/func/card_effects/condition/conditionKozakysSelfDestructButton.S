.file "conditionKozakysSelfDestructButton.S"
.thumb
ConditionKozakysSelfDestructButton:
    add	r2, r0, #0
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #9
    cmp	r0, r1
    bne	.L_skip_4
    movs	r0, #30
    ldrb	r2, [r2, #1]
    and	r0, r2
    cmp	r0, #8
    bne	.L_skip_4
    movs	r0, #1
    b	.L_return_3
.L_skip_4:
    movs	r0, #0
.L_return_3:
    bx	lr
