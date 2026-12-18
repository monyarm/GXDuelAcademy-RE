.file "_F_0806FDD0.S"
.thumb
F_0806FDD0:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r7, r1, #0
    add	r5, r2, #0
    cmp	r6, #11
    bhi	.L_skip
    cmp	r7, #2
    bhi	.L_skip
    ldr	r4, =card_stats
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip_2
    cmp	r0, #21
    bge	.L_skip
.L_skip_2:
    ldr	r1, =ai_special_bank
    lsl	r0, r6, #3
    add	r0, r7, r0
    add	r1, #2
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
.L_skip:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
