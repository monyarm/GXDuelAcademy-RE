.file "effectCardOfSafeReturn.S"
.thumb
EffectCardOfSafeReturn:
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #30
    ldrb	r2, [r1, #1]
    and	r0, r2
    cmp	r0, #12
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =str_will_you_draw_a_card
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    bl	F_0801B28C
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
