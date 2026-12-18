.file "_F_08063AE0.S"
.thumb
F_08063AE0:
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #1
    sub	r0, r0, r4
    movs	r1, #4
    movs	r2, #0
    bl	F_08059478
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r0
    add	r1, r1, r2
    sub	r0, #98
    add	r1, r1, r0
    movs	r0, #64
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
