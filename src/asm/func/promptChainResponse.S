.file "promptChainResponse.S"
.thumb
PromptChainResponse:
    push	{r4, r5, lr}
    sub	sp, #256
    ldr	r0, =EffectContext
    ldr	r2, =0x000007BE
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #25
    add	r2, r0, #0
    cmp	r1, #7
    bls	.L_skip
    b	.L_case_5
.L_skip:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_4
.L_case:
    ldr	r3, =0x000007BF
    add	r1, r2, r3
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r4, =card_stats
    ldr	r3, =Duelist
    ldr	r1, =0x000007A4
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    lsl	r5, r0, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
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
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_3
    ldr	r4, =str_the_effect_of_5_s_7_has_activated_will_y
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r4, =str_5_s_7_has_activated_will_you_chain
.L_skip_4:
    lsr	r0, r5, #24
    bl	GetCardName
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldr	r3, =0x0000078C
    add	r0, r2, r3
    mov	r1, sp
    bl	F_08058A88
.L_skip_5:
    mov	r0, sp
    bl	AskYesOrNoQuestion
    ldr	r2, =EffectContext
    ldr	r0, =0x000007BE
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #25
    add	r1, #1
    b	.L_skip_6
    .ltorg
.L_case_2:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r0, =0x0000F055
    bl	QueueDuelCommandNoArgs
    b	.L_case_5
    .ltorg
.L_skip_7:
    ldr	r1, =EffectContext
    ldr	r2, =0x000007BF
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =str_select_spell_trap_card_to_chain_and_acti
    bl	AskQuestion
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldr	r0, =str_select_spell_trap_card_to_activate
    bl	AskQuestion
.L_skip_9:
    ldr	r2, =EffectContext
    ldr	r3, =0x000007BE
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #25
    add	r1, #1
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =0x000007BF
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r3, =0x000007A4
    add	r1, r2, r3
    movs	r0, #9
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =0x0000078C
    add	r1, r2, r0
    movs	r0, #5
.L_skip_11:
    bl	RunFieldCommands
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #1
    beq	.L_skip_12
    cmp	r4, #2
    bne	.L_skip_13
    ldr	r2, =Duelist
    ldr	r3, =0x00005669
    add	r1, r2, r3
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0x00005668
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r1, =0x0000566A
    add	r2, r2, r1
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r0, =0xFFFFFE1F
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r5, =EffectContext
    ldr	r2, =0x000007BE
    add	r3, r5, r2
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFE03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =DuelState
    ldrh	r0, [r0, #24]
    lsl	r0, r0, #23
    lsr	r0, r0, #28
    cmp	r0, #7
    bne	.L_skip_13
    ldr	r3, =0x000007BF
    add	r0, r5, r3
    ldrb	r0, [r0, #0]
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_13
    movs	r0, #38
    bl	QueueAction
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r2, =EffectContext
    ldr	r0, =0x000007BE
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #25
    sub	r1, #2
.L_skip_6:
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFE03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_13:
    movs	r0, #0
    b	.L_skip_14
    .ltorg
.L_case_4:
    ldr	r1, =Duelist
    ldr	r2, =0x00005669
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_case_5
    bl	F_08078D00
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    movs	r0, #1
.L_skip_14:
    add	sp, #256
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    movs	r3, #0
    ldr	r5, =ritual_table
    ldr	r0, [r5, #0]
    lsl	r0, r0, #6
    lsr	r0, r0, #19
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r1, =card_number_to_id
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    add	r1, r5, #0
    add	r2, r1, #0
.L_loop:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #6
    lsr	r0, r0, #19
    cmp	r0, r4
    bne	.L_skip_16
    add	r0, r3, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    add	r1, #4
    add	r2, #4
    add	r3, #1
    ldr	r0, [r1, #0]
    lsl	r0, r0, #6
    lsr	r0, r0, #19
    cmp	r0, #0
    bne	.L_loop
.L_skip_15:
    movs	r0, #1
    neg	r0, r0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
