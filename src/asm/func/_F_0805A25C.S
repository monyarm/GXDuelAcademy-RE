.file "_F_0805A25C.S"
.thumb
F_0805A25C:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    add	r6, r1, #0
    add	r7, r2, #0
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    movs	r4, #1
    ldr	r0, =card_number_to_id
    mov	ip, r0
    ldr	r3, =PlayerDuelData
    ldr	r0, =EffectContext
    movs	r1, #251
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_CONTRACT_WITH_THE_ABYSS
    cmp	r1, r0
    beq	.L_skip
    add	r0, #126
    cmp	r1, r0
    beq	.L_skip
    movs	r4, #0
.L_skip:
    movs	r0, #1
    str	r0, [sp, #0]
    str	r4, [sp, #4]
    movs	r0, #0
    add	r1, r5, #0
    add	r2, r6, #0
    add	r3, r7, #0
    bl	F_0805A13C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
