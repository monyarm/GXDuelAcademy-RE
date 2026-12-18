.file "effectNoAttacksForTurns.S"
.thumb
EffectNoAttacksForTurns:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    ldrb	r2, [r6, #0]
    and	r0, r2
    movs	r2, #66
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x00008042
.L_skip_2:
    ldrh	r0, [r6, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	F_08022084
    ldr	r3, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_SWORDS_OF_REVEALING_LIGHT
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip
    movs	r5, #0
    add	r7, r4, #0
.L_loop:
    ldrb	r2, [r6, #0]
    lsl	r4, r2, #31
    lsr	r1, r4, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =0x00005610
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_3
    lsr	r0, r4, #31
    add	r1, r3, #0
    movs	r2, #1
    bl	F_0801A2BC
.L_skip_3:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
