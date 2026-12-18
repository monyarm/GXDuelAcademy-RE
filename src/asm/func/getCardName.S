.file "getCardName.S"
.thumb
GetCardName:
    push	{r4, lr}
    add	r4, r0, #0
    cmp	r4, #255
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r2, #127
    and	r2, r4
    add	r0, r2, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_2
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_3
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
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
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    bl	F_080DD97C
    b	.L_return
    .ltorg
.L_skip_3:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DD954
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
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
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
