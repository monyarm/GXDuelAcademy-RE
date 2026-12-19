.file "conditionNonAggressionArea.S"
.thumb
ConditionNonAggressionArea:
    push	{r4, r5, lr}
    add	r3, r0, #0
    add	r4, r1, #0
    ldr	r0, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    lsl	r1, r2, #30
    ldrb	r5, [r3, #0]
    lsl	r0, r5, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip
    movs	r0, #28
    and	r0, r2
    cmp	r0, #4
    bne	.L_skip
    add	r0, r3, #0
    add	r1, r4, #0
    bl	ConditionHandNotEmpty
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
