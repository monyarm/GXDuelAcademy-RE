.file "effectReturnSeveralToHand.S"
.thumb
EffectReturnSeveralToHand:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    movs	r7, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    movs	r0, #144
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, =CARD_HADE_HANE
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r7, #2
    b	.L_skip_3
.L_skip_2:
    movs	r7, #3
.L_skip_3:
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    bl	CleanupCardActions
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_5
    cmp	r4, r7
    bge	.L_skip_5
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    movs	r6, #127
.L_loop:
    add	r0, r5, #0
    add	r0, #9
    add	r3, r0, r4
    ldrb	r1, [r3, #0]
    add	r0, r6, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r8
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r6, #0
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_6
    cmp	r1, #5
    bne	.L_skip_7
.L_skip_6:
    ldrb	r0, [r3, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #4
    bl	SendCardToGraveyard
.L_skip_7:
    add	r4, #1
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r4, r0
    bge	.L_skip_5
    cmp	r4, r7
    blt	.L_loop
.L_skip_5:
    bl	ProcessCardActions
.L_skip_4:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
