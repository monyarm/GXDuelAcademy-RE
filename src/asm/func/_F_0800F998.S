.file "_F_0800F998.S"
.thumb
F_0800F998:
    push	{r4, lr}
    movs	r3, #100
    ldr	r2, =PlayerDuelData
    movs	r1, #1
    and	r1, r0
    lsl	r4, r1, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    movs	r2, #250
    lsl	r2, r2, #5
    add	r1, r0, r2
    movs	r2, #127
.L_loop:
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #255
    bne	.L_skip
    and	r3, r2
    orr	r4, r3
    add	r0, r4, #0
    b	.L_return
    .ltorg
.L_skip:
    add	r1, #80
    add	r3, #1
    cmp	r3, #126
    ble	.L_loop
    movs	r0, #255
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
