.file "_F_08073534.S"
.thumb
F_08073534:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r4, =Duelist
    ldr	r0, =DUELIST_SIZE + Duelist_normal_summon_used
    add	r1, r4, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_case
.L_skip:
    bl	FindAiTargetOfThreeKinds
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    cmp	r7, #255
    bne	.L_skip_2
    b	.L_case
.L_skip_2:
    mov	r9, r7
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r6, r1, r4
    add	r0, r6, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r4, r0, #28
    movs	r1, #0
    mov	r8, r1
    movs	r0, #1
    add	r1, r7, #0
    movs	r2, #0
    bl	CanPayLifePoints
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_case
.L_skip_3:
    cmp	r4, #6
    bls	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    lsl	r0, r4, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
.L_case_2:
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    mov	r2, r9
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_D_D_CRAZY_BEAST
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_7
    ldr	r0, =CARD_DIMENSIONAL_WARRIOR
    cmp	r1, r0
    beq	.L_skip_6
    add	r0, #237
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_9
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_D_D_WARRIOR_LADY
    cmp	r1, r0
    beq	.L_skip_6
    add	r0, #228
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r3, #1
    mov	r8, r3
.L_skip_8:
    movs	r5, #0
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r4, =ai_group_spell_priority_b
.L_loop:
    ldrh	r1, [r4, #0]
    movs	r0, #1
    bl	CountCardInHand
    cmp	r0, #0
    beq	.L_skip_11
    movs	r1, #1
    mov	r8, r1
.L_skip_11:
    add	r4, #2
    add	r5, #1
    cmp	r5, #55
    bhi	.L_skip_9
    mov	r2, r8
    cmp	r2, #0
    beq	.L_loop
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    bl	GetFieldSpell
    ldr	r1, =CARD_THE_SANCTUARY_IN_THE_SKY
    cmp	r0, r1
    bne	.L_skip_9
    sub	r1, #6
    movs	r0, #1
    bl	CountCardInHand
    cmp	r0, #0
    beq	.L_skip_9
    movs	r3, #1
    mov	r8, r3
.L_skip_9:
    ldr	r2, =0x00FFFFFF
    movs	r0, #1
    mov	r1, r9
    mov	r3, r8
    b	.L_skip_12
    .ltorg
.L_case_3:
    ldr	r0, =0x0000270F
    ldr	r4, =Duelist
    movs	r1, #127
    mov	r2, r9
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    mov	r3, r9
    and	r1, r3
    asr	r1, r1, #7
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    movs	r1, #1
    movs	r3, #255
    bl	FindWeakestTributeForAi
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #255
    beq	.L_case
    lsl	r2, r5, #24
    lsr	r2, r2, #24
    movs	r1, #255
    lsl	r1, r1, #8
    add	r0, r1, #0
    orr	r2, r0
    ldr	r0, =0xFFFF0000
    orr	r2, r0
    movs	r0, #1
    mov	r1, r9
    b	.L_skip_13
    .ltorg
.L_skip_5:
    ldr	r4, .L_pool_1
    ldrh	r3, [r6, #36]
    lsl	r2, r3, #17
    lsr	r2, r2, #17
    add	r0, r4, #0
    movs	r1, #1
    movs	r3, #255
    bl	FindWeakestTributeForAi
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldrh	r6, [r6, #36]
    lsl	r2, r6, #17
    lsr	r2, r2, #17
    add	r0, r4, #0
    movs	r1, #1
    add	r3, r5, #0
    bl	FindWeakestTributeForAi
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r5, #255
    beq	.L_case
    cmp	r0, #255
    beq	.L_case
    lsl	r2, r5, #24
    lsl	r0, r0, #24
    lsr	r2, r2, #8
    orr	r2, r0
    lsr	r2, r2, #16
    ldr	r0, =0xFFFF0000
    orr	r2, r0
    movs	r0, #1
    add	r1, r7, #0
.L_skip_13:
    movs	r3, #0
.L_skip_12:
    bl	RecordNormalSummon
    movs	r0, #1
    b	.L_return
    .hword 0x0000
.L_pool_1:
    .word 0x0000270F
    .ltorg
.L_case:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
