.file "_F_0806DF2C.S"
.thumb
F_0806DF2C:
    push	{lr}
    sub	sp, #8
    ldr	r2, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    sub	r1, #100
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #25
    lsr	r1, r1, #29
    movs	r2, #1
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET
    movs	r1, #14
    str	r1, [sp, #0]
    str	r2, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #33
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #8
    pop	{r1}
    bx	r1
