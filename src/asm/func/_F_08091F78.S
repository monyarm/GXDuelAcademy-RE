.file "_F_08091F78.S"
.thumb
F_08091F78:
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r3, r0, #1
    orr	r3, r2
    cmp	r3, #10
    ble	.L_skip
    ldr	r0, =DuelFieldState
    add	r0, #43
    add	r1, r4, r0
    add	r0, r3, #0
    sub	r0, #10
    ldrb	r2, [r1, #0]
    cmp	r2, r0
    ble	.L_return
    strb	r0, [r1, #0]
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =DuelFieldState
    add	r0, #43
    add	r0, r4, r0
    movs	r1, #0
    strb	r1, [r0, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
