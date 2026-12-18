.file "costDarkMagicCurtain.S"
.thumb
CostDarkMagicCurtain:
    push	{r4, lr}
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r4, r0, #31
    ldr	r2, =PlayerDuelData
    add	r0, r4, #0
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    bl	F_080E2304
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0801ABD0
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
