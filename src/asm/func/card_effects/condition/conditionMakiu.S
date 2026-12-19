.file "conditionMakiu.S"
.thumb
ConditionMakiu:
    ldr	r1, =PlayerDuelData
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r0
    movs	r0, #28
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #8
    beq	.L_skip_3
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return_2:
    bx	lr
