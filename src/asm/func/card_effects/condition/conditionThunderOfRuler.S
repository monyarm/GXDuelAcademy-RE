.file "conditionThunderOfRuler.S"
.thumb
ConditionThunderOfRuler:
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r2
    ldrb	r2, [r1, #0]
    lsl	r1, r2, #30
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    beq	.L_skip_4
    lsl	r0, r2, #27
    lsr	r0, r0, #29
    cmp	r0, #1
    bne	.L_skip_4
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    bx	lr
