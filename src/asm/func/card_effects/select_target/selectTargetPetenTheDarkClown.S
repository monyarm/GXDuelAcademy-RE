.file "selectTargetPetenTheDarkClown.S"
.thumb
SelectTargetPetenTheDarkClown:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r7, r0, #0
    add	r2, r1, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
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
    ldrb	r1, [r7, #8]
    and	r0, r1
    strb	r0, [r7, #8]
    add	r0, r7, #0
    add	r1, r2, #0
    bl	ConditionPetenTheDarkClown
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r2, [r7, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    strh	r1, [r0, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #128
    lsl	r0, r0, #1
    add	r0, sp
    mov	sl, r0
    ldr	r1, =str_will_you_special_summon_5_s_7_from_the_d
    mov	r8, r1
    ldr	r2, =PlayerDuelData
    mov	r9, r2
    ldrh	r0, [r7, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sl
    mov	r1, r8
    bl	ReplaceStringInTemplate2
    ldrh	r7, [r7, #0]
    lsl	r1, r7, #23
    lsr	r0, r1, #24
    and	r5, r0
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r0, r0, #4
    lsr	r1, r1, #24
    and	r4, r1
    lsl	r4, r4, #16
    lsr	r4, r4, #23
    add	r1, r4, #0
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    mov	r1, sl
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    b	.L_skip_6
    .ltorg
.L_case_2:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r1, r2, #24
    add	r2, r1, #0
    bl	F_08018544
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =DuelState
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	F_08022084
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #5
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r0, [pc, #12]
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    b	.L_skip_8
    strh	r0, [r2, #6]
    lsr	r6, r0, #5
    .ltorg
.L_case_4:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r6, =card_number_to_id
    ldr	r5, =PlayerDuelData
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r4, r3, #24
    movs	r1, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r6
    ldrh	r2, [r1, #0]
    lsr	r3, r3, #24
    movs	r1, #18
    bl	FusionSummonDialogue
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    b	.L_skip_8
    .ltorg
.L_case_5:
    ldr	r0, =DuelState
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	F_08022084
.L_skip_6:
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
.L_skip_8:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
.L_skip_10:
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_11
    .ltorg
.L_skip_2:
    ldr	r0, [pc, #32]
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    add	r0, r7, #0
    bl	F_08051650
.L_skip_4:
    movs	r0, #1
.L_skip_11:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    ldr	r7, [sp, #0]
    lsl	r1, r0, #8
