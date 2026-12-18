.file "effectCut4268.S"
.thumb
EffectCut4268:
@ used only by cut card 4268 (The Little Swordsman of Aile); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, lr}
    ldrb	r1, [r0, #0]
    lsl	r4, r1, #31
    lsr	r4, r4, #31
    ldr	r5, =PlayerDuelData
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r3, r2, #24
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #17
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r3, #4
    bl	F_0801A5BC
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
