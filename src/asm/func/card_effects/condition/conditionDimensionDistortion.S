.file "conditionDimensionDistortion.S"
.thumb
ConditionDimensionDistortion:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r4, #0]
    lsl	r3, r0, #31
    lsr	r1, r3, #31
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip_8
    lsr	r0, r3, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_8
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip_8
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionDeckHasMatch
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
