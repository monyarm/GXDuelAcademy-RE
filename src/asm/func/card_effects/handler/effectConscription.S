.file "effectConscription.S"
.thumb
EffectConscription:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r3, r1, #0
    ldr	r2, =Duelist
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =DUELIST_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r1, =0x000028A4
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    add	r0, r4, #0
    add	r1, r3, #0
    bl	ConditionConscription
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	F_0801AA84
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r5, #0
    bl	CanBeNormalSummoned
    cmp	r0, #0
    beq	.L_skip_3
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #10
    b	.L_return
.L_skip_3:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	MoveCardToHand
    movs	r0, #10
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
