.file "_F_0809947C.S"
.thumb
F_0809947C:
    push	{lr}
    sub	sp, #8
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r3, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r2, r0, #0
    mul	r2, r1
    add	r2, r2, r3
    ldrb	r1, [r2, #27]
    lsr	r3, r1, #7
    movs	r1, #63
    ldrb	r2, [r2, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r3
    movs	r2, #104
    mul	r2, r0
    movs	r0, #116
    sub	r0, r0, r2
    lsl	r0, r0, #16
    movs	r2, #231
    orr	r0, r2
    movs	r2, #1
    str	r2, [sp, #0]
    str	r2, [sp, #4]
    movs	r2, #3
    movs	r3, #2
    bl	F_080993B4
    add	sp, #8
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
