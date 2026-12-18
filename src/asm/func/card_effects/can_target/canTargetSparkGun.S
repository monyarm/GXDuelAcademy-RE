.file "canTargetSparkGun.S"
.thumb
CanTargetSparkGun:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    cmp	r4, #255
    beq	.L_skip
    movs	r2, #127
    and	r2, r4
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
    movs	r6, #128
    add	r0, r4, #0
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r3
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip_2
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #16
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r1, r1, #23
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip
    ldr	r0, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_ELEMENTAL_HERO_SPARKMAN
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    beq	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
