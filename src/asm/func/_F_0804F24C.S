.file "_F_0804F24C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #260
    add	r6, r0, #0
    str	r1, [sp, #256]
    ldr	r1, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    sub	r0, #124
    mov	sl, r1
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
.L_case_5:
    ldr	r0, =0x000007C7
    add	r0, sl
    mov	ip, r0
    movs	r0, #0
    mov	r1, ip
    strb	r0, [r1, #0]
    movs	r4, #0
    ldr	r2, =PlayerDuelData
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    mov	r9, r3
    cmp	r4, r0
    bge	.L_skip_3
    add	r7, r2, #0
    add	r5, r1, #0
    ldr	r2, =0x00002924
    add	r2, r2, r7
    mov	r8, r2
.L_loop:
    lsl	r3, r3, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r8
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r3, r3, #31
    add	r1, r3, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r8
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r2, r2, r0
    add	r2, r2, r7
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =0x00001919
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_4
    mov	r2, ip
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
.L_skip_4:
    add	r4, #1
    mov	r3, r9
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r5
    add	r0, r0, r7
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_3:
    ldr	r0, =0x000007C7
    add	r0, sl
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    ldr	r1, =0x000007C6
    add	r1, sl
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
.L_case_4:
    add	r0, r6, #0
    ldr	r1, [sp, #256]
    bl	F_08032578
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldr	r4, =str_will_you_special_summon_5_s_7_to_the_fie
    ldr	r0, =0x00001918
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #126
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =PromptState
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #125
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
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
    ldr	r3, =0x00002B08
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
    movs	r0, #124
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C7
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    sub	r1, #1
    strb	r1, [r0, #0]
    lsl	r1, r1, #24
    cmp	r1, #0
    beq	.L_skip_8
    movs	r0, #127
    b	.L_skip_7
    .ltorg
.L_skip_8:
    movs	r0, #10
    b	.L_skip_7
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #260
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #256
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #0
    b	.L_skip_10
.L_skip_9:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #127
    beq	.L_skip_11
    cmp	r5, #127
    bgt	.L_skip_12
    cmp	r5, #10
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    cmp	r5, #128
    beq	.L_skip_15
    b	.L_skip_10
.L_skip_15:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    mov	r8, r1
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    add	r1, r5, #0
    and	r1, r3
    lsr	r1, r1, #7
    ldr	r7, =0x00002B08
    mul	r1, r7
    add	r2, r2, r1
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r4
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r4, =str_will_you_add_5_s_7_to_your_hand_from_the
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r0, r5, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_10
    .ltorg
.L_skip_16:
    ldr	r0, =str_there_are_no_cards_in_your_deck_that_you
    bl	AskQuestion
.L_loop_2:
    movs	r0, #10
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =PromptState
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loop_2
    movs	r4, #0
    ldr	r1, =PlayerDuelData
    ldrb	r0, [r6, #0]
    lsl	r2, r0, #31
    lsr	r0, r2, #31
    ldr	r3, =0x00002B08
    mul	r0, r3
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    add	r7, r1, #0
    cmp	r4, r0
    bge	.L_loop_2
    mov	r9, r7
    add	r5, r3, #0
    ldr	r1, =0x000028A4
    add	r1, r1, r7
    mov	ip, r1
    ldr	r0, =card_number_to_id
    mov	r8, r0
.L_loop_3:
    lsr	r0, r2, #31
    mul	r0, r5
    add	r0, r4, r0
    add	r0, ip
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =0x00001919
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_17
    add	r4, #1
    lsr	r0, r2, #31
    mul	r0, r5
    add	r0, r0, r7
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_3
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    lsr	r0, r2, #31
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    add	r1, r3, #0
    bl	F_08018570
    b	.L_loop_2
.L_skip_14:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_18
    ldr	r1, =0x00008024
.L_skip_18:
    add	r0, r1, #0
    bl	F_080220D4
    movs	r0, #0
.L_skip_10:
    add	sp, #256
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
