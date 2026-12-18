.file "_F_0800E09C.S"
.thumb
F_0800E09C:
    push	{r4, r5, lr}
    lsl	r2, r2, #16
    lsr	r4, r2, #21
    movs	r3, #248
    lsl	r3, r3, #13
    and	r3, r2
    lsr	r3, r3, #16
    movs	r5, #1
    lsl	r5, r3
    ldr	r3, =PlayerDuelData
    lsl	r4, r4, #2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    add	r4, r4, r2
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r4, r4, r0
    add	r3, #96
    add	r4, r4, r3
    ldr	r0, [r4, #0]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
