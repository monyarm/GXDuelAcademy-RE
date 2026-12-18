.file "canTargetCut4691.S"
.thumb
CanTargetCut4691:
@ used only by cut card 4691 (Acid Trap Hole); names from the Konami card id (YGOPRODeck)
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
    cmp	r3, #0
    bne	.L_skip
    add	r0, r2, #0
    add	r0, #51
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #27
    cmp	r0, #0
    blt	.L_skip
    lsl	r0, r2, #26
    cmp	r0, #0
    bge	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
