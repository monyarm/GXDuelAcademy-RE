.file "costSendUmiToGraveyard.S"
.thumb
CostSendUmiToGraveyard:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    ldr	r7, =PlayerDuelData
    ldrb	r0, [r6, #0]
    lsl	r5, r0, #31
    lsr	r1, r5, #31
    movs	r0, #11
    mul	r0, r1
    ldr	r2, =UnkRam_0202786A - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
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
    add	r1, r0, r7
    ldrh	r2, [r1, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    ldr	r0, =CARD_UMI
    cmp	r2, r0
    beq	.L_skip_2
    ldr	r0, =CARD_A_LEGENDARY_OCEAN
    cmp	r2, r0
    bne	.L_skip
.L_skip_2:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    lsr	r0, r5, #31
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	F_08018518
.L_skip:
    movs	r0, #1
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
