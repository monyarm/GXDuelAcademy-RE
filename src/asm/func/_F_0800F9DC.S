.file "_F_0800F9DC.S"
.thumb
F_0800F9DC:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    cmp	r7, #0
    beq	.L_return
    ldr	r6, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r5, r0
    add	r4, r5, r6
    ldrb	r3, [r4, #27]
    lsl	r2, r3, #25
    lsr	r1, r2, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #27]
    lsr	r2, r2, #25
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r1, r1, r5
    add	r1, r1, r6
    ldr	r2, =0x00007FFF
    and	r2, r7
    ldr	r0, =0xFFFF8000
    ldrh	r3, [r1, #36]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #36]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
