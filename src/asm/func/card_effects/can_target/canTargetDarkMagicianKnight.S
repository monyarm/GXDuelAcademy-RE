.file "canTargetDarkMagicianKnight.S"
.thumb
CanTargetDarkMagicianKnight:
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r1, #0
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #5
    beq	.L_skip_5
    cmp	r3, #5
    bgt	.L_skip_6
    cmp	r3, #0
    beq	.L_skip_5
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    cmp	r3, #10
    bne	.L_skip_7
.L_skip_5:
    movs	r0, #1
    b	.L_return_2
.L_skip_7:
    movs	r0, #0
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
