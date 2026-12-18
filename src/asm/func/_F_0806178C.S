.file "_F_0806178C.S"
.thumb
F_0806178C:
    push	{r4, r5, lr}
    ldr	r5, =PlayerDuelData
    movs	r2, #127
    and	r2, r0
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r3, r1, #4
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r0, r3, r1
    add	r0, r0, r5
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #28
    movs	r4, #0
    cmp	r2, #0
    beq	.L_skip
    add	r0, r5, #0
    add	r0, #64
    add	r5, r2, #0
    add	r0, r1, r0
    add	r2, r3, r0
.L_loop:
    ldrb	r3, [r2, #0]
    ldrh	r1, [r2, #0]
    lsr	r0, r1, #8
    movs	r1, #15
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_2
    add	r0, r3, #0
    b	.L_return
    .ltorg
.L_skip_2:
    add	r2, #2
    add	r4, #1
    lsr	r0, r5, #28
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    movs	r0, #255
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
