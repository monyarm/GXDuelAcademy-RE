.file "effectMultiply.S"
.thumb
EffectMultiply:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip
    ldr	r6, =EffectContext
    ldr	r0, =EffectContext_handler_step
    add	r5, r6, r0
    ldrb	r0, [r5, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #127
    bgt	.L_skip_3
    cmp	r0, #126
    beq	.L_skip_4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #128
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    ldr	r2, =EffectContext_handler_counter
    add	r1, r6, r2
    strb	r0, [r1, #0]
    ldrb	r0, [r5, #0]
    sub	r0, #1
    strb	r0, [r5, #0]
.L_skip_2:
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_handler_counter
    add	r5, r0, r1
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r0, r1, #31
    add	r1, r0, #0
    movs	r2, #2
    movs	r3, #1
    bl	SummonTokenInPosition
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip
    .ltorg
.L_skip_4:
    ldr	r2, =EffectContext_handler_counter
    add	r0, r6, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrb	r0, [r5, #0]
    sub	r0, #1
    strb	r0, [r5, #0]
    movs	r0, #126
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r4, =0xFFFFFD00
    add	sp, r4
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    sub	r0, #124
    add	r2, r1, #0
    cmp	r0, #4
    bls	.L_skip_8
    b	.L_skip_7
.L_skip_8:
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
.L_case_5:
    ldr	r0, =0x000007C7
    add	r1, r2, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, =0x000007C6
    add	r1, r2, r0
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
.L_case_4:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_7
.L_skip_9:
    add	r0, r4, #0
    movs	r1, #0
    bl	ConditionCut4810
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_7
.L_skip_10:
    ldr	r1, =str_will_you_special_summon_5_s_7_monster_to
.ifdef REGION_JP
    ldr	r0, =0x00003AF4
.else
    ldr	r0, =0x0000399A
.endif
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    b	.L_skip_11
    .ltorg
.L_case_3:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    add	r4, sp, #256
    ldr	r1, =str_will_you_special_summon_5_s_7_monster_to
.ifdef REGION_JP
    ldr	r0, =0x00003AF4
.else
    ldr	r0, =0x0000399A
.endif
    add	r2, r1, r0
    add	r0, r4, #0
    bl	ReplaceStringInTemplate2
    add	r0, r4, #0
    b	.L_skip_11
    .ltorg
.L_skip_12:
    movs	r0, #1
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_13
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_13
.L_case_2:
    ldr	r0, =0x000007C7
    add	r1, r2, r0
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #2
    bne	.L_skip_14
    b	.L_skip_7
.L_skip_14:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_7
    movs	r5, #0
    ldr	r3, =Duelist
    ldrb	r4, [r4, #0]
    lsl	r4, r4, #31
    lsr	r0, r4, #31
    ldr	r6, =DUELIST_SIZE
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r7, r3, #0
    cmp	r5, r0
    bge	.L_skip_7
    ldr	r1, =card_stats
    mov	r8, r1
    mov	ip, r7
    add	r3, r6, #0
    ldr	r2, =0x00002824
    add	r6, r7, r2
.L_loop:
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r3
    add	r1, r5, r1
    add	r1, r1, r6
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r3
    add	r1, r5, r1
    add	r1, r1, r6
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r3
    add	r2, r2, r0
    add	r2, ip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #1
    beq	.L_skip_15
    add	r5, #1
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r3
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_7
    add	r4, sp, #512
    ldr	r1, =str_select_5_s_7_monster_to_special_summon_f
.ifdef REGION_JP
    ldr	r0, =0x00003AA6
.else
    ldr	r0, =0x0000393A
.endif
    add	r2, r1, r0
    add	r0, r4, #0
    bl	ReplaceStringInTemplate2
    add	r0, r4, #0
    bl	AskQuestion
.L_skip_13:
    movs	r0, #126
    b	.L_skip_16
    .ltorg
.L_skip_15:
    ldr	r0, =str_will_you_special_summon_another_monster
.L_skip_11:
    bl	AskYesOrNoQuestion
    movs	r0, #124
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #0
.L_skip_16:
    movs	r3, #192
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    movs	r1, #8
    ldrb	r0, [r0, #2]
    and	r1, r0
    movs	r0, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
