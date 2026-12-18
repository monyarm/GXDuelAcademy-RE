.file "canTargetSpecialSummoned.S"
.thumb
CanTargetSpecialSummoned:
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    cmp	r4, #255
    beq	.L_skip
    ldr	r3, =PlayerDuelData
    movs	r2, #127
    add	r5, r4, #0
    and	r5, r2
    add	r6, r5, #0
    lsl	r1, r6, #2
    add	r1, r1, r6
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r4, r0, #23
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r2, r0
    cmp	r2, #0
    bne	.L_skip
    add	r0, r5, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_2
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #3
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
