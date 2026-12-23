.file "effectDestroyAndDamage.S"
.thumb
EffectDestroyAndDamage:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r6, [r0, #0]
    cmp	r6, #127
    beq	.L_skip_10
    cmp	r6, #128
    beq	.L_skip_11
    b	.L_skip_9
.L_skip_11:
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #1
    beq	.L_skip_12
    b	.L_skip_9
.L_skip_12:
    ldrb	r4, [r5, #9]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_9
.L_skip_13:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r6, r4
    lsr	r2, r6, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r3, #40
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    add	r0, r5, #0
    bl	AddEffectTargetU16
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	DestroyCard
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_OFFERINGS_TO_THE_DOOMED
    cmp	r2, r0
    beq	.L_skip_14
    cmp	r2, r0
    bgt	.L_skip_15
    sub	r0, #209
    cmp	r2, r0
    beq	.L_skip_16
    b	.L_skip_9
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_DESTRUCTION_RING
    cmp	r2, r0
    beq	.L_skip_17
    b	.L_skip_9
    .ltorg
.L_skip_16:
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldrb	r2, [r5, #12]
    lsl	r1, r2, #8
    ldrb	r2, [r5, #11]
    orr	r1, r2
    bl	InflictDamage
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r2, [r5, #12]
    lsl	r1, r2, #8
    ldrb	r5, [r5, #11]
    orr	r1, r5
    bl	InflictDamage
    b	.L_skip_9
.L_skip_14:
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r1, #45
    cmp	r0, #0
    beq	.L_skip_18
    ldr	r1, =0x0000802D
.L_skip_18:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #1
    bl	QueueActionParams
    b	.L_skip_9
    .ltorg
.L_skip_17:
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r4, #250
    lsl	r4, r4, #2
    add	r1, r4, #0
    bl	InflictDamage
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    bl	InflictDamage
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
