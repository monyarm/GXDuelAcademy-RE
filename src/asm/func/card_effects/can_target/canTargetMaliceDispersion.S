.file "canTargetMaliceDispersion.S"
.thumb
CanTargetMaliceDispersion:
    push	{r4, r5, r6, lr}
    add	r2, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r6, r1, #0
    movs	r5, #127
    and	r5, r6
    add	r0, r5, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_skip_2
    add	r0, r2, #0
    add	r1, r6, #0
    bl	CanTargetTrapCard
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r4, =card_stats
    ldr	r3, =PlayerDuelData
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #4
    bne	.L_skip_2
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
