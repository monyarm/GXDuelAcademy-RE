.file "effectDDTrapHole.S"
.thumb
EffectDDTrapHole:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r5, [r0, #0]
    cmp	r5, #127
    beq	.L_skip_2
    cmp	r5, #128
    bne	.L_skip
    ldr	r4, =Duelist
    ldrh	r2, [r6, #4]
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r5, r2
    lsr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip
    ldr	r0, =str_select_1_of_your_monsters_to_remove
    bl	AskQuestion
.L_loop:
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop
    ldr	r0, =Duelist
    ldr	r3, =0x00005668
    add	r0, r0, r3
    ldrb	r5, [r0, #0]
    movs	r0, #255
    lsl	r0, r0, #1
    ldrh	r1, [r6, #0]
    and	r0, r1
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =0x00008001
.L_skip_3:
    add	r0, r1, #0
    add	r1, r5, #0
    bl	QueueActionParam
    bl	CleanupCardActions
    ldrh	r0, [r6, #4]
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r4, #66
    orr	r1, r4
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    orr	r1, r4
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    movs	r0, #10
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
