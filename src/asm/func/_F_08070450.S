.file "_F_08070450.S"
.thumb
F_08070450:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, =0x0000566A
    add	r4, r6, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #0
    bne	.L_skip
    movs	r4, #0
    ldr	r0, =DuelState
    ldr	r2, [r0, #28]
    lsl	r2, r2, #15
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #15
    bne	.L_skip_2
    add	r0, r5, #0
    mul	r0, r2
    add	r0, r0, r6
    ldrb	r3, [r0, #27]
    lsr	r2, r3, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r1, #1
    bne	.L_skip_2
    add	r0, r5, #0
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    ble	.L_skip_2
    movs	r4, #1
.L_skip_2:
    add	r0, r5, #0
    movs	r1, #255
    movs	r2, #1
    movs	r3, #255
    bl	F_08010FA4
    cmp	r0, #1
    ble	.L_skip_3
    movs	r0, #2
    orr	r4, r0
.L_skip_3:
    cmp	r4, #1
    beq	.L_skip_4
    cmp	r4, #2
    beq	.L_skip_5
    ldr	r0, =str_you_can_summon_this_card_without_a_tribu
    bl	AskYesOrNoQuestion
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x0000566A
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_5:
    ldr	r0, =str_you_must_offer_2_monsters_to_summon_this
    bl	AskYesOrNoQuestion
    ldr	r2, =PlayerDuelData
    ldr	r3, =0x0000566C
    add	r1, r2, r3
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =0x0000566A
    add	r1, r2, r0
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0x00005668
    add	r2, r2, r0
    b	.L_skip_6
    .ltorg
.L_skip:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =str_you_must_offer_2_monsters_to_summon_this
    bl	AskYesOrNoQuestion
    ldr	r3, =0x0000566C
    add	r1, r6, r3
    movs	r0, #0
    strh	r0, [r1, #0]
    sub	r0, #31
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    sub	r3, #4
    add	r2, r6, r3
.L_skip_6:
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #3
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
