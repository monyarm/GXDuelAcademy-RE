.file "_F_0801F928.S"
.thumb
F_0801F928:
    push	{r4, r5, lr}
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r1, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r0, r5, r2
    add	r3, r1, r0
.L_loop:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    add	r3, #1
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
