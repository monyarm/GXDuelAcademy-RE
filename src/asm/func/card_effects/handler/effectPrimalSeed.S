.file "effectPrimalSeed.S"
.thumb
EffectPrimalSeed:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #15
    ldrb	r1, [r4, #8]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_5
    bl	CleanupCardActions
    movs	r5, #0
    add	r7, r4, #0
    add	r7, #9
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r6, #128
.L_loop:
    add	r3, r7, r5
    ldrb	r1, [r3, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r8
    ldr	r2, [r2, #48]
    lsl	r2, r2, #12
    lsr	r2, r2, #24
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #7
    and	r0, r6
    movs	r1, #14
    orr	r0, r1
    cmp	r2, r0
    bne	.L_skip_6
    ldrb	r0, [r3, #0]
    ldrh	r1, [r4, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #4
    bl	SendCardToGraveyard
.L_skip_6:
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop
    bl	ProcessCardActions
.L_skip_5:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
