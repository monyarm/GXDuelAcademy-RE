.file "effectAssaultOnGHQ.S"
.thumb
EffectAssaultOnGHQ:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r5, #15
    ldrb	r3, [r4, #8]
    and	r5, r3
    cmp	r5, #1
    bne	.L_skip
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	CanTargetSummonedMonster
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    bl	CleanupCardActions
    ldrb	r0, [r4, #9]
    ldrb	r1, [r4, #0]
    lsl	r2, r1, #31
    lsr	r2, r2, #31
    add	r1, r5, #0
    and	r1, r2
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    ldrh	r3, [r4, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip
    mov	r8, r1
    movs	r5, #1
    add	r7, r3, #0
.L_loop:
    lsl	r2, r2, #31
    lsr	r0, r2, #31
    sub	r0, r5, r0
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r2, #31
    add	r1, r5, #0
    and	r1, r2
    lsl	r1, r1, #15
    orr	r1, r5
    ldrh	r3, [r4, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    add	r6, #1
    cmp	r6, #1
    bgt	.L_skip
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    mul	r0, r7
    add	r0, r8
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
