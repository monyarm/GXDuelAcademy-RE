.file "effectKingOfTheSkullServants.S"
.thumb
EffectKingOfTheSkullServants:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	ConditionCanActivate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #4
    bl	RecordMonsterSet
    movs	r0, #10
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
