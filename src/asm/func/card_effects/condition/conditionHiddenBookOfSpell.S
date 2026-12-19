.file "conditionHiddenBookOfSpell.S"
.thumb
ConditionHiddenBookOfSpell:
    push	{lr}
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #31
    lsr	r1, r1, #31
    lsr	r0, r2, #31
    cmp	r1, r0
    bne	.L_skip_3
    lsr	r0, r2, #31
    ldr	r1, =0x00001630
    ldr	r2, =0x0000FFFF
    bl	F_0805AEB0
    cmp	r0, #1
    ble	.L_skip_3
    movs	r0, #1
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_3:
    pop	{r1}
    bx	r1
    .hword 0x0000
