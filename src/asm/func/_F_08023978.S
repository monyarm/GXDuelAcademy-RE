.file "_F_08023978.S"
.thumb
F_08023978:
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    add	r5, r1, #0
    ldr	r4, =PlayerDuelData
    movs	r6, #127
    add	r0, r5, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r5, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r4
    ldr	r0, [r2, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip
    add	r1, r6, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_2
    cmp	r1, #5
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r1, #10
    bne	.L_skip_4
.L_skip_2:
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
    add	r1, r1, r4
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_5
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsr	r0, r1, #24
    add	r1, r6, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_6
    cmp	r1, #5
    bgt	.L_skip_7
    cmp	r1, #0
    beq	.L_skip_8
    b	.L_skip_5
.L_skip_7:
    cmp	r1, #15
    bne	.L_skip_5
    b	.L_skip_8
.L_skip_6:
    ldr	r1, =card_stats
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip_5
    cmp	r0, #21
    blt	.L_skip_5
.L_skip_8:
    add	r0, r7, #0
    add	r1, r5, #0
    bl	F_08031540
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #130
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
