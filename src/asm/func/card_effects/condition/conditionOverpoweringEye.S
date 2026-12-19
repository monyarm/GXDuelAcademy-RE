.file "conditionOverpoweringEye.S"
.thumb
ConditionOverpoweringEye:
    ldr	r0, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_4
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    bx	lr
