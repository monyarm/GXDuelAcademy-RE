.file "_F_080616B8.S"
.thumb
F_080616B8:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    cmp	r4, #0
    beq	.L_skip
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_0806162C
    add	r2, r0, #0
    cmp	r2, #0
    blt	.L_skip_2
    ldr	r1, =card_effect_table
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r1, #12
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    cmp	r2, #0
    bne	.L_skip_3
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_3:
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	CallFunctionBxR2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
