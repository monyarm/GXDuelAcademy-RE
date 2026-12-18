.file "canTargetOpponentSpellTrap.S"
.thumb
CanTargetOpponentSpellTrap:
@ name: low confidence, shared by #5246; Dust Tornado; Swarm of Locusts
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r5, r1, #0
    cmp	r5, #255
    beq	.L_skip
    ldr	r4, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r5, #0
    and	r0, r3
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
    lsl	r3, r3, #16
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    beq	.L_skip
    add	r0, r6, #0
    add	r1, r5, #0
    bl	CanTargetSpellTrap
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
