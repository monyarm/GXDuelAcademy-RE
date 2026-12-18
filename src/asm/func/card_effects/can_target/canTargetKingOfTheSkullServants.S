.file "canTargetKingOfTheSkullServants.S"
.thumb
CanTargetKingOfTheSkullServants:
    push	{r4, r5, lr}
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    add	r1, r5, #0
    bl	CanTargetDesFeralImp
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SKULL_SERVANT
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =CARD_KING_OF_THE_SKULL_SERVANTS
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_3:
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
