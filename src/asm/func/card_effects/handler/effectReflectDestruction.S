.file "effectReflectDestruction.S"
.thumb
EffectReflectDestruction:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r6, r1, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    add	r0, r5, #0
    add	r1, r6, #0
    bl	ConditionOnActivation
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #80
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =0x00008050
.L_skip_2:
    add	r0, r1, #0
    movs	r1, #0
    bl	F_08022084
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
    ldr	r0, =CARD_ANTI_RAIGEKI
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #2
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_GRYPHON_WING
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip
    .ltorg
.L_skip_3:
    add	r0, r5, #0
    add	r1, r6, #0
    bl	EffectRaigeki
    b	.L_skip_6
.L_skip_5:
    add	r0, r5, #0
    add	r1, r6, #0
    bl	EffectDestroyOpponentSpellTraps
.L_skip_6:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
