.file "effectCut4592.S"
.thumb
EffectCut4592:
@ used only by cut card 4592 (Greenkappa); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r5, #8]
    movs	r0, #15
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip
    lsl	r0, r1, #28
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip
    ldr	r6, =PlayerDuelData
.L_loop:
    add	r0, r5, #0
    add	r0, #9
    add	r0, r0, r4
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_2
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    add	r1, r3, #0
    bl	F_080184C0
.L_skip_2:
    add	r4, #1
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
