.file "_F_08011228.S"
.thumb
F_08011228:
    push	{r4, lr}
    bl	F_080111B8
    add	r2, r0, #0
    cmp	r2, #255
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
