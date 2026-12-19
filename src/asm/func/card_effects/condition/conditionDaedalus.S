.file "conditionDaedalus.S"
.thumb
ConditionDaedalus:
    push	{r4, r5, lr}
    ldr	r5, =PlayerDuelData
    ldrb	r3, [r0, #0]
    lsl	r2, r3, #31
    lsr	r2, r2, #31
    movs	r3, #11
    mul	r2, r3
    ldr	r4, =UnkRam_0202786A - PlayerDuelData
    add	r3, r5, r4
    add	r2, r2, r3
    ldrb	r4, [r2, #0]
    bl	ConditionSendToGraveyard
    cmp	r0, #0
    beq	.L_skip
    cmp	r4, #255
    beq	.L_skip
    ldr	r3, =card_number_to_id
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r1, r0, r5
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r3, [r0, #0]
    ldr	r0, =CARD_UMI
    cmp	r3, r0
    beq	.L_skip_2
    ldr	r0, =CARD_A_LEGENDARY_OCEAN
    cmp	r3, r0
    bne	.L_skip
.L_skip_2:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
