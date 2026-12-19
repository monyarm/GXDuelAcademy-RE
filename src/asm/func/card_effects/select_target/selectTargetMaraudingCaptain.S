.file "selectTargetMaraudingCaptain.S"
.thumb
SelectTargetMaraudingCaptain:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r2, r2, r0
    mov	r9, r2
    ldr	r0, [r2, #0]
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
    b	.L_skip_4
.L_skip_3:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r5, #8]
    and	r0, r2
    strb	r0, [r5, #8]
    add	r0, r5, #0
    bl	ConditionOnSummon
    cmp	r0, #0
    beq	.L_skip_6
    movs	r6, #0
    ldr	r7, =PlayerDuelData
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r6, r0
    bge	.L_skip_7
    mov	r8, r7
    add	r7, r4, #0
.L_loop:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0802B02C
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r0, =str_will_you_special_summon_a_monster_to_the
    bl	AskYesOrNoQuestion
.L_loop_2:
    mov	r0, r9
    ldr	r2, [r0, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    mov	r1, r9
    str	r0, [r1, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    add	r6, #1
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r6, r0
    blt	.L_loop
.L_skip_7:
    ldr	r0, =str_there_is_no_card_you_can_special_summon
    bl	AskQuestion
.L_skip_6:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_816_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =str_select_monster_card_in_your_hand
    bl	AskQuestion
    b	.L_loop_2
    .ltorg
.L_skip_5:
    movs	r0, #1
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =PlayerDuelData
    ldr	r2, =0x00005668
    add	r0, r0, r2
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0802B02C
    cmp	r0, #0
    beq	.L_skip_10
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_10
    b	.L_skip_6
    .ltorg
.L_skip_9:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08051680
    b	.L_skip_6
.L_skip_10:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
