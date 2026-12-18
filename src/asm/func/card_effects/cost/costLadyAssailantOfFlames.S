.file "costLadyAssailantOfFlames.S"
.thumb
CostLadyAssailantOfFlames:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r1, =PlayerDuelData
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #2
    bls	.L_skip
    add	r7, r1, #0
    add	r6, r3, #0
.L_loop:
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r4, r0
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #2
    bl	SendCardToGraveyard
    add	r4, #1
    cmp	r4, #2
    bgt	.L_skip
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r0, r7
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #2
    bhi	.L_loop
.L_skip:
    bl	ProcessCardActions
    movs	r0, #1
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
