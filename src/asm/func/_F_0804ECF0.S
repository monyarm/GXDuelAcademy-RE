.file "_F_0804ECF0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #126
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r6, #126
    bgt	.L_skip_5
    cmp	r6, #125
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_2
    .ltorg
.L_skip_5:
    cmp	r6, #127
    beq	.L_skip_8
    cmp	r6, #128
    beq	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r4, =card_number_to_id
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    ldrh	r1, [r7, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    mov	r8, r1
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    add	r1, r6, #0
    and	r1, r3
    lsr	r1, r1, #7
    ldr	r5, =0x00002B08
    mul	r1, r5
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
    bne	.L_skip_10
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =str_there_are_no_cards_in_your_deck_that_you
    bl	AskQuestion
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    and	r6, r2
    lsr	r0, r6, #7
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	F_08072ECC
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #126
    b	.L_return
.L_skip_11:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #127
    b	.L_return
    .ltorg
.L_skip_8:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    and	r1, r6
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
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_4:
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    movs	r0, #125
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r1, =0x00008024
.L_skip_12:
    add	r0, r1, #0
    bl	F_080220D4
    movs	r0, #100
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r6, r0, #0
    add	r4, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    sub	r0, #120
    cmp	r0, #8
    bls	.L_skip_15
    b	.L_skip_14
.L_skip_15:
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
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
.L_case_9:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_08037FE0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_skip_14
.L_skip_16:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    ldr	r4, =str_select_5_s_7_to_switch_to_defense_positi
    ldr	r0, =0x000018F9
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
.L_loop:
    movs	r0, #127
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    movs	r0, #224
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop
    ldr	r3, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r3, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_18
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_18
    ldr	r0, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =0x000018F9
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_skip_18
    movs	r0, #255
    lsl	r0, r0, #1
    ldrh	r1, [r6, #0]
    and	r0, r1
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r1, =0x00008001
.L_skip_19:
    add	r0, r1, #0
    add	r1, r4, #0
    bl	F_08022084
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_08051680
    movs	r0, #126
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop
.L_case_7:
    ldr	r0, =str_select_opponent_s_monster_to_switch_to_d
    bl	AskQuestion
.L_loop_2:
    movs	r0, #125
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    movs	r1, #224
    lsl	r1, r1, #15
    ldr	r3, =F_0802A608+1
    add	r0, r6, #0
    movs	r2, #0
    bl	F_080516E8
    cmp	r0, #0
    beq	.L_loop_2
    movs	r0, #255
    lsl	r0, r0, #1
    ldrh	r1, [r6, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_20
    ldr	r2, =0x00008001
.L_skip_20:
    ldrb	r1, [r6, #10]
    add	r0, r2, #0
    bl	F_08022084
    movs	r0, #124
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    movs	r4, #0
    add	r5, r6, #0
    add	r5, #9
.L_loop_3:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, r4
    ldrb	r1, [r1, #0]
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_3
    movs	r0, #123
    b	.L_skip_17
.L_case_4:
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_080317F8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_080318E4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r0, [r6, #9]
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r6, #9]
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    bl	F_080184EC
    movs	r0, #122
    b	.L_skip_17
.L_case_3:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #121
    b	.L_skip_17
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
    movs	r0, #120
    b	.L_skip_17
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
    movs	r0, #10
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    movs	r0, #0
.L_skip_17:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    movs	r0, #30
    ldrb	r2, [r4, #1]
    and	r0, r2
    cmp	r0, #12
    bne	.L_skip_21
    movs	r6, #15
    ldrb	r0, [r4, #8]
    and	r6, r0
    cmp	r6, #1
    bne	.L_skip_22
    ldrb	r5, [r4, #9]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_22
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
    ldr	r3, =PlayerDuelData
    ldrh	r2, [r4, #0]
    lsl	r5, r2, #23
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
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    ldrb	r1, [r1, #0]
    cmp	r1, #1
    bhi	.L_skip_23
    ldrb	r4, [r4, #0]
    and	r6, r4
    movs	r0, #64
    cmp	r6, #0
    beq	.L_skip_24
    ldr	r0, =0x00008040
.L_skip_24:
    lsr	r1, r5, #24
    bl	F_08022084
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #24
    add	r2, r1, #0
    bl	F_080184C0
.L_skip_22:
    movs	r0, #0
    b	.L_return_2
.L_skip_21:
    add	r0, r4, #0
    bl	CardEffectHandlerCommon33cards
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #15
    ldrb	r1, [r4, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_25
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_25
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #23
    lsr	r0, r0, #24
    bl	F_08018850
.L_skip_25:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
