.file "_F_08009DC8.S"
.thumb
F_08009DC8:
    push	{lr}
    bl	F_08009D78
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r2, #255
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{lr}
    bl	F_08009D78
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r2, #255
    bne	.L_skip_2
    movs	r0, #0
    b	.L_return_2
.L_skip_2:
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #31
.L_return_2:
    pop	{r1}
    bx	r1
    .ltorg
    push	{lr}
    bl	F_08009D78
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r2, #255
    bne	.L_skip_3
    movs	r0, #0
    b	.L_return_3
.L_skip_3:
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #31
.L_return_3:
    pop	{r1}
    bx	r1
    .ltorg
