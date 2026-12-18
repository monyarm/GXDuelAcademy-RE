.file "_F_08051088.S"
.thumb
F_08051088:
    push	{r4, r5, r6, lr}
    movs	r4, #0
    ldr	r6, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r0
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    ldr	r5, =upkeep_costs
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
.L_loop:
    ldrh	r0, [r5, #0]
    lsl	r1, r0, #18
    lsr	r0, r2, #16
    add	r0, r0, r6
    lsr	r1, r1, #18
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bne	.L_skip
    add	r0, r4, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r5, #4
    add	r4, #1
    cmp	r4, #5
    bls	.L_loop
    movs	r0, #1
    neg	r0, r0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
