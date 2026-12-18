.file "_F_0801C8BC.S"
.thumb
F_0801C8BC:
    push	{r4, r5, r6, r7, lr}
    ldr	r3, =PlayerDuelData
    ldr	r4, =UnkRam_020214E0
    ldrb	r1, [r4, #2]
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
    add	r2, r2, r3
    ldrh	r0, [r4, #4]
    lsl	r3, r0, #16
    movs	r5, #3
    add	r1, r5, #0
    and	r1, r0
    movs	r6, #51
    lsl	r1, r1, #6
    movs	r0, #63
    ldrb	r7, [r6, r2]
    and	r0, r7
    orr	r0, r1
    strb	r0, [r6, r2]
    lsr	r3, r3, #18
    add	r2, #52
    and	r3, r5
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r6, #145
    lsl	r6, r6, #4
    add	r4, r4, r6
    movs	r0, #33
    neg	r0, r0
    ldrb	r7, [r4, #0]
    and	r0, r7
    strb	r0, [r4, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
