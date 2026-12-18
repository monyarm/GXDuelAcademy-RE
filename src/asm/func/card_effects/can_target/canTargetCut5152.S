.file "canTargetCut5152.S"
.thumb
CanTargetCut5152:
@ used only by cut card 5152 (Monster Recovery); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, r7, lr}
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    movs	r7, #128
    add	r1, r4, #0
    and	r1, r7
    lsl	r1, r1, #16
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #31
    lsr	r3, r1, #23
    lsr	r0, r5, #31
    cmp	r3, r0
    bne	.L_skip
    ldr	r2, =PlayerDuelData
    movs	r6, #127
    add	r1, r4, #0
    and	r1, r6
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #48]
    lsl	r2, r0, #12
    lsr	r1, r2, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsr	r1, r5, #31
    cmp	r0, r1
    bne	.L_skip
    lsr	r1, r2, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
