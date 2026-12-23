.file "effectInfernoHammer.S"
.thumb
EffectInfernoHammer:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_step
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #127
    bgt	.L_skip_4
    cmp	r0, #126
    beq	.L_skip_5
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r0, #128
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_2
.L_skip_7:
    ldr	r0, =CARD_LIGHT_OF_INTERVENTION
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    str	r2, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    movs	r4, #0
    ldr	r6, =TargetSelect
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_9
    movs	r0, #127
    and	r0, r1
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_9
    add	r0, r5, #0
    bl	CanTargetOpponentFaceUp
    cmp	r0, #0
    bne	.L_skip_10
.L_skip_9:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    ldr	r0, =str_there_is_no_card_that_can_be_the_target
    bl	AskQuestion
    movs	r0, #10
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_monster_to_switch_to_face_down_de
    bl	AskQuestion
.L_loop_2:
    movs	r0, #126
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #224
    lsl	r0, r0, #16
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r7, =Duelist
    ldr	r1, =0x00005668
    add	r0, r7, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_12
    movs	r6, #127
    and	r6, r4
    add	r0, r6, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_12
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetOpponentFaceUp
    cmp	r0, #0
    beq	.L_skip_12
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r2, =0x00008001
.L_skip_13:
    add	r1, r4, #0
    add	r0, r2, #0
    bl	QueueActionParam
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_14
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    movs	r2, #0
    bl	F_0801A2BC
    b	.L_skip_2
    .ltorg
.L_skip_14:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    movs	r2, #1
    movs	r3, #0
    bl	ChangeBattlePosition
    b	.L_skip_2
.L_skip_12:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop_2
.L_skip_10:
    ldr	r0, =str_will_you_switch_your_opponents_face_up
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_11
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_11:
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
