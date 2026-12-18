.file "effectTributeForLp.S"
.thumb
EffectTributeForLp:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    bl	F_0802D130
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_8
    bl	CleanupCardActions
    movs	r4, #0
    add	r6, r5, #0
    add	r6, #9
.L_loop_3:
    add	r0, r6, r4
    ldrb	r0, [r0, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #129
    bl	SendCardToGraveyard
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_3
    bl	ProcessCardActions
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
    ldr	r0, =CARD_AMAZON_ARCHER
    cmp	r1, r0
    beq	.L_skip_9
    add	r0, #10
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #150
    lsl	r1, r1, #3
    bl	F_0801ABF0
    b	.L_skip_8
.L_skip_10:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    bl	F_0801AD6C
.L_skip_8:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
