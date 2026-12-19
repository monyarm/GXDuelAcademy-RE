.file "conditionWingedKuribohLV10.S"
.thumb
ConditionWingedKuribohLV10:
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r5, =PlayerDuelData
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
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
    add	r1, r1, r5
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_3
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r0, r5, r2
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #30
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    beq	.L_skip_3
    movs	r0, #28
    and	r0, r2
    cmp	r0, #12
    bne	.L_skip_3
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
