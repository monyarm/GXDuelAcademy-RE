.file "_F_0801C92C.S"
.thumb
F_0801C92C:
    push	{r4, lr}
    ldr	r4, =PlayerDuelData
    ldr	r3, =UnkRam_020214E0
    ldrb	r1, [r3, #2]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    add	r2, #52
    movs	r1, #7
    ldrb	r0, [r3, #4]
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #29
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #145
    lsl	r0, r0, #4
    add	r3, r3, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    strb	r0, [r3, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
