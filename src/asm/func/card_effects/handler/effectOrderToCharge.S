.file "effectOrderToCharge.S"
.thumb
EffectOrderToCharge:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r3, =EffectContext_handler_step
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    ldrb	r1, [r5, #9]
    add	r0, r5, #0
    bl	CallCanTarget
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =str_target_is_incorrect
    b	.L_skip_4
    .ltorg
.L_skip_3:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	ConditionOrderToCharge
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r0, =str_there_is_no_card_that_can_be_the_target
.L_skip_4:
    bl	AskQuestion
    movs	r0, #10
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =str_select_opponents_monster_to_destroy
    bl	AskQuestion
.L_loop:
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #240
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r3, [r5, #0]
    and	r0, r3
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =0x00008001
.L_skip_6:
    add	r0, r1, #0
    add	r1, r4, #0
    bl	QueueActionParam
    bl	CleanupCardActions
    ldrb	r0, [r5, #9]
    ldrb	r1, [r5, #0]
    lsl	r2, r1, #31
    lsr	r2, r2, #31
    add	r1, r6, #0
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #129
    orr	r1, r2
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	SendCardToGraveyard
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
