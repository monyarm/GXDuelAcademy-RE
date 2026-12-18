.file "_F_0801DE4C.S"
.thumb
F_0801DE4C:
    push	{r4, lr}
    ldr	r1, =PlayerDuelData
    ldr	r3, =UnkRam_020214E0
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r2, [r3, #0]
    and	r0, r2
    movs	r2, #0
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
.L_skip:
    add	r2, r2, r1
    ldr	r4, =0x00002AA4
    add	r2, r2, r4
    movs	r1, #1
    ldrb	r0, [r3, #2]
    and	r1, r0
    lsl	r1, r1, #3
    movs	r0, #9
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r3, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
