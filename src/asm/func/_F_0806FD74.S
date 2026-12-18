.file "_F_0806FD74.S"
.thumb
F_0806FD74:
    push	{r4, lr}
    add	r4, r1, #0
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r0
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	F_0806FD38
    add	r2, r0, #0
    movs	r0, #1
    neg	r0, r0
    cmp	r2, r0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =ai_special_bank
    lsl	r0, r2, #3
    add	r0, r0, r1
    ldrb	r1, [r0, #2]
    strb	r1, [r4, #0]
    ldrb	r1, [r0, #3]
    strb	r1, [r4, #1]
    ldrb	r0, [r0, #4]
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
