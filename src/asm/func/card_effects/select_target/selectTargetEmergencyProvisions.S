.file "selectTargetEmergencyProvisions.S"
.thumb
SelectTargetEmergencyProvisions:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r1, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    add	r2, r1, #0
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    movs	r0, #248
    lsl	r0, r0, #3
    add	r3, r2, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_case_2:
    movs	r4, #5
    ldr	r6, =TargetSelect
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    bl	CanTargetEmergencyProvisions
    cmp	r0, #0
    bne	.L_skip_3
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop
    b	.L_skip_2
    .ltorg
.L_case_3:
    movs	r0, #14
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =Duelist
    ldr	r2, =0x00005668
    add	r0, r0, r2
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetEmergencyProvisions
    cmp	r0, #0
    beq	.L_skip_5
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	MoveCardToGraveyard
    ldrb	r2, [r5, #8]
    lsl	r1, r2, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #8]
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_4
.L_case_4:
    movs	r4, #5
    ldr	r6, =TargetSelect
.L_loop_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    bl	CanTargetEmergencyProvisions
    cmp	r0, #0
    bne	.L_skip_7
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop_2
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, [pc, #12]
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    b	.L_skip_9
    .word str_select_monster_on_the_field_to_send_to_t + 0x36
    .ltorg
.L_skip_7:
    ldr	r0, =str_will_you_send_another_card_to_the_gravey
    bl	AskYesOrNoQuestion
.L_skip_6:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
.L_skip_9:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
.L_skip_8:
    orr	r0, r1
    str	r0, [r2, #0]
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
