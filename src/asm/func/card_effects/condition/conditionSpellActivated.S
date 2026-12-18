.file "conditionSpellActivated.S"
.thumb
ConditionSpellActivated:
@ name: low confidence, shared by Dark Paladin; Magic Jammer
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    add	r4, r1, #0
    cmp	r4, #0
    beq	.L_skip
    movs	r0, #30
    ldrb	r1, [r4, #1]
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip
    cmp	r0, #8
    beq	.L_skip
    ldr	r3, =card_stats
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrh	r1, [r4, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    movs	r0, #127
    mov	r8, r0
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
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip
    add	r0, r5, #0
    add	r1, r4, #0
    bl	ConditionHandNotEmpty
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =card_number_to_id
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_ORD_5246
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
