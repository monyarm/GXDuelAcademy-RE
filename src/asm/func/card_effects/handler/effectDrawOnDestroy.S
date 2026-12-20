.file "effectDrawOnDestroy.S"
.thumb
EffectDrawOnDestroy:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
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
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ELEMENTAL_HERO_BUBBLEMAN
    cmp	r1, r0
    beq	.L_skip
    add	r0, #33
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r1, #2
    b	.L_skip_4
.L_skip_2:
    movs	r1, #1
.L_skip_4:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip_5
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r4, =DUELIST_SIZE + Duelist_hand_count_hi
    add	r0, r3, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, r1
    blt	.L_skip_7
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    strh	r2, [r0, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    movs	r1, #0
    strh	r1, [r0, #0]
    b	.L_skip_8
    .ltorg
.L_skip_6:
    ldr	r0, =str_will_you_draw_a_card
    bl	AskYesOrNoQuestion
.L_skip_8:
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =PromptState
    ldr	r4, =PromptState_unk_816_0
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_3
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    bl	DrawCards
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
