.file "effectBurstStreamOfDestruction.S"
.thumb
EffectBurstStreamOfDestruction:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    bl	CleanupCardActions
    movs	r4, #0
    movs	r6, #1
    ldr	r7, =TargetSelect
.L_loop:
    ldrb	r0, [r5, #0]
    lsl	r2, r0, #31
    lsr	r0, r2, #31
    sub	r0, r6, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_4
    lsr	r0, r2, #31
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_4:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    bl	ProcessCardActions
    ldr	r2, =PlayerDuelData
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldr	r2, =0x00002AF0
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_3:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
