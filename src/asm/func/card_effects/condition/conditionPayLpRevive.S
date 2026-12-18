.file "conditionPayLpRevive.S"
.thumb
ConditionPayLpRevive:
@ name: low confidence, shared by Autonomous Action Unit; Battery Charger; Fulfillment of the Contract; Premature Burial; Re-Fusion
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r7, r1, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r6, #0]
    lsl	r5, r0, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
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
    ldr	r0, =CARD_RE_FUSION
    cmp	r1, r0
    bgt	.L_skip
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_2
    ldr	r0, =CARD_PREMATURE_BURIAL
    cmp	r1, r0
    beq	.L_skip_2
    ldr	r0, =CARD_AUTONOMOUS_ACTION_UNIT
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip:
    ldr	r0, =CARD_BATTERY_CHARGER
    cmp	r1, r0
    bne	.L_skip_4
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #24
    movs	r2, #250
    lsl	r2, r2, #1
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    movs	r2, #200
    lsl	r2, r2, #2
    b	.L_skip_5
.L_skip_3:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #24
    ldr	r2, =0x000005DC
.L_skip_5:
    bl	F_08030280
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    add	r0, r6, #0
    add	r1, r7, #0
    bl	ConditionGraveyardHasMonster
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
