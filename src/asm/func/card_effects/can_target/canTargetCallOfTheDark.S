.file "canTargetCallOfTheDark.S"
.thumb
CanTargetCallOfTheDark:
    push	{r4, r5, lr}
    lsl	r1, r1, #16
    lsr	r0, r1, #16
    add	r4, r0, #0
    cmp	r0, #255
    beq	.L_skip
    movs	r5, #127
    add	r2, r0, #0
    and	r2, r5
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    movs	r1, #15
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
