.file "canTargetOtherMonster.S"
.thumb
CanTargetOtherMonster:
@ name: low confidence, shared by Exiled Force; Legendary Flame Lord
    push	{r4, lr}
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    cmp	r0, r2
    beq	.L_skip_4
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_5
.L_skip_4:
    movs	r0, #0
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #1
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
