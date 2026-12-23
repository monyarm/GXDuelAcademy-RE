.file "selectTargetDarkMagicianOfChaos.S"
.thumb
SelectTargetDarkMagicianOfChaos:
    push	{r4, r5, r6, lr}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r2, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r6, r0, r1
    ldr	r0, [r6, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #8]
    and	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, =str_will_you_add_5_s_7_card_from_your_gravey
.ifdef REGION_JP
    ldr	r0, =0x00003476
.else
    ldr	r0, =0x00003360
.endif
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    b	.L_skip_7
    .ltorg
.L_skip:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =str_select_spell_card_in_the_list_to_add_to
    bl	AskQuestion
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r2, [r2, #0]
    lsl	r3, r2, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r2, [r1, #0]
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r0, =DuelState
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	QueueActionParam
.L_skip_7:
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    movs	r0, #0
    b	.L_skip_9
    .ltorg
.L_skip_4:
    ldr	r0, [pc, #24]
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	AddEffectTarget
.L_skip_8:
    movs	r0, #1
.L_skip_9:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    ldr	r7, [sp, #0]
    lsl	r1, r0, #8
