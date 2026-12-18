.file "effectRecoverFromGraveyard.S"
.thumb
EffectRecoverFromGraveyard:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    bl	CleanupCardActions
    ldrb	r1, [r4, #8]
    lsl	r0, r1, #28
    movs	r5, #0
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r7, =PlayerDuelData
    movs	r6, #127
.L_loop_2:
    add	r0, r4, #0
    add	r0, #9
    add	r0, r0, r5
    ldrb	r3, [r0, #0]
    add	r0, r3, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #13
    bne	.L_skip_13
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #4
    orr	r1, r0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_13:
    add	r5, #1
    ldrb	r1, [r4, #8]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_12:
    bl	ProcessCardActions
.L_skip_11:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
