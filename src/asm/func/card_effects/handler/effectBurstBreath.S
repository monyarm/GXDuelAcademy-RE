.file "effectBurstBreath.S"
.thumb
EffectBurstBreath:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    movs	r6, #0
    ldr	r7, =PlayerDuelData
    movs	r2, #44
    add	r2, r2, r7
    mov	r9, r2
.L_loop_2:
    movs	r5, #0
    add	r0, r6, #1
    mov	r8, r0
.L_loop:
    movs	r0, #11
    mul	r0, r6
    add	r0, r5, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_2
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r1, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    mov	r2, r9
    add	r0, r1, r2
    ldrb	r2, [r4, #10]
    lsl	r1, r2, #8
    ldrb	r2, [r4, #9]
    orr	r1, r2
    ldr	r0, [r0, #0]
    cmp	r0, r1
    bhi	.L_skip_2
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_2:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    mov	r6, r8
    cmp	r6, #1
    ble	.L_loop_2
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
