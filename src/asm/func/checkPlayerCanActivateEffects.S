.file "checkPlayerCanActivateEffects.S"
.thumb
CheckPlayerCanActivateEffects:
    push	{r4, r5, lr}
    sub	sp, #8
    ldr	r2, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r0, r2
    sub	r1, #100
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #25
    lsr	r1, r1, #29
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =CARD_JOWGEN_THE_SPIRITUALIST
    movs	r5, #14
    str	r5, [sp, #0]
    movs	r4, #1
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #33
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET
    str	r5, [sp, #0]
    str	r4, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #33
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_2:
    add	sp, #8
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
