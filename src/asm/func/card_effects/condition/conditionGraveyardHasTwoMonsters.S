.file "conditionGraveyardHasTwoMonsters.S"
.thumb
ConditionGraveyardHasTwoMonsters:
@ name: low confidence, shared by #6135; Dark Factory of Mass Production; Keldo
    push	{r4, r5, lr}
    ldrb	r1, [r0, #0]
    lsl	r3, r1, #31
    lsr	r3, r3, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r0, [r0, #0]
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    add	r0, r3, #0
    movs	r2, #0
    bl	F_0805AEB0
    movs	r1, #0
    cmp	r0, #1
    ble	.L_skip
    movs	r1, #1
.L_skip:
    add	r0, r1, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
