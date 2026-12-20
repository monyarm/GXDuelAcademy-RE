.file "conditionPayLpFusionDeck.S"
.thumb
ConditionPayLpFusionDeck:
@ name: low confidence, shared by Cyber-Stein; Gale Dogra; Magical Scientist; Monster Eye
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    mov	r8, r1
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =card_number_to_id
    mov	sl, r1
    ldr	r1, =Duelist
    mov	r9, r1
    ldrh	r1, [r4, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r7, #127
    add	r1, r7, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r6, #128
    add	r1, r6, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r5, =DUELIST_SIZE
    mul	r1, r5
    add	r2, r2, r1
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, sl
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    beq	.L_skip
    ldrh	r0, [r4, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CYBER_STEIN
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #18
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #141
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_5
    ldr	r0, =CARD_MAGICAL_SCIENTIST
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip
    .ltorg
.L_skip_4:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    lsr	r1, r3, #24
    b	.L_skip_7
.L_skip_2:
    add	r0, r4, #0
    mov	r1, r8
    bl	ConditionOnSummon
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    ldr	r2, =0x00001388
    b	.L_skip_8
    .ltorg
.L_skip_5:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    lsr	r1, r3, #24
    ldr	r2, =0x00000BB8
    b	.L_skip_8
    .ltorg
.L_skip_6:
    add	r0, r4, #0
    mov	r1, r8
    bl	ConditionOnSummon
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
.L_skip_7:
    movs	r2, #250
    lsl	r2, r2, #2
.L_skip_8:
    bl	CanPayLifePoints
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
