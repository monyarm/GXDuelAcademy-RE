.file "_F_0801DD1C.S"
.thumb
F_0801DD1C:
    push	{r4, r5, lr}
    ldr	r1, =PlayerDuelData
    ldr	r4, =UnkRam_020214E0
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r2, [r4, #0]
    and	r0, r2
    movs	r3, #0
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
.L_skip:
    add	r3, r3, r1
    ldr	r5, =0x00002AA6
    add	r3, r3, r5
    movs	r1, #1
    ldrh	r0, [r4, #2]
    and	r1, r0
    lsl	r1, r1, #5
    movs	r2, #33
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r5, [r3, #0]
    and	r0, r5
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r1, #145
    lsl	r1, r1, #4
    add	r0, r4, r1
    ldrb	r5, [r0, #0]
    and	r2, r5
    strb	r2, [r0, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
