.file "effectKingsKnight.S"
.thumb
EffectKingsKnight:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #256
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r2, [r5, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r0, r2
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
    add	r0, r5, #0
    bl	ConditionKingsKnight
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r4, =str_will_you_special_summon_5_s_7_to_the_fie
    ldr	r0, =CARD_JACK_S_KNIGHT
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    strh	r1, [r0, #0]
.L_loop:
    movs	r0, #126
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_8
.L_skip_3:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_loop
    .ltorg
.L_skip_5:
    movs	r4, #0
    ldr	r1, =Duelist
    ldrb	r5, [r5, #0]
    lsl	r2, r5, #31
    lsr	r0, r2, #31
    ldr	r5, =DUELIST_SIZE
    mul	r0, r5
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    add	r6, r1, #0
    cmp	r4, r0
    bge	.L_skip_2
    mov	r8, r6
    add	r3, r2, #0
    ldr	r2, =0x000028A4
    add	r2, r2, r6
    mov	ip, r2
    ldr	r7, =card_number_to_id
.L_loop_2:
    lsr	r0, r3, #31
    mul	r0, r5
    add	r0, r4, r0
    add	r0, ip
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldr	r1, =CARD_JACK_S_KNIGHT
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_9
    lsr	r0, r3, #31
    add	r1, r2, #0
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #10
    b	.L_skip_8
    .ltorg
.L_skip_9:
    add	r4, #1
    lsr	r0, r3, #31
    mul	r0, r5
    add	r0, r0, r6
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_skip_8:
    add	sp, #256
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
