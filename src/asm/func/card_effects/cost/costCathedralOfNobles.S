.file "costCathedralOfNobles.S"
.thumb
CostCathedralOfNobles:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r6, r0, #0
    movs	r0, #30
    ldrb	r1, [r6, #1]
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip
    movs	r0, #1
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r5, r0, r1
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r4, =str_select_5_s_7_to_send_to_the_graveyard
    ldr	r0, =CARD_MYSTICAL_BEAST_SERKET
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
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r4, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r4, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_5
    ldr	r3, =card_number_to_id
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_MYSTICAL_BEAST_SERKET
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_5
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    bl	CleanupCardActions
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r4, #129
    orr	r1, r4
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    bl	SendCardToGraveyard
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
    lsr	r0, r2, #24
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    orr	r1, r4
    add	r2, r0, #0
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    movs	r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_4:
    movs	r0, #0
.L_skip_2:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
