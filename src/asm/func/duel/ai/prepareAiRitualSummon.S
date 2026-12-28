.file "prepareAiRitualSummon.S"
.thumb
PrepareAiRitualSummon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #160
    mov	r8, r1
    add	r4, r2, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    movs	r0, #1
    add	r1, r4, #0
    add	r2, sp, #8
    bl	ListRitualCandidates
    add	r6, r0, #0
    movs	r0, #1
    mov	sl, r0
    ldr	r5, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CONTRACT_WITH_THE_ABYSS
    cmp	r1, r0
    beq	.L_skip
    add	r0, #126
    cmp	r1, r0
    beq	.L_skip
    movs	r1, #0
    mov	sl, r1
.L_skip:
    movs	r1, #0
    cmp	r1, r6
    blt	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r2, =Duelist
    ldr	r4, =DUELIST_SIZE + Duelist_deck_count
    add	r3, r2, r4
.L_loop_5:
    mov	r0, sp
    add	r0, r0, r1
    add	r0, #8
    ldrb	r0, [r0, #0]
    mov	r5, r8
    ldrb	r5, [r5, #1]
    cmp	r0, r5
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r6, #0
    movs	r5, #0
    ldr	r1, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r4, [r3, #0]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    add	r7, sp, #24
    mov	r1, r9
    lsl	r1, r1, #24
    mov	r9, r1
    cmp	r6, r0
    bge	.L_skip_6
.L_loop:
    ldr	r4, =DUELIST_SIZE + Duelist_hand
    add	r0, r2, r4
    add	r0, r5, r0
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_7
    mov	r0, r8
    ldrb	r0, [r0, #1]
    cmp	r4, r0
    beq	.L_skip_7
    add	r0, r4, #0
    str	r3, [sp, #156]
    bl	GetMonsterLevelAt
    ldr	r3, [sp, #156]
    cmp	r0, #0
    ble	.L_skip_7
    add	r0, r7, r6
    strb	r4, [r0, #0]
    add	r6, #1
.L_skip_7:
    add	r5, #1
    ldr	r2, =Duelist
    ldr	r1, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r4, [r3, #0]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    blt	.L_loop
.L_skip_6:
    movs	r5, #0
    ldr	r1, =TargetSelect + TargetSelect_field + 0xB
.L_loop_2:
    add	r0, r5, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_8
    mov	r0, r8
    ldrb	r0, [r0, #1]
    cmp	r4, r0
    beq	.L_skip_8
    add	r0, r4, #0
    str	r1, [sp, #152]
    bl	GetMonsterLevelAt
    ldr	r1, [sp, #152]
    cmp	r0, #0
    ble	.L_skip_8
    add	r0, r7, r6
    strb	r4, [r0, #0]
    add	r6, #1
.L_skip_8:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
.L_loop_4:
    movs	r0, #1
    str	r0, [sp, #0]
    mov	r1, sl
    str	r1, [sp, #4]
    mov	r2, r9
    lsr	r1, r2, #24
    add	r2, r7, #0
    add	r3, r6, #0
    bl	CheckFusionMaterials
    cmp	r0, #0
    beq	.L_skip_9
    cmp	r0, #3
    beq	.L_skip_10
    b	.L_skip_3
    .ltorg
.L_skip_9:
    movs	r5, #0
    cmp	r5, r6
    bge	.L_skip_11
    add	r2, r7, #0
    mov	r1, r8
    add	r1, #4
.L_loop_3:
    add	r0, r2, r5
    ldrb	r0, [r0, #0]
    strh	r0, [r1, #0]
    add	r1, #2
    add	r5, #1
    cmp	r5, r6
    blt	.L_loop_3
.L_skip_11:
    movs	r0, #15
    and	r6, r0
    lsl	r1, r6, #3
    movs	r3, #121
    neg	r3, r3
    add	r0, r3, #0
    mov	r4, r8
    ldrb	r4, [r4, #3]
    and	r0, r4
    orr	r0, r1
    mov	r5, r8
    strb	r0, [r5, #3]
    movs	r0, #1
    b	.L_skip_12
.L_skip_10:
    cmp	r6, #0
    ble	.L_skip_3
    sub	r6, #1
    b	.L_loop_4
.L_skip_5:
    add	r1, #1
    cmp	r1, r6
    bge	.L_skip_3
    b	.L_loop_5
.L_skip_3:
    movs	r0, #0
.L_skip_12:
    add	sp, #160
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
