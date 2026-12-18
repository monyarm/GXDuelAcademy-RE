.file "_F_08059F90.S"
.thumb
F_08059F90:
    push	{r4, r5, lr}
    add	r4, r0, #0
    cmp	r4, #255
    beq	.L_skip
    movs	r5, #127
    add	r2, r4, #0
    and	r2, r5
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_2
    ldr	r3, =PlayerDuelData
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #4
    movs	r1, #128
    and	r1, r4
    asr	r1, r1, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r3
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r5, #0
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_4
    cmp	r1, #15
    bne	.L_skip
    ldr	r1, =card_stats
    ldrh	r3, [r2, #36]
    lsl	r0, r3, #17
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip
.L_skip_4:
    add	r0, r2, #0
.L_skip_3:
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
