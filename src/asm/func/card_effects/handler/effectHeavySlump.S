.file "effectHeavySlump.S"
.thumb
EffectHeavySlump:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    bl	CleanupCardActions
    movs	r5, #0
    ldr	r7, =PlayerDuelData
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    bge	.L_skip
    mov	r8, r7
    movs	r7, #1
.L_loop:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    sub	r0, r7, r0
    mul	r0, r6
    add	r0, r5, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    ldrh	r1, [r4, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #16
    bl	SendCardToGraveyard
    add	r5, #1
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    sub	r0, r7, r0
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    bl	ProcessCardActions
    movs	r5, #1
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #36
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =0x00008024
.L_skip_2:
    add	r0, r1, #0
    bl	F_080220D4
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    sub	r0, r5, r0
    movs	r1, #2
    bl	F_0801B28C
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
