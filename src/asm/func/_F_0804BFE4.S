.file "_F_0804BFE4.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    ldr	r4, =card_number_to_id
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =0x00002B08
    mul	r0, r3
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000017C7
    cmp	r1, r0
    beq	.L_skip
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r4, #1
    sub	r4, r4, r0
    ldrh	r2, [r5, #6]
    add	r0, r6, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r3
    add	r1, r1, r0
    mov	r0, ip
    add	r0, #40
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    bl	F_080E22EC
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0801ABF0
    b	.L_skip_3
.L_skip_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r4, #1
    sub	r4, r4, r0
    ldrh	r2, [r5, #6]
    add	r0, r6, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r3
    add	r1, r1, r0
    mov	r0, ip
    add	r0, #44
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    bl	F_080E22EC
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0801ABF0
.L_skip_3:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =0xFFFFFC00
    add	sp, r4
    add	r6, r0, #0
    add	r4, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #8
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r0, #12
    beq	.L_skip_8
    b	.L_skip_5
.L_skip_8:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    sub	r0, #124
    cmp	r0, #4
    bls	.L_skip_9
    b	.L_skip_5
.L_skip_9:
    lsl	r0, r0, #2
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
.L_case_5:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_5
.L_skip_10:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_08036CA4
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_5
.L_skip_11:
    add	r4, sp, #256
    ldr	r1, =str_will_you_pay_6_d_7_lp_to_special_summon
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r4, #0
    bl	F_080E1FF0
    ldr	r3, =PlayerDuelData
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
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_12
    b	.L_skip_5
.L_skip_12:
    mov	r0, sp
    b	.L_skip_13
    .ltorg
.L_case_4:
    ldr	r0, =PromptState
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_skip_5
.L_skip_14:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABD0
    movs	r0, #126
    b	.L_skip_15
    .ltorg
.L_case_3:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #125
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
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
    b	.L_skip_15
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
    movs	r3, #1
    bl	RecordMonsterSet
    b	.L_skip_5
    .ltorg
.L_skip_7:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #127
    beq	.L_skip_16
    cmp	r5, #128
    bne	.L_skip_5
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_08036CA4
    cmp	r0, #0
    beq	.L_skip_5
    add	r4, sp, #768
    ldr	r1, =str_will_you_pay_6_d_7_lp_to_increase_the_at
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r4, #0
    bl	F_080E1FF0
    add	r7, sp, #512
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r5, r2
    lsr	r2, r5, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, r7, #0
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_5
    add	r0, r7, #0
.L_skip_13:
    bl	AskYesOrNoQuestion
    movs	r0, #127
    b	.L_skip_15
    .ltorg
.L_skip_16:
    ldr	r0, =PromptState
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_5
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABD0
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r2, =0x0000803B
.L_skip_17:
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #19
    bl	DrawDialogueNumber
    movs	r0, #126
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #0
.L_skip_15:
    movs	r3, #128
    lsl	r3, r3, #3
    add	sp, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    bl	CleanupCardActions
    movs	r7, #0
.L_loop_3:
    movs	r4, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00002B08
    mov	r9, r2
    mov	r2, r9
    mul	r2, r7
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    mov	sl, r1
    cmp	r4, r0
    bge	.L_skip_20
    mov	r8, sl
    mov	r9, r2
    add	r5, r3, #0
.L_loop:
    mov	r1, r9
    add	r0, r4, r1
    ldr	r1, =0x000028A4
    add	r1, r8
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    ldr	r2, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_21
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #66
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_21:
    add	r4, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_20:
    movs	r4, #0
    ldr	r2, =0x00002B08
    add	r1, r7, #0
    mul	r1, r2
    mov	r3, sl
    add	r0, r1, r3
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip_22
    ldr	r5, =PlayerDuelData
    mov	r8, r1
    ldr	r0, =card_stats
    mov	sl, r0
    add	r1, r1, r5
    mov	r9, r1
.L_loop_2:
    mov	r2, r8
    add	r0, r4, r2
    ldr	r3, =0x00002924
    add	r1, r5, r3
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    ldr	r2, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, sl
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_23
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #66
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_23:
    add	r4, #1
    mov	r1, r9
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_22:
    add	r7, #1
    cmp	r7, #1
    bgt	.L_skip_24
    b	.L_loop_3
.L_skip_24:
    bl	ProcessCardActions
    movs	r7, #0
.L_loop_4:
    movs	r0, #36
    cmp	r7, #0
    beq	.L_skip_25
    ldr	r0, =0x00008024
.L_skip_25:
    bl	F_080220D4
    add	r7, #1
    cmp	r7, #1
    ble	.L_loop_4
.L_skip_19:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
