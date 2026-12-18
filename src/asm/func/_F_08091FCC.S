.file "_F_08091FCC.S"
.thumb
F_08091FCC:
    push	{r4, lr}
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    and	r3, r0
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r2, #128
    and	r2, r0
    asr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r1, r0, #17
    sub	r3, #100
    cmp	r3, #26
    bhi	.L_skip
    movs	r0, #7
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =card_stats
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_2
    cmp	r0, #22
    bne	.L_skip_3
    movs	r0, #4
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #5
    b	.L_return
.L_skip_3:
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
