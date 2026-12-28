.file "runEffectActivation.S"
.thumb
RunEffectActivation:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #120
    ldr	r5, =EffectContext
    ldr	r0, =EffectContext_prompt_in_chain
    add	r0, r0, r5
    mov	r8, r0
    ldrb	r2, [r0, #0]
    lsr	r1, r2, #2
    movs	r3, #248
    lsl	r3, r3, #3
    add	r6, r5, r3
    movs	r7, #3
    add	r0, r7, #0
    ldrb	r3, [r6, #0]
    and	r0, r3
    lsl	r0, r0, #6
    orr	r0, r1
    add	r4, r5, #0
    cmp	r0, #11
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #11
    bgt	.L_skip_3
    cmp	r0, #1
    beq	.L_skip_4
    cmp	r0, #10
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_7
    .ltorg
.L_skip_3:
    cmp	r0, #21
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r0, #21
    bgt	.L_skip_10
    cmp	r0, #20
    bne	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    b	.L_skip_7
.L_skip_10:
    cmp	r0, #100
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    b	.L_skip_7
.L_skip_4:
    ldr	r3, =Duelist
    ldr	r7, =EffectContext_respond_to
    add	r0, r5, r7
    ldrh	r0, [r0, #0]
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
    lsr	r0, r0, #17
    bl	FindCardEffect
    add	r4, r0, #0
    movs	r0, #1
    neg	r0, r0
    cmp	r4, r0
    bne	.L_skip_15
    ldr	r1, =EffectContext_cost_hook
    add	r0, r5, r1
    movs	r1, #0
    str	r1, [r0, #0]
    movs	r2, #252
    lsl	r2, r2, #3
    add	r0, r5, r2
    str	r1, [r0, #0]
    b	.L_skip_16
    .ltorg
.L_skip_15:
    ldr	r7, =EffectContext_cost_hook
    add	r3, r5, r7
    ldr	r2, =card_effect_table
    lsl	r1, r4, #3
    sub	r1, r1, r4
    lsl	r1, r1, #2
    add	r0, r2, #0
    add	r0, #20
    add	r0, r1, r0
    ldr	r0, [r0, #0]
    str	r0, [r3, #0]
    movs	r0, #252
    lsl	r0, r0, #3
    add	r3, r5, r0
    add	r2, #24
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    str	r0, [r3, #0]
.L_skip_16:
    ldr	r1, =EffectContext
    mov	r9, r1
    movs	r3, #248
    lsl	r3, r3, #3
    add	r3, r9
    ldr	r0, =~EffectContext_cost_step_MASK
    ldrh	r2, [r3, #0]
    and	r0, r2
    strh	r0, [r3, #0]
    ldr	r0, [r3, #0]
    ldr	r1, =~EffectContext_select_target_step_MASK
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r5, =EffectContext_prompt_in_chain
    add	r5, r9
    movs	r4, #3
    add	r1, r4, #0
    ldrb	r7, [r5, #0]
    and	r1, r7
    movs	r0, #40
    mov	ip, r0
    mov	r2, ip
    orr	r1, r2
    strb	r1, [r5, #0]
    movs	r6, #4
    neg	r6, r6
    add	r2, r6, #0
    ldrb	r7, [r3, #0]
    and	r2, r7
    strb	r2, [r3, #0]
    ldr	r0, =EffectContext_cost_hook
    add	r0, r9
    ldr	r7, [r0, #0]
    mov	r8, r7
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_17
    movs	r7, #252
    lsl	r7, r7, #3
    add	r7, r9
    ldr	r0, [r7, #0]
    cmp	r0, #0
    bne	.L_skip_18
    and	r1, r4
    movs	r0, #144
    orr	r1, r0
    strb	r1, [r5, #0]
    and	r2, r6
    movs	r0, #1
    orr	r2, r0
    b	.L_skip_19
    .ltorg
.L_skip_18:
    and	r1, r4
    movs	r0, #80
    orr	r1, r0
    b	.L_skip_20
.L_skip_17:
    and	r1, r4
    mov	r7, ip
    orr	r1, r7
.L_skip_20:
    strb	r1, [r5, #0]
    and	r2, r6
.L_skip_19:
    strb	r2, [r3, #0]
.L_loop:
    movs	r0, #1
    b	.L_skip_21
.L_skip_6:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r1, =EffectContext_respond_to
    add	r3, r5, r1
    movs	r0, #1
    ldrb	r2, [r3, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_22
    add	r2, sp, #12
    ldr	r1, =EffectContext_chain + CardChain_last_link_player
    add	r0, r5, r1
    ldrb	r1, [r0, #0]
    lsr	r0, r1, #1
    movs	r1, #0
    strh	r0, [r2, #0]
    add	r0, r2, #0
    strh	r1, [r0, #2]
    add	r0, sp, #16
    add	r1, r3, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0000F091
    add	r1, sp, #12
    movs	r2, #52
    bl	QueueDuelCommand
    ldr	r1, =DuelEngine
    ldr	r2, =DuelEngine_target_request_answered
    add	r1, r1, r2
    movs	r0, #17
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    mov	r0, r8
    ldrb	r3, [r0, #0]
    lsr	r0, r3, #2
    add	r1, r7, #0
    ldrb	r2, [r6, #0]
    and	r1, r2
    lsl	r1, r1, #6
    orr	r1, r0
    add	r1, #1
    movs	r2, #63
    and	r2, r1
    lsl	r2, r2, #2
    add	r0, r7, #0
    and	r0, r3
    orr	r0, r2
    mov	r3, r8
    strb	r0, [r3, #0]
    lsr	r1, r1, #6
    and	r1, r7
    movs	r0, #4
    neg	r0, r0
    ldrb	r7, [r6, #0]
    and	r0, r7
    b	.L_skip_23
    .ltorg
.L_skip_22:
    ldr	r0, =EffectContext_cost_hook
    add	r1, r4, r0
    ldr	r2, =EffectContext_respond_to
    add	r0, r4, r2
    ldr	r2, [r1, #0]
    movs	r1, #0
    bl	_call_via_r2
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop
    ldr	r1, =DuelEngine
    ldr	r3, =DuelEngine_target_request_answered
    add	r1, r1, r3
    movs	r0, #16
    ldrb	r7, [r1, #0]
    orr	r0, r7
    strb	r0, [r1, #0]
    movs	r1, #252
    lsl	r1, r1, #3
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r3, =EffectContext_prompt_in_chain
    add	r2, r4, r3
    movs	r0, #3
    ldrb	r7, [r2, #0]
    and	r0, r7
    movs	r1, #144
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r4, r0
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_loop
    .ltorg
.L_skip_24:
    ldr	r3, =EffectContext_prompt_in_chain
    add	r2, r4, r3
    movs	r0, #3
    ldrb	r7, [r2, #0]
    and	r0, r7
    movs	r1, #80
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #248
    lsl	r0, r0, #3
    add	r1, r4, r0
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_loop
    .ltorg
.L_skip_2:
    ldr	r0, =DuelEngine
    ldr	r3, =DuelEngine_target_request_answered
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_25
    b	.L_loop
.L_skip_25:
    movs	r1, #252
    lsl	r1, r1, #3
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_26
    add	r0, r7, #0
    and	r0, r2
    movs	r1, #144
    orr	r0, r1
    mov	r2, r8
    strb	r0, [r2, #0]
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r6, #0]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    b	.L_skip_27
    .ltorg
.L_skip_26:
    add	r0, r7, #0
    and	r0, r2
    movs	r1, #80
    orr	r0, r1
    mov	r7, r8
    strb	r0, [r7, #0]
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r6, #0]
    and	r0, r1
.L_skip_27:
    strb	r0, [r6, #0]
    b	.L_loop
.L_skip_12:
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_28
    ldr	r3, =EffectContext_respond_to
    add	r2, r5, r3
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_28
    add	r4, sp, #64
    ldr	r3, =EffectContext_chain + CardChain_last_link_player
    add	r0, r5, r3
    ldrb	r1, [r0, #0]
    lsr	r0, r1, #1
    movs	r1, #0
    strh	r0, [r4, #0]
    strh	r1, [r4, #2]
    add	r0, sp, #68
    add	r1, r2, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0000F081
    add	r1, r4, #0
    movs	r2, #52
    bl	QueueDuelCommand
    ldr	r1, =DuelEngine
    ldr	r2, =DuelEngine_target_request_answered
    add	r1, r1, r2
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    mov	r0, r8
    ldrb	r3, [r0, #0]
    lsr	r0, r3, #2
    add	r1, r7, #0
    ldrb	r2, [r6, #0]
    and	r1, r2
    lsl	r1, r1, #6
    orr	r1, r0
    add	r1, #1
    movs	r2, #63
    and	r2, r1
    lsl	r2, r2, #2
    add	r0, r7, #0
    and	r0, r3
    orr	r0, r2
    mov	r3, r8
    strb	r0, [r3, #0]
    lsr	r1, r1, #6
    and	r1, r7
    movs	r0, #4
    neg	r0, r0
    ldrb	r7, [r6, #0]
    and	r0, r7
    b	.L_skip_23
    .ltorg
.L_skip_28:
    movs	r0, #252
    lsl	r0, r0, #3
    add	r1, r4, r0
    ldr	r2, =EffectContext_respond_to
    add	r0, r4, r2
    ldr	r2, [r1, #0]
    movs	r1, #0
    bl	_call_via_r2
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_29
    b	.L_loop
.L_skip_29:
    ldr	r1, =DuelEngine
    ldr	r3, =DuelEngine_target_request_answered
    add	r1, r1, r3
    movs	r0, #4
    ldrb	r7, [r1, #0]
    orr	r0, r7
    strb	r0, [r1, #0]
    ldr	r0, =EffectContext_prompt_in_chain
    add	r2, r4, r0
    movs	r0, #3
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #144
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r3, #248
    lsl	r3, r3, #3
    add	r2, r4, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r7, [r2, #0]
    and	r0, r7
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_loop
    .ltorg
.L_skip_9:
    ldr	r0, =DuelEngine
    ldr	r1, =DuelEngine_target_request_answered
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    blt	.L_skip_30
    b	.L_loop
.L_skip_30:
    add	r0, r7, #0
    and	r0, r2
    movs	r1, #144
    orr	r0, r1
    mov	r2, r8
    strb	r0, [r2, #0]
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r6, #0]
    and	r0, r3
    movs	r1, #1
.L_skip_23:
    orr	r0, r1
    strb	r0, [r6, #0]
    b	.L_loop
    .ltorg
.L_skip_14:
    ldr	r7, =EffectContext_chain + CardChain_last_link_player
    add	r4, r5, r7
    ldrb	r3, [r4, #0]
    lsl	r2, r3, #24
    lsr	r1, r2, #25
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    lsr	r2, r2, #25
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    movs	r2, #193
    lsl	r2, r2, #2
    add	r1, r5, r2
    add	r0, r0, r1
    ldr	r3, =EffectContext_respond_to
    add	r6, r5, r3
    add	r1, r6, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldrh	r7, [r6, #0]
    lsl	r1, r7, #23
    lsr	r1, r1, #24
    movs	r0, #59
    movs	r2, #33
    bl	QueueActionParams
    ldr	r4, =card_stats
    ldr	r3, =Duelist
    ldrh	r0, [r6, #0]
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
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_31
    cmp	r0, #22
    bne	.L_skip_7
    ldr	r0, =CARD_CURSE_OF_DARKNESS
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r5, sp, #116
    str	r5, [sp, #8]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	FindCardInZones
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip_7
    ldrb	r0, [r5, #0]
    cmp	r0, #255
    beq	.L_skip_7
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r5, #0]
    bl	QueueHighlightCard
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    lsl	r1, r4, #5
    sub	r1, r1, r4
    lsl	r1, r1, #2
    add	r1, r1, r4
    lsl	r1, r1, #3
    bl	InflictDamage
    b	.L_skip_7
    .ltorg
.L_skip_31:
    ldr	r0, =CARD_CHAIN_BURST
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    add	r5, sp, #116
    str	r5, [sp, #8]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	FindCardInZones
    add	r4, r0, #0
    cmp	r4, #0
    ble	.L_skip_7
    ldrb	r0, [r5, #0]
    cmp	r0, #255
    beq	.L_skip_7
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrb	r1, [r5, #0]
    bl	QueueHighlightCard
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    lsl	r1, r4, #5
    sub	r1, r1, r4
    lsl	r1, r1, #2
    add	r1, r1, r4
    lsl	r1, r1, #3
    bl	InflictDamage
.L_skip_7:
    ldr	r1, =EffectContext
    ldr	r3, =EffectContext_prompt_in_chain
    add	r2, r1, r3
    movs	r0, #3
    ldrb	r7, [r2, #0]
    and	r0, r7
    strb	r0, [r2, #0]
    movs	r0, #248
    lsl	r0, r0, #3
    add	r1, r1, r0
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
.L_skip_21:
    add	sp, #120
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
